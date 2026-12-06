Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576252;
	b=cBk4/hsmAdrbwyHWAc0Ob+qq4wu6arxKyxUeiqV2Aj+olk3yPGkKUGGSVQ/Tm+Q2lhQL
	 MVT+647iEEa/DtI0hJwGemCNEq20tp6JTqDhtz1ymrFhR8POhu03uYl8pG442+peNaek4
	 SPM/YL09kJEfO9XhW11xyqLbuhI/WHK17TU0h1WSSSpf4tdAzr5RcxnLiEnBuBaicAFB1
	 rWFPk7vuO5G7QCPgcmoIP8LPVb6G7cpj389CzrANi8z0Tq2TbtAwAJ9LYxEbajA1WqKLd
	 z4Eb51l25tgz9BkkW7/D7fGA12X1TfyzhoV2oRHBCBZDjtqjUy4B1dEqipghlhrtMeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wYrEz2WkFwAvQHEG67IfLrwzPJ4rQ7aAh5DPa6YAH1I=;
	b=UzfBrjWE6UjzAlWKLI1CXVFaTg2y80FuLLAVp7xPzp8FMJ1FZ7wo6HaiydrEbRWgnqmJ
	 EbzGJN25+mTi+6jQQ0VkDoSseEuS0A7TrEZceElQUBY6ZnepuWlPYkYCpQ7qq/dBZkInW
	 Y+bxCqM8m8/fVeQFcFQVXTCTXc/5UghtI14egpDA/RrmWsIM7QSVmFOqoSVPS6KP7iQHH
	 BbKO73AZeNM2CGr8SIOjx4Z5DUWNqL+Mva1u+u36Bo0mwgt3bQfeRxtSYuiD+ayOGlfE4
	 xb5ba5jJa99iFbW3sYVA+JVPcyyk7/ycALtz1HurbftGLU6PPRkBi2MZhaPf+5KZBbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="jhl6S/Dg";
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55B1F606A322
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:57:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55B1F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jhl6S/Dg
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so19192015e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:57:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796576251; x=1797181051; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wYrEz2WkFwAvQHEG67IfLrwzPJ4rQ7aAh5DPa6YAH1I=;
        b=jhl6S/DgGsjzL0zCtb0qtjTHeBgNhbjvTFrFzz10VjPt+F//TtuQgl8TGGq3L5nV/q
         A4OXkMi40CTZXsUU1EbuogK2hqzIBDfdOvHuzX3UDJVX9iZSlmmiNeVJsS/ystGLEWX8
         EtCiaCfvj4wuGzZo4+EIyBHlFla8ko/fQLQylL2jPTT6y8o9pR6+ek1N2vIKpW/TLLAX
         3zo4qjDUOAy7ylHdVGcB88W5StXlhi8gPeeogQfXLHJeKi054As9RjTnGXDMAYkWuhrt
         B66ab1hN8cRlKRydzmrNOHp6Gn4J6Ut0VWYKRpz3ch5UAxfwE3cUUlTuDTz9sBFL0Cyt
         ob6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576251; x=1797181051;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wYrEz2WkFwAvQHEG67IfLrwzPJ4rQ7aAh5DPa6YAH1I=;
        b=a9ZLnP73dYiD7ieGLthdq65/DOOxz+Hi7iItgwxS2zhN30PguBvarLMtaA+PYRL3nv
         ohTOpDzA7BAcEW2q0aOw/k1hOYZcyvLA0SI7wv6x3ysDhI/pdslZE1vto+LHvpX6X522
         YYGE6J9HR1/vISiHuz63M+OinXxQk+SrTfqPjfWG8cQpD10GFr5yCl+qrO2vuwLahUBi
         mgCULvluDWHbTyQNLzad9I2HBH133VxZilQemdgXnMg51tH5LpgNUhjUa4sJNgvjjomf
         QP3uRQmvsCTmJAVes01rHrKG9Gf9nEJZD0L4R+02Y6PGvif5rLnQMWtMvFi6VJpI/219
         qaXg==
