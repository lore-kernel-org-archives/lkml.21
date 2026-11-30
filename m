Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795998325;
	b=drxj4by48pL8VzB12mQFc4nytuVCiw04NUmTNU5q2L9nMruyWeWRrPiHSIY31JP+4Fa1
	 7Cc2Cmf8xC1D//o6KZZUvbtBL5TxuNEOOMuAaBsf8hsnIJc+uOb3P+/xaKZnoxMKLR3/W
	 cByQx5oWben9z30Gn3w1vW5+A+Thxb02LyhuuyVd7b31bNar9P3DFhPQEVGTz3qv8fzvV
	 2EKKgvXiBVfhWoyPCNdQTVqIjEzZma6wlB3PQSAKac/VUeLKpV5Q94QDQcCw7Yb9xW9Gn
	 6QmKTlanXKw0teMMAv6/n5Qo6URcQ0viEnuSCzd85/NJumwv6KXGUt+qfwizEysdzmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795998325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rfHylqJ1Xcidkgq6wn8N4Kq6piMIYNOBBdBk1nFeoWY=;
	b=ErqQ5Us/JIpDoceyh5nx+icaRrUEwV0qEVThCjVl+nugE5qyT9otz872qbjVttDWMb3A
	 oYmwxM+5a6ycj2PPcyXihQBoiCz2PjQd+Z3Mt3+NH4kMBO9iqzSI6245yKVqTJ5V6tNsy
	 VKXfjXSPNhfLh3Cplr/NgTurmS5adg4VN3l/+nzUJESwPC3fV1HOE+109E+xDNrtFhrtk
	 XcWPoJsOxWRJnXz8MfMM9IH+BplkjcY/o+YZ+3u1BRoKmyHzhQLfFtXZgCSLHn+nYkapi
	 Bdyhulo0gYDatRUAz03F+kt0pjf5tbh3mAPl7BB5ohNfpUVCuDI7V57oheyPqY8pnUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=personaltelco.net;
	spf=pass smtp.mailfrom=personaltelco.net;
	dkim=pass header.d=personaltelco-net.20260707.gappssmtp.com header.i=@personaltelco-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Uk8KQILq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1023A606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:25:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1023A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=personaltelco.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=personaltelco.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=personaltelco-net.20260707.gappssmtp.com header.i=@personaltelco-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Uk8KQILq
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-536717a4d83so83554711cf.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 16:25:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795998324; cv=none;
        d=google.com; s=arc-20260327;
        b=lqkBPwD3efCo3EVXIM6CWzgYV2CZjGnd6ZHlgoRZB3biZvYXCTI2koXFcyZwnHEsXe
         d6X+hQooYV4y49h55megVETj7io4GSSS0Zonv+mUlX0gqU4ekECqak3qJMMWfG5CqBIF
         tJTfK8sG80mCsODXtThxD0yW/6pRIRqdMbLzGQ5JXN1u6OW1JZubWGArZJDYzbInsHm+
         0MbwbHbf804C2hiZpWMI01NwZzxzTiADPISUxnJaLOsU/iKjeev0z/s5FVb+DACp1IqK
         BbA5o+LEopA2ugjb/3sq/6F2fwhs8OiQdz7dfQ6cru0e8oDq0v7x9YxSDifqfYpnJA5n
         SlDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rfHylqJ1Xcidkgq6wn8N4Kq6piMIYNOBBdBk1nFeoWY=;
        fh=71j7AiOmLy2ho2To/c7MKpvp9TgIVzG4sadGdHnV4TY=;
        b=SZIK77BHHJUmzv85xcPPXYNFsjP7AY9VUZaoKo4oqkG53fox0EbxdTP9o14KFxxqbW
         7PmQR9JhYRjdszlzBnXOGIZdjDXXgG/InFApePijlQE3RMX9YtSzk8vTs0Dzk0MHgLap
         MF/ipGzzdkpSDBD8d/it4A5v1UvXZo/0B/FEolOqmVzhLdFjaCbWb9/OfRwrS3jJi3hd
         8LBb4m3GktfWvUWWL9zGE/K70RsG+WyuwrJ5CNiutz/+1Wr7iDb/xB9uvVayUMfKqOox
         ltAzeScCWNQIrIKxRPauWKntgh4JfSnjCyyzLD0LbjO3tKSrxhfDc5HNlebVbGKvFpAj
         SAPw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=personaltelco-net.20260707.gappssmtp.com; s=20260707; t=1795998324; x=1796603124; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rfHylqJ1Xcidkgq6wn8N4Kq6piMIYNOBBdBk1nFeoWY=;
        b=Uk8KQILq8rubrMGS/WWL9Cc6uQd/oZQSO8CNgS6eyamyfISWuhPmaZGp/nZLJC/867
         2OeILNppy/4C5Sa70vBEsMFZSRhFFdfRPP+ndFP8CgYVIU7uc/DUFno7nUAhMwrgU8+e
         j9ku4o2Jfs0zzFVHE8nlL/qmQE10W4dcxRORBgDZstHkmppFMAZgdgp3yeeb9N+bWeR5
         6G2sTGwluSKyTsv7SgZ54kARHngYDSAc3YhyemWKSDfM7Oo019dA6y2Ochm8cTXfafj1
         ZAXOyhhwL3Txf8RhdhInLgiIrMNLJ1NTMcRCGGaXuEhHbQ0WJLsqTRxPJyfLXr6PXS4M
         cbpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795998324; x=1796603124;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rfHylqJ1Xcidkgq6wn8N4Kq6piMIYNOBBdBk1nFeoWY=;
        b=f2+6WPcwatGQTER8jXMN2dRhnVfMl9R0WK4ndNmX0qbH6ktALp9JWMdVivbQ47bDwJ
         Iq2RokZpXvXJaewjqlw8Zsc9kXv/emRQOjRkDDD9ZXRS0me93vVr2MmmtVhDK5s90bNM
         i1JjKYGG3Wb4CxTdxSeN0XxoNYw3e8MdzvIJhnMC4H8QJ+RNcrWT3zsULB2hrTB2wcFJ
         iBeOSyk59xrCiBBSeAhsx4n3Snk4zLeyxFl+O8+18xNN7qGgKYhlGXcNe2Tgy42Os1zx
         Rn+m6ybtgECmJd1Rd4wcpVLiaEEn+1P7msW9xf6SlB9MH6WgbVHVgBP1Jit4kVCMIpdi
         PTkw==
