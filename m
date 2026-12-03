Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312560;
	b=nMczzidasOKa9L0QxL2KqOiU2tiBuCG334uMiLF05+zRo3wR6Y/hO6PmRCIp5MXDy5LA
	 E7lUi+C/Fnv7hUrovKdb8xY5TgVcDaTVE3jv15rHxfG7GtumljmrzeSzAMPrXNCDVnvuz
	 6Cqx3YZxvR2J405ukhuvSQ4qMmEMlOjk62xiIw3S8gj3AOettRPfKO9B+LWcIndHZhHVX
	 rriVNJMRGWQAaz1hIb5oJJEhDkvy0rnVQGzwBN3zrTFoGUf9RzVqU236AiOqlaH51QvML
	 AxVsS8WpnVx9fgf6dygq8JTIUJKPL6VzQppzrV5GA+tZkp8Z9BREJrhI9S/dGLt1Ngw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=qlSYtnMFXbVz3ORnP9+L5lBwMobQDUSpwK+6V9K7pc4=;
	b=GS7u4qSFYE+jrVSlx/Vo9wxLcHK7Sm12Kt5XlvBpWVE9EPkjJrsJ2Eo0e4Udh0Ir2r1e
	 cOEb0aIW31kLhctBm93rKZhBYO4DqOkQzuIFziEg/bQDTxSuPohAo7bdVoJWYJNeVCfO9
	 FnWjUu1PX1J3WXEw0q6mwWD15UtoygRnKAj/vmV8pydDagz3N7KacJe2fJEc5FiLbXafl
	 G7zRnisPoik9rxbxKAAPZlYyC7YFHSmDPGDhuf/F1Shb9xEHelYESZ6A1FhY7x4kYyxA8
	 /4848NRx5khTyZ1EIqw4yl/WjHXelkRLBGIPY+olneJjLI+fD+rd4WYEKUxy3Z1DDOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ePMnGAXb;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE8C9606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:42:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE8C9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ePMnGAXb
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so136699565e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 07:42:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796312558; x=1796917358; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qlSYtnMFXbVz3ORnP9+L5lBwMobQDUSpwK+6V9K7pc4=;
        b=ePMnGAXbpvAHsJubyN2tUCYQMiB/vlTTD1+1Q5n1YkUdV12QFgIG2u8FyFZQ88m61/
         fe1O6fiteY5qijlIXS6235LzFaNpMlrY0DsW8fGUQxntGxF1Prx+SjekMHV5cd9Lnnlh
         3RrJBk+9bBxQId+5pzPOMlSkgWss14SLGoOysCc8NlLEf16yu3BP+70e/UK3EHTUe8WY
         UsIJsBfvJp8M1wfRhhZXWWrdv1e++AlpNUywSEzBxmmgXDSX2B31tcSgMqOssaBM9/0J
         bMApHT2Uw8sIUjOehBJKafDZ953hNj/Ru/wRduBCAt5bfAgMLrVPGyHhSjbs0v/Ls1KD
         JP1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796312558; x=1796917358;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qlSYtnMFXbVz3ORnP9+L5lBwMobQDUSpwK+6V9K7pc4=;
        b=gDFlY2PkGoBhVT4vMqEu78o/rsRHqfdTvNUmELnXUaPJnP16uqroTcaliQF40e0jWT
         lbQ453KTZChY9cPZihEL3pTDuLuVz2G3EY6O/G5boZADdmemvNHh82uR7x7O4qXF6Hqh
         vewWJmNMK6w2/c797TO/OjUTHkHo0y9aubtJ1SIA7gqRQ9yOGDXvFgSTyDpNrsEslTie
         OlApzui5LAYosZSAVEyfxV7bZ7l5wEaBuioTrI7KckVAg50O4dPcUa+CWO4FuPxi3m3u
         KsxZ2p/RLpeCevKDyI1dCfbSbmo/eXonWejgpJQJuVb02lYlIZBAHPxuIWCVEYC0udAv
         H4EA==
X-Forwarded-Encrypted: i=1; AL+hErGr2U4O9aJz73WwN38XQspz4U0AiZ3r0zmilgbLBZ/vxhtUqGGJyDPi7PtFR5fojSwz/RKMGw3XFo9mUl8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9CeUwgRj2D4ZVybwUCkghRL7N2C9qonHDuRXd5JfTZrrwd7emO
	wKND8BVfpoT2C/JGpMYiWoiezZL39iDg2R4tzJFJRxaxN3COouJvYMm9+VW8YoOh6yY=
