Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351504;
	b=AD7ppYZtaYO1AL9cElprkhws4KBw9pHgZJ6rc23ArAkOypdvD5qPQeZyNq64VLgFKulL
	 rKPzBDpmgfx7Y4RgpJnMDjVaQ0SauyPIBMim1o9WV3v3hgE1zV5aSviC9b8jMbjjEj7z+
	 XY02E5bLs8h+ibSpkfJkXmYNGOiLUZnjNGorXEpdJ6TjTEzGPDEOFCIc9XYljO4EI/7Qp
	 L8qJAh0tYPFJcWm+iTDZDEa7URAiaZaSRfr8q/jmaTkdfUsfxEAt2J/NAmitqMmgx+j3s
	 SKB6qlJ/fQqEyNKHz0IndN6OFGv4rrDU/pwooDy6BELw0JSTueCdPSrPrkmXMZoldtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351504;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=VexE2fJLP76zvlQjHIBMU54rH83AeD5Ss2/ZqfY6+DE=;
	b=sgq8pGscaEFhh+gsT8pjcJtGdrgMP0CgE0jHwdhoyDXAGPiajZ+GKOVTWyEVWOWrWa1Q
	 oK78akNA8aToTkzZS/aILuJhr27Eq6ZnAKW4vDVO9ED/xD/hwg+xCGhTvg3ZgEnNwwn3L
	 66SexYhgWnOBCJVeUuyxQvFfKvlJH0p8CNmezXe2c5GZcbHkm7P1yXIMfcMH5Z6NEy2l4
	 aNyehaeedz7q4b8v88XYWyM1UaxwudVuaEvQ5yEooRbGN3AoUAmgRnGP2EDCRPGBf8iN0
	 ezg3bcW1iDlJmXwQlMGFNqI37OwkvacP2qXBEwnyxAna+ApwSGsoOLBT/uWztczIIyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=queasysnail.net;
	spf=pass smtp.mailfrom=queasysnail.net;
	dkim=pass header.d=queasysnail.net header.i=@queasysnail.net header.a=rsa-sha256 header.s=fm2 header.b=sldUuFEo;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=kU9JAFQU;
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48E64606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:18:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48E64606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=queasysnail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=queasysnail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=queasysnail.net header.i=@queasysnail.net header.a=rsa-sha256 header.s=fm2 header.b=sldUuFEo;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=kU9JAFQU
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id 9282DEC0436
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:18:22 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Tue, 15 Dec 2026 11:18:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=queasysnail.net;
	 h=cc:cc:content-type:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm2; t=1797351502; x=
	1797437902; bh=VexE2fJLP76zvlQjHIBMU54rH83AeD5Ss2/ZqfY6+DE=; b=s
	ldUuFEodpf4cm6nF2F5YkJDv+WDqOT6I9eYf+2evio44CXqTs2n4sBI7hpUPZT3h
	pHumXF/JW9AAS/5Abppvsx1VBwMjO9xkWDc137Ca5SFTL6AUjWvWB26vwdETRLcZ
	7vrgCKUOcw/YnqYJkd+C6U8Snt9vlRSkiX4I43VKh3qPvc0KvhmYQz5eMxvr0yKW
	krLWwQScRON4oTFOWDY5qbQZ8qzuYYeUcG9w+exdrLEYmUzibTLgyvhHqI8ZWA2+
	AYqkMLsWcdsrI0+4cqkfqlVd9vzGVKa3NaRDN/t0cQDItwUi9zRD8nVTgakW46iI
	BsyCIaVG0WI8uSZ9PM/HQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797351502; x=1797437902; bh=VexE2fJLP76zvlQjHIBMU54rH83AeD5Ss2/
	ZqfY6+DE=; b=kU9JAFQUI8ugY0rhGUQqZHKL+pmJhonaGzQK1xghrGL9Sgm28jq
	QOHPRzSxV3A6TkQmLngFEzYJrzqbUM1ilri4xLFQD2u2cOGwS8ujWoBB5wjhvnoz
	/vKOtC9LZknWwlOV+3YkN30AdOAkHX+QMJu0zHeAnwTlBK4DvE80ligU1lrt2CCr
	jeh8lBVbuJpo22F5x4arnQ7QHBARzDb6IV3Kg1Pa+jVyCIL4g6XgyzvliJSQYGVR
	E/1wXDyD76i8qiiweJxJBcBxqAN23Io4QUhHOx0pe5pt6FAggQT3vFtZI6Ht/xG0
	2DCzo8ADamtczlMyHfIaHyhX/zKLd7bC13Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=queasysnail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797351502; d=queasysnail.net;
	mf=PHNkQHF1ZWFzeXNuYWlsLm5ldD4=;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:EX4mdOUTmPJ+KhlgD1pe6mrhTYG8KaVWHyZD3O3ZXyJgbik
	NXOiGguZCXASzFjx3bhWOSdyMGRvGJ/y7ACbzNRlQZZMj2CJcFv8IvVkwPAarGQg
	oqg04olbGZTMOypB95JrYJG6EHv1+zr5mxkwFlWoH4vmn8KQVezafHF9updV6dTI
	sSj1z8IL2QEUGF8nmdaQwQ/ZnvvKWO+UqXjeN6ztnnLd6+jEpdq6lWKVREApfUgn
	FaGxLQb7j9ln1eKohsGZV2jJGqxszzsT5xwwmtL/GQkemSjSZg1kudJTRWedL8oS
	yiIfUqqKAQgOuhpXY3WZ5H0aH9tXIUWKCl4ZKPg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:vvcDZVBKvepPpbnxm1Oy1UI4NDm067cDStbX/OlhqIU=:trNohwbigKljqMf4AFAUAAOXnkMigGBJh1NAkoKecfM=;
