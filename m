Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796909283;
	b=2ryegunaf4FGH++rLzmOZx4NFbNCtaPaPuYEHWumw3Dn3kgLwYHvUqcOsdCPoIuci2dU
	 TIk210M3nCeMAnoCKFIn6QB6oP3fTtm3JwkcSF6lM35M0b3vEFqFTE34BurpV/YV7hTK1
	 RuQSeoJrUkN25ih4cgvOqZHSGt7lNDPBFQHk8aTtLkeJ0svAnrNtWXHgpJb+QlRHo9+eU
	 ucelajN0YeBlyxwENO+Z4jAoqOGCGEvT0QveIM0MgdB+vyiJENIESfdXXYSDQnWgI5IXf
	 F6y47tlHN52qoxrYc1rO/hmHWfqIYS/0c+n7JCFK/rUWe+VUJD3TPisLfs2UvmpCGng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=c0Nw6+LvbKjXBNO4lW2JtzMqDJI1dkkk3C0mTkz1rwc=;
	b=Uvi5KR9Qb3LR5jN2OdV+zgr8vVbJKC8WvoSw7nje3BUoHxftnEZcfFI/Z4MZsh6BK/yP
	 TSnZ+8S9SLCcOJFsyCemrIEp6fH9+RmVCd9yRU7jQk+2rVwvAfQtz9T27xCtktPCHsXix
	 Hjvm2PMfPid82Qaay+e/mPQGVIPT0YLLfIc5doSR3XaZYRr//E/G3jzlj64qELUGJ/cSr
	 08k1YKRQ7qc4vwtvNd/9wGNiVtMVl1ILVGvQcVzqNBH3Get1FcbZzCZY9+eY4E+QMZBRF
	 fH2p9mRBrGBfeWDKb7uV/riaxwM1JMmjUNr4Ieq84VhOzA1GmbrYF9bWkzqBaroWRIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JYAdpMoG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2D76606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2D76606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JYAdpMoG
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3aff2ab0808so19573271fa.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:28:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796909281; cv=none;
        d=google.com; s=arc-20260327;
        b=WxZxGDRoCrwOzi1N+ehvYJMYzecFkDU+yWhpov7C+zbsQ84bkm2h8Vhp+8qJZxwI8P
         CF6Qc55xhPPAQk3x7NKrqIY03BSTSRLX1MTToSzd5YKO3pFgw9vfC3ib13yoCrdGUpYJ
         I/uNFWWBWcXpyLN7P8lV3aeW4ZiAxFr8WHnY9gFysm6Hr50+orSiD+9Ixhw0VAfewfF6
         fG+rcot0EzDE+aSy0M5xA+jP01SVR+MU6YxpbhyCCNhAha57VSOqeTvN9ccPzW07YLhY
         3M/l/nUZU9ty6F1NusIeDyHodyAuYFaESXoNMn5LJuh5NwGo7bswQr5Ct/NSw+clEe3V
         KoBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=c0Nw6+LvbKjXBNO4lW2JtzMqDJI1dkkk3C0mTkz1rwc=;
        fh=GdGdX/ZBI1KaWtzK1VOIxniscLeHPiu3DaRGDUuDSBQ=;
        b=dJG0AvTQ6SwOfIhxwOPtDv6MV4C4GoeKsXItACB8TndfqSJ+/dHZCS8qJ1osszMEDZ
         82YbO5NjyvzhGx00Ihw5DSZQdYnJIuZV3y+2k9PQ3amuXn9NiDFQkUbPbG4dSwZvmhzw
         nAuP/j5QQ36IA2wLG6UT67UqxLVrG46xVyuBiJq53rDzliK4Sel66HOHhW+UeINf2s8D
         TXBcOM+PBVWr2Gdillchp35ML2wGEMRos/NS4mHAkpZiIVccBqXCEovu+SIyHrMFkQ7u
         quh8uMzGx8bvAiDeHMEILI0yqx1lshFk8bFnE+oSU+grPAouqTB5/JzCsbOyAl8LZBYq
         tSkg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796909281; x=1797514081; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c0Nw6+LvbKjXBNO4lW2JtzMqDJI1dkkk3C0mTkz1rwc=;
        b=JYAdpMoGkDE5vl37fKqWJJNrZD6W+UOZPqO9CS4iaPk+7ukIYqmmdTIdRnRSG0EtM7
         MjKZEbykE3WYQm74l8D6iFJBEifB1JJD5259atFM0FxosBA6tU6S8xT5TwWjnYdpRg2B
         jL2s2aNRbbW+pduu3yaMRSkEwQdEva/w4WkI4WjMlCXMUdeZ5/x3O++kFOa/Epo3wCdD
         R3nMFneT0N3g+Qt81kqFlkp9KgCSckIBhbKYsbYYXGU+FuX1CJs/X9xj7VObkRdGimzZ
         7nLDjbDnVHdwAdsFLpHZBZyE/k/9LDJawL1TSZ5F5bpGmW3p+K6S/9xu3Gumm8sQgXk3
         NXWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796909281; x=1797514081;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c0Nw6+LvbKjXBNO4lW2JtzMqDJI1dkkk3C0mTkz1rwc=;
        b=d834E6AZQASLTt/UbWkYrbgh+N1qyrZH6JuGw2LJoY8SyDJ9OIqXloZ9BEYxgc/QOL
         AEbtc+dkwUgvuzqJ7XxkHRPlOA0vVbDGDYztZsWakK8vEc1qqwjwFn2b6pmQU625MXAY
         3VYg5FwXmlsKOAcB9evjlFrrnQ1uXO8vDE792LilmTb87hJUO4CYnwqnAcAOz9JxxNlG
         9EUB7VdyL8sze9rY12/KFAkEhj9iloZoYbmC3HLlnJu66zf+dUYm6mkDEGiU2MXkVzZ0
         vYQK96qcrSFWdKASXu5935u3igQAnQnpfrxVKWgCNw4juS8+16PxqmCysOQIQdX4VxlJ
         OJfg==
