Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798294395;
	b=VEMzyarVkUD7LE6PZmBzswo0veYcyABRHdPocu1HztYmxOQ6+o+SmUfe/srCwpUl/a1E
	 /NEUgrDcmodyXBypUOY0m3DKIM6bajUGhQubv9plET7ayyZtAckEYgRgXX9U90+4sP1fu
	 arj8nx75QSYpVgIeyq95qm6xql9uvNg/yWhxUbOdoM0h4OsZCycHf9rCFCR4VU8x3iKJ/
	 ADlwcweAne5qnbKkw6yWI9iHeoeZSoX9fICLS7rtmhYpa6roo6i+Mrvfyk4XPMlyk+ChG
	 CPTwUptTgVGrmAjv17voMIb3ZEH6ANmQf5zB0/VCmi8t3q6go4jP7DPO+fkHaKjzCkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798294395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=b9XcaaqB602lEFRDvBmePQ3I4M5057dBNgvAmTNXdDY=;
	b=MBXtzlwezBzz76QAYsqmnwTVfQh8n9+eDqpTiRtiEKEp8GjcmavHfdhM+g1zhn2UWeDa
	 YnqXa8CJsZbuPiqPEEGexpVtslP5Y3UVF0OaCdPps24j5Uci6pSw26BIieP+A3tyYWhWq
	 5bx3ZXva656WqpA2xuFUnBEUcCgaPxF5owautKfve5sy8W8o43Iqd33z84bUylX4AnpqR
	 iY/7Mmk01an9s/luXR6qjQNc18x5IeTg1vwVxEid1u5RsURqGd7OGyXs5OlpLxGuVCDMm
	 iU6CbRJxEXl++8XFlUkfi/cFvEvirS5Ze41uqbtfFx/vuOU9N4xxcYL5UX3l2V69pDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=LPFAxNH8;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23F6B606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 14:13:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23F6B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=LPFAxNH8
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f1540b4945so680526f8f.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 06:13:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1798294393; x=1798899193; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=b9XcaaqB602lEFRDvBmePQ3I4M5057dBNgvAmTNXdDY=;
        b=LPFAxNH8XTzKw5esXHY+5rnl1bRCSNU7Kj2qXaoBZE2AKDqzAJOt7eor0CyhgdVds2
         sctfDCX+RwvwW0DTJl1MKCJO6Yy7/Q2LHjNLeaQAXTxXN/fn8aBqe4ImlVW94XaPM4mS
         OoAjP6eC/re9zByHzXVcFTYrd1UT6RQNrc2xf6Gjj+PO4qCpi/KkF3CCzFTf6ovo/zT/
         UaOPKJfUOU3dvzx+fQJuB0ZBwNjYv8dTDDjPWpnZK4rr44Bdah2i/70X9rE5uYBM8r/4
         y8aQYbHczKYUbIi5Aaum3ZBZktVwL4u7Bm5l3kMs8bzcYr6RMuScfZ7ElDw/YSaLpOx/
         xEng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798294393; x=1798899193;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b9XcaaqB602lEFRDvBmePQ3I4M5057dBNgvAmTNXdDY=;
        b=dSWrNPiNmPQcHOwlJ66pEX5LhTxPwJvA4rRyCIOG5mkiY/BDTsOOsVM6R2M4jixtc+
         j+JBI+9ZvNVS05PqlEv1wrAAjLUmL19SUt1p1u2JwoeB46NSRhmD79+RT20e0tq5WdlM
         y1SpGAoczo79wXUWGYkkkC8SNbHiZD7G7o5ViIiER0Sx2b0ToGHya6H3Op05apz+7Pu2
         5y8tb23dWaR5Qcqa4+J0t3j0C5OxlUTMu4dyMZVXtuMw79WQBLWGeh7rfeJagRKIS/CB
         hI/U2kcPdUPZeX81ptJgLthWxeMNHQfqx4s4fA6ateFprGWzFRB7x+65sE/mV6XdkgZl
         63wA==
