Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428268;
	b=Mfy3iXFSYY+I+GdQAw4m0qhoCByz+D9o+4QCVSA1jGFCjWLcPPitg3c62YKbTFKdGvbr
	 Kb9cw81VLaTi4WE2Alj1scRbBZgPRWZfW/UuAil0EiDOO4xbkqqT0hoAIFvH6Jz/E9tyl
	 Lm98YczdHPL1fpzGzB4UL8Ue5OTJnPkqhx6aWyp6zcMBrBAkeJg6lRV5d5hfRQLZYz6Xt
	 Bszs2r6tBoTtlYJ4YRqCGEBHFoyy/osJcNZbOVEHuuj6iR9eJvrLKdyGUNzb+/FvlAXav
	 EsoDo37E0mIW6a026dd+cs9tOyyvUomssl9hCIHD3YtCLQyORls+lglGhPyccwVlr+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=iHzbWMot93NOndO6ZHss4fDzwqYotGRdEimtMGS7E50=;
	b=GaivJiBfX93p74eOQP8vMRKWK342Mtw0p0QAZcpkGtS2vLKBZ+mbx1LyxCnlHOuDZhQg
	 0GwVpLLrAsEIHJLMJMOV0BLzBpg3XOzeWRJsJJW+C1DC3grtvKn1O6sDRkEni+0mapAee
	 mFodSRSKjYrwjxjEno3WWx0d8of4C61SuEIQi99AaPjZY5IcdCaf/o0SLEt1GbGgScA11
	 k+0fXd4tF5BqD1OI0a6br7H3ECfrEiD8XIBo7VCXDO5qlXfRm0XEGgiW+hiNGyqDpB3BQ
	 YTWgmxYQyZQgVtspUjgITog0fCJNOk6ELBMiWJ25Kei7qaUUctrf15OwnjOhgWiz9+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="TrCgODZ/";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DACDA606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:37:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DACDA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=TrCgODZ/
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so16636375e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:37:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797428266; x=1798033066; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iHzbWMot93NOndO6ZHss4fDzwqYotGRdEimtMGS7E50=;
        b=TrCgODZ/VvAYjwFrySgkgI1SUwUIh2Xa3H7qN5FJ5EQrLANPWkObeYt0h8nW9Tmgqb
         sIvKH6H5X3dspJHkRgLKSMCh+/e1fExuxD0FkY5Ohrn/kjwn368Ny3cvHX+fBRy/U7gI
         GkLWCADXnGmA+e0KUj2uGdDhsPu2ZG/exyu71HPSZ9DuSnMCkJNgQuEPE3pRJdc404ec
         zsaQy1kJJXeM/r3yrZYGDAUqosLy+rJm3lgn/mFhsXu+3gsTHZLtw6HFScg7RKdIYSiI
         mLD7cY1V+f5keKHrHiWWOUf2OqHW1ghmGZ/TU5H//v6vnjMmop1n/HnaDVBaT+HpyDKT
         jeMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428266; x=1798033066;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iHzbWMot93NOndO6ZHss4fDzwqYotGRdEimtMGS7E50=;
        b=jNezmvJZVP3I/nQblgl5UIQBfEapOfmTSyPZxhphS4wemTtiB/OspuzQPXJk+ZZxAv
         LnibPXC2rnF7WHZ7nMzNf1ltR5xQ5WjqWmlJuJymGKJstWrD76MDgivPV+FncuK1AXoz
         GnOGelnHfsO5mn1cTvqztVoFzgI9iHO4mqCTGVua1zLcED9w+1iyqRYq7TbaU+7EyAmJ
         biz1hARItmEaXvCQUSoqLxxt/MnWK+slLgQiTekDF011KwNJachkCZbveKTGGwBF0y6l
         UCMMp9FpJJEUu4tHAevBpo3WW2An9h2rO+UP+O9lmBQmRSUL+hIZczd3sr9yntmfECE3
         79/w==
X-Gm-Message-State: AB4q+uFQSEebz1xVVEfBCEpVw+if8HVw074tF6z2nkm1PqtAhF+qV91o
	FGrD2IBs5OL0GjCN0YEb7eV9nwDKUCiB6Ng6yOuwDUDiQTYf5JwxkcFb846pOhZOEFc=
X-Gm-Gg: AZFdTZdw4Cu8LvdZxSnlPyjQfHBlDI2aXnI7RXO1frwa0AOizuf4IzTmtZcoblw4SJx
	09eZZOvv6qL/IfmWKvryHLOxF+PRjBa5AJDdV1lDZ2F6wSiAwhAxy3eXFP2cdZvr8JC1BMLOvIZ
	ZBqG8hei38TvdY6EivZ/FKFd7NsdJeXkty96bBSIhFipSRU6OaoHANIPjhLaHlzEdBwWWPxxP1/
	OpyfnZkNdcxa9Ke7WXtD74ySi7YIF3Dv13RHdDfQ1lhbp3tEylmxCMcM3YRi47KwPlbHwxZaX33
	cn12DtPxbC9p+7CPx8hOhTBw5SMhIy0GhwB5AOmp4VjKEK9/QHu9hg4YhA5nYx1k458v0XrXA4k
	O2JvsTEGV1FgA5y03DFRewyozTCJygBL37DQOcQZpbYJQyWZ5FYzSn9PgyfR/Iq6vUDYpZXeKd4
	7V9gRVmLLyWzj/1t0TAFItM99H3sehVi4MfoxNKwyVStf1ezpw26CI9JR6doe5nfbOA/Lpe1Rjf
	QhEboWoEbFagyzw5HxE4KKzN978ZX375SJfwlClTJx1OIKNK3pZwWAkohzBAbExp5Qsu2qjGlYU
	eAQs7ylbNGLYz98RXgh8BD5D3fcBfSD8xpqzBcwUg/lRE+u2cIJa
