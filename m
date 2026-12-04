Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796415882;
	b=E/eQcryyV4up8S51CEP+yfkAlpeKS60ehV7nrL5KrJjSgDcOWkYXmqoEutOAL7qnx5q8
	 ZV1L5mQ9mp36IOiAmvb199vtnA83Lz+ZWPNPI/RYy2VdHa1zST1y2A47xxNfbmuVcEeUI
	 0Pv9VXjrCWXJtzfogi/FG+cd7Hz9XSNhc1D1SgNIdauHug8Ty5j97puKLzZdK3eOKQrn+
	 QAVkajr9MSzWvU6r05BIXQ4BqAwXVYagTkBdh+EVqIYZXcijBZHagvvreS9mgz16fde8Z
	 vps8ZbsnY6tccd+SaawjKS0X45te1ULfJeT4RClvZsB9LhwItitwHk0z3KvFr8rc+7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796415882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=MtDp4fiTnmCzsOm1YwRlbscvL5SFzY1P/9XIrJTmyFU=;
	b=5kY8/QAtO0hdt+Or3H6Py/f/ZhVPT+FoZdeFa1qTto+jbnYFsHx+R1B8jcLMC1T38aRe
	 I3B/VzBuA9hCHZX9TdyLwI2Fp34//8MY159WuKrYNnP6yKWmAjwtLiXopCPM7QbnxusFO
	 u9Z3Cv92ea7hD8MyuH/HwiayhxiEgwxgw3tHyrKOQq2MC9bstPVJnaFaSGw4Ck5kVFqLa
	 kSZJZTTZod6psZCKAxVf65L1xuU3F/3NYCjR8r/12ovsRnlmJho2fnqyUANXB7I6nwhy9
	 iWyXKTFJlyJxjD35VPxx+ztsNnKkBv/1U3dhsEkduHUi6CiYKjPYxuhqhiYr4jX9TrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DRE1dQtE;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1789606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 20:24:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1789606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DRE1dQtE
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1a3c08d6928so2101315c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 12:24:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796415881; x=1797020681; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MtDp4fiTnmCzsOm1YwRlbscvL5SFzY1P/9XIrJTmyFU=;
        b=DRE1dQtE/IAMcP/FUcnvaITVVZEohGEWVNm8zqxOzNjvE7i80q4vtIW6KQoxC2nwdn
         4AqvtejDKYYia6JWz0qrfj2qCbRDntriaMliAQldP8dpIqqaJczZ4sMWvDISJWNyG5/S
         jrAm7fj2PTXXDVd4c7dUrz9FufShfPGC8sjuqp+Rwbz7MrNNJiGgk0s/i+zSq2W6Uzpa
         8JAFs4lYeHGegU5ZY1r6iqV6coP6O5Mr2ynfbSnqxXvnJLeKRs64QleGK3+v97bs7/d+
         0JqBdb1DOGOVI8RZIbdU5AkPsc3NyAOcvcV2TRkqIWtT6pduImbDRyJxCwcmiCmqMMhc
         PJ5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796415881; x=1797020681;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MtDp4fiTnmCzsOm1YwRlbscvL5SFzY1P/9XIrJTmyFU=;
        b=DBQ6YUt2RWBmmW55GKVX9nhDNBDaNrI6MrwfPmudlpY/vQUVFtvgvy88T4YRh5O8CG
         AAVTDZGWU2R9I3vi6/eIi7HKe01owds14uItkX22Ij/b6jjG/rxSUQrnIPEP2SWwd1J+
         TvDrzMmyPO9+VtZme+YmTSjv5i6u+c/0FqC6Vgua/oiGK40y+rs4r75iJA5Pw+5y304S
         8RssqWgsITN9W22f8c2Mffrwge5IO+kly0JycWXCgd9PoEtAehSsA15OyAckhlB2vD94
         kODPRcdn7kWhAhFoBtvyASYd2NuAEX3hFUT4T8ST7wNNvRe3Yv80j1ZYRned0Ujap5cj
         +eKQ==
X-Forwarded-Encrypted: i=1; AL+hErH/WUdF6hgBcZGY54elrI3s+j453l1ZGLJ1j0AHCQvKl3hPkPSexa4cxO85uW+HujF2hz4gMZHF999w4xE=@vger.kernel.org
X-Gm-Message-State: APuU4Z80/oyLZCpbfFurovP+DniiVt1YS0g5Aht9idNJLFWHRUw0i87u
	o/412LA3eNorXBPs1GBBGXS4rwoAsMEtZAj2PM/ehuw5AZHxMpy/PU4u