X-Forwarded-Encrypted: i=1; AL+hErH34uTTt5jjKVEIinoE9km7l/0mz9E6lj+NX9ViTqk1y/lX7h5LcQ/9C5sQHpAQ7XpwtWMZvElSd6CXE2A=@vger.kernel.org
X-Gm-Message-State: AB4q+uENOXE84m8dmqH5E4MadL5yTGrOtVt52g11pTBx0dFxT2fRbIp6
	Hi1su3na8B3j3Ws3IRYxkOuPw3DnhCRclmf6Tg1oRRahZ8R4nAX4fVZgGj9YthGPDsdQIwztOHg
	iEJcME2C07jwlgFoMhUQiyzZCW/XfeDk=
X-Gm-Gg: AZFdTZftwulqmFHjPFUHFHn0xu9ULcLCzmfFRm3X1FYD4CadPsuv82MxrQrZVdXBUli
	DTXhPNwqf1fy15OrFJhwUyp9pPKGMwWOdTvneokbiSKvQwWOiZNjzFupsH42wb6lKrnGgzwlzLc
	Gmconi9VxKUo7UGFYKz1KoXHZa7J3SsDgfmU9QzVYoYQ6JlMuWVcxug70oYzz6Cn/wESN2xWDNj
	B6KowhNSPMKR30TbiMKb2LJn+Y6VYFaVIUEybngd45YxSL5NjmRYBfSrAJ4io+9GTgSZiHeOmHr
	TNACD3Kfrdxw602cS5AuCltZyW9kZIqTtequ5Dvgz/v1endVxMmMH/UHYpk+56v+oicoLp1AU+k
	ToIbOzCLIP3gjj7NvDhngfuYzbM8HquMY9ncAEbrObd3j764MSeoELJ0BCZw6Z4VjJvWNJB4qet
	Akw/w82zaQK4l+4mlHBB3gidVlxJicg2bAtMzMVX6I1MeCoe0=
X-Received: by 2002:a05:651c:3259:b0:3b0:10d3:25f9 with SMTP id
 38308e7fff4ca-3b0447b4f56mr13876591fa.26.1796909280905; Thu, 10 Dec 2026
 05:28:00 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260311194531.70441-1-festevam@gmail.com> <177344689795.3706356.13043407533958417879.robh@kernel.org>
 <CAOMZO5BdxG2_raZ--ZrrTn=_i2HKTM=pCB0hWi4+CBRno3DGtw@mail.gmail.com> <avu_tZSgwxgnLvla@google.com>
In-Reply-To: <avu_tZSgwxgnLvla@google.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Thu, 10 Dec 2026 10:27:49 -0300
X-Gm-Features: Aa3M54qw_89o6iJiIyylvAb37q5vad4R-byfSkuKK6TsGntWXNdc2O2E7yF8ei0
Message-ID: <CAOMZO5Dy+hdO2t8J15j2mWKxjA_1tmNn5MtqQ1df9hFWw4TCnQ@mail.gmail.com>
Subject: Re: [PATCH] dt-bindings: net: wireless: marvell,sd8787: Relax length constraints
To: Brian Norris <briannorris@chromium.org>, "Rob Herring (Arm)" <robh@kernel.org>
Cc: conor+dt@kernel.org, linux-wireless@vger.kernel.org, 
	devicetree@vger.kernel.org, johannes@sipsolutions.net, krzk+dt@kernel.org, 
	kvalo@kernel.org, linux-kernel@vger.kernel.org, Frank.Li@nxp.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 16, 2026 at 11:45=E2=80=AFPM Brian Norris <briannorris@chromium=
.org> wrote:

> This must have hit my spam filter.
>
> And it looks like Johannes has this set to be filtered out ("not a local
> patch"):
>
> https://patchwork.kernel.org/project/linux-wireless/patch/20260311194531.=
70441-1-festevam@gmail.com/
>
> Anyway:
>
> Acked-by: Brian Norris <briannorris@chromium.org>

Rob, can you apply it? It has been 8 months.
