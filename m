Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797026756;
	b=NLmNFcMLsLLC6UCxWs4IxuvLv8ZC+08iKr3pggZLig/c5Lk/l0HXKPiYkWycssFzk2Yq
	 L/oqkdTkoJnjiqTlt0vRzU3PFtbXgcPe+C0eS7dl6Bi6ZS8j8WKoOXvKP+yM7izZOOXiH
	 pEytkj9yZKzGoeOiZLbGux2176RXdeanLHSbWleP9aoSLjSKS8aB9nbBzKAEhxfkIQ8RQ
	 32yn8sX8OmhyZlezSNYfuUSlluKQJvKesJqvgpzDFRXpvYc6dgqf7Mugh+dspgbJsRcNw
	 NMmlzqRaGe0zSdObsRsxKciSBJcLqMZwfG8YMiGJixaAW9AtjbAxQv0jY2ZtfJYKIpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797026756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=Jdp0eGr5pcDB1huuFC/W7kANkgtdp6vT7tjI9dUl4Hs=;
	b=B0+uin7qJgIFI0gkFWADVHtGFdP2pyFmXRmVcJ/eGLYLKLAOjYrq1lHvmEFw41gb4p3d
	 4yZvyWSxrFescWr/8gt/lV7f6KJtEYdBIZg1dyAo89XcNKwULUNEvXjVhv7eCL2LmIWlZ
	 j0YaRuWbFSuaWGuvfDV/MF8qxB090R9m2UkHbRP6riRfJPItKnBHGIEdhV0esxvcP8auz
	 B+/JcAYh01wdmKDvnJlM0fG3bCOgiXYPh74r07vV252LBXybapoD8Yq+RzhB+kUOctgt8
	 p+QH067ivgmXN0aOiyQaIzJdUx9zo5Y7XLvhRCXB5jPg/bLarbFBn6R/F/z/tkH0RpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G9E8RhPB;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A93CB606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 22:05:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A93CB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G9E8RhPB
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso847214f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:05:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797026754; x=1797631554; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Jdp0eGr5pcDB1huuFC/W7kANkgtdp6vT7tjI9dUl4Hs=;
        b=G9E8RhPBh+1rH3NSo3P+ShAflg/JMQFfu5Rz4/p7xVHIeEuJNkk4uT6ALViH25P33L
         TaiXaSFpMPbwvGwTtvHdnYlF8dD79mbQIg0LsMPiSj3FBtB0fzxXB9ujogPP65vRJWwB
         rqKJuKpK+zNlL+m8VWArYzxjt+6K99gBj64orgzuWDeLRh4a5H3hvElK+gN4UUeFdoe9
         fbRo2yB1z6UK2sQwteCZoPamDpp6pTA4ajjGGjuYxkqEj7rhA4//NKIGx6bJCOAlnOXX
         RvX9WUATE4Z4DPacWeKw4fLcxWSKq7Im9ThSdHNPPHN1uQWtpYISh+kO/OedcJAD+HT8
         6gAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797026754; x=1797631554;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jdp0eGr5pcDB1huuFC/W7kANkgtdp6vT7tjI9dUl4Hs=;
        b=S/fznehqXjlvmaFyiHTENM796GIcqvfMDdvXjfZqso9ixo00L4i9fDYDHNXEcWqsxK
         lPncYoAh4+UxYt0M/c5s9Cx287n6LGuMSvZOyLIwF1GeU9VpclrwMs43/glrTbv5ObI2
         8iF7OqOi5H02a2wfo+kyX+Fy+89lhYl6iugg28vnzex7QX6OXH92CEum/Hz3ACTSHmKU
         zA2amt8Mgeeun14DUIwJa8b/Etei/VpfLRk/7oSDgCK2D3k3blPwVkwac66bvW9eZF3d
         QkxKe5Yu/9dfuouJsZlGnUlp47pkczIDyJA16XddOTZ6MhVfxXFWx5KZniYqS73Ow5Vl
         fCmA==
X-Forwarded-Encrypted: i=1; AL+hErFoJYeUlPZzA+6qUWmIZBJQzJoaK3GLnk5/gS7AkvWwvhOdKE48TTOr+plmr28R4LJK574fZlYS4FCHqRI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEE8w0SPsBEJpjfEwg8Np+8Bl4fy6ha0AWVe+s++gXBJOhkcdeu
	05t8SDjY5tk8uw2rDif/EglLHg2aLFjkGK1OgPkqgQTf5py9bISnEFCv
