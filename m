Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796892937;
	b=rJfvLz7nqixaGAm6PHUwk7CCHnqab2EdgIeL4j3Heu1mfF7Xdn8saOA2TNoe1b175AuN
	 +E/8LGgDfazgZqrDgtTewLBRup0JNn9Rfl5DYRbCnDnMsJsETth9SCqpqJHkWYCLYdHEI
	 p9AG9SR6oPP+/Dqie6p4XjFRKPQsdScV7W42o/KOoABgISzNRGo7O7S2RVtb3/oJuAvpZ
	 BZWQDqDo+6zXwI1Z1h0QhE356cgn+lhotB6wT1TV3eFWwgaNe/d0Ngq6jcH5pxEW/Qmy1
	 Dl/ugudPhczI6cOQNzXrvbIsKkLg9EmHd/GbkRTTy+bCfMMA881O6L+8NGi7DizvdHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=zFVorOji8RLB6rNBHYWUvZADN59ceO8CDwUyickXtzo=;
	b=Y0uTQ0SQk/QLTvEnl4cK97eRFpaxrFsLJE2FXXyiPC1apZYsUFY0z59uITLTYPYMD4Xf
	 1RELvFkma7uLJkBMfq/N8iPkWTH8O0ggESims3cI/dRH1TuMDrqcRtvDhnSPXU+BAnKa7
	 Uzy0sN7e7gMTILSOsl5DK4XTtSibh8Rl1qnrZnKotBIvkq2wWc7JdU0wdQ6PRfnSHFdZG
	 SeaeXSbpUe7HDPAFZ/hL7FoPIaDq73Mf+TkrMuAG9YvidOw4m6lklirXGraA7op14VoTT
	 M8VbGmHgV/T5BNQGBWoEjWuT8hxv2QC43vskXvu/jRMvG0yDGrK8HdhoAfU0dEfT40g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=thingy.jp;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=thingy.jp header.i=@thingy.jp header.a=rsa-sha256 header.s=google header.b=UqJsm441;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F09F606A685
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:55:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F09F606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thingy.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=thingy.jp header.i=@thingy.jp header.a=rsa-sha256 header.s=google header.b=UqJsm441
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-15ea896ddc8so510730c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:55:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796892936; cv=none;
        d=google.com; s=arc-20260327;
        b=DMR1yzI1Z83/++m0uNArjh3Iyrmart+uEE3wlpfD+c2HihACXW/SB2hf5AwCoOn07q
         3E1WpLIgEJoOeUxerEQUOnwPwLq/J0FPsd1zV4qMmkasbh8FTFtur6HvXLotWGsF9paf
         9JlH8pCeHT1N+39g9BSzpA7xIsCUs/YEJBm7IsmfP/qg/qeSIqoQcwe60fv+Ze1+Ohkh
         gaRo0bEf8LvtUL2NYxwlvTGLzyiYL6av4beBkvqerAposk/MhUJTR1qSzE3HUibbySLW
         P52oF1w51oj3sTI+J5/JpIZLIImwCzd66E8W6XMNz8XmS/7q+qHgPQAAIPLwlpVpI81K
         49kQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=zFVorOji8RLB6rNBHYWUvZADN59ceO8CDwUyickXtzo=;
        fh=gAU+i8RpRV9Y/uojmsQM2F4cZ2J3wXiQXBL+8XvN6UY=;
        b=NNUHtgrGOOD8Uurgw9uqLdPuCQBlWq7IMB5Sc+2dWo5pODa5+0uSOmKlghBADVXJy+
         zEUuyX6g5fMn5czfqu0GbezVAt2hWUXtmTWiV9fOdW1Vza5ht+x4V/BnhMLs5TdKt6SB
         wTs4wiNNJn6ciVgw1d1zL45zISM5h6cM8yLy/A6avXjvE2yamzlgY/4yi23FDFBT4Yie
         RJ/tMLrAf8sLFsVMBabHRHwSk6UOnbcvbkLpNxhogYxQou4bF5olYXbinDancDfsy+g1
         4AgLRV/hnRtzdvCnKgnQgG8ciXVOIiTKMzQcXiwtbN6I+aKLyBwATGu6E8R8cf5t1NK5
         1wyA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thingy.jp; s=google; t=1796892936; x=1797497736; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zFVorOji8RLB6rNBHYWUvZADN59ceO8CDwUyickXtzo=;
        b=UqJsm441QoY0PrF3CCJveffsCPAsgNITIIQ7/pT+FSAPMY1C7j9NwnYC7nUtjUHl7m
         zeojPc4xT7bY2HifiJaD71yn8SfUQbfYL4S+8Ijv7wMpWgdD9Byanq/mDeOaaFwSCCoF
         ZAJNRp9Kg/evH9F7KnvMgPXt2pyMa3TbGWjJE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796892936; x=1797497736;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zFVorOji8RLB6rNBHYWUvZADN59ceO8CDwUyickXtzo=;
        b=C3VuH/Ly7UwyjdgxCYlpo44T/YN8PTaQdY+0YNZuxbES9v2lB78VW1dRXpCoY1I8W4
         cPyvMjViFwlkE7F5qSrBz/JWfNrdfq5KbajfGiHTHLMvbP0IbYIKxLyuG5t6YbNCz0AW
         3TCePUnRyxjoHi1z819NwQsRMPyWcmHkkyzi8NyKp2DnMa3vgz6Rxp3VTMXIV7GzHXLD
         T9ZkWsbJyEqq6r0OVAZA66svS3wjDeVhyOb1HNH8nDQDYtms2MAxpteajfAGEpZRtPpN
         yI9yvLpLE/VYLoHPyAgONJt1mmwbZ6MK2DjzefmlVZO483z4ioVvFz/eI4y8B0phrXUk
         NSgw==
