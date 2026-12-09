Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784291;
	b=lTQD+9O/Pj8ChVlsMbH29m3hLSifupV72g5xYSJH5g3PHyhCHglpKPZ8wPhYkhplF3+K
	 Ji1g2EmeDdhi8YmYBPKx/54E7y3qjw7R/toGAqG+mlNvfc4+1IQ7Ke+l6UyGl3IARwqIV
	 O5Q2j/4ioDibJ1xlJ6nFyzzv0+4fcioGcjxOXvl1a8gjPzO62cwVgbdN1TFHrExAJ6yEI
	 TtxQKh/U8aSzd/wFav2z5JDGT3cfHGwNhzw4zkiV2P1x9wXzCVtoQDt06cK8cSlemwlAB
	 nI7tiuzZJpB1o5OvtklxOoAx2aaiaMdAIxc3EXlPg9ESkHFQoS+jVXMbzk2PImwYP9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KvmT5X02oMjMGFXIeHm1mtW6meTwLmAWDBm34fYZez0=;
	b=5DCOqTJBuIfwcEu20ESJV6+uP2mISoGRS6i2JuaqeTvjv737PXZ+kF/yLEKka3S7jwAf
	 CKdEq5vg5gQgWgzBY055G89cz1/XsQHNBGF/wnIR/vx2WIAbSPPEjEzJv7hsSgZlmuXm6
	 ZEJEfKtQ1pNaDuFR2fxgTQIrI7BfEbd+8jljIr7ObMRGPZPjD/Jscy1E2bTn7o8NJY+4E
	 yH90LbKKYPkEeRVjZPhgxWmkOYd7tKGG6suMk6J47uj/ycceZ4niSDUE45q9vDjG8jdWw
	 SlZnaTj35WxR/W7YO4Q79AZYyVCQobYvdCm7yqwn2RzX9sw5T+MQKC3faQuVLx6c9ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=URagRoD4;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51B7F606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 02:44:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51B7F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=URagRoD4
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b439e37813so281927a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 18:44:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796784290; x=1797389090; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KvmT5X02oMjMGFXIeHm1mtW6meTwLmAWDBm34fYZez0=;
        b=URagRoD49VCtM0OS/jTlUh2YiVNcdPLdiZkJWqJ2ABQgeX+11hMwy/BMXiOWOFwqEj
         n6DD4eyia4JI8z7SCMWwDr/RRAzf77LRvgBgJkU8SqDwlJsvcfMfYe3esh1OD2s4GxlP
         OFeKBgamWx27jaPSnivDwL2Ps9GDfs0adpyWpT3Fs3K5Zo/VLcBlsYaNusk1UCIRX6ZL
         h1mwQNB+Th91ukCpZ/9wWsqPlZCvW+4PxGrRx1GduWA3pRWdu87yy6PElSo9V93Z+u6J
         HnGft89BBgdVjn/sJ27ENLfePK2lxq8hqiT4nQb7IULr5RcLk++g3MYmghd7WMtKlqdW
         68JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796784290; x=1797389090;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KvmT5X02oMjMGFXIeHm1mtW6meTwLmAWDBm34fYZez0=;
        b=OWF2r9pnA4cBF2hQCqAqbKI6o7w5koYpIzbRRfSqJ2HI8mvnv+0Bnn8k9/QjaB4VA+
         0vqIGa/zLxt5X3Oc4XP/dMXa+5xsLF3jdBNu/A37X80bk55GHQJCsZdFbDbq/rpHfNNF
         qg89Xay1wsNRl+sl/ygLIWy6iR1PH795ynTl+kPFUk64Z0pSbsUa1PvI1AHC60tEcPXk
         idHBvMykykMRHhXvWrj3UOhOxvWYF7E1zmcq7aTiw41C6ADguI8Wap2UOL6qOlqv6Zqg
         5OOspttbBzs3FVIv4KG37xnruskmPShqlaFl+T2LrpIzb6eRotmWInbSAH4FciT9tkmM
         B6kg==
X-Forwarded-Encrypted: i=1; AL+hErFQAbVUPIz/28OvJCgp4XrTlJHsyChq/BMlqiMbYvMCAkWRGx931Vzm9kLWMzs/tMhkjpKJCxjyJUxGg2I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHOkRIz5v/+tzRTxj9Z55brt9fYDsndGa2nHK5k5ndXLD/WWgt
	xDbM4p2z2MbbkrTNbSYPOyXhXNw//wIM4P7utqh7JFaBFsmT5nc6JATk
X-Gm-Gg: AZFdTZdrppzslQCBAQycTK810aF5U3ewHZxcjaMCXfIN2DvEM/zsNVBZNVO4qA2mmPU
	01Vu76t8d2FiLs1nEZDG+CKNh+OP6tEUBc4ySI6q8+e386DQlipKa+bKzwkab+Vt2nj5LybeEDN
	cKwEsGLjLgbohZPiVDfSleMNj5nARyXLkTV8uIf5/wrNdlHO5r+65yBOfAFKeMEq5VtOe42gswA
	Cjj9Tvvia0pkMhTNRM3e5Z2GxoSqgyVLcoDfyqGIqT1cm6D88JTWwB9QK+4M2HLR3WemQMDRWAW
	VMeZW16Bjgp/lh0tKrBYh90MYWlyr0BJPzNYL7PoHc7QYOkT8x+zFjcgg+25THGesh8gp8CqBWu
	AqkfDNBVggEl8Qi9rmsPajnCgUqgNfIEZ96z4r1wJpUj/Z+r7S3EcYlFg0+XQsHj3oyipVm3KM3
	lr+uuJFmITsELRXuRVfwoRbmZ5IzwyDgzXDcfJDsA3UPIZd7pBju3k9dl0pbBlH1X8ChFNmVhsv
	jKOwUxxj1rBjB/25xio0JE4jG+nGEn5bvi03bZnABkROKr7wiRpwaL0Kug/SEoQn41GwDu7QZSh
	5HCe1DV2H1YDX7q3saqa6ZfUGUOLKpfznxqLNjp5REq0AWTNvU4sWE/WCT3tyT9l07zTUiE=
X-Received: by 2002:a17:90b:184f:b0:3ac:403d:6239 with SMTP id 98e67ed59e1d1-3b86f6dc7afmr1422774a91.43.1796784290525;
        Tue, 08 Dec 2026 18:44:50 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b870b0e5a0sm1515828a91.17.2026.12.08.18.44.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:44:50 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: Andi Shyti <andi.shyti@kernel.org>,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] i2c: core: default read events to 0xff in i2c_slave_event()
Date: Wed,  9 Dec 2026 10:44:12 +0800
Message-ID: <20261209024412.1551919-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axhZiQKpYJ-tlo3q@shikoro>
References: <20261204052916.2712613-1-ericyunlinchiang@gmail.com> <axhZiQKpYJ-tlo3q@shikoro>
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

Understood. I went through the slave backends in v7.4-rc6 with that in
mind (the 8 callers of i2c_slave_register()). ipmi_ipmb, ssif_bmc,
i2c-slave-eeprom, i2c-slave-testunit, i2c-smbus and ibm-panel set *val
on every path of both READ events. Two did not, and both have a fix
posted: ipmb_dev_int, queued by Corey [1], and mctp-i2c when no netdev
is selected, pending on netdev [2]. I'll drop this RFC.

[1] https://lore.kernel.org/r/20261203063440.3753378-1-ericyunlinchiang@gmail.com
[2] https://lore.kernel.org/r/20261204024210.3013397-1-ericyunlinchiang@gmail.com

Eric Yun Lin Chiang