X-Gm-Gg: AZFdTZeKgq087DYIP9nhmM6lBy6hO0o9ya+2iyDhUrsjUdIOv8ILJbP+/1p/PGRV8iU
	plBovQVUAsTRUJQx3Q+cXEhXdbBt7hnicaB0nbDNKgeYsO01sC9jbOs/hgfDB7wLD+ROs9/AW75
	YX1QMY6R3MIUe4vzj4pv/tZ4Ecpoazk3WABhsXKGt9bk1RJWF2Ko+GLl633IA34O889q2rN5Yya
	5UqXlehsntKa15ClVtsKTrXM7XBUr8jLmBFmkTfJLyxUhBwGMBzk2Ggja60Lpqr81vAg6Lapump
	rigrMBHuqPeFglfZqDR1nY3d7271j2m9LGbJ1OfeLkXWG1+NXXi2Wr5LjRIYjbcAUk8rgOuGIrx
	FlU061JoMZFOibzWUuLsm3bUt5pZ+I5dLdZqPVpbDUjsP8rdlOmoGUKS/KJjUUThiTu9I1Z+ZKp
	kSBgLWjU4o1oDiKE6+Ky9VGEbc+JyCAxc9D8OCQW5o4NJalHHFe3CTr9NJDsQvoOAj1oO5Mmujv
	JaU06kXn5NqnFi+s28eDkH7ugzUOhi3VIQXgLJn8d4+XvpULPZHLwsluLRIDNlPFP0INuZ/rLiH
	ytW3sVZtCq+veAmHUfRl4PXD+QjqS8dveBrj9ogG+jIVQr6udswpCuE6duPa5FdfyQ8ve1aWnZD
	2Py5kZMI1CeR6vFqI
X-Received: by 2002:a05:6000:4412:b0:4aa:5396:a7bc with SMTP id ffacd0b85a97d-4e33db0e440mr5413704f8f.40.1797026753806;
        Fri, 11 Dec 2026 14:05:53 -0800 (PST)
Received: from ?IPv6:2001:8a0:c4c6:f00:19ef:241b:a094:3f5e? ([2001:8a0:c4c6:f00:19ef:241b:a094:3f5e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e4707d41cfsm1978977f8f.32.2026.12.11.14.05.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:05:53 -0800 (PST)
Message-ID: <ac8f895eeeda8ec28cdee4b838d626cb4956ef9a.camel@gmail.com>
Subject: Re: [PATCH v2 0/2] pmdomain: imx: fix suspend/resume order of the
 blk-ctrl virtual devices
From: Vitor Soares <ivitro@gmail.com>
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Frank Li <Frank.Li@nxp.com>, Sascha Hauer
	 <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>,
  Fabio Estevam <festevam@gmail.com>, Vitor Soares
 <vitor.soares@toradex.com>, linux-pm@vger.kernel.org, 	imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, 	linux-kernel@vger.kernel.org, Lucas
 Stach <l.stach@pengutronix.de>, Advait Dhamorikar
 <advaitd@mechasystems.com>, Marek Vasut <marex@nabladev.com>, Peng Fan
 <peng.fan@nxp.com>,  Adam Ford <aford173@gmail.com>
Date: Fri, 11 Dec 2026 22:05:50 +0000
In-Reply-To: <CAPx+jO8trn3vjCUfkWnzFo5vA8m011YQMrBd8WpcAUX6-VM4fQ@mail.gmail.com>
References: <20261126164058.2373605-4-ivitro@gmail.com>
	 <CAPx+jO8trn3vjCUfkWnzFo5vA8m011YQMrBd8WpcAUX6-VM4fQ@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Ulf,

On Thu, 2026-12-10 at 19:00 +0100, Ulf Hansson wrote:
> Right, but rather than using runtime PM to control the parents, can't
> we use the genpd power on/off notifiers to control the sequence of the
> reset/clocks? I did have a look at the code a while back and to me it
> looked doable, but I may be wrong.
>=20
> More importantly, the problem with using runtime PM for these kinds of
> cases,  is that I think it just works because of luck. For example,
> what happens if user space writes a value to the runtime PM's sysfs
> control node for the device? I believe that could break the required
> sequence, right?

I have no answer yet to these two points; I need to look at them in
detail first.

>=20
>=20
> The above said, I still think the series makes sense, at least as an
> intermediate step.
>=20
> Due to conflicts with queued changes for
> drivers/pmdomain/imx/imx8m-blk-ctrl.c, I only applied patch2 for
> fixes.
>=20
> Please rebase patch1 on my next branch and send a new version.

Thanks for picking up patch 2. v3 of patch 1, rebased on next:
https://lore.kernel.org/all/20261211215751.510915-2-ivitro@gmail.com/

Best regards,
Vitor
