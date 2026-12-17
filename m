Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534374;
	b=V/G48QRc0PvxyLF3ZoKXPQ66np4cy1Fl9w68C7g5Zfb5OfhMdED9kZ20+O8f8nJ4lTGR
	 4sNuT66OBzC7fH7lCiJLrxZ7IlHNRkaXg7XgxCQcRqXRQLStnjJCAzsDnOs7ZZ/MwkM5N
	 bp42fFU5DBE27UJ0CH5/mmz421wBXl9h5IqNTwu7TOtohql+nSky424NymuADktfCVTgr
	 5EoajIS6Tph+24qETv1TnPaRQAPd6hYm+Y77fUSg7mO6WNOXaAXRIEcA/KIiCqSVyxM9r
	 lrRLH9tVkPPWlJF6kF9sp4KRgnWp/a4Mn+BfJHJ9e4EBJh3BUp6fwSA+OO7A7/JypwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534374;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=tlKmkIdXtiPiN1x4+UZzLCKNgyn01rlvjo2dD3Wx+xU=;
	b=L0cTlHVB/y8m/NXQQViV/wCyOUZ+9KOmzzcsgCpxJ0CHObuAtLtqbTx5DUGA9wUr5910
	 LJPswCd40LczS6lQvvB30pAzxN2wN1KUqmdB+hjS4cqjjQ8XN5pJWiFh2nNwmbjUyBRb2
	 OujOnssgb18tyZH+nMVMNWFVqv/V31RjE4f1We/cN1SsXtJSHA7Jo1jB1h4Y+N3XK62JK
	 G1IEYxzlnVeKgBwr4Vfqx+ACaMWAAKMVL+WQ7YkGW9ryvBa/64VKIBKwp0vWHB13SMziW
	 4ihcn0M1x9QVx0Kup+RtODZfdd4fOF2StLEf+WO9wGvqNIYy5z6m0XI9Sv9UxpveOHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=anEHw3Lc;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=SSCtUo0r;
	arc=none smtp.remote-ip=103.168.172.141
