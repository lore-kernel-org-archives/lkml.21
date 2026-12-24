Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798099357;
	b=3NW2cA7+kiKkKtwkK52p848Lqq77Tf5bUpYhwjyAgzRfApC/V0oZJZHH5SLfLaTtX0Lf
	 5y5X656agY4Mm/FYf+xefZH1jO1y1//JmB/wQNRuy78k0lalKK9VX8NcSDMPlHiFVJxdy
	 HPym2iN1QUug0ZoMFZWZkmoGDZAhmNriXkrBhljoLWleaEz4kdhRUpw5/9xtehBg/xzNA
	 9ukhyu+EBo0Z7OqSlwAjsunUqR3gQ4MdZ2PHrfv6sltY5c7X30SmtoIZPGQDk9OwI2sDh
	 k/m8cBmkdnoQ9AG3s0T2YFfBFoBW7egt+hrpfYsOZAfZJzfbiwTw8+d5cHDglCQ6Bug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=yeD1ya4jhxJtluyMZJOjqW2E7MslxPb1uBJmt6Dboks=;
	b=fxCmu2wSNGE6dLxE3l9J9N87y62dXD9Gby+0tdlNBhNecU8qUe3JiPai1xClk8e/69rw
	 qmKxxW/ZIFCAekJdDUm7eqZkrTZmQtbsqVh29vA7DtjfGlnBPalDU6qj7DciPwoNcMepF
	 0iJ5NhgSyg0MUVriLDCIn7Ji6ARpthnwxfT6TRPvWCzLcG9fhgQqUGlXNz+19zYlGsWQu
	 pSIuQU94a8OINyIu463M6DtsvbocdOEPXVlp7/Xd/tiaDInWMChx9oljYK+QyNctQe/8/
	 MtiqAe4+wJL1iumQe4JBK8n1Uh7UiERuJ4o3RbuarVn1XQqAhY4au8tb2lScKfzqo5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fTAMHA21;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A490606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:02:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A490606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fTAMHA21
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b87040a20bso340896a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 00:02:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798099356; cv=none;
        d=google.com; s=arc-20260327;
        b=qClT5hBI9dqdhnIKRGfI/aF0391X9kxG+3bV26liQDHbYelex4cTcKGyWRLiH5fyT8
         HjwS4A/kzK3EJJPksgC/j28B3LY1kRH/H6Y6wwF3qYMiqmat4ZarU8j0l1YO3RovoZYB
         wUcbMFbXR1dXYYnSx8kQYqhhwEPgBkrTJS/x3FRvuN0VzeisJbWJYvuBKS1AyekE+4JA
         t9KtTHKNAncIJ74flMXKef69uUKbFGRJarjQVekxGn/Gl0tgh0AtXJpO+SZyccd1khrv
         iScSEy7ejg7ec+5ydHZz7MJKAr3WWXnT2FW4a0yRybPWBFYvSbWk7+vdDrKnp48a6xUE
         l2bw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=yeD1ya4jhxJtluyMZJOjqW2E7MslxPb1uBJmt6Dboks=;
        fh=JzPYS47nQ+q8YGbcQx9JkR1k/mqa8dhz0K91cCvMRZ0=;
        b=eRKNuDeBFJWGqZcJjmDCFb92mkHm8V48BquOQUeCC3aDCXQ5TOMyUczFgZQsaW4zGQ
         k927eu0bS8CdnHvmqTAVbfmHF5vH9rrCdt5DOU4FTEcPJ4UoZtcfzBj59eiya94MQiLe
         slabellIneqLr8IzB52XRy+3LHRjoFAoC2SfPosVKiOn34sBeGLj0crg8GLHNBwRE1qB
         YYw/Nw+GTB9OCfVOAmiuZ+z4Mh6wMNgVgqsb9L8Do47nVXmShOn4+4Q7quUpyu0R8wnG
         Z++dFLlH6TaO3DLQw61yjav0DoqWsb5+ZQNgdKQXg40EcPLrKk1LnhS8bYRXAZdB1Jd3
         D+Fg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798099356; x=1798704156; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yeD1ya4jhxJtluyMZJOjqW2E7MslxPb1uBJmt6Dboks=;
        b=fTAMHA21CV2KkvZY746wDQ3eiAboqGmLcIvxop0gyjLQVSY1PFtBriObKkZHez1+dQ
         A7x27ftbwhRXwOjOCPJuAToTjlhLf58WZTcBmuZqdCjka7MGPE2hrIDMdiS1e/YBvWqd
         4OYiXHCPRgPhIrmAdQgRyp3gO0nrusH+xk8v6hvcDacB/gG2z6Oevn8br/ow3mRRSQGS
         rU3jWiRE4gNKmz+IU0HMoZl3oCIhQN3RUzyI3ciRSurlp4eFzQ11VOTeaN6t1CiNdoxC
         ohOP7roVpvzBdrPNtLsW0z7tpbt5H70D6F2wR+d8yF1xymQun7suWubp0AbndvuXCsm3
         NCmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798099356; x=1798704156;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yeD1ya4jhxJtluyMZJOjqW2E7MslxPb1uBJmt6Dboks=;
        b=ei790ceWM2+hcYfNL9n28pZORciNvU4u9yqj+U6B45Fi9jTjCDe+ILfgHZCBqTvbKS
         vV+iocd79Cyf/lhVSaENbOmXGNpsv/pXk4IzhwneyrGy+IWBtMSiLWyRjYB/gtFFGFs7
         7u+1BJFW5W7OI1ZMthjGuOCAj1DMhACEx3bLm1jNjG1eogG94l77mHapkJe9US/hCK6M
         NPEbvem4NEL934xolhRGHGc27zWNj3dbxbbyxBDsGDUeMZED1aOejXuBctMy+ZT6NRaj
         xrJiPmGEaeykc+YsnDvLEkTZ7ElnpKSDzX9C9S0rQ4vN9UTckbkY3vehsm9XmHcLrWja
         ONyg==
