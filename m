Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523727;
	b=egw2jzJ1BshrR8ss+O6qApu8YJ2atxyGsVT4qGbuYuJLBYV6IyixFKIpbs6TjFik78Hd
	 H89yyNiLbtL5oGYBXH1d2rYglVSHhyg9vKHCW3dQSTThLPEOjuiTkkd027eeN5nIG/2Fh
	 ca43bVhOeaDgxLxxS0/mQj82f5CMIMeE2xsyVUJDFWXWURtj8cC0mANoQDjAkPMW0XUaY
	 tdA92jBWbdVfr6TzD4t6IeF4xJTBBa6YrWViNcmze4WtUKg1w3X2RkfIqQnMSEbCDfY+X
	 9FW7MaqAqe/xHsc2C/eOkLcObfw+3bk7e7dKC1f+EVlMtkGvPQSeQl/jhtbIWTj9X3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523727;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=OOR17qYb5OKwa9GpzafBvuEtxNZn85ERtGzF7X97aG4=;
	b=iG8NyPRsIFULpso3SHkb9BevKpDNnYmebTsjJ6CUbt/FW/8RxtQIXySbJ+mp6oj0mNqD
	 Q/dLyhNRbjRa8j1Em1Dpa0q3k1OGIr+U3IRq3Wn1zopqtuKiPR4cQA2SIXhJztMYcf+Qu
	 ERve3Bysn48A/YeRvUi20FydYm/Ce4VpW5GMqKZcHtGrlZhib4+NWc24gLWumLJKkbBwR
	 b4/gKWx983ktkomn19m4XSHOwb9LE4DNtPyIQbZiDl81QAi7njcK+O6B+pRpvI++X1c1w
	 H9tpqNmD2FFF5rYuyAA9BZckkSqoVHiE8bg2lc1SsiY55Zw+5ZS58Z752XZU4LZpACQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=XyGnQPOn;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=G9z8AtG4;
	arc=none smtp.remote-ip=202.12.124.141
