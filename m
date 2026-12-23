Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798041075;
	b=iefUXkd/Vtx43g62gvPGkGHRAEIhyjC+vhblExUyvCg2zwHQvBP2u11shidOjvUNz2md
	 Q5/LppoepB6YhkQFqXwzo2ojVRXm70+gwDQl6M6Ower91P5fRhtbZgTgV8QswdVP/8MiA
	 vrIW031NDMKL/R6RtHNl1lw18A3yRRIb+2fPFyoTFfkV5erh7ctnjsiRIVyCw8IXr8Z+v
	 NhJAFx77zGNBJZp8ithBVbZCs18QY+pjBiFEhcsI7Te9Jhx0lnATUzCh0mtiRLCfYlJG3
	 xuILM9PB1NuFnyJzVv6jUCTkfL3LgOCfmXayPssJNjsGxss4usBuyQZy4NcK6ouGWQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798041075;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=N+aZq2+S6xe8fGIdhd02KCrm2OOQGOs+9BrM/H4Oyxk=;
	b=UDvD66IF1W7h8qZ1iOYPPEh3DYG9CwJFggxDRvkzFOLGkFbXdWQTtYCm1EAvw/BK6AyR
	 1ibp6syype3FUCYTggs/9OEnEjxO7cUIspYpOokk/sSgFN/uBpQbHLmnVlhhcxXtH4tGW
	 zBJVysKWp7TY/y2P2AlnCI3ERqONH9wxPYyU9QvRahri0uI6OugV15xPQhljtuInr3o7d
	 q7AWFjbdVbYY0vdDj1+mYheMGiIs4nW3eOc50szMAHiaBHJltx6aFTqsGYAqxICJFqm4u
	 tt0M5GMh2QiU99aMQaA7ZrdIoHPFt1omVhqDXyUxANin9tmMu78pEpct1CcD7ETDvXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b="iamXZ7/K";
	arc=none smtp.remote-ip=160.30.148.34
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB1DF606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 15:51:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB1DF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=iamXZ7/K
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jvc0n6RkHz4yjSf;
	Wed, 23 Dec 2026 23:51:05 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1798041065;
	bh=N+aZq2+S6xe8fGIdhd02KCrm2OOQGOs+9BrM/H4Oyxk=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=iamXZ7/KwDEXttWCA4EyUsO1c9KnjiPvbKxRfcWjolLFZhkf2HBNatbiTxQ0Suwlp
	 kKo3KgS5ROYH1V0KQi7mZ/Yy2pT9cS1uOkWxSGTdAv0ItE6F8M6lPcrilBKvKte9IV
	 jjpTk3VMUbcgZAajPzKP1BcR7ITDkh0zmuAZ6Shz5PwMG+r5stYH0XdI1SxPVY5h0W
	 uZccAnbXviBfBSWM4eg4z0ugToHTcPjIaZuwdnTVefWTBF14DkztSXZGLbVahbGM20
	 sPUuDVUM41WQra+smtVPiY1uVVe6pd6hpMa31/uqoTjAg6qaxhkx6aoYkR06oJELoW
	 CTaNFYW7HGrYw==
Received: from xaxapp02.zte.com.cn ([10.88.97.241])
	by mse-fl1.zte.com.cn with SMTP id 6BNFoxXY021264;
	Wed, 23 Dec 2026 23:51:00 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp05[null])
	by mapi (Zmail) with MAPI id mid32;
	Wed, 23 Dec 2026 23:51:02 +0800 (CST)
X-Zmail-TransId: 2afc6b2bede675f-bb51e
X-Mailer: Zmail v1.0
Message-ID: <20261223235102004sEuiSCT_yLGiUmxgHLuIB@zte.com.cn>
In-Reply-To: <87qzf8591t.fsf@bootlin.com>
References: 20261223161004657gyVckPsdFLDs0A5D6h7wo@zte.com.cn,87qzf8591t.fsf@bootlin.com
Date: Wed, 23 Dec 2026 23:51:02 +0800 (CST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <miquel.raynal@bootlin.com>
Cc: <richard@nod.at>, <vigneshr@ti.com>, <linux-mtd@lists.infradead.org>,
        <linux-kernel@vger.kernel.org>, <aambrozewicz@nvidia.com>
Subject: =?UTF-8?B?UmU6IFtQQVRDSCAwLzNdIG10ZDogZml4IGRhdGEgY29ycnVwdGlvbiBpbiBwc3RvcmUsIG10ZHN3YXAsIGFuZCByYXduYW5k?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6BNFoxXY021264
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Wed, 23 Dec 2026 23:51:06 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2BEDE9.001/4jvc0n6RkHz4yjSf

Hi Miquel,

> I don't remember why I discarded it. Please resend indeed if you
> consider that there was no comment to address on it.

There were no review comments on 2/3, and no code changes. I am
resending it as a standalone patch now.

Thanks,
Shao
