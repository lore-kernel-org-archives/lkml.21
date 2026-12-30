Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640105;
	b=1iNdeBn+zSPxPspW8BWWQWF4DmriDQzHpSDgpmlyqbLUHuOre1xE49oW/OuHUtOHIrwF
	 zJohccM7adXizChOfiKeavwt15Q5OsPJUUobEkTTn9KP3lHPDs0I8ZTohbT3IHzEHOVgU
	 E43Q7+FEYRkKVDD4UI4zB9CdwNirFiIU1fWCUHOpWNIYAczz3ZbxkwWZBKY4mZbUGnqlj
	 2MMO2pUMAx3aoFzZthqPvB633Wb+1NskweEYhBh5LGp9GOihrexR7V5aXWvGpJcDnF7p1
	 fjs36sgNEf1Uf2iyhGeTyRQQDjLB8EIhagzpZfZI0VyuwxaXfBpHfBGU//O1Mkade5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ubR3r2B62tpWirSRyfggmzUrJjx8cIzFa/23NhxvHPA=;
	b=DWfkKijctgYWx9Y/RDYfHI1IrPLp2LuKRLwhVEpryfMz4YblXeLpgmWCCJh5Ns8KThQq
	 4O7s6KttG962oHYhkwiFnXj9Y1L3Yutw+UOWMQjY/z4TarZYHn8KiYXKTc4X40Y33WR4x
	 yREXmeAGmyPOquDtOkx9HSKFa0P2vooqfj+8o2gDhQRrGT47xEvCcuchoxV1+Dg/J2S5M
	 ED/Q0fQY620it9JMzTsCui/axaSEHrsfkBbbna2PfyZz/kbMMvHWCMlcAGZiAtyI/4mRg
	 fu59kGyeWuRw2Q7NMhw7vF26GLCuIiXk6P1MrjZWShUy+ahN2uS/EWG1Li1Sz5vGTuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a4H8HCjz;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EEBD606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 14:15:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EEBD606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a4H8HCjz
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a3a7cb097so13548128eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:15:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798640105; x=1799244905; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ubR3r2B62tpWirSRyfggmzUrJjx8cIzFa/23NhxvHPA=;
        b=a4H8HCjzLUKToRA3spZqLSZYYCbSzYOWoSjNkr6drabWn4aolJWdno7R9aqTsuX/Ni
         QhaUXj2hvXnd7uvsIakPI1+bgb/cSelDs6e88FaWwzonCxBlGdoVo6tBmyKcmD18151s
         enWfX4OiAg+GUnz8LhphsnimJmWS/6sY7E2WQdVIXD1BgrjeM3vlk3QhOBW6kx497rFM
         LxqZAqfnG4MJbYUwSVH7+fw4x9MrqjT8q5tuu4uDmi5BGvP4UUOw6Zlw/t96HkMWtTnC
         Jh72iNRJTggaL6T93oxtK/Bp52UZDOuyqOY0x+rMBRTlBUNmDYdl71ZPiVBkZ0cEvwrp
         6x+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798640105; x=1799244905;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ubR3r2B62tpWirSRyfggmzUrJjx8cIzFa/23NhxvHPA=;
        b=K9jeXlthgSQI/7jt7F7ZGXdbGcsmxQa3wHjQK2obwB1ZjZPCnRh6GiyGjmAPK/bn1n
         ai2KL16rc7Iq2vpG27IiZfDn35hSV3PCUJiS+t3yC1kCYS2DZltY3BU0tP2OYPLxDbjz
         02OczM62HM/uScqTIt36T8kSWjeQK0AfrxS2mign5+3wU03SuwtGTbysRaYJ+4mfUJ7w
         McSW18qpagkZlLJA+0GZkyYy5ijTMkds/O5XvwigFgXtqttqgCYnklhuJEC6n5j0DpTm
         BqAlKQJLxQPTrDRbsQ4m5yggyhAdOCeJ2sK0ne7jEqzycDUOH870VoMXlhuID8Sxcu54
         4czw==
X-Forwarded-Encrypted: i=1; AL+hErGSynIBSFPl24umHMnuuDYnsMHlDRWRQPmg9Xwc8NWT82FxCwQmdj1lC2nF0CPnvys1W1g6USM2xmlJhi0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4Eeyq2Zauy+FRaSg/JdmNXCyDMPb14oSY2vPkWrTPFO+o/icC
	fhFURK6l13qsejvGhi6BH7jn54nG6e9OeaXOCa+CbLI1WEOshcpXJVDc
