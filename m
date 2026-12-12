Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797083716;
	b=V3Srfo6ooQG8XmETyNJlPr6YAnY2VB3vzcFuF6aISccfzZ4+wWf5DZLjrRnKcFS5LrbC
	 D1ZXECAl7SnHq41nwEV02/kF7cXm7r1w+Q+9YaGp2iqf+2tbsg2i3I8cR8ZPS44esEoQE
	 t8oxez+SvcwHZyudGz9IUx9hxOBwWd2F1V3Gm3M1XuC/BeFmxOg3fJ5V6r3uSgQh+SrpX
	 QCsYwXzjtFj1ZONDaa72niLBvIfPs+pNSTfMifVVjF1jEPHTqtr59wTgPL5jUoRpIPqaY
	 95PFwXRuInTwBz2FFH7tuCSqzu5E5y2PdOUP+E45w9fK3dvP1r8J3jtW68xCzRxZ+/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797083716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=suYkNTKJlorE68aVx+TEs/jZmCf48OaI5E6JJTRsJHE=;
	b=b1f4J1sxFOnLpgfZgg2UZBHm+B1+yWBbgOq7kZHrNNO+kJ3YhAcamfg8SakxXaTsg0FT
	 iyzT3do3DdW1AQ58IfcQmIsOcWKOtU7B3n6iZONppoYOGS7KmerF3SKqf3PnOz3Et66zL
	 038bY+AAezfQZcOmFYh6e1OzNSzS1CUNlb8ri2xGicV8A7J2SwlwRXAamwPJhPPlcNVsG
	 rpQL+/7nLZchs8RoePz31xFJOx4394FJKNzmrIu9x+mcZFVnlYXHjfMwjZXUOQm4AyKvM
	 S8hMem5mn5O75Uo9wQCGHu96hpJH879sJMAHL/mU8Rre8RShILHW/Rhz37FHZuAfQGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DUpbIQoK;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 681C1606A32E
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 13:55:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 681C1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DUpbIQoK
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so1015182f8f.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 05:55:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797083715; x=1797688515; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=suYkNTKJlorE68aVx+TEs/jZmCf48OaI5E6JJTRsJHE=;
        b=DUpbIQoKHRphF2vwBJQSezHoTR01KEE0Cw18aPCtyGvL5R6YA8dZ37vKgcaLpxFKwr
         TX9uQyorLdFbHw2aSRAhz3v7Kgpjd5CMrz4HEwse9vgDlu2MSh/FhGvhOKoSRHxpCeYh
         mw9hZpKhlc/MTuB5W6hnmKKpv7f8kUzCH39FRH+7QF6onjKu7Zf5G1OZZvsyNk/DfoB9
         ldfBUAnfPfPJxQsob0KmC4JhioLOZHtgiyZmKl3lH3HKLpDWrzzAnUBRpxPgyOvGpb3t
         +9WbwsrdH46Ae7Hqh4oEtQnKZhKJYubeL43St6EiW7NBTEQFtta9F0LPcy6IYIDOagyA
         ntgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797083715; x=1797688515;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=suYkNTKJlorE68aVx+TEs/jZmCf48OaI5E6JJTRsJHE=;
        b=CPQeSl2PzBfeyjGoMjUt01YOr8ipQ0Y12AyS+jzHFETm5LGzvSPzYVlko/EBrSGt0w
         TBYAQY9cL9uONHrQiDKIfUjb7ivZ1pkZT4ykMxHqdhLmr/Fp5Jsdcjv7nWGbhf0Dbsm8
         LEbnVqJYJyMgA8yxIqFWdZEUtMQasV2ry2bMwVkSDKC6OnuiFN5QiyoWht+q5vCg8NHf
         n68lT3JSTkLxx/4/+JTUBxPn9Nm4NBTDgXU3Bv/8+YVec5PddcK4Itoxb5Ru6wda61hk
         6haj1a18xuh5BK+Q6Lj7GW0tbegFCFydNT2r1fPw9teQK4/7Cumqh3/z5A6yAoZITjFR
         J6aQ==
