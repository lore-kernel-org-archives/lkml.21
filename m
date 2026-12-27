Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798332199;
	b=IoI9GITA9DtOfG1vWLpPMXgL2RcjSfFf7RIRvuNXR4y2Ej4ezZwyOPmkycG788BFKLRN
	 CNzzUME9pgZnvBED8HLQkETbqYXE4EPTD/TK22qBW0RB8JxUiSVp9/nLC8FkJXh18l2Ps
	 TBGuClaP+4dr9w34a93Dus2PT14EoG81QOM9p1sfj2karOp+NWDJ/jFCpSR75U47wwq3D
	 oO9hSvUU9ku1gCXzciFXiWSzLtb63tZyW8w1/ZaYBTDf7nh0rFZHohDesE2CT0dZVfFp+
	 /5vNx19ApMmUDvAdOWZaSwkwWCaR9EsfVeogBYngX4UrSlhudA63YvhIZ0CCJRKxz+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798332199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=zBdz4qJuMTr7pe9wOpp1tY7pGdxWdU3/t2jg/yGBZEM=;
	b=R2A5GPF62lt7eNyjdUDmz4zMiCJqqiBFJiyUfANzuVGzBp5LUl+pb6AzmfFhqIc7Z8hl
	 LiwsrezZqLcnYaGczDaS/5XGQIJSSwrOvtKKEc62ByChTA6Wt4RmfO2E0uQzFoz/i/hyi
	 dOR4kUtL/Y2BqV71spHfIKhNHspSKX1LpTI9KIox4enrghNhj7IvngQlnDsR1X79XeBzY
	 42qSeM29wtWb5o6TqsARYAtHfkF/7PU9LoN14okbPAkr8XbDRM4RfT7qZONsLJL3Uxdmu
	 bk0Gc0Vki5AWNh/wg26o7GaTIMVaR/ZTN6FAkh57LxS76lZEveKUE7JV6WZR1nMxYAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WL3X2Vgd;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6118C606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 00:43:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6118C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WL3X2Vgd
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5ffcf1681so5655984c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 16:43:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798332198; x=1798936998; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zBdz4qJuMTr7pe9wOpp1tY7pGdxWdU3/t2jg/yGBZEM=;
        b=WL3X2VgdLuzVslbuk4WNIG6NteN6b6sUAt+EgdroN7FsRycRFlEmplWewkzoFK7LHl
         Us6oxaCEVSKQ4sIrmhbjd9Hl1c+kKNc3FU6sVFefGaTBH+ejBSlv/ZXEoqFJlMnQC47f
         5bFinJm7VUmDtlmtBSsrdYPZEObwSVYRCNMYo7LVTu1wkCLopUwGqiXpDZjKltN2exqb
         OgFCZ3Jw7kUJtnEbwOOfZPpT8Gnod1QPtrCdRRnR1qNl7RM3SSDUdYBaY3JX4HwfXG+h
         U4WK/NQkaLdWJbiLlOB9REadZv4uy8Mlt3rNIkfIeS2DmrnjuCT3T5cBB6KdPfb8gO4q
         ZKLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798332198; x=1798936998;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zBdz4qJuMTr7pe9wOpp1tY7pGdxWdU3/t2jg/yGBZEM=;
        b=1U4WAKg2espF2JuIQPedcCgVi+4VfFvKDxW06/ZbQE7SX7L4CkNC64bYv1XRPuornT
         BKIk/kn3Leyj/4zZybtVvcsIi5cebyJummMV8F5icDHo4ZT2zY1LPfpGkHmTXmhk7KKV
         fFp7A3S7IwYka+SMnvchoTJz3b8mUxXG00jO40FR63mNSrTLlpOOYD9xNevvdPPvskSy
         hF5hL50CUYypNIJuyE5qm+HDulQMbuB/HUQ/+Fxm2IV4HA2G1TLLD1r93C6Xo8v2dwo1
         AGQgFhxoZnYM0weMfAjAjQQ5/BwZR0rQ+NP6Li36XfYotM3oSYco30ecTsvnCueY3KDy
         qngA==
