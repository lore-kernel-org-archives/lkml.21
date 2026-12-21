Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797853387;
	b=dqh0nVrpXWAn4sgn/iPKCVXj9W7Ah+Zqt8osPShzbGXD1QtLaUYMjoLnH5nUO2pSUmuu
	 SYS5abWYlARmjqe7fzisldSSGWl89qO57ZSsxR8jo3bYI6JEYZB3kSRjqmoEhtKV5Cngw
	 INy307UG1AgdEsu2Ks85Qpm/dCb0BY0fkdPHdQche5gbScmDGMbGKdD/gWSuPJsFfSoYR
	 jDqXEHqnk1xZKOUSZ31qOtdmfBhnNAq5ehSrnK25i6pyq1cVUIEsrT4+SXmJi2/OOsSW0
	 5a5bcfaumT2wVnn/FV9mKptJy5NZZ1iPrK9/bl29LcXBiNnzFxWgP7crTWnpSFqew6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853387;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=w7VvacIUqXfrAo2n3FBw8nhTwbGWrv8DtuDkkLqAQ4M=;
	b=i7RhAR2YXecDEiV3j+2uc+McQgZFicubp07hdr8P8ZZe2isZnISd5SPhSyltUNQ9DE3J
	 UZ39C1oOoEJGHMFsQlEpmJ7j35SzAwrAkq27c0am5ja65xkfrPKlysb9WiMbSotssFQKG
	 XyciCU7e7YAo0Hw4N8AH9ZvvrEOMdyxwjH0Kz2OBrGDD9afiSl2KBc47+oQUcZh+Ms2D1
	 wpBrSluy/bSz9dqP36YM+huTgIYfBbNVtpu65wJlF29mkOdHv7WKd56n/vsw4d3HjIdCh
	 OPhxypLJTzucrtjrBPvJAfsiKVP05iU2M/neNHexXQ5v31W/wQ6fj+efyux0Rwjzwyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=MC41CJWj;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=suEHfhUn;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35DC7606A31A;
	Mon, 21 Dec 2026 11:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35DC7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=MC41CJWj;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=suEHfhUn
Date: Mon, 21 Dec 2026 12:43:03 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797853384;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=w7VvacIUqXfrAo2n3FBw8nhTwbGWrv8DtuDkkLqAQ4M=;
	b=MC41CJWjn1bEg7nzf0aIl0MJtC3BXB4snq3yUU5gvQc0Kl+Eeh9ePFmnGj69KF37qMMUJj
	OLxdv9EglqeeKqeJkfIuTE1wjdIMeVMV6wrHM+JnALif87wYSkqH6og41yxryUC9xJRKfO
	UMVHv+2O5hW3dzdp95qoyEXjD6aMO2ywIaMKRkVdNQaSP5rhGorMbTzfQVZ3pWilW+r0TQ
	32ImAVU+g0nHBhj+igYY6Axhyt6KBEDjpdFUTR5XelNudAg8lWImbYi6MpETAX99uEicyE
	o3dbtuRXvhr2Jq2n0rXt8RbRS7ZZIpfOkSgVnjB24Np5Hs173u0ltxzcF9tcuA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797853384;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=w7VvacIUqXfrAo2n3FBw8nhTwbGWrv8DtuDkkLqAQ4M=;
	b=suEHfhUnVSzNSP1e0691ypE+KEGOAb5a6wXzPgw9GfRKaTRK1WuKqK2MWBIb/U2PbPSjGi
	x+cGZ2osVLiPaoAg==
From: "Ahmed S. Darwish" <darwi@linutronix.de>
To: bigeasy@linutronix.de, frederic@kernel.org, john.ogness@linutronix.de,
	clrkwllms@kernel.org, rostedt@goodmis.org
Cc: Zixin Wang <w1355457260@gmail.com>, corbet@lwn.net, wagi@monom.org,
	atomlin@atomlin.com, linux-doc@vger.kernel.org,
	linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8] Documentation: real-time: Add runtime tuning guide
Message-ID: <aykQx6J7LONT-M67@lx-t490>
References: <20261201092418.804018-1-w1355457260@gmail.com>
 <axbrtasNDcyFrK6G@lx-t490>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axbrtasNDcyFrK6G@lx-t490>

Hi,

On Mon, 07 Dec 2026, Ahmed S. Darwish wrote:
>
> On Tue, 01 Dec 2026, Zixin Wang wrote:
> > v7 -> v8:
> >   - Set CONFIG_RCU_NOCB_CPU to expectation enabled and severity low,
> >     as suggested by Ahmed S. Darwish.
> >   - Add a four-CPU PREEMPT_RT CPU isolation example, as suggested by
> >     Ahmed S. Darwish.
> >   - Drop the Reviewed-by carried over from v6, since the patch has
> >     changed since that review; please re-review.
> >
>
> Thanks a lot for incorporating all the feedback.
>
> Reviewed-by: Ahmed S. Darwish <darwi@linutronix.de>

For the people at "To:", will this be merged somewhere?

I have some patches I'd like to submit on top.

Thanks!
Ahmed
