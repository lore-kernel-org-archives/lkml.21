Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608716;
	b=UM5wNqZ8KAAQ/M+FIcCqt4b+UB2FFYX+qfNo7xKF07iJUI5cYRiBKgL945wPMV24xC+j
	 xkjpVV34sUvitAaUSL64ZnMdXkmcM1JCJQdnAIN2gPPciR7vfC2zpywFDleWxVq+IUpva
	 LQK8SmSRXkNJH+h49L2wQpAt29Mt0/vbiDBBqH0/BS1oiAVROehKDnBB5fYooTmykQ+hf
	 +oj/KAUrl9DcsHf9AesBfWkht/88f9HJf0XInGrIuylSVQbUflqVw8vJf4cxuDGJHBNBn
	 42hy9GLvSQUkn81RxO2XKoJ/+9RokB14BPWNog5wnTnLC9WstrA0BNz13W1BQQvhg/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=F/lxsybBQTOQvagg9P34wC/tCfXCLZFkxWWGmQBSMGo=;
	b=W2D6s9oy8zjLjvRVR4kbYBpEt0CnVWqKTMgh5Zym/6I9yL3/gQqTuXSjFlLfGW4KxTmT
	 PIBaGpCf8fwXlb8rXC/JU55MEONHvYm6OyhhU2pBKAhWj/Y/CAX9nvmtnQb6wFZ0wmJ/B
	 5JURWha9l8v7kY4EVExxI4LoXJ+j0DEWZ5GJ7a9E0uZ/iPR7IFipyGowTSqSmuBdKSIP8
	 Ph0RcSm+frFOLNdWkqF1TDhw8ahz44TN/9D0B5fIWFIkFAYTlovYscDfoJdEO4QGAH+jC
	 8aEsFsWAERs+cef1CcaX+FPgT1L6S893mqeVLo/hHybTcGvxf780AX0t4LJXCO03yRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZmFjvze6;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA76E606A337
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:45:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA76E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZmFjvze6
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c599178442fso11952466b.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:45:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797608714; x=1798213514; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F/lxsybBQTOQvagg9P34wC/tCfXCLZFkxWWGmQBSMGo=;
        b=ZmFjvze6cOqgP+eZq1qPMqo/Rdz3aktAE4WTRIDYnTM9vxYAdmSZpYyBSfj8IIlQsc
         hDJx4wh+9Cc3e17kQbnXnRrgINHO2qvGWASa0IobRP2V9s1mdyPTNO99qVdRoIc0P/3N
         0ujWO3CXlJfxm5n+5K7XbCfZmaaIZcC9SHT1XhmDiDEQXNP0GiDZRHGPgDbq8TQ6mO2b
         mMdq227Sa1hn25ZQ+nW+7cZMaCmt27T2g4I6mqBF8vrWOGtxO6MQHleLVvux+mIHvU7/
         uHeGRhV8oQP8xmxGgSHu6sFHkUHAUna2oAInQFpZM69h0hbQPDGkoUha1l62w4cU0kOv
         DmHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608714; x=1798213514;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F/lxsybBQTOQvagg9P34wC/tCfXCLZFkxWWGmQBSMGo=;
        b=GyDLE4Vwgphz7mOS/vAw5sid2h6mAQK2wHdoIqOqJEblzlSH8Zn26XBLcpAU3++k36
         TED+FH05HXLaUe/kK8c43bOERQ8mej+f29zAA6MJ8CI1/LfMSFYJayVG602smk/DwuQO
         IzW1XsnwEb6zc+cJrNXj94znZ3yMf+N5F6T6sZGvWOyhfe1ayZUZMGne7u6rRm+i3//g
         aNqMnwBRxgVxlzxmmZdftwaEgOnLYL0r0iReUJfAMd4H2kPrCynf4NkwlFioCgVzBlqE
         Mx9qk4531FJFM8wia3sTmZPREMczroBaJ3HRxeO+1Y2RPeKszJR7IO+LrCVL/4Pa9mOZ
         9bXA==
X-Forwarded-Encrypted: i=1; AL+hErGakYKWlUyvW8/5pplyDA1uKeiy11Sszcv7/NPtGdwgE+0Ga+uGLrDY2zk8MhUgYOqkZFOrTWfmYB1EAzs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWOEOhSv1KBlQx0Rd1YKobpKf9I4mCWyppymsGSBFlrSAKTCJc
	rrImJYOg7aNwxbjxsJos9bO/7zHVyjY1cYmO5ZwrAgQkHCxDQwYFG0eI
