Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795969366;
	b=Y7YPXM45L1BhzyyGRDEL/zr3a57VUABzyXxCZ0UGvwDQmUenQokfXqcNAJK3Bq9ohzd7
	 SdNQMM7iD4ITJ8I8vuz5jBiLaImpzg1MJZhcGzBbXzNQcZYCO7sSPYiL/GoL5aNCBcwzC
	 ToYNsNFuizjvhOFgzTewWiac5UAB004GG7sFVoGNnAwhf/t4l4bts8Zz1kDH2vmMM0dEM
	 POgNIYqY5zdFXReSBPg10JlxhLD/xI3hxnoz22YOpW8ou13Iuy+ZOi03e5oJ02fCIFTAM
	 v5/i0Llh33NuLCLr9xsl3TvMxn3oojyASiEXBEfVbigaxi8AjvVhbFExLz2UPEkPRJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795969366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IxX/25VSIMtYNof1AtmrtuiyFS+v+GDGJC/ju6XjsOA=;
	b=nF6qcCWnTkgRwVYcQVuBSnuOmIfdQYuPN7ySqu8lbInbxfCAr7kzUcEQYWx+EvDMKhLJ
	 cAG9zWed00H2ft+8X1hYzcfrWTCHOvxeAOrIr8dcyqb1SrBQOqGc4KjgyU1DLAdLhK7nN
	 Z92shOi34/vnSQRlf2j8oPwIGgCPAobYtfxdwlmwa6udD4Eg9/GWh+4CPheJnhta4Svan
	 WO1UeHVTtvSNWGlj4yza2+VCz35MgmZ5kKFvIgvPC1+UIHtN/+l3dd62WMuNzxW3zzl25
	 7gvO2X3K7frKHaZSlGiZqG2qhNilZHV+OZMWivzhvoW7vYUJjcXgtFMvgCrn9Fkx2tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e0jYuRPu;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F586606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 16:22:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F586606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e0jYuRPu
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso68390955e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 08:22:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795969365; x=1796574165; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IxX/25VSIMtYNof1AtmrtuiyFS+v+GDGJC/ju6XjsOA=;
        b=e0jYuRPuC4NqEpjNk1tU7f4D4ywxQjgzRdCyUFVMJuMaV95X1N8QsfyDd0qBI4YpGO
         n05i40Ig1PhtLV7l0uR2oCuh3XKlH5LOdUEHv32tiiD9QS5O4H6dWx1j+70ApCFxLOdO
         /rGLmvyGAVNKbQZ7roj0ZIT34UTYZqAGE61zLnagoAw5iWQoDBUu2dyOi6ya0kJtGXb+
         I3KGH5DOVQqdqOuofFKI3z+Eho/umU5ZK5PBg9r0vdUOhd3sP9b1FhJd/xgiHMJIf2Fg
         ZBWcowBNF3awC+tFGDePpc2pO5Fq800Oomo2Sw1SfGYZyj0r5IctqeEQHodKxKga4JP7
         VDsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795969365; x=1796574165;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IxX/25VSIMtYNof1AtmrtuiyFS+v+GDGJC/ju6XjsOA=;
        b=a5NEpE2yZ8eoYLU/ows/q029bQSZDeWUGt6Z1mvxnizH7g0PGQjGKT9iNHLxsAYYtG
         2q/By4XvgqYjR+TeHwMumdoXiqTx/wTmLDkCVvba24A+7VUYB1/Cjm1HAEwzQpOemoUc
         xpjgGpBNLHudOFPnlV6nql4oiHNBxZRhw9Djuk9s/pIWSCg2+Pipik40/T7W4SZbBw7j
         E0BSb0T2hdq7rzOByKbU1jgD8wluUa6cZFbX6RFi8Jtndv94quZg5yW+v6LgBstqoqzE
         DUaFijDbij70IK6dvJtpaCKq3O7M7wXV8h6gL+wed/d2k7uhP6YglhPe7a6+fakykHGY
         oh4w==
X-Forwarded-Encrypted: i=1; AL+hErGgFmDkPQYu72FU2w7eIMrd7yhup09pJAvvIueArTOhl2+pfbtFHvPxkPdEVEad6MMHHZiaWoS3lGpi3bo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/NUiz6BBIYBbZp5Ywwr4z3XJRhiyfUfiNKkpzn75kuswdW+qOu
	8/NLnNYxnKUWRjuPwDJugOznQlcLv6PrQo7y9U+a+Tpag2WqgYPtT7FU
