Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536603;
	b=kqyZntB5w347GP4aSMuld0zIRF2aTLt8ftssrJDSZCf+/iBlQZMUI5oYcsyBTHCIc+Lc
	 xgrWA5kZZcvRbRKCX+z72kqnJjGv7fUavXuAFJU/DEeymPMEfOe7INvwYq5k080TdaQRE
	 E32qlVCYqROX7EYxTyLr6rhw1jQwzE3Z5NNOtukL9+TbBl31OIEId6j4HSice+oKACMVz
	 LfQc47TLUutnm1wm5IQtz1GRKi40eUy0mrZZry2yeThoEjDLJsjIituG2S3cCysBOmmZj
	 dGUjgBJf+xAKO2wJ8Lf8ultvtGQ6lrk7iz60mMZpkMI2Vn93ZaXJuJTdZ6rtI2TWCKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536603;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=O80fTwRBrpeP2UhApjJ4cuMGzcYVvJo4SNoUDCcUEkw=;
	b=sPR6mDhXtDOptKh5d5H0MkiLVaImBiwNqeGDt17TCsCZ+d1MvKvDxMEjJ2VGuz7AmYeO
	 bITM1d4sOkIbMRkQHI9fe029I/qWXFJ/6rMTj2CTNrYdNNkGj6FKVmvGDyl1Zszx6uTwQ
	 Y4yUq2S0njQaK9xnVMRQEyuVJWmPdj1nlSISE6mKrv0tDQS1VyhJyxC0o0QchVgvctVMZ
	 swdvGodc0VmccnszxFSBX9Kzue2f2Jo8t7VuH82VtWRi4vCAlwQcIMWrDlg+ZcR8dv/nV
	 K2aSY5iNVS+5yIIXNEWxKjFt6TORLNVaQr/fkjBFigUStsG6PSxnoz3PX/akKOBucnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fTPhyH+0;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 294C9606A33B
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:43:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 294C9606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fTPhyH+0
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-48e09aa5264so725842f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:43:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797536601; x=1798141401; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O80fTwRBrpeP2UhApjJ4cuMGzcYVvJo4SNoUDCcUEkw=;
        b=fTPhyH+0WjXMt78W8AOH2e9WVlMo0zKrg1I7KHd2sgj3HFQhdUb25clMlWOXWHjYfS
         lNsQ8pLyzUEIHaQdSKUaQIQbD65Av23rXFo7cJIMsQb5XdfbMf8M5/ugBktlyRttoBcf
         AHTgQ/S0u5zE819cCsCIU6XqqTD9+Da4U6sdTCC7m/x3ScihRL42TuBf/Z8tCbATbdEg
         gMSwCfzUzNRrVknmfGD2vRrMsPsgJtjjNJMXUFn8Ix9rUi4hoBGPOJ7oMU6D6NtGPuE5
         fuTXO8k1mLYqDwtOyPCyzhy1X2fsXoQEm+1owqB92Ahk8Pb5UsIZxGsJ8BW0Vncurify
         T+Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536601; x=1798141401;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O80fTwRBrpeP2UhApjJ4cuMGzcYVvJo4SNoUDCcUEkw=;
        b=05nDM4I+VAnNNMYRDz89pm98ZBbJ2E/DNULE+5jLh6Jvp+5/H8uMMsOu43cCSA71qF
         W3fXB3lm+w3/JwXWOM6kYyoqZMASNQE/gdrSRYAn+ZJSkyj6lBMwF8RuAAH9y3tOj1LB
         nzIJPRamOwOOgdP6+/63dguYaChoI3ifKRmmsn1UzXea4QoV2jIkIDDkRFjxHHbvLNK8
         yzI+P96eThJTjxiEZki7vWI/ifZelhae5PX67u+nj0KEWP3sT5Tu/tEAJ2dcQsMBp58j
         6gc3+zktSNkFYgeQcQnUWFazB1nx7GARckI72IU4NbW5vcTAJGoBkO5kOvnZcRyg37Bi
         OSkA==
X-Forwarded-Encrypted: i=1; AL+hErEkUMQKibuEF6blAjAsazvp+mMUzMQiInRVacER8TfvEB7E5epnV07LpA3Vot+91Mz0VyVvbvgB8kjmnIo=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5gSTB+vfNTTSTw80SuoiB78MtnjKn0ibFrLjFLGTcrLGhkaRM
	agDI2S033uaeA5s6k7mAdXu9NT4RNumHD+li7lcw8ibx2M6e3fjoFmYk
