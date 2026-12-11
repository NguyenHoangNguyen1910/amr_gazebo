
import os
import time
import serial
import serial.tools.list_ports
import argparse
import sys

SOH = 0x01
STX = 0x02
EOT = b'\x04'
ACK = b'\x06'
C = b'\x43'


def hex_to_bin(hex_file_path, bin_file_path):
    try:
        with open(hex_file_path, 'r') as hex_file:
            lines = hex_file.readlines()

        bin_data = bytearray()

        skip_invalid_lines = True
        page = 0
        first = 1
        base_addr = 0
        for line in lines:
            line = line.strip()
            if not line or line[0] != ':':
                continue

            line = line[1:]
            byte_count = int(line[0:2], 16)
            offset = int(line[2:6], 16)
            record_type = int(line[6:8], 16)

            if record_type == 2:
                page = int(line[8:12], 16)
                continue
            elif record_type == 4:
                page = int(line[8:12], 16)
                continue
            elif record_type == 0:
                address = (page << 16) + offset
                if first == 1:
                    first = 0
                    base_addr = address
                    print(f'起始地址 = 0x{base_addr:08X}')
                data = line[8:8 + byte_count * 2]
                data_bytes = bytearray.fromhex(data)
                for i in range(len(data_bytes)):
                    data_bytes[i] = 0xff - data_bytes[i]
                if skip_invalid_lines:
                    if all(byte == 0x00 for byte in data_bytes):
                        continue
                    else:
                        skip_invalid_lines = False

                rel_address = address - base_addr

                if rel_address + byte_count > len(bin_data):
                    bin_data.extend(bytearray(rel_address + byte_count - len(bin_data)))

                bin_data[rel_address:rel_address + byte_count] = data_bytes

        with open(bin_file_path, 'wb') as bin_file:
            bin_file.write(bin_data)

        print(f"HEX文件 {hex_file_path} 已成功转换为 BIN文件 {bin_file_path}")

    except Exception as e:
        print(f"转换过程中发生错误: {e}")


def updateCrc16(crcIn, data):
    crc = crcIn
    i = data | 0x100
    while True:
        crc = crc << 1
        i = i << 1
        if i & 0x100:
            crc = crc + 1
        if crc & 0x10000:
            crc = crc ^ 0x1021
        if i & 0x10000:
            break
    return crc & 0xffff


def CaliCrc16(data, size):
    crc = 0
    for i in range(size):
        crc = updateCrc16(crc, data[i])
    crc = updateCrc16(crc, 0)
    crc = updateCrc16(crc, 0)
    return crc & 0xffff


def sendYmodemPacket(stx, packNum, invertedPackNum, data, size, ser):
    fifo = bytearray(size + 5)
    fifo[0] = stx
    fifo[1] = packNum
    fifo[2] = invertedPackNum
    for i in range(size):
        fifo[i + 3] = data[i]
    crc = CaliCrc16(data, size)
    fifo[3 + size] = crc >> 8
    fifo[4 + size] = crc & 0xff
    ser.write(fifo)


def sendYmodemInitPacket(stx, packNum, invertedPackNum, fileName, fileSizestr, ser):
    index = 0
    fifo = bytearray(128)
    for i in range(len(fileName)):
        fifo[i] = ord(fileName[i])
    index = len(fileName) + 1
    for i in range(len(fileSizestr)):
        fifo[i + index] = ord(fileSizestr[i])
    sendYmodemPacket(stx, packNum, invertedPackNum, fifo, 128, ser)


def IAP_Func(ser, filename, filesize, filedata):
    ser.flushInput()
    try:
        cnt = 0
        for i in range(10000):
            ser.write(b'A')
            time.sleep(0.01)
            cnt = cnt + 1
            if ser.in_waiting > 0:
                char = ser.read(1)
                ser.flushInput()
                if char == b'.':
                    break
        if cnt >= 1000:
            print("未检测到设备重启")
            return False
        cnt = 0
        for i in range(100):
            time.sleep(0.01)
            char = ser.read(1)
            if char == b'.':
                cnt = cnt + 1
                if cnt > 3:
                    break
            else:
                cnt = 0
        if cnt < 4:
            print("未检测到设备重启")
            return False
        print("开始升级")
        ser.write(b'5')
        time.sleep(0.1)
        ser.write(b'1')
        time.sleep(0.1)
        packNum = 0
        invertedPackNum = 255
        ser.flushInput()
        sendYmodemInitPacket(SOH, packNum, invertedPackNum, filename, str(filesize), ser)

        if ser.read(1) != ACK:
            print("固件错误")
            return False

        if ser.read(1) != C:
            print('send init pack c fail')
            return False
        sendcnt = 0
        while sendcnt < filesize:
            packNum = packNum + 1
            if packNum > 255:
                packNum = packNum - 256
            invertedPackNum = 255 - packNum
            len_data = filesize - sendcnt
            if len_data > 1024:
                len_data = 1024
            data = bytearray(1024)
            for i in range(len_data):
                data[i] = filedata[sendcnt + i]
            sendYmodemPacket(STX, packNum, invertedPackNum, data, 1024, ser)
            sendcnt = sendcnt + len_data
            if ser.read(1) != ACK:
                print('send file pack fail')
                return False
            per = (sendcnt * 100) // filesize
            print(f"升级进度: {per}%", end='\r')
            time.sleep(0.01)
        ser.write(EOT)
        if ser.read(1) != ACK:
            print('send end ask fail')
            return False
        data = bytearray(128)
        sendYmodemPacket(SOH, 0, 255, data, 128, ser)
        if ser.read(1) != ACK:
            print('send end pack fail')
            return False
        time.sleep(0.1)
        ser.write(b'\x32')
        print(f"\n升级进度: 100%")
        print("升级成功")
        print('upgrade success')
        return True
    except Exception as e:
        print("exception:" + str(e))
        return False


