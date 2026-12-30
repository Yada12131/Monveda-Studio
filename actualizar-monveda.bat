@echo off
title Monveda Studio - Sincronizacion en Tiempo Real
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0sync-monveda.ps1" -Watch -IntervalSeconds 30
