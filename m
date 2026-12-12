Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097770;
	b=ZNQpGRG6GWSZGN19Q3HbUMnSLU5NXdjOzKOjA+q6bVCdDbLNdwssKdVcUcvyQ9yU90Gv
	 xouxMVKhqNr3Cy1JmrPrGYeTBDNdB373r3Zx0wq4nwIVLXO8gHQP8trXVCu/a/SIDXYl7
	 dKej1ta+++vZHHWv1mdbtJoounZ+GwV8tu/PV/nxoU5HZwLICMw8YrBouuP5k2LIFz/Lf
	 wEcgiKZUxIU0fpOZDvWsb72efeaLKlpoVm9eYSLOio8KfXmQ+aWnwRxT9X5XNbmM/Ad/2
	 GhLZ/QoP9VylS820R1w7wyE0+VXE3B5O7vjxQRjCrEONy4mgK4uAsODQSA3oHPxJeog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VpNT1kQpnisvUYPJb3QHGC1maaT6D+s6csp1i3KLvkg=;
	b=zX1q6jxlMYY74A3SkA19ekyYU6RMOXPN1BbwmRhbLltxLTanC1SHkVjjYkQPW0GMpyKA
	 fVDvxJ3dFO/IkF6TV2CZ+4D53jKyD8jdQaOCuYPRSDKWGyB/VGn2jaYlOmAvf6N9ktj5C
	 MIujoSiPMld3qY3haXacJ/jO8HnqMCsu4kgsz5Uh0o5zWTLeza1W+3Zwtf+3yDXPy9g0Q
	 G5ktJfwSQdU6zsNGpZ/hFrA4BJJuFXfq3WT1MQe8JEZmmSYVezQZRirrUcJY18tq+LIjA
	 9qF+xbDGaVAMivcEAc5zcSXmgKBMcghVVUoAXo03V2oF/mH++kDoZirPyIBTsK5XvmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J79bgtNP;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67A2A606A329
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:49:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67A2A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J79bgtNP
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3869f03af6aso1992753eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 09:49:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797097770; x=1797702570; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VpNT1kQpnisvUYPJb3QHGC1maaT6D+s6csp1i3KLvkg=;
        b=J79bgtNP69JvLP78hOuB23g5hjk3pfLzrsSqimMqA5cUSlKu2+RTcYB7jeXrcIeMma
         +xJ83A9o11Jccq76PifnMApub9VL0F2rXE3VOjRHh4w6/H43+viO7b8025sI4sOtMQok
         q72ntLtysy2chQyfTAhlUoutD5XAVB/jj+aRHM1jROSWXAInEWGYT2MpwCo599n7a9hw
         RF4wH5GYgZ3iEhNmf6+ZzrrsBNj/GG+rnJ3xRy8Q4Ymz8r9JdFFptrN3h2qo4XxMkYrG
         3ZC5F22iiITlXZkwdNJb5Sh24Sy4ElySLl/5iVyWmI5gcNQlM2q/JewVtg9V3xT+9De4
         5CKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797097770; x=1797702570;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VpNT1kQpnisvUYPJb3QHGC1maaT6D+s6csp1i3KLvkg=;
        b=WMT2qTvx2NL9/BOkIJGHtkNuqWuXMJqGit1Cid36JaNdiXHD7ETKRKilenkymtNfPu
         DWmZ1LFw9rmTlWSrYHyhui21hUNQ0BI2is5GaU8u1e1BHmaixlIl512f2aTKXb6fBbrx
         i83rpavl4V80Ivargbv6OzAaRafdImgy9QTAu66W4MTz4FYjmupomrlzDXPUzBByxAbL
         OoYtvAVb3hzfhY/ysm6kjX75kRYARCrfhBhVhq/PrAUIex/Ao1bVM44DH54VU3GUtMeT
         u80XiZuBfNzUdM1RljwVZAkAGF7tcaRcWxpWnH27wkhkPKgcc2bxbu+Kt1YyF4Ezqs6t
         1w/g==
X-Gm-Message-State: APuU4Z+b8YaEJiNq5CqsRjwDEJ0na/1Woo+3UOSK5Zg/22mWw9Mts12i
	FF8IYUinsOIDhSHbDe4G0MLCLArrWI0nH1M41JwmVj6rx7N5po/ogWrJ
