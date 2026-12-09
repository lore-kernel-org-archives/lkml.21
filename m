Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796815585;
	b=nLJ3Tnp7oCJCW1wFT153bZqAUc4fvBYi0aymcrhNqnMdx6dF3mtgMynsyQdvlDDegUE2
	 tFGhX48c9PexknbSS6D3zqwBzSDbB+xiR7cyW9TK3ZV1gkRB0A8nqSub1ewgJxAulyWAb
	 j6gvMPH13XxHDB7y/xQyFBGq9fexUnXLH/gzFnH6vCEraop9ZHmofjvi+k5JKjL6RrUVw
	 NBn3G9evAsyp/hIvjBlL70THH0rqhRJogPbFPL7h4NupEaRTP/z47cPGqmhBCbZj5g0ZD
	 dLy17QZmxWzTqNIEjvaEHPpvAbjyvnqMyXvgJcv1CUeMTKT2f6SKM3B59Dkb/ZEA/Xw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=hFhuL/N4egKIAGAFkNTRkmPf+vIiDvy/voQbbF6n5wY=;
	b=sNPlIc1urFKuFOLddmiSe2a7gmdOYp7v5CwJ0yzvyMaheKEqSi1dG5eTOAukCizu1MZK
	 cVBovaY9GU2vukxNxFpxH3U1LAPQn/lhpjws3Tjt8PTVLKZ/sdmveXHGVAakwwag1Ee9m
	 sH6ouUVE8j03k1MrXA/jT1NcOinOj+8bbTRwcST6JlWVhJHzDYV+wKMFOp13sM8E7jZrE
	 zWEWTJxPX/xVL42liXN/5dtR3ytCXsAAFoCZqqoKS2Lf+nJw/mBEQEd48mEIaaTPsUJu0
	 6s6GI1AzyNyJwULr8y+Az2luAFtCVW/lnDtGmLKlH6V4FC2jgmu7sBDwBM2f+UCUyeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nagashi.ma;
	spf=pass smtp.mailfrom=nagashi.ma;
	dkim=pass header.d=nagashi.ma header.i=@nagashi.ma header.a=rsa-sha256 header.s=ggle-ngsma header.b=YRCjq12e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76E8B606A335
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:26:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76E8B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nagashi.ma
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nagashi.ma
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nagashi.ma header.i=@nagashi.ma header.a=rsa-sha256 header.s=ggle-ngsma header.b=YRCjq12e
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c55435ba668so115658566b.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 03:26:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796815584; cv=none;
        d=google.com; s=arc-20260327;
        b=g6EOz1TUe5cVw29S9W1MPtKxcHIo4yqeQca3Qt8uOui0Q9CeJmItgvAfzKUxxavzlo
         gk8ylp4y0OdFQbAJOT41Vuhgg2gy88ikLXWBVqHXhp0tqXi6PtswzkWBig1hDggr6ajv
         caC7o92LHb95Uy3NlSyiwStBQyE5fI6Lfqg31TXXuHeWnkqTJg0SfiOi15vaPO5OQPyK
         OUYQ14C8E+4cGJd4ipfksNsw/PSkLZYTL0zN8Skz46sAgGY3HiadmexGpT+ZmKFoNEJI
         PCb2IC2foNwXiK6bQKcJb8yQNOBwRERlPE1Cz3P8a6IaNuOJWIXe0XSxzH5XO1s5uFdh
         iUUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=hFhuL/N4egKIAGAFkNTRkmPf+vIiDvy/voQbbF6n5wY=;
        fh=9Cs7sF9WgpJarm+JbAqlHjE7N8W+R4MDzDhikZUuUDM=;
        b=muyYWhwsLy1/MDZYZ39FMEs2BrTMlsGR/ohoWgRnv9ESPPlHTd3fcY7I4lgjP/GPaB
         MgPBeDClJfglL6qZOr31yWQS3jMh3U6VmMWOTpjZnD5ApqXNvxiW0Fw/575ixTRGLWE4
         O9fiTOjVZ/q5D7tA506Z6E/bgmY6ZLuGoC6SBROdXGzqSfGRaUnMf4vXcV0r7tfzERp9
         yVW0YCs87OmeyPkJeaI3lYONm6e4RKXXpNVc3l77nCSJndWjKmBqU/yEjVYBjXZxY79n
         Hg1avWWFotExoNZPlf6WB6Uwtxw3G/XKjbPn+ydlvkp7jUMAdwj9zKVBdbxR39rRynO8
         9iHg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nagashi.ma; s=ggle-ngsma; t=1796815584; x=1797420384; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hFhuL/N4egKIAGAFkNTRkmPf+vIiDvy/voQbbF6n5wY=;
        b=YRCjq12eNmChzVRJDOcHIBEB2px7A7zMwsD221hyBgYUG4YD2U7s0kblWnqX9yfkbG
         0cyk/pqBriLjaC1hC/F2xuyP92MP1IFdy/t7HQnqw0w8TO5KCHhu5RZHWNWTBEedYA6c
         FSAzgasEe73o2koLdHDLNm2DPaHVl1JCDfrjRzw9yVRbAsohn+TXsIBywtZBlfNbmMwg
         Ee/zH/mhb+TLuiKIe1aL9wxu9QzcvIZM/b5ndrUPcs6KE4aAwSwlcgYKJhSZDJggAqS0
         2WlPbjhAks1RhDACm5ZHK/B8t4MC32g2BHe9CIg9eSC1Q8iyV7oIwWkpQ4fKjoi0LqVe
         xSsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815584; x=1797420384;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hFhuL/N4egKIAGAFkNTRkmPf+vIiDvy/voQbbF6n5wY=;
        b=EOqB+Y5hNKQKCBFqUcT9nHLAeqAmtImJGZPaLhbXPkVteQqVsfHKj/DpOQxvjuNB07
         l6NQdXsCjOAjj6S1K3Dl29vZLtTJIHBvxJKDmubG64b/l71giB1U03k2YkPT0uBbXPdH
         sG8JmPm4KKvCqPxgwm429w2YIpgnOG8oNzKsi/MCOO+42sGYAfUJb35a1Nnmb5vPFVJX
         ZQbf+ArOe7xPa0V0ACcgazbTdTaUtjI6wD8p4io3+6jVxOeI0fnAvj8lRuSTHYOP1lJB
         Jw69/rojRHfzcNxe3FTooPo8UArzYP+KZkxrF1yDCHIgnN2FrGbgka8sQVcWjCwCYl0+
         rONw==