Received: from flow-b6-smtp.messagingengine.com (flow-b6-smtp.messagingengine.com [202.12.124.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73A18606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:08:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73A18606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=XyGnQPOn;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=G9z8AtG4
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id E4AA51300250
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:08:46 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Thu, 17 Dec 2026 11:08:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797523725;
	 x=1797527325; bh=OOR17qYb5OKwa9GpzafBvuEtxNZn85ERtGzF7X97aG4=; b=
	XyGnQPOnP3/u3OV464sndUgK6DeW5aoBdNN3Xq0RpjU3xdZoXeNoNzIXhBcKc8zk
	rMvZbQSdA0+SSioQibld/K0gVWpMmSX8VU2z3geEDJc7xGuDXP5wPtw+vY8YOnE/
	36RQP9p1AKoN70zC3KWgU4NyzDT1UyVgyHuvPcUGOpygj6R1mfGB8hIY1yXX2KT+
	UwLquy4aQyXQnk1qqD0bfIAHk29dU115f+p7lAaCTCVOgbMYGza5ZbJoKE0Kx/ig
	BlxpXDILXA/9q9L8tCq95AIOYFGvjl+LtLX1ivwN2YYEd1RvyfL60sVUQFOiVynD
	ZRUKYYps1YgwlHxXMFUtIA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797523725; x=
	1797527325; bh=OOR17qYb5OKwa9GpzafBvuEtxNZn85ERtGzF7X97aG4=; b=G
	9z8AtG4tzQkE2b6bqXGw8iO5ArFqr1O2sU3k6tvZuZWaldeAvtwesFFsFZan/OL4
	WZQzRBSrt/L1VaZr90kQUhHu7dGDw1onacgVf4FE/vQ8rzrh7kt/b143cYI20xA+
	hKKU4CCX0ws7qmxU7CZPV5ok+Gp48iqjc5ni7jlOQmd9rbAokq2On6q29zRM+3vg
	iJq8uiXRS57aXZdRhEkJvMzUcPiO30rW+bC/s8VaT1Q3jer5Z21s637kQqUeEPZJ
	BOn+lelyZonYbThxVGGnJYGEf714KeGXn8ZDckCFkamPs48BW5GdktIzB1EM46d8
	PX0AL2CZ0LGfucqaj+Hlg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797523725; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:kZXmsGsgFAQ20GSOcQQ759/1V2aMoFE1zjiWYleBLnJtWpI
	JfhkBOLPjhi10yUeFw6Hh+AuL9YsDL2XpJJM5b7wHHhG4x85pt1cvJRrdaodWvvI
	U4hgsV7JAmP72OztTMXfPTOddK7CfjVMwnx2WJciBChgCd91NAxY815A95DTqDoe
	6HQgMdnw4oeGl1/rYuwpGxlzxbiw8G3MXu1EmNh12L4aC6OArdMvldlQv/kxUtPa
	DyNO6ar4asguzlAgz5geBAzfKClTM5j2rFCUOukfWeps+HuY48nDVTvkG9DTNG0D
	uuVII5+NdZzLkYsGmUV7DC/VlaxwvxC490jkjow==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:cqQaw/fPqN5VM6hOM4GJJee4ZsiFFYdojP/3tq3iLvE=:RFkGT8y+ELjEGBJ9H7ft6QXV2hW2g+djb6GD09x4A94=;
X-ME-Sender: <xms:DQkka6xIYiq7PXPC5G9CnmVkla0nvNi7e-5hdP-QvFNYnZI7DZx5uA>
    <xme:DQkkaxFNQlu66JzVc-eVD22jv_Dy9NEk6nuQrSTB8uohJc2VP4GyeukHCZPZd0Lws
    tilrBFkifiB7VZOSsriwbs-LK3-UVSHmqn4kDlyi9o4PsaC75tzpXUT>
X-ME-Proxy-Cause: dmFkZTEGwDwpHbBcCJ76iK/dIYskuMV4akk1qIAgYC6BPlk6xON2Bm2fQpKNkGwEpkE8OM
    dEo82B6/flv17GSVG8VFcoeiINrhXjXzTIUaJeMhEegPLwshrO5h3uEIPyqJFtRCOL2LUS
    LR2Km3Txml8Mw/ctIoQBOWB2YK8whkIQzuSbsYbHLLRMdvl2lquyGEeN4hcMJ0bhwJjQdp
    Q8zsIJtRMkaBuDKgMb5pziIUAS/GIaDjHE3qlp+rVvyVCFFYS3fyOep/Fo0DxdOGLQtUxv
    5XYERWoMI+r2WAxkGEBanwHNyqpJGNieUU2sC2eKagJUH1QdXZYha45m2ZL4FHnIal6rKL
    62pwpK8loIwyJdGr9nPxDzzGCDVI6hTP+13MlVNhI/40XChjbsyC6W0HP//hrerC2bfOFr
    jKaQcm5Wq0xEk/ncGHjtLyozVY3uxp+44wmEa6oNX7+BS3GG0yZdZaGcoGhUwooFgAtulf
    4eyepJhDYcz6XrrRE8wpgequkY8owWPesZvUe6+Xrd51sgGGVwP9jsdqhJNIU1IA63f9wP
    4g0S9iHaSS7KIu4tDmrzjyHcfq3dClJ6dZEBcwYt439m60FwoCZk3/VPwDM+KXZCYk20PI
    3PPRZJZWC9Q4fHt9h31JlXrYnjBY+t12BxnXlgpxk43k5plIsyH4h9Ci9BQg
X-ME-Proxy: <xmx:DQkka5IQKHPwiuU3FxeAALw_2ZX8fOGDw4olzojIGGKmF1dnJ47wBQ>
    <xmx:DQkka6rQFDDAPlIXqTWkMRJZwtLSF_PPegYWFDswpXQlDm69PNNqhg>
    <xmx:DQkkawxmDCCrCxBIBKh-1CUEELEckgKzDRplNHWNxPJ6hmfOUOwmlg>
    <xmx:DQkka-tInw0MLDSGN9OAuflXaUOl-aOZOBZIEDuDSM9TO8CgRfPClQ>
    <xmx:DQkka34yIhGJR6Et71W5BdLa6Hu-Y4BbOT-GSxKtWQMPq-40JdtqHgsb>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 1EFA8B6006F; Thu, 17 Dec 2026 11:08:45 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A_MR-yNkAS_-
Date: Thu, 17 Dec 2026 11:08:24 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Daan De Meyer" <daan@amutable.com>
Cc: "Jens Axboe" <axboe@kernel.dk>, "Christian Brauner" <brauner@kernel.org>,
 "Daan De Meyer" <daan.j.demeyer@gmail.com>, linux-block@vger.kernel.org,
 linux-kernel@vger.kernel.org, nbd@other.debian.org,
 "Christoph Hellwig" <hch@infradead.org>,
 "Bart Van Assche" <bvanassche@acm.org>,
 "Shin'ichiro Kawasaki" <shinichiro.kawasaki@wdc.com>, stable@vger.kernel.org
Message-Id: <1797494506.d721b5d09781@bacik.io>
In-Reply-To: 
 <20261023-b4-loop-nbd-stale-partitions-v4-2-2baf05e4b2cb@amutable.com>
References: 
 <20261023-b4-loop-nbd-stale-partitions-v4-0-2baf05e4b2cb@amutable.com>
 <20261023-b4-loop-nbd-stale-partitions-v4-2-2baf05e4b2cb@amutable.com>
Subject: Re: [PATCH v4 2/2] nbd: drop stale partitions on NBD_CLEAR_SOCK
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, Oct 23, 2026 at 09:47:21AM +0200, Daan De Meyer wrote:
> With the default max_part=16 they linger until the next
> connect sets GD_NEED_PART_SCAN again. With max_part=0 nothing ever sets
> it, so they are never removed at all, even though nbd does not set
> GENHD_FL_NO_PART and partitions can therefore still be added with BLKPG.

I only get this with max_part=0, otherwise nbd_open()
sets GD_NEED_PART_SCAN and they're gone after the next open.  With
max_part=0 your patch fixes it for me, so can you just change the message?

The loop patch doesn't apply anymore, because d4fabede1da0 ("loop: remove
support for swapping loop fds") in linux-next took LOOP_CHANGE_FD out.  Can
you resend this one alone?

Acked-by: Josef Bacik <josef@bacik.io>

Thanks,

Josef