X-Gm-Gg: AZFdTZfxalw9jNZ0Ni4z6emTNntHsaVen2gN+cspvLmJ7/mu+IFx30zT9amDvLV8cvT
	6RpfCUJISSMuuzRiu5NOH6hwMwU3Q1Vc01JeS8iUUa4BA+zkQZf7dCyKSVhcIl8xprbaJt3oMou
	rHMdkDWtLs/+LiGh8MhGroH64hFuHUUlBw3o+Z48eM5q+IB2JtvY3E0A4Q5b8cIcXPp5D8iQmZG
	WZgeAmWMrHWCNAHLFdU9pXKKkcuIy8XReEYn/jNtMpbaDPnfJz+O9kcHRK9lKvq/mg0ITGzOFp/
	u3535DCg3UlENk9zZ8ZzoP4YBYqiDIK189BtCcut5nXzt5kk2lYIG8c5MXUEnl2UCUz7FdnMbmj
	vWhGbZMmHtklacNnB+b/UZpWSDJWvmieCj3PiV5Osgu+pnBoQvizDOE25lA1StZ0Xs5FYMqPxK1
	/S/U8rp//eIPs7hkmJQ8Mtt9dBBFE3qnnQ08EIKJDUfEV9ar3y3CxFoC+Tb186JQqlPkYEN0MY0
	IVU/sCZRp/i7lULrNnAgyOrhy2xUsJER4dW+haoNLijDmYNal9Y66c6i+HAhLWwCipue5x2ENu4
	WSthUsKKo0Scr+FofbB5IHa5cliaVv6o+C4VZU1r8a8LCmkAog==
X-Received: by 2002:a05:600c:5307:b0:4a7:9025:5c3b with SMTP id 5b1f17b1804b1-4bb88921468mr836466035e9.19.1796312558324;
        Thu, 03 Dec 2026 07:42:38 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm81403225f8f.56.2026.12.03.07.42.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:42:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] clk: npcm7xx: Mark the dividers read-only
From: Jerome Brunet <jbrunet@baylibre.com>
To: Tomer Maimon <tmaimon77@gmail.com>
Cc: "William A. Kennington III" <william@wkennington.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Avi Fishman <avifishman70@gmail.com>, Tali Perry <tali.perry1@gmail.com>, 
 Patrick Venture <venture@google.com>, Nancy Yuen <yuenn@google.com>, 
 Benjamin Fair <benjaminfair@google.com>, linux-clk@vger.kernel.org, 
 openbmc@lists.ozlabs.org, linux-kernel@vger.kernel.org
In-Reply-To: <CAP6Zq1iMg4H6+dWg2OXZ-8XXxOT9V_2tpsu089yPpouVeFqWwA@mail.gmail.com>
References: <20261130090802.714600-1-william@wkennington.com>
 <179603344431.3767986.8615044740354238245.b4-reply@b4>
 <20261130214633.4152707-1-william@wkennington.com>
 <CAP6Zq1iMg4H6+dWg2OXZ-8XXxOT9V_2tpsu089yPpouVeFqWwA@mail.gmail.com>
Date: Thu, 03 Dec 2026 16:42:36 +0100
Message-Id: <179631255656.3767986.10531041529023754732.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1149; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=vTLjW+JymY8c74ZJcKSVDIAtCxJUA5RHnYnucIXVp0g=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmCvW/e3lh7v7Jba+0W5VWVk4SfzPhp1fUxpOTlK0Zhy
 7pXWvZGHaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZjIin2MDI/EuMJ3p/gvkPJr
 FanddKvAY433pgN7/C7/9ec2NNkaIc7IcK7vfn1I0tLVdl2Htsfd1RG1nim2PTrxr9ijRS8aT2n
 OZAQA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-03 11:54:37+02:00, Tomer Maimon wrote:
> Hi Jerome and William.
> 
> 
> On Mon, 30 Nov 2026 at 23:46, William A. Kennington III
> <william@wkennington.com> wrote:
> 
> > On Mon, Nov 30, 2026 at 11:10:44AM +0100, Jerome Brunet wrote:
> >
> > My bad, we have been carrying this a while and when I first glanced at it
> > I thought it would be a good idea to just send as-is. You are right, I
> > don't see a good reason to keep it.
> >
> > Unless Tomer knows of a hardware constraint I missed, let's drop this
> > patch. Thanks for the review.
> >
> > William
> 
> This is a platform design decision, not a hardware limitation.
> On NPCM7xx, BootBlock is intended to own clock configuration,
> including the SPI clocks that feed the FIU.
> BootBlock selects rates that meet the board and flash requirements,
> and Linux reads and uses those rates without reprogramming the
> dividers.

Are you sure it applies to *ALL* the clocks in this series ?

I mean AHB I understand but SD, EMMC, SPI or even GFX are all stuff
that tend to change rate at runtime. That is not ever needed on your platform ?

-- 
Jerome

