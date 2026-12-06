Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796520474;
	b=TmICCdPW1v2+Be/8vskYEp+mFvPGC4Mod9EM/oC7aYSSKnQs0h14QywJwDvbGGANu1aQ
	 Sqg05+kw0jGEcJnX/TstDdmyFNPSY+jugOqxV2snpocpP17AskSIfbdWcnlZHmZa1yqYX
	 IPfEBXDoL2gqY06jJcLvXB1gbuG1Q031Bd2QnBkpdCIZlnVmQ79qELXab5GelrK6HhvGh
	 UGzFl9FRMhkDj6RiGI18ek0HyeE1gPuWBhUHC2gTkO+g4pmHrk7YWt332JpCURjrGb18B
	 dzQ9oBV+RYcShdZhU8rDq7NaCGGhCskcinnOxEn25wBdcBvR2NsQyEI2dI+PUA2JvHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796520474;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=jqj1Ud0U9nXChcjlmvWTlEQNiZPcWzMTUS+SXxZc5dE=;
	b=ZLzAJiMMEDP5UULHWHwb2lP0E99DkBCVduOf4HRzbe6sR+yhf3X3TCDiDet9i+bbJVlE
	 6Cm56NXjWeime9dzI+7zakweUm6qL5ygQAbwz74XIL87VLIl1H56A734oRjCqCrWRxO4v
	 7g/SZk2/Udh+dDOreXedcqFoHXpf1lUc7QLl4IyVu5hx5ul9ScuI0+F0/4F+ozcgIZHK3
	 G12U2XXW6R9SBcarhdmJMS/BUle+XHNHg5VmXKZivd6zNEj+3j/xDLFjPUjmD4Q8AFkj4
	 9lt9QPvSQGPEDJs5YKfaZQX9LFIbWuru9a6SYcnDKchwoZIWFxkbNvrQZcaGYRZN4VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=seanlyon.dev;
	spf=pass smtp.mailfrom=seanlyon.dev;
	dkim=pass header.d=seanlyon.dev header.i=@seanlyon.dev header.a=rsa-sha256 header.s=fm2 header.b=jyCAEsXb;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=l9gOKtD2;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB3AE606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 01:27:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB3AE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=seanlyon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seanlyon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=seanlyon.dev header.i=@seanlyon.dev header.a=rsa-sha256 header.s=fm2 header.b=jyCAEsXb;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=l9gOKtD2
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.stl.internal (Postfix) with ESMTP id 5B1751D00101
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 20:27:52 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Sat, 05 Dec 2026 20:27:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=seanlyon.dev; h=
	cc:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm2; t=1796520471; x=1796606871; bh=jqj1Ud0U9n
	XChcjlmvWTlEQNiZPcWzMTUS+SXxZc5dE=; b=jyCAEsXbSvjwh2DvTVrXB15w3D
	TFvqGLCrCT1u3jTct9NcRXZR3OZfZx97U9VTda6iU1oBA96heybb64WnSCi//i+J
	fWvCxmpcVHyaFtirR8JTJ1VDq1y09vpXD46Yst9izlYPf1iyCNBzejIolstrj9T1
	AJzK8oHo9mUsBFMigyYfFofHkvpsZYvwVYXOXyvWMRsAOACWRMWYItM1G+lIpdbp
	1iQ63NZ30cSLD0J31zGpfCWelYCjE0y9iSxRGMhq77nDfvp2GO5cgCvIo2t62TAn
	RL1Zaw3jKog2Jkk80g4uXNc0UH+ov8qQX+fMt3c01XBPOd3IJ0uK5LRPtV1A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796520471; x=1796606871; bh=jqj1Ud0U9nXChcjlmvWTlEQNiZPcWzMTUS+
	SXxZc5dE=; b=l9gOKtD2KUfxOp9wVc8d3WLGlD8YrO4FSK6RFnW3axAyaoAPYN7
	Qe682WbJkbbmnax2hRsA7FkkfnWnWVwffgDrxUr7Pd2t7mNKy9yB1VluFaSUdeXX
	Hrryas0BGRdCHuDjMCtKtb6mtV2zRqZgT+FvGnZXXclWqWkIAxfaUccFcWjpc9Sy
	nWrG0LLfedYTNE9zzOFxt5xUCg9/PCojtnD2qCumSjMNrP2c6RSFoa+1wj9ISW3m
	tZyzYd26VD+ySKFnW12znVGNOxPxAO0XF+2H/od9qtbkaxmf++W/UprC7um56OyC
	hBoA1empnElfVZZJbB7pojR6jWh3NclLA0A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=seanlyon.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796520471; d=seanlyon.dev;
	mf=PHNlYW5Ac2Vhbmx5b24uZGV2Pg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:oletsJVN/sQUcnOPVGWVfw0HW2CzFGxLKZ5q/5DlHgUQk7f
	hYf80Wqbq0JBSnPIp97A1xPcCz7s7DyxwxoTpUo379vcXwyu9DCqGw7y6kbqFkPR
	gR+bHr+FmhdoYF/riYJEXcHjokVYPVAYQE24pJqqrUnJB+4F/RwFCbF2S/sNiH1d
	ATTegUn57sAEQqhfmYO27OVCaHvb2ICppgBjQX6GCkLK4V3mPDeND8Kh/K3kl3PQ
	bx0sIeWdumJ3t08vZdca0bAxC/BrJjuCHpybuVzETYdBM7TNf4EPOcMPw0cX7k3R
	EQm6zwddlUN5hSrCMW1aa4fr36Jkb5UFQZAtmEA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:qAI46TlCNa0EktMjVR0ccjyUpiBv9jOleLRgv3R/5yo=:qHBBR+F2E9kxhOPdvoB7IPf9VxKSQB62n7yOZKcNkws=;
