"""Differential drive integration for Mock mode."""
import math
import time


class DifferentialDrive:
    def __init__(self, settings):
        self.x = float(settings["init_x"])
        self.y = float(settings["init_y"])
        self.yaw = float(settings["init_yaw"])
        self.vx = 0.0
        self.wz = 0.0
        self.prev_vx = 0.0
        self.last_cmd_mono = time.monotonic()
        self.cmd_timeout = float(settings["cmd_timeout"])

        self.wheel_radius = float(settings["wheel_radius"])
        self.wheel_sep = float(settings["wheel_separation"])
        self.wheel_left_pos = 0.0
        self.wheel_right_pos = 0.0

    def command(self, vx, wz):
        self.vx = vx
        self.wz = wz
        self.last_cmd_mono = time.monotonic()

    def step(self, now_m, odom_period):
        dt = now_m - self.last_step_mono
        self.last_step_mono = now_m
        if dt <= 0.0 or dt > 0.5:
            dt = odom_period

        if (now_m - self.last_cmd_mono) > self.cmd_timeout:
            self.vx = 0.0
            self.wz = 0.0

        self.last_ax = (self.vx - self.prev_vx) / dt
        self.prev_vx = self.vx

        self.x += self.vx * math.cos(self.yaw) * dt
        self.y += self.vx * math.sin(self.yaw) * dt
        self.yaw = math.atan2(math.sin(self.yaw + self.wz * dt), math.cos(self.yaw + self.wz * dt))

        vl = (self.vx - self.wz * self.wheel_sep * 0.5) / self.wheel_radius
        vr = (self.vx + self.wz * self.wheel_sep * 0.5) / self.wheel_radius
        self.wheel_left_pos += vl * dt
        self.wheel_right_pos += vr * dt
        return vl, vr
