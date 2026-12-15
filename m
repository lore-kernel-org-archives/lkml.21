Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366633;
	b=e3/1aD+m/Nv9oqcmMglqXULOCpykkUpqj0PvpbAfkPc1S870TBVvo6tLciYuaIcv3Du5
	 JmOROwtt21HLCFAS9vFfIocl9/kytD5gRYM6EPBcvElmfwktxcs6/vjFvqKgVSFgYTh84
	 jNP0AWHXT1YprzOJ1KU+1wbmBb0x+N+bfCzKSOYXdyQvaOXwlt4XOsqqyn+JMYSFKZLt7
	 JB4cGV6Ov5+YVJtEVQaAjHvDNf8v0L256cTXQcc441fXsTJAirheLrFWq5WcC5iy/rErw
	 YlFW1wi+cecsoocKTXY5l1fPjWr5JvOg1dtHrgDtVI7OERSAqr3rTvGu/TNYW6nyynw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366633;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To;
	bh=b6de/tiZqqv2AoV0Di1cF3LsfNe9fxAywHwrNag/y6g=;
	b=izJ4mSHmwZxgtoa+SGmQfdbY+zJd3zNZYd1I1OwQUiMXV3paiGSfRD+50Dj3Hhnqrb+H
	 fT9AYVEjgKjTjh9qukPgWbbTN7VjzkzLk25Q10OzvJ557x+jTNb5g1dTJRAc77o6wI52X
	 QQ9kVNr8loOnI8uaWQzqsLFf+imx7z8rRlAsvZOu25mQoddrivrzSq/GMNB0OqgGbpXPo
	 TUJw8THf2XT1OfCPwIrfIBVk5KIw6cJfKUfIXRzDhFzrqK4hxzv9QFhWeT2lfVrcIQg45
	 vx+4gZb9r0RUIe+tvtyZOjz6z8I2WISkCq4/UKaGK63FWCTfCPTToRiVnxgBumPeaJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=foUP8cII;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1358F606A31F;
	Tue, 15 Dec 2026 20:30:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=foUP8cII
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 159F51F00936;
	Tue, 15 Dec 2026 20:30:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797366632;
	bh=b6de/tiZqqv2AoV0Di1cF3LsfNe9fxAywHwrNag/y6g=;
	h=Date:Cc:Subject:From:To:References:In-Reply-To;
	b=foUP8cIIIumvc44AfMqO2C6m9CBw8XPamRNFe/eFjyAWAUqXCDjGEiytQASIxhz/H
	 n8S6a1Y9mG4VUFZTVbkHIaqtR6vXYimuRLUSDmGw/hzwVg/AP4T5wDGEtnUmiuAWZT
	 cHtZ4rmZAyvJq17NhDL5OIJgDefRg/E/7ylwFPlWPU694R/1IC8Uv0gV59QNDF6r++
	 0ogC5vYSXGPjfi6Enypnu73ndfLZKbiS7ill3nJLJoMxWKQCDrXqK98I3rWMHZS0MP
	 rTdv+zqItIx4e5IuG85x576a9yjmK+KciMnaEnyW4XyH6h8Fh/83vQ1k+Id/c87KLm
	 pPCiKXAS70nqA==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 15:30:29 -0500
Message-Id: <DNLLAMKH8TH8.3CZBYGNU1VMFG@kernel.org>
Cc: <rppt@kernel.org>, <linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>,
 <kexec@lists.infradead.org>, <pratyush@kernel.org>,
 <liveupdate@lists.linux.dev>
Subject: Re: [PATCH] MAINTAINERS: update mailing list for live update
From: "Pasha Tatashin" <tatashin@kernel.org>
To: "David Matlack" <dmatlack@google.com>, "Pasha Tatashin"
 <tatashin@kernel.org>
X-Mailer: aerc 0.22.0-39-g5d7784875be2
References: <20261211042352.276765-1-tatashin@kernel.org>
 <CALzav=ctxCAFwh8j9bLttRqg3DeMwhek6571NJiNNBjOYM9Nkw@mail.gmail.com>
In-Reply-To: <CALzav=ctxCAFwh8j9bLttRqg3DeMwhek6571NJiNNBjOYM9Nkw@mail.gmail.com>

On Tue Dec 15, 2026 at 2:54 PM EST, David Matlack wrote:
> On Thu, Dec 10, 2026 at 8:23=E2=80=AFPM Pasha Tatashin <tatashin@kernel.o=
rg> wrote:
>>
>> Live Update has a new mailing list at liveupdate@lists.linux.dev.
>>
>> Replace kexec@lists.infradead.org with liveupdate@lists.linux.dev in the
>> MAINTAINERS entries for KEXEC HANDOVER (KHO), LIVE UPDATE, and PCI LIVE
>> UPDATE.
>
> Will you be enabling Sashiko reviews for the new list?

Thank you for the reminder. Yes, I will enable Sashiko reviews.

--=20
Pasha
