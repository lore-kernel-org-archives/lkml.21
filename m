Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099810;
	b=CrbsvxkaduQRcOLBFKj/mL2q1UKhbGEJoAg6cFjDn/VuoDy2A0Wdp6rjfUvcgA92/8qQ
	 TGtSU67fmX3XLYsgDof+lqNLxzKfrMtuCsL12uthxgA81L05z6shUhGaTyQOHfXgteg6o
	 40UTGI2h254Rp+bp7t5Pi8atlh18FDp7dBvu3J42AfH7a0krAO2yeDKAMd355vZxd9y4M
	 AZ9k+GEpWZV63JzrasA7j2r6dG00SVN0FdJRL+k31Qwj/0e8c3JrS3T1MAvec304UNZUn
	 sxTwLvfOjpCU+7iFVzJqIdPvVNJcAm8UzvxZeMDK7t/g/5AESdvoZLfwnf0dj6yCsOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0Oc3XUqeWt2DV1E2DMxoKmwoBmqahqQ9CvyFcCTsm6E=;
	b=pqVh30vWJxFHbD6c3ixARcnm3NdczuI9rk0lAgwKcG2uQXixL8spAQQmdAKFxTdqPBUl
	 TbogLXcUHiUSAQOulRP1WNIXIb5eRjMMc/kt0Mb8enPRBl4aXU+hfZCVa99WIWOKdA3g1
	 xX7Q3vbl+WkaKJ/G2cRkkKH4/IiRvZkEX75WdMOsYtzMdjRUFf85J0jWDYGBOQqPC/fEK
	 74T7LBbScYrBxW1cyhx6luaTDXpfAOWFHmrmAmtrljcTkpLNRwPhanQr13eL69wtAlTOU
	 SE+lVpLNUwmF/sz1jm2aa2D7GvQ5H4ry9XLmLTpG8U9C1yKoQsGRSOuH5uzWdYdwuOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BlxgfYZg;
	arc=none smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3474606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 18:23:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3474606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BlxgfYZg
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c3a381c84eso1418737e87.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:23:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797099808; x=1797704608; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Oc3XUqeWt2DV1E2DMxoKmwoBmqahqQ9CvyFcCTsm6E=;
        b=BlxgfYZg34P/xaLafl/n/yhJYlQjH1NvRmmEeLbH5gKjVLqnQf0v50PmRaFD7Ow3o5
         fQ6p8n1qIgSByI++ryAil/A+N89SYQYI79xXwfg6zS3Ak6DFeFjR8McyK3XTE9zfIzsS
         ouUBwPsyTa/7Dp5imKSi79jP1i2E/Ql2IKoP8K2l8VpwYh4lsceCC+JO1VUTeyocVE62
         V+zjdRggv6VYFD7t2KS0FACeMJOSn/MpGt2XIm4e2QjR9QYAN717nPo8efdIx1nZpFUp
         /2nDPRb/VJyxlG/kJ0o+EUUGbc3n2BcRuNztHlV8mxo95onXXS3r1s1Eok0Pj7T9nB35
         x42Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797099808; x=1797704608;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Oc3XUqeWt2DV1E2DMxoKmwoBmqahqQ9CvyFcCTsm6E=;
        b=ovQCfhvy+sSbEY219OMeXW6PvMIPHrvZBVQF4Qov2sEHlUumJCFGBn5EiGZkabX9E7
         HStaIbaTk2eIpBC1hhDyEfZgR3t0Bt+35Vdj2GaQzJESAFirh212zObXMpkiv9z4gkIx
         eH5NUnjr1YaSoNHfu2v/I7656pU9jj6EPSD2dHu0Ho2Lg8NMH9EFBSQ+vlF9Ofy9wuYo
         90NkAhGRi2PiA1fkJNP6XX0tLFfZbB1GOFsthbuo2++Tz15440+hHxKg6wFGu1op0K6M
         CbXeztw+q1X4tiZ2E6Z0Aw24ctFMpwXKTQvrpKNvM8//OxYlzZCBzY24SD6CyFvRBu9x
         AFGw==
X-Forwarded-Encrypted: i=1; AL+hErGqYTMvuU341rC1LSSMfbkLxfMYrseCJzGwQWn5MYFnLyasvpGoXwbzKskTyfDYmTpJYy0mjSMxJ590yKw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsYxP2vrYLbV0UmKWYBw5Qk7Zu5N5SCtaL0zVgFDD/N6kQQIZW
	Z/Yoq0LH4E9MDvkOphJgTTtTQgvaKt0wtkxHVNXLUXQWaZhCWkQ6FbNm
