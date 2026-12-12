Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797102478;
	b=09Qb3GQ2tzETQwCPsXrD/lg7wEC8D/zcfvVkGr4vPNKOFSgWMwYQx7u0dqM4AJy4G8fB
	 YivpS5QsMA1Ti33HIGF11ugNSmKi+wlkKsDKdJQpsChxjIfbAqbd2wJSkVYJnBs5lP699
	 Jhl3Vi60/HhuF20iUBlARX6xiRGZFS8NT/hoXkPUl1CQGOaqcU6W5n967n0N27rVZJ6Mv
	 8XZ6fSNbQUDwOSCUx07617siOOcElfjoE5iTwNUTNGIf3VubpDiPcuxgp4gF2PCV4xeGt
	 NmCsMCj4BmEwAzMnAge3/Mg/oRBjENqp8kqklUGGb+t9/HyPQfeygUelfEHmanYsf4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797102478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=TeNqCXIHVdGFOlt4Kf5SuIghtv9QNWeJQA0ydjElWv8=;
	b=tDy/yp8X//CEWxGVpAeXpgc/rxRoWw1c/pdz24/z3M+Fw6nKYlYeKgG7UvdScoWJoWi1
	 lw1MJjRFA8n2tgigt12jDlSl4ZMy/7TU92/oL2Kh/kbJkplgyGgRmcCkJ2lOOFEmOj8eP
	 TLGBo17rTFs6YeXqM4O68oG8HhwBB5JPVJWbQSMaNQ/y4lC+ex1JynN7FxkIarKnDChYs
	 SXVUw/OvWGceeUo7GMHEeQXCGqVneh3g6ABnH7vbI73kquRXaZl+VmxSF3a0XJCZY0vdb
	 06usjALjQRv11AfNbtEwePw2C7RrbM6t+v99EVk3tmVWnXqu2WswYu+1v462ygzBdNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=utp4wBaA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE1E606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 19:07:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEE1E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=utp4wBaA
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67be4f2f4d4so2424590d50.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 11:07:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797102477; cv=none;
        d=google.com; s=arc-20260327;
        b=KfqCE4c23gkKr2yUiPMjEIZ2fJJiDF01wvl0B4nfuAx3EAV8yGknlLUHHNPQssSQ7q
         cx+U5lXwMQE0y/hDSYKui67KAAQMTNw7c7Cuf0tCT/QQfHjlUY8FAFbI3G2/3fB0eM+l
         PCcoI5ruor1GhULyc5F1Lg8hsKDTed3fora2EMPNc7D0JzsX5lJuQaDeblIcyp41iqvV
         UYYX/eAKbtFFFg8mUlR+BTqcChOqOoqmt9qZ3JHVPsHB1Draah9wiMLu0lBGJnJO0iPN
         TlAsXGxEey9yvnsTNkdQhq8eRE4jU/hxpWKQvQALKZLXNzMRaW/zp/ETk+1rq8/6iyJV
         FOyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=TeNqCXIHVdGFOlt4Kf5SuIghtv9QNWeJQA0ydjElWv8=;
        fh=Jt41KnBSJPbrUq7oewtgdFXPAvuqdzrnx3JaJp9qQ40=;
        b=mm53lUe37sfASuWQLSK5PNY9/cL5leaU4I3gxfVAsAunrxjWXZ9ukX14BrHXiMwO8s
         qzLWBEwBkTl157N4qdYHWo+2rUaHdqPTxwqwuvS/sZOouVENmljhY3qa/b44vbyyGl3g
         EAe2S2NMN0GiL0PqfUVBQ8fAKlAOeUE3eu69eoLuvwuU1aY5rNdgVrg5qO5gz0fBA1uA
         GlW0DkBhV29yR3hRO7KcFYBjOie2FtwMenpQ6HIFk2OCiqFm8d5vF+YXTS2Q/AsPPDnV
         WkQFsGbRxtJc1PBa+brGRYS0QbX/f+oaYPvOa3/inKuuiJfCq48Y6LOIqxxNvtEEAUJj
         iUow==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797102477; x=1797707277; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TeNqCXIHVdGFOlt4Kf5SuIghtv9QNWeJQA0ydjElWv8=;
        b=utp4wBaAxmbodkvFKm9WAKPSKycBqj9qCZD31r/0XwDJ51CKU9JD5x8W/ujBiL4yd1
         CJWe8UED+zME2ARDiYp+/2nMfy7AVvpR5dzKfyB/hZfLtU9YP5jMd+rrun26gfZESL9q
         rb83iz+5VCwjWdCFyUloc7KoCz3drZMwiixofW2cJMWBWpZ0z7U9noQqqkNDVtWp81q9
         rbVEPHIuwzUyH01jlJ813cnh/EeK+YfBRCNnizJ89uqMagUeH+rWv6R7Ey0EGQCSzY4U
         2Qa37HwemAKSFGySnyCVdfZaE4iitT9gxqrLhpSwmwPdE4Ozlocv+3RJz3PLJ1z2FutE
         axig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797102477; x=1797707277;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TeNqCXIHVdGFOlt4Kf5SuIghtv9QNWeJQA0ydjElWv8=;
        b=yV72JedFROu4iyiTSMcgoaeXiXGtSs4JDlwuM5jTBOvesQ7TBqXzQDeKxAmVUuS/AB
         TgPLxQflEbsoY+JjQIWOpsIN5jH2p/5E3mwul39Sq8bbkAjbCzQH94xRW2SyRZSW5WVF
         DMLElA8a6yLzZYkzpzx9WIqNQjFV1eTnzavRCer7imsc5rFWIXs74PFkUC5KEyydC7TR
         esXWR3Faei5oA17lOci4by4DM/nHfYjcCCqgEd0iAd6lgFBOEYADTre5moFkkTdVWB+/
         VvhweWp7DX6MdyG2ZWSs4RcCTwxFeQejkWXiKsJ8OnavlY1HBrmejOmGBaQQ+X/qp6o9
         /MmA==
