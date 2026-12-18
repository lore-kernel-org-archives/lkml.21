Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797598184;
	b=QxG0me+nCPomj3wxuV5y78LzgB4d6tTS6CvxUgbGbZQZiy4yXVYGcKf3G6FlgSKfemhE
	 tGGhn6oZWf3MgUGio/uLF3B7qB9VQ0V5cAcn2GyJeJEEH87TpVOgSjJl7M5Lq62pgSH83
	 xE6zm17sSV4sA+Y94DMWH0HGsBI+FCZatHw6cvF8irLVFBqxzv8BIGtrU/FBdlcw9f6NQ
	 s/Fol1ujYb9uCTYGE+ZOa6fnG7j+3JPaZQgXJ5Kmaj96ecjvp9uF+bV82tF5xZYdUAzW2
	 vVJOjGyYs1QtZXapV3MDNhggWdIjwlcxuorWQJlKGUPQCbIV8TFt4viTl7apwZA9FSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=wv5RSY6TdjgVaw1lwomnDtldTLd/kfymRjFeEpabn+Y=;
	b=kT7Oe0XO/YKBMJaXVMNdGctPEgCmXVsKWSck0aP6lQS/JQ70P3AvQTOaTmiOJdvaH7x/
	 y9FUNSz4bi1scDPkd0U5WoXmxqeSVQNY8NiVRkWsUlgZgL3/LD2JVTSTOnEMAnjWcMEfo
	 T6/cn4dmfm6k+10kGei1Ti/B83qQhIdO6QurqgH8TRfeAo1p/QtJTrdas6VL2WFq+QGYF
	 sh+ZOvF3YUqXpd7ZdpjmwqpRFuOL4Sf7JMLvubbhkia8egKL/y1EQl0e3vp9/jqCF9FnL
	 IWXgQnyU6J2OYkUUONs7jiSpLrriytQw9wgM29F6u3SX8sEMppjq9KhNWAOyp66prJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pp034pkV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12E1A606A6B6
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:49:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12E1A606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pp034pkV
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-680abc553baso529293d50.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:49:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797598183; cv=none;
        d=google.com; s=arc-20260327;
        b=Wr8hA1VvVhW9V5PYVV45rmmVh7nFLBZgcA0Z5MaXeMMRDe7MhIcS0fuBW3J4tSIOuc
         EpsPAsSzkq1u0l5YPYI4OSwe79q2hGTfZKAqdqbIkZbZBxEqjPIlkuzuVhzQYe5fHw5e
         /wok6DCCjyo0KN7OrwNeGW+HC9YdqgMNtYhz6c5eHl/xJb/jhsIKow3B7fN5iZ5iG0+2
         wvFZOYNuSsWBT5L+NQ342JRDLiw4chIWuZ6EWjPGq8wECzjqEIToOakIyR2lzJclCACU
         r9LwaCAcVPpwU3vXuQZQDQEMHGOhasNz3DHJAMLQs35ln5+X2E5XPXSSOxdifNUSVK5M
         dRUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=wv5RSY6TdjgVaw1lwomnDtldTLd/kfymRjFeEpabn+Y=;
        fh=wIbVYO0/UBvf5M3jKgs8L9f91YHDpAVXR86PFJiaxOU=;
        b=Z+vjyohBUmJ54ETprIhYxyjtEQxfvtins+tMRwbdDPS0fWKuYGZ4Q6/I0emBySKFzg
         GXZLw8HORdBtcEHOFeHSrp3neUB3JMZ5RfE7etEWf+T6cA3wAwycmvXzRa9N0gRKM/Ux
         Mt6HRTP/phEry6mGztXzSNJsRaU4oUyWt1Pl4GZEDw7Kf7ugSZaH31/MUoIZXd9CUPrJ
         JduuVjdf4xCWtaIYcGJiUZD7V8V79MnJu+OoK7b37wC0Ozfca5HJYO/mbj0bmBXB5ou8
         RIkXFBWLTYa0I2Zjf3hMT62hyyp9G8QX8k188h1KY0HoUsW7xY+xMx5GqCCIvrDfqr9L
         I9Aw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797598183; x=1798202983; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wv5RSY6TdjgVaw1lwomnDtldTLd/kfymRjFeEpabn+Y=;
        b=pp034pkVK8Dyen1qWmdleDR3sTHyUcW8YUK1XlKJvz3pnm3V3SxsYE9zu8OLdQ5bgF
         PEESHq4+uQp/qzaQOJwu7JHlcfq4GOWJqDv+8F//Pr4CpOjLSevraBkBEk1vicR5U7PJ
         5ALdnMEa6OLvIMrKXj55zVQBfX1UJ4tYn+UESH2lWGoMN504OOE0JK4WFnx6QT0dEPMW
         cpIA+4rYPFHWdzC809PHCNPx0IezjHEStmMex50ZeyjmXSEf9GTO+0qmB+90nsmosrVE
         AClAMbb3GCSeO8Oo54l3DjuOS9fFaPTEZaZ2Fcu57k3L/ZVgpCqXccXmovJbNwVMgRsE
         5t+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598183; x=1798202983;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wv5RSY6TdjgVaw1lwomnDtldTLd/kfymRjFeEpabn+Y=;
        b=QxKzLTk2fEYUgCs4975gm6X/+uPEbzIId2mmRv2DPgW7xPrYNSahGbSjEuiseF1+f6
         TLhq9qgGfANSUeCbMhUmRwGbIkU4gSgGdRXEnnkn9SFURN0ghOoBMeWNRmT8TgDNfBh8
         0VWzc/3BsRqubSwWog9yNGdNBvz01XyrdMMzcOKqjTgQuflL3DC9B+nMIBQ3YWpIu87Q
         GSIxXGZT37gJst3IbkCIllx3qz8djFNgzTKlzgR4Djdqcu/g/wBXxTiWTPWRy7zu9JDZ
         OsR5URIdu+aEGxRqXSq7wFBF4tZtwYPctTnF+lsXLTEftk1ymMG0WLskUCePNdxmSOMI
         zl2A==
