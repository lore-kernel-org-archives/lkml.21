Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617281;
	b=3uetgw1evGKxxbmwfTDSPfGVN7rVpXPPSDcNoFzTVbqCpOkbLpnG97gDStKZyI/7PHxB
	 HqE32XD3nyoKOcPA/EzuRXZSmq1GOLS0WgTJf+5Pcz8t+p5f0fUMquR8i/Doq4Ei0Cs0f
	 64eFTmzbyF21umfHypQaneM+3ozwcbz+lNYxFdz4brifkNUTVLn3j/AN6TkQYUpivO//R
	 jmXOEdItCZ8EyMRSTXzaejFwrdcTeVqBdtBhlAf7DEUdcpwhTDyI3C7BAU8HGsySHt83k
	 pCyEzFChtCo9SBJJz6LpYrO/OUaenfC3idT7fvvzs59ThadwFr2Bx0u/KRl9occmdUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=warqSowadwnGE6qCdWEKd04+5X2YVxMPIUa+w9lD6rA=;
	b=uNC5pom4tgerlYKBJ8bswgNKxaY2VEicgVB3/gCOd+zP7bmbaPqdnbTzfLPaYm/gjC9e
	 tJxvkW1e0v3EqZ0QoxHyDTI8gYKCM4Arqzc8ft6fPKKMRFYv2bBwTo1hphearXDKxUgtK
	 iGkOWzMjbo319XYjfFkcoD7NXPasLfvyhgjMLZpSizQjs1IWKNX11afDUDuTHnSkzl5x+
	 Wa8u03mMT0GULvOAHknsFSjFWbt7jzNMUSFhRRFKZsiOTvEP+kFLWwfLUlHvKbrGScj+W
	 CCu0v6dz/gX1f1RSsQb8Eg0dLirus+5cPBZmcOXZvvauRtwpupDVJ23+Mn9ha/BFHnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="aC/psXOf";
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF91C606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:08:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF91C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=aC/psXOf
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f04e3bf46dso15654775ad.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:08:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797617280; x=1798222080; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=warqSowadwnGE6qCdWEKd04+5X2YVxMPIUa+w9lD6rA=;
        b=aC/psXOfUV2FrorQzEJ/XqyW2ybWK6+yEpq6u9JHTVn9fSl+eOTSLK33ZBFWMYV4KL
         W0i+hFpNwGKAyjYixcJTUcVe8FpVShrKl+oLDrXtJTlvFlbValK6SodWDu1Zm2eg5mrb
         eqUXqmjWFgjNZrxHfXF3aHjOX6r3CkjTmhhIi1dQ7bSQbluk0U0vUwzRfS0Vwyzhl+Ns
         ef5OEwNfTGh9Fo+JC1w//PjgMtY3Ik03BRr7WOuw+anHA7xRQpNoYAw12a2URR7mRbNe
         nv9QMBlyyqYNwpbk69X9rxjGKTMSRTsPMqlw+tuyUq+hzQ90xtjauI0azRvxqZ8PuY1k
         0iFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617280; x=1798222080;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=warqSowadwnGE6qCdWEKd04+5X2YVxMPIUa+w9lD6rA=;
        b=2IQAQ+jgwQ5YNcdvrfuY5dUpa2vp/5O8J8ZCQGns95Zbk1cTubP9vrrgmo1VyhIcGO
         4OyOQItfqE81LFS2/fgeC5N6crBSu9IlBefgmokItWwDhNbHjuJlpK68IWE+DIblzOVo
         zMUaccs3ZNXGf/HLYH62QJfVSzwW+c7G1a9UizYaFAn2NJhGyHomYhfs2z0vomGJNHg1
         n6D8daNjmeTtr+sQR0Pf2joS/qlLPdN+as5uwxUl0NPqsrm1xtZfp2srelm1iR1zVR/u
         xEDGrE/5psbYcnKzSlZBI+MKffxrAsI8EoNvA3VIQaXcW1tutxyQj+CqM7quS7gTdIc0
         8kCg==
