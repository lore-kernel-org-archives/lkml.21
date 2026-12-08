Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796707480;
	b=aR1YorsM0hAO/vCARRzXk3Powb7FACNI8fNBiGa4OwmXiAp1aXN/VsAnOhJauzDmcK4t
	 oGXJAZ4y9R4t7KgV+obJTVK+xcsPN5TVXgwZFCCH7P5biVFwaBB7l9ye9UBKdJLoAdV2L
	 e/T+uVUdXBkEzaUvNTvOEI4uDjdF6E91STPKGLLM8KdF8Clk4wfmHkhEahTDndBWxEKQ+
	 4zXJ1uE/jfEYnlmm4+yDldo9RZAa/MHJ11p2M95QSDr8pf0lvR57jMeKfr4TcAYwCUw6m
	 qPmQSUihlrYCp/YKYCkKhDCrS8CAQvpR0tGwUHX56N4yhMPNOPobyvnfxGrWQtvCLTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796707480;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=ZpZ4d1sWi7iJ56phl1ZrUOB7oZp6/wSF3hFnsaG6oQY=;
	b=GfwU1/CzxxaLBo2dputt+Xqm3JCx0vhr+rXFfNpwkN9101HuVJnaVQfGIC6vrhnjdDP2
	 HvzeyMmA0rF7aUanxRZwrdP59sY8j/gEHqAF6Xmw/680SAZNQ0H6yUl7TM2mo/r5XdvCl
	 DlfNkj2gctwSo3ZbWhhoOiPHUTTnO3OTzZZEuvHIbx/i+K+mLuchVLJhHjW/OIqYmCivv
	 0i4Fn+TJfDBzw6/9ddvyd3KaFtLNMAzv6j5MDZTRN1yqnQ69XRZjWHPKBBOtNE+0sm64H
	 SVL0ck9OL8sE4amiBaWdTZ8dzLnK63PLGnjB6cE9KUiwJqmR4JqqeT7VTrwZSzXMwrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=HpOWEYuG;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2ADB606A31D;
	Tue,  8 Dec 2026 05:24:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2ADB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=HpOWEYuG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796707477;
	bh=ZpZ4d1sWi7iJ56phl1ZrUOB7oZp6/wSF3hFnsaG6oQY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=HpOWEYuGtHUau6Am8L1iVPuJ7nfIp9J8lKT1LLSIvfHmBgwIjFMEqwUfdvJL0JkIi
	 lCevgjTUGeh2jT70q9jU/4n6TYx022zrr0T4vJ7l8pPs+E2vxL7EPX1wqF+/TpWR9Q
	 aVuNq2qOYIKTvy0nv2gTgMygDLDoPnxAraBZAJRaF0A1K/YD6ir5QJ/VOjvCphMkC3
	 d5SQqrplzQkzha+nhWbDdMVkBQmdvcH3iOdZZUgIc6+6D580YzoD79ZKscyQTt8Hgp
	 0LGUZDfTvOnEyrFjpqzDOu98DH9TKgx1h9MBjkpf3YCWOZNEvX888pNTAOpKmVQUq6
	 jGdgngujVmiuA==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id E7637601B3;
	Tue,  8 Dec 2026 13:24:36 +0800 (AWST)
Message-ID: <f776e7302be98b5d25ca5c35bd30563c6ac8e1bc.camel@codeconstruct.com.au>
Subject: Re: [PATCH v10 01/16] ARM: dts: aspeed: anacapa: Add EVT1
 devicetree and point wrapper to it
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Colin Huang <u8813345@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski
	 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley
	 <joel@jms.id.au>, Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai
	 <billy_tsai@aspeedtech.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	colin.huang2@amd.com
Date: Tue, 08 Dec 2026 15:54:35 +1030
In-Reply-To: <20261029-anacapa-devlop-phase-devicetree-v10-1-26ee3cf9d9d0@gmail.com>
References: 
	<20261029-anacapa-devlop-phase-devicetree-v10-0-26ee3cf9d9d0@gmail.com>
	 <20261029-anacapa-devlop-phase-devicetree-v10-1-26ee3cf9d9d0@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-10-29 at 21:38 +0800, Colin Huang wrote:
> This commit introduces an EVT1 development-phase devicetree for the
> Facebook Anacapa BMC. It updates the top-level wrapper DTS to include
> the EVT1 hardware revision file.
> =C2=A0
> A dedicated EVT1 DTS is added as the base revision for subsequent
> board variants. The EVT1 devicetree is derived from the original
> Anacapa devicetree and incorporates several cleanups and fixes:

Incorporating cleanups and fixes while moving the code makes the job of
review harder, as I need to account for multiple goals simultaneously.

Please avoid doing so.

>=20
> =C2=A0 - Remove redundant vhub pinctrl-names
> =C2=A0 - Use default SPI2 memory mapping

What do you mean by this?

> =C2=A0 - Fix dt-check-style strict violations
> =C2=A0=C2=A0=C2=A0 Remove p3v3_bmc_aux lable to fix '[unused-lable]' warn=
ing.

Can you please address these independent problems as independent
patches _prior_ to the patch moving the code?

> =C2=A0
> The top-level aspeed-bmc-facebook-anacapa.dts now includes the EVT1
> devicetree, allowing EVT2 and DVT revisions to inherit from a common
> baseline while preserving a single build target for Anacapa.

Please see the discussion on the cover letter. I'm not sure where you
got the impression that a single build target was required. I expect
multiple build targets, one per platform revision.

I understand it might be desirable to have a build target that
represents the most recent revision for the platform. That's fine,
please do so, but I'm asking that you _also_ have build targets
(devicetrees) that represent each specific revision.

Andrew
