Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428036;
	b=xBNg9LY2X5+Hd/Ld2VOIUu/ECee7UWWEmIN6ImRCoypJNUoonMdA50K9GuCJVWXerPe3
	 Kk19Jh7guw+o+mKMtggO3qnwj9gJjIs92aBAIo/73J3JePkGlTNSpuWggJvDLtRCiKbaZ
	 Pj6k3FsNpZEEv+pyeMIlBM1KZpZADSK+uyxs7RdAUAHdM6uud0xfKPAcZkmdnVk750Ok1
	 h+AwSp6Xm0hYxkKczM2iKH1mj0/CsR1YTiOXscloCQyIonk5Tkg4on38L+ECnRQTzDXgp
	 uADO5IJLCUXdSyh9/rSyMSUebkvJpiM7bRpJ7kkTsW7RHYxN52BbxIHiFI5s9Jd9I3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428036;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=JH/cBTKByKFoBlcjJe956eEFLJZNNxFWmJlen55plw4=;
	b=SJmWIXpiWh63n6Qxy++DV1CvWvDpAAktOWIdpu/dDj+9Gtpn7q/avwPU/N4mwu/+MvVW
	 jbAle69Ra5tOtTECx6btOJQdtbr8vROK8Boyfu+ZAfsXM79ivmxAf+64VhefzMmb93XIt
	 bG8O8vmGtjPFwhHOPLlI1rVaIEYVo0HmMHa222RtDN5NSamOam+gPs0UEe8HRBPUcrwrk
	 OijDGXaF4fqKNOiihF7GpQXaUDJ0OheDYIMD4NmEEbZZ+Y+1DbvXSVjFFzPkyZirW+gMq
	 WsC7IOq1vQqNgdOuPCmB9MiHUKmYgljdOyTt54Dt+Pf0o8320Frfnfi7ozfGH4viz8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=giv0DUyk;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=UHrFEG+Q;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F644606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:33:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F644606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=giv0DUyk;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=UHrFEG+Q
Date: Wed, 16 Dec 2026 14:33:49 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797428031;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=JH/cBTKByKFoBlcjJe956eEFLJZNNxFWmJlen55plw4=;
	b=giv0DUyk5I6If/HTRxrwLDOcgepq8CUEsrX2ZhS+R63N+jgK0hkNpk983kk7H2K2Y98oL7
	IXfjAiTVLtiIKRnq/obl9349csVWuROB2LzJY+e4ShViq5+cQAxgBTUt418QX7DP8KSxZ1
	IfigQZk/qraLRjuFLUN0fMm+xrSzYczNXtUSgm/b3W1zMwIctuJUYMqn8C743kOE8m5/gm
	6Z50jBKr8aBv6ZIhyqHwMs4YTgTOHNHUogly4tNU0yk77NZy+emPHX+YHe/Ky0Xx1CA872
	EzESPZfyAc3qlLpic0TgoGfDzt6Ha9DkVfQ+Ozx6WNNfM5YOnDswrG/ZTdimrw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797428031;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=JH/cBTKByKFoBlcjJe956eEFLJZNNxFWmJlen55plw4=;
	b=UHrFEG+QljXGjp5oqhEVxCB1g/MOMk3sUdtvTzoJrg2Zl6sfPQp7Ob2+wDvlrLNEG5VgdE
	bQRwLyMQw1N1BQAg==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Michael Schanne <mschanne@kns.com>,
	Thomas Gleixner <tglx@linutronix.de>,
	Steven Rostedt <rostedt@goodmis.org>,
	Chris Packham <chris.packham@alliedtelesis.co.nz>,
	Todd Leitzel <tleitzel@kns.com>
Subject: Re: [PATCH v4] Revert "uio: use threaded interrupts"
Message-ID: <20261216133349.kNtmYUYV@linutronix.de>
References: <20261125163554.aO63UBKf@linutronix.de>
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
Content-Disposition: inline
In-Reply-To: <20261125163554.aO63UBKf@linutronix.de>

On 2026-11-25 17:35:55 [+0100], To linux-rt-devel@lists.linux.dev wrote:
> From: Michael Schanne <mschanne@kns.com>
> 
> This reverts commit f8a27dfa4b82d442af1c0645a5acc70cc97c67f6.
> 
> The patch claims to fix the issue with nested interrupts by using
> request_threaded_irq(). Should an IRQ be nested, then __setup_irq() will
> overwrite the primary handler, and the submitted uio_interrupt_handler()
> will not be called (only the threaded handler).
> On non-nested interrupts, both handlers are installed and work
> properly. In forced threaded environments, such as PREEMPT_RT, it
> results in two threads, adding additional overhead.
> 
> Therefore revert the change.
> 
> Fixes: f8a27dfa4b82d ("uio: use threaded interrupts")
> Signed-off-by: Michael Schanne <mschanne@kns.com>
> Acked-by: Chris Packham <chris.packham@alliedtelesis.co.nz>
> Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
> Signed-off-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

Greg, could you please apply this one?

Sebastian
