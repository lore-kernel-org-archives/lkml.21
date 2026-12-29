Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798512009;
	b=ThuZoC2YkJ2lr/kyALwareZ32pdRbH71IMke5Pa+XBdb4lyXyJUBA0zsu/O5OFtZfu5s
	 U5pmOlDzTYMSrayqCX8kEfP8+Eoy6aBSRJUv254q6++OjWEe32BfChhjd1OXIVtXClCx/
	 GUwT8jZYqRmYBMMFBUyyEn3sFaMM+wWMCoELqrATMf73eXND2b3fmOSOhIhCqZTNTzHXd
	 uabSWK9w0RpyhxHjcvExwwEmUntckJZtVkzpDZM0zWwCd+vz9MzdVVoOzVadgYyv+c0XZ
	 45ZrgkiE6Z3lhF9yYDCX8wZ8/u/gtkcywj/JPeKseSnqdGfxLaHmUznq/z8CWsb/G0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798512009;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Date:Message-ID;
	bh=v8czJlQjkCGW1wYwNOmx/o8VmJd2LPqqsi++qoUdbnk=;
	b=jlWL8wJbJMn4VC9cc6qDnVMhn6DpFhn/CCmD6AlL/drOr0dWhr4OvxnfiWRM+3lVkjZe
	 xbXqeJ9Vn9SZ1ounxJlQXGL9joZe49/4OOGPKcusAmiWD34d/HG7QTKf8Ve3rFYVIG9Zy
	 9szqVXrsIatZeOPct+SIFYisLs8XwmFQRMPQaW8LXH84ymp8+CSYAOxXTBmMsuKXO3zJ3
	 PQ5nv5FWz7f/1XJJUBPYr10Bx6IydXGf7ibIhZOVexTYcQTnTz0zqei+nse599r9G05z9
	 W0/bmyFNrEhxG6EneKCgRafrCRca1giGmfI0j/YTDd5OOLRJ0IVMis4GKoMgaKa0l/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kitt80VJ;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C207606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 02:40:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C207606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kitt80VJ
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38431138772so7017336eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 18:40:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798512008; x=1799116808; darn=vger.kernel.org;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v8czJlQjkCGW1wYwNOmx/o8VmJd2LPqqsi++qoUdbnk=;
        b=kitt80VJ/spaMTEpL4KT3SEHJd0azgvM3HGAn8HWbIrTmA++2mvO3gMSEqFGAMsyaI
         j5dNvXfSAWx/xeuGWOkqmScY9HSltA8lTnOhp1aUUhsQHb8oyoxOPvQNYX+rCnDJw5+f
         uYoVB7b+ss4DLcUHbe7C0pDWHwv/LOiZnjfpfEDHX0qGa6s3K0vWRE9ATDLzpiWnrc/i
         UowTgANrqGtBDOHEvwviLCEQsz2hhv3qFKrVl6KJx2SXdUWwn7kwD2HT1l+/xOd9KLgT
         JliAUniYHL7ETxTQii/h56KH0Hr90h57kPU7ObGLvCzGHOIc80os7+PImy4L8tFDADoV
         iDkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798512008; x=1799116808;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v8czJlQjkCGW1wYwNOmx/o8VmJd2LPqqsi++qoUdbnk=;
        b=wx0t3H4UhNZHqr0tJiCFrwioJxgTECVmJbm8W6veQZlNBQBqJ3KXbikz/BLi/OOEtn
         JnEp/auk0A0RVy1gix4MslzSJubU0Wu/QQkOj+qhoYEEBeoh8QFMe7YmWSYnPER2TtYA
         RN9uyngznqtXVWwfLZfzs30jOtKLQbAC2L27vvFvoYJDRjaU1J3RGpBMGP/VOXYXG3Pq
         1XKi7qU2y9eqJ2BtXsc6Wxdm+cpjyl2Xhk8T4yoCsDQrM4mS8edmP/w9EwNLMWZO42+X
         XxTySz5+CuU3zQFHmBRll7pzDubrjaRFCEs6kHUnXufq7AKRb+J7k7kN2Q81399DVlPG
         /2Bg==
X-Forwarded-Encrypted: i=1; AL+hErGjZ94duvyOvQotLqaZ2DQeB2WbQwHn8PDfDJGEw3kRowX1pg2hkjAL+aQ/ML9vZYqIZVrJRpyOn1d3U9s=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4p6wDtGh+UiVA63HewpiicOEx7byOhUo7MWPO+15YXXkrTQVb
	kVNLpPup3+e9OBJJ3jKYSsMCj9vIuULHXQ41BfvWjSjpeV9S9Vtf1FyJ