X-Forwarded-Encrypted: i=1; AL+hErEy3pl+0BT5/lo3swM6p3X5AnC3nkop3+Lr1NrtPMzeY8H1eEM3hGQgkevSYttj7TreSR6pQS8cn4uBFFg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8I1rdlTgapAEbck//fDZG1vDx+rshpKmoBM2KxXpIb8Df/XkLx
	m06XzI2i3QqMv6I/GEhqTz20ramfqLmG8EN2daJp3yuMmms7MzauuqKpN0trPpDsCgAqTS+ZJf6
	xz5VT+mOptwBC0HNxAHQvDttEb5y7syb7VLMEA1E83Q==
X-Gm-Gg: AZFdTZcRbx93Hd/xsKB6lvBnRUpQ2nwGKch8Nu4NgPX2GwvaWMOAXVjTdmeh4B1eyjK
	OPHzrwZUs3XXEEFZAiiLkJ2EQKdCjmngrQLjyurjIrAwBsB4x+cmQcqpHUmoPKkBpzkBFzL0yC3
	0ZiBEf6TRc4EXpNRxzWcvXtarfDj/A6APQsQMnwC6KdYLYbP6F+y9qephOYOgLnKCpjjizBvQeK
	YegDWAzeNp/y1mVTB6cfIUV+akXXjO+zjEaO7FRZ3S1wMg2ttDyfGWAsLlxy+ssbuj+04ClwVa6
	qbNQf4gB4e3STeDaP72+rzgPBVf6yTu44+8dzurnR5qzWqRucPjtuz+tPjmoBUHyob5uHELFwcF
	yhjaqLahtkTRfaKvASeblq46M0OvQDmxNbJr8udvoB2R9V8zs4n2OGTt0auQ=
X-Received: by 2002:a05:701b:2815:b0:1b5:5fe5:78d1 with SMTP id
 a92af1059eb24-1b5fe8139f3mr4470019c88.11.1796892935717; Thu, 10 Dec 2026
 00:55:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210085155.7-1-emfox@debian.org> <20261210085155.7-3-emfox@debian.org>
In-Reply-To: <20261210085155.7-3-emfox@debian.org>
From: Daniel Palmer <daniel@thingy.jp>
Date: Thu, 10 Dec 2026 17:55:24 +0900
X-Gm-Features: Aa3M54qMshVGg8XZkrUEsfMDx7NfHCZJuW9o6B8rETvXEc8cJievi-nQPdciHWk
Message-ID: <CAFr9PXn_ofCNYdMWqA731izLX4KmJH7i-yFSiZSxot2qRj_Jcg@mail.gmail.com>
Subject: Re: [PATCH 2/2] watchdog: mstar: add the M7642 watchdog
To: Emfox Zhou <emfox@debian.org>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	Romain Perier <romain.perier@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-watchdog@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Emfox,

On Thu, 10 Dec 2026 at 17:52, Emfox Zhou <emfox@debian.org> wrote:
> + *     0x00    byte, write 1 to load the counter
> + *     0x10    u16, timeout in ticks, low half
> + *     0x14    u16, timeout in ticks, high half

Looks a lot like:

drivers/watchdog/msc313e_wdt.c
The stuff we did manage to get mainlined so far is called msc313e
because that's the chip I was working on.

Thanks,

Daniel