X-ME-Sender: <xms:TWghawR3R9-jLRMm-6EhdAgGeuHx_XVpjy8pdNgenFweuQeBgoZvyg>
    <xme:TWgha8DKg9je2NSjSG8nE8aDEz7g6jlx2AWfGDjJXrXLaUPi-ESKOolEPVjiVL5B4
    QfGIyQvg8lnrYtjV6vEi6s0QYBduoHV8c085fpfSRxc1Mpe3ehwCwv6dw>
X-ME-Received: <xmr:TWgha3IXlPjdCnYSC7_mlWsInGEjgGmlrKQpHbDIlPBYfCX5-Tg6gJFaI2o>
X-ME-Proxy-Cause: dmFkZTEkZt7rGq05iecmq6ahuVrpAjQ5OmrXY+UE/vg9uUUL/cT9MxYNLFLxxRDsUqQO0t
    rpzuT/G+5DPZXDo3D1CZ7OM6uovtm3vWAWQd3sfecWKQjKef8XxKwwKuJwoSCCJkBW7tMG
    i6zZgqEqRePFgNPgdvBOX44wl9Y8UBzDec34b47xSHRyBS+NtyGhEOmIf9o9H64Vtko/cs
    azzbbPdVnIkg79OxR64IPYZxK7xztgFGs3Ce0dUmYMF6PgGiZ8mXtHVfbyw5yUyJEuH/eP
    7KwwoI3RWXywGlUsqfZRTiW5Xpzwvspb1NvXBka0jGygsElyJh9ZOSn5w5T/nVQRdqKkhz
    jmbcAD3vedS/qUvmROj5NYL6YxuL922qfr1pWVf7Ei17Y4meMtb3f6Um/xYeGl7Frbiygq
    U9Z0UQU/oUu1ZO64PC92rdL5lFi2HDKllmSleacMLGMYGUmYrfvl4PyfKkwjGqRXRPjHe8
    6q2C3dJOdmoKS13s7lVRgsufKXWdSQ0nHMyEmZt1ROjyGFTDbL46gYCTjLHOss14HXIr5l
    aSLkOX30VrqhewlwXmKFtq+YW6dnou0XMCpg/qCYolsn88B2QQW/1Ou+vMtcGS40IN0CuU
    kFeKkNYzItbt3GA3A+o6Jz6Wb1HU//AhzP3IkqOrRuvf1vP5s/5Pa9lTF2/w
X-ME-Proxy: <xmx:TWgha3A6G1RXfVnY7qvmO4yUluIapsC7oArDcjVqh7trb7R9na37wQ>
    <xmx:TWgha8ucIxWzqjs18sRR72m4TtpxeK3gpSH0OXxdic1Zwlw5_0l_Ag>
    <xmx:TWgha1SPXVFWG3gxjjpHhzaBPkJsRBwX5nMTnazDvoHpqKCiv4gVIg>
    <xmx:TWghazK4XHUIq0OxvttaJCOcJCZ_VOEXJxb_FQuxQSNWZbi6O86U5w>
    <xmx:TmghawG6I6nZbONPNReD5bCqVBF5oUJILVMq9zIhwGAWUukC_W_gx3iU>
Feedback-ID: i934648bf:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 11:18:21 -0500 (EST)
Date: Tue, 15 Dec 2026 17:18:19 +0100
From: Sabrina Dubroca <sd@queasysnail.net>
To: Chris Mason <mason@kernel.org>
Cc: john.fastabend@gmail.com, kuba@kernel.org, netdev@vger.kernel.org,
	davem@davemloft.net, edumazet@kernel.org, pabeni@redhat.com,
	willemb@google.com, horms@kernel.org,
	Rishikesh Jethwani <rjethwani@purestorage.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] tls: fix length underflow in tls_enc_record()
Message-ID: <ayFoSx8R16WC1KwO@krikkit>
References: <20261209193735.17030-1-mason@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261209193735.17030-1-mason@kernel.org>

2026-12-09, 14:42:27 -0500, Chris Mason wrote:
> The software fallback for TLS offload can panic the host if a record is
> too short for its IV and tag.
> 
> tls_enc_record() subtracts their sizes from the record length without
> checking that they fit.  A length of 20, for example, becomes 65532, and
> the cipher runs past the end of the packet.  Lengths that are too long
> are already trimmed to the packet.
> 
> TLS never builds a record that short.  But if a send() from before TLS is
> still under way, its data can end up between the records, and be mistaken
> for one.
> 
> The fix used here is to drop packets whose record is too short.

Reviewed-by: Sabrina Dubroca <sd@queasysnail.net>

-- 
Sabrina