X-Gm-Gg: AZFdTZd37lt0gIE18mGdT72hZhff4Olwnumh7ngJuSVyYAE+t2PkO7s5VZMLuCrYYpe
	PGAWte2xCsQUHebQbj9kHl3R2rWzCu30oUZLQxpkYajICEASWZQEpsFopG8D1Vh3yelKbDer4xJ
	+o/DqvHsY82SUshD7MqxlR+2xMPajdjOKLfFZ1NewgW43+keWqkjd3fquEPquVwM8XZLrBNo37l
	EsgJOEkhb44eFeWWBtYqlLM7J/LLAesJiapq1A64+LzWSPUw87zqH76nY6I7ZFfe9I+hR7Bbol5
	SwrPxZ7l9fmx0BtMNIs0xBt+hPR2VRQPfi/Htb3VsTqjmLJv6YZej44wqoegPEFGXHAF1DUbu0S
	Mi6GmHmfy57C5rEF1zXTOPvYL41QthJhJdgQzETkTIVB4xUYU4eV2wNrEK90/TT8uNSLX4EjPmF
	/Tx68R2wNxH09h6JM9H+e9oG+dM60VHAURZqECtbEXC3LIozlJljxskUxilOI+njEFPKNku8yES
	Gb4aV9eaHcQySRfX9zEOakbcWotRrDzSW5U8+Fzl1aq+/sN3iHmSzo5s0A2HY3bStRBuz2aRa56
	3OJDmHBD4k/Md7Z0PXlLmAoRWm7UpG2FwXgU/EFFMxkLEFcpEoKznmDXqodj8d6js+qM7qZoTj8
	=
X-Received: by 2002:a05:7300:ce85:b0:386:d466:51f1 with SMTP id 5a478bee46e88-389f4879f1bmr2205675eec.4.1797097769603;
        Sat, 12 Dec 2026 09:49:29 -0800 (PST)
Received: from localhost.localdomain ([2409:40e2:1a0:f106:d368:4364:49b5:6015])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm10400264eec.26.2026.12.12.09.49.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:49:29 -0800 (PST)
From: Sourav Nayak <nonameblank007@gmail.com>
To: ilpo.jarvinen@linux.intel.com
Cc: linux-kernel@vger.kernel.org,
	nonameblank007@gmail.com,
	platform-driver-x86@vger.kernel.org,
	Alessandro Sangiuliano <alex22_7@hotmail.com>,
	Radhey Kalra <radheykalra901@gmail.com>
Subject: [PATCH v5 3/4] platform/x86: hp-wmi: fix boot initialization order for Victus 15-fb0xxx (8A3D)
Date: Sat, 12 Dec 2026 23:18:02 +0530
Message-ID: <20261212174803.19785-4-nonameblank007@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212174803.19785-1-nonameblank007@gmail.com>
References: <20261123152917.14260-3-nonameblank007@gmail.com>
 <20261212174803.19785-1-nonameblank007@gmail.com>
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

On Victus 15-fb0xxx (8A3D), hp_wmi_hwmon_init() runs before
thermal_profile_setup(), active_platform_profile is still 0 when
PWM__MODE_AUTO runs on load, It writes 0x3 (PLATFORM_PROFILE_LOW_POWER)
to 0x95 EC offset before thermal_profile_setup() read back causing to
boot as low-power mode.

- fix this regression by reordering thermal_profile_setup() to start
  before hp_wmi_hwmon_init()

commit expects zero regression to other boards.

Reported-by: Alessandro Sangiuliano <alex22_7@hotmail.com>
Closes: https://lore.kernel.org/all/GVXPR03MB11525569FC01F3EC3F6C4C885B7562@GVXPR03MB11525.eurprd03.prod.outlook.com/
Tested-by: Alessandro Sangiuliano <alex22_7@hotmail.com>
Tested-by: Radhey Kalra <radheykalra901@gmail.com>
Signed-off-by: Sourav Nayak <nonameblank007@gmail.com>
---
 drivers/platform/x86/hp/hp-wmi.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index 117ed0d33250..73da6a1a37c2 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -2852,6 +2852,8 @@ static int __init hp_wmi_bios_setup(struct platform_device *device)
 			hp_wmi_rfkill2_setup(device);
 	}
 
+	thermal_profile_setup(device);
+
 	err = hp_wmi_hwmon_init();
 
 	if (err < 0)
@@ -2861,8 +2863,6 @@ static int __init hp_wmi_bios_setup(struct platform_device *device)
 	if (err)
 		return err;
 
-	thermal_profile_setup(device);
-
 	return 0;
 }
 
-- 
2.56.1