def upgrade(serial_port, baudrate, product_type, file_path):
    try:
        ser = serial.Serial(serial_port, int(baudrate), timeout=10)
        print(f"打开串口: {serial_port}")
    except Exception as e:
        print("串口打开失败")
        return False

    try:
        if not file_path or not os.path.isfile(file_path):
            print("固件错误，请选择固件")
            ser.close()
            return False
        else:
            file_bin = None
            file_is_hex = False
            file_name, file_ext = os.path.splitext(file_path)
            if file_ext.lower().endswith("hex"):
                file_bin = file_name + '.bin'
                hex_to_bin(file_path, file_bin)
                file_path = file_bin
                file_is_hex = True
            with open(file_path, 'rb') as f:
                firmware = f.read()
                print(f"固件大小: {len(firmware)} 字节")

    except Exception as e:
        print("打开文件失败")
        ser.close()
        return False

    print("等待设备重启")

    if product_type == 'TTL':
        ser.write(bytes.fromhex("FF AA 69 88 B5"))
        time.sleep(0.1)
        ser.write(bytes.fromhex("FF AA 00 FF 00"))
        time.sleep(0.01)
    elif product_type == 'Modbus':
        ser.write(bytes.fromhex("50 06 00 69 B5 88 22 A1"))
        time.sleep(0.01)
        ser.write(bytes.fromhex("50 06 00 00 00 FF C4 0B"))
        time.sleep(0.01)
    elif product_type == 'AT':
        ser.write(b"AT+CFG\r\n")
        time.sleep(0.1)
        ser.write(b"AT+RESET\r\n")
        time.sleep(0.01)
    ser.baudrate = 115200
    ser.flushOutput()
    filesize = os.path.getsize(file_path)
    filename = os.path.basename(file_path)
    result = IAP_Func(ser, filename, filesize, firmware)
    ser.baudrate = 115200

    print("升级完成!")
    ser.close()
    return result


def list_serial_ports():
    ports = serial.tools.list_ports.comports()
    if not ports:
        print("未找到可用串口")
    else:
        print("可用串口:")
        for port in ports:
            print(f"  - {port.device}: {port.description}")


def main():
    usage_examples = '''
使用示例:
  列出可用串口:
    python update_cli.py -l

  基本升级 (使用默认波特率 115200 和类型 TTL):
    python update_cli.py COM3 firmware.bin

  指定波特率和类型:
    python update_cli.py COM3 115200 TTL firmware.bin

  指定波特率 (不指定类型，使用默认 TTL):
    python update_cli.py COM3 115200 firmware.bin

  在 Linux/Ubuntu 上使用:
    python update_cli.py /dev/ttyUSB0 115200 TTL firmware.bin

支持的产品类型: TTL, Modbus, AT
支持的固件格式: .bin, .hex'''

    parser = argparse.ArgumentParser(
        description='固件在线升级工具 (命令行版本)',
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog=usage_examples
    )
    parser.add_argument('-l', '--list', action='store_true', help='列出可用串口')
    parser.add_argument('port', nargs='?', help='串口名称 (如 COM3)')
    parser.add_argument('baudrate', nargs='?', default='115200', help='初始波特率 (默认: 115200)')
    parser.add_argument('type', nargs='?', default='TTL', choices=['TTL', 'Modbus', 'AT'], help='产品类型 (默认: TTL)')
    parser.add_argument('file', nargs='?', help='固件文件路径 (支持 .bin 或 .hex)')

    args = parser.parse_args()

    if args.list:
        list_serial_ports()
        return 0

    if not args.port or not args.file:
        print("错误: 必须指定串口和固件文件")
        parser.print_help()
        return 2

    if not os.path.isfile(args.file):
        print(f"错误: 文件不存在: {args.file}")
        return 2

    print(f"配置信息:")
    print(f"  串口: {args.port}")
    print(f"  初始波特率: {args.baudrate}")
    print(f"  产品类型: {args.type}")
    print(f"  固件文件: {args.file}")
    print()

    result = upgrade(args.port, args.baudrate, args.type, args.file)

    if result:
        print("升级流程结束: 成功")
        return 0
    else:
        print("升级流程结束: 失败")
        return 1


if __name__ == "__main__":
    sys.exit(main())

