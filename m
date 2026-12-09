Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837184;
	b=1Creop96L0JGtkjKUb6eqjh9hjXVsHmPlLQBophIu/q8awdLCqFezA/lxtwlc2goFW8p
	 Jwdto9SBozhipxjmvtwshzkBX+wAVwTQO3cjPCIpDiNWPDCOx+RqV1NdTzwn9j8HRvwEb
	 sapyuQbWB/C7FLOOlGmhpnMUsO/CiNdQ4Y87Ql1szkKxHN7YWCJo1BmhoV4WwnxGnAkyU
	 4mkayFH9bvMOlJ11BkE1B3WiP4vKX5fImznDxtQyV2QwupwSWkBMtjeZyEJEIsroXPIeO
	 GH+TiPPtS1pYWbJstTbGTbRzG//vbQB0x/QetbEloysqvVRrWpyZH/S11owXwqpKY/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=LUJHhm6b+RFGMu8jkELmp7NUgxrFhjfoB4rzIuQIzT8=;
	b=ZsDbqQitbedFUxdPdPel2fK/OsSZBgFZu8470xtkN6x7twhKukkqAnWx71OfZhpuY0Zc
	 oKs1k2fo8cag7pMgqGH7T0hefexQoSJYhPKDUwf302cGkA5A5jmIruO5L565zMeuygTNQ
	 WBjSz3CUtY4osiHAgb/tqcQlkF+cCagHtN/Yvpu3RGf7YSfym5nTZRQiPvYFXUhEwytb2
	 qtWPvZwOi/YlHI0Iy7Sg3LlWRuWXISvOKta7FtL+bBMWREN7Xgv0kmCL+kI11N5bSau/X
	 p1rntTS1M2ioPhC2SOYbv9rCl6aOuBXuWbwvBSnlOH7xCNfyFjIRAUvTJZrz7oyM1lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Q21OdKmw;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DE5A606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:26:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DE5A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Q21OdKmw
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so10076335e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:26:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796837183; x=1797441983; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LUJHhm6b+RFGMu8jkELmp7NUgxrFhjfoB4rzIuQIzT8=;
        b=Q21OdKmwlRK40rLokJHGoZAmFfraRbfF5l9bq2Wu1VU6Bw61Y0HHVK4Xos+Ajmm5YI
         FrCxUr1NdoWN/HNBlTyUEcjcwM9KzMQlLCPIx5VS+UiYHOsXAOO5w59TSmhjfCei6ZfD
         jMs84h8MoUX4yGTQ1rE250DgXubABYIP6bsxPQJAbUbe3yWkq1xEoQ2cBSyRPE4RfRMi
         bxuQ8JfcsZuS/SF1Kafpd3zX+wh0QpnTStoYnnjlF772SHdOFU7h9Axd8mu1gOVS3nYF
         PUR0waiUWw8x1EsXDoUyV41wBKbJlqHh0YCxIxPzJC2fGAXUfVRUwWvozznCBGYPETEj
         fvCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796837183; x=1797441983;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LUJHhm6b+RFGMu8jkELmp7NUgxrFhjfoB4rzIuQIzT8=;
        b=bQ+zhRP3VIejD8/75U2Wmi3V7Zux3lpu37JMyx5itrBBEsN9fp9JagnI65rCYqz4vf
         fl0loQryA6b8VuK1W6mUqxfnn+Bqdljsj9MtbIkV28QcgGuKWFQ0WZktwENfsa2UXDgW
         O6/K0HVZPl4zlDCyxo+T/uj9w72WiGOiKnP+csAOg2V3IlIoJnI4GGHfxXw2Y8feR9Up
         5Z4Z5InAmptl33PXQGsJiLEtVa3Jdksq5AafFIEsflOKZk5cA2lrZxj6aKSpXQDhjTMX
         LqgS44AKwanc5O1YQygyuJ+4w30UsHkIxb9OM/yr/DIzcFZ5qlxwIF3nVJC2MTfwRYGu
         6FuQ==
X-Forwarded-Encrypted: i=1; AL+hErHd1Nqx35+4yULnYTV+1typHhKVITirZcr2+SqiF2wAThNzb7mdv2CBuLUyld2tL3vZNxqj5kqG+H+99eE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+wM0nU6Bu1vB8kyxs8au2qE6zBqzjdEpnFabnN9rQcNa0+SxBI
	fiBg0HOC0vqVDoxXc0PpiDDLxBsiwwxPMtQnX9yILx3lHxXx3zCPAhQUC+IQ/3PpqhiAQJW9ua5
	dR2jWbrI=
