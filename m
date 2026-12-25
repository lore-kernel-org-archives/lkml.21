Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.247
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798217706;
	b=aQuZwtSkq69ZFLYWdK/up2mCKVWkm+wQa4dfWVXyciR3BYBDQ27amCCu6kI7Q8Xxpk6T
	 PMWiRK675HVNUD5Nf+h01eGuMW8QVRRSOMKb3edbLuvAqug39bX4s4IQ1mWw/XIBXZ+xV
	 l3Q2McQ3Az/Q4XuAOhj9cJZLhDfm0tOSGSkoiJUm/AmDN5a1TnOQs4usWoAzouDDAOdly
	 dtG95siBX4GwkeJ2KTJT7lTpuEt7HOOdH2x+BSSuJyWIAPC6xVyO5wsQtyi+3Sbf7kK29
	 ZM0Y0jXz/hglKudJTjdtQFNuDJQoe3HRANUfcwNt6Qy31Z1R+J7oB5lWtcioBU8/qGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798217706;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-USESPAMBG:Sender:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-OQ-MSGID:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=dIzgPNEYh9tXDanhJLNKoe/CKGYub/M9rTyUVZBj+FI=;
	b=t8RPvdFbI2SQxBvMZVZZi6hbKrg9XKZRENand0jJLdp5uCCvTcqCabxP4f2REeLwljwi
	 Dm2GstnfpG/rK0exRbLu8B2szHPIYE5U9owIGb8WEKbhVwHrpK3JY2dOjgDtbTUKKCZ5b
	 omMNTgp3QsAmljcToMjyNHCZ3Qcqd86M7hLm+VDai8W6gBWnChV+9JniCURGN9sBtOOk+
	 2S6pSvh9PLAv3JRTO+0Y7cBP/hEQHpmpVtHNyeSpkQLhY8+n0Li6P983TtN+ggDvldjnQ
	 IiRGEdt93ot8eRGV1ZteV8h3JiIkWMcQIPghMNu+eKrS6Cm/pn0RblhAVaKokqE5FNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vip.qq.com;
	spf=pass smtp.mailfrom=vip.qq.com;
	dkim=pass header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=Xb0enUaX;
	arc=none smtp.remote-ip=203.205.221.247
Received: from out203-205-221-247.mail.qq.com (out203-205-221-247.mail.qq.com [203.205.221.247])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F0B9606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 16:55:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F0B9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=vip.qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vip.qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=Xb0enUaX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vip.qq.com;
	s=s201512; t=1798217696;
	bh=dIzgPNEYh9tXDanhJLNKoe/CKGYub/M9rTyUVZBj+FI=;
	h=From:Date:Subject:To:Cc;
	b=Xb0enUaX8Lgd3xqNGFYtsxXhhVmHJ4SIM4bRRizJ7z9tCkMVcHcw/8LsxLIofyuQi
	 x0mabq3m3kz6JEUVI9ZztrCFMsnBDNv34xiKkjlZ4HN0173r8ReI0Pltiljl1QgsFu
	 0l2ob4SwHUSNVsy2AXW49JSzypwScyWoPWKKfeVE=
