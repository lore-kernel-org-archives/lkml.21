Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179395;
	b=sfG1A7aN+wOLvor8f49OPufoLZRN90DBWwy6WxhvAObSs5cBiQfshedd+jpEeY30Z4wA
	 fcnKTDwylFqFRGgOm/iBvkOJYfhiN/QW5BA+qwq8IKdFDEcMN0tjOXHfVraWinjq+hugH
	 qV6oPBkgBdoOYA0vA6wCBxAdVDndYLuw05heeynCrDxiYG3Rphc0Ye7e5ZZ9rrThmMY0d
	 ZTBF5Momsgnve+06DUp3nkMdH0gHp9FyzfL26ha3Q5nqI2gUZ9/6F9ijj9zUSke3sZu4j
	 npPP476gn3MmHS3FboruMiGu4p2B9ToHp7wbeDkdIDwVtdTzAmhl8tLsH43ArE5V1ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Transfer-Encoding:MIME-Version:Content-Type;
	bh=v8gflL3kbdD5oh3Q5+DO5LDa07H1vJieSKUhzUBKDok=;
	b=gZrtxCOIoBQEjS1pFx5WQM5zy/nJejjL6jhftrx7b2xs6WXyITlna9pvFr7/jHNeWhco
	 Nn7vrVuavVLwStyp+gEjD1U5GPdPMscxV9ARGY9t3jRNa6Wr04sOjpjKHjASpcZqxQUOn
	 PBKnQWlwM70BwYKzPsdjg9MUkEj4I4A2OlRaJA/9I32tBnJJL4gQnVKxLG9tX++Mp8bw5
	 31SGFYkHAvUnaTxETiLZX/9c2ArHihqLf1NPR/nWbxnicoFL+prkObqVC2z5KdvwbiNwU
	 qjAC/Koop3orGmJc6y3wmb1xfX/yGTJEUbLRUyn9SD/K42MTW4LOve1PUcKfD3ISOYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IwX84GZG;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51A46606A338
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 02:43:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51A46606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IwX84GZG
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso89313155e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 18:43:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796179394; x=1796784194; darn=vger.kernel.org;
        h=content-type:mime-version:content-transfer-encoding:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v8gflL3kbdD5oh3Q5+DO5LDa07H1vJieSKUhzUBKDok=;
        b=IwX84GZGRwlz5fWYnqai0FwQn8qg1jCPbTELuXbisz7ix0tK7AUPoGVrCDydlZ9hVb
         v+Xo0V57iqVLZC7TEejBCUUSIDQfCrbi97nz1HOVSGXrlgVHYCkLvooPEUXXQowFj0hZ
         FMgv2J8SodFuUevbNOe+yElZ2zTpyzS4wnYbrgUoCTNp76+uLpf3GBYNwwlMdnmZk3+N
         DwfY0gCbD6DVShF8dIDR3+/96ROgEaHbv8KYHJLw6GO1Pz+WOORmn1tQERCCyZOg2FOu
         Acm4C/Vng1puhv/XHdd4TD7sqm/BrN4YBCZWWjwLGyLqFxUGxpOEip6pBqdwVqmD+brp
         qmkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179394; x=1796784194;
        h=content-type:mime-version:content-transfer-encoding:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v8gflL3kbdD5oh3Q5+DO5LDa07H1vJieSKUhzUBKDok=;
        b=IzwDVg+lLk97RDC783tIGN4nVlHPBpawEFieSWeEnPiAqLRCI8+Png/OrecEuuX9XI
         z1b20RaXeN/CEoQRkzqK6Ptlm2GDOJEWXcRlOuvpunpFrdLE4bGDu9LBHyDwHNaUIUjd
         2o3i18Yq97B/AtKj/LsOwUxxQWeA6gQBP3rZ3pdQYCO9hXGXK85gwAtLm4CM2zVf3yOQ
         wR48SgSn9kh3IhTSutARR9sLk04/nG4x8B3wW4C+XIvPo261F6NEeZEp50coYdWCSnZ7
         KrAke06fJIj1rYz4uKH0UCSPCwP6LigxawFCILQLODF/MONk8ufSP/PQ60wTHwMnlPOK
         cYWg==