X-Forwarded-Encrypted: i=1; AL+hErHyV3bO/9JSwHWeDirvK+Nn5N/1dsSM5zLC8dyf9hgJFWow7V4fOXv+I67GY6wEX//ExzTUpPPNzVE1bQs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/nH5PkufpairNqMHVWO7cYaQHbb0RbkpOuUJomq3I2lbQNGFrO
	ny6h/rWr8+VZCdHI/Y1yk/4x390mL0iOgu5L2Dh23Xz0HsCl8wzZkKm5G4S0peXrcYDM9ArBb5D
	m2CEmccGG83oJ4ce/kxq25P/OELjLxIufaSONfB1YGuLROeO9rT8=
X-Gm-Gg: AZFdTZdO8/yK5hVbp55HdZtkLdYkJCePyayKwewDjJw4oP/+2bKyCGVFGHkj1h2yahb
	p8QA+HQzeQ2MpTayx3TAGSt5EC1YmdiBQGJIUpO/XlCV9SstCazqdEbEL/xlBtLOGbuM7DjnNeL
	I62tAMBtLgLDuPaXnILVnvptlWCqFgalFFjmo1gi4SYs1fRsyDoPzDnO8YXejaGy7K/4cGJM42j
	JRaVqVCd0xJJvpGbkEHa45c115f/p426XK5bWcTfRnNofaS5EYW0WvxJk+JXlD26vxGDUGwyUxM
	G8o2+J0qOAwSJ8uTUOfiyKnKroIZtbzCcIb3Fz4QJZDcNxy7P1ispSK8YOHiB6jmda4fxk+2eEQ
	tpBoBFL99YgVx+g+D5dtYWjofUnHsH2cVsTr3/vj/BFzR/oU6Luw9VKwN4caO3NPS2+UCDy2EQ5
	HHoaDeE5q0+B/Kv2LRCOoEcv8z6CbsLMA2gVVx5GiA/O+pU1A1uIpMLI5/XrZpWGaAzqmma/1re
	l0lf1j7wTWnvPZszGGHPClnH3FRPEdCQ0KRUyz9ybdiO8UnmVQLquct
X-Received: by 2002:a05:620a:a982:10b0:949:bb71:ad83 with SMTP id
 af79cd13be357-949bb71b313mr4186462285a.30.1795998323928; Sun, 29 Nov 2026
 16:25:23 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129234635.3357243-1-jonas@jonasjelonek.de> <179599613698.3305.304132668682797940@kernel.org>
In-Reply-To: <179599613698.3305.304132668682797940@kernel.org>
From: Russell Senior <russell@personaltelco.net>
Date: Sun, 29 Nov 2026 16:25:11 -0800
X-Gm-Features: Aa3M54o6fl8ysWercmRumwhp2ZDYR7PJAZklSv36HXVYcWF_tMReFy_z61_GrTc
Message-ID: <CAHP3WfPZaC4dsLFaE6_Tq=GwZLhbsBNd4T_eSuLg+Ysq0HKFEQ@mail.gmail.com>
Subject: Re: [PATCH net] net: pse-pd: realtek-pse-mcu: ensure MCU does dynamic
 power management
To: netdev-bot+sinfo@kernel.org
Cc: Jonas Jelonek <jonas@jonasjelonek.de>, Oleksij Rempel <o.rempel@pengutronix.de>, 
	Kory Maincent <kory.maincent@bootlin.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 3:48=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrote=
:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.

It was discovered during development by a human.

>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

As I recall, the symptoms were that poe didn't work, which led to an
investigation of what the vendor firmware did. This was the thing that
fixed it.

--=20
Russell Senior
russell@personaltelco.net


>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
