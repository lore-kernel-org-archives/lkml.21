Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576272;
	b=E1nkSvfJ8C0j4vGJh1V+OHvLKH4pVkIxh3ugU4W0qFDj+WZ2SDR8/TEUFxkrJ8Mya5NU
	 gXBoShomYtz4IgsMDXOuHE0V5Z5L0SWtNHg8+baaHjXVZxR66MjWYC21ZSsroA8hvz5eE
	 Gz7AGBHHBYD8m0GW8N6H2mU1Dubm8YJ/392rDq/dlmYLpkgCdGIC0138mM8Jr1EtDt5f8
	 2gFvC92fsLARVsNBa+1qlLun04d8g0nkQErifLGslunKZJJ2HlrQBzqJvTuAV1NRY67al
	 x/FLPQyPwxadqhTpORnqt7++p/OqwOtbVIRf9IgrITk1gv05hFAoJfb1X5/iiAIlq+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oNEw0D1T41IUt9womQGHSegUN7AnaRA4UV3BlbkoALY=;
	b=PTDD9HmPWtvQl94Tw30V7zwyva3IC9YeVHvwQc3V23kkgyjlPyzU5hVO+kwNQc3H4mQB
	 ZzXPBu0EIXgasm7YBFLJXiqZlx28Lp52SW00tkOygAMuJCjH/lQqIaPkX+CMxrszvXENR
	 7RYp90SEYr+7FeSIqD5CUuts/nQhUBYo3YSLYmJyqymS+R68Ivxm+/MVyZupkvwdDCs/W
	 7u2x6eR2f1HjV1udlF4t35tdzKirhbJXo57dLeb6hffw+UTpCbBm9hrrAvxSBdPruTpvG
	 s7kAa4m/IyoVru6qRT3WzTkpR7dIkPIYqOfbaHq1bdox0anoHHEK+n9LtOEO7T9BkDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zYqHnOMi;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0779460A2608
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:57:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0779460A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zYqHnOMi
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so21656745e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:57:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796576270; x=1797181070; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oNEw0D1T41IUt9womQGHSegUN7AnaRA4UV3BlbkoALY=;
        b=zYqHnOMi+w8Bp8Dt5+voXO4Cq8dCTvXZTsbJ0W4eNNbWBneGRR4ECeVOxliaXzDBtm
         j8OHz4r/Agi6XQPcfxyYXeNNAswCzAptsSYT2kY0l0owYecJCcJm+Bg2DOQusgOLRJ8M
         7pJdfHxR/J/NLPrXWrM++YqJph8Q2wZc6rAvJkldaljl5vfkrkEP392lU8hJpC8wFBAM
         jelL2bwDY96M1vFItaeloO1jZsgJwRg2ycGq5dlrJP6gzeGN9jWiqiLsskfX9hQx+dv6
         3VR4HvYGIQcFUMVLCg4D7Uf2Y3eWjdAh42VlWoznHeiliYoq6ZmzvNUQNrIuigAIXq4p
         nrWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576270; x=1797181070;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oNEw0D1T41IUt9womQGHSegUN7AnaRA4UV3BlbkoALY=;
        b=o7jIzcVH6PopHHclIXc3g2FGRCjUpQWAegwmjbVvBSeJnPHdLAVxfz1TD9LZLunBJG
         I9Wx2NSV0rLE2jVBRmjz2SC8XFaS3IfoyjdJYph2F1/HIJ+I9eD5QyLiydayKXOwTXML
         ad0Nk0nvMlm0n7jjTj9f5+JmURyF4t3nxCTQTx3LiEvHoC2sTq7nReiTh1zr/9n7q2ma
         hFeCwe9DOsS58F5ztZ6f3FApNbjF88nstIGE7dq0PgGmWM1nHfte2zQbMeUSM8moLkv7
         cZJ0lQ2FgyhbXsB/l3dq1i3b9kyqMCUWy8h+nmz4l5oqjHEShaQbAjVg92KZ1ixKM1VV
         jufg==
