Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969287;
	b=3K6oR0D+IRddEVDPtU3a4WXBBDiTdne9ZZK9EMN5NRdZw+OFtz5hP5XNCT9ceWjLs45n
	 RLvQPA/GSI33UZYJ09VOUnQBg9t+MJHq9QXImXphqRpJlX9vHeKij7Dqc6b0JU3VqIuHX
	 jU7SXuLRNDbfpztCDQWbyekWAwaobUdCNgG822hwr+3aQhN2nDz2YF9H7ONIYEz9EreBR
	 dYAw+QRwADP62fKdg6Os3ivkpAedN/NJHeyY8bpf9QTTQf2XDeMezIEo7QiLjFUZWvCwX
	 8dO9gSjQ0Z58OznBnViUAsdi+7R4A6xf+qNKMhVXY9zgNRPiqES3/hLx3BRMW2nyp9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dEzovnbsQgrxSnE7b0Xvup5ijipxOT4ppqYK7S/KhdM=;
	b=Ng5vmacOu4qZ20Bojv5DJ6XHB5KWykfPPudKXjDHxe6nJ45HmoOn9HmmQxtz2h9nBnrU
	 TU5sztHHk2vdqcwNHmHH3+FOAAaViN6QaMd5ounQb2kPS14LGzKBwoAJXIMSCRvZNg6bf
	 QhVSAS8wIKRhBKQjhEvDPvdEOb/AK8Xq+vjrPg4c9KtnY9wBSBkXxv8jUMiPNBkuT/LNo
	 2OW7ULnRRZXg59pzDOxOkomgKddRyC4S7B9m/BVHT1l7de5ABOBBvJ8NHUZwmhEungF5o
	 fEBuXK5MnbuqabPKKe1Y28YG6xXrGIvhFRX87qH575aAc98APKqq52XV2cVJYVYgzJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EupjupVE;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E9FC606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:08:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E9FC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EupjupVE
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so384424a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:08:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796969287; x=1797574087; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dEzovnbsQgrxSnE7b0Xvup5ijipxOT4ppqYK7S/KhdM=;
        b=EupjupVERlj73uYzmmtGdIC6b0al/snOd1kjKFWHtQiCfTdjuXSnia5/qkRMgG8jkO
         +KqkUo+amzmjUn/xtmvx63j3woIQfKBG2yo/CzpQW/vplbV60BvTG67YFquk8SjulT6u
         yz1+x/Qx8XRN6Q+KznA31thiojMQ+wAAtIsw4t5iTLa5Ygtu5Uv4EsndZAXD8EVPwW0W
         tCN6FaqZaOc2TVJoWMelzGAAlttVvuifL4ShCx//AhgUuyIS9ekz+ObJRw3XBEcyK0g8
         iMX27SEAMRunZHub2s2zcVXL+eeCZMYPnzDTwQPntVWTdN1LbGCQViQOjhUSBwqfUU9M
         dxhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796969287; x=1797574087;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dEzovnbsQgrxSnE7b0Xvup5ijipxOT4ppqYK7S/KhdM=;
        b=llKoCqwJGDtty5/oLDMvBLS0t1Vx8e0988qmuvrpS5Rx8k0DiG3gTIej7CMNsJkXdE
         IkfQ/8tjTCt4muGP22OZGjLn0+2HmM4se11/JZT1xeVTR6LzdxNOlEBwjSYqj/2BA6B8
         BbRpZktEoq3hor/VghZ1bNuEDsRQyRnDRcmQGOidD5S8oC3ny7jeHRUKc7Tjq4tV/gas
         fMSmnF6SX54sDEmDVwsRZcbtAh1haRStjxg71JFqtdsvFDDXQGNp3o90Eo6tQSMyWM+4
         bsAfko5ddchBnZCmnw8UfJ4OrPGIeIT9y2yFZXQGRuIDFP2k3ftzwizniuBqmA1hw2NF
         s+XA==
