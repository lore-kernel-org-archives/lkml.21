Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798527670;
	b=F1fHhbfULNkQa6hamEImTBQjXuFfesB8nxuhRRz+/VrxN7WT592/AkKvzPZJvKEE2P9C
	 u9h/7ZOfrhEKw8ykdPO7oAzYxQqDeInDLSFoTA4mCDvbhcvWkl1BuXsFLgFLn4cLHAj2O
	 gGYN2mH19rWQDcXzIaH9K4gxqJbqDkfFDwpMn4sxR8DVCYsoZ1RWu/ADj8YhYsBNH5LFM
	 2dg+Cge1chzcJCfbywBv+Pt4hqnxP/BXRPJ/dBRtfgyfwKNvrZzRFMLL+7fIQ1DxXlZw9
	 1BkERueO7cwKb8d/MH9TPV2p3e9oDZmn1w//h9cHDYQ+adKOIHn+U09s/GsH8KscTNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798527670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cdFutoTF2WYZyT7rj5X5GAG+6x+H9fI6CyIcmwawlLo=;
	b=a2p2wMVbSjA3kM2tz9hNxWVP9/K7zUnEjhwetFS0Tqopu+y+3KI5zYDctCX+ekCE+o0Y
	 FvjCMT5e4XTjwT/sfeCi2m8Sj64JvLDCNSZ140Psjin/PXqaekPhpNXdImyVref8gDeYW
	 9G9M1EEtEUTLbXOEjTlXbAz1TZxYYTBxt9hl1Sni8gmA0H090fCYBL/HCAKVpAnRcfy93
	 3hCUX2mh+GyWX2E/I+GTdfJM6tAhgsaRbvs/FqXBiOOjV2aa/evZANPkRaCZLvbzIQ4OQ
	 I0i5ShRRpzZC+SZFK2YZUtYuP3N9amtzSIRa7Gni7vYSXT62LNXB+19mxrSEQ56mSyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RYV6pKF6;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B533E606A684
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:01:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B533E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RYV6pKF6
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38aa42d64daso10065692eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 23:01:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798527669; x=1799132469; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cdFutoTF2WYZyT7rj5X5GAG+6x+H9fI6CyIcmwawlLo=;
        b=RYV6pKF6PIlC/l5JQe1YO2/VvWFrGuXR60KRzwiioMn53cfPy5aZAqF7yVSHBugAPc
         Kik45MxWFLvO9VVMZ6bESC7s4kFee/SscVNsX5S61V4jpSdFbONOMzwxGo286EQ/OcBo
         I6UeMFytxqoe2+/sITVL25RPLS26VAaLb+hWLIO+ie++0cjjEXibcJRmoIOQZHVZ3mSH
         FGmPpbzDIrpoNL0MVjsYPqITzP+pf40AdEK2SEnFmDrV1IgTB1c2YkqPkmtpSbeIaN1U
         ywBETie6U75TQxp3BFaB+gczi9hLK48q2z2SR0kwaXVPq7WhuKSGQjDLOtT7DKGhb9Ek
         PE+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798527669; x=1799132469;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cdFutoTF2WYZyT7rj5X5GAG+6x+H9fI6CyIcmwawlLo=;
        b=oTRVwaDNSJ+nw144LSjk+VDML2kyCLU4Mf0q2cS/CSK+gCpZG4urXh9rM9SQRoFd72
         VepqnoBbn079vU3I1H8dfbI+t/0HrdtU1qmtynsCht1dyJ59YIuZ3GtAojN1fn7doD/Y
         1LSY1D4S90X86ypJlkLaY6rmVBPb2yf5VjvcYnBowOcTsLzJXf6i+dxuaMtc4eHUWpNI
         WUAhwA+AwCQUfmZOAvyF1Y1v55ZUoB8GUJYSfYjP/tApQZXDHW0HLCjCKaShpfHmDW00
         yJwSY3DcYE27sr0tm4Cea5FN5aXcvNhP4sGkrAfg46dIe2nURpIcOKXt8M9wwUkWdZ5j
         pSmg==
X-Forwarded-Encrypted: i=1; AL+hErFTi7Rmb7eWs8j6CIe5XLuMHuaevqzAG3VdlGr7mWlNy05BC9LawZzLHrLMMFpdEmgkGwbQZNhzr3pyFEI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnkVNSWDnTpyhxOGQciGVypYz0EZZTRgxMStocN7CF1dHPhrjp
	2BVPMpH1wDu1XXVYs0UMdk5qo1E6eFW0f13W/VPN4GqPIIdzzu97hs7I
