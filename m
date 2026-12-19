Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797659942;
	b=YEfLvbDLNZATr1DWKuO+Dgv1XQvLZfJzr5MllVcZ5wEBs9oq49L2JE0S2DsXw82qh01C
	 vqWCE8oBG/qf6fHihPdtdL/K/TR6bmPBJcugaixTZ9TM0i9NFX1MqqxVLqUu7BU1Ryrcw
	 h2tTjm3o+ZVqvvAIC3cq/k8CUiE5iHi2btFe2rWmpmeuakGVbpUK8LCmIZyUS1f/K9BrP
	 Go3FqdeB3hbXeMssAcSqEwuPhCwOxhbrIkPJDxJ/qPplxgZD+EWc+LiMuafk0fn3PvF3d
	 EhVSrEBYiy3NIXAi5lUfh52n6pm+YSN1SjY1IDOkgB5dKEeelQ6ODJB2kEpWyKtKSsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797659942;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lpSIlZnvQFh8rt4FdrZKw6q2Yek90xBOyIpzfsb4q9s=;
	b=fALoJZH4HxGX+10exqBwOTYX6JAktpbyk8Cdf50GCxE8khfrKaaOfU3zwb53xuXqFs4I
	 BVkRU0omDOkDbpov8Gocz2maJJ5Q9OD0tKUjaJteB1xzlHR5sBGd8pDwgwTqQWPolL9la
	 3SA5QVJH2azj2vM/K3WJs+RNyOoYq6e0af5gKubBDVYUkFLpkBCFilwHohp+x1i8hzkhz
	 4ApBPco8112hyls+YgjNby+JsOGIP397lIysZi7GXVS3ZVMVuYpSYVjcG9IZdy87lMQSp
	 zqfyKGz0/0YyBDNRmOolWvhKX7C4/n7juyKjprc1ytCVU9ZFbdkpt+RDzV2SwxTkn9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=RpMEHdcG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF06F606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 05:59:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=RpMEHdcG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04A6E1F000D9;
	Sat, 19 Dec 2026 05:59:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797659942;
	bh=lpSIlZnvQFh8rt4FdrZKw6q2Yek90xBOyIpzfsb4q9s=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=RpMEHdcGzUza0wW/fHu60EB3B57jBNHm25+WK/f5+u6BaXPJTTrUK/5BSSTrfqN5+
	 tZp1CWrelPtKP3PEmR0I1ZGMnIiOWIbBtjBLPJ3aTn4424SwItdX9uOHAR7sLtXJ9l
	 oWWmyrFOXGandmgFojRGG35pCQKbJTud2a7hhuSE=
Date: Fri, 18 Dec 2026 21:59:01 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Sasha Levin <sashal@kernel.org>
Cc: Matt Porter <mporter@kernel.crashing.org>, Alexandre Bounine
 <alex.bou9@gmail.com>, linux-kernel@vger.kernel.org, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>
Subject: Re: [PATCH 1/2] rapidio/tsi721_dma: call terminate_all callbacks
 without the channel lock
Message-Id: <20261218215901.9dc6184f4a23412f59c7cce8@linux-foundation.org>
In-Reply-To: <20261218164803.3544305-1-sashal@kernel.org>
References: <20261218164803.3544305-1-sashal@kernel.org>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 18 Dec 2026 11:48:02 -0500 Sasha Levin <sashal@kernel.org> wrote:

> tsi721_terminate_all() calls the callback of each aborted descriptor
> with bdma_chan->lock held. The rio_mport_cdev callback,
> dma_xfer_callback(), calls dma_async_is_tx_complete(), which ends up in
> tsi721_tx_status() and takes the same lock again, so unbinding the
> device while a transfer is outstanding deadlocks.
> 
> Collect the descriptors under the lock, run their callbacks after
> dropping it, then put them back on the free list. Also clear active_tx
> so a later call doesn't pick up the same descriptor again.
> 
> Found with slockdep.

New toy!

We don't need it for rapidio :( Shashiko's review of this patchset
turned up a bunch of issues with these changes but click on the Review
Maps.  Nine additional pre-existing issues detected.

Sorry, but rapidio is the most bug-infested part of the kernel which I
have experience with, by a mile.

Is anyone known to actually use it?  Can we mark it broken?  The most
recent usage evidence slopbot could find was a thing from "CERN
openlab" in 2016.


