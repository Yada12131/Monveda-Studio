@echo off
title Monveda Studio - Visor de Logs en Tiempo Real
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0sync-monveda.ps1" -TailOnly