X-Forwarded-Encrypted: i=1; AL+hErEtf29OTPP6igYYjr95n5Rz10vXemCO6OoaVv8vRNBIXpRK0K5b/wuFuR8rpVhv8Ju25x9mmiElDn1QM9U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBNRdT/HGZLIxunxxh8FYmsgbW5mybx3So6WQ4mjQnUvUvU6zp
	dlzgb8WMR2gg3erTQWC1Y8MUzgMinWWEz5yLtC4cVH9ALKUIQW9a4Q4RV+ovRwPmMg==
X-Gm-Gg: AZFdTZeXWBWFWBhIw0YLCOK7nX8tk54kqKS7sqq65v4JOthi6aWuKmFq0MinCVY9Kam
	KGR97SRWfeDbgcWsZj144BOOJERiTBM2d1GnGD2UBbwi/81Vx5q2jwaX9Ay2IB+beoh3MnD5zhF
	PA6hgf5ir7rvKkm+t5Q0TztVWpz7iH1csGfUKnKRBL2SJyOvFb00ElfEpN+CQkgJt2dM0eGdSD7
	tl/mn8CrSra8ME67YBoLFM6p1baWXkFJ+8wa20JxKjbhllAC/WEwrafp7IHcd+6d6uP0M60Ie+C
	Gz2aq4Atia7zG7T1jwhmYsWG5oA+1LAIwMRQzEf9IJTaSpZB92TS5iLGl0S431PniFCKCpS1C93
	ADeQfN2C8twkQm7tyQl58ImIqU5GMxtdI39OyyS8li3jJbakuEUZSlolFdkhfuOEhSwAN8tSBtS
	tMV1ZkoSugA553efDf6l4wLq9VFEhZA9eiqxzEglsZ1+0f7kYGDB5pqWzP6lZlwBWMHA+xf1zvG
	aen/UQ7ZlfXRhdSp7PkFvZNdfw5FfCRCBGuK1qRP0ytQHH61XpP7aQYlmHZJFaWn+2MOwnYq+/K
	aXs6/AvocHdEA3HN4bHU5ZbLnhJDHwF5tkfLJDsVPQcA4LBE3jXfN4044bw3848qk9HoBCwA
X-Received: by 2002:a05:6000:220f:b0:4f1:5f15:6ff4 with SMTP id ffacd0b85a97d-4f15f1572c3mr4794560f8f.37.1798294393490;
        Sat, 26 Dec 2026 06:13:13 -0800 (PST)
Received: from localhost (c131-94.icpnet.pl. [85.221.131.94])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13c5eb94asm22289812f8f.43.2026.12.26.06.13.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 06:13:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 15:13:11 +0100
Message-Id: <DNUQ5QOLZYHH.2PWFE2U25PY9A@9elements.com>
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: "Joseph Telaak" <joseph@telaak.dev>
Cc: "Jean-Marie Verdun" <verdun@hpe.com>, "Nick Hawkins"
 <nick.hawkins@hpe.com>, "Philipp Zabel" <p.zabel@pengutronix.de>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Andrew Lunn"
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, "Heiner Kallweit" <hkallweit1@gmail.com>,
 "Po-Yu Chuang" <ratbert@faraday-tech.com>, "Marcello Sylvester Bauer"
 <marcello.bauer@9elements.com>, "Russell King" <linux@armlinux.org.uk>,
 "Tan Siewert" <tan.siewert@9elements.com>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>
Subject: Re: [PATCH net-next v4 4/6] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
X-Mailer: aerc 0.22.1
References: <20261217-umac-v4-0-5b09ed224277@9elements.com>
 <20261217-umac-v4-4-5b09ed224277@9elements.com>
 <20261226061322.76856-1-joseph@telaak.dev>
In-Reply-To: <20261226061322.76856-1-joseph@telaak.dev>

On Sat Dec 26, 2026 at 7:13 AM CET, Joseph Telaak wrote:
> Hi Michal,
>
> Heads up: Jakub applied my patch that moves nvmem-cells and
> nvmem-cell-names out of ethernet-controller.yaml and into the bindings
> that use them to net [1]. Your example uses a mac-address cell, so for
> v5 hpe,gxp-umac.yaml needs to list the two properties itself, as the
> other Ethernet bindings now do.
>
> [1] https://git.kernel.org/netdev/net/c/ac2d0345734b

Yep, I saw the thread.

Best,
Michal
