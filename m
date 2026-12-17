Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536601;
	b=5q5CPqxMvUvuUjQP8+sDMAKO6yuTqYIwFls9+genoot67aVtTiU/TYI+weoPlG9yLNWw
	 rjf0hM+pNEw3zZcBphzLJR5sLM0pv8bCIRbPsileprvjc83tDSUm0ZPnrlosQkmAxd6vK
	 vd3A5DZk9oMXCH7fa9z8T68/AjIPw/sX/T8zIM4onQuUL35gpGpQv3ePyG52cqXjlolAo
	 qFYu57BlAqx1J8ZGtb4GQo9xquNqMNrucz/m0I4Pk97C3XTk80bw2VEf56UFH/rMsspwF
	 jZgXdoPzn5rW11IqyO3y2+ZiFEdLDsjNQp9p3jEWC7cHPhWTkJVLkYJsQqOmyp/KnLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=SLC/BcapE4Cfc7pVH1oIyDSdLUUwh86AQ+MqOqMsbZE=;
	b=gcwsbrPAY8a1V8RHEh6VudfyYSK6rstvroQAqU69us5AoZXGbVXgVJjZa041KaK+S0PN
	 mCuze5NQPoiyi/zaCjLIMOUwKj6sgurbJUUZk7FqZ468n86o/qRA64QKChRAKcHAwWIES
	 fMa0ROkohdiOx8UX6Wb2A+P2czdxeghxXQ3DS7JbnjEm5z1+mff2sbHijI3ruqgfhFVIy
	 jtj7lGk21gVZ+qk2X8oLolxG9cLuo/YRYaTbV75SzP1OnHqvpafIP072M8TFeOkm6bRrV
	 4/UejR/dHGZ//soyUo3qVTboeBpzN3DEZx/YaaADrqTKmBHVfDZi6rfQR+akVA78FoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j3b43PCG;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D222606A331
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:43:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D222606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j3b43PCG
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so11310495e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:43:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797536600; x=1798141400; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SLC/BcapE4Cfc7pVH1oIyDSdLUUwh86AQ+MqOqMsbZE=;
        b=j3b43PCGzbeQSJztnKRNjIFbY2/+7o6ucy8Y1jccTBBXQLwG3g10bgPH44p+wgvkWG
         SGBZNOsuq59kb5JjpGW3Gpqv2HuJpp5E6Sz403TXnX+g9pN+idEHyM1KkjFRMna3PJgS
         3P05HOJUR4AhaiziPdnYx+4ljjgFx4aDJQDxzV8vz0HK9sVckhiNvyCsFxaS6j73opI8
         ZNwkaqeIXDiizZ2vbnnDpy5GzH/F72+Ru0+bxhMDq9KznXYjfQ1ZF6WUdvrDvHUIaBCs
         2HIFqhiczOBT1z3Jexlf+TMlTcHjhD9jAPwxeVSyhIL0P8o1U1p4StoGt+P9J5a1EM+5
         BMVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536600; x=1798141400;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SLC/BcapE4Cfc7pVH1oIyDSdLUUwh86AQ+MqOqMsbZE=;
        b=wCRLE0aYtIu/X44p3yMOfjPpzLka2JxXQvAny2guz8uAsfIwdGPUKMccniGjhErhBz
         QB6kz+yhGQOpQXcDLuirr/TW7e1iam49NdHmix+pfBCk+t+8cq8A1sZlV8aIQ4L1o2q0
         ifMgJggMKgF8ZbJyqKZ3NM4D5RkSmOUfDN/LldLYhFqR1y8T8J5Fl/CCl4OVmXa+Cyw7
         /+ZhmGP3vjj2w8AbVv3mzIC+3VTr8EWK0xWbIJ8T+68jkfBN3GdETB726m4DSLdlvD80
         tDQtnCfTIcyVg2JKBE/1GJp0bnFAJlPz/JoS7VdecMRQpRih9wRQr6YQ4u/3eHJR+y+m
         VYrA==
X-Forwarded-Encrypted: i=1; AL+hErGeKGzfsUH4DGcNAjcfpfEq0gdELmjYSzb4jG9H4egiF/riayJXOVqH/NsgydR4OKdFZoM+oscMJnjQoJI=@vger.kernel.org
X-Gm-Message-State: AB4q+uECSlqmNvXjj6D3nvsoTnPNwt4aJgLPfpqTAmssgxni22L3EvaC
	funNJKSnn1Y7UUt+dhEjUdvyfVnRYITvqWl/mFbi987SZZ2Ro9E79R9F
