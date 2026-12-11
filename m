Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979593;
	b=LvJhH+KZYvnQTS3AW3NXMkcxls7UZ1EHNYAUbObZVhhPw1ipS7NAG8/R0bGUCTge+2vy
	 rKLWcGSFwjo+87LXrg2Kh5dyzTYFtiFeJPBlcB14OS6LmKm5lQ58qceTvolsVCM4Xonpx
	 qaCoYaMCAHDYA5cb9IJyY5neelPdh0K1AXxs0faI/PbZO4v5c4oeMmTXKmJ7GxQDdFoSH
	 srdXKRyVtdKZXP+OPecg71CxfswNQ/cm0w6vCCHav+Rfl0N73gupv0wQbfG/auerTFv94
	 8MtbYffSLubzxCEQ/gJtlmvw/K1oxxPsNg5R3CYcOeZoD6FMzwys9OBmor/JTnX+m3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gnAEeJYteM6QuK5TQPV8fUwfM/1LSulkiitSfEiefWU=;
	b=gVx939EByVnPJ6qQeJ7wxs0ZquVYsSHgl+Gl20bVMLuS6FCiY03y2088QudxdM5TJoek
	 +yPJJjze6X03cxF1//cBC335hOymaT4SFIwmx15aJ4c7HGR1rQSLY0EMuNLSoXl/fwrN6
	 uV3lRJW318ye1ZrA5wwgE01mIVOiJufi+LOiNpjGRyMDmFf7zdVnm17KYW238b7PHX4r1
	 KEEmPUshA6SIVSswg7RvLR6by2SLurCgAPWH2sfnU1kPKeQQz1pJ+DGcvxUanuvWLze6T
	 HAbPyUVoPi6vLkEO9Gjn2mTxem6jwPdSv2gJ5IKdUNnyordQMavSwQ28dOE/zuvsjig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="kQR6/4iC";
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6CC4606A682
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:59:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6CC4606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kQR6/4iC
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce1897021easo597854a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:59:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796979589; x=1797584389; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gnAEeJYteM6QuK5TQPV8fUwfM/1LSulkiitSfEiefWU=;
        b=kQR6/4iCKysmP7cUq7hd3UUymwvlPDwLrtXXvAFnYkxyIdTgKLhGTLaTIx/5WTsEb4
         OysDUNmhpEEBRNAWASVMNnpsnpKbNXN6tisBlPPjrp290z8ncVYCCtCKxGDqlZK3Djg0
         QOOjPXHizYCBoJu0hKNVDzXgIckO1xYDArLwpX0guilCV5GZX5CTblfFwoDwS2CZB9VO
         o6q+D0IUSkXLBGycnmIKjozyN4EGMPW0D9Cy05ZwmEPDgHod/QAR25r7Q+ZpTwZiAngJ
         izWXnl6ojv5V0rZr8/KTFdrm85vT6L81xLWBYI5TDtUd09yuGTxpU3v69nUk2TURBWLF
         Y5wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979589; x=1797584389;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gnAEeJYteM6QuK5TQPV8fUwfM/1LSulkiitSfEiefWU=;
        b=R9OnEdYdCH8PpwmtS8iunvE1sNoz8Ud6iow/WxPjrb5LxyFa5KwNGep3JaCWEuH4sI
         TAR9WkcOgbQZl8J4Y29aV76bItR8NWN3eJqKSxk552bNqjUTKfKWTlqAz27OvlAg6MEv
         u+u2dT5xWPho06msjcrjYaE/0+8HfTV8+VOkJgUsR6SHMpAI1yib7Qqh2CVwdvA4mZX7
         CBjaJS1bej4odDSHA3YIYYIrXm12UpN9R4ZF8b2M+MaxYtJPrMJaVYAyHZ8K8ithP/ke
         nTUu2uNLwQEUTs1ElxIJWZ3/7AoWmRBmP7MkLHptiJBCOqlAJPHIzyMZKbvIETAo2TOf
         m6sA==
X-Forwarded-Encrypted: i=1; AL+hErH+ubCNggmuW73YJfXKn02dgf8pNPJAsdisxhp7o9pLb0VRCumFcP8uKIJjPVAUqh+o1o59R9Ux8AOvSNw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9uHvOEnV8EKTW9W6eE6Jxq/h8OSgvoOvVzHUbFUx1rPi64G34H
	VQOfuuwRcKcZniAbohOHqNMNe15nwH5Lzqkk0LODzSC3fIWgreXBa6bHqeyiPAOIruE=
