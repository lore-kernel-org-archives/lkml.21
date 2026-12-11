Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020885;
	b=CnMtAq7DXGCyLYSyTcaLYrNa9TFCJk7nu/6WIQNv1ga6namkOA1MaOnNbOcfcniJ2N4U
	 w4MwRXD0G9o/8JTZGtbYFOrITSaJFBbwUu7GudAH4zj/WyTYp3QwfryJfBc8dRjQu/GxA
	 3uEsFVItgfY75sIS6WtrYvouiBOWBHJESlEJQAMA6UjCA0d9STa4oeNNGCYbm+IaiBVwf
	 DRERKspSTP6cFVlJ+OveCQJv2qFWrPkviF7eFOJzdfZfbBZ8EE40oX5zVvxvDinwvkqGu
	 3s4S+gNK/oY3MfWivQuVdCcrSFtGUO33Q1HXQi8mlD12f4YiT4pkdgaSMsSp94oKNrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=T95QxwZVmfHRKCQU7sQvs3o5YSP1bVTg6WzP23oLQdU=;
	b=TyGDm4tC2qzDSFPQBY5C/KKAC10zH9stcA9IJ+9xQEeIW52J0QaZo4oqVpfkXE2kOYyq
	 mn2Unr1d7DepJrrupW7JNVOFEWCj9dupxZ5SWoAfP1KiVDXR3L8ST4Tq7dzRgzd8lS+L4
	 wlrrO8a8GHeAYOiU4BL5Ij2I4ZFwNHTW570GL+S7HOSg9wknB7mWS4cQV/EYY6Smc0xeE
	 rUTnotb68n4Bz5bSyOl384hfRo1PolEOOLPEwoWo7B1nrjJYvff/imrxHAC98yVSSqcni
	 hmfG75nNbZvbCWA9+PzgkHzc3kF9FhiE+U3Ta5TSfEcSYCcwqoch4/ybLxwXEE1nP+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AiMbmVYr;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BCA1606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 20:28:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BCA1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AiMbmVYr
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b61c698e77so75882c88.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:28:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797020883; x=1797625683; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=T95QxwZVmfHRKCQU7sQvs3o5YSP1bVTg6WzP23oLQdU=;
        b=AiMbmVYrupTnzqge+cnUS9HocNrM7da77e6v8X9jhRoFOwLYTSCahb+g2ZLS9hkRTA
         yjvuh+eP5xYZ08wgqrqbn8hakLXQ6Wszq7m5pQ9zxBrqNZXy2bDwqwiP2xtTTc0SEcTk
         YM7VZsTTVC/tUvoFJ41EOd5hcjsQQgY6ofjL26fGlb2IQvsAhf+Xhrvlacgywjd97x6o
         ZXz56UB7vKmhoXI+ecJG4fWqlcrwAjb2Wo2JrwdcN6Q8bR6rR+b2riX6xqknSNtHkU6j
         eoXuNPI+lLM22Kr+oiCEJ9fYJZGyfyRxmR0ddj0+AIOUmK3OquelHuZWztTZ1euVsz6q
         sm9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797020883; x=1797625683;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T95QxwZVmfHRKCQU7sQvs3o5YSP1bVTg6WzP23oLQdU=;
        b=azG/WVaoFDUZMjup3V3POxBRUkh764LeD93O+ELQ8QE4oDeu19R8Pdu7EGGoFFnNwW
         fp1CbfoGqraqhLQYueQcwuU2GqVZrXmPCMlBID0HSX1f4PaY5p5EVoYwu8S9t1JQs7YT
         ApdX7Ioqnufgf4YhYHz/0GHQV1kcK8bz2HAYS5IjWooZE878qF97YdjBnlGdAaiRaNEh
         CN0XBg5YisryON0BwOBVgXt/3nV/IoRCNpEP6qpbv0FQ6m0spEGDbmRbS21oVI1jr0cU
         lirkNqNbH8b/BHDic3P3kTS1WfPJVRQYdn8u05tiYIQDjU4x4uYUOLKo+d4KoK2r4HbE
         1xYA==
X-Forwarded-Encrypted: i=1; AL+hErFExbRYq+lj9c+Rc1yk3MrNk4PPH8L8f/43jBzgLrTJ4QnN8YRlgTeytTaoKQQM66MbfWt32ngctLp2SsU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/rpg35myJxR3TFUSHFU9wKCFCbw2RHZ8o1rSmvLu4NWCDwn8SA
	vruDVXPOxXfpyeaYiMBpx87Cb3/AmxZhlDKdb78h4kOnZ3U1mz4Gtc2I