X-Forwarded-Encrypted: i=1; AL+hErF3RpVvfroXzwtGrnH/ZUWg/7TN+MQOetx+9DZLj8tZbgHKeIcH1rwVyyZfmM/rHJG6wVgtCfnQe2ii9QU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE98eqe+xsWM5tR780vGZ6DYKgIaOjiEGOp4S5pQV/DGDEJtuuv
	quoutuGr3VD5ZxaWgMXoBLio9i/56CJUPpAp3Ca6X8TH0pPFMEr3lWB0
X-Gm-Gg: AZFdTZecxr3DLv/KfyYGJmrM4lOF6vuQ628fjYQ9bkgpGKORl2fjeJprASGiVGvDFv3
	WMLVIG3E5yoy3t3l8CNNqmyO0MW35nDGbgI2TUf092HwM1xBnrgzIB401JDesuAdvn8DyPinJL5
	eeSki69gSHFBKXeLrUgNdg4BxtKq6iYnASNwMvVA8ZvefU4CVI/KMNSKguMUe1UrIa9fVczNz34
	HcwXxMn+cXhFdT8Xalrn0GS/mbQ/SHn+iZuCx6dnMWu78TtgQ6zhPRc/T3mDwbd+xdcASaKisfm
	w++0KaxjWvl5nfdum8P8yq4wd+za0i5J/ejCawTvm76FmPp1z1lPrH1zyG6G22js8ckULwldFm4
	G2u1+njf3BWbaC896H/ual1PBOpVkbD5clUoblbJTbWkPNprTziSOsiRTJ6YfKBLb2M/nbRThyn
	fjbAqXr1FTw6EQbanFI/uoWmDxKcFl//1Y6VKZdedBxy44tL9WuyjnObHGT2+G9Atw55MK2q0hy
	l5oHKJgxOLHthPrziL0JXAcTOcrunwl7dDH7zu8mnW7ikZp5je81L2Z7SUpKwkzR3hMvn2DULwM
	lKvHCVSOKcApUhjwXG3g99IzPH7uDe3Zt8schpy+kIvPAIwKoDQKHz62aYaUnVYJIryt06YmpPh
	OVCk=
X-Received: by 2002:a17:90b:17cb:b0:3b8:a728:4536 with SMTP id 98e67ed59e1d1-3b8ba6dafd5mr1366291a91.13.1796969286629;
        Thu, 10 Dec 2026 22:08:06 -0800 (PST)
Received: from debian.ari ([47.30.31.111])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d976640sm8705945ad.18.2026.12.10.22.08.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:08:06 -0800 (PST)
From: Archit Anant <architanant5@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	andy@kernel.org,
	nuno.sa@analog.com,
	u.kleine-koenig@baylibre.com,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	joshua.crofts1@gmail.com,
	Archit Anant <architanant5@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: [PATCH v7 07/11] iio: adc: ti-ads1015: drop unneeded < 0 error checks
Date: Fri, 11 Dec 2026 11:37:11 +0530
Message-Id: <20261211060715.22557-8-architanant5@gmail.com>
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

The devm_iio_triggered_buffer_setup() function returns 0 on
success and a negative error code on failure.

Use a simple boolean check instead of explicitly checking
for a negative return value.

Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Archit Anant <architanant5@gmail.com>
---
 drivers/iio/adc/ti-ads1015.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/adc/ti-ads1015.c b/drivers/iio/adc/ti-ads1015.c
index 2190a2cbf027c..96872d50fc20c 100644
--- a/drivers/iio/adc/ti-ads1015.c
+++ b/drivers/iio/adc/ti-ads1015.c
@@ -1009,7 +1009,7 @@ static int ads1015_probe(struct i2c_client *client)
 	ret = devm_iio_triggered_buffer_setup(dev, indio_dev, NULL,
 					      ads1015_trigger_handler,
 					      &ads1015_buffer_setup_ops);
-	if (ret < 0)
+	if (ret)
 		return dev_err_probe(dev, ret,
 				     "iio triggered buffer setup failed\n");
 
-- 
2.39.5

