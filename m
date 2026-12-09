Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831258;
	b=xdmfVLE5BAE0yF4m0tuyedA6p204Y4WbLQ01NC35Tk6YzOASJGHcVh0quYxnc8BDn8UI
	 be9ccQpNotAlBj9jqjPiraKGpL8etk/F+AUgkuPQWPbSKkvlhfm2OjRXmVyCSQXVDr/7W
	 dJ70AUKFPtbMEBq0qJYuKpNndrr/2xixfgKipNZKJFup5EaSba5E2izboucIbMEcXl7zT
	 iMtQORgTg3dbIzwBsXGDnPAlULj464pVX07FuVBPQsURs8JazDTSeYS7WskTXWEumzvQt
	 /SeIMO3qj7D0IQ7/FDe2YM8B7Ri22FMeCT0vy/mzApwFTbIjMEaBantwWB1+pCOJoQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gxzkItDGROAzRXxsCT98gOxGHPTagEAZeLY6+oa0Wb0=;
	b=wsAqDpctp++YYN4BwogW/ylr84a9GN9ZalrFoYsvkForKUZfKvcePB/wP0Q07Wiqvbdz
	 f8Nm6F7ZtkNsNtlx8YU3IVGu/jtA5IcsaIsDF+1IJOzQdFNEJWDHbAfmGsgwNGahxtRYP
	 IjcLDeQfaEWwx5PA9MyGciTfDj44WKFpZtGjNOaBBuQl4xfh20i1QYBMRJmLnN0Gz79yS
	 ylJtiqsyzIe1Nr0wCRlawUN67KgZSt5B4YepxcDRzXMmkdsCqRoCn1NNjwF4tmqd0M4CO
	 4HVpGIwRGKSwt16Bbry8h6GnQsDV0J1lk7dHY7GY70Qi7GQ1HHGHXRcTkW41Z+PIm1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=psNPKLba;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11E7F606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:47:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11E7F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=psNPKLba
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c526cd606f0so154406866b.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 07:47:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796831256; x=1797436056; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gxzkItDGROAzRXxsCT98gOxGHPTagEAZeLY6+oa0Wb0=;
        b=psNPKLbakk59aRshlGDdJxVpn/aeLTJfEfjbNje5Ks5JivRHL9dxLHSpUOcTAoZxDO
         sDxaEfmd7xZIn7kIu54/oV455AO+K8FTLLmOUfEe9azI8IaK+V2d9yX90Ka85BNqObRS
         QJ+j4BSbOaAE0x+2HuoXyxS+NL8xSFQG8cwF+PCHFgle0QxITkGa0XGvJhS6ryxgEmGW
         giJMHRGNjsd0D2YZ2eMNH1/NhQ34x3+LXpejE55AaQ17UNrJy0RBIjc2kAKV6/MbzQbA
         tIWtnTpK0OULIOMawjkHB003Na8OemLQSPK0Xb1M0K2mNOAuNbnJt68jkQFHIhk8Y2m6
         L4xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831256; x=1797436056;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gxzkItDGROAzRXxsCT98gOxGHPTagEAZeLY6+oa0Wb0=;
        b=Bcoj7ItXOHIkXRK+Aw9TL9Wmu94RaWbRnYxoeWSqcHorA4ZvESz+ajDWRMSQ4DSarP
         VM15QkDjF572wougYLodg5H5f/W+EGLRfN9A3lPT9d3us0ycHqFWo7R/Nr+aQEk4c108
         ujXKsBMGoKVcSLFNYF6+Ntktq4rI66+ArYGv/PFo0f/X/xGXNnSp6QT/R5GtJT5jx7Ak
         tsjt8XcTXbKiWe7A9fmRgg9CcqFMsIJzlc129WvAjmG7Tq4duZTKha2yKT3uShi02qZA
         dw6umfFaKqXZrloR1HohGZOwLfQ52lTFgQdoOXftD8b6G1nd07PiIonvln2+a3kFiB+5
         bOLw==
X-Forwarded-Encrypted: i=1; AL+hErEHDang+nJuz4JAI8uqUlYeQsLo17P4gbwK+SNZUwu3ZqLGG0Uc2MZCFzxGCwBNCaClmxgBRtt0dXAriRY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+reDIt44lVlwv1SwAyxwAPPLTAa+9M3ZizseJsn2LJSsNq51vI
	ELpjWG6thYzqtC8/Xa0KJRexgM95iPHkRgM82Ebr872HDnQ+gysz4zf9
X-Gm-Gg: AZFdTZcvOesjR1z+5XCf5yHrvQ6QEdBed68JF2/ndewqtQ1T0cvfdWscrw4BcKyB+yx
	N3w5CEiQavWGpQ+3gOZMCtstvU4sdIITT+zYoesFIPb+jQOR28lfQmDNkeO4qtNr7RbMDNVlewy
	CPmJzgVodHzP55YWog90JUXKMl04JNx8ZPEE++pvRHxJ7VuhJG9gkxHQHUf3l3EFMtTLpaXc0KN
	nqKv2rPpUtAqG8pwuErkon0wY7N/Lw7qZiAWcptVwe5+dr2YSWJ6EB3DsMgJauxv5IITxahV3ld
	V7UK/M5r6WLLHVK1Fw4AkuuC1wmSsxby2ONJdSzmzAx8wDIjgqGbsZUO8CPiv7J13WJHd0s+Vre
	rp4fcoJEbk4Qn+JRqwA3/veKBG7ptCZfxFOLSrneRFqDqfbSwnuEQBzCeRBy4SyDHP62QXMwRqb
	weyPdh86D4ajaNvRqI9bE1hj3QBe42h0TbDVBvVgfTcbi9B3jHQll5WozRYsEDwppMTrOXWG/Je
	SyP/pzM2q69wlfszIOFxSqFWzSntE8SuFGUf+SnU1HO8JAjLGYcBKYVrFtAouqZr8hI7XkqTMoA
	068dn1F8bxaVGjqKfjQ6Gt/DklrWQ5MzRxNY3XlM
X-Received: by 2002:a17:907:6611:b0:c55:a853:5d98 with SMTP id a640c23a62f3a-c55a8535eedmr8521766b.10.1796831256432;
        Wed, 09 Dec 2026 07:47:36 -0800 (PST)
Received: from kordpc.lan ([2a13:e746:396c:c60c::8fa])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c3980csm91153366b.55.2026.12.09.07.47.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:47:36 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org,
	Florian Fainelli <f.fainelli@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?utf-8?b?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next 0/2] net: bcm4908_enet: fix filling the RX ring in open()
Date: Wed,  9 Dec 2026 16:47:32 +0100
Message-ID: <20261209154732.3303644-1-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179682980780.3307.15327982384191918193@kernel.org>
References: <179682980780.3307.15327982384191918193@kernel.org>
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

> - How the issue was discovered, e.g. hit in production, hit during
>   development, syzbot report, manual code inspection, LLM or static
>   analysis tool scan.

Both were reported by the Sashiko AI review of v2 of my earlier series
"net: bcm4908_enet: TX ring and DMA fixes": the ignored
bcm4908_enet_dma_init() error in open() (patch 1) and napi_alloc_frag()
being called from open() with BH enabled (patch 2). I then checked both
against the code. I have not seen either of them happen in practice.
With both patches applied, I tested the error path of patch 1 on
hardware with a test-only module parameter that makes an RX buffer
allocation in open() fail, as the cover letter describes. Neither bug
was reproduced.

Kordian
