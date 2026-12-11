Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969292;
	b=kAsalKHs7BP+1xqj0YKip6rbyZUI4mX7pTfIOUwwpOXqVM6X61YGdWc4GXQK+1DSKoyF
	 EPm/YixaClSVgp2YwbyBm2PxRl5js7ie03l+khTElvZUa5w/ZMrnCymCeU8cmpuf+QCbp
	 flSRkOTH1sSv+hTQycpMvEBTz9/JRpxJaMOWJUXs5SvCJyMI/ufx+syr/SnJAgY1UYXr4
	 bDYuC16oBHY0Z2HPbfsaS4fEVjOZVBP/TM3twlrrWGnImnJ3KrxWLxbrL2h+6VMAdjJiz
	 eP4pDfM9hpVkIDAca/cSXHOOaCUSsR+VrW/S7n8YaYzwrOV8oOcfYVPoYgji46HD0iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jbL9uwxyrRZ25i8qNU5lrUHRBSwDMRgYzR/Y/33dgmo=;
	b=RY45qqNS+1Ii+ESI3fmKFPkdXtOAWkY5pk3VRTULfYSprS5GP/7EEsqnkbOsRIy7KopT
	 +A1XzO0AuLVlthhre2qQcYTMxj0RMWeBjYaur1HTyFVbWaz0C8c86oewnmujQyXHWfN+y
	 OAuq3yQbVRv36BGblYAY7dZ6g42lWmQN8uT8M1vmRRm2gxOCb0+FZDCbobC27nBlIKbSC
	 Yoc2ggtOydCmyRnsGsLRzoNnSjR7n4QdBzugW9B4OrpMQLxWA9E2H2gK7ufoJkKrGpX4f
	 OtKQi6I8p6gNVJyMZb8JC1gop0vSqDz7TbY58LQcsleh6nhvgFCwgfR+lu9hJlPyoRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b+XiylCn;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 161B1606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:08:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 161B1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b+XiylCn
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f04f61282dso3070565ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:08:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796969291; x=1797574091; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jbL9uwxyrRZ25i8qNU5lrUHRBSwDMRgYzR/Y/33dgmo=;
        b=b+XiylCnFn2OyZa4pIba1mHVzkCU+2FiLrZWqMA/CjxVwcMd+/dmPokM8L1mqI76n7
         R7GiiQKJfukRBJWmkFLR4kDmJ55ulMtxnTvCMINPJ3FqcaVbO3jbviy3INZem54IY/tF
         Gsq4x0zSVL5t7eTIYiiuBwOWxJ/hC4dLdHVCSLbUk/K323eOqXMNHvX3vND3Vr9FPa6x
         zCPFVLzSLTUJNBWev6I99CatpfrLZ190QNwfWo7t5MtT/Ol2uAU+vLY0M3Wx4y/js/f4
         RmFCwY+Z1o9WfXQKJzNA3CmlBiDrL1UZRpjkfXEwpMSB+zdoO00pyPnAwcMZ0HxpHcZ6
         4oRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796969291; x=1797574091;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jbL9uwxyrRZ25i8qNU5lrUHRBSwDMRgYzR/Y/33dgmo=;
        b=axSTj12Ftx1xEHJjihSdSWt0pLBUAKDckja/RY+6dtYyw8RymJfRk85g6mrx8PWxtZ
         R958lWXXFetFH7ErjZkyED2S+Srvv9QY5Ma6TOgByYmL+2D/QaYCP9BuRef+sb9ixIdc
         PthAaSGlN1FQ9HVTSEfXZSHSqkRnrJvZTOJYSfZj845Jr4iaC9w4CCX8daIyCNs9jYQt
         G9tPMOc9vq/pQhKt9iufXJpDsu+9O5EhfWCo1uRigZbAQqXVShxTji+uIZnMx3DljAAl
         hQNBxC4n7XqGLDFpE2kjCxES8FMrpL4HsGJ56mR6ZjUYdVmnjTtPnjmHXJRSwk6ckgAX
         xBBA==