X-Gm-Gg: AZFdTZfrKis++3OQu1v/twmaeAA6AypEqqUIG21yIjw3Ougj4Ucz2lyGe++bg6MONiX
	gkcdx4zpWGzuCDGJ1LFLoY+SfN3KG5nEqqo6ciot7x0zkswmJj8JfZnBvcbFGk9Qx7C6qu5Pv7/
	42a6bAoU9A4YnllWNUW5Ws9G57bJGt3L9uYIyjHX7VxFFN/CW+CoC2k2MPA5wfCzESyFow2mm4N
	ffMqc38yPxeXNUJdsSM61SNDwbzraGCOb6SzmyGY2U9gXqJqmh0/d0beTQQPmW2CwJvM4wv14WI
	178yu/MrcrMDxoNvOyeUfbO3jVkF8+B6P2qpcO2GC2ECFXfSAsnussYisTE+v5Ys8IYg8u/j3YV
	teYcg6GJBjwRJJjlg7L+4k5g28q2V3pGN75fb+O5o3eOXNy4WOd17PJkuQHCp3aWVmzzDozfVSD
	WcSIe/DQ/A3LMAmSPAdKH8ZL2x0ZiAcZzwLg3SAWlEi7NMwZyOxtks4GGydCCEaJDaaSdzwrhkK
	JjKnQT4zelAT0YE4sje2mJ8B23Fqme9ztT3uZwGY3pjeZZt5ekCxSK2RIz+S0f5G3xGkrSmcj9M
	Oo0IsQLp3cXu8YEEMy3WjjvrMGdueY2zylNMw0FCqy/BX0+WyRSK0dpWIqFIhY8JtNRbfHEnIOA
	K6t01FC1XougmznRHY18WiYfDYeaiy3oRrb0NyYYzLtGXFSl2N/QtgzjH60ZahOhpYW1WxkRlJb
	lb3wOg4kFAvpSDpPQ6TQ0sIrQesdd7f09+158rSUaiXrAdAQ==
X-Received: by 2002:a05:600d:82e5:b0:4bd:9759:e0d with SMTP id 5b1f17b1804b1-4bd9e0baff6mr52374625e9.16.1797536599780;
        Thu, 17 Dec 2026 11:43:19 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm16273088f8f.4.2026.12.17.11.43.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:43:19 -0800 (PST)
From: =?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>,
	Nikita Dubrovskih <testname142@gmail.com>
Cc: Denis Yakovlev <denis@mfthesun.ru>,
	=?UTF-8?q?Eren=20=C3=96zen?= <erenozen@protonmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
Subject: [PATCH 1/2] hwmon: (honor-fmi) Pass a four-byte buffer to \GFNS
Date: Thu, 17 Dec 2026 20:43:15 +0100
Message-ID: <20261217194316.20917-2-christophm30@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217194316.20917-1-christophm30@gmail.com>
References: <20261217194316.20917-1-christophm30@gmail.com>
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

The driver passes a buffer of three bytes to \GFNS, with the fan in
byte 2. The firmware of the Huawei MateBook 16s (CREF-XX) reads the fan
from a 16-bit field at byte 2 of the argument:

  CreateField (Arg0, 0x10, 0x10, IBUF)

With three bytes this fails with AE_AML_BUFFER_LIMIT.

Pass four bytes instead. This was also tested on the HONOR MagicBook
Pro 16 (DRA-XX) [1] and on the Huawei MateBook 16 (CREM-WXX9) [2], where
both fans are still read correctly. It was not tested on the FMI-XX.

[1] https://lore.kernel.org/all/20261217041858.150099-1-denis@mfthesun.ru/
[2] https://lore.kernel.org/all/UwMfSVQXhOLEko8Ac3H996Z_Q3bSyacKpnV-U-oIhayaJX4MJEnH-5OrEYcmY4a-Waj8n5p2YBddGy3HxW-hDltCosukBqUfIMT-ErLpdA4=@protonmail.com/

Signed-off-by: Christoph Müllner <christophm30@gmail.com>
---
 drivers/hwmon/honor-fmi.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/hwmon/honor-fmi.c b/drivers/hwmon/honor-fmi.c
index c43a736b99ed..a72d66006c23 100644
--- a/drivers/hwmon/honor-fmi.c
+++ b/drivers/hwmon/honor-fmi.c
@@ -2,7 +2,7 @@
 /*
  * Read-only fan monitoring for the HONOR FMI-XX.
  *
- * The firmware-provided \GFNS ACPI method accepts a three-byte buffer.
+ * The firmware-provided \GFNS ACPI method accepts a four-byte buffer.
  * Byte 2 selects fan 0 or 1. It returns a status byte followed by a
  * little-endian 16-bit fan speed in RPM. The method owns all Embedded
  * Controller access and serialization; this driver deliberately exposes no
@@ -16,6 +16,8 @@
 #include <linux/module.h>
 #include <linux/platform_device.h>
 
+/* Some firmware versions read bytes 2 and 3 of the argument as one field */
+#define HONOR_FMI_GFNS_ARG_SIZE		4
 #define HONOR_FMI_GFNS_RESULT_SIZE	3
 
 struct honor_fmi_data {
@@ -39,7 +41,7 @@ static int honor_fmi_read_rpm(struct honor_fmi_data *data, int channel,
 	union acpi_object input = {
 		.buffer = {
 			.type = ACPI_TYPE_BUFFER,
-			.length = 3,
+			.length = HONOR_FMI_GFNS_ARG_SIZE,
 		},
 	};
 	struct acpi_object_list arguments = {
@@ -48,7 +50,7 @@ static int honor_fmi_read_rpm(struct honor_fmi_data *data, int channel,
 	};
 	struct acpi_buffer output = { ACPI_ALLOCATE_BUFFER, NULL };
 	union acpi_object *result;
-	u8 input_bytes[3] = { 0, 0, channel };
+	u8 input_bytes[HONOR_FMI_GFNS_ARG_SIZE] = { 0, 0, channel };
 	acpi_status status;
 	int ret = 0;
 
-- 
2.56.1

