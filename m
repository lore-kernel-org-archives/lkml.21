Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798116781;
	b=Jp64h/f92JJl6k7To6qg/sEDVmsUYBPEtp5ZPHFJwX4BNhiW4B2rO9Dc10NrmPrx+K8r
	 nd9Td9WD1G/HSTDjxlRLey+/doUR9qJyzue9zixGhtmpX11uF60h/ncmSDkz58geePMGa
	 HUqRgSu6yfNAm3VuY57JcYLsvVoDnWJ1pVcrMm+AGIB/XN0NWZIUemlGIvEw4lICPwaVn
	 lWyUHMYNEWHL75sAvoAh78gjzv5/xf+Ikc4VwmoWE3B/MmjNgMM5dzh3a07uYn8HGkuhH
	 DA97ArrqXFRbwtFLKaem/FjU5NQjtkY6Gi/GMe19Gaivc0DtrC7yVNLxcM2NvaQHu6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0uf6zuK+TORZfFqSnFGhOlDIENm32Vkk+udqsYKKiEw=;
	b=ZEnBIN2f8jv+fKnaiXVHOPkKSTbjJTcEXSNG1PPm2z7oS7+PZHXLXaoDm3yODD3hEzlF
	 zvsVBx6eR44yXWSw8b2XuYBryLPaEzFVgMuc0UaqswXOEdZ595b8yM7/R/60kH4s22JE5
	 jJvUuU4vwxju/8hPQ70EkdJyj7YDt7OU06NpKdbVVpHt0rhaOqQYm6uPPsQauifqM68ck
	 DPWmCkfpAVA6ZzFsB3DFRl59GagtfuyYFsOmpU5NkczLGPdCGK+F4O78TV2v7zP57t8U2
	 qPaoktG/5Z3InCRw4Mo75eknC++tFlooJ7S9/gEYsRifdy3Q+ROMsQy3P/hulv2/3GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BJ36Kprf;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8910606A337
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 12:53:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8910606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BJ36Kprf
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f720af013eso18957815ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 04:53:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798116780; x=1798721580; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0uf6zuK+TORZfFqSnFGhOlDIENm32Vkk+udqsYKKiEw=;
        b=BJ36KprfZ9Qd+7SXrWJ5220unb+MVLfhL36C/+sXfhvjKy0rOUWgP/MK/wvK1SxzR3
         zcQZatEE49MU3jQUUIInl8rJc5a7+IfEgPFTpx43D1J9UIRCY9i8KnTMd77a4O7EVhpt
         QsEwZ32O2NfHB0cyhCgAfs4lnzo/QSK4m2M6kXSFqF9K1xaQEPvJpmLy/hkSEGD62amN
         l8WIVXS+U6/FfoLPAgUyR4VtF5DBATW5A9121y8nSAHLf4erI42D6Ss55jLRqYwKzEEM
         LfB8yX1A3eZxQIWJTbYdi2TH7BBaQTPHb+yNe3HCrMVEqP3wHEbNK0tndaaGchs9RZgV
         YjHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798116780; x=1798721580;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0uf6zuK+TORZfFqSnFGhOlDIENm32Vkk+udqsYKKiEw=;
        b=OojQGohqWAoJr540genbX21ir6FUXcy39+jUS7jAucpTyfqGOKu0YulARSTjEiPN3R
         JQ3E/2iIqU8ifrHVWqzzsHfnsc15eF2PlMfi6/FnnsRwGSlKVdT1lgJhRfmf/gwM6yOR
         10Y84oEHsyeQ8suwhsucdP4vrNv5nyAwkaykiQwqLkIGVuWa9Rx5d307M2CAXyr4Iafc
         O+6rMhER/h+utj2I96U35h1lZFIFAMQtoNWq2xyBzVfev8vnYpcUXvzGm7RscovBKfaz
         fJj/q9I5UdOa3PwiWrlunGdFwxfBqQ4+1sowe9fyXeoGea6Uub+YMvrZ3RccYe/vP+3U
         OWOA==
