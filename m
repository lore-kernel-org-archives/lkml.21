Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.96.220.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811326;
	b=R9xIlE+ARjzc5DV+DMeXS9semW62P1LwSIbTqBPWoMHg9qHzGhjGtP74U/krLRg1t/iQ
	 Nlc6jr63Xt5KopWcMGqaGRBur7UOMEyflhje9zWJkYupVGn4iSSJfH4Ja1T5bP/Qp4dvM
	 XgVLCoCdIcmIq7kqERgTUWEIGqQBXxjtj3MEacy0iKM+G/1HDXXNTFZUZvjIbLZ+qAAHX
	 4bwuOARbHzLRShrA2GTqgtAsxxz8FS5e3CXybRQ3amQm/XzV0hGdXX//As3/pyM89INhv
	 Z4grUbpT5ZaAk51R7xOnLBD8mP1bKR2QXw2HxTCSBIAtq8lHP60A6ab4514cYRWSLag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811326;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy;
	bh=DYGvS4y8AMpSQNO4dW9qQ79akCfmSztfpMTNMRkEhjQ=;
	b=VOCG5N/1Ac8dEW3juwSNM0aJCXB6PuIzNZgYKe6fk4aTWwJoNLK9liSrQ3IHwsvWFOgS
	 YykSO6H5cNuPCwbY3gQqbzfSRh/cqEpnHu0d83stdRRI9HGp3x9q7mNH8t57op4g8NyHq
	 qbSscuPwpar0yQfNCvBJPuWZdr6wCFelXD0U+CYrTFriOndMcxuoPDq6uD4JJGikoiAJM
	 a3cCrDF9wB7C4lMrHGDv+YAAsri0ZN35nNg/bas4P/0pwbeGQC9s/iwqq7m89TdUWOl5y
	 ao7IGLRj1Luns0oaedA7OKQTXivsHhskwlvUWyeI3mKEt8LPhNIr/LVsGWTkukH8wvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=secunet.com;
	spf=pass smtp.mailfrom=secunet.com;
	dkim=pass header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=dIZ8U8Mx;
	arc=none smtp.remote-ip=62.96.220.36
Received: from mx1.secunet.com (mx1.secunet.com [62.96.220.36])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DD9F606A339;
	Wed,  9 Dec 2026 10:15:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DD9F606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=secunet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=secunet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=dIZ8U8Mx
Received: from localhost (localhost [127.0.0.1])
	by mx1.secunet.com (Postfix) with ESMTP id 34E42207B2;
	Wed,  9 Dec 2026 11:15:23 +0100 (CET)
X-Virus-Scanned: by secunet
Received: from mx1.secunet.com ([127.0.0.1])
 by localhost (mx1.secunet.com [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id 5zh9xJ1EW_Z0; Wed,  9 Dec 2026 11:15:22 +0100 (CET)
Received: from EXCH-01.secunet.de (rl1.secunet.de [10.32.0.231])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx1.secunet.com (Postfix) with ESMTPS id 98EAA20754;
	Wed,  9 Dec 2026 11:15:22 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx1.secunet.com 98EAA20754
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secunet.com;
	s=202301; t=1796811322;
	bh=DYGvS4y8AMpSQNO4dW9qQ79akCfmSztfpMTNMRkEhjQ=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:From;
	b=dIZ8U8MxjSK5MhvCc7QwgkvMXT+xrGiwJVouOE/HJc7yOQpP6e/hmy0n4czEu9mvT
	 UpaB2PBmCdpUkCS4adxmGV2E8Zhbalg9/9i6DPuvxwgkidLnMlMKQGyOXutEK1Mhr7
	 fB6RR595vCuY8LYCFy80TlyN5/gap25J6xbtDbNFuuu1Kl5b99PKTZMXDuioP2Jj+E
	 Mh+aOimN2LUfarl2puBhS4nOdSY0FVt/Kp/q1aGk2MGCfpysXlIB0IMchlJUlTBtLD
	 T+fWVb0oBKb2nZx0zHxytU4D2V9HfnPFVHpxpDpe3zBlvax17aRBWS/jO5swE9DYy7
	 FhwXv2WOMfs9w==
Received: from gauss4 (10.182.7.102) by EXCH-01.secunet.de (10.32.0.171) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.49; Wed, 9 Dec
 2026 11:15:21 +0100
Received: (nullmailer pid 3144532 invoked by uid 1000);
	Wed, 09 Dec 2026 10:15:21 -0000
Date: Wed, 9 Dec 2026 11:15:20 +0100
From: Steffen Klassert <steffen.klassert@secunet.com>
To: Andrii Tereshchenko <opensource@andrii.net>
CC: Herbert Xu <herbert@gondor.apana.org.au>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
	<willemdebruijn.kernel@gmail.com>, Simon Horman <horms@kernel.org>, Christian
 Hopps <chopps@labn.net>, <netdev@vger.kernel.org>, <ipsec@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH ipsec 2/2] selftests: net: test the truesize of IP-TFS
 inner packets
Message-ID: <axkqOPPpBt__wtZ2@gauss4>
References: <11df3eb5-b410-41bb-9198-b6c64654d029@mid.andrii.net>
 <94fca5ab-9c06-4319-8e48-ce3a4f5545ec@mid.andrii.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <94fca5ab-9c06-4319-8e48-ce3a4f5545ec@mid.andrii.net>
X-ClientProxiedBy: EXCH-03.secunet.de (10.32.0.183) To EXCH-01.secunet.de
 (10.32.0.171)

On Sat, Nov 28, 2026 at 07:00:44PM -0700, Andrii Tereshchenko wrote:
> No selftest covers IP-TFS, and ip(8) cannot configure it yet. Add
> xfrm_iptfs_truesize.sh and a helper that adds the SAs over xfrm netlink.
> A sender namespace only sends packets, which reach the receiver through a
> tap device, as tun builds skbs with a page fragment head:
> 
>   frags  3000-byte IPv6 and 3500-byte IPv4 datagrams, which the sender
>          fragments; their reassembly must not warn
>   queue  datagrams for a socket that does not read them; it must be
>          charged at least the bytes it holds
> 
> Both fail without the fix.
> 
> Made with an AI coding assistant, reviewed by the submitter.
> 
> Signed-off-by: Andrii Tereshchenko <opensource@andrii.net>
> ---
>  MAINTAINERS                                   |   1 +
>  tools/testing/selftests/net/.gitignore        |   1 +
>  tools/testing/selftests/net/Makefile          |   2 +
>  tools/testing/selftests/net/config            |   2 +
>  .../selftests/net/xfrm_iptfs_truesize.c       | 297 ++++++++++++++++++
>  .../selftests/net/xfrm_iptfs_truesize.sh      | 135 ++++++++
>  6 files changed, 438 insertions(+)
>  create mode 100644 tools/testing/selftests/net/xfrm_iptfs_truesize.c
>  create mode 100755 tools/testing/selftests/net/xfrm_iptfs_truesize.sh

Do we really need this just for a truesize check? I don't mind
having a IPTFS selftest, but it should cover more than this then.