X-Forwarded-Encrypted: i=1; AL+hErEIsKqxbmSZKV2kbIgwean+6ORkGpXNAhIx15GWYcLBq8DAc3ocSuLEdTTZOYU+Pn9ZtZD4iAUetwpnGtw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeCx6ODtgdI0oCq0gbf6aPmbzh4Oh0fXSBO+H+oIQDNa8BLKLg
	b/FV1WOBe58gLB4Sfe4eAvrQReVYb2t/rN1URnvW9kLcXz2HQEOtjSQ/G161aAnaIxIiiCBprU+
	+W4SMstzchWM6letzo34p6P1zx49q/w0=
X-Gm-Gg: AZFdTZfKbB9spviQoGrTuOaghGODWonsGnqAIVP0rCWxMcaQuwkzGQ28yCN9lurV5+V
	vG6Rj99S4IooD3YSBMnI5LoPV7ieR2Pow13BLGG7nqYyXg/tlm8li+7qbeh1W9vGNQHqw4OJXgg
	TqB5HEEGmSovTJ4bvyvdANRFP4rDO3l1JVk11arKcbfzB6qjoPmB3iXes2+XbATDeVJXbaM0Bjh
	E4boHK1xj7pIfNIMF4+UGq3Demc11QPhluJRHAjTooK5hx/owPLnZAX/U00Z08zyKtUL5tWSwLH
	rg0ZPtv72BWowT/kj2BbDWLONZ0UARxvIlAG5QCfcRaeG6JIk81n5MUI1SMAC+f6CHiabjKY7VN
	uWj68LYsSsuvU6SzdYcSoOWgbS4KVZribJSajiOsoS9kjq0RJ2jNISLPY6XL6/cr4LdxYt22Cwq
	i1MesXblOoDI9LnJ1LwX+SoArWaozOa/1mmOyyKYWyOru5l66K
X-Received: by 2002:a05:690e:1aa8:b0:679:2d53:618f with SMTP id
 956f58d0204a3-680bd5e67ffmr1603219d50.36.1797598182917; Fri, 18 Dec 2026
 04:49:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-feat-lenovo-wmi-other-fullspeed-v1-1-2eaf4edbcd16@gmail.com>
 <179752762327.969794.12324754289861664185.b4-review@b4> <20261217173152.992378-1-karpenkovladyslav227@gmail.com>
In-Reply-To: <20261217173152.992378-1-karpenkovladyslav227@gmail.com>
From: Punnay Sharma <punnaysharma805@gmail.com>
Date: Fri, 18 Dec 2026 18:19:31 +0530
X-Gm-Features: Aa3M54rUhRrSgaKEoXhPJ_pU87j-sGROE5DxZXZPBlPArDokMx042uuce8GEuns
Message-ID: <CANw-i3mLu6eA-aRGSh7skx8m0Z_-SKxhtw9a=B-6skOrC4Ni5A@mail.gmail.com>
Subject: Re: [PATCH] platform/x86: lenovo-wmi-other: Expose fan full speed via pwm1_enable
To: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
Cc: Rong Zhang <i@rong.moe>, Mark Pearson <mpearson-lenovo@squebb.ca>, 
	"Derek J. Clark" <derekjohn.clark@gmail.com>, Armin Wolf <W_Armin@gmx.de>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Hans de Goede <hansg@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Antheas Kapenekakis <lkml@antheas.dev>, Aditya Dash <mradityadash@gmail.com>, 
	Guenter Roeck <linux@roeck-us.net>, platform-driver-x86@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Vladyslav,

On Thu, Dec 17, 2026 at 05:31:52PM +0000, Vladyslav Karpenko wrote:
> Punnay, my LOQ 16IRH8 exposes both Fan Method and Fan Table Data WMI
> devices (without Fan Test Data), so I can test your series on it as
> well. Once Rong's v2 is out, I can rebase the reworked Full Speed patch
> and send it for you to carry in your series, or post it on top of yours,
> whichever you prefer.

I prefer you send it to me and I'll carry it in my series.

Rong's v2 is out now, so you can go ahead. I'd also recommend using
b4 and setting Rong's v2 as the dependency, so the base commit and
the prerequisite are recorded:

  change-id: afe665eb-lwmi-fan-pwm-b8b14099b062:v2
  base-commit: e3a6a03b2eae1417a60aaf995e16191c47390ac5

I'd be more than happy if you test and review the series as well.

Considering the current cycle timing I'm thinking of posting it after
v7.5-rc1, so there's no rush.

Thanks,
Punnay