X-Forwarded-Encrypted: i=1; AL+hErFA3L8FzpAq8Cuo3Kf5Md0ljY/gt4GkUTVaFwuICDPHL9ObR+LLhp+ARKI1QD1iX+HCNo0XJgrKiteEIqo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+KxoC5kjx/eyWZwBxNYA/+qJlygal84H3VYQUFuCJW89xOc1QI
	CMWoyLRSIXaGmr9N3iVGdhcI56XnIClFf2MD1jKLb/WGA5jMdzdBum+n
X-Gm-Gg: AZFdTZdwYdu4yoH28Xyj2aYRhxQv1NbjquAYt1iplzjlxddTI0yNT4khzh08HrE19ye
	loAfC4R8RLY2NfkG1mZ4I8f5rlA3qPuY/wvPYDf6w30chbImVglNeGCGbyHvQZ9LqLqK4MEwmtZ
	L9e5y62zqaoTfE36vxB4IRQaxxVOG0OVJJydOeJyI99q+nyIxEnPnf1bHe21QLxo4UaN6eVkkci
	wvnmLbbxrokmMDmfKyLvyOL9p+LH1dNKms6jKg8wy1lgJP6y+Hy2RYAE1x4RG/2qyG5xqOZPO+r
	K/1tZ/b7ciq0yV6fw3H+rgcVnk0gZicROpY9MiD0+YovEEU13hAQu3QXTapRdirtEWtj3CJ6Gjn
	tyCD/xFrtiJSCbgYkuLWezF/EOXGL8iklnoAqzm6ttvPd0HQjGp3J9hy7O4SIbMz495VuVFhCtG
	NEerez3/tjr/6HYQK5VuA8o4qEhkFlyYVm6YCLN7rGOtt548WUt+Y5d3GAx2M8Dfjf8F4mpoFdK
	kB1EN/1iguitfTKqBVMuGsBdrbA0aUayUR86u40ynED7tc866vsWlp+Iev7N5GlXX2ewb/xozei
	OnyWMtkjj1mxcHFLjdWsMhhseUFx/4cSlvt6/f5rA9sX05+coZxXhJ1Hp3OS0L8yisuUgneF5cg
	ziXp31lk5ap7leLY+CcMrR/PCmkvQ7PxA3NOY96EW0KA9Ukc=
X-Received: by 2002:a05:600c:83c7:b0:4bc:2f60:29e4 with SMTP id 5b1f17b1804b1-4bc368f4d1cmr21556735e9.34.1797083714787;
        Sat, 12 Dec 2026 05:55:14 -0800 (PST)
Received: from bazzite.cable.virginm.net (cpc158825-hari22-2-0-cust258.20-2.cable.virginm.net. [86.18.133.3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a774f7dsm118097175e9.3.2026.12.12.05.55.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 05:55:14 -0800 (PST)
From: David Melikidze <mezigore@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Jelle van der Waa <jelle@vdwaa.nl>,
	Armin Wolf <W_Armin@gmx.de>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] platform/x86: acer-wmi-battery: Enable health mode on Predator PA08-I51
Date: Sat, 12 Dec 2026 13:55:13 +0000
Message-ID: <20261212135513.55822-1-mezigore@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The Acer Predator Atlas 8 handheld (PA08-I51) supports the battery
health mode. Add it to the DMI table so the charge limit can be set
without the force module parameter.

Tested on a PA08-I51 (BIOS V1.05) with the charger connected at 87%:
selecting Long_Life in charge_types stops charging (status "Not
charging", current 0 A); selecting Standard resumes charging at about
3.35 A.

This patch was prepared with an LLM coding assistant (opencode with
Claude Opus 5.5); I reviewed it and tested it on the device.

Signed-off-by: David Melikidze <mezigore@gmail.com>
---
 drivers/platform/x86/acer-wmi-battery.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/platform/x86/acer-wmi-battery.c b/drivers/platform/x86/acer-wmi-battery.c
index 431f1bdc6..f7cb3a245 100644
--- a/drivers/platform/x86/acer-wmi-battery.c
+++ b/drivers/platform/x86/acer-wmi-battery.c
@@ -381,6 +381,12 @@ static const struct dmi_system_id acer_wmi_battery_health_mode_table[] __initcon
 			DMI_MATCH(DMI_PRODUCT_NAME, "Nitro AN517-54"),
 		},
 	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Predator PA08-I51"),
+		},
+	},
 	{
 		.matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
-- 
2.56.1