X-Gm-Gg: AZFdTZdRQtK8TX7vswzzPWX/TSZEWm95F6LV6vP/k1qk+dL++cbHqhYZ7Yv4Qi/S/Dj
	VBmAiqydkhecXX0ylcK/N1jpBQCK0a7D+njsC1bT7CnOFd7eOtOk9CpCc7knM0nZFEFqtCb4QA3
	jjEZknoyqwG3mxNonl3FZILe/tKZn/oEas7GLQaQx3d3aBbOHikHZldRM+gmo9h/EZhFh5rZJax
	lm1ZKpFuTRCNH6Wy/LcSPufNVxRpyeDfRGeZwHJ6qxGZ/QYNG3vtZ/rQ9cp7CTJ2vrEdGobaZ4x
	Z0Mk/d9TZHx1N1RvIO82cGGNZ/KOpaJSj1CI450EHwLoUfehIf6XdCT3gZzJpKfJ0Wlna+Zvuh8
	vZW1VVsseCdJ/0ziUmQRQ8SvmKi/zxs6296eZGZJcTTBk6lv8Us5+BmjNFks/wY6L57isxUbJ3k
	ZHfGsJPhNxw26OWHPk6MqBiXOR9X0zesL4fxv//76Dx+qBbrAnI6HAoWFOgl23BF4FKNIVyjWGH
	QVNgkG53M+RQYQWAv14mA6/qVkDB51QvIeCZTiYK8bKFkjXD3jhIa2GaF2cUgjMDFaSQGGKRmeU
	SOE+1SvuqWQGp5oL+O2/zjkH3voesCXkytBYIszfARZnjamjJrH3uC5f8DskLs/aCr6wC8BrU6G
	+
X-Received: by 2002:a17:907:e153:b0:c56:b13f:3d83 with SMTP id a640c23a62f3a-c56b13f3f23mr281940566b.38.1797608714036;
        Fri, 18 Dec 2026 07:45:14 -0800 (PST)
Received: from lfs508-Zenbook (iitdrt.iitd.pan.wroc.pl. [156.17.90.253])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56c1cf8386sm62549066b.60.2026.12.18.07.45.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:45:13 -0800 (PST)
From: =?UTF-8?q?=C5=81ukasz=20Sobala?= <lsobala1@gmail.com>
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Hans de Goede <hansg@kernel.org>
Cc: Ahmed Yaseen <yaseen@ghoul.dev>,
	Corentin Chary <corentin.chary@gmail.com>,
	"Luke D. Jones" <luke@ljones.dev>,
	Denis Benato <denis.benato@linux.dev>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?=C5=81ukasz=20Sobala?= <lsobala1@gmail.com>
Subject: [PATCH 1/2] platform/asus: asus-wmi: Report the GPU fan as automatic after probe
Date: Fri, 18 Dec 2026 16:44:55 +0100
Message-ID: <20261218154456.1745097-2-lsobala1@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218154456.1745097-1-lsobala1@gmail.com>
References: <20261218154456.1745097-1-lsobala1@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

asus_wmi_fan_init() asks the firmware for automatic fan control with
asus_fan_set_auto(), which writes ASUS_WMI_DEVID_GPU_FAN_CTRL as well
as the CPU fan device, and then records ASUS_FAN_CTRL_AUTO for the CPU
fan only. gpu_fan_pwm_mode stays at zero, which is
ASUS_FAN_CTRL_FULLSPEED, so pwm2_enable reports full speed until
something writes it, although the fan is under automatic control.

Record automatic mode for the GPU fan too.

Found on an ASUS Zenbook S 14 (UX5406SA), where pwm2_enable read 0
after boot while both fans followed the firmware's automatic curve.
That laptop has only an integrated GPU; its firmware still provides
ASUS_WMI_DEVID_GPU_FAN_CTRL, so the driver registers the second fan
as the GPU fan.

An AI coding assistant (Claude Code, Claude Opus 5.5) found the issue
while comparing the driver with the firmware and wrote the change. I
reviewed it and tested it on that laptop: pwm2_enable read 0 with the
unpatched module and 2 with this patch.

Fixes: 12ff4c803d23 ("platform/x86: asus-wmi: Support the GPU fan on TUF laptops")
Signed-off-by: Łukasz Sobala <lsobala1@gmail.com>
---
 drivers/platform/asus/asus-wmi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/asus/asus-wmi.c b/drivers/platform/asus/asus-wmi.c
index eccfe23f12a1..15d2c5b7e5be 100644
--- a/drivers/platform/asus/asus-wmi.c
+++ b/drivers/platform/asus/asus-wmi.c
@@ -3519,6 +3519,7 @@ static int asus_wmi_fan_init(struct asus_wmi *asus)
 
 	asus_fan_set_auto(asus);
 	asus->fan_pwm_mode = ASUS_FAN_CTRL_AUTO;
+	asus->gpu_fan_pwm_mode = ASUS_FAN_CTRL_AUTO;
 	return 0;
 }
 
-- 
2.53.0

