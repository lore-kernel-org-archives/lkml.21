Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664251;
	b=O0JRBUKX9uxqcYmHz1bUc+3hk8D6Uemt3VBxRT3uyC+2fPwIFmgqtYmxgR6LUr4hWYXF
	 DA1pXOj5pnmI+na5G/NLAzyDEXizqx2icKhcj/OihNBCKg1xga/kglqXA65asthB1wna5
	 CBGOeKG6RWPBN1qWqrCqfo/qzS4YpuKNSoc7FSk9mpR9KN7Ya+7c4sPONdgBZ6BpzA8ZD
	 2azUPpNN/D2JoZu+qdnKNp+3W/gEZKKeRcaEStZiNJECaKQkbWenTINY8AZglHn5ykMCb
	 Rmg8d2dnfOAx4G2OVa01ZnlXaNUgPWOhR6NmNxFCwZypQmNj7Yb/3mGjgnLYfDR8JVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664251;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=2yApBmV8Opdr0mjI+gfyKqy4Uzk891hMY0CjO63KXmQ=;
	b=hjjZciEoZGdkBJgMCNfwInUO5wJGYTyvNJ9ZoThsKOfbdIGtju9KBHtAyjhgVu09t2fA
	 iIilIT8NdNHUrEQumFCD2SDMllMJqKYB2YBXLhUFbwOfGeCGqLkwefn4fPTgi3mcWabFL
	 GZWBEIKLdFr55F3+xc1GmyQ8YR/42AgzBHb7eiKmYStjUuETfIBstnuVEcaMs9gLbCXuW
	 4iGPbCJFW0dhs3OnKsxn+ytZdnFQJey/qgKdlDAuTl08LRe4rJDySIB0qFnxFpJcittqk
	 Nxn9rJuDNlNiGi+dUJfqiqpdmhDrLlZMhovFzBh3MUmHcR2UwUPHREKfuGsohhkItwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=dWwR3VBr;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=fU+JVG3F;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 280CB606A321;
	Mon,  7 Dec 2026 17:24:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 280CB606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=dWwR3VBr;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=fU+JVG3F
Date: Mon, 7 Dec 2026 18:24:05 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796664247;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=2yApBmV8Opdr0mjI+gfyKqy4Uzk891hMY0CjO63KXmQ=;
	b=dWwR3VBrT+IAyVIYpdnvdFp61UNNLEK9IrW+moTp+y9S7fjo/BLoAgLRbcLixe4Uah4ltE
	DoE2hkuHSyfget3iqgbMPGFICGtgegLoh0TZpBogwPsrLXQzHOl637J8Ib4AEmn1X26BTW
	GEKzeZO8pjIpjPB5wltMTpw5v7dKxom12lwQZDE1ns0TSt4b1m5QLJAlfZcvI/91krKG+q
	Hz0C5CtuXrFosDawfA4rDk0m589/G5EzJlBq8Q+YtQAkcOWoNzFYjH73gMJmN9d8Bx2F24
	hfVOi725tn+qANn/gCAXS07c9WLrMkJjN1PkcVxLVuWZuxX8/1OvNrnyLUj/EA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796664247;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=2yApBmV8Opdr0mjI+gfyKqy4Uzk891hMY0CjO63KXmQ=;
	b=fU+JVG3F31gri6s87Ivm9dOHwmYjhyPS5AIEs4N6A5T2bYtIH8T3MHbJsyhnuEi00O21+2
	JXCRMhrFFwXIXTAg==
From: "Ahmed S. Darwish" <darwi@linutronix.de>
To: Zixin Wang <w1355457260@gmail.com>
Cc: linux-doc@vger.kernel.org, linux-rt-devel@lists.linux.dev,
	bigeasy@linutronix.de, frederic@kernel.org,
	john.ogness@linutronix.de, clrkwllms@kernel.org,
	rostedt@goodmis.org, corbet@lwn.net, wagi@monom.org,
	atomlin@atomlin.com, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8] Documentation: real-time: Add runtime tuning guide
Message-ID: <axbrtasNDcyFrK6G@lx-t490>
References: <20261201092418.804018-1-w1355457260@gmail.com>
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
In-Reply-To: <20261201092418.804018-1-w1355457260@gmail.com>

On Tue, 01 Dec 2026, Zixin Wang wrote:
> v7 -> v8:
>   - Set CONFIG_RCU_NOCB_CPU to expectation enabled and severity low,
>     as suggested by Ahmed S. Darwish.
>   - Add a four-CPU PREEMPT_RT CPU isolation example, as suggested by
>     Ahmed S. Darwish.
>   - Drop the Reviewed-by carried over from v6, since the patch has
>     changed since that review; please re-review.
>

Thanks a lot for incorporating all the feedback.

Reviewed-by: Ahmed S. Darwish <darwi@linutronix.de>
