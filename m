Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.96.220.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981606;
	b=M9DJ5BX1cyS/COPTJBvCwslrN0gYX5Mc2d2VAfPo2Agk3RQGpLH0XzG94480Pb++prLE
	 A8PH5k99x/dy7IRclfhI8BTvEFxBIrGWz+NGpwdQbJAR1kKPguY/doUEgMa8riZJ8H9pm
	 MoT4mLXWTRfU6fLxSp8Kr1ktERzL3Q23w4H+ZHp4bm1tFyF838brjbAHlcan9AjO4h/dk
	 O8Fyyq74giYua3VW5B4UK06zmec9Qbi5ISPUNce8Ua9vATZFQgeB0Iq8SiFmwcUGWBzUH
	 kndQLa0Fn/c5YQKKXhyYc+SJ9sIep/Kd4NWbP8rcYrFsikg2Z7pzH7bI1izFiCSrsTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981606;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy;
	bh=CZsuIr8sbIHG7wgHyw24iKrqHa7JYz46O9JDS2ITGik=;
	b=e35nMdLlhhPMIYkryYXWd+YMUq/xVyU4o7cr7xvrBilKt7MGcvHCKE+Rz5IMpOvy7FJP
	 SohB4290OsxcW0IL6cdWl5tKZUs7tp6GnqpNaI9z0MDJw+tie4Uz6vSOJLJWbRpIY39Lm
	 BeLBeTrA2bXMZAtQ+YS1/WccugSsxy/Jx2w+aYVibTQITKI6DjGr054c1u96nHgG89NVw
	 8fG/xXumCIR7x89SxqFEUPHAlNL90ihGpBsHQviHdwAJSLkUcr0FKjj22n0DZI+ZxRVUV
	 6P+R9LD7lbVoED9kiWMzOU3xRfwcoX2EZMaSF/1A+UeOeW+WEI7qBW0f4yp2FpwJ16A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=secunet.com;
	spf=pass smtp.mailfrom=secunet.com;
	dkim=pass header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=wWOn0do4;
	arc=none smtp.remote-ip=62.96.220.36
Received: from mx1.secunet.com (mx1.secunet.com [62.96.220.36])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E9C0606A325;
	Fri, 11 Dec 2026 09:33:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E9C0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=secunet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=secunet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=wWOn0do4
Received: from localhost (localhost [127.0.0.1])
	by mx1.secunet.com (Postfix) with ESMTP id 3D0252082E;
	Fri, 11 Dec 2026 10:33:23 +0100 (CET)
X-Virus-Scanned: by secunet
Received: from mx1.secunet.com ([127.0.0.1])
 by localhost (mx1.secunet.com [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id y8WQ_JE5dUfy; Fri, 11 Dec 2026 10:33:22 +0100 (CET)
Received: from EXCH-01.secunet.de (rl1.secunet.de [10.32.0.231])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx1.secunet.com (Postfix) with ESMTPS id 6480C20799;
	Fri, 11 Dec 2026 10:33:22 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx1.secunet.com 6480C20799
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secunet.com;
	s=202301; t=1796981602;
	bh=CZsuIr8sbIHG7wgHyw24iKrqHa7JYz46O9JDS2ITGik=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:From;
	b=wWOn0do4/2RqW4e+6/A8kErg+3MjUJZycPLT6FTkAe/ZTETeGFvAgGlSUj+i+S6VR
	 TlzHL5BQBINE96rZnUz/uJdqxLHCTrg33dRWemj8hX4bJXbK05hClB0mq8pPwGVnii
	 qUY7lJM82tbN3i6otEwWoUw1CKwDFUnWiCYE6eXfvJu7bGe7Lp80GRbGIcjrtdvLKv
	 oV4BG5WT5qVogyZpnT8FoL9b6xisczpU3q/8cJDAK5URvBlvG4ai0LmObLhDT+yMM5
	 jzekS0iasrE8wPe/xmgY7y1veDhnQaaG89BTs6bS+jkNou7KMAcgPylCqffiwduw+x
	 1DcnUSXJ3on7w==
Received: from gauss4 (10.182.7.102) by EXCH-01.secunet.de (10.32.0.171) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.49; Fri, 11 Dec
 2026 10:33:21 +0100
Received: (nullmailer pid 919869 invoked by uid 1000);
	Fri, 11 Dec 2026 09:33:20 -0000
Date: Fri, 11 Dec 2026 10:33:20 +0100
From: Steffen Klassert <steffen.klassert@secunet.com>
To: <patchwork-bot+ipsec@kernel.org>
CC: Andrii Tereshchenko <opensource@andrii.net>,
	<herbert@gondor.apana.org.au>, <davem@davemloft.net>, <edumazet@kernel.org>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <willemdebruijn.kernel@gmail.com>,
	<horms@kernel.org>, <chopps@labn.net>, <netdev@vger.kernel.org>,
	<ipsec@lists.linux.dev>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH ipsec 0/2] xfrm: iptfs: charge shared fragments to the
 inner packet's truesize
Message-ID: <axvDYHqjEyaYyswD@gauss4>
References: <11df3eb5-b410-41bb-9198-b6c64654d029@mid.andrii.net>
 <179698140358.24203.9107844784801225244.git-patchwork-notify@kernel.org>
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
In-Reply-To: <179698140358.24203.9107844784801225244.git-patchwork-notify@kernel.org>
X-ClientProxiedBy: EXCH-04.secunet.de (10.32.0.184) To EXCH-01.secunet.de
 (10.32.0.171)

On Fri, Dec 11, 2026 at 09:30:03AM +0000, patchwork-bot+ipsec@kernel.org wrote:
> Hello:
> 
> This series was applied to klassert/ipsec.git (master)
> by Steffen Klassert <steffen.klassert@secunet.com>:
> 
> On Sat, 28 Nov 2026 19:00:42 -0700 you wrote:
> > 1/2 makes the inner packets that share the outer packet's page fragments
> > pay for them in truesize. Without it, any sender whose large packets
> > cross the tunnel can trip a WARN in skb_try_coalesce() on the receiver,
> > and receive queues hold more than they are charged for. 2/2 adds a
> > selftest.
> > 
> > Andrii Tereshchenko (2):
> >   xfrm: iptfs: charge shared fragments to the inner packet's truesize
> >   selftests: net: test the truesize of IP-TFS inner packets
> > 
> > [...]
> 
> Here is the summary with links:
>   - [1/2] xfrm: iptfs: charge shared fragments to the inner packet's truesize
>     https://git.kernel.org/klassert/ipsec/c/bc8667776337
>   - [2/2] selftests: net: test the truesize of IP-TFS inner packets
>     (no matching commit)

The bot was not quite right here, I just applied 1/2.