X-Forwarded-Encrypted: i=1; AL+hErHdllH9eQ1A3xsRP3IXVNyKku8TNdhZ/BeCUvQ5CjU27RyKU1NlJ0sdyCfObbkCe6Op5WkLALZb9rti/Fk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+iPaTU1qBxAFDPJKsIijR23JB8gWmesGKT5oUwSMp8B5HkNooY
	JM4mcFBHNMHx7yoBovK08p5ADRN3f0ylXG/Eo3Lp4TkUMH3JAtP/Wgsv
X-Gm-Gg: AZFdTZf7/Nolr3/EqQU6M0E+RobHtu/KPh8/l6ozLqHIbNEZYsJuXk2WwJyn0gRTr14
	zq4x2LlpAgYlu5YkG9etwaWBDVrJpBKHJ4UgfVN2aYChbiTvCgw0BHrjnvO6BxOCWkhOvSvS18w
	QQIKHm3qfJCzoURJguOeUmDYYSguP2xvxa5f0cjNLyGshNT1OUOhh/GXk4J66+ECLKhrRAtUQ12
	2kivu80e4XgxzqBJgWU6zOPMPL5TS4cxdnuh9hijgLxUGAPdbPqmuV0KqplQoms8x14csiR35dh
	EFGsZuAcaTbrgJ3n41xOafBLuEQyFXgHK1vvO8b1Zauau8MBVouk5wmrzUgigitGebn3nPkd6gq
	Tu7HH2CzICDHV5M6pOeD4TqYLIPWWSuFMfqTfPTLwBPXtQjcZCIXktRR9s+v1OMOdMtXgDSBwG1
	6p1boQZNFy4FJ/CG3HkXj6sznj8yV5+E/k8U9iI9ZjyJMIxKmg949DE+klF+eI5oJJ8/Gg6VOEE
	pKDcB8XUPvlEOk/zE6gymGuEGvAEkKIHE0+mxGjJQ2tkNxZxG6TmOJOV0tJ5up8/VKZWcuqhXJH
	EIshGpmMjmwgJ6Jva7GIWZjkKSAac4jQOMZq2B2//U3iTBUl
X-Received: by 2002:a05:600c:c0ca:b0:4a1:dda8:eb73 with SMTP id 5b1f17b1804b1-4bbeb8d0c7bmr118596055e9.27.1796576250598;
        Sun, 06 Dec 2026 08:57:30 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25cd84sm209205335e9.3.2026.12.06.08.57.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:57:30 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: William Zhang <william.zhang@broadcom.com>
Cc: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?utf-8?b?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Jie Feng Ho <hjf3108@gmail.com>,
	Linus Walleij <linusw@kernel.org>
Subject: Re: [RFC PATCH 2/6] ARM: bcm: Add brcm,bca-smp enable-method
Date: Sun,  6 Dec 2026 17:57:23 +0100
Message-ID: <20261206165727.71090-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAHi4H7FF6FNFumAcQYNSC2P9SuexwRp7C_08fEoTbqtZ3gp0ww@mail.gmail.com>
References: <20261204151052.393800-1-wafgo01@gmail.com> <20261204151052.393800-3-wafgo01@gmail.com> <CAHi4H7FF6FNFumAcQYNSC2P9SuexwRp7C_08fEoTbqtZ3gp0ww@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi William,

On Fri, Dec 4, 2026 at 09:29, William Zhang <william.zhang@broadcom.com> wrote:
> This smp enable method was already added by Linus recently:
> https://lore.kernel.org/all/20261105-genexis-xg6846-smp-v7-3-rc1-v5-2-4103df2588d3@kernel.org/

Thanks, I missed this. I will drop my binding patch and rebase on
Florian's soc/next.

There is one difference on BCM47622: it has four cores and CFE wakes
up all secondary cores together, and they all jump to the same address.
Linus' code only supports CPU1, so with more cores I need the holding
pen. In v2 I will send this as an extension on top of Linus' code, it
keeps reading cpu-release-addr from the secondary CPU node, so XG6846B
should work like before.

Linus, I hope this is ok for you, I will put you on Cc.

Thanks,
Wadim