X-Gm-Gg: AZFdTZdiiDq1nZYn9aLJRsTxToGdfDGjo++G4XxLPSggMSYTG+R43/ss7oQah8ngey9
	bV/F8biu8ZL5Q3jsm5BAkG60WBJ0bd3MM+oUk9p6NMrg7IRVTzRI2JU4cwH+eMiOaHzluswcH64
	PE4zYG7CP2+7sngSJXMLPCqjhnnEHL8fjeaAgPhdRUH4F8mo4jfBNQ3HZ7FKEpNWcxYt8zL24Wc
	ZJHg4Mb8+uBy2/Vx4hXnRlXxYIc1aTlePHHM44rn9Swry5hTg0yfavyVReUpy6ymUIEkLrZh2lB
	SfxbTuozEkoG7aFBlRx4cjaPXc3OKjpPJ1ZMr2pdTXnesPjo6CdT45K8Ls8nyMwNLIL7qXXgsfw
	LFOHYCU8+F5Hl82cVsOm2MaXzpGt5uUSC9qQfRSDeU9DX6CcEUTmzM074Kvk90iL6yKQ7wmIQpy
	2vlUVI3s2a8loCmadA6YjEjH7Jc0BQcg+nPd3nvIdGhhXCeH02uRBQRRN/7kw5EqJRztPHFBQsN
	fxbhZEC23tkqukF2O2kJwWN1bAoNMfhNVomVAnCR6IoFo46ndn9E4vSbklpI02pI86onaiKNhvV
	w9LiApDcOtdFvb6aV7LsJVaJgKSKwpOOI69JEhHQLxJ5a656U6+NzjbZ/h4=
X-Received: by 2002:a05:7301:685:b0:387:4ec4:82ab with SMTP id 5a478bee46e88-38b181e792emr39703640eec.3.1798640104528;
        Wed, 30 Dec 2026 06:15:04 -0800 (PST)
Received: from predatorphn1671 ([124.123.83.182])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm87911856eec.15.2026.12.30.06.14.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:15:04 -0800 (PST)
From: Mathesh Velayudan <123v.mathesh@gmail.com>
To: mchehab@kernel.org,
	sakari.ailus@linux.intel.com,
	dan.scally@ideasonboard.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: git@apitzsch.eu,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mathesh Velayudan <123v.mathesh@gmail.com>
Subject: [PATCH v3 1/5] dt-bindings: media: dongwoon,dw9719: Constrain sac-mode for DW9800K
Date: Wed, 30 Dec 2026 19:43:59 +0530
Message-ID: <20261230141404.155589-2-123v.mathesh@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230141404.155589-1-123v.mathesh@gmail.com>
References: <20261230141404.155589-1-123v.mathesh@gmail.com>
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

DW9800K stores a 2-bit SAC mode field at bit 6 of the MODE register
with default 1. Constrain dongwoon,sac-mode to values 0..3 with
default 1 for dongwoon,dw9800k and move default 4 into the else branch
for the remaining compatibles.

Signed-off-by: Mathesh Velayudan <123v.mathesh@gmail.com>
---
 .../bindings/media/i2c/dongwoon,dw9719.yaml   | 20 ++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
index 8e8d62436e0d..c87eae9ae22c 100644
--- a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
+++ b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
@@ -43,7 +43,6 @@ properties:
       - 5   # SAC4 mode (operation time# 1.20 x Tvib)
       - 6   # SAC5 mode (operation time# 1.64 x Tvib)
       - 7   # SAC6 mode (operation time# 1.88 x Tvib)
-    default: 4
 
   dongwoon,vcm-prescale:
     description:
@@ -69,6 +68,25 @@ allOf:
           maximum: 15
           default: 0
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: dongwoon,dw9800k
+    then:
+      properties:
+        dongwoon,sac-mode:
+          enum:
+            - 0   # Direct mode
+            - 1   # LSC mode
+            - 2   # SAC1 mode
+            - 3   # SAC2 mode
+          default: 1
+    else:
+      properties:
+        dongwoon,sac-mode:
+          default: 4
+
 additionalProperties: false
 
 examples:
-- 
2.56.1