X-Gm-Gg: AZFdTZdq92rqmkbQ9RZsVbmO0cIfY9QJdcMaDCpTddCnseQrk9KweK8Ejbp98k25b4U
	Cxvq1SiHUpJvR4UP0fAxaggQTGLt/P1TBIB4XP27XkTCKSL+y3X9RnyGEuPPrlAb3wVzBz23x6x
	FbZTzgotZtvDZHqbH/dVW4L8PbUHxFSL791MWtTxN3BYtFxCK72peCUW3oHFDqwuHhvzNHt6iN9
	he0rRU/caXjH9R65/hwK4J3gHYZieezffe7Hq6Y5u2UBLyifR/yVCI61qxw/Xq9W7um2Bjatwoj
	Tjw+p3R28tSDMWwY3SvHoLD3df5fVgwHo6yU5po8lt80MNEh3L5b2QGEQPXBcpgMHSHP0mfbXO8
	UwQOjTnyc9o5iYbrSP0ybAm1pIWXWJlTLuIRK6isaZRqolCKXZXs01i2+etdjxZujyiJme3Jmvu
	EYk07dLXtZlMfS6dgWysGLosKY1jiIWOAaey0LVz1uq5FhzoUC2o91LdXkmW9wXsaypFyjMADua
	hFa16zwTgpybQnwBZOt1Zehj6Wfb+x8SBgza5LLSRVz9hPpV6vtou7k87uvh05JnHMHSvYWM1Ng
	5H97cX3/LnRG8FUpR6iCsVs640DoPW4qIxQ0muASkPYnjcn1E3L/f7xXxlB1WzLw5hB+2G2meiT
	klqrQp3Vo7zWIqDfbPouGzPAH5V9QlouZ23TarW9nP0m+DyeO8bU19YAiwJUW+N60Jitszb8yFW
	xORry7NjtBLQ==
X-Received: by 2002:a05:701a:cc88:20b0:1b5:4596:8371 with SMTP id a92af1059eb24-1b620f41935mr78363c88.0.1797020883346;
        Fri, 11 Dec 2026 12:28:03 -0800 (PST)
Received: from localhost.localdomain ([2409:40c4:5c:8fde:4ca4:e194:67b3:5556])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b6204a7ebcsm615056c88.6.2026.12.11.12.28.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 12:28:03 -0800 (PST)
From: Ayush Kumar <ayushkumar2.0ds@gmail.com>
To: linux@roeck-us.net
Cc: linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ayush Kumar <ayushkumar2.0ds@gmail.com>
Subject: [PATCH] hwmon: (lm93) fix out-of-bounds read of lm93_interval_map
Date: Sat, 12 Dec 2026 01:57:57 +0530
Message-ID: <20261211202757.72180-1-ayushkumar2.0ds@gmail.com>
X-Mailer: git-send-email 2.55.0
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

LM93_INTERVAL_FROM_REG() indexes lm93_interval_map[], which has 10
entries, with a 4-bit field of the PROCHOT interval register. A value
of 10 to 15 reads past the table, and prochot1_interval and
prochot2_interval report whatever follows it in kernel memory:

  UBSAN: array-index-out-of-bounds in drivers/hwmon/lm93.c:706:26
  index 11 is out of range for type 'int [10]'

With the register at 0xfb the two files read 1685091679 and 7105653.

Report the longest interval for the values the table does not cover.

Found by running the driver against random register contents with
UBSAN enabled, and checked with the register set to 0xfb: 37200 for
both, and no UBSAN report.

Tested on Linux 6.8 with a simulated chip only, not on hardware.

The patch was written with the help of an AI coding assistant (Claude),
which also found the bug with a test harness that runs the driver's
own source against simulated chips.

Fixes: e46957edfb85 ("hwmon: Add LM93 support")
Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>
---
 drivers/hwmon/lm93.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/hwmon/lm93.c b/drivers/hwmon/lm93.c
index 161a1fdb5..a9f6f994b 100644
--- a/drivers/hwmon/lm93.c
+++ b/drivers/hwmon/lm93.c
@@ -703,7 +703,8 @@ static int lm93_interval_map[10] = {
 
 static int LM93_INTERVAL_FROM_REG(u8 reg)
 {
-	return lm93_interval_map[reg & 0x0f];
+	return lm93_interval_map[min_t(u8, reg & 0x0f,
+				       ARRAY_SIZE(lm93_interval_map) - 1)];
 }
 
 /* round up to nearest match */
-- 
2.55.0

