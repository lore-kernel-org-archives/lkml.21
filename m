Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797102961;
	b=VDHueys1H/sOyyVnaFyORiIuVEK5AfaIXvIz9KFPlJZzwwcEFk9uqY0zDh7r1NlyGdTE
	 nO5/SBATd/pEKom6/w1z9gdYmEaa94OVWnixIJcl4uFNQrdCtZ8CPKUzs4zO195xn9h6i
	 3/vjwfnUZIpAIbxqhnBEDAHj4cmW5bK1Z9kzId46JJvBpZalLTpC0k/ypChOGAKxWBZ2M
	 VK/n37Y9WyBYKTEVv2poSiqFhWER166XNl4ywedTl/oxMsjclrrsscZZrcPlmRau2JOmB
	 yonUwLGtMdYxRm/oQ9e0V7Ds9looGr52dZsUCcjGxS6r1HcjQRAgN8xoXt8C6cJNUDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797102961;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=cXqw33ix+cE6lz1Kuw9/jgSURrAivyCZW844cccMI0U=;
	b=XMYh5AeG4BqhXxaEnSQaUH7Aa5ODSNqT3Sap7mxai6MW8LK/JDtE3mOe++BfZMCj2upy
	 HZMpVFweG/HaHQlhRvnyADKVuuaXxPvXsIastHPLE5XgnYFabfRs1U7eT0Sj/mL8h125X
	 OFnuc1BlVl+g5XtWek4KTIiCbPDfwcp39Sh8GCqbkq6adYWds2DDeB2tGD/ylanXqAVgV
	 ZcMR5VJk+pAjYl18WC0tKnzA5I1tW+3vTavqtqGuCSfTXLKpAor1AL8eruAkNl+8sXW6F
	 quQzobSQVGgJqSwLofqHsJg0L0X9lIzE4TVz0K387PP7WJ0HPPie57hXxRc0SqQNpJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GTG+thed;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD928606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 19:16:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD928606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GTG+thed
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67db89857abso2227763d50.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 11:16:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797102960; cv=none;
        d=google.com; s=arc-20260327;
        b=q9ArnNSms8DwrTRp973nwCSXoyvwpiBcC0Ci+wxvIIv+Xfq/VvotKwSU7OYZMTMyBI
         GRCHzSN+gn2At2zvxSzR/9/KVIflxuGzGPjzZFjHyhd0VmXbGj+rF/WUmL570XSztytB
         3IP8kF8snYGSxxz2wO0CXtqANw+3Hh6Z6Mg/SyG9/BRkLAwdVhWe2DyBnK/DJ4p6NW0f
         A75jJCuq4wP0Cf6ne2hb3eeLQYJR5MS+9qCafbcijLSYGssQdPSA6rEg8X+VdW2bcKzh
         DT7TJUmjydFRmuZMMEqCRnVbMIjKwBax+njs/KMh94ZoO3qyiJ//dV5Z8XjNw2LNGo9L
         Vuuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=cXqw33ix+cE6lz1Kuw9/jgSURrAivyCZW844cccMI0U=;
        fh=6l6OxQU0iWglsObhHx4t1hKNwTeRLu6DZmRnCGoNfm8=;
        b=SPJTr9kd3PY9SAvd3kPjYk6g9mId+ZoHe6/uLs+r18ze4wS6JlVWRbWGRO6jyowl4/
         hRkukt4wp8v9KLMwyPMznTryY/CELm4tEHMmP3zC1f4a241pTAHMnwvIGkv4NIX6PAvH
         rYucK+Znofeh7KJGBEoydCxLerU7D1i+ubsZ2fjUAYPbHdNGOm0enH8XIsYNJrjBaIvD
         YZo5NV0mvC+CF4rlDAdplIs4jpwaOgskpXkENszkL0wdE9GSiMryvAaN1wRCSPUJEcVC
         /HjHR6tT61F6oyl3RdbM7YHjxzPUK95sq2nLQP2eE62K5pybi8dELejhJa9sAXRKa0To
         jqDw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797102960; x=1797707760; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cXqw33ix+cE6lz1Kuw9/jgSURrAivyCZW844cccMI0U=;
        b=GTG+thedk3b7w5wqqYu7SjTmxnz7nybU2W2oLuxcIazXuuJsHXuvv2UdaR1DrvP2sX
         SJpetSRw6jhHqTigA3yxog+L4VF1myOaxray8b+6VQuDkao6JZCM+yAJLEvy4tXn2dwy
         Ata0HNJX7uN1zR/7sO2Y/1Yn6TuxsU5tDVSzSB7asufApqXssQ2UFNjU/K0hhYqWk0/E
         bT4MXa60Yd/+ogKoJIAlbf45AL18agw50MMVAxUY9erO/v2aRfsGGW8gwWkjrWMrXyB8
         gHHjSuXqsofIjBeiMdxYHWnDMC6+/oNs7AUDEgAVlzYrmvJKET9KGdHOdKNR2odPEtGn
         xQmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797102960; x=1797707760;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cXqw33ix+cE6lz1Kuw9/jgSURrAivyCZW844cccMI0U=;
        b=wO5XrxymwthtO4qsC+9cr3+iM6zBBO2G7ffxywpTRNSiCI+pO9NVHzM8FQWVZIZApm
         H2USbNzhvoZGUaOdk/U5x61GhKaY+EuBisBo43eySdrs5bTlXNf1Q3ZxwDI0YzA2XiLj
         S0CJXBanZXdpHfqxyj2o1DK1lXgnth8lRMFes8nmfztyCrddEoZPnxEW7a3WiJkO7HSS
         XvZi64KuZ0ELyfrTzH9Nmju6bnuEPh+A2q8m8OqOZxNajHHtdccYyVtlxJkJbJkWxWdj
         8A3UYWPdFrf9sIMBpelJSfte+oRl+AFHsu3s+9mozd50JsA56rU2CUapuRs3oXB/sdNI
         QKug==