X-Forwarded-Encrypted: i=1; AL+hErH34NB9yQ+sK5j96UCJ4+wYQO3/gsrxrRn1wi4fbG+0eojCaoHd7LeFkt6gm75j+r63jF/gH4dm0DE0l3Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVKFRnGNRRbZvr+ishCVX1QlY04W5ZMMB2cy7S4wd8DbTk16p9
	vg9p3XNmG7L7gFgkcD51SAcuHEVkCGsAi3z6gJCYyK4JLbDy5QLKEAZ5A7vr3czI7rsEjtKXz7w
	hw2RxYieS8oJPqcGwMy0sg9pFk3cjUgNE5Kw7sRQyoq84Kx0Eecs5tcXDeo8=
X-Gm-Gg: AZFdTZeAsAbYWSve9vFt6gECO+t9/LgCSHojC+xULKCxxSWRExIiW/bn+u8qh6AOVc6
	6Y7Z1WwtbNCXDlnstUsiVnCcCGaFW3lRCQ2dhpK/Gd8LXwSvuhDaWI4OsT3rVtP2xb6WJqlwm8/
	YxipnAoVqsrCyg3cw5FR6h7ei090+3B0jUpLT4hTl2KSzTjh7xP6hAaMbvw6BfI0QhYPJJPH5Yf
	xuAA8JG67N3xMHwnU4vutqocOGWNk54+z3Ae/m04JbJ2GKzpNp/LPCrpJwI1y/tW0NbMMxnDB5u
	bYdoOSzrpRykFbKJOM6Ddgk8jiqyHmQNnt+L7O02GFa+s/XNl9x8dWDtAZU+6dyzqEudCEx/K5o
	Aaw04nDczSJUKp7C1lb9E23rSJigK2LIPg99A3TAjJ25/fOhIZufeRI14L5vybXd+pnvYr6dOUE
	gNELJ1lmRSZgAnO7keCHB3vJJh5kv+1AlIGvJzTsaQWAizQmcdzh2qtg==