X-Gm-Gg: AZFdTZdf04GBpv9Rgf18gb5ZVFyc/I/vBzvYmH4g7yeT25Irku6A6Zq7MATixWDLzF9
	MDiB0qWaLOfSAQnfmU3iaIgkHszil2bcQElEVKoFi7u4SKWv4DK9hyfP/8QRt92rzV93aPIRIgV
	epJmxjMUbhlDOePpTY0TRXRICWVbCYXOpHWhE3BbT9+Bkra8X2KooFsLKMv8hg+jANtG6CDbbZw
	iZX0BInFCCb8oC7uQSQDzdSSUKCsQ7XNNCbKz4H9g53JaEYV0wWzwWI2yKfNyCjb7yzNxC0ttlI
	VJkrW8z3vRzFALDdUzPg4hw992wt97yVCxsax0TuPkaJsDBrrjsoXJcdtqzyK4qGy4dftu+KQts
	UrsMiJc8tMltz158+uJonpf/iTY6R4/FwSotPaEvVE5GsOeNknF/sGZB5zjdMx3bC4gh9TNDHGf
	SitVjsgLz6YQWA9o18HMulm4YPGqsXPupk36SuhEz5bRKmOu9OteojQHR3byBzkDmTEov7uwSc1
	WEKkBo5TPKQWOb7H1Nf6lnNgGWkj1dZS3UnwtxIOYOttUwPGko3fv7DFgIponq6wq/BhgatXZUM
	Ng/9nMkkrPZ91Uoo+XLOK9mOz0G6QJghjRsJIBkvqlNPYuP/ALCjzvnlEY69aGRe5sU=
X-Received: by 2002:a05:7301:e26:b0:38a:468a:3b4e with SMTP id 5a478bee46e88-38b182ceeb8mr35182230eec.9.1798527668332;
        Mon, 28 Dec 2026 23:01:08 -0800 (PST)
Received: from aaron-m75q ([188.253.120.162])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm95240158c88.10.2026.12.28.23.01.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:01:08 -0800 (PST)
From: Yaozhong Li <yaozhonguwl@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joseph Chen <chenjh@rock-chips.com>,
	Chris Zhong <zyw@rock-chips.com>,
	Zhang Qing <zhangqing@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kever Yang <kever.yang@rock-chips.com>
Subject: [PATCH v8 3/3] arm64: dts: rockchip: fix power-off on Firefly-RK3399
Date: Tue, 29 Dec 2026 15:00:25 +0800
Message-ID: <20261229070025.647-4-yaozhonguwl@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
In-Reply-To: <20261229070025.647-1-yaozhonguwl@gmail.com>
References: <20261229070025.647-1-yaozhonguwl@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The board can restart immediately after a power-off request. The
Firefly-RK3399 rev. 1.0 schematic shows GPIO1_B5 (PWR_HOLD) feeding
the RK808 VDC input through R78 and D3. GPIO1_D0 (CPU_DET) goes to
the board MCU. The MCU also controls VDC through PWR_EN_SYS.

The current device tree assigns GPIO1_B5 to the backlight. This
makes shutdown depend on the backlight driver deasserting the line.
If the driver never binds, firmware can leave the line asserted.

Use GPIO1_A1 (BL_EN) for the backlight and list GPIO1_D0 followed
by GPIO1_B5 in the PMIC node. This follows the vendor kernel's
release order and 200 ms delay before requesting power-off.

Sashiko flagged the unbound backlight case. Claude Code and OpenAI
Codex assisted with the investigation and patch.

Fixes: 171582e00db1 ("arm64: dts: rockchip: add support for firefly-rk3399 board")
Link: https://github.com/armbian/armbian.github.io/blob/main/board-schematics/firefly-rk3399.pdf
Signed-off-by: Yaozhong Li <yaozhonguwl@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3399-firefly.dts | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts b/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
index 3d22ae64..7932b7c7 100644
--- a/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
@@ -27,7 +27,7 @@ chosen {
 
 	backlight: backlight {
 		compatible = "pwm-backlight";
-		enable-gpios = <&gpio1 RK_PB5 GPIO_ACTIVE_HIGH>;
+		enable-gpios = <&gpio1 RK_PA1 GPIO_ACTIVE_HIGH>;
 		pwms = <&pwm0 0 25000 0>;
 		brightness-levels = <
 			  0   1   2   3   4   5   6   7
@@ -343,6 +343,9 @@ rk808: pmic@1b {
 		pinctrl-names = "default";
 		pinctrl-0 = <&pmic_int_l>;
 		system-power-controller;
+		power-hold-gpios = <&gpio1 RK_PD0 GPIO_ACTIVE_HIGH>,
+				   <&gpio1 RK_PB5 GPIO_ACTIVE_HIGH>;
+		power-hold-delay-ms = <200>;
 		wakeup-source;
 
 		vcc1-supply = <&vcc_sys>;