Received: from flow-a6-smtp.messagingengine.com (flow-a6-smtp.messagingengine.com [103.168.172.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA1D5606A32E
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:06:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA1D5606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=anEHw3Lc;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=SSCtUo0r
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id DB2C31380A30
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:06:12 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Thu, 17 Dec 2026 14:06:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797534366;
	 x=1797537966; bh=tlKmkIdXtiPiN1x4+UZzLCKNgyn01rlvjo2dD3Wx+xU=; b=
	anEHw3LcwaE+5h3PyyrcZatCZyN2MwfZdKIYDKMby7Mf+ZvGdZarKWv+CNP5EBEI
	YjYl4vSOzAXxg3kF5kMaRmnW6qZHMUI8MCqpR2AVvH/RC+B3tfZNCVams6QWpA3T
	aFP6p7m2qry6jzCK+YcHHMUxoTOyfn4U+L7PULKqrkaeJJADlwVuLAzAlHsa83aj
	/Jb+TpBZO9zcGwOXnOhH/HYh9m3BWUq4ioL7+1aXdXEZnnEgeQmJVXL5RpMzb8ns
	w5rqe7vM18GbagOvBFfl+ImJiSWKxvi6IZEAQDd9woxaRuboWXcETge2nMLWFfT7
	B6VLXtnY6j1P4ay1y6LX7g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797534366; x=
	1797537966; bh=tlKmkIdXtiPiN1x4+UZzLCKNgyn01rlvjo2dD3Wx+xU=; b=S
	SCtUo0r6GC6+SIULoMIkC3ZbUEmq+3+FsOIuvvvX6xMpw3JxycPbfyoQYAHlXkZs
	CiwIaz4tvk8h6pVr/nq3Th/1Qfw2dQsTzWXkMYxXC8ac2as6jjd1cCKvuKYdxaTB
	EbGXXgQ7pfJWnYYmtQYwA8YhQJADYpAljudhIjr6JI4JanY63oURpCtP05wDln+l
	zHLXS9OA1C20UVBXHuYtCqa/yFcU1mkv3ZFvAydUbS64GUMqiRR0fkfE+pRE8/be
	tdHRNwN7Mu/SQPA2+V1d5xcAMpB8HKMqrUCjWoRII9KekpwqpXUOKMsIcnDNPBva
	8XdEKNqV6o5VqbSfbJRrw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797534366; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:BLyx0+BdvYscMhcCaeC4Zq/GHEushiI8B59bQjtASg4QCXO
	BFM1n8Ypc7u7fHAMZ7cD6suMQXC7pa7RPurYt435oOuz+pXte+htsM1NtbXacZoM
	5UYSYvnxscMvy4be0kz6yP2P/sXJ776Jr+XLUgzs/WmTWjxMWOZywPizkgpEjWY5
	Er6YAkyrFKwBIdsEdsd8JbKCCibYo9LFHSWNalN9vMNZlpz92SwKqDS1W5M7YazQ
	ZC2r1YZrV+NNjQTMAq9JFNdd0716K7VcWxyHBgMV7N+C7EFQxZkq/LOvwYRw5tRM
	mIkspwkgUUbRs3+CVvAh0RMRO0V4Cdgoy7ZP0eA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:WjN0ojNVW74PUUZIin5lJQWHq//HeHQtmuyPF4Nj4J4=:xOYqPy9k8INQH6882YhgOGEAOzHIGLNm1XKTKNQrZS0=;
X-ME-Sender: <xms:mTIkazM8iITdIFS13M__d6MSwtXkluD4cV585Y5vbQOducJ82YHlQQ>
    <xme:mTIka4xHqmg-G0Qod4jz5x-CiINXvHGlmmi9NE5ugzEJR1Y6e1la7TQKfZgS36sQi
    8PHgl20YlntBzZne1xVuEXJI1ZQI0fXq_b0JoKBg9sXRXNYHc0akzdE>
X-ME-Proxy-Cause: dmFkZTFpOlxhhHz3SJrRnOgqWkCih3VfnD8PAESEq/ni3+IB1cqLtaLwKamVnwsbGsi1Cp
    YhbU9EJtsj9h39Y1QfhuhCJf2ZMYCytVcCIh0Pca7cctA+nOtjzkHN8v/2OP8gQTDP2NwY
    /NviW7pDyZ8OftiZGTVjP1ZXtmewuOr38/fF7jf2XzP842OmmLHObs5G82Eb0fyzSTyrO1
    Y0aDPM1z3NrLQT8gwXOE/OzpX3ZCYyV1sPkFVULJilKIcVHNrel2IEwzjn4PK6SMx1CQcN
    cl9kF2LsIwf+3B9OUKx4BiEgtL0fko+S5Ymjp+Qymd8RQChQTdSN8ZV8rlWbL6Fzd5n5OE
    RzLyY7o4pkRmdsnkcgt4sTOUdGvaIdo/XjyavPdRLconbHAZhX0xDYej7VtW0Wx/UtmDzo
    Fjo5B/vh37EkTj7BkxNE2jluTGSyXOrBorcwbGADK2E8iWsH2A01mR1TfXPfQApePilLqc
    MSC6PD9c3OzH5QOT3/bBfzK9PnzmJL/dtzyAqa2b/4wgYUzS2GU5gOs29Km4JdD+jz5Ld5
    onUT1Qg1gvzYexTMfCU0QaTR+nMpuvNlx6EBGg11c5MJCkwYG1i0BuK1vcgxeyXBpEb3WY
    OfmhVQjTAb5jJGEpkdMXpUbWVv0BSfcStPIJKyvD2qL4hLS1j0AoYdQSrrkg
X-ME-Proxy: <xmx:nDIka-s09_5ovW4NtjGs8xLbBvCafxowdjYW4E3Q6_4tUlNgngTjPA>
    <xmx:nDIka_xz8ui9eltFjN8U93-tiUdl0zEiJJGz5LC1PEAH9zeL2Gf3Ew>
    <xmx:nDIka7ZstTEXMsWxHfIn5JZn7SOy4L2EQVHZk1I5WUwrsPICTXzzZA>
    <xmx:nDIka2WM9344b1kjHlwZjjlT0GgFApMz2FjPVyEsUzlSrdhgW7YQuw>
    <xmx:njIka2FuyxiReJwTqpN2ksGl00hrnZOI4K1vPa2YOqah2sA02QUiW8II>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id A4555F8009C; Thu, 17 Dec 2026 14:06:01 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: ACDPuo_rXfXc
Date: Thu, 17 Dec 2026 20:05:41 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Biju Das" <biju.das.au@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-serial@vger.kernel.org, "Biju Das" <biju.das.jz@bp.renesas.com>,
 "Magnus Damm" <magnus.damm@gmail.com>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Stephen Boyd" <sboyd@kernel.org>,
 "Brian Masney" <bmasney+clk@redhat.com>,
 "Jerome Brunet" <jbrunet+clk@baylibre.com>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
Message-Id: <50838d42-e541-40ec-a9b3-c96b4269eda0@app.fastmail.com>
In-Reply-To: <20261207-t2n_bringup-v1-2-16d01baa330a@bp.renesas.com>
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
 <20261207-t2n_bringup-v1-2-16d01baa330a@bp.renesas.com>
Subject: Re: [PATCH 2/8] soc: renesas: Add RZ/T2N (R9A07G076) config option
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Biju,

On Mon, Dec 7, 2026, at 19:31, Biju Das wrote:
> From: Biju Das <biju.das.jz@bp.renesas.com>
>
> Add a new Kconfig option, ARCH_R9A07G076, to enable ARM64 platform
> support for the Renesas RZ/T2N SoC.
>
> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>

Thanks for your patch!

> --- a/drivers/soc/renesas/Kconfig
> +++ b/drivers/soc/renesas/Kconfig
> @@ -390,6 +390,12 @@ config ARCH_R9A07G054
>  	help
>  	  This enables support for the Renesas RZ/V2L SoC variants.
> 
> +config ARCH_R9A07G076
> +	bool "ARM64 Platform support for R9A07G076 (RZ/T2N)"
> +	default y if ARCH_RENESAS

Probably you want

    select PM
    select PM_GENERIC_DOMAINS

too?
I see a few other SoCs are also missing that, and don't get it through
a family-specific symbol like e.g. ARCH_RZG2L.

> +	help
> +	  This enables support for the Renesas RZ/T2N SoC variants.
> +
>  config ARCH_R9A08G045
>  	bool "ARM64 Platform support for R9A08G045 (RZ/G3S)"
>  	default y if ARCH_RENESAS

The rest LGTM.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
