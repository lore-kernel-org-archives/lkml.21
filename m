Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236734;
	b=5dx5IVrVmSBYfmlHQX5IX8ovjLYi2/YyIfrjBemDLYlzWuux0Dtb+xbvwelEPcDbQPcZ
	 S0n2VeBUpCoR+14tgY8gIiPQ+B7+t0YgcCdDcD4wBQNibZLyYCARsV8XFu+lzd0Ncmf7G
	 SLdChV48+SjmKpAG8kqt3OTESY5N8BqC25nP5royiDv/jNYGiD6rDk8/qtAxfdJRIS1JH
	 tmWosB3/QMOL67w8FjTwjzfOiqcSuPaUKRXcdqnCrycc0tPshx0EciOrzuXldVP5fx9LX
	 wSs2qMSfqWuEiIMw6Pz+ZO8iN4v3xj8tRmXyt7H+3xMoyp4JT5wJDh2hfRq5lW0KOPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type;
	bh=AZYQHm+yXWDfdxqdaVmWczncm5bYtlOl4+11C90md3g=;
	b=ckmKvuJJTApgYkj1EQBelhtVeUBO0IErTYDyoszkLEOoIyWIAlh8yX7YloARIgtSepWV
	 csFtcMoZVoiOTXqXi8Z6YXlNcC4cn9Gnn0NFRXVOgHuP+9G4PAC8LgtaQSXkF8jC7Hsch
	 yYBD8pF8i7VrBTCq290jlMbjOcQttAYLGVSr+5je31suqCv/o1oozGNa2ipfR2N2qqpcU
	 /eFkEH7dllsRDx3L4tbdC3jna4KvprW1C0nm3g5TvSutBrs45atJ1LweSkKHDrZoXKln2
	 azeEJPomox4ydZ9XC4trH7tMnA5QN/Aj6S2HD7822B0xywx4szDo+Vg+G3lBLLBpJlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IVV8MRdn;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39240606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:25:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39240606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IVV8MRdn
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3874cf7625cso3408673eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:25:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797236733; x=1797841533; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AZYQHm+yXWDfdxqdaVmWczncm5bYtlOl4+11C90md3g=;
        b=IVV8MRdnXLQlsWR+IjoDKkmaxgw7zt5reITaZNTwqio5/7JwyT9cc4bAHBwpLvWSCB
         271+lU99DqqwekF+ePAJXvkjCfvqlRyESYFjjq/wLa4LtsRBjeR1ne4ctGNe2/dx+uSA
         B6ZuPKyf+SZRn3M5UFV/SHipQdHSFWx6sJlluR4aXeWu/uDG997c/61o4yrXy+oFCTVV
         V9hXHXt8eoYfdXiQwhXf1dX6j+9uuhMcZdmAYF6sjDzvj/q0ljliW3UqsDxVAIA0uSWz
         3j1ZZapqqpRH5VwTcDrHxnh7CIsI8lHCsvsPMRAP8HrWMjAiQzGrcpvxko5CxfL7/0cM
         iIig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236733; x=1797841533;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AZYQHm+yXWDfdxqdaVmWczncm5bYtlOl4+11C90md3g=;
        b=jBgQWfX93rvfb+COXS4MAxjT+RLjwEwSUOi9F8bnEDuzJZz2XFGL4MR0ynxVa5o2ml
         0z8iJwdJTBSp+dnrYgBL3WDAMpKhSpYagnEPbepickHbdZ0JVff9ygj3+GCcQO3kwvju
         FC2sCLDZJQ/SkBURkBwWd5TQsWy13b1HDh9WmSO1H5feoDCcd/+NlmRyYDOUXI5Q+L9F
         RK2jR+x6taJWfqAYJ7biUTIZENxkIGfEDmdeXWWmVLLz0IiEd+yPBucXvO3WSVaIQKvL
         0H+d96+FKUxZSo3CbXh90tsq7vT+cXe1xor6Ab4pNS37Xw8IwgtJJ27TwbnwJXHcJ/p/
         mPkQ==