X-Gm-Gg: AZFdTZf9uCgFaLUxS7FT3KVfFayAj1z72bxHZ76kE+sBuRwDM6OWvQIySMWIIo9Z83u
	7WC0qLVYGZFDapJIqPvegUwyeiZW9MnEE2L/8Yy0RfsL8V+vmU5TlRl5+Y9w4RY5TOiI43zKC2n
	ABgGO0185D59noCuNBQWKUaib5eEnQyxtBw04exc1wrW8tT77kISiyNc7bGrgzDgdIkYUdS1YT9
	2jHJE5wLHA0+B3h43fhwbwnyZSMqSja+VFvI9F6S5K5IifM6sMPtNryo/0nyFmLuYpMf+rIzaev
	gZg79kGTa3aSCigvGUaweHzHaySO0hkJ18a68dKFLTdAWU5n3m5rzM4AviM2iUZm7JUDMwjiacd
	cUNa61z4tVjnpRXwKmb1jKE+PLAHXWY4kqMzQpaZbNfnmaa/i6dmzYod2DAr2AHUtPCj9hQ6n/q
	UHpq5QC44GgXlx3mCEJV5liuvzvQUr+T9YcYUqZDfQuasHWMCemS5/rqV3esR3o/nP7xe5yyDmy
	mQEQF8kvHsHwz+kp2C4w2V15oSmIQY+r1zIiyOJKAbfINOSRB182sr1Np/O5VVIUT5y117Bc+Z8
	XWxW6eCcMJTneC2hFQ==
X-Received: by 2002:a05:600c:4e0c:b0:4bb:875b:f23f with SMTP id 5b1f17b1804b1-4bb88827f0bmr590656805e9.33.1795969364627;
        Sun, 29 Nov 2026 08:22:44 -0800 (PST)
Received: from x1 ([2a01:e0a:12fb:32a0:6e25:bffc:afc7:a46b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm961918615e9.10.2026.11.29.08.22.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 08:22:44 -0800 (PST)
From: Pierre MORVAN <ryarnyah@gmail.com>
To: Hans Verkuil <hverkuil@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Pierre MORVAN <ryarnyah@gmail.com>
Subject: [PATCH] [media] gspca: sonixj: Add LED (illuminator) control to the webcam 06f8:3008
Date: Sun, 29 Nov 2026 17:21:18 +0100
Message-ID: <20261129162204.167312-1-ryarnyah@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Signed-off-by: Pierre MORVAN <ryarnyah@gmail.com>
---
 drivers/media/usb/gspca/sonixj.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/media/usb/gspca/sonixj.c b/drivers/media/usb/gspca/sonixj.c
index 2e1bd2df8304..83dd99114ab8 100644
--- a/drivers/media/usb/gspca/sonixj.c
+++ b/drivers/media/usb/gspca/sonixj.c
@@ -2057,6 +2057,7 @@ static void setillum(struct gspca_dev *gspca_dev)
 		reg_w1(gspca_dev, 0x02,				/* gpio */
 			sd->illum->val ? 0x64 : 0x60);
 		break;
+	case SENSOR_OV7660:
 	case SENSOR_MT9V111:
 		reg_w1(gspca_dev, 0x02,
 			sd->illum->val ? 0x77 : 0x74);
@@ -2903,7 +2904,7 @@ static const struct usb_device_id device_table[] = {
 	{USB_DEVICE(0x0471, 0x0328), BS(SN9C105, MI0360)},
 	{USB_DEVICE(0x0471, 0x0330), BS(SN9C105, MI0360)},
 	{USB_DEVICE(0x06f8, 0x3004), BS(SN9C105, OV7660)},
-	{USB_DEVICE(0x06f8, 0x3008), BS(SN9C105, OV7660)},
+	{USB_DEVICE(0x06f8, 0x3008), BSF(SN9C105, OV7660, F_ILLUM)},
 /*	{USB_DEVICE(0x0c45, 0x603a), BS(SN9C102P, OV7648)}, */
 	{USB_DEVICE(0x0c45, 0x6040), BS(SN9C102P, HV7131R)},
 /*	{USB_DEVICE(0x0c45, 0x607a), BS(SN9C102P, OV7648)}, */
-- 
2.53.0