X-Forwarded-Encrypted: i=1; AL+hErEahJfLn0pMwU3znLwv3bDgNv4QhYKWFyjQmgWuxjiM+yWoY9DQ/UnnfTZJZEWO6mHt8fdwW/PBfMSPzwo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAgMCwQ8xQYCs5NJg/i7UYN69wxLHniuW/QHeSrIQJZEll+4AS
	7KUWm0mnZmFwCgpO2kmN/MSKZ430ZoLBa4kPx4cBps2Xjk+O6k4zyWJ7ajvxaHuT7yfbDhW/V20
	FPXRHKINyJWqbjp2XMvnfdEwNp2/1/bQ=
X-Gm-Gg: AZFdTZd+YMSWzvtqInxHuaHoEb/lzEhmYRNpWTG/MkmrNc6HNsBh0p/dRytTsGhs0K5
	goIxWOXyJL4dHSh4zKjyE0vB1mF9bwa0mfE9r9Z38nigMpilsCottSO6Zd6vaphZhAq+0/naKjh
	XcI3JKG5WFZQkd0kAoRSZvBKeSs6k8LVnhOWrQmpA0SQ8+Tnc1tGyJ0PO1Cz6Sdm1PiQbxTnAfn
	SFTKo9TojpGevvCQ49xnM2EmkbIna68lZ2WNMT3XOEBLf2+MGPV49nLwNxJBgxK7DPQPTm0aV4I
	piWEcyGggIx7wiDY9ct8FYSPiT0zK/bsVWs4PjenrXFJfO5G+CKbg3EiupR7kMG0ROcfuLXrUNM
	YxusSmiUfiI+6pK7cEWHxxevfiGqjaUfOu3SFGNlXuZhHoAQDapMfGD6LqpBh3FDxejP5nRHSGw
	==
X-Received: by 2002:a05:690e:1306:b0:67d:ba39:f922 with SMTP id
 956f58d0204a3-68067ea9a14mr426031d50.105.1797102476928; Sat, 12 Dec 2026
 11:07:56 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <c445d2af-893b-4249-ae28-765837afb33f@yahoo.com> <09cd394f-d932-4abd-9a07-9308da24a283@yahoo.com>
In-Reply-To: <09cd394f-d932-4abd-9a07-9308da24a283@yahoo.com>
From: Gustavo Foletto Mora <gusfmora@gmail.com>
Date: Sat, 12 Dec 2026 16:07:45 -0300
X-Gm-Features: Aa3M54oVdQ83Pf7RU5McfLgcnxTKRabhnWaHGaHN3aE5WbqIkoCp3AAarkLdNS0
Message-ID: <CAK+kzgxo+JOek+W7RAyprDLQBCe-z4tOcBLqi+zN+xJi53f0Qg@mail.gmail.com>
Subject: Re: [PATCH net-next v23 07/15] net: dsa: realtek: rtl8365mb: add VLAN
 4k/IVL for family D
To: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Cc: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org, 
	davem@davemloft.net, edumazet@google.com, pabeni@redhat.com, 
	linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	alvin.sipraga@analog.com, kuncy7@gmail.com, fabianotassotti@gmail.com, 
	gabonpivovich@gmail.com, contact@c127.dev, o.rempel@pengutronix.de
Content-Type: text/plain; charset="UTF-8"

On Sat, 12 Dec 2026 at 12:31, Mieczyslaw Nalewaj <namiltd@yahoo.com> wrote:
> The hardware structure of 4K VLAN table entries has changed between
> silicon families. [...]

Tested on a TP-Link EX511 v2 (RTL8367S-VB, CPU port 6 over SGMII at 1G
to an IPQ5018), with v23 applied to OpenWrt's 6.18.44, loopback cables
between user ports and hosts in network namespaces on the board. All 68
tests passed.

With VLAN filtering on, hosts are learned with their VID (IVL); with it
off, with VID 0 (SVL). Live vlan_filtering toggles in both directions
took 30-50 ms, and the LUT read back right after each toggle had no row
left under the old key. A VLAN emptied while filtering was learned
without a VID once filtering was off. The error paths were not
exercised.

Full results:
https://github.com/gusfm/ex511-hwtest/blob/177154d89735290a69ec615484020fe3bb603f98/results/v23/results.md

Tested-by: Gustavo Foletto Mora <gusfmora@gmail.com>
