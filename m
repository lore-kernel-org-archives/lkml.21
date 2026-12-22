Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.248.207
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797948183;
	b=xMp7cdslkQEfD2N8FVnwyWF5ZKBlDZoBm/B+KYmooeAZd0MxnWs2qNCtw+AT3JV7RQAT
	 g+9ZVOiVqmWwxrxHpNcj85CnPnwfYr4lOMSqtzMe4eJk7WThIfbAGTHWbMVHRdxGpShTR
	 Axl9hEUcCyGcKS2TosaNcv6zJd+HF2/AE5jx4rA7PdYFuIJqk8c0os+sSkdQYRHHeaDsV
	 MbPV5xS8Tvv3xcJtbsfkW3U6Bdqf45fSjCNKkoIQCkjEgCdAmpYoFy1d6o7QFmIgpxDLO
	 FvcVKW4Q7m8HjNTAnb1V10NOsrFcdILoezx8/ow/mX40lVooS1Kg0HiroV4ScWQyXAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948183;
	h=DMARC-Filter:Received:Date:X-Lima-ML-UUID:DKIM-Signature:From:To:CC:
	 Subject:User-Agent:In-Reply-To:References:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=4Ul/2CISFHKUpD2t49AxOAQkXiC3cx7O7FRlEHRz/vM=;
	b=LL1yCeys69AwZMbX+7IeFiPDjzfF0ugjdiEQJThUoY32bYi5IDPA/LRQRuBk7Iw1pLB7
	 a0WQxNY3GlFUQRwjvWUF2uRxcaDNWBOkzqFeV1erCFiZ31PmdR7Tpqa39BeUVMxkxTOGP
	 bYPtyW1xRGObGwJkUmb5CutRqwhtkowYtfbom1LTyZbEM9H6Lml+fpwfufVJn/iAa8lei
	 TRc0+soo/zPjWYtWTno3+tPXSjZmPkokb/ZB29QYdgSLCeP4R3VveAj/naaenN/b3BGd1
	 6k4wSYrDtI2f+i3sDsyEnF8ldTagmMHXu2eARw4z/ITXhv/xGkJWrzQ4l0lt7jC/TyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=deq.rocks;
	spf=none smtp.mailfrom=deq.rocks;
	dkim=pass header.d=deq.rocks header.i=@deq.rocks header.a=rsa-sha256 header.s=securedbylima-20251205 header.b=IPezd6Ys;
	arc=none smtp.remote-ip=91.216.248.207
Received: from mx5.mail-out.lima-city.de (mx5.mail-out.lima-city.de [91.216.248.207])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56D46606A336;
	Tue, 22 Dec 2026 14:03:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56D46606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=deq.rocks
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=deq.rocks
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=deq.rocks header.i=@deq.rocks header.a=rsa-sha256 header.s=securedbylima-20251205 header.b=IPezd6Ys
Received: from frontend2.mail.lima-city.de (kewrcbbu.trafficplex.cloud [176.103.221.194])
	by outbound.mail.lima-city.de (Postfix) with ESMTPS id 41B4385F95;
	Tue, 22 Dec 2026 15:02:54 +0100 (CET)
Date: Tue, 22 Dec 2026 15:02:51 +0100
X-Lima-ML-UUID: 542b9f78-0246-4489-b5ff-ec394defa203
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=deq.rocks;
	s=securedbylima-20251205; t=1797948173;
	bh=RYQS6yuE/aWzZlH12bQ3vjs0CMDOS5b//b+roN1J8EA=;
	h=Date:From:To:CC:Subject:In-Reply-To:References:From;
	b=IPezd6YsJgGmIIWEasvv7HlzuAc/MoR2V2Z71CKYOIQ8XrRKg8V3etSIUlxUXl5sx
	 HaB60xLPY4hJ4B510XksYwf+ZUu5RCmZjCRmgxakR1NiO7bWHyS1DeSLNYvw42CAeN
	 PuDRQCcaZoUnY7Agomd8UoAnKDV74txyLu0nB4xhYpkPJCiFGDqaZDbimyU9572puv
	 GUY/mPxDgcia1L5sQWtU0A+DmqeKZdOKGbZ17BHFHxcK1sf3zQZN/aA3rg1pnRlvwY
	 1IgUerd0pEHOjwrQAPqxCEnOlOKXNdyerl/quAxihC8jmx2vtBHDyLt4aKxHDjY2TJ
	 258Ip7TBZNU8A==
From: DeQ <dev@deq.rocks>
To: =?ISO-8859-1?Q?Ignacio_Gallegos_S=E1nchez?= <igallaecus@gmail.com>,
 arend.vanspriel@broadcom.com
CC: linux-wireless@vger.kernel.org, brcm80211@lists.linux.dev,
 brcm80211-dev-list.pdl@broadcom.com, linux-kernel@vger.kernel.org,
 k@chaosmail.tech, sven@kernel.org, j@jannau.net, aditya.garg@linux.dev,
 me@dawidwrobel.com
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_wireless-next_v4_0/6=5D_wifi=3A_br?=
 =?US-ASCII?Q?cmfmac=3A_AWDL_for_AirDrop_on_Apple_T2_Macs?=
User-Agent: Thunderbird for Android
In-Reply-To: <20261222132556.118349-1-igallaecus@gmail.com>
References: <20261208122902.176043-1-dev@deq.rocks> <20261221171725.165203-1-igallaecus@gmail.com> <4198bc42-4729-45fc-800d-646132caffb6@broadcom.com> <20261222132556.118349-1-igallaecus@gmail.com>
Message-ID: <BA311C63-11D0-4209-B8E9-CC47742D6E82@deq.rocks>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable

> I think the driver is missing a step

I understand you are trying to be helpful,
but I need to point out that a several hundred people are using awdl as is=
=2E On
the same macbook as yours=2E
And such issues never were reported=2E=20
In fact, while negotiating, macos throws a
lot of errors=2E I traced that between a T2
macbook pro 15,1 on macOS Sequioa and
a macbook Air M4 on Golden Gate=2E
That doesn't mean the driver is perfect and issues don't exist=2E But if s=
o, it's
nothing we can't patch later on=2E At the
moment we are trying to get this
upstream in the first place=2E I am happy
that Arend made this possible=2E It's quite a
big chunk of complicated code=2E
So I would be grateful if you could hold back until this settles as long y=
ou don't
see any severe bugs that break your WiFi/
BT functionality=2E Also please remember
we don't disassemble Apple's kexts for
copyright reasons=2E=20
I will refuse upstreaming bits and pieces=20
of which I can't prove clean origin=2E

Best, Andr=C3=A9 
