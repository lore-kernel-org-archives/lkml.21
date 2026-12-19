Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797676003;
	b=KkhbVgSiLkA9fogaEPj5JVwKEfeN3YUW06D1blNZ+Bfz6iGIGEduNzinYDVx8eeWxjrS
	 K7a/Ompim5FjzNA45y/1o2sIK/NpQU7ouLKvOSiiiQcSePmfmCo6vj4UuWpvamBXnNyuz
	 x2JR+eygUPhscaxSGlrSviSr8k04Tz27GW1wi5rGOD6rKORdgqEcVnJAtmEXuTpD/EG+S
	 ztxZidkRhJW+Y4oYBOddevItAssiDqr3lJSvJB2PUBEU4kX55cyuVMihiIoTwcULcVJTv
	 jhwbXb+AjR7zv1he7dv+5Y5LMbS0aXc1SpQbaToCLognVQdD0jEyTSTvBcUJnuJODzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797676003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mrEXH4qH5F1GpW3FegMNty5j15+0Cf1uKz1tWHxkLA4=;
	b=cvUyFqjIb/JT8HvPPUGttTG9z42T1A/sDC5mg7LHvqF3bdaipi8irD72RJUdpDDW9DW0
	 lCubwMJyPn5kiLIoMGv9iNFWKOvHNzzzkYJKfjNlKnBYq2DTt6w+ali98TE7BBLDFKRHU
	 VruV3h48UADzm7mJatGe4MBBLALIOTfMNuN4ZZ/dvh1iSz9IMvi6oV4YGHz3oEOX+rh/h
	 ZTPVdg7HT+SPR7yegBCPC6pqBuczr9uJgfwnogTABMvEcTQgif+DW+bZ2INXI0h9ICVw/
	 dIYVCFMpLFPPxXw8xtbw3yuOpWEfnJWkqiYksYN9snarufEIO+vRS//iClCsxan0CkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pSENJx1Z;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6366606A337
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 10:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6366606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pSENJx1Z
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b9c2ca9474so45569a91.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 02:26:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797676002; x=1798280802; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mrEXH4qH5F1GpW3FegMNty5j15+0Cf1uKz1tWHxkLA4=;
        b=pSENJx1ZmpZCNwQgsY+a34Gp+cuGOMiMvOBT8UfxnJ/4ffOv7K1mbBwvsCvWjAMXsH
         akJJTQT4P24kCg9kJF5WmTFRQnZxCJqQ5UWaU3QVibqKjN1mtjYkZ7MT6VvBEwhjQLtN
         0LmsgU7JYHL0xHMLXNV9QrjS6VACcXel4GXEG2Io0toDMVWFXTJq6ZXfYhk8Qzvf9vPT
         N4RMIbUhqqdp7sgv3hvIEWba2VzrB8Jxg02diFgMcMIXOpwGKsI2c/cNoDiQThcbbTCn
         GZk3dFXYzMr9IVyj+rPXmlRxgw1WKKNLGE/HHkAW5iWhy2M9K+oBAoFbyNStPYqyX+vK
         dAVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797676002; x=1798280802;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mrEXH4qH5F1GpW3FegMNty5j15+0Cf1uKz1tWHxkLA4=;
        b=ifPBj7iu+xlFKcaNCjIN4DEwhbFGKDl5yzRSAGF2995W+3RMwQE3QDqKeI5Q5CKzST
         wvm+acOZD+h4Vfgp+GtCVuCpd0r6byhib/KrOgiTjonacMlWnHCz4zMcTFAL6MljG8pt
         rlVZrp1HzpktzzzrU9wX8GdR4Zzyx6R8GgNlFhAem8mvVzaQBqLubrdDsHmQwcVAN7b1
         mF1jo789eGtWQPslFCqIigjo8/AzYH/l0fJZ/qcaJ/DgdfAFCya9Fge87doJq9CyJaHS
         dwZwC1XP0gFHahOyjCMF5yZN3dEdR6YI3TlXFI13wsRsxq98IM7i2G2IXpe5lYDvImHZ
         5OCg==
