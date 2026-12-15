Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319893;
	b=M/rbsDSf8UDjuYgQnuf5fZwuorh4CBV01nb8IZxV0vJltZZ1FONK2fa/kG9W5WN2xjoe
	 yZ2RpWr2UgzfRRWKLiAHvIEpZ5FdaDvhbS/d2e9KNmaYC6fi0Y4KTIqsd1i9xeCQJCQwd
	 qJY0e4g5X3477GHEgWodqAcQHtL6cmog4Gh1IcgJB4sL4lC2ymsXA56bSxm3E65hP7xm+
	 +1NQ2DVFT6bMD3SSo7p8Oky/aAt5VeU1QqThc+Mfm5WJRy58oF0Nw9jBCEjaI2Td3I9Ia
	 EHI74scHrO87Khs7D2hlnE9Qy35/X7BCeTAjjO+KGMfOTU3lrRFqk9n1/sneJNijrlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kFkvuNjHfpusRCfO52M1GcPZnjXdm/zjr4AUzflTrlo=;
	b=gx4ZIgHikuWGCbUdgzeYKsHR+jHNIhLHjshw8mo2FzCRVOKwaQD4w91er7xlXkSU5d7W
	 nHemdFrxVOAsn4pG2CuQqa53zp+Vdw5VzD71bkwsHNSw/EeMUr7ZroVoCnGd3pA4QhD+4
	 OV3A0y+AEJYgOsb64WjVQ88IXBI7lmM6dnxpBT7yWR7+MSvDkLYNGJxwPlE3JtcbAiz7x
	 2J3F+l/dapdmBoVosg4yAmMcR9A+8OR/IsCZ1jUNwIjYQb/hvf5mHeIdmJyBrPJtJLnqb
	 G17ya0maQcv5WpLLeeWJt6yPkbaXAZZoLVpC8rcIo9FTW4iSAKp6idDukQTFPUeBqlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pCRJwv+J;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC4BE606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:31:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC4BE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pCRJwv+J
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1a3c08d6928so738479c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:31:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797319892; x=1797924692; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kFkvuNjHfpusRCfO52M1GcPZnjXdm/zjr4AUzflTrlo=;
        b=pCRJwv+JEKtEKSy0mgSRWNq/GNTIHy21vhmPO7EYxD/iEW+XtXOkw4Y1rUJdiMJjxi
         E3pqubNBL1N0CfJbPs6UCnfZhON+ZZWI4cscLrCcYETudoR3q922ATo3WgS8mnhAaZQ4
         lqRXOyM2NjAOT3MklKM8eKZWUOrFt0po2mdED+Ism64yZiccIS0Kmffym1hxrttZtLPe
         37PC/kaJwoS7ss0IRh21SXS5WEmaR2IZoa+BsT0IMPoeVkav82NgNZxvo5AdJPqIYWVx
         cjdUsZat5RSQq6Wvq+A3T5oVbHrrIVGCXelJMzXDu4Ut4yhqviwU2iHz8CR0j1SnKgr9
         0gkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797319892; x=1797924692;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kFkvuNjHfpusRCfO52M1GcPZnjXdm/zjr4AUzflTrlo=;
        b=EqLR3C0XP/yKy3sdIP5hXupusKZKSLU3eDCjyl5impjq4i01AyVl9zHHtV3PShbX8M
         QPHjcu5+wf4YoWCTBM5e5tC1wSKRcphqgRBNilNHhxWgw1r0MiVgELvEqqkTNSr45gkA
         Oxd7p6DzkrNZ778t1ZvqOeAnC/jlY3fpNSZZaAt9xvi/dQbm5wsHpjV8eUrANv9Dxxy9
         nxyPVK3JRDcy0v3M+SGcrLWvN7gQnAmCZC1IWcNwbWVF1ZFDq0zIhMzauudN5O/wNV2b
         Jbg/LRM1Jnz9F+Upg1MBRcrwBmUZxsD38DvZ61NbDup7ZNJp4EfxRzdavI+amWLyI3pA
         rAiw==
X-Forwarded-Encrypted: i=1; AL+hErGZwf/CyS2XYFn04X08OQ2OBvuSSbLJef2x/4Xko3QBR/EmPPyfsvsGrOvdXDRxye5yMf2Bcd4UCRaKmhI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9nJCnBcoM8qs/iJiR0A8odD3mu32soXLRwmq449beLIuT+wFIu
	JLe3fzRytiZYlrQUBR/EfnHgmNO7L8E38maJxAd/x0/cKTyCrmOsesed
X-Gm-Gg: AZFdTZckvLyQqT6dk5BbfKYMbUvUpTMKimPa62sUW2zHDn/UIXNEjKq1SeUw6JtdUSz
	gPcmEyea3gqE3zMGoJts9KfJWQlHAYGQrE6S0pNQY73VMuzdaw48Do6Z8N4rdMclAbxIEIRSfGo
	9HpxvaRfrTWVuaOo4phsOncvoVM+BzpR+7Z4u/29p4Ce1v/efrccmmuVp8Yni1WChXh7BBImqVH
	J+b+CqCqAPBtiun5CSCJXJjZ0MMIPGDD32eObG/J+kdZzWtbcXs+sxj06QF4/1yqS1S5EJgyeIs
	Xn9qHxZ/TgcKxqbuYvumIosSlVTSI0i/NfpPOieitQdK5q79EVhgK/CHpsOWRJaH/2/nf10PmJC
	LmjinIqz0CW7fUBt1ttRIfyoQ29CnnCnkiPHc+I1K2xsWRlEPEByk6079vg4sACOpFEoKGL7/8S
	zBiIyO2Y5QHRbOuJHDQNEysxcpMgG/5vzrvd7l5CYD4iClwN1gdOk3by8ncPIBKPZxPoh8eY3vo
	4A+Ik1B8SPGpyQG/uRyn6ws67vIsXnwP46tgoE9bznzq6RqWsb9q+13KL/GnQle3bURi+nfofRC
	6d5VdT64GbzXbrmUbyA82WHVSp1OALlngMQoxEbECLsBXdIf1X3JgOlqVhewlMrLU0N9mfGTzHE
	luw==
X-Received: by 2002:a05:7300:542:b0:389:9758:295f with SMTP id 5a478bee46e88-38a40b4e207mr1834895eec.29.1797319891809;
        Mon, 14 Dec 2026 23:31:31 -0800 (PST)
Received: from arch.localdomain ([107.175.82.149])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb30dsm2667065eec.5.2026.12.14.23.31.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:31:31 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 0/2] leds: is31fl32xx: Fix chipdef entries for is31fl3236 and is31fl3293
Date: Tue, 15 Dec 2026 15:31:19 +0800
Message-ID: <20261215073121.565149-1-jerrysteve1101@gmail.com>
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

Fix two issues in the is31fl32xx chip definitions:

- is31fl3236_cdef is missing brightness_steps, leaving max_brightness at
  -1 and skipping the PWM register write.
- is31fl3293_cdef leaves output_frequency_setting_reg uninitialized, so
  issi,22khz-pwm writes to undefined register 0x00.

Jun Yan (2):
  leds: is31fl32xx: Fix missing brightness_steps for is31fl3236
  leds: is31fl32xx: Fix undefined register write on is31fl3293 with
    22khz-pwm

 drivers/leds/leds-is31fl32xx.c | 3 +++
 1 file changed, 3 insertions(+)