Received: from localhost ([122.4.102.198])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id DB63326B; Sat, 26 Dec 2026 00:54:54 +0800
X-QQ-mid: xmsmtpt1798217694t67mcodpf
Message-ID: <tencent_E2402EC259496252472EC2C6B0759DEEF308@qq.com>
X-QQ-XMAILINFO: MDbayGdXPuoetFqmcQn4/SGowXEssw4el7/OoJrB7aDxr8F976WORbZnvoPCYD
	 1QSbywS7m7pUUWNqS0ScZ2l05qUxOwL1oYZuxU9VQwHflD6OG14lOB4N1fhhdgpSnF6N85NL8Vq9
	 pp4m8EBaFBuDeQDxbwIRZwKtL2185cJ+FNNaEzTkVRDt+/Fv2hfV6jgnFU4Zc046TDjhrwQqSY/Y
	 YTc1/JRcrtm4nwg7odkC0fzXs/TFs9CmVvIU3i4F9QrrXENP8s8NWmeETV63kD5J4jaRvmi5VitM
	 HF22Hrus0/3/SVh9LhYV/xW6qNMeXUI3XdMNhs5m++1OJvq1YBnXtEj5IpXUhsV/yntoIwRrcdmB
	 AXScley3nMbqgZCBpNhGUwN/Pfd7BAz/pGkXVMwbCToHdO7Yn5v+X9AgFijoZdxcfLLkHbYY1fRi
	 WO7sZAr6bc56GgIzaulnFLBdmOykKtYywOrGbjxD63FLZ0Ai013BoxEegKN05pGjIn3yKsS/Q7Cz
	 zrkm7i7/i6wXS7Cbu7YGYtsc/1IGtOp7zUh3R7z4JH03JA8DyFPJ71PcGWT673/c8QGJhsKR1MrN
	 aWO3z5IlvD6c/WLXmu+Ew9eAwtukTfRW3rWUEQCock3YAW2GxOLiCrj3dTLrmEgx5sIrSkrdTJkO
	 KMF5l9jFv7CESkkcpBM3vDX6dhHR4Ar1MGhC58D9IQc6MDgk1zvk0O+eb2kbfjIZ2d5vv/NoYLyb
	 IqY5gtBHJseJxoXTzfX8SNTuxi3zhteQp5/rrGHbL3XOGUekLJd0AEuzCUAbzKtQbhqo7LoFiDRW
	 tDu2Oynh+aOxj3nZ2D8oerYDcBvQSDmIQFjg9+U/gKTZltjasXTaGtpYYVYXJlZ/eNA7bkpenJke
	 UMHZuhZmohg0iIGmF1os43oRrIJHlG4ibjYQTibSWNuFYL7Aoo2oM9qDuG+NcSXmM8UaI691J3iJ
	 UYQJQNpPkXIZmCEJd319Z2plW+Gd4smv3EmL6Ucixcc9i7GUq2U4b1FFuC5OfKXwfL6pdnuOwERN
	 5uI5/DVXFTQ0mwU9J5wNo2U8/S9Cgsp4wHMlbkNu1liQk6/KVK2NGx2s11+KOpUntaJ36J/Okr7t
	 sP73djcbAr3sFIuro=
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-QQ-USESPAMBG: true
Sender: pnut@vip.qq.com
From: Ruiqi Liu <Pnut@vip.qq.com>
Date: Sat, 26 Dec 2026 00:54:53 +0800
Subject: [PATCH] drm/panel-edp: Add ZTR ZTRH140FHD09 (Cool Pi CM5 GenBook)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-OQ-MSGID: <20261226-b4-panel-edp-ztrh140fhd09-v1-1-2eb8f4c99892@vip.qq.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yWMSw4CIRAFrzLptZ0A8wnjVYwLPo1gFAmgMU7m7
 oIu6+VVbVAoBypwHDbI9AolPGIDfhjAeBUvhME2BsHEwoWYUU+YVKQbkk34qdnziTlv2YqOj3J
 cl1kaIaH5KZML71/7dP5zeeormdqD/aFVIdRZReP7dFelUoZ9/wJHUuSQlgAAAA==
X-Change-ID: 20261225-b4-panel-edp-ztrh140fhd09-f13839658c28
To: Douglas Anderson <dianders@chromium.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, Ruiqi Liu <Pnut@vip.qq.com>
X-Mailer: b4 0.16.0

The internal 14" 1920x1080 eDP panel of the Cool Pi CM5 GenBook (RK3588)
is not in edp_panels[], so every boot produces the deliberate WARN_ON
splat in panel_edp_probe() and the panel falls back to conservative
timings:

  WARNING: drivers/gpu/drm/panel/panel-edp.c:829 at panel_edp_probe+0x38c/0x568 [panel_edp]
  panel-simple-dp-aux aux-fded0000.edp:
      Unknown panel ZTR 0x0013, using conservative timings

