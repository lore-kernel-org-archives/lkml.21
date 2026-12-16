Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797430863;
	b=UuteV/46BBBTUI0m2Yzhw/4wA2Dt00fY+JmBpPgVDrDHW/5B9Xs+UE8l/zR9y+2JqoLS
	 7NodCGLKb8gRu1xwDtNKBaoeXymlJMyXmPxcgogpbR9k4RZEe77or5g2cp6rcse+8/wk+
	 GU5Q2Hy+4GP3zLjPKvsvTN+Tdtnfpw03+U52ov71SI3Y3jXjwdxQLTaYsdjPTuLc8gWYy
	 /D8KjOodEUTflpHJw79JULoJoD8wmaQlwLoiLbvyg/LLHg4PaOXsStoIHTjGVN9TaK13u
	 vf+57q0x9QlpOSTcPhNk8CdbDiBzWAr4LmIDpHE5bC8Cm+6xDCQqSEhiMz67waAiubQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NX3ouiB1nYWArK301Jla0b3IymJmrL8S3KJ8XCYPYFE=;
	b=OdAqbpPVCn63eZSkAYBJ7/1rhp0lrrRx5cuC0finJnEqYp7BfQDz4JyExSLNw6oOxbzT
	 Ts9mbFi/iVBGuywfZH8Hw/J3R/9XFUOIcj2G08zPjDmgclm0q40wtjqBh9C8Kojbe1T91
	 HQI4p3hVXbGnMzelWoUjyPD6ovK95fEbS5KarKeADftGu1DO7kWUhBoAe2iODbhyx7RdM
	 nRdON4zo8BK69BHP/EOy6AkSAsqJ6r4MuIGzofc902kGnPVj4n9wLZ2kj27BOlj9Ebu2T
	 6lLXqtuxLBotOZRpTcaKUViq40lcxCmcdao1CdTcOdMOmZ8eFE8pEyJkN+7QtMyZY7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KJ2qPlMy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40769606A324
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:21:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40769606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KJ2qPlMy
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3869f03af6aso75282eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:21:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797430862; cv=none;
        d=google.com; s=arc-20260327;
        b=slip1//eC33aMt7swouWKqWPyulfrFPKc5yc9I5jjuCDehdL623Z3jSoECKGaNgWg+
         4tyhI3QG7mcdzjUCooFYNsSQqaTcxPraoQM58dqbpJhoXLrUyFNxZJ6Sg47dITKqWUmP
         bLllKTUFSQGrJ5kBUlzFANPiNFjLbczl2fbNvBggZqnn430JPtdm4pN6enmp71WYLMFp
         bmj8KEulNmheoe/RwdpKk8Yx1d+MbQbmYHhoikGZHh+3LN+sml07FQT7xfQximuzndaq
         dZpTO3ZM7YOZJ0wMlXZcGMXC6zI3SJ8kEhxK6NoPgSrQaaOjA8Ne3P/wktfZiz0g6Whs
         Zotw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NX3ouiB1nYWArK301Jla0b3IymJmrL8S3KJ8XCYPYFE=;
        fh=/SCjABfz3z+LlIqrn0OcK393cu+daZ5V26xyVhq0b6k=;
        b=oUTgt9WXhyW1sPdv2FfjMLrYVAMVoKmyvfxBi7Jp23292kxrvTSAwQm6x3rzc27zDu
         X0ApA2+OaUrtRgKC/vkIO3OsOT8VrGxlMflyR3xpqjB8HJbY96w0X2J4BmNa299OwhaU
         s31p1sWNUeNGeUmVmtcJ1sd5SDQ2UJHb6el1D1UMXBjMhaIdZuZJjd7Vz+wh4rs7ln+p
         j8pdUaTEk6Or8h4mf1NBUaKbktGNn4FcAdynEYOuVOI8ySTFpc6c5094GGJFg3L4w8VT
         3SwhbtvKM25DEabVcGWEi/Fwi529UMnZk0njpQFzgdlagjkOGO+7hPdUWZQZmQTMZWp9
         44eg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797430862; x=1798035662; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NX3ouiB1nYWArK301Jla0b3IymJmrL8S3KJ8XCYPYFE=;
        b=KJ2qPlMyMJq8yF1LdK+U6+w4u5iRQJUqhRv+pZ190R6nGRZp2mmKk/DQuXLh20h57a
         mcz2tH5egvr54iT6nsZsyh0kpPU7bJB/cUpZWWP9S+sZD0EJoeuX7D7FCpi0Z6TyuFaI
         yBkxtEvzjmOIaNvKXg+efYLklfqT43Ca+rkrui0Y6S/AF3ZwAiDY0evs4QZQ1BLaeao3
         6wYz7eueK9ojw6u82dxRKDX/ot9fPvO8WGviexswlgn3xkEyQ6lMeekD7NWiLtvcqGwL
         bNF2FWJ1v4aJb+5hRTZjJt75aQrTMzHuLmSO4jszdS2ScKp133olRm0vOBLq9TBvUCcn
         vr4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430862; x=1798035662;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NX3ouiB1nYWArK301Jla0b3IymJmrL8S3KJ8XCYPYFE=;
        b=kDTvpOxYsnVxUNRZ940h+wtCT7BRJ00/5sBejZe4wGv4HVXCZoqCtBjfXPQ2FweHdX
         5Po6Yti7e/t8Dh2He/cvZuQYrpidVnZZOyMgQUm38uLkvl/AP2Dk5xV/LaemYOjLS2hS
         q1Alqmal0OffGv9MpMpP2rzbxGlvG0F27+JWu4F9Njnx68VVxQ2+BoGdT36k6CVsVMEn
         Wgn9uOCXNJOH0Md3xopLuj+5Bklm3En8FkabsvmK1L/e5S1rN5kPmbU297fs3OZQzVgV
         4jHuqi6aEUi6UrkrksFryTCEnzRIv1685+TIfsnhHp97QwSZ7sqxIjJtQhQy2Y0zgJKy
         WCCQ==