X-Forwarded-Encrypted: i=1; AL+hErEbhfoBCGZCy+2z7/LYOO12062bpwxXEm/7aRmdFQmeLctiY+ubp/CiB3AY1OfubTcnaz4x7jFyNV3vhrU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3tIWBJHVNAU0W5Qjco7q7H8Ji1j3Voul+phtB61B1eyKUW6A2
	yFSLdFyIs4hI520ADyAZ3IL9A7fW3tX+hJbYK9tzJwgecux8Bguzor+A30vHRojD4k4MHIw120u
	IGbGiUaay2GAqxWjznw0I0w7aSoaETM1yQ81hNf4=
X-Gm-Gg: AZFdTZeBiWluzWbyKPLR0633O2IqXYOPouFHV7cMOKgKDhhMvtoGWcCSsBnQIIOam2i
	WnvxycWx7ADVOBROrn+cKSqEjli7IxhP5D+QZXE4hew1ttv2ugOpGx49wyEjRfFNKbcQ/YQbKn9
	funQrHiOCVRhfKO+PiJUhSgzB6xiwQUfEww634BTeBQwi/7zuPA6x96NtDxbf14D223fK49nSzG
	Er3lmddg3H95O2T0fOo9B80JptvGHfVcvvmeVOdJUNCHqpc0IAL312pdu2BnHxree2mUq+5n8gL
	CV9e4sOa1+Ihp7gF8j1c4qRKH3zcslmcdTwGWqIbrLgcmYxeytsQL33OSo/0vwX0qMMmBqkbUf0
	2w5KgWd4kcyMg8oOGWjC0dhax9lz3GZZgHhKdX166+6x14Qz+IvBbYeTLDiOtvEWLytoX5lNteD
	XQTt04C04AGlsQ1oJL
X-Received: by 2002:a05:6402:c4c1:20b0:6b7:c8fb:53cc with SMTP id
 4fb4d7f45d1cf-6d2fcc6013bmr5091221a12.1.1798099355142; Thu, 24 Dec 2026
 00:02:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
 <20261204-dcphy-rx-v1-v9-8-fad1cfe7f536@gmail.com> <ayv7V6zJ4fMbToWq@debian>
 <CAPwA33+ejvFMgDmzwk3+4hZELTry6SxqTePT=4GWQeYn_if15g@mail.gmail.com> <ayzJz1ROTuDeNhDG@debian>
In-Reply-To: <ayzJz1ROTuDeNhDG@debian>
From: =?UTF-8?B?5qWK5pm65oiQ?= <jason98166@gmail.com>
Date: Thu, 24 Dec 2026 16:02:23 +0800
X-Gm-Features: Aa3M54qf-7lb1QlVXuVi7hrnysQ4vXGM0NMh9vdmAvZ3plYk-4YBXp0x4ag33Do
Message-ID: <CAPwA33Lvf=1S_5r6J0fa5XBi6oZDsbcxmUd8REcJnMk_2Wt12w@mail.gmail.com>
Subject: Re: [PATCH v9 08/10] phy: rockchip-samsung-dcphy: Support the new
 phy-type and direction binding
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Guochun Huang <hero.huang@rock-chips.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Michael Riesch <michael.riesch@collabora.com>, 
	Sebastian Reichel <sebastian.reichel@collabora.com>, 
	"Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, Quentin Schulz <quentin.schulz@cherry.de>, 
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Mani,

On Thu, Dec 24, 2026 at 01:00:44PM +0530, Manivannan Sadhasivam wrote:
> 'legacy' doesn't give context about 'legacy DT'. So use 'legacy_dt_phy_type'
> maybe?

But the flag is only set when the legacy cell does not match phy-type.
The existing DTs with the legacy cell PHY_TYPE_DPHY do not set it, so
"mismatch" seems worth keeping?

Thanks,
Jason