X-Gm-Gg: AZFdTZf9NhNxwYgjFbXRNOaMrUKgHny3M0Oti7HWJ2Xu8zKKfDPyz+qe7BKeflYkMvV
	r+/EL29cPcOW3bCi2CIscmMJcIeyGRwtBfoEFy/bkJLiCESl17u3F2fCo7zPzw9CTLurCfprEyT
	cWE4LNBv+YXVcFBEzxAfocxDs45nrmnrA0N2CE3EysjQkZIzmpvWeSQyeMUeKiPKw3I1wuj/uZR
	cjkS/CWKYNtpXD4QJqgSQLNUTTQEBcfE2Edvri6aux14/Z1xp61K31KqSW2r4TYHckth6Py46Ci
	rUWb+VfBzGHvM0x7RrP6oGJ6ChJEPBJZ98JFBq+6P7y2g926oRwN8hSdJudQ5ioduNGwTm99w3r
	0J05rQYAwgteOs6lpwUDmeNk/HcL0g+N1cSyY9DHjH3upmOmgoyZJpdS8597Gq+2O3TYuYyF8xQ
	nOApKEBiRL3sUpY5ZTj0bGWg4QBndtoMP2zGJQ9tXmQIvB/ATbwkQja3+rSqsZjg0kAbc6fMJEd
	AyhsjYD5Wo9MHfyqF1+RTbOeQLFEUeONoIQD9TwaIDn9+AAxENa3+9DLBHQAKDk64MPFsY46m3r
	0zECTIYc+tQdxQ/G/Woy8SXy3mnYeSK8ax1Sow7dLcpJpPjWTZux
X-Received: by 2002:a05:7023:e4b:10b0:1b5:5a81:d388 with SMTP id a92af1059eb24-1b5d706415amr2643414c88.4.1796415880967;
        Fri, 04 Dec 2026 12:24:40 -0800 (PST)
Received: from ubuntu ([2804:2728:23b3:7b01:d70d:b61c:7225:876b])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6455949sm9686028c88.9.2026.12.04.12.24.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:24:40 -0800 (PST)
From: =?UTF-8?q?Vin=C3=ADcius=20Bruno?= <vinibruno.dev@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Rui Miguel Silva <rmfrfs@gmail.com>,
	Johan Hovold <johan@kernel.org>,
	Alex Elder <elder@kernel.org>,
	greybus-dev@lists.linaro.org,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Vin=C3=ADcius=20Bruno?= <vinibruno.dev@gmail.com>
Subject: [PATCH] staging: greybus: light: use sysfs_emit() in show functions
Date: Fri,  4 Dec 2026 17:24:23 -0300
Message-ID: <20261204202423.92623-1-vinibruno.dev@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace sprintf() with sysfs_emit() in the sysfs show callbacks
for fade_in, fade_out, and color.

The sysfs_emit() function is the recommended way to format the output of
sysfs attributes, as documented in Documentation/filesystems/sysfs.rst.
It accounts for the PAGE_SIZE-sized buffer provided to show() callbacks
and prevents buffer overflows.

No functional changes are intended.

The commit message was drafted with the help of an AI assistant
(Claude) and reviewed by the author.

Signed-off-by: Vinícius Bruno <vinibruno.dev@gmail.com>
---
 drivers/staging/greybus/light.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/greybus/light.c b/drivers/staging/greybus/light.c
index cab02b5da867..2689f9a7524a 100644
--- a/drivers/staging/greybus/light.c
+++ b/drivers/staging/greybus/light.c
@@ -173,7 +173,7 @@ static ssize_t fade_##__dir##_show(struct device *dev,			\
 	struct led_classdev *cdev = dev_get_drvdata(dev);		\
 	struct gb_channel *channel = get_channel_from_cdev(cdev);	\
 									\
-	return sprintf(buf, "%u\n", channel->fade_##__dir);		\
+	return sysfs_emit(buf, "%u\n", channel->fade_##__dir);		\
 }									\
 									\
 static ssize_t fade_##__dir##_store(struct device *dev,			\
@@ -220,7 +220,7 @@ static ssize_t color_show(struct device *dev, struct device_attribute *attr,
 	struct led_classdev *cdev = dev_get_drvdata(dev);
 	struct gb_channel *channel = get_channel_from_cdev(cdev);
 
-	return sprintf(buf, "0x%08x\n", channel->color);
+	return sysfs_emit(buf, "0x%08x\n", channel->color);
 }
 
 static ssize_t color_store(struct device *dev, struct device_attribute *attr,
-- 
2.53.0