X-Forwarded-Encrypted: i=1; AL+hErGsE5vXeDbcDfXRaOnB54tooQdSprZjC0UpuJfJP8MHTqccmDXPMDWDpmPMES+v6j31JK/1qyPybvJCYf8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFF3OXzRAWvDGsSgG2T/uzOu6aRBAkn9cJvFf8uVwa0xEMDNa9a
	0g6IbraYuj4WWy+b+hTV2oWY3IkTEZCSmYH7K3vxdLv+AxuRnNgabElx8xYx3jNWu0pt9Hdaj+q
	j92FMsYiatTfVtU+b+NmwW6lxiM7VBmkLiR7S
X-Gm-Gg: AZFdTZf60Yof5ImKH0h4bCMOqJLt6AMdgt0mH/mkUsfEQOTUtU3T0lK3bzqohiWJ+K9
	kYBo5X47v92bz/9EOMpYJz2mVdY/vCQxsfPWEj8vOPYO6MKvgbJwjCSIhGpUnu56QKGiYAE56TY
	xSbmxYO21eU1Q4NU+f147iL/HLWLPmAyEcwM9FUhYrhbcmvRMMfMc42S1NE3q5DWK7eaTSkSaii
	VWryQ1k6mMEjW5QEVIAvTrphDpF0KUG+G96IQV7Om2L1Fwa4H+CV7WauWDXkZ2pcSdGG8JcsJIn
	Cd2XUEBCRAgRxakdrAYqExC2Hk/Y3foMGpnRjPoPJqA58Z8pAbkTfjzqT39Gwi4T2i3R9NSp64/
	lxWZztZcEt66st0ZpZ+hvpUDoV5ErlPIv/TTG0OUCD7qsOwHPRcWUSUHOxHTqct/3jVOsjRVtuM
	iiutRSmhqPIR07137GFNQUKHU1p1nHqoMqqBvnj4O1wkmPvR7ZiJSvZlELumMbNxXYdIvPEvZs
X-Received: by 2002:a05:7300:7b8d:b0:38a:4653:4fd5 with SMTP id
 5a478bee46e88-38a6587c91cmr181984eec.14.1797430861996; Wed, 16 Dec 2026
 06:21:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209180645.22996-1-clamor95@gmail.com> <20261216130221.GN87716@kernel.org>
In-Reply-To: <20261216130221.GN87716@kernel.org>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Wed, 16 Dec 2026 16:20:50 +0200
X-Gm-Features: Aa3M54ol49xyX04InKkqQOQNGyMPWuKQj-1xOPRxJWNdgKlZIv-qha4lDvrsi9w
Message-ID: <CAPVz0n1=wJ-Av9W=jKGHNiPyPRqhg+jzkwoOK-e_GLGDDrxMcw@mail.gmail.com>
Subject: Re: [PATCH v2 0/6] mfd: max8907: for Lee
To: Lee Jones <lee@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	linux-kernel@vger.kernel.org, mfd@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=81=D1=80, 16 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 15:0=
2 Lee Jones <lee@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> On Wed, 09 Dec 2026, Svyatoslav Ryhel wrote:
>
> > These are all MFD related patches collected from my MAX8907 related
> > patchsets.
> >
> > ---
> > Changes in v2:
> > - rebased on top of 15908e5a31434
> >   (tag: next-20261209, next/master, next/HEAD)
> >   "Add linux-next specific files for 20261209"
> > ---
> >
> > Svyatoslav Ryhel (6):
> >   mfd: max8907: Remove platform_data based probing
> >   mfd: max8907: Switch to resource-managed versions of helpers
> >   mfd: max8907: Convert to use device managed poweroff handler
> >   mfd: max8907: Add restart handler
> >   mfd: max8907: Add ADC client support
> >   mfd: max8907: Add ADC cell
> >
> >  drivers/mfd/max8907.c                 | 243 +++++++++++++++-----------
> >  drivers/regulator/max8907-regulator.c |   8 +-
> >  include/linux/mfd/max8907.h           |  57 +++++-
> >  3 files changed, 193 insertions(+), 115 deletions(-)
>
> I'll take after the next merge-window.
>

It has to be rebased on top of your fix...again
https://lore.kernel.org/lkml/20261213173939.3576603-1-lee@kernel.org/

> --
> Lee Jones
