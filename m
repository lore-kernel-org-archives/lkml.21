Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797285568;
	b=AeP/+LJjxfWsarsMaeLG0eC7aXgg8IvDFxvyoXJs3+aDyYPo8Nlj3rRgyUH7bOWd2vi0
	 3gnkw3pSN8Lk6i/pBJ+dB/S8oMfqnuju+9RTch/Dj+7CY+2LvWN8IjGHHqWurlsXVepdt
	 3oKpaH7Gql5C/STn9CEBeo9xAsyNLA2UJ7AtppcI3FWSM7BDivpqWmVEjlUz/VbAynaeM
	 CvRVYQIE2SL4no0KMDxkApyGZTRBFsZ5vNDordg0VddnPXJG1qs06eVim6A6sGD9A/p1w
	 K3xRYeQ7OzqomRHgOv3UtjeILdp9Ts40JtycnUn6z5WbbH+Q8VkYo3TBp8GOJcW93Cw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797285568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+gJGG+3yozViVwf52Kn96eUcQ7fgFKCwb817BzuxXrk=;
	b=eTfQOm3mAvGcIJkWpXyUEv7ydmFSiCPEnDfq0CbACagv3WDna+CBnen5JsevNJzOfAdO
	 H8MXFcQB5lEBsHMjY5yoDI74xfOT/B77JUD2p24irX/o3eTd/bwBMTnbFYuZpH6syuH7L
	 NG48x1Sn3MlbgDS2Y2q8+kIYIAkUpsjc0F4/BoftSarJA4zZafaGinlezkd1mP+5jp6cs
	 IvN+HBAoXdDXSEnd/IalHqBpRNULVGaTXQZ3YaeTM2DgNea/IK0MiOIj7IAKX7wvz51Wx
	 wAik+Cx4y4UMkRkgRhFJouVCuubJdW7ydLG++sOO1R05KJ0a1QRKSOz6u+lT6jm9sLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vDjL3TEF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3CEA606A322
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3CEA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vDjL3TEF
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so4112904e87.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:59:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797285566; cv=none;
        d=google.com; s=arc-20260327;
        b=BaLSDo1GACtRyZ9P4ZAW5C+iT65xKAQ5pQm42BBkRz1EELIMqfcxMN3hOO6iMQk4Qz
         N09itmp/yqqEI/I7OM2xy6n3C1bDclPH1l3JkUmMYmZCgT10IVlDQ6zLAnvLcKH3yvlo
         Ia3CVDNxU8G6EPvoxTTISRpkGO+G7TlmtP1L0T7nKlkO1smGPo1sOm6Rb1Lw6m+fwskK
         NsoK7qt5YnjQQgzQenGvzAGX8rjw8+azJqi0Cl+1eCqTmVfnBFW5v1lMk81bJ63vSUwb
         L9AG5lCZj8e5UqyGIhO8udFUnpcON8xkYVhHxiQzenZgBelHn/x7XT6OvdgidEtqMJNF
         inbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+gJGG+3yozViVwf52Kn96eUcQ7fgFKCwb817BzuxXrk=;
        fh=sH5bYsvs4yJTxW5b4G6dGrTBarvWeyNzORkjd1Po/rM=;
        b=TxddyGzxxd9oHHJq0I9bxObozsTcjprTVFww00JK8yVDyP/84ZrDtlu25iYvxaEm1T
         09+dKXs+/b53Cq7h9TyQeIAF9w6PVBV9Mp20RJiqFXAKO1EOcQZ+DN+adASoYP+BUUfb
         wtY+AHy89kpv9pbLbiIqYcgOH73x/L6CUG1onZX/iYyU9fDyqhFRhEQDx+VhE8hME3Rj
         P7BKnWQEZ7k7p9hBAFW50XZbhMYOfjeNTrzmxSoeBnaGL0s/LgNHLQS3+iGjcJLwtX8V
         ZIF726B8/lAYuiq3XCPhwZX40YLdr1gCaAaA4U9lsS83ewk/a1KyhaJRbZCR2qZ9IuKY
         r3PA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797285566; x=1797890366; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+gJGG+3yozViVwf52Kn96eUcQ7fgFKCwb817BzuxXrk=;
        b=vDjL3TEFChvGBCXm+lPAsmVqnGGL2VGlSz2ugkANPD1Xqx64WfQuljSM6p50byqZhC
         Rt2g4RzSDMtKdYSx8wz3IxfNJupx+gWmAtCKoVsKYqD93O8CfqtHiYm+OceuFEebgYay
         JJeSdvFnGt4SC+yMh+s/t/LA+4w6CGX6ZXo3EZIhk+x/Eh/5nVL5tascnJ3OpAWiiw14
         KQx2rXc1m5gcJ48AxIz+GVvaQA+rJ4+gldB8tUsDuIXoGrp2uYgRPZNBLk5e7MVIkf6+
         Ks8tVh2mckswXI28I3dh8vhMSVwasqMnU3X774PkdFHuO5JeE4STcnuz3e2dG8f7bEi1
         1Ajg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797285566; x=1797890366;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+gJGG+3yozViVwf52Kn96eUcQ7fgFKCwb817BzuxXrk=;
        b=YHXDHLa/2ZlahnAcXvGNyFyO0XCuP9OrFD4IbQclu0TGHNB8B9B+2EosFJZBGVBaCH
         KTbOvOlJkl7GIZCridfNDPjFhoPj8A9pKZPctfqEAUBPatdP9HI3FtDA8CqsYkoKcN9K
         GDmKfDf5dMzNPSBAySRmZB/sTGfra3V6IA69fQy7ijS16pWrpfzmYIklU+rt+THHGO82
         lAdrpEBZdUa2l8odGGFLoBOmVtwrsBvqmv/N2YgPlpe0xS0cZGVMYQ0Y6Em5QDvhDs7/
         LscZZmXjBoWN7zq0rA3NLVFgLSnYLovOyQoDt7WVLXhdZm6DuCC0QXysgkY08shXXglk
         lTPQ==