EDID, read over the panel's DP AUX DDC bus:

  00 ff ff ff ff ff ff 00 6a 92 13 00 00 00 00 00
  2f 21 01 04 a5 1f 11 78 03 ee 95 a3 54 4c 99 26
  0f 50 54 00 00 00 01 01 01 01 01 01 01 01 01 01
  01 01 01 01 01 01 c0 39 80 18 71 38 28 40 30 20
  36 00 35 ae 10 00 00 1a 00 00 00 10 00 30 3c 43
  43 0f 00 0a 20 20 20 20 20 20 00 00 00 fe 00 43
  53 4f 54 20 54 39 0a 20 20 20 20 20 00 00 00 fe
  00 5a 54 52 48 31 34 30 46 48 44 30 39 0a 00 4c

  Manufacturer: ZTR
  Model: 0x0013
  Made in: week 47 of 2023
  Alphanumeric Data String: 'CSOT T9'
  Alphanumeric Data String: 'ZTRH140FHD09'
  DTD 1: 1920x1080 60.000000 Hz 16:9 (309 mm x 174 mm)

No public datasheet exists for ZTRH140FHD09, so the timings are
deliberately cautious rather than datasheet-derived. The conservative
fallback sets unprepare=2000 and enable=200, where unprepare=2000 is an
unknown-panel safety margin not used by any real panel entry in the
file. delay_200_500_e200 keeps the 200 ms enable delay and 200 ms
hpd_absent delay while using the standard 500 ms unprepare delay used
across edp_panels[]. A shorter enable delay may work, but has not been
validated here.

Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
---
Testing (Cool Pi CM5 GenBook RK3588):
- Static / compile:
  * In-tree scripts/checkpatch.pl --strict: 0 errors, 0 warnings,
    0 checks (8 lines checked).
  * make ARCH=arm64 W=1 drivers/gpu/drm/panel/panel-edp.o (GCC 14.2.0):
    0 warnings, 0 errors.
  * patch --fuzz=0 verified clean against live torvalds/linux master
    and drm-misc-next (0 hunk drift).
- Live physical hardware verification (Armbian 7.3.10-edge-rockchip64,
  in-tree patched panel-edp.ko loaded from initramfs on clean boot):
  * Boot log confirms:
      panel-simple-dp-aux aux-fded0000.edp: Detected ZTR ZTRH140FHD09 (0x0013)
  * panel_edp_probe() WARN_ON splat eliminated; /proc/sys/kernel/tainted
    dropped from 512 to 0.
  * 20/20 DPMS off/on cycles via Mutter DisplayConfig PowerSaveMode
    (10 rapid 0.3s-off cycles stressing the 500 ms unprepare guard +
    10 normal 1.0s-off cycles): vcc3v3_lcd regulator verified to toggle
    disabled -> enabled on all 20/20 cycles, backlight stayed steady at
    511/1666, 0 new dmesg errors/warnings/AUX timeouts (dmesg line count
    842 -> 842), and human visual inspection confirmed zero flashes,
    flicker, corruption, or turn-off/turn-on artifacts across all 20 cycles.

Tool-assisted development disclosure (per
Documentation/process/generated-content.rst):
- EDID capture/decode, public datasheet audit, patch authoring,
  static/compile checks, and 20x HIL DPMS verification:
  Antigravity CLI (Gemini Neon).
- Independent blind pre-submission audit:
  Antigravity CLI (Gemini Carbon).
---
 drivers/gpu/drm/panel/panel-edp.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-edp.c b/drivers/gpu/drm/panel/panel-edp.c
index f7add22cc..db6589917 100644
--- a/drivers/gpu/drm/panel/panel-edp.c
+++ b/drivers/gpu/drm/panel/panel-edp.c
@@ -2215,6 +2215,8 @@ static const struct edp_panel_entry edp_panels[] = {
 	EDP_PANEL_ENTRY('T', 'M', 'A', 0x2137, &delay_200_500_e50, "TM140VDXP15"),
 	EDP_PANEL_ENTRY('T', 'M', 'A', 0x2139, &delay_200_500_e80_pu100, "TM156VDXP25"),
 
+	EDP_PANEL_ENTRY('Z', 'T', 'R', 0x0013, &delay_200_500_e200, "ZTRH140FHD09"),
+
 	{ /* sentinal */ }
 };
 

---
base-commit: f0457033b41dc8e59db6532666f1f9024c1b4418
change-id: 20261225-b4-panel-edp-ztrh140fhd09-f13839658c28

Best regards,
--  
Ruiqi Liu <Pnut@vip.qq.com>