X-Forwarded-Encrypted: i=1; AL+hErHTM307sSdyjo0nSyiXE/2SJcFqf3yozVyrHxH5mQZoVViRS1nKCvVO378A2RaBWuX4kn/hnTniNLpfZU8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHYNnCFSaeK2AUZnFl36rXOFSqhTBHIGXUcvfDbSoMvxDnnNif
	tPPQWIVbwkGGvXUP+hhfJbG0w5eCCbOOK/tRX/65kFr7FI7s7GueD5rU
X-Gm-Gg: AZFdTZfGzc08UYNWSLJ20NrDlr4DFXk4NHc7yxJhP92S05w3qos8w5SvdiBlArb3YwQ
	yyj/j8DII1ss6V+gO+hyNkzNkHgcgYLgDikgyArFAeBEjCro5K7dbXX9EXJvGdwoWWDvsU2tL/r
	E2mvsaOvNIoRXuDORPFcgAUrCbZjEp/fUeYlEsinySoQWsFHLH7J27PeseQCZuOvorgWchpT0BO
	Xx5UN7gX1h88+FdhOM/lQgwqjG1WSVCP4GHD6MR7GWAGamkXJGfXkNPElACqgQkR0TUaP4zcxg2
	xgOTSua8JQFB85QGt3WZ7oE1vKp0Z4e+0n1196byjF4tQG/hyPr4jp17lU6k8FIiyUocxvEW4EC
	r1nF/eauJcG8B3MwXwc3c6oSv9/XUKPWT96HVMoFIvNrz4833UjzZQ85D/Of+fb7D6rcuepkng5
	mzeDUy6/evb0tIlWgagiPXqRJdB301yi8zJOHqHRUMc/BdhBhwEuY2tC3GkKZVnrRlDV2AAjRp3
	N1cTozfI6cbwnFetk0QDNvfJALA+B1pTgOiUM0Vcf0PZ66OfHFK1bAm4dd3LZf+NVJJ1D5nukqB
	ZEMVn/WMt958HyIs8gpo0NYf60ywJJjepWUeJTc11d9OXmhMjOHguChm32wO+Z3PCU+VHNr/QtM
	jFkY=
X-Received: by 2002:a17:903:1b05:b0:2e8:93b1:49cc with SMTP id d9443c01a7336-2f47bc40201mr17765355ad.35.1796969291372;
        Thu, 10 Dec 2026 22:08:11 -0800 (PST)
Received: from debian.ari ([47.30.31.111])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d976640sm8705945ad.18.2026.12.10.22.08.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:08:11 -0800 (PST)
From: Archit Anant <architanant5@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	andy@kernel.org,
	nuno.sa@analog.com,
	u.kleine-koenig@baylibre.com,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	joshua.crofts1@gmail.com,
	Archit Anant <architanant5@gmail.com>
Subject: [PATCH v7 08/11] iio: adc: ti-ads1015: use devm_mutex_init()
Date: Fri, 11 Dec 2026 11:37:12 +0530
Message-Id: <20261211060715.22557-9-architanant5@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261211060715.22557-1-architanant5@gmail.com>
References: <20261211060715.22557-1-architanant5@gmail.com>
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

Convert mutex_init() to devm_mutex_init(). This ensures that the
mutex is automatically destroyed when the device is unbound, and
simplifies error handling.

Signed-off-by: Archit Anant <architanant5@gmail.com>
---
 drivers/iio/adc/ti-ads1015.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/adc/ti-ads1015.c b/drivers/iio/adc/ti-ads1015.c
index 96872d50fc20c..2cc93657f8b01 100644
--- a/drivers/iio/adc/ti-ads1015.c
+++ b/drivers/iio/adc/ti-ads1015.c
@@ -967,7 +967,9 @@ static int ads1015_probe(struct i2c_client *client)
 	data = iio_priv(indio_dev);
 	i2c_set_clientdata(client, indio_dev);
 
-	mutex_init(&data->lock);
+	ret = devm_mutex_init(dev, &data->lock);
+	if (ret)
+		return ret;
 
 	indio_dev->name = ADS1015_DRV_NAME;
 	indio_dev->modes = INDIO_DIRECT_MODE;
-- 
2.39.5