X-Forwarded-Encrypted: i=1; AL+hErGTxCo+m+10wKZYl0DlQtDn6NzA43EhuwJQUn9Vs8dqMnkmi7a+pMnEZNlBqqFRtWLor37+HxQuniRK9TI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHPWJo4GzG+bhy4l/+tH72iSJu8+9EZ10MXz5cHpEQ61Lp8s2b
	INSuAzmBRtrDXC5nJAqy7GiYhE86oaStN50So4IycOr0HXYTd26zPfhj
X-Gm-Gg: AZFdTZfbEQjek7SAWXeDKsqKyDbv/oXPPE1JqSW8QihxS/EeKG4IAFKsRokr+gZlhhi
	Dr4Fg8un8pM20fVBcGrYqIyZ2b3JBRxoon1krluNZ20qwXej9EviQzQUn0Ch9r9aW1Ju2HKaN/+
	zBJnUjgVOMUXpB86qwg5IVHBsxDsnf+Xsl9lnRFjoF+08tLA7EATpL94A68jojj8Kmmk6bWs1D9
	lZsqgpB5NpHBaXegncQ0rONcim8/JiTKA7MmUq/93lzCGr7bQgOuDpiCvexkZt8AG+H+A8RkcC3
	T9bOEnjffvHOWGnumZmBixG1Z/l6XQVqrIhzweH46e9LmGnmrq5WS5fLkXvwBaoxtSb5ybF8ybP
	Rvw0mfv+QtGk7j59MGk+KdMpd3kjQEnao9lTxiprrgJciMA8U5wmIx49YdzY567Gyy42QQakeMJ
	F2Whk+obZ0M8Pji6R6b1u+gLgpL5J+zTaNjJBMJSPqlkW6q0viNysb+g4EXr8x45t75Ov8VPYtt
	BESkwy8inJYJSMPto+xGdzuwO38GfAb063Ar2GA9tZY9+jy81qIL6YMrjdr9iBSWoE93JXztlea
	dqCeZLRe3I++qrWlabO7F7Hh+CqK8Yv37VltYdfr
X-Received: by 2002:a05:7300:3b0c:b0:389:cc57:b225 with SMTP id 5a478bee46e88-389fc9222admr7336090eec.10.1797236732794;
        Mon, 14 Dec 2026 00:25:32 -0800 (PST)
Received: from strix.localnet ([197.250.59.118])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76daffdsm30014999eec.19.2026.12.14.00.25.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:25:32 -0800 (PST)
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: Navid Ghahremani <ghahramani.navid@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, arnd@arndb.de, krzk@kernel.org,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH v2 04/24] dt-bindings: clock: Add ZTE ZX279128S CRM clock bindings
Date: Mon, 14 Dec 2026 11:24:38 +0300
Message-ID: <nSura5MsSLGCgD7f9h5mUA@gmail.com>
In-Reply-To: <20261214074654.1277033-1-ghahramani.navid@gmail.com>
References:
 <20261014072109.1759502-1-ghahramani.navid@gmail.com>
 <P2sItgLkRqGZa4OOeZAnJw@gmail.com>
 <20261214074654.1277033-1-ghahramani.navid@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart5BOR2kdqRNSGWFtnIS0dJQ";
 micalg="pgp-sha256"; protocol="application/pgp-signature"

--nextPart5BOR2kdqRNSGWFtnIS0dJQ
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"; protected-headers="v1"
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: Navid Ghahremani <ghahramani.navid@gmail.com>
Date: Mon, 14 Dec 2026 11:24:38 +0300
Message-ID: <nSura5MsSLGCgD7f9h5mUA@gmail.com>
In-Reply-To: <20261214074654.1277033-1-ghahramani.navid@gmail.com>
MIME-Version: 1.0

Hi Navid,

Thanks for looking into this. The SoC support will be better in the end :-)

Am Montag, 14. Dezember 2026, 10:46:54 Ostafrikanische Zeit schrieb Navid 
Ghahremani:

> Clearing bit 3 at LSP0 offset 0x0c reset the register side: control
> went back to 0 and load to 0xffffffff.