X-Gm-Gg: AZFdTZdw03zHZZ8ESIcwtiC+iTv04jLu0+6sst0400GCD8nPuP9vNEidl/UKOmjW/UO
	nzoHx119llwQRrC4kjZyH6dxzVpfZr51APlp4VLWl2dZ1it7WF2i7R8VmyCvl6MqbKPPIQboM+w
	DaJJ+8/B89mMsWKgzWGSIxOT+M7zQ4kMUh0wANdSMUG/2gPQQPpxD/kPyKAaao2SdCvNxn5rEc4
	twdJj+n3euG+WaMHA4hybgmYPK5IeAbBpQ2kSlEv/vvT6P4juH/PAIy6K4j0qP5es0bzlMINO5d
	fJz6MzGs6ZlYoZeG/rzqTtVENZc46QzCIf7eMnkSNfhM/Q9r4BxaJMmhFar9y7aBB0BrGGGCJ+A
	7VMylB9EWNzKKBUGlCCu701huofyTHDk4m6siLarPaWGuLcTXFAL4T3E/SR6sZwk0wzGdKqCKav
	yKwWEBRa0Ia5dJssDRUjU+pXuyLoSuwfkJJNrnpPzrydvRhPq4a3YxP7e5Lova/YPT0C8Ok8YR0
	fEYPWOqqd/vheTA8BVIJPWmmIW1Vk2ri2nWauIunjLYqiw6FA2mPxShqT/bSq//G/Sj1J/vdbH1
	/DLGK5jmnkN5896rlgk=
X-Received: by 2002:a05:600c:8b6c:b0:4bb:6de4:2f7c with SMTP id 5b1f17b1804b1-4bc0ed5295bmr63830265e9.20.1796837182651;
        Wed, 09 Dec 2026 09:26:22 -0800 (PST)
Received: from pathway ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc19fe9e3esm2590545e9.11.2026.12.09.09.26.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:26:22 -0800 (PST)
Date: Wed, 9 Dec 2026 18:26:19 +0100
From: Petr Mladek <pmladek@suse.com>
To: Eliav Farber <farbere@amazon.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: John Ogness <john.ogness@linutronix.de>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	printk@lists.linux.dev, linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] serial: core: Don't spin for nbcon ownership with the
 port lock held
Message-ID: <axmPO4BD95aaZC1v@pathway>
References: <20261202092712.18975-1-farbere@amazon.com>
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
In-Reply-To: <20261202092712.18975-1-farbere@amazon.com>

On Wed 2026-12-02 09:27:12, Eliav Farber wrote:
> uart_port_lock() and its variants take the port lock and then spin until
> they own the nbcon console context, which synchronizes port->lock users
> against the write_atomic() callback. During a panic on another CPU the
> only acquire still allowed is a reacquire by the context that lost
> ownership, see commit 571c1ea91a73 ("printk: nbcon: Allow reacquire
> during panic"). The wrapper's acquire is not one, so it is always
> refused and the spin never ends.
> 
> A panic on another CPU only has to land between taking the port lock and
> acquiring ownership. The CPU is then left holding the port lock, and in
> the _irq and _irqsave cases with interrupts disabled, so it stops
> answering the stop IPI from panic(). Triggering a panic from a shell on
> the serial console reproduces this: a CPU enters the wrapper while the
> tty is transmitting and never leaves it. On an 8250 console the panic
> output slows to tens of milliseconds per character and never reaches the
> reboot.
> 
> Fix this by retrying with the port lock released and interrupts
> restored. __uart_port_using_nbcon() is re-tested on each attempt because
> the console can be unregistered while the lock is dropped. A caller that
> already has interrupts disabled still spins, but no longer holds the
> port lock.
> 
> This message and change were written with the help of an AI coding
> assistant. I reviewed everything, corrected a few things, and tested
> the result on arm64 hardware with an 8250 console.
> 
> Fixes: 4126f149c48b ("serial: core: Acquire nbcon context in port->lock wrapper")
> Cc: stable@vger.kernel.org
> Signed-off-by: Eliav Farber <farbere@amazon.com>
> Reviewed-by: John Ogness <john.ogness@linutronix.de>

Makes sense:

Reviewed-by: Petr Mladek <pmladek@suse.com>

Now, the question is how to get this patch into the mainline.

I could take it via the printk tree like I did with the original
commit 4126f149c48b ("serial: core: Acquire nbcon context in
port->lock wrapper").

But it touches serial core code so that it would be nice to
get at least an ack from some serial core code maintainer.
I am going to wait few more days...

Best Regards,
Petr