X-Forwarded-Encrypted: i=1; AL+hErHlEft8mhrMN0VlaKSycdQZcZ9Qz58m6SPC5dXR88q6RzUTGOp/3zOMa2XRvRGfbFHbBxW58UHAgBbCAxQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHG/W4En2HGilhSKAD1wO2yoRb4o94G9y6EJBhNMM7kZVEvfHhw
	/iPRUWYBE+eSx7/cK6emlWPFe5XOitVq7ThAqfsvpnWK3OaxvwkZObo1xqdyNJfl0RI=
X-Gm-Gg: AZFdTZeRcR1akVxbhW1sYk/rzblVPeEQ/THy56SYiKGejaUj0QPPtoMQHj2E86123We
	XgJGDb4XgyzjqKNRx8WkPBaO4WxStLKBoaIdHe+D0ktDaGJ2wpaFyBuOnPMM6DiBG68vXQsJUet
	oHG5VfWO4pdtfHvEY4bEjEdn0tbCTQWS74/VSAn1cRSBKof3pNVGI0CUH253x7lEsjoUbnjBPgT
	/4OFoed/oQuAHtau5Zen9BaTKURDLM3vfGG20T8bNq9qU/82m3iumEO/gi8dylNHP+DQf7Ogefk
	o/TeV84WL4wpuKKuva5dDQcnsbxAhoGwbLsue9ls9T4O95Fom9Os/hkVNgT3p0Q2/LvRaxMBQge
	JhXNKzkfe8KDSpNRgsd7mAtgt+/oVYTsejpwuViIPWlLu8vooakIIp9sNyhx72tKgNZ+y8TxrUq
	m2JUFdfasqJbxzf9Jel4KOTNUQeqfXtzlczheHaeEfojENd7Lie8rc8UVcxq3h6sk+3v+SY+V+j
	ZM1Wc/fV7/0WYPuRUT3d8LVtyqJKiJuqcmQlqS4K53WyuUwopfp6Rh8S5gC2O3QyQ0xAK9dzMJq
	A46Xb3IKUMJpicfxY/kgSZJDTx+Sk78CskO4pJTS32kxmP4=
X-Received: by 2002:a17:902:f64b:b0:2ef:f0cc:17ce with SMTP id d9443c01a7336-2f548b6e5a2mr64579865ad.11.1797617280181;
        Fri, 18 Dec 2026 10:08:00 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f509ba0d91sm104056585ad.53.2026.12.18.10.07.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:07:59 -0800 (PST)
From: Kevin Hilman (TI) <khilman@baylibre.com>
To: Nishanth Menon <nm@ti.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Santosh Shilimkar <ssantosh@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-omap@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] soc: ti: pm33xx: Fix nvmem reference leak on every suspend
In-Reply-To: <20261217204730.iw4clkc47tqdfdox@unsent>
References: <rc-300c-20261202-vc-291-a46a1ec08f4f@gmail.com>
	<7h1p7flut4.fsf@baylibre.com> <20261217204730.iw4clkc47tqdfdox@unsent>
Date: Fri, 18 Dec 2026 10:07:59 -0800
Message-ID: <7h8q1mjwcg.fsf@baylibre.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Thu, 17 Dec 2026, Nishanth Menon <nm@ti.com> wrote:
> On 08:45-20261217, Kevin Hilman wrote:
>> @Nishanth.  This file touches pm33xx.c which is under drivers/soc and
>> maintained by you, but is really about the legacy devices.  Should I
>> update MAINTAINERS to add this file (and wkup_m3) in this dir to be
>> under the OMAP2+ entry?
>
> Kevin,
>
> that will be a good idea.

Thanks, MAINTAINERS patches sent:

https://lore.kernel.org/r/20261218-omap-maintainers-v1-0-a422a3e440cc@baylibre.com

An Acked-by there would be appreciated.  With that, I can take this patch
via the OMAP tree of the soc maintainers don't queue it up.

Kevin
