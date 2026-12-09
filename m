Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839431;
	b=qiobGzbe/6wm1jpA+tvQvnWHHYSz0K4pZy4oGZmDOti5QjnP93WVPuYVl170jxtxNeDN
	 ppIIPY/JerKN28gZwbfZ1E9ZM8TDL46xTs2U11KGjX7rpvvXnznHSdSJZ1e2uInAcj01L
	 VnyNepX5G89XdU0i33N2zPxTfpcaQ6jahADm2dYNJEh6bv2q/RMXic+zV5SEKvF5ri9LR
	 2Gy4u0MlCq9lm6yR0yqmAObmg8fVEALOI9ceGFlui1VWMSphCEteG4vBULVXamnZVF0+H
	 31nE8ArvllpuarTD533Adllqi68zsIsrbpkg/f8dv+KalgC3T3LNNpCpExONqZ8wM1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=X5/Db0zAbIIg0ghqh4VK6BRq4us/tSQuvxQbrDuhigg=;
	b=RZOjr7s7cwhfbKNxHhwdw8UoRmvkKOI0NK2AxiI9fXMx/Jg1hlAq2fVmNnWlDjuZ/Wcg
	 vCByALbcvK/J/hMfdiVuA1KLr5PmloYn0vN+MtqjptE5FaCppcOLyfPhlR8QJqs6gMTI2
	 dNlhr58yMgd/wlk0TMGoBLG3XB5zxUpA7ZxovuMIhij3wgulkDw/mYkShD7e9GcTFLcJg
	 evZDs8S65UvPoEYP9FQPpYm9OBRG3HU+PV+oWUlJVevSh7IoCJ0yZRT9B3aQKkmGGEF61
	 nNvV+JLai/BYRXiu3IK/0UhLCz87WgZQ0beR1pD73+EEj3dsDJsOpVHJnAbL3eAvFIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bg8lBesX;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CF2E606A32E
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 18:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CF2E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bg8lBesX
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so866706f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:03:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796839429; x=1797444229; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=X5/Db0zAbIIg0ghqh4VK6BRq4us/tSQuvxQbrDuhigg=;
        b=bg8lBesX/UzyUKIfTZ4CHfT9tigvGUfpMs25doF5/6Kz0oUSQcaRwviXp+8U4STtHI
         vWg/f+eHxm8naNp71bb/wJUS8bZyi7nbhRGj2iHYvtxih6RG7mhV1UP7c1Af9/l33kQZ
         3M1dpO5qkJu0u5kn0y9RgjgAsHM5bMJghIPxKqTND04jCZO5Ad6ju8sF9BVTSNkNeVVa
         Bp4E4MzKGiUWn7yUQGhOxORSBS3ikYi64TBpBtlZKdnMVvtKR46uoMsxBdeKFByAY4IB
         UwA/O8krokPc8vtJ2m/HaAvjs/a5MydNwQgzojbBsWcOK0nTmweMpH9VrFZitnsZjp/m
         QZbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796839429; x=1797444229;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X5/Db0zAbIIg0ghqh4VK6BRq4us/tSQuvxQbrDuhigg=;
        b=JysaPtQ/xHf6ZL3tsZH4PIQ/1NNHiSDP/ht2Rv/z9TPpZxALvbxPkJdI+KuraZZpBb
         L9VDRKeq4xGOawVXsh+Doqfs1t9IhdEPXG3l0hCv8PsbuDDjSDtyUC8UVhwvVy3sPA1Q
         gmBsDsNh9DkBCUpRVDe0Pfb49WIL6J43s2bezBFvwdOetiwh3OUIyrVBXhENJEKTG4fL
         eSXwc3f54dX2KNITxFx5Zz9s8UL68URm9P83/JVV/dNWvJz71/H9A3pyluOgS7UOvcPb
         POq7Fo4pehntG4rQrmQedFb9RsYxtWwK3oIex+TTQW+EedcJMfkMTTEDg2mGPCoMtSQJ
         HY5w==
X-Forwarded-Encrypted: i=1; AL+hErH/DqflOWeYG58L3JdKC1HSL5g18kh6/Q/bQ3gNKYcwJj4aJ54lFdVwIbFoJiu/+hnrtCRFRKCOek1dIxI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIGyxjY91Cwc3r5Cml44C6D28oS22aTzbvLzS90h8Wf36rK1YK
	YYHp3Ru7Q8nWgpJHW1FMuzxOWigG3rZSdo/U+yu5CzAEIwviBv4BjbBg