X-Forwarded-Encrypted: i=1; AL+hErHaugni9tM5O6fHrDKVJB8/atfqo3KUBXt/buVr4V3r9hBIVuc9FI0E4loawYBbadUMCvYMiGnibsRPVT8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8xVtQMOf1MMWq45voq8EVv5PIS3AJVcx4EkjiwacW6tXJqQOJb
	e9p2Hgt2Dpj51czDTskq/FqSB9+toUUEaHQZk96Z6F3tOrr8pkigxQSU
X-Gm-Gg: AZFdTZdntHDjpQehM34mn7aeBAO3Op5M3SFxpRH24L1cRMoNdNzvaJOx7n4OfvklFvA
	gbXySalbDi8Rjl+PCNGF71dqAgGhEdPA3X+ytyVf4jK8lNSqpoNIni6SlDQWChnWEAyMDxSuZ87
	5RpFCflZXyHzFDRgs4FJH9D9qD2XIPZYOL2g4gMAmmnnuyaz2wEAVMqn9h+gAjycnqda3JCeKVY
	iGW9tV8ioe2nV+LNtN4m7D28BszN/kHAq4odJ0eU1dFEsTdaXDShDfKh0zfuBN4H7RBIFRpmzkP
	qtPZZ6HO9cVQWf96uebTF76/VVDuU3qKl+P8BQ++k4bOWA1umIaF2yXK8zhH6VwktJuAZw6B0Ju
	755nASxQ2apk9VBrDv8dnwlqWkQfgcTuAI6tpQdMPHNN7BPU80hqiFhUnpWnF5isAXxk/+QLnNo
	g5X9k8biAc8TsQhNTPBcArlr8SsQvkGj6a6gQ4ud2PFcJKj7fvyK0aaIZM8DyjLiIBiYhj4WaZj
	0Wnz/yDv5nho1EIxZQcmKknU4Zx51ZV5tVK1EJZK85WD7x307NsJoElGyuxk4iVLfzeJMPHaV6C
	HWnvEJ0w7zD5exCnV4SDAlFs2iCczYRGiqT3+GOtvF2t4G1k3GPd1CmtXrwXG73VOmp2ZZUIpSI
	nqw==
X-Received: by 2002:a05:600c:6219:b0:4bb:60b1:4409 with SMTP id 5b1f17b1804b1-4bb88816525mr768962195e9.19.1796179393604;
        Tue, 01 Dec 2026 18:43:13 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853c9170sm1108336465e9.14.2026.12.01.18.43.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 18:43:12 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Linus Walleij <linusw@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>,
 Hans Ulli Kroll <ulli.kroll@googlemail.com>,
 Russell King <linux@armlinux.org.uk>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH net-next v6 2/3] net: cortina: Add CS7542 CPU network datapath
In-Reply-To: <8fc46e0b-0b85-4bad-9c78-58cb5f2dd2d3@lunn.ch>
References: <20261202-b4-cs7542-ethernet-v6-0-a8c1905efa9f@gmail.com>
 <20261202-b4-cs7542-ethernet-v6-2-a8c1905efa9f@gmail.com>
 <8fc46e0b-0b85-4bad-9c78-58cb5f2dd2d3@lunn.ch>
Date: Wed, 02 Dec 2026 05:42:58 +0300
Message-ID: <179617937855.5.11721813140107507027@gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"; format="fixed"

Hi Andrew,

Thanks for the review. The Cortina NI has one MAC_ADDR0 register for
octets 0–3 and one MAC_ADDR1 field for octet 4. Each GE port has its own
CONFIG2.mac_addr6 field at 0x18 + 12 * port. The vendor driver describes
the resulting address as the source for generated pause frames and
the address for WoL detection. It programs a separate, full-width
FE AN_BNG_MAC table for ingress destination addresses.

The v6 CPU path classifies ingress by logical source port. Our
five-octet restriction came from programming the shared NI prefix for
hardware pause. I have a candidate that allows independent addresses
using eth_mac_addr() and leaves hardware pause disabled. I'll test
arbitrary addresses on both ports, including RX and TX after changing
just one port, before rerolling.

I've split packet handling out of the NAPI loop and addressed the
declaration order and FE return. I'll keep the ndo_stop callback's
required int signature. It returns zero after teardown.

Thanks,
Fil