X-Forwarded-Encrypted: i=1; AL+hErG//D0SJYoaqSwLxJ+2tGP6NhlNrOnCyEkfpOIblT81o/Gq68B520j73nEPp0l4LcPz/xCfCtIdIufcdk8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGF7hXl9cFtyJvGlc9Y5HAQSTZ5zaAg8O1cRtdIEWaAqDMZiLms
	mHztVYTTcufkG4c+3AxTve/xjyQe9gcZhRK+744Fxx+mnt4TMW7go2pdA9lbbXlI68XC3kfpKM9
	aknCJwk0l/m6/vwrJgXyEr0kimTVTie8=
X-Gm-Gg: AZFdTZeKiuHjZotI1KNLaDwg0Noy3JFzgLIu4FTcqXN3B7luBGIfJ2ZF7F6MaKXVDYl
	c9ZzYj/SR9w4T9p2wyNg6rQobqvxsgTfZvPyyEn9QQMQB6ChuzOZ06qc4TWZEhWzpIQxy+XNJQO
	q9l4HKJvqQIEKdXpBoqqo/nzbu5jnNUUycjQ6mWa13vOSpETaDbUb/foLkuHEnbl8N62Iy7U+JD
	6ckn+dvQ8C5+YS9dcB3L63v5IPoT4yniEo8gJ0adCOxRL5Ners4c+rfxVMl2I7J+PN43krMV3sa
	hjOGTkfTApaclA5ggx7LQUQpdmsJ/6qcaA8v1G/GIf1I8+3KoUkbc9r+JG17laK5I0jSobrRjFS
	6HM2IS96trX+jG35Qik8yfXdSj7Ke+5X2K/Pw1bqeaL6ltpJBMWjDcFDy7Kcl3fmKN8Jv/i4hAW
	hfDKRFq3eg90F3j5RSVlhi6N/e3ttBpI6omXx24s9CLCl0Zd3jqiQrHiavcSFg6qnNXhDLKR4yQ
	w==
X-Received: by 2002:a05:6512:3a81:b0:5c3:9b44:e4ba with SMTP id
 2adb3069b0e04-5c5189d8cc9mr1813644e87.58.1797285566008; Mon, 14 Dec 2026
 13:59:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-qcom-iris-sc8180x-v1-0-cea59ec42c95@gmail.com>
 <H5Aw3PDfGdDJJyZe_iUkxsynBwtLIovXTQrGexk7jlzxstZXtCgEOEfMRotr7jf1Vs9MUDHfKjC3IrTeR0HOYg==@protonmail.internalid>
 <20261207-qcom-iris-sc8180x-v1-1-cea59ec42c95@gmail.com> <153c37e0-3793-4080-a39d-1bf7f7d2360d@kernel.org>
In-Reply-To: <153c37e0-3793-4080-a39d-1bf7f7d2360d@kernel.org>
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Mon, 14 Dec 2026 22:59:13 +0100
X-Gm-Features: Aa3M54qwr5q1e6q_xciAiIal1UVOcR-uwGBPJaRz6XOmBAXwI0kFldknMtQb3Gs
Message-ID: <CAPcTEm9csfCjEvjJQEc4utyOH9M9k2U3zKE7hfBDihCZ4iQBTA@mail.gmail.com>
Subject: Re: [PATCH 1/3] dt-bindings: media: qcom,sm8150-iris: document SM8150
 and SC8180X Iris VPU
To: "Bryan O'Donoghue" <bod@kernel.org>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, Abhinav Kumar <abhinav.kumar@linux.dev>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Dmitry Baryshkov <lumag@kernel.org>, linux-media@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Bryan,

Thanks. I'll list myself as maintainer of the binding in v2, and fix
the dma-coherent comparison in the commit message.

I should also have said this up front: v1 hasn't run on hardware yet,
so please treat it as an RFC. Sashiko also found a real bug in the
interrupt clear path. I'll test the series on my SQ2 and fix that
before sending v2.

Thanks,
Robert