X-Received: by 2002:a05:600c:3b18:b0:4bd:980f:53c0 with SMTP id 5b1f17b1804b1-4bd980f55cemr9933775e9.26.1797428266202;
        Wed, 16 Dec 2026 05:37:46 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccc00b5sm6122156f8f.59.2026.12.16.05.37.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:37:45 -0800 (PST)
Date: Wed, 16 Dec 2026 14:37:43 +0100
From: Petr Mladek <pmladek@suse.com>
To: Chris Down <chris@chrisdown.name>
Cc: linux-kernel@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	John Ogness <john.ogness@linutronix.de>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Tony Lindgren <tony.lindgren@linux.intel.com>, kernel-team@fb.com,
	Joel Granados <joel.granados@kernel.org>, printk@lists.linux.dev,
	Breno Leitao <leitao@debian.org>,
	Xuanqiang Luo <xuanqiang.luo@linux.dev>, kernel-team@meta.com
Subject: Re: [PATCH v9 00/18] printk: console: Per-console loglevels
Message-ID: <ayKUJxABGgdCBE_8@pathway.suse.cz>
References: <cover.1796617059.git.chris@chrisdown.name>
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
In-Reply-To: <cover.1796617059.git.chris@chrisdown.name>

On Sun 2026-12-06 20:24:56, Chris Down wrote:
> Consoles can have vastly different latencies and throughputs. For
> example, writing a message to the serial console can take on the order
> of tens of milliseconds to get the UART to successfully write a message.
> While this might be fine for a single, one-off message, this can cause
> significant application-level stalls in situations where the kernel
> writes large amounts of information to the console.
> 
> This means that while you might want to send at least INFO level
> messages to (for example) netconsole, which is relatively fast, you may
> only want to send at least WARN level messages to the serial console.
> This permits debugging using the serial console in cases that netconsole
> doesn't receive messages during particularly bad system issues, while
> still keeping the noise low enough to avoid inducing latency in
> userspace applications.
> 
> This series makes that possible by giving each console its own
> loglevel, which can be set at boot with console=ttyS0,loglevel:3 or at
> runtime in /sys/class/console/ttyS0/loglevel. Consoles without one keep
> using the global loglevel, which now has its own sysctl in
> kernel.console_loglevel, and kernel.printk is deprecated in favour of
> it.

> This is based on printk/for-next, without the preferred console cleanup
> [0]. Patches 3, 5 and 14 conflict with it in __add_preferred_console()
> and try_enable_preferred_console(), and I'll rebase them once the cleanup
> is queued.
> 
> There are currently two other pending changes touching the same code.
> Xuanqiang's fix for kernel.printk writes made while console logging is
> off [1] changes the same do_syslog() cases as patches 8, 11 and 15 with
> a lock of its own, and I'll rebase onto it if it goes in first.

It might make sense to implement this change first. I proposed
introducing "force_minimum_loglevel" variable instead of messing
with the global loglevel. I believe that it might help to solve
some Sashiko complains about the related code in this patch
series.

> John's sync mode series [2] has its own find_and_remove_console_option(),
> which also takes options without a value, so patch 14 can switch to it.

Yup.

> Petr, John, there's one thing I'd like your view on. An oops or panic
> only raises the global loglevel through console_verbose(), so a console
> with a quiet loglevel of its own, such as 4, still filters most of an
> oops, which is printed at the default message loglevel. This series only
> documents that. Would you rather these paths also override per-console
> loglevels, as sysrq output does? I'd prefer to do that as a follow-up.

Great catch! I think that we want to do it everywhere
console_verbose() is used. So we could do:

--- a/kernel/printk/printk.c
+++ b/kernel/printk/printk.c
@@ -3148,7 +3152,7 @@ static bool printk_console_no_auto_verbose;
 void console_verbose(void)
 {
 	if (console_loglevel && !printk_console_no_auto_verbose)
-		console_loglevel = CONSOLE_LOGLEVEL_MOTORMOUTH;
+		printk_force_console_enter();
 }
 EXPORT_SYMBOL_GPL(console_verbose);


Otherwise, I have finished the review. I feel a relief that Sashiko did
not find any significant problem with using the sysfs-related API.

Let's see what Sashiko says about the next version. I guess that
it might be hard to make it fully happy because we read several
variables without locking. But I think that we could ignore
less critical races. The handling was always racy. And the loglevels
are manipulated only rarely in practice. So some races are rather
theoretical.

Best Regards,
Petr
