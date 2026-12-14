Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797285517;
	b=nfxB/+4FK6o4RihDH9VCJO1fjN34GTaK+QC8LYnBLMlcTwR0JTErTX9LV61fIBnJ3ksV
	 dBTMq1NzI20TY4ACtANQh4MB0hfqvQTfYaBnpW32NlWEjNGdKu6jacC3LAC45oAWQrBAs
	 IOZhskEhhWdk9xgOSPeLbsK++eLTqWooY+ZEw1QBM/N0VghX5ivgBZPFTXQ+ppjB8S4tB
	 6XV4rhXIjq3Zbt241p8rqMthY7PYsN5cYbXfZUF0uLlXRTVNbrigjD6lMHA++R82SACBe
	 AjwiA6V0Kbcd7YCblPcQMWWTENFi2VdGILc+8z+z28of6qBIkVkFjxpgwtbK5m5xzQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797285517;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=DuRPN19MJ25uzTwv2yt/NwlKkk+5aFA6OLnYFEDl2Dk=;
	b=aT7TZ287K3Kgw4/nhvWwYE9kUBumDi8sp8DNQ/dv1RF/nIJJQ5NPH6if+XjP1uXffY4o
	 UUqFZa7OwPMhC86uNY074jMF+c6Eqih8/fyJbGsRI+/cbxSaXA/xZViOYh96k/s/7Vec7
	 kvEkNLOh/ZUiJMmkCLyjCGm9/OMBnysAB6mmgMQ3j73WGAYlIaLnHpSUQIb1GZjngbFcM
	 bwyPg/WZN525sF5otzAX7l5llRy+BNQyYYCClsKdFdONCAALQac4INQYvS1KsbxBNVP+a
	 qS2/hDoMGorI28Dfn6eY06D0vGS9Ghm2fsKdUztWWQ8VzJpTx6k0In+TfmNgxXimEJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DCfiD+7d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3970606A321
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:58:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3970606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DCfiD+7d
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3b02c6ae58cso1129091fa.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:58:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797285515; cv=none;
        d=google.com; s=arc-20260327;
        b=KrQDZPULaK35DqfN6exVRnA7tGEVaNzU9k+YLrZ3eEOYopUpvmgcCpfGpCQE3BjYBR
         acgttHiLnmDQ0EiHzfm9Y12xt4wW+ZsBufmIk8Tlqa6UxMDD3XrvfBcOIU/KjB7Vf8OR
         XVrpNxylnFMJyXNJe5WDD6/uYic6oahADw/uphc5PNasDidWEJJr77y00cfhWTNu21zQ
         5Zkaj3wLmC7qm2McvC1uEV2RydE7Du2oKrEqnWplPeABv5ufJGnL4582Y1e10qDkJr2X
         rbD9rz0bcMt54oKf6Y0ByAJkWepGQ8Hs6jyNOAdGOuHefWNzaWeW13zsk44ix4pt8HAp
         Mlvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=DuRPN19MJ25uzTwv2yt/NwlKkk+5aFA6OLnYFEDl2Dk=;
        fh=t+VUsGzfazvLfcgYB6wLegjxEDC6VcJPzWJEy+RJnU4=;
        b=UAcDx2vlI8yHXq49RVx226GKQ8QG5qHv3LSmBM2yNuC40w83bZVq91r2bmoXxQ0eHW
         P+IcXYqqMtg78AQNq0hoWoLnc12EUU8QhvacaQ6lCb2xzAGOhSktiK/IZ2dPvly0dl6+
         F/l3nkfkIY69s8ZevNXWlfkD5jYtMMCzUAFr4XSJKTP/QnLeG3PHwpAGmSBe/rhYLQ2N
         a26LZILg4jHIM/1Mt43CqwTINcWr4raynNdSwO4SXTQ60/2OlWm9Dt+D42EqIditxUdZ
         GaaKi3VrIGLFVInGe2Fr0eEvGy/X1IktzGRsZr6AVXk2O1dZFERKJKV7oD0TLbEdn/Hf
         T5qQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797285515; x=1797890315; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DuRPN19MJ25uzTwv2yt/NwlKkk+5aFA6OLnYFEDl2Dk=;
        b=DCfiD+7dAbbEHlzTvhAkwqUr8dDgB2OcvMLlF+GrxlYE49lC7Dn5fYyWTcNQI4iFnC
         vzzPEhvYX2mZzMkR42lDqw7ZSVzUBg8ok42V74PFulr13f8U9IBoLsNjagPt42WnvXvv
         avm41E9sd4VC+PyzgntUTAUNh8nAubcbQtAZMSgoQU0BYwTSXCUWPVH0w0lD5ikv+pHC
         OmJIRb7Sa6ulevTuTPJcwpPvP/KrkiN+zVX2gKIMmL7LDTuSd0NauYFjUvMmyGXDB5sJ
         xoRIommpiO4oivP1AsPaF0PsaR2koOgvJtjdMGPNQlFOwwHl36zCDNfUujx8S3DQK9Bf
         sLhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797285515; x=1797890315;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DuRPN19MJ25uzTwv2yt/NwlKkk+5aFA6OLnYFEDl2Dk=;
        b=hhAy9ualDxugAvBrIQmrjre2og0o1SJaBQwhy6eHy2PjDRn5iM3fq5OKv/YiXYvDhG
         P7Xvfco2ymTDuzik7zxVZhBooi/0AzFSAAqvWczFmyW5s2jG59Yfj+LU8uKnO/PIXIlN
         Dnq6788yhvCL6HFR+QUnkIHqTORqNzKWZtGbRWa88i2nVnfqfODPPOrdysBZnt3B5KZE
         n+FKxbdK19xS3DJlMp9SzcnQr2R2OLJSi89lUikcHwNz+Ds6UqCKCnfeA91hj9ZQXgSO
         3icP18yM0/KIfsxLYqNHZqN9NbFMxFkbtmGbrrr1g8aqFq4vZJVDLP3NGeCCAdVV4R69
         TXqQ==