X-Gm-Gg: AZFdTZdoyTqhRJrWjgyNOsLhzkfol09YlDV5z0zrwnKDYkZMxlXjK6GbM1xzNVHy3na
	Al3tR8PTP0IQAcQwzOgV+vz8hLTKDMWKRrX987Xpdczkv+atOEuLinjt1eg4wbb9Q/+Y3JMSrlf
	1HsMpY9mZE6uKSMYwPYeTjLiP17kJIZpQGQGC3j6rbUY5zwaZkRZNC6joS0pxibSv+X3HDgA48j
	MIkOMMFdwAK7FQLjjIehyWKgzv8vzOcBN9nffNDCZ8T3HRf6vjih6DQqO9I6vg1dHWT1dWWre5d
	fQt2cweXrRwPApynlYTKZKe/3QojBlRQQCnsImH336twcp0APLm3UVaYGFjM5L3rsIcHXPeAXi+
	HOgX1XxUAQrJj0bw+CZziuYcGZhz95i9HVEaZICVFOa/QtOQQr0tEox+dYmh44mN9xfh0KKCZfL
	t9btaOKERF2fdTSNYHmxe3jbEgp2xS9w86oAtUu+dMZoE/A/WP0q/1UOCmcUQ+iriVR/xFPDUd3
	tzorTwZNj+XifJlNIFgWMzWTED2QR+hwfAojfQgjQiA1PU2HNOIFo7CbMfi8kQDw4LxsCh4dfQt
	K/NpjXs3zhAOLJ5/he91wDDk1i4D93bKsBEHKNdBKQtSY/9awoN3L6+laA==
X-Received: by 2002:a05:701a:cc94:20b0:1b7:8093:dd0b with SMTP id a92af1059eb24-1c9b2109cbamr18756544c88.1.1798512008033;
        Mon, 28 Dec 2026 18:40:08 -0800 (PST)
Received: from [172.26.70.161] ([129.146.27.131])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm99342221c88.11.2026.12.28.18.40.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 18:40:07 -0800 (PST)
From: Zhenao Chen <huocaijiasuo@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v4] Input: hideep - fix sysfs attribute permissions
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Date: Tue, 29 Dec 2026 10:39:36 +0800
Message-ID: <179851197644.15736.9001173463068956824@gmail.com>

The version and product_id sysfs attributes only provide a show
callback, but they are declared with mode 0664, so they appear
writable even though there is no store callback behind them.
Declare them with mode 0444 to match their read-only nature.

The update_fw attribute only provides a store callback, but it is
also declared with mode 0664. Declare it with mode 0200 so that it
is write-only for the owner and not group-writable.

Fixes: 842ff286166e ("Input: add support for HiDeep touchscreen")
Signed-off-by: Zhenao Chen <huocaijiasuo@gmail.com>
---
Changes in v4:
- Add Fixes tag as suggested by sashiko-bot review.
- Code unchanged from v3.

Changes in v3:
- Resend in plain text via a proper plain-text route; v2 was
  line-wrapped in transit, so the patch could not be applied
  as sent.
- Code unchanged from v2 (version/product_id 0444, update_fw
  0200, the latter as suggested by Dmitry).

 drivers/input/touchscreen/hideep.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/input/touchscreen/hideep.c b/drivers/input/touchscreen/hideep.c
index 9384657..7a7f64e 100644
--- a/drivers/input/touchscreen/hideep.c
+++ b/drivers/input/touchscreen/hideep.c
@@ -934,9 +934,9 @@ static ssize_t hideep_product_id_show(struct device *dev,
 	return sysfs_emit(buf, "%04x\n", be16_to_cpu(ts->dwz_info.product_id));
 }
 
-static DEVICE_ATTR(version, 0664, hideep_fw_version_show, NULL);
-static DEVICE_ATTR(product_id, 0664, hideep_product_id_show, NULL);
-static DEVICE_ATTR(update_fw, 0664, NULL, hideep_update_fw);
+static DEVICE_ATTR(version, 0444, hideep_fw_version_show, NULL);
+static DEVICE_ATTR(product_id, 0444, hideep_product_id_show, NULL);
+static DEVICE_ATTR(update_fw, 0200, NULL, hideep_update_fw);
 
 static struct attribute *hideep_ts_attrs[] = {
 	&dev_attr_version.attr,
-- 
2.43.0