X-ME-Sender: <xms:FroUa9DpsQhB9N8GfCyzNEgvS5iLuEH1AcNmLOWNoGk4B1qTTQlq4A>
    <xme:FroUa3a8lFOGM7jEdOwCHun6QHA_QRNjTlQs9QteGeAfmqOxchentgeTQ7gs5B3kw
    akXRlGRbixmy67l-jMwFRtdFcKiyGxJ4plo0PPhVizKDo70nqi4ZXjp>
X-ME-Received: <xmr:FroUa0EpglHWdvlEf0L-X2mTXntpecSUQJrfUCOINB1uor5fYTp8cRf0kVDkShfI9wXik2-tJllkMVYCHsw09Q02On8>
X-ME-Proxy-Cause: dmFkZTGOpFPkMaODXLNdpCSJyEbYX2VFl0ink43sVjl7Wpcd1VOjUxoRBLBS1VP9PsXkZF
    WgnjWsf3LHfDE6vGnyc3zQtw+hdlEaVQXyP/3cbgk0DvGyqcNP9UWNk0d5ndydxoLFmGRb
    bFReiwcvuGkh9IFpABeG+ejxnJUfdb51xMfnx94YBQXvHkvwlsuuV1tAIpFEEzLQuDrFu9
    uFBYpMaedWWioFZc93VRo14OXzCzoS24M+P8FQaYSKeKd++OCc8AVl9AGJXI3xbOsJp92T
    TadmGhTbT+W8oq8CHXS2g2yHjTGSVwkpuOWe//I/DPuSjPC+e4BPNpnpZ8AK6mV8qSn6H/
    8hJimIur7QefpL2PtXfZYF0v4dtCxACuB7V6h1CZN5ywcgAOK0RCHuESZhnNn4lnwAHsk+
    xhdQLgSwazSZ8wXaOEfNlec77lG+Pf+LD5oeVZJRlTDfNCoYPy4zpab0QP7Ay/0URHerx6
    en+Aw5z+XgvotK/pSG4K8LERKX4zQkEZDZrb3cYE/QO37hJMBLxsk1YhNN0SSOjOnLn/0m
    dhhO3piRkVcWHY14KcRu5uDYJ/qnt5fYPMrZCdHx73Av1qroVVCvgjvG2CoYYk7Hfao/i+
    APns/DLC5eJ0i7nKNCve6j4QaiFrK+OMbQWuMiuRFrAcvs84sAYMFIfnqxig
X-ME-Proxy: <xmx:FroUa7vg2l5EYAxGpUqNPIGZI3O2k7VKYQ0bDUYfB2TioxqE9jsebQ>
    <xmx:FroUa6Jq6drFzUjhKXkur1S9X-MEF8_adzbmsqLlsmzATrxLuHVS_w>
    <xmx:FroUa5OJ43Q6iClTeyv_GaCldKHQnSyobZcb-ppRNyPeFOE5v2fCtw>
    <xmx:FroUaybHyYmUemFH1e8KlAsU8n2zULC74xhj-OVV-l6gwAARBLfGew>
    <xmx:F7oUa0WbIJjjTH-lXkhr7aatE5g99tE0jKkdm_wid6KFtE7UbkWHyT67>
Feedback-ID: i07c64b5b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 5 Dec 2026 20:27:50 -0500 (EST)
Date: Sat, 5 Dec 2026 20:27:49 -0500
From: Sean Lyon <sean@seanlyon.dev>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev,
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org,
	akpm@linux-foundation.org, linux@roeck-us.net, shuah@kernel.org,
	patches@kernelci.org, lkft-triage@lists.linaro.org,
	pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com,
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
	hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
	sr@sladewatkins.com
Subject: Re: [PATCH 7.3 000/742] 7.3.8-rc1 review
Message-ID: <axS6FUGfvOj4rBsU@ncase>
References: <20261204100635.034361255@linuxfoundation.org>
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
Content-Disposition: inline
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>

On Fri, Dec 04, 2026 at 06:57:44PM +0900, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.8 release.
> There are 742 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Built, booted, and tested on hardware for x86_64:

- AMD Ryzen 9 5900X, Nvidia RTX 3080 (nouveau)
- Intel N100

No regressions found.

Tested-by: Sean Lyon <sean@seanlyon.dev>

Thanks!
Sean