X-Forwarded-Encrypted: i=1; AL+hErGdNx1QsVpz/pN4PfA7bLEgWBPUlDWl2maqPXvjO+9KMbLpSze/Ga2sQ8Y5RmaLju9vT39gbNXSbEsKRZw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkEx/efx47uyPX3rOQKpx3bBe8cdEIACP2kf7YDfA1NuokryAy
	7g2tDkeMd/vpGiwL097rMyxcds75BLKGaPQ8djHjwZXoWsqldxdaU/g+
X-Gm-Gg: AZFdTZd3RvCD2aPkzCLukt39+CnoQerKGG7uFNnY9j3lqvBtMNJFsUeAzmD+e2EGC42
	lyg976mSNbDmTQE1tVJ1qSSeeIteZMv0mncjcKd/Lot1kdAXb2T5YR/QKRkF71Jr3/n/KXW6Di8
	/1NEL22LiTtV/pxrQYGYnn1bnbSkJHPSYQzOtC+voiek4lWZM1JDajGqhQQk2ADO9gvsaRceEl/
	8F7mTSIAS9KSpUI4ke5ZG6P6s1IMNeOOJTlUILIMnXUqci3Ut6qvd51tdCc0G0CtKY7FDqXZgd5
	ceJXz/rirKIbfla2EOA1Bd0nLuCyuFmiFJp/v7V1tRE8CWRspQRGI9dALs5qTmMJxKJfJdpZByb
	fNBXprT/dcf7SctvjcwPAgK4ZNqH/cuQkWvn4g+/KpkbkHw9wiOc0++9sFGBoKY9MUEzcPWWXsU
	XwPIXj/HzZvDd5qWhCnEyVZBDNW6+5DvG5kVAMKbfDM4rAmwPFE8Gz8GYHQqm+77e9Q+5r3qsZF
	Ca63bDhqAeLJQM0crS+mmBfU722eosNkY1ZzjMiv6gv7zT3bZwcMVSyxFzR5POiGxGx+2oPsSSi
	BVfLnwSWPtZX71Fxt+HAeDTDLU66sMC561U89zvROFKZ9F7PZjpqjC5ao675+xWA2pEiU476T2S
	XSGxO4iwEeqvkNvY=
X-Received: by 2002:a05:7023:a4b:20b0:1bc:fe0f:9699 with SMTP id a92af1059eb24-1c9b98bd903mr14148811c88.23.1798332198382;
        Sat, 26 Dec 2026 16:43:18 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm73661109c88.0.2026.12.26.16.43.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 16:43:17 -0800 (PST)
Date: Sat, 26 Dec 2026 16:43:16 -0800
Message-ID: <299bc05c5d95f0e8f18283ed43072af6@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Aibing Chen <chenaibing@cmss.chinamobile.com>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] Input: joystick: use scnprintf() for the device physical paths
In-Reply-To: <20261127034904.288-1-chenaibing@cmss.chinamobile.com>
References: <20261127034904.288-1-chenaibing@cmss.chinamobile.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Aibing,

On Fri, Nov 27, 2026 at 11:49:03AM +0800, Aibing Chen wrote:
> The joystick drivers compose the physical path of their input devices as
> "%s/input%d" (or "%s/input0") from gameport->phys, which is a 32 byte
> string, into buffers of the same size.  The composed string can reach 39
> bytes, so it does not fit: the path is informational and truncating it is
> acceptable, but the call sites do not say so.
>
> Because -Wformat-truncation is enabled for W=1 builds and COMPILE_TEST
> configurations turn the warning into an error through CONFIG_WERROR,
> these files do not build today, for example:
>
>   drivers/input/joystick/a3d.c:287:51: error: '/input0' directive output
>     may be truncated writing 7 bytes into a region of size between 1 and
>     32 [-Werror=format-truncation=]
>
> Use scnprintf(), the helper that expresses a bounded, truncation tolerant
> write, so that the files build warning free and the intent is visible at
> the call sites.
>
> No functional change.
>
> Signed-off-by: Aibing Chen <chenaibing@cmss.chinamobile.com>

I folded patch 2/2 into this one, added stinger.c, and adjusted the
commit description to mention serio->phys. Applied to my next branch,
please take a look and let me know if I messed up.

Thanks.

-- 
Dmitry