X-Forwarded-Encrypted: i=1; AL+hErHm9niKen/gP7IfTtxWPV7hKdgMlTy7jthAtqd1bnnnQZTjUeeg3CWTnnaEL15TIHmAWS6EpqISmb63jH0=@vger.kernel.org
X-Gm-Message-State: AB4q+uELwlE1J0J5OEKh9qnbGt0eiAMCFbkheTncWyOCVM5YJKNZuHBn
	vgljnGeL47qJIoHNHTSpX3FWubMfRNaRqlkYvNlyygxvM8J2j+ZvE6C5ZZXF05C96U2Lwc4P60u
	D/baz8LNmNpoighOY/e7pA1xSELCnuJ0=
X-Gm-Gg: AZFdTZdEsJAWFZ2oyIrFQqwpT6XqG0rMyXHgq0DMh97GIT9x6Bhpjh+SKQqRDhDuutm
	17iI7mzWWeenZYhNB3uPrfVP+4wrbARtZQtNPB6/o1O/l1BLune/rB3/yEnLHXbggy8I/heN03M
	C1qtCPdJntqhQPTq0yONP8HZgKMyqF2b6UVBkQyvWtBv24A2YC9QhqaktfHGuQQUIdctyF7+Qah
	rdbWUeaPXF/QzPba430g8d834ZUttRelKXw/CyTLW6+ebh30xFd11OuYJRH4oZXG4p9Bs1FgtUq
	MqzrZfbAtLoRRJe1f9ehMJSfiBsRPm2PrbPyybgdrUuQvrB5f2CpUooQwOPN6vB+PKLcK51YIjh
	5ttEaxzNCI4xJKJBtVLXv2P+cS5MyZXIJk94Kc5sSjtR+LPgT1vBG67d/50FUiT7J6iRk6av/hE
	3vNkJlreA2HPuKwhgLQ/dHLQa4jgpH7sR9DJI1YFXO4XpU/vBtO2sN51Nxpkqfm+Wwk0TbLMN36
	w==
X-Received: by 2002:a05:651c:1613:b0:3b0:2469:5b1b with SMTP id
 38308e7fff4ca-3b4c294c61emr20219281fa.15.1797285515099; Mon, 14 Dec 2026
 13:58:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-ov7251-strobe-ncont-v4-0-f4562c3cf5b5@gmail.com>
 <20261206-ov7251-strobe-ncont-v4-3-f4562c3cf5b5@gmail.com>
 <179661713395.531324.11436943405336457859.b4-reply@b4> <axZtVMqVskdNNgfd@kekkonen.localdomain>
In-Reply-To: <axZtVMqVskdNNgfd@kekkonen.localdomain>
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Mon, 14 Dec 2026 22:58:23 +0100
X-Gm-Features: Aa3M54ofJCsc8viqNjLc1yV5G1Ovy1DTV-c3TplXXC7q8Icc7JUsFmguknH6a2c
Message-ID: <CAPcTEm_yE-YFAn7OoLJ2svnMQTyYmYsWA9o_uzoYMyTBNhH5rg@mail.gmail.com>
Subject: Re: [PATCH v4 3/4] media: dt-bindings: ovti,ov7251: allow clock-noncontinuous
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jacopo Mondi <jacopo@jmondi.org>, Todor Tomov <todor.too@gmail.com>, 
	Daniel Scally <djrscally@gmail.com>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Antoine Pichot <antoine.pichot@gmail.com>, Dave Stevenson <dave.stevenson@raspberrypi.com>, 
	linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Sakari,

Thanks for explaining. I dropped this patch from v5 after Krzysztof's
comment. If the convention is to list the properties that matter for
the sensor in its own binding, I'm happy to bring it back in the next
version. I'll wait for Krzysztof's take on that.

Thanks,
Robert