For clarity: What happens when you set bit 3 again? Does it stay at 
0/0xffffffff, or does it show the 0x22 and 0x12345678 values again?

If it stays at the cleared values, you are dealing with a reset. If your 
loaded values show up again after setting the bit, you have a register access 
clock (called pclk in my bindings).

> Then I started the timer and
> cleared bit 4. Control, load and enable kept their values, but the
> counter went to 0xffffffff and stayed there until bit 4 was set again.

I guess you mean when you set bit 4 it started counting down from 0xffffffff? 
Rather than revert to the pre-reset value?

> For comparison, clearing the timer work-clock gate, bit 1, froze the
> current count and resumed from that count when re-enabled. It did not
> reset it to 0xffffffff.

What does bit 0 do?

> So bits 3 and 4 look like two resets, one for
> the registers and one for the counter, and not like two more clock
> gates. All changed words were restored after the experiment.

That matches the zx297520v3 hardware. It differs between peripherals, but as a 
rule of thumb there is one reset for each clock line. So one reset equivalent 
to wclk, which resets the working state - current counter in a timer for 
example. And one reset equivalent to pclk, which resets registers that control 
how the peripheral talks to the reset of the system - e.g. IRQ and DMA enable. 

In my reset bindings and driver I expose only one reset. The driver then 
clears / sets both bits when that reset is asserted / deasserted. That has two 
practical reasons:

1) The exact split between the two resets is fuzzy. In e.g. timers the two 
resets have a somewhat clear separation of responsibilities, but in other 
devices they don't. In some devices the pclk-linked reset merely acts as a bus 
isolation bit and doesn't reset anything (so it is functionally 
indistinguishable from pclk). In other devices, asserting one reset will reset 
the entire device. In some devices, both resets need to be asserted to reset 
the device and asserting just one will do nothing.

2) Existing bindings for most peripherals expect one reset for the entire 
device, e.g. dwc2, dwmac, dw-mshc.

Cheers,
Stefan
--nextPart5BOR2kdqRNSGWFtnIS0dJQ
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part.
Content-Transfer-Encoding: 7Bit

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEEQxb0tqoFWyeVMl1sPRO8yFRPGiIFAmsfp8YbFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwyAAoJED0TvMhUTxoiASoQAKktPFfKlh+mwbzwbti+
rwzumYykwaXj2JH+dCNyBFjQH10yCOGroOrY9C7YmQ0unfHliLcYFt1xFAhAAHx5
YzOxHr5zAJ4dru8hpbRAcH0mzWRTaZIL5W2zSkI3dyyIeEfnxDJPatnmuuqJcNxm
Fr2zgw3A3SJ0xNpfYgTcA7g9rdWTrH2N0L14h3WHQ8QOAkErjUH7TYADRq8+so1a
O05AU+chHWVUvXREMTog98QKmk3aYEWaHpYjC91eWUSPNbd/log3wYONRavgH5hU
EMgPvN2e5MzGrCOZOjwWfyVUdibpWcCQZb9T9OS9AWKk66ceQAK0vmAbQGcG+kXc
tlzFtS8rcfmYBi+iCQy64WGm4TL/YghTCkbe8+PFAnUmVdQh7U/JTnk2Xhd/ipSG
2mv/9bDqLoqgQD0LDt5La/5Cm+E26n9QcGf2yJ/R+zcsnpFMsk+4Akfi4R+LlY8K
jIa2A64fBPniDj2RB8vpPcRtEFJqqoajly36VhLuThO5dNnYTRyhurkHTMl/6e/d
wKvnvMQTB2+rdICDuqmVBk4HowFqPrT7Wbf36ImYxcB5E40Lb71Ki+Jnwl1L7DXS
t8OZ5JQXIv2EnVVBmrVAsVAe+DBzc3F7p8hswlA0d+hfWcKxa5BrMkxUB+CYA8Pj
ohl+JmWkkBRtEOiYbpJIGYSB
=c0r5
-----END PGP SIGNATURE-----

--nextPart5BOR2kdqRNSGWFtnIS0dJQ--



