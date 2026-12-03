Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294172;
	b=qgtAd6LJIvjG8/rgGbNF8An1eMk0yNgoXCZow8mEB/sX5EmmWkqZRcJXC/qhMfigvd9a
	 zdB2zNzJ8IrdmHJdPgFkVM+R1ATkmvrlwHhqK/vRe4I1I54bp8/8+fkSSqyWXtGD4KMD1
	 mREtNs1DB6RkeP7SscQurb79okDuJLgKZKSHzw4S23WHURLMQKTVtaGR35pdArQmKlqP5
	 GFHtIVt2dUrE99QMsG0chabPP+Ap/O/JbBokQ4NhrmJ083fA0wfqArQ7n1cfHN5C9bh37
	 pMESpe/ho95XyJJpxSbCiXpq8wP43gC/sSqZv8cJDPeP17MFZh6Zt/NS8uw7i49s4lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294172;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=BemmtslOCxPTxPyRABlyIh6lvXQNwO7eZNXFwzmcrME=;
	b=Q4cv2qpeoVB7LPANEn1sDGpB9CzLzKKgBuZP+0iTxN0Bzpa123OuL5zxcFWP01kSDs70
	 QqNxr9AS6I3WB+5XFUu3UmwEaRnqaA2GFxfkWba4+p6Aj0+HwPntr8Z1SE4GKyO3bukpN
	 RxCqZx4InnRxAEwJGb65Gn8H/6cYt5vCcURxTDLKAxbihJK3ZoUpJhyzX3ooXRAf1wpua
	 C9KbuHPw40VjjRSvjU1RdTu2Pf5KhIr3eiIBUh4qeA8WShx+zzDAyZI9u8RxG3L0g8JaQ
	 cGfMUYLyZKHZob3bqYtcv00UbUcQEnMurXcNiEa8v2K+xMT1/eRZby0SrMOIS4lfH5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=q4I5iBP3;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E13BD606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:36:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E13BD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=q4I5iBP3
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 218851A18FC;
	Thu,  3 Dec 2026 10:36:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E4250604ED;
	Thu,  3 Dec 2026 10:36:09 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3992411EA07BD;
	Thu, 03 Dec 2026 11:36:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796294169; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=BemmtslOCxPTxPyRABlyIh6lvXQNwO7eZNXFwzmcrME=;
	b=q4I5iBP3IKr2/Bc83F8OJdVo73UuZPV3U87+LbbfS+nMj1hXfDEm93yhHvb+w5RL2IFd6B
	80jaCR25Kz7NRuomwovme8kKio7VY1Stlcl9PDZWSPSdmhkL6TeIadljTEaixAMZzGhR/P
	XHkUTcYr6MosY30dSJ3Fa+4QX+sJXSEPwBaLdigYq4n2T7y+yb6ybWbg9/MCVI/aPxd6Em
	yKRYjlcIsfzmZZW4rYKRljD4U6tBgSMMsJwqrRl7MWUMLx0vMCwy7z6np7CSZnMTvvD4pw
	Erqlk6bSKEr6MCdHgR0Y2peagTiKjD7hp296yW0eBJJnD3AffBGyRAExJcQDIw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Ping Li <leeonion.muyu@gmail.com>
Cc: richard@nod.at,  vigneshr@ti.com,  linux-mtd@lists.infradead.org,
  linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v2 0/2] mtdchar: per-device bounce buffer policy
In-Reply-To: <20261124025722.1476247-1-leeonion.muyu@gmail.com> (Ping Li's
	message of "Tue, 24 Nov 2026 10:57:20 +0800")
References: <20261119090055.1255028-1-ping.li@horizon.auto>
	<20261124025722.1476247-1-leeonion.muyu@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 03 Dec 2026 11:36:07 +0100
Message-ID: <87ecbyk5wo.fsf@bootlin.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3

On 24/11/2026 at 10:57:20 +08, Ping Li <leeonion.muyu@gmail.com> wrote:

> This is the second revision of the RFC I sent earlier [1], following
> the discussion with Miquel [2][3].  It implements the agreed
> direction: low-level drivers decide whether they may receive
> non-linear-map buffers, and a helper applies the allocation policy
> accordingly.

I'm mostly fine with the approach, could you add one or ideally several
users in v3 (not RFC)?

Please also Cc all the mtd maintainers using b4 or get_maintainers.pl.

Thanks,
Miqu=C3=A8l