X-Gm-Gg: AZFdTZeKHIOdeMIl1UL9fHWvRiz8xd2Q+EwZgwovpRChkwPnfLjwokqj6lFLsBapYcX
	MYIexsKdc/SztwS9oKbYFb7LqA80lIQ8uJHqjNSQ1PyOSgVUbWJfAsfWGvQn0LMpCRCIFoXtGpG
	3f6L0cUyV3FG1hGsYg9f0dELCxDsVIn7c6xw/SagTkWgukTQc4v829fJB/Hfd3R88xsXBHJgkX8
	elqWX261gBX0KGUvbORh5ZHSr6E/oJvQTErUsbP9GBIEYu00oIMRFLvNMzx2Lg3jh6sUOVGQRdu
	0QGIiTQQQcsWikX9Px3g/RVbLJx6s3TOGmofkeFSlnVG6O5/rpeP9b2lPHBGLFkbVzIKo2Bv3CO
	rrlXmJUeAdrzxWta9lzE6a5/jJPsYcO88yewVMZnbj/DjsoutvTbKuRo9cn17kgma7sXZBsOMIx
	kE9EkIxCDwYccG1sQyZTni5EXgOeVOmmdflVBPjKZAJwVCydtlQ8DVi6jpXau1zmTFZXAWg0m70
	KTbgUJ8rWDzFlB1ULP2aHhrjnGChulBhA0O5X1uyU2v3MJcfOZuxy95HRt1GSlscgU2WJojDXfr
	ZksIM9TtK4VVuuppNmuV/4xzUBHLwNmfClH7zVfPAshVAxK6MgH3eY28UOFgN9qAugCnp/NZzQS
	lFPt7FZKr4IuvZUmwXlgk4pIFYm96sbBPKmV4EcHX4V4GYR/Z1LYMnVFFKgfBqril7TR1IfkRdg
	wHJbpJb8U2z7Ak4pDXxhMkcoeglmroPVmwgpI6IdzmfqBsWw==
X-Received: by 2002:a05:6000:230c:b0:4ec:fa6:295b with SMTP id ffacd0b85a97d-4ec1f76f589mr5198146f8f.52.1797536600611;
        Thu, 17 Dec 2026 11:43:20 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm16273088f8f.4.2026.12.17.11.43.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:43:20 -0800 (PST)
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
Subject: [PATCH 2/2] hwmon: (honor-fmi) Add support for the Huawei MateBook 16s
Date: Thu, 17 Dec 2026 20:43:16 +0100
Message-ID: <20261217194316.20917-3-christophm30@gmail.com>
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

The Huawei MateBook 16s (CREF-XX) has the same \GFNS method as the HONOR
FMI-XX, and two fans. Add it to the DMI table.

Both fans are read: 0 RPM while they are off, and about 1800 and 1700 RPM
with a load on all CPUs.

Signed-off-by: Christoph Müllner <christophm30@gmail.com>
---
 Documentation/hwmon/honor-fmi.rst | 3 ++-
 drivers/hwmon/Kconfig             | 3 ++-
 drivers/hwmon/honor-fmi.c         | 9 ++++++++-
 3 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/Documentation/hwmon/honor-fmi.rst b/Documentation/hwmon/honor-fmi.rst
index a42a1dd532e8..2feed0488b9f 100644
--- a/Documentation/hwmon/honor-fmi.rst
+++ b/Documentation/hwmon/honor-fmi.rst
@@ -6,13 +6,14 @@ Kernel driver honor-fmi
 Supported systems:
 
   * HONOR FMI-XX
+  * Huawei MateBook 16s (CREF-XX)
 
 Author: Nikita Dubrovskih <testname142@gmail.com>
 
 Description
 -----------
 
-The driver provides read-only monitoring of the fan speed on the HONOR FMI-XX.
+The driver provides read-only monitoring of the fan speed on the systems above.
 The system firmware implements a ``GFNS`` ACPI method which returns the speed
 of one of two firmware fan channels in RPM. Embedded Controller access and
 serialization are handled by the firmware method.
diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
index 18c682e1a475..9faa06d632fb 100644
--- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@ -2871,7 +2871,8 @@ config SENSORS_HONOR_FMI
 	depends on X86 && ACPI
 	help
 	  If you say yes here, you get support for fan speed monitoring on
-	  the HONOR FMI-XX laptop through its firmware ACPI method.
+	  the HONOR FMI-XX and Huawei MateBook 16s (CREF-XX) laptops through
+	  their firmware ACPI method.
 
 	  This driver can also be built as a module. If so, the module
 	  will be called honor-fmi.
diff --git a/drivers/hwmon/honor-fmi.c b/drivers/hwmon/honor-fmi.c
index a72d66006c23..d5184e1bd3ec 100644
--- a/drivers/hwmon/honor-fmi.c
+++ b/drivers/hwmon/honor-fmi.c
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-only
 /*
- * Read-only fan monitoring for the HONOR FMI-XX.
+ * Read-only fan monitoring for the HONOR FMI-XX and the Huawei MateBook 16s.
  *
  * The firmware-provided \GFNS ACPI method accepts a four-byte buffer.
  * Byte 2 selects fan 0 or 1. It returns a status byte followed by a
@@ -31,6 +31,13 @@ static const struct dmi_system_id honor_fmi_dmi_table[] = {
 			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "FMI-XX"),
 		},
 	},
+	{
+		/* Huawei MateBook 16s */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "HUAWEI"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "CREF-XX"),
+		},
+	},
 	{}
 };
 MODULE_DEVICE_TABLE(dmi, honor_fmi_dmi_table);
-- 
2.56.1