X-Gm-Gg: AZFdTZff53Ojyv45mKyYxFfVaeSrSFzmv1MTdI83NQTSYgu2dctOr/sMpGaW9jpDQ12
	S3zdBK4l6+oAx7byVpU6ir6rMl5KIJ+4qZwGucEcWmT0VZvHX+/69/N0ZudCcfovf3Luob6SrE8
	bzZshykKpMpzhQ629quStYfyExo9VBFbAzeyyzMf8CBIN7qjFhf+MTXNE4+i8m/48J3UjqeVw8u
	HD2Nyg6482g0NhZW8Q3v59aisCP0aNAyv/8c75DjB71WdPebMfVFU91raElDVhs31ECBXpx28fa
	C5yrtsvTuKdeAhY9pL2a4vbH4qdXnlGWvwEijdebfSN2PTUcguGegldNFlHtmJpsCocdyuX+uT3
	YcaECGFFo33+SX/vjjVpWlw8EBCvvU8KsC7m/8VaGMuqKEpn79iMgqlRNg1q6Sdg42yYMaC/vzm
	w2Lr4xhT6BciHQAokE83xja3dWhATAxtNii51LS9Pk9IKEVOzH0MeF9u3LMz9VQgska0PswK30H
	NzqJLvRlafmjL2hL9affWvOK1lZp/9WBMiSvFWs/FPwhLWw/+zvRU3kjtObOGByPf1qN3K0zKWm
	XnX/99BwLeIAQP9yTe6eL60=
X-Received: by 2002:a05:6a21:e112:b0:3fb:2d3e:e60c with SMTP id adf61e73a8af0-41f334b7385mr2274388637.58.1796979589008;
        Fri, 11 Dec 2026 00:59:49 -0800 (PST)
Received: from surface-pro-9 ([1.232.94.44])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c89801sm1080195a12.20.2026.12.11.00.59.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 00:59:48 -0800 (PST)
From: Joonhoe Kim <26rote@gmail.com>
To: dan.scally@ideasonboard.com,
	sakari.ailus@linux.intel.com,
	mchehab@kernel.org
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	hansg@kernel.org
Subject: [PATCH] media: i2c: ov5693: Limit the analogue gain to 1x-62x
Date: Fri, 11 Dec 2026 17:59:39 +0900
Message-ID: <20261211085939.12161-1-26rote@gmail.com>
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

The analogue gain control covers the whole 11-bit register, 1 to 2047 in
sixteenths, but the sensor does not follow all of it. Going by the mean
of raw frames on a Surface Pro 9, the gain is roughly proportional to
the value from 16 (nominally 1x) to 992 (62x). From 993 to 1023 it drops
to what 512 (32x) gives, and 1024 to 2047 repeat lower gains. Values
below 16 give the same gain as 16.

An auto exposure loop that raises the gain past 62x in dim light gets a
darker image back and raises it further.

Limit the control to 16 to 992.

Fixes: 1b630dc0e6c6 ("media: i2c: Expand gain values for ov5693")
Signed-off-by: Joonhoe Kim <26rote@gmail.com>
---
Tested on a Surface Pro 9 with next-20261210: the control is limited to
16-992, and frames captured over that range still follow the gain.

The upper limit has been too high since the driver was added, when the
control went from 1x to 127x in steps of 1x. The Fixes: tag names the
commit that set the current range, as the patch only applies on top of
it.

Claude Code helped find the problem and write the patch
and the changelog.

 drivers/media/i2c/ov5693.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/media/i2c/ov5693.c b/drivers/media/i2c/ov5693.c
index ca352d70a..0c9006175 100644
--- a/drivers/media/i2c/ov5693.c
+++ b/drivers/media/i2c/ov5693.c
@@ -54,8 +54,9 @@
 /* Analogue Gain */
 #define OV5693_GAIN_CTRL_REG			CCI_REG16(0x350a)
 #define OV5693_GAIN_CTRL_MASK			GENMASK(10, 0)
-#define OV5693_GAIN_MIN				1
-#define OV5693_GAIN_MAX				2047
+/* In sixteenths. Above 62x the gain no longer follows the register. */
+#define OV5693_GAIN_MIN				16
+#define OV5693_GAIN_MAX				992
 #define OV5693_GAIN_DEF				16
 #define OV5693_GAIN_STEP			1
 

base-commit: 0caf783ff13f7742f816097f9beab830026a5983
-- 
2.56.1