X-Forwarded-Encrypted: i=1; AL+hErGW4eHCaiJ03h8gIf5eusEvxDQpuUevhgK209fkD0S4A8BkXNhIpi0Vmlc655T+lbQUsMkpyy9bfLRw9DY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvo+aYUKu4OJmlWNewNbEVbeD+Iiicj8YzdLADag7/HRKeajYZ
	rT3WZMipwH1D4OrmW4AXV7G6Y8DfwDSytHyrpA/lvR2zHzhIrcXdu5tOteSuJeLKcwbvXsboFX1
	YhIxE7LT05yDz11xi/k6Et5R3evX5McI=
X-Gm-Gg: AZFdTZc89wPKEwdCTQ4utKMQLRu5kriJ6me0Db2v82V3oLvZHNkQX6bsmHqPImDLA9Q
	5EKJCnhQ0hqFLGUmYhyk2JW59AAxICbEDMtv/Bebas0J97iJRV4FE/NjvRXDn/sNYoBHbXcFZHq
	hrtXpXEnhgQamnFJh88Rqof4wVrjL8sbiMOb9sRlnXD0zHR5u8wRWakk3CxwMy8g5seDk5aO9YC
	cAZ9LZ/OTvoW7r0DKqVKooE3l/XVgwnnnCnUJ0Oe5pzJ8eXnmpzSowLp9c+6O6gkt08BEhDG7F+
	E/YrGsWouctqIGHYx4vMkHZeECjha9ZyhncvNmcvjYRsTV0SRIws5T4ikHcaBC2fAS37doq7/s3
	cjt3Uh4R/DpcD4E07TAj9J3IbsD7N67TDBr4KRvrcIchrxRamr9gvfzYGrfTTLPuHSNfaHfYMaP
	2966plSbNs3SrvIrVA2q0=
X-Received: by 2002:a05:690e:130c:b0:67d:d7ee:e25b with SMTP id
 956f58d0204a3-680644a5502mr719646d50.79.1797102959901; Sat, 12 Dec 2026
 11:15:59 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <c445d2af-893b-4249-ae28-765837afb33f@yahoo.com> <e94d8f85-6fa1-485a-9b8d-6daf3fd78f1e@yahoo.com>
In-Reply-To: <e94d8f85-6fa1-485a-9b8d-6daf3fd78f1e@yahoo.com>
From: Gustavo Foletto Mora <gusfmora@gmail.com>
Date: Sat, 12 Dec 2026 16:15:48 -0300
X-Gm-Features: Aa3M54pbRybVs7bIyCd30Tpkn2FaR30x3ANaUqe1keqvHU_pSRb1RsExhjp2Sc0
Message-ID: <CAK+kzgxnOOQgdMF5ZnD7GDM4NS6N64kj2tp8S7_XCAvtCKVb4A@mail.gmail.com>
Subject: Re: [PATCH net-next v23 12/15] net: dsa: realtek: rtl8365mb: make
 L2/LUT access work on family D
To: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Cc: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org, 
	davem@davemloft.net, edumazet@google.com, pabeni@redhat.com, 
	linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	alvin.sipraga@analog.com, kuncy7@gmail.com, fabianotassotti@gmail.com, 
	gabonpivovich@gmail.com, contact@c127.dev, o.rempel@pengutronix.de
Content-Type: text/plain; charset="UTF-8"

On Sat, 12 Dec 2026 at 12:32, Mieczyslaw Nalewaj <namiltd@yahoo.com> wrote:
> The L2 lookup table on family D switches (e.g. RTL8367S-VB) differs
> from family C in ways that make the current FDB/MDB code misbehave:
> [...]

Tested on a TP-Link EX511 v2 (RTL8367S-VB, CPU port 6 over SGMII at 1G
to an IPQ5018), with v23 applied to OpenWrt's 6.18.44, loopback cables
between user ports and hosts in network namespaces on the board. All 68
tests passed.

A VLAN-unaware bridge put port-based FID 1 on its ports and a VLAN-aware
one none (PBFIDEN 0x07AC and PBFID 0x07AD-0x07B1 read back), also after
each vlan_filtering toggle, with nothing left at the end. Static FDB and
MDB entries steered and restricted traffic as expected, with VID 0 in
the unaware bridge and with the VID in the aware one, and deleted
entries left the LUT. Unicast through the unaware bridge passed with and
without learning, and a port alone in a second bridge was forwarded in
software, isolated from the first. The lookup-hit isolation action
(0x0A10) read 0x0001. The error paths were not exercised.

Full results:
https://github.com/gusfm/ex511-hwtest/blob/177154d89735290a69ec615484020fe3bb603f98/results/v23/results.md

Tested-by: Gustavo Foletto Mora <gusfmora@gmail.com>