X-Forwarded-Encrypted: i=1; AL+hErGcjOvouXwiibQA9WcFCbybcHMWqt10fNBe+spW1V0T384jfQcl72JW5Le2DKXKQXHDtVpDbUNOb3KFXxE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqk29mE8dbZWq8ZQrWbvP15iQUOlFtU2q21ANnSepb0o92FXvT
	DF/ZT8+rzmuh7nsxnf42luOxSnvugWr9+gPlyDLSAr7sV+2LtSoeKt0=
X-Gm-Gg: AZFdTZel1abBUrdzQet8uNffMw+54ceTAQ/0ZCd7A9oDzvHG6mroY/RfTkfBftLYqwu
	W+/h30CmqXt/aETMqiwB/ZM0BHeTEcx8rHeO283GZovw8ufnvgYAUOyYGpRU0uCO1ooZCqZBZ1G
	/oC7yJ4xSy7XjLdcqk+cDAB9VN7yxBTLdKxtbJ6MmWgj0ANCa7dJDnq4CSbgswFSTIUwdcXg7wq
	sKwbBdYaLj3BtOnKZ0421UwLqysQdoSI2JCmZ8tBnUOcMWTTYD8KdWO3LG8Ijz4nPg+J1dcy4bm
	PQ4qOQ8qv1RTeHgjYFv1d6v9RlR9COWbcRxw6d3pzIL/XNpaRFIyevJhZie/NuublyP5GPsuY/X
	UINv9UNFwmj1ajBx/gy5dH4rL5G8HgozgolUGp09GxNeO1LqiaQo0NU9JfTJtow86zzt3wHoSA+
	AQ0VQ8xovQjXHytenDaFuJnPvm2VrWwwkLzKZOsHzvQpn2AVJO659nQusAYtuKkh6FJUoQuawlg
	mB8JeBNLozROt0VdcFdXMbCVz7IeArEs6PnhDXoKz4FsJjGdP1mHMD7BAehAViUc/TFVESbIgVc
	QhJwgIHiLGGBJd3aKkB5xz0Fyga1TLZ8Yim+WX9OGIB99hVO6Kshg+i1i8mwRvR1h0uOSsOYMch
	R1rgw+0VqBOi5A7cGybsljkHLQBp7LQn14Q==
X-Received: by 2002:a17:903:37c4:b0:2df:ad58:cf54 with SMTP id d9443c01a7336-2f7721278a8mr76693315ad.34.1798116779943;
        Thu, 24 Dec 2026 04:52:59 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0644bf3sm108778745ad.70.2026.12.24.04.52.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 04:52:59 -0800 (PST)
From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: netdev@vger.kernel.org,
	David Ahern <dsahern@kernel.org>
Cc: Julius Bairaktaris <julius@bairaktaris.de>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-kernel@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>
Subject: Re: [PATCH] net: vrf: make the IPv4 header writable before rewriting the source
Date: Thu, 24 Dec 2026 21:52:54 +0900
Message-ID: <20261224125254.1460394-1-malhyuk97@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224104514.868586-1-malhyuk97@gmail.com>
References: <20261224104514.868586-1-malhyuk97@gmail.com>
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

Please drop this patch.

The changelog is wrong: the crash I reproduced does not come from the
ip4h->saddr write. It comes from transport-mode ESP moving the network header
while the head is still shared with the mirrored skb.

Julius already fixes that in xfrm_skb_check_space():
https://lore.kernel.org/netdev/20261212162501.3576906-2-julius@bairaktaris.de/
I missed that series before posting, sorry. With only its
xfrm_skb_check_space() change (from v8) applied to 6.12.123, my vrf reproducer
no longer crashes the kernel.

On how this was found: an LLM-assisted code audit looking for other places
with the ipvlan problem.
