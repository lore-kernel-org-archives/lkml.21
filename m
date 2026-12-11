Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007209;
	b=v2cqG0TzO6q6pebyoKytLGtwstIacwNbDWOitf8FSqNcGpSxoSL2LjyKBpy6ijL1zQWY
	 SuNbtYHdpibJMSfEX0752nUze9DYWgTyubaqZ1kEASnBR750qhgMK4LZfgFvkZmfOtCyc
	 XBJyhogqV5RQjHrHMsp9kEUsmYUoJQJt2x2a44zri8bXQdyJdFhSNI8Q3FHkowQaHnsN/
	 UnOXnh+mpagmhBCzuwFmRedIwrzEdDeAPNMi1bOagr87NHO0ZmKiplxK1Y9HQ3D/mKnNW
	 GLNNui6CwAynABkbI7sRNKW4X5naY0yDAK1rnktmSdxXNMbVVbn7VNitrCTd6XxohEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=61eMld7B4WCNGb87QqnrgU367NdDg3KhZp92+lgiBTY=;
	b=JbTOb33GEw7oW07H7xc0/Xhe/0teljBhux83kvdAOYrNmdK+IRBp/gZzTm7P8j+xs4jk
	 JaKPbpsc5qzy5okO3D6PCzu+5tESMXaKSkH1i+rY4UF27iXQrkI0RMRyimtvxOQTAUbs8
	 gMRDpWk0FABTjJ+zvzUWVFNmWaudO7NbqrFLjfMSx93brZD7b5/96DYHw50EwnEGubyNA
	 dOktUQ0gJ1uUkr5ovJlvoDdh2wm8G34EWwvgZM6GhhaSMJRuJjSppmzBOLBOghtmOsjz7
	 Ai8i9OFIjwbopJbNzSD3NNeNPnNOMBPSmv7qBBeb8utlewaRL+/vDqaB4EhN4NFgAIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=PHaQGVNa;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A94AA606A6A0
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:40:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A94AA606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=PHaQGVNa
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmFfw1Yv6z1XMYJh;
	Fri, 11 Dec 2026 16:40:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797007207; x=1799599208; bh=61eMld7B4WCNGb87QqnrgU36
	7NdDg3KhZp92+lgiBTY=; b=PHaQGVNaUFap+3h65HP1fDv48cX3Bu/ThW/VqU77
	KNEwR1+0tv1h+CNKFxvIzzEDlTlsfgpDvTDVc42ek0CumLvkdaWvwGS7kcVjkP9Y
	SOpxXzHbkdNfc7/0h3g6uOeTemNA4QnK13YDzDIBsSfSqtEg+hy6SgAtxR5GQQuP
	P9ggOFVqXO93Lbpk9KsGr2GGWBKyqBkgJ1bdUAB5N85/csNwAKPGn5HEkBR+0hQ3
	pQTCwC0+c/5akF3jxm4eWpn0YWSbXT5y0dHqXJjvSa6pw5k2AbCgokk02nnYzaCh
	+1UX9Bhu8pFIHLlZM3WolpMQfKpB/LhPhP7P/0W8nW/Ckw==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id Uloo4Hc7cKAh; Fri, 11 Dec 2026 16:40:07 +0000 (UTC)
Received: from [100.80.227.187] (unknown [104.135.182.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmFft6znNz1XMYJK;
	Fri, 11 Dec 2026 16:40:06 +0000 (UTC)
Message-ID: <479c5815-c498-4c52-bbce-ebb1faf96f3d@acm.org>
Date: Fri, 11 Dec 2026 08:40:06 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] fs: fix sparse warnings in fs/filesystems.c
To: Ben Dooks <ben.dooks@codethink.co.uk>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <20261206214429.50817-1-mjguzik@gmail.com>
 <axwZuFe_PVDj22yi@infradead.org>
 <8a2c69ff-3133-42b9-a03c-1ab4ec1bebed@acm.org>
 <60c8678c-8945-481e-9b98-39decf449b33@codethink.co.uk>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <60c8678c-8945-481e-9b98-39decf449b33@codethink.co.uk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 8:36 AM, Ben Dooks wrote:
> Is this where dev is currently working? I was wondering if I could
> submit the va-arg work I was doing here?

Contributions for sparse are welcome. When posting a patch to the
linux-sparse mailing list, please include an analysis for the Linux
kernel of the number of new and removed warnings for an allmodconfig
build of the kernel.

Thanks,

Bart.