X-Gm-Gg: AZFdTZcRysEaznSlmi1BRIWERAof6ekjmbcmYCf9KV1NMV6pI/xevJ/oA4mDIHpjk5i
	DxaArRb3fEwDPbJveF/hEBNCFmz4VUAw29J8ECPUr7GF/E+xqSPDXRl5ILoiW3YO9GjCDZTjBaQ
	klYDQmQLSs1/wXgSQuWFE+gr8UXEgDcqCh8BJ8SG+yzBRsv8937opZRHsn6Bvv+001MRXgyXZ7q
	7EZnZaEll9ix9aJDFl+HGhLYX40ipVP0M7z44Hyg7QTPqyVTfBb+LldObJKQQHSIHQ9HZMRpWkk
	akne3rB9QFHAerB87G9Ia6YduhBiiSlsuo/SuKvE4ZUcR8ZJjLGwLgB0Qf0hFMXGdVLoToiXqnp
	5Wj0WGXQChdMv6dwjC8iEZH/3uwFjvhimwGDrDqR6rtCXlm2TJF7cJdHdL5R/Bwg0BiPccoWrn8
	1/LdPN5jHxYV11Cyq2ktp1+7wfluZyED0xZzXSlhD7AvwSomWX6U6yHddDzJRgK9n2lcRuPyKk0
	2+vz3fIfhwL9x5ZARx6Lpoju4KNEGiChJV3c2Dr9uURQM4A7gRK8tHTrHKUF2uPgiJ/QIo3EfVC
	8TrKTUHOJrYnaB+j2xaN1PucM/b7g65Nx4yl/E5tIkGGmISpG41Tktiy
X-Received: by 2002:a05:6000:4718:b0:48e:6264:c373 with SMTP id ffacd0b85a97d-4e048b6ec66mr6863310f8f.14.1796839428860;
        Wed, 09 Dec 2026 10:03:48 -0800 (PST)
Received: from localhost ([188.66.38.63])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca733asm7783885f8f.4.2026.12.09.10.03.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 10:03:48 -0800 (PST)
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
Date: Wed, 09 Dec 2026 21:03:43 +0300
Message-Id: <DNGEEZNYTZ5P.3C3PUCBS9BGZW@gmail.com>
Cc: "AngeloGioacchino Del Regno" <angelogioacchino.delregno@collabora.com>,
 "Stephen Boyd" <sboyd@kernel.org>, "Brian Masney" <bmasney+clk@redhat.com>,
 "Jerome Brunet" <jbrunet+clk@baylibre.com>, "Matthias Brugger"
 <matthias.bgg@gmail.com>, "Lee Jones" <lee@kernel.org>, "Rob Herring"
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Philipp Zabel" <p.zabel@pengutronix.de>,
 <linux-clk@vger.kernel.org>, <linux-mediatek@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
 <mfd@lists.linux.dev>, <devicetree@vger.kernel.org>
Subject: Re: [PATCH 06/19] clk: mediatek: Add MT6895 topckgen clock support
From: "Alexander Letuchiy" <asalde.le1@gmail.com>
To: "Roman Vivchar" <rva333@protonmail.com>, "Alexander Letuchiy"
 <asalde.le1@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
 <20261207-clk-mt6895-v1-6-50b3bea13c96@gmail.com>
 <TcXydNskgLTHSg_s1LIe78tB_3JPNeyYOABzwlMuredpg7vsKnZoqctairBglM8L6JJ-dDgHoFO78GlIAILPjqBG3DjTEN2Ps4fdCGY7ras=@protonmail.com>
In-Reply-To: <TcXydNskgLTHSg_s1LIe78tB_3JPNeyYOABzwlMuredpg7vsKnZoqctairBglM8L6JJ-dDgHoFO78GlIAILPjqBG3DjTEN2Ps4fdCGY7ras=@protonmail.com>

Hi Roman,

On Wed Dec 9, 2026, Roman wrote:
> Is tck_26m_mx9_ck a true clock or downstream leftover which can be
> replaced with clk26m?

It's a leftover, the vendor driver just defines it as clk26m with a 1:1
factor. I removed the other aliases like that but missed this one. Will
switch to clk26m in v2 and drop the ID.

> Where is ulposc provided?

Only in the SoC dtsi as a fixed-clock, and that isn't part of this
series. It's an internal oscillator, so I'll register it in topckgen
like MT8192 does and remove it from the dts.

> These look identical. Rename array to something like seninf_parents and
> simply use it for seninf1 and seninf2 (and other clocks too, where
> applicable).

Sure, will merge these and the other duplicates (camtg*, apll_i2s* and
so on).

Best regards,
Alexander