X-Forwarded-Encrypted: i=1; AL+hErFuClnAang923n6N2jCgVRwHk0IyjLuvufk00disHbEfzqpm5nWxKQwXmet+FZpcaB/F1ybGjBAF0SAWec=@vger.kernel.org
X-Gm-Message-State: AB4q+uFChmX9Z0LwntDS67VPYjtzt7CR3Do4bZ9iX1RJmiYqewwL0iTj
	BlwU+P5gYOUTjhTeT4jTSrHbhM1mQO1eYHC60nlPvS9QAZ0krW2lMupSkXHz3A==
X-Gm-Gg: AZFdTZcn/b4iyy6HvPrWw8oRpdWssPKAJixPMDUzpUzJ8yGf27ZAR1jWizTAPwkAcim
	qYZdm4CgNuFQ6jVdmqdJHv6g0oe0YyKAXyYwzgt2/xgGWE7YtDbgMRFq9VAEf1Ky1tMiu2Ih9Vq
	WLrygrOv2cCRBsdMAZpy67RByYpY4W+7I651QJPRPyQWgILyIQQ6LMyF6PmDuKWDqJxNTWd66zU
	9nWJQKsxaZZgk3E8pIBV+AmFEvvcSs/DhB/icMDeHhJ2aJ+FUsKlrR3vBhvBtFG7vX9HSh2Cq7r
	92o0raojCwXg5aFsUdhn9KnYMZROaF2MXhcoyuQGWr9yp/wsHLVPFjCuOSLTVGlskbfeglq2vGi
	aqAgAVQVURywWfXYTPAuEZ+gpDM8cZY5QB/SVOazM/YvjFRVC+9BrteDEEPrUCpWCk8uSJ9+o+D
	faA90RgrI/hXDPhXqu2huXo4WSCBEb9Rhnm/rPi7IReaF2vHwFEab5uxJzzNiAuCkMMLrYrEKn8
	7nE7auR8KEMBKHhVzSfuh7YxPIBxI1IkrgGedSovuHyqSjNxY39cACkVld1uFFGqKmH4oRBewAR
	sg2+ybVCC9eSZDcxK2KpWyojD4K62W2vZa01DnWigL2AoDk/dXbnqTR5LLUTEm2SLBnQw9ewFh4
	tNQh+OtguibUerd7zZkNaNYnQo4o46sOxoEMtEsUa5c04AK12sYbbAkA1ySvGK7UBwBPpEzsRN0
	ahwg01/sgZ7lwQcts68wMC
X-Received: by 2002:a17:90b:1b0d:b0:3b3:b71e:b2f3 with SMTP id 98e67ed59e1d1-3b9b69620a5mr1127830a91.45.1797676002234;
        Sat, 19 Dec 2026 02:26:42 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd23eb2sm2313673a91.1.2026.12.19.02.26.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 02:26:41 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/4] leds: is31fl32xx: Fix missing brightness_steps for is31fl3236
Date: Sat, 19 Dec 2026 18:26:29 +0800
Message-ID: <20261219102632.120327-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219102632.120327-1-jerrysteve1101@gmail.com>
References: <20261219102632.120327-1-jerrysteve1101@gmail.com>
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

is31fl3236_cdef missed brightness_steps, so it stayed 0 instead of 256.
This set max_brightness to -1 and made is31fl32xx_brightness_set() skip
the PWM register write, leaving brightness uncontrollable.

Set brightness_steps to 256.

Fixes: a18983b95a61 ("leds: is31f132xx: Add support for is31fl3293")
Cc: stable@vger.kernel.org
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/leds/leds-is31fl32xx.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/leds/leds-is31fl32xx.c b/drivers/leds/leds-is31fl32xx.c
index 513ada8445b4..a07f853c3b0f 100644
--- a/drivers/leds/leds-is31fl32xx.c
+++ b/drivers/leds/leds-is31fl32xx.c
@@ -490,6 +490,7 @@ static const struct is31fl32xx_chipdef is31fl3236_cdef = {
 	.pwm_register_base			= 0x01,
 	.led_control_register_base		= 0x26,
 	.enable_bits_per_led_control_register	= 1,
+	.brightness_steps			= 256,
 };
 
 static const struct is31fl32xx_chipdef is31fl3236a_cdef = {
-- 
2.56.1