X-Forwarded-Encrypted: i=1; AL+hErFIEsge7Um1wKSRCPH2ildJoT/SHK9s9OUycjrSrcM/OMBSEl+SiGdG+RRhMo/HouktPKXDueW9ENxkLow=@vger.kernel.org
X-Gm-Message-State: APuU4Z/E5hU1NVeUUh6ggTUVioDgvDR8OE9jb2aKG6ptLJbMlh9FsI+O
	iBc6qRcZFlF761nB9RHwgEbOK5bVr+AkGgEo0LmC7+nnBcmoX6/sWaWd
X-Gm-Gg: AZFdTZdoN48i+ad7WZCbcVPUpQHi1se8q2RtoDQ0PVEnOJsgzaw3GEWSYKY0yYtl3G6
	H1tqqi4Hn2fhZE4bzyiDr2Q3EWUyPVBECN14lOwKFV1oG7PEJvtYcpGNiTVbDOYEfKqnpxsrI3O
	FJDTh1DgAi04lU0OLDW58Xc+TefxygwaL8aDKlBNJpJZxcWzkloD79+5lMlKH/qyT2AjuxK+jPK
	1Sjd5J1zfMXmqymVqU970Pp+jG9ORoAxCeTU7Bv+pYycfjKYkm1JQXtL6e1bYErjw5hZT5ibx5r
	VvYZY7h43wtXmLHIXDSJFxqDb01S8FZAwTJYrjc8x1DjBG9umvU6uFvTnRvzyJ0aX62h60qyMSf
	HzY/juIBebRq3McYW/Gmcc1U87rpyqduVT5HN6wmisfy1+RUyd4EqBOluMgnyw1E2kvv3Qw8zdC
	S0/pbYKWcDuUzi/OvK3d3n4QBTKN5Ll75vzU7OmyDe2UpUCVcx8hVOzoKZZAjTey0CflSpYL30L
	Um6cLO3AcAt3yi4RNv4KEE4fKFKwn13TQPILw32nckSi9ubn7dBASzhhO/AZ3KImkE7M7ompN+H
	79TVQXUx0LoC2CED+C4f1nph4rqpLltZw8ZFezU4HuVgMdL+G1Czh9W5APD+Ie0XkIz4k0Aoaw=
	=
X-Received: by 2002:a05:600c:1d8e:b0:4bb:6687:5386 with SMTP id 5b1f17b1804b1-4bbeb89ba77mr165361865e9.19.1796576270452;
        Sun, 06 Dec 2026 08:57:50 -0800 (PST)
Received: from localhost (ip-084-119-181-099.um24.pools.vodafone-ip.de. [84.119.181.99])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8aadsm18472648f8f.18.2026.12.06.08.57.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:57:50 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?utf-8?b?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Russell King <linux@armlinux.org.uk>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH net-next 0/2] Add Broadcom BCMBCA SYSTEMPORT driver
Date: Sun,  6 Dec 2026 17:57:44 +0100
Message-ID: <20261206165745.71153-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <5d62463a-0a8e-497c-92d1-12b8d513c110@broadcom.com>
References: <20261204143652.386911-1-wafgo01@gmail.com> <5d62463a-0a8e-497c-92d1-12b8d513c110@broadcom.com>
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

Hi Florian,

On 12/4/26 19:22, Florian Fainelli wrote:
> A separate driver makes sense here, bcmsysport.c is an older version of
> the block which does not have all of the features and the register
> layout is different. We could consider creating a sort of UniMAC library
> at some point to serve all of our drivers: genet, bcmsysport, asp2,
> bcm4908_enet, and bcmbca_sysport.

Thanks. A common UniMAC library sounds good, I can help with it when
this driver is in.

> Are you going to add support for the Archer data path as well?

Not in this series. I would like to look at it later, but I cannot
promise it now. The Archer parts (classifier, SPE, TM) are only binary
objects in the GPL sources, so I would need to reverse engineer them.
I think upstream this would be nf_flowtable offload like mtk_ppe, and
that makes sense only after the LAN switch (BCM53134) works. This is my
next step.

If there is some documentation for the classifier and SPE that Broadcom
can share, this would help a lot.

Thanks,
Wadim