X-Received: by 2002:a17:906:1710:b0:c54:cfb7:892d with SMTP id
 a640c23a62f3a-c55965c3f85mr161029866b.32.1796815583698; Wed, 09 Dec 2026
 03:26:23 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261016-ath10k-series-v1-send-v1-0-c847697b3558@nagashi.ma>
 <20261016-ath10k-series-v1-send-v1-1-c847697b3558@nagashi.ma>
 <CAFEp6-2xY_gM=FRUp3R30TZ-NgT=-eYnyz_BPE0vxEenv+202w@mail.gmail.com>
 <CACB3TCKq--tdL6j+uGR_dxGdy-gHxQhY8p0h6xxqi_4Fd3VEOQ@mail.gmail.com>
 <c45bdcae-63da-4552-9e35-59ec6a71621a@gmail.com> <CAFEp6-36Fc15uDWSR=v+xCMhERbkhggZOBoEFTF7pAcRLz_vFw@mail.gmail.com>
 <CACB3TC+NVYPbNKeOu9aAnRaCUTTon4PAO+kp_QbLqL6qd37aeA@mail.gmail.com>
 <CAFEp6-0AJ3uGn0pR7y7+PLhjf6AMYb2aBvPpq9J3QFRk9XJv1Q@mail.gmail.com>
 <CACB3TCKw=BCtRpJQ6N=moO+qpVu-Zd+J8LfV6S8pX1JiKS5+7w@mail.gmail.com> <20261113205533.3021-1-_@tawheed.cc>
In-Reply-To: <20261113205533.3021-1-_@tawheed.cc>
From: "Nagashima, Shunsuke" <shunsuke@nagashi.ma>
Date: Wed, 9 Dec 2026 20:25:57 +0900
X-Gm-Features: Aa3M54qZ2M9z2-ipzq6hc3yz8rgEuyxaAWA1GMnTfuv5CqjSDDyiSS3N7DsGK4U
Message-ID: <CACB3TCLn+S9G77Vj03KzVw48rrFh77R5fTACaaZGhav+Y-zmDg@mail.gmail.com>
Subject: Re: [PATCH ath-next 1/3] wifi: ath10k: set the PMF peer flag on WCN3990
To: Tawheed Makhdoomi <_@tawheed.cc>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>, "Conn O'Griofa" <connogriofa@gmail.com>, 
	Jeff Johnson <jjohnson@kernel.org>, David Heidelberg <david@ixit.cz>, 
	Fabricio Akio <fabricioakio@gmail.com>, linux-wireless@vger.kernel.org, 
	ath10k@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Tawheed,

On Fri, Nov 13, 2026 at 3:55 PM Tawheed Makhdoomi wrote:
> So on WLAN.HL.3.2.0.c8 the shared hw1.0 file works with mfp-support
> added. I have two of these machines and can test a proposed update of
> that file, and give a Tested-by for it, if that helps it along.

Thank you for the detailed data, and sorry for the late reply. Yes,
please.

Loic's condition for changing the shared file is a test with
WLAN.HL.2.0-01387, the wlanmdsp linux-firmware ships with it [1].
Your WLAN.HL.3.2.0.c8 result supports the change, but does not meet
that condition by itself.

Could you run the remaining steps of the test procedure [2] with the
shared file plus the bit: iperf3 up and down (-R) on the WPA3-SAE AP
with PMF, and on WPA2 (or your non-PMF node); about 10 reconnects to
the WPA3 AP, with the time each one takes; and a check of dmesg for
"firmware crashed". Please use this exact file, so that your
Tested-by covers the one I would send:

  cp firmware-5.bin firmware-5.mfp.bin
  ath10k-fwencoder --modify --timestamp=1539237028 \
      --features=wowlan,mgmt-tx-by-ref,non-bmi,mfp-support \
      firmware-5.mfp.bin

It changes the same byte as your edit (40 00 0c -> 40 10 0c) and
keeps the stock timestamp. md5sum: 7218bcced78fedb354472ea6c6510539.
If your edited file already has this md5sum, it is the same file, and
your earlier numbers count for it too; then only the remaining steps
are needed.

I'll send the update to the ath10k list with your Tested-by once there
is also an 01387 result, or once Jeff and Loic say that is enough.

[1] https://lists.infradead.org/pipermail/ath10k/2026-November/017445.html
[2] https://lists.infradead.org/pipermail/ath10k/2026-November/017446.html

I worked this out with Claude (AI), and AI helped me write the English.

Thanks,
Shunsuke Nagashima
