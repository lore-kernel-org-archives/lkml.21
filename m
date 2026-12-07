Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.96.220.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631727;
	b=1VMabmHY/MpsvxjTP78D7VLYBe9FOqhiSP56sE7o2/eF1SSrT44Ogxx9iOOfJnTUNdgH
	 jSbo2rLf+cDLU/mu+Gjm2tTLKUoSPXD1d7PAabZ/UIAECL03XRLfzKv4cPm59xt4z89ss
	 /PacK0q4864jgiFbY+iKVb483Ol65UuNuFb3PvLo9nasWvw6TK82sjf3j8wVUrPff7KOZ
	 kZc52KthCKrHuTbXiv0Nnbx7GkeY/1YrSX5qvBw7ZaPSbeOFf7dqtYB+YVyEgTV6GRJiC
	 WtwnNtCgkf5vFTrrpKwj6rP8CBW7hYSNtEIJVKhMK1M5uf4eQPXO8+Fcs053fzdyS/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631727;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy;
	bh=fyPfnC4PEvAmn31FpS5IYVgX7xEDcjWjBR5f6fv4PUU=;
	b=VNhyGzwGTnNZxcA/oh7yWH/JVCuJ0/MYPXZQHDk/gOHglWdlZewxRR9fZbm9mXo/xeml
	 Nibo0hLdaMU4uriIXanysLbmhvzfZEge+38H98NM8HBmO3w8TBMym8TUJGGXJGssjjU93
	 VYdX268u+fXrWOO5hjbUEasWuLmEcyy/7Usr4bJkzijDsVblj0/uDmSWhkNqKQrJcmJzR
	 fQaorxcHmk9N+QhZ8MXF+q6jW8Q/H1xFW5F1th59iGaX81IfeAmt5EDFBo0BIBs1Z1JC2
	 fsCoybNCjHzhdrwvO0JCQoAZjJncxS7pVc9s11cavGltO/8aBLL8ll3h3C92I5/fgtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=secunet.com;
	spf=pass smtp.mailfrom=secunet.com;
	dkim=pass header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=YfZ+kpk3;
	arc=none smtp.remote-ip=62.96.220.36
Received: from mx1.secunet.com (mx1.secunet.com [62.96.220.36])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE5E606A322;
	Mon,  7 Dec 2026 08:22:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DE5E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=secunet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=secunet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=YfZ+kpk3
Received: from localhost (localhost [127.0.0.1])
	by mx1.secunet.com (Postfix) with ESMTP id ED50520684;
	Mon,  7 Dec 2026 09:21:57 +0100 (CET)
X-Virus-Scanned: by secunet
Received: from mx1.secunet.com ([127.0.0.1])
 by localhost (mx1.secunet.com [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id Og3-2EqeTF_R; Mon,  7 Dec 2026 09:21:57 +0100 (CET)
Received: from EXCH-01.secunet.de (rl1.secunet.de [10.32.0.231])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx1.secunet.com (Postfix) with ESMTPS id 764CE200AC;
	Mon,  7 Dec 2026 09:21:57 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx1.secunet.com 764CE200AC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secunet.com;
	s=202301; t=1796631717;
	bh=fyPfnC4PEvAmn31FpS5IYVgX7xEDcjWjBR5f6fv4PUU=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:From;
	b=YfZ+kpk30uPcDgq7Wxs9v0ujuHxVEA0N4Te3zUejF7qLYzUaQfm8z2TMCo0+sIrv7
	 jhtKi9nMus4PM96fUPgfPHfLfnhxr1Bz/RKlmnhx7NZNCW2wLS0q+JFj7OYML/YE9W
	 sjVNQ3CskNPf6y2AnuwhJYU9+2WeTT17t+onWbHZ+H/zn7Y74lcJYoEWMgcMf50jS5
	 GCPOHgpQmZCupJAR9Ti6RoxItIVxO0RMuYlzy4PywlFhKPsPsRfY76lTJrfB/mSlwV
	 MS93tjmS9qdRaNNVUVlzct8ZkzN9T2DGgTkK9ZVRluCv3jjAk5gP0yFzsmwUHbBvOg
	 /uCWHUf8FRMOg==
Received: from gauss4 (10.182.7.102) by EXCH-01.secunet.de (10.32.0.171) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.49; Mon, 7 Dec
 2026 09:21:56 +0100
Received: (nullmailer pid 915616 invoked by uid 1000);
	Mon, 07 Dec 2026 08:21:55 -0000
Date: Mon, 7 Dec 2026 09:21:55 +0100
From: Steffen Klassert <steffen.klassert@secunet.com>
To: Andrii Tereshchenko <opensource@andrii.net>
CC: <netdev-bot+sashiko@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon
 Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>,
	<netdev@vger.kernel.org>, <ipsec@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, <syzkaller@googlegroups.com>
Subject: Re: [PATCH ipsec] xfrm: policy: avoid an undefined shift when
 testing the auth algorithm
Message-ID: <axZso7Pi0QoAzrq4@gauss4>
References: <928a3d63-eb17-4192-8952-a9a74a89c5f9@mid.andrii.net>
 <179593186284.3146.17226586054560246501@kernel.org>
 <715d488f-594d-4eac-950a-1aeabdecec1e@mid.andrii.net>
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
In-Reply-To: <715d488f-594d-4eac-950a-1aeabdecec1e@mid.andrii.net>
X-ClientProxiedBy: EXCH-04.secunet.de (10.32.0.184) To EXCH-01.secunet.de
 (10.32.0.171)

On Sun, Nov 29, 2026 at 07:05:35PM -0700, Andrii Tereshchenko wrote:
...
> Steffen, if you want the behaviour change in the git history, I'll send
> a v2 with the same code and the note moved above the --- in place of
> "no functional change".

Yes, please do it. The commit message should reflect what the
change is doing.

Thanks!
