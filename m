Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798509718;
	b=i9syNBscLcOS+lUlGjd/mWs0gPHUqLMSDv7eitZxtY2oPE6Hb4Mh4JBVRYtluuiieAxg
	 1F3jp1OQX79Kd0wrfeBby0yTZTRozioHLavZFK+XJZnekRgorq7dUaawmJZAOD2TwXLrs
	 MH8BR48RUyMed3pvdzVdWA3WPXtv1ZWtubxLGShnyIVyK0dfU6NgtBJRhY+UaaTWnpt+k
	 gx4DdHt2ompOS5Ue/4vP3mX1PGcOCVa/fwtFAwB8ktAnvJLTDJoBXxSAU/xH0KPrwXlZu
	 EbcZzPvyeRXIwVUMBZjCbWuS3hP0QpJNflDngNMJAdytNi0DBqn2APKOQehYzecvWKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Date:Message-ID;
	bh=OgduyeitMaGty+ftr2rwNT0Ulw2fq3xIl8cw0uyV+0s=;
	b=QC/9PJw2c9SLi/WHTRO5kin0s0zlXXdTGfThmry9vJGd5d6t58vuBi7QKSSpXRwhlQnp
	 4EEoWt3MILWrikLuxejlzY6j4SHJJ9BjcDxWu6fu8VrA5SoqF3DZKohvHwMGmAQsKI5oj
	 JbEX5EOE/rFdDZgbsu5kI5/6+wTD4zmbQ63wje0hfqMMvdhPNhrc2C7Nno7k3X9NfmtLR
	 BD6cJwjefYpxzWGwVYEIIajOYVvPRH93e8SE+Zb63G2yCSWHUF9i0HbA1cNaF0SXgzRUV
	 aAhWurBtptfYPDjwzriqPcACyT+kUTUZA2Bu/m+WxoLgGv11E7v4kkEQ3lKyfsaHDKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IAHhnYBs;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 332EE606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 02:01:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 332EE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IAHhnYBs
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce46f965939so846335a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 18:01:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798509717; x=1799114517; darn=vger.kernel.org;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OgduyeitMaGty+ftr2rwNT0Ulw2fq3xIl8cw0uyV+0s=;
        b=IAHhnYBsBZ2KOUY8+Ly2NpSZ2ctrQL1iwuRl1Ltb2iDWr/CpGRzz58rEPwq48Zhil0
         Af0R9M3h4ooD/4kpdZrWVV80PbljbksRAludvjqZyfj/ucm6za44rvJiiUpv7iFLvAuA
         EsNNrxDdTSKr6Ea5zkzFQb8NueN2W/NJweQdu7uZXvL9CNkMkLSi0PxyV3gQ4iuRFnBG
         d5pS5ACDoZYGRzK8g+FJpuL/K02U/dEUqpMmgkFXhp1Tqw3s6i+8/HYJ7qzmABtMQxES
         oM3Cil8cWtv+XMRs8Zw2C5YzRjJzJDsWIjUGTVkZWmIabwyBdPaREnLGxUmOcNvbaMoP
         Hzaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798509717; x=1799114517;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OgduyeitMaGty+ftr2rwNT0Ulw2fq3xIl8cw0uyV+0s=;
        b=Uau42/O2HbyubUjBLfza2FsNXcVoFuARdFEftoS0C0OiO0oeTrkV6IV65XdDsLYjZc
         Ayr4qwVdBDZPrP8UcYFO5trJ0WrUpSgJvmfRfsIcpO4gmttN29KwVympxAVQlUB8oinc
         EXb0MrL8fNOveb0sM5U6yHEfyaIjvmEOg11qUuan5sSjYAiintdopem8G2mUkrzZkX4s
         OIMkUR+mCqe0fuUD4pfwvdeZW7F31VvVfThxXKLDXB1PmzGXVbLcyJitXQnKmHINtwA0
         fU5IitVigtgpn4CuTg8U099wV1qS8m1va3UJaIFb7kZDOjIQPV+/A8AuKQgg1JbUcOAJ
         RV6g==
X-Forwarded-Encrypted: i=1; AL+hErEou5RDDOmXwYJO+EOu/gDX2nx6Zz+liV61uX9NMdQzjRxeAkBC+iWM8Ov9cDe5JiDHowcMjmpk3KdPVYk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNRQUkbB5osR5tv7L5+rgdmPqXq/Mhj3mkVpIv7hcyHGao1QWa
	EZxQvDm113pJWyW08/Ngs6wiZvGhKhummykoF1SjLeyKlecD3cbCWqKt
X-Gm-Gg: AZFdTZcrx7YVtsCupinmjIyqjquhhkX+WiBquioVdhCys/7YszktBMEK1G+NyA6q4u8
	zGagS0y1Qa55JgOl25LQ7Fxs0wiPCNIlF+xkEOjnsHhmzaf+pBYjHMBPjwB2MAonBxQEsFi9uO/
	kLiY3UKqaav45MOFbLF8R0ltKBW9dvgCgKN0AqHrcH9aauPaP5cumTBLzJ0d4ejHbBqnk43JP9w
	rZfdPQhCw/zD0HFW9nAVrzFp2ZMKzpVN+bI2ExX08mDx3EbjSqjF28J04JynZ7zUHBBeyFs+Jch
	ohQ11sW6/Yk1BHH2ckcUKM+EqCB8x/fKdeynGHK70vW819slO8NX43uTxrTHVdaxtxdZgu0upvX
	K0zFatmVlODYipND2JO95QhBj10wkaQ0ccX7W6qHUjTDZB4Nmg/73XKLxGmVjZgTAa4M5SlGWzQ
	4iKgiMFxPmrYZF5gBCJ6eWWQhU02Aex9i6+YkXJmJws881L6ZnZfEO7gm41ZYgLAarJ+8jK69tW
	thpaNRLZ174Bm2od/qhWwfFnGfFK9fdb1CeEsSmpCLn6aRztjV1JsK36tRDiWotGUNjOosvUdXl
	NFG9jd52mQO5DBk4PLReV+ZDwcvhldMoZYVGbgcFwUmgd1WXbCtTuH6tLfXC/3hZAtdP7rSGAmO
	mNTD3UgOKRnoVixF++g==
X-Received: by 2002:a05:6a20:244c:b0:42b:ed72:42ea with SMTP id adf61e73a8af0-430dd225adfmr18264778637.38.1798509717427;
        Mon, 28 Dec 2026 18:01:57 -0800 (PST)
Received: from [172.26.70.161] ([220.203.38.41])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d363218sm20800197a12.29.2026.12.28.18.01.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 18:01:56 -0800 (PST)
From: Zhenao Chen <huocaijiasuo@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3] Input: hideep - fix sysfs attribute permissions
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
Date: Tue, 29 Dec 2026 10:01:20 +0800
Message-ID: <179850968086.13704.16776901090071404455@gmail.com>

The version and product_id sysfs attributes only provide a show
callback, but they are declared with mode 0664, so they appear
writable even though there is no store callback behind them.
Declare them with mode 0444 to match their read-only nature.

The update_fw attribute only provides a store callback, but it is
also declared with mode 0664. Declare it with mode 0200 so that it
is write-only for the owner and not group-writable.

Signed-off-by: Zhenao Chen <huocaijiasuo@gmail.com>
---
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


