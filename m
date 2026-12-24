Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798132277;
	b=JedosnVEX0N0xT3CAtc0Tx+vpbrQudKE95oEIYp3yX5O178oxhXsx//ZvksEvEVgmeUc
	 EfU45aYZ40s/0Zm4U2gzCeYh7M20aT6CvMWJFMQYVIccQAMOqpE8/HPOpxX2DLW1wiqKf
	 CG8aECtlwN+I2QkviCSsQgf/2pSLNbf+seAMmBqXlUOrk/thViqRTNm/aPJE8LhZTNlpf
	 gg0OOtGf20mHj/oAa8ewwinoqxL92dfXxGm1uPt5ZUeJEY6Br9nAgVTkfbsWjFRPVou6U
	 KqWDqBCT0TL5o/JJ9giLnk8+NbkqImy9K71+3n9XX4oebKenFIOkiOvfuOgJy2webzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798132277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SQQ3UmocmzX/cDuggRNBI9u6+Vx4imgU+4c3THPUP/s=;
	b=B6zcPEsbXQOKbPoexQzQxhzXbhHsY+j0tZ7HkcH7C6oDCETxmryqiMJM3tBjxbBY2SPC
	 zfR3oVTd6yC6M4DOwEcc7sEwPGfm/nEogHYl8oQLJZQAf9Bz1aP/VN0ceK8k2YaannSbu
	 7z0gO1+EKf8fjUuztrl1mupsvucYrBvcN6JfHVuqxpOdSC+ELUTQFu4thEZdtA5qsLAD8
	 2EvlvLyVkHqOu2Z22mUHsXPA5EcE8C3j7PXA+RVln6oMGg4AtTTuCDAeQYHf8uCq4+7A6
	 1c1zVb/8atRwllwIYHQsqaNGnnNx269n5dgfDlLu3Yw5UVeISYaweZvhn6HSpDVxYBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jKd9dyux;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AEF1606A320
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 17:11:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AEF1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jKd9dyux
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so23758955e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:11:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798132275; x=1798737075; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SQQ3UmocmzX/cDuggRNBI9u6+Vx4imgU+4c3THPUP/s=;
        b=jKd9dyuxbZb6SgRHdeOxwtqiZrzLJZZpyPfClbtUL8gVe/GWXlInH+CseA4QNwqyW1
         2hCOSwnuCSn4P1lsDlsL5F1aHUPEYfVuuYwW4t1yqN8E6ypNLMjeM5Ok0p78M9XcewB8
         hLg41kD/O+TVL1dv5NFIuIprine3PrtQS4WWAO8wUyeIX/miIHcRrCK0o8QQ5Js0uhFy
         N8WMgnA2Jd9Stnc9F5VcWlitoLvneYUqFDEqJSrpk0ZucGobdN9+hRdEMuL08+LVt8nv
         f4jbFQCQSTDYDs1vmlmXuxag5bnh2c2maJuyZauEfYdOArnr+TeNANWNO42jw9oOxxDS
         wg7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798132275; x=1798737075;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SQQ3UmocmzX/cDuggRNBI9u6+Vx4imgU+4c3THPUP/s=;
        b=mYbbi77lWTnYjsx3mF9pgx5c0lLjst4k/sIBNcDK0gqAaCvfUYc/CC0lNGfUlo83n3
         umTP2cCzppYDcyankrk5pV1Cv7kUAJBl5ylMGjyyFHEW6RqGSLYl6D77Au6Bi5rnBp//
         w3eZqSyvRoExVclncpRaQyvhBByT71SCfVvXISfpij3+WjT9tcDH6xTDxNWJp3LVuVKW
         /EznJ/oSJCSnBpLQzXxkNfHHhyQLb3gkKxgrWktX7zbYsdtmfyxUe4f1G2r01mfJXq3E
         IMuNnJowzlsrSKAp5AezreIeflQrHGUnHwupIj/InpNMucKBjwOcoZ+UEtDNrq8WgkiI
         GBKw==
X-Forwarded-Encrypted: i=1; AL+hErElG3yy+6ndy9etr1JiEV+OiO42cTbLBagAxBzl7wkCkyanI8RL35yqpec1yyYWdR0rroWOPlNMmPrYrsc=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8xGKfU23nL1DDJaAJktO6aciCR1TdD6525cvW+UC3iHFLO0bI
	543vP+GyVya9n3W1JDG408fH3mjAASWY1NNzK70j8Zm8FpT20QxruIy9
X-Gm-Gg: AZFdTZcIy09khA/CvOb2g+P3BOO8o/NJ/1IElHxNFgxYh1Wd3ahIj9iDpTQ4sRSnWuv
	tc+0OEwiCzMFYyvzM8EV4ZY3M5w2t1e0F1TQ6SDVuhn7pYn59m2IWtdZIfG51HUUBNsNJG00vWm
	838yq6JwfHDYEQgUla/3tXEdFp53lHjDQ0t1yrSOOuY+wTX55O2FYtmscsbaGalkZZSAwUbnK6d
	W1zvOF23b4jrct8oI2ziTObg366PyP9abD8Zqq09IxFVTMQWjdqpQTteGXdnkX+rsJ1cPg7Of40
	/6hw6x1IK0vl2+VDo+tea4ww1X0wcTLrMoSLsrDSUfov1H5qNHtbKug+L4yP5ha5dezbEx77V2Z
	O/9GXsq9K+X04CPc4bjO3nuy/TmMVsiSpKRvkYVzy17LFFvcHbGFBjYEgOXoMwddfWeQVnjTTF/
	RjxJPGQAJhMB6f2yseP1zMYfuzXn5WHUsgO+uK/VPTQ7Y7f3quVY5bKU5B3OFFYtkAXxsZsHJlU
	YKXnDrBsU+VPUCY2zC1XP80tLyzJP/FjFixjmtxPL2aA234HJW2TQ2CO+2MuP7zc3EApHdHDAsC
	U8FKpHj9elxy4jv4GP10KkhESw4EtPz6PpRBOPJCMR04ZMCezAni4jqA
X-Received: by 2002:a05:600c:c107:b0:4bb:6687:5394 with SMTP id 5b1f17b1804b1-4bdcf8ba145mr132480835e9.9.1798132274832;
        Thu, 24 Dec 2026 09:11:14 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3635415sm235276675e9.0.2026.12.24.09.11.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:11:14 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH v6 1/2] i2c: imx: end a transfer under the lock of the interrupt handler
Date: Thu, 24 Dec 2026 18:11:12 +0100
Message-ID: <20261224171113.426680-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <sashiko-outbox-287491@kernel.org>
References: <20261224153537.321345-1-mehmet.fide@gmail.com> <20261224153537.321345-2-mehmet.fide@gmail.com> <sashiko-outbox-287491@kernel.org>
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

> Can setting i2c_imx->state to IMX_I2C_STATE_DONE here poison i2c_imx->i2csr
> before the first message starts?

Yes. v7 leaves the state idle in i2c_imx_start() and clears I2SR_IIF
before it enables the interrupt.

> Does i2c_imx_end_xfer() actually prevent further interrupts from this
> transfer while I2CR_IIEN remains set?

Only the pending one. I2CR_IIEN has to stay set there: a registered slave
can be addressed as soon as the bus is free. v7 corrects the comment.

Mehmet