X-Gm-Gg: AZFdTZfH8wMX6G7Ek+jca3N6y00V3e89klXNAND8U3iwGlnZ7eKGai9Rm6Ur0um0vrP
	q2KnGTu3nNeqGvhLvoQD9tgiWibTUu0zFTpL2g+jC0i1pvOJ2D1aGj9uSlJusLaSXqDTggIa21R
	8F9gcj+UWA4C7J5+0Ag1Ccc6JNpsxEC+C+bzVkYI4e+TfD+cAZjLiosAlFtLNi9klG6U6NR+nmn
	S0VBAbyZPKeai8HNCp91WqoyCaug6lOoiUj+jOjYm/eQUxrvxTfCZJtmb6pr0Oe9A25rfd2UAUy
	wTLRk9ktxevlbEW2YPQ/o7sYCBlwI5dFa8VSxqMKaih5aTYe2QphrJ2C/I0HcmXDOAmFihyqp8W
	dOZW6isZXLb4GdJdRnWW/e2OiidPvZSGUaqQq7WjbHR5TvOqLr+trMhndE0u9MhT6k2/V0rYfaP
	WSRqS/nZvWpZdBLN+MGxvvq5vzZTWXXJP8iaB5OLjoAOlnnkwtY/2zxDZb5MytDOupMVe5xKCUt
	/eOVCvNLvDcrTrpcGBnCUKSH7v8WMnBgUT8Hxvsdu6FDgGeXwSsjgh036sbdZZ8D6ijN7/y+ylD
	vSI8NKuzeZfZi2JeX/Iy48xIf+KeApcW7WQ+PTJnXXRwwhqB
X-Received: by 2002:a05:6512:2310:b0:5c3:a802:4056 with SMTP id 2adb3069b0e04-5c5189209c8mr301097e87.35.1797099807948;
        Sat, 12 Dec 2026 10:23:27 -0800 (PST)
Received: from omarchy ([85.143.146.216])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51ae13cb2sm237954e87.1.2026.12.12.10.23.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:23:27 -0800 (PST)
From: Fedor Rodichev <fedorrodicev@gmail.com>
To: Corentin Chary <corentin.chary@gmail.com>,
	"Luke D . Jones" <luke@ljones.dev>,
	Denis Benato <denis.benato@linux.dev>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Fedor Rodichev <fedorrodicev@gmail.com>
Subject: [PATCH] platform/asus: asus-armoury: add power limits quirk for FX707VV
Date: Sat, 12 Dec 2026 21:23:23 +0300
Message-ID: <20261212182323.894024-1-fedorrodicev@gmail.com>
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

Add a power limits quirk entry for the ASUS TUF Gaming F17 FX707VV
(Intel Core i7-13620H, NVIDIA GeForce RTX 4060 Laptop GPU).

Without this entry the driver logs "No matching power limits found for
this system" and reading the PPT and NVIDIA power attributes returns
-ENODEV.

Limits and defaults were read from the ASUS Armoury Crate configuration
(ThrottleGear_FX707VV.xml, v1.0.3):
- AC: PL1 28-135 W (default 115 W), PL2 28-135 W, NVIDIA Dynamic Boost
  5-25 W, NVIDIA Thermal Target 75-87 C
- DC: PL1 25-45 W, PL2 35-60 W, NVIDIA Thermal Target 75-87 C

The issue was diagnosed and this patch was drafted with the help of an
AI coding assistant (Gemini); I reviewed and tested the result on
hardware (BIOS FX707VV.332, 2025-10-01).

Signed-off-by: Fedor Rodichev <fedorrodicev@gmail.com>
---
 drivers/platform/asus/asus-armoury.h | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/drivers/platform/asus/asus-armoury.h b/drivers/platform/asus/asus-armoury.h
index 8a14c1a30..12297a647 100644
--- a/drivers/platform/asus/asus-armoury.h
+++ b/drivers/platform/asus/asus-armoury.h
@@ -1227,6 +1227,33 @@ static const struct dmi_system_id power_limits[] = {
 			.requires_fan_curve = true,
 		},
 	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_BOARD_NAME, "FX707VV"),
+		},
+		.driver_data = &(struct power_data) {
+			.ac_data = &(struct power_limits) {
+				.ppt_pl1_spl_min = 28,
+				.ppt_pl1_spl_def = 115,
+				.ppt_pl1_spl_max = 135,
+				.ppt_pl2_sppt_min = 28,
+				.ppt_pl2_sppt_max = 135,
+				.nv_dynamic_boost_min = 5,
+				.nv_dynamic_boost_max = 25,
+				.nv_temp_target_min = 75,
+				.nv_temp_target_max = 87,
+			},
+			.dc_data = &(struct power_limits) {
+				.ppt_pl1_spl_min = 25,
+				.ppt_pl1_spl_max = 45,
+				.ppt_pl2_sppt_min = 35,
+				.ppt_pl2_sppt_max = 60,
+				.nv_temp_target_min = 75,
+				.nv_temp_target_max = 87,
+			},
+			.requires_fan_curve = true,
+		},
+	},
 	{
 		.matches = {
 			DMI_MATCH(DMI_BOARD_NAME, "FX707ZC4"),
-- 
2.56.1

