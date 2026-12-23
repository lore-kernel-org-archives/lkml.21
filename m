Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042543;
	b=T5Xe8fxJTV/Tt8t/i5APxqqKHtM3MtM1lwv/yd61j+SqKkkhO/pI1+LLackvTbUxepix
	 xAcxgcvvaA/ZsC6ftEQGupy7FdWHkRMKPXq7zm9bVVE4+eCvbFdz3kfftWNqVMS+HdlWq
	 SB2xOiiLK2oKQD3NSB0Y+1nDoPC61wNWDJ8Vy6MjtyAJbPDvq0qAJklKQUkPRY7giJEXj
	 X+E/hDXXoDFsnNVktWEbihrs0jqsauGhySrxOKhu+A1rzR19BibyIJl3d1YaXIvORExTn
	 i+RKQlhimjDZu2fQFg0brfG9niUrURzfCdcxfniWB0xR710K9fneTngvtN3tqKTNC7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042543;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Ki6z8kgsNgsfuMlhmoqidqdqOIM7124gD6HBkLZxn1g=;
	b=SKwWpAeUhRF4G/zqI4aptFKgPSkXmQOVLDzL0fKQPKXtjre3FVHf6URSkwNIhyY4QvVT
	 PF1rhhrpvUNQHUsmno6u2IGorpyLU0bdNdgNlAalcS9brZyOO2ZKmwnhPtlBRtlHlgQDw
	 pPBkK9P4k8wHE80k89z5Gdy1501vS4cBVNuv9mAg+hFq811c2qn63R7fTxyAd0UqYkNH9
	 xZGZhQ85VBqKXhQidd+6HulpuvwN2kxWXuPL2rQTuqQqHaz9OoPzVV8qxFpvZ20E8Vtfn
	 0bYZdxPj6RsSIvfc99fSftZMjIajqw7R5V+bgNzBynYmBvvB89dBGK44pAzAnMjzi6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b="iLH0T/Du";
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3EFE606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 16:15:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3EFE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=iLH0T/Du
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c55ca0025c1so328493966b.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:15:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1798042541; x=1798647341; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ki6z8kgsNgsfuMlhmoqidqdqOIM7124gD6HBkLZxn1g=;
        b=iLH0T/DuWrm4tYx5FPoG3AVZsexOxIu2fSPwFj940bJuoLnQZYmNo/0JZ73uRiF2kn
         wg+2Xmm99IGGOSzaSJACQ+XV8iq1DKrAW64E+okQG9ge+Ao6e/7U7N+XbkD9mRLG0DPx
         skYmcf5UPTBXl+MXrpGNIZS9LoYhAg6rGH3tg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798042541; x=1798647341;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ki6z8kgsNgsfuMlhmoqidqdqOIM7124gD6HBkLZxn1g=;
        b=G6LbQ6cdD8RyKhZ1jJsdy/ZyETDwhjQ+gl29izifKw89rZNc+nnNGGriIcvyJ982qZ
         CfruowBG9gVMxfdrZ5JKAMrx/GOMtCrCvh/aB7XZ7K0fRpUQiki+en00XGuZR9c/Hw/J
         6W3qlnhd97vt/wV+JQ4vPu8BgZILJ2FT90kWfIPNhhz0XhZ5x8b7eue6gkdl4fuVRC39
         L855Vwj06OMiVKUVVPx6IrdbGIMn07LPaFvkX/xgMoAD7IRGWYdhPjlRy+bi0CYGBHLU
         Rxi6I5ts1PxxIX4mqIwrtXnOXJBzod2MFBchHZ/IscU/XbqwhCmXDPM/Wi3+j4+W9OjQ
         mNQg==
X-Forwarded-Encrypted: i=1; AL+hErH7Bz9qbYc9vKywlGczhnNvR192EvrKV/sCGGtLAbozH+VBzJGU7AgNDyGVXE04ZoHckZpuxIrhmM4mxjo=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/S4QedVWP3q0LQoOgo6bZhVucFxkfOhlS3fcYGxcvasy52wWK
	V5FgJ/0OEcRee3rr9dV6cYamdEQoaSd+qUmWJATNYWqkZIilsS4/DxSLye40kBDmU+RveuJlHM1
	ypqSeOe8=
X-Gm-Gg: AZFdTZe2OLh+5aOIZ4hhbBdZj6gAwyeNjIhpruuotouJnVOS3cUHO8uviNcqDuALT46
	lbv7Lpu46vw2ko80p1bvFsheoA3twXe2V5taAS9yzfkW3aA2SXtdiUrWJwTPgGLoa4NAurRCpJQ
	LbBv+PWkhPSc+O1ok98RyzDHEpwx/qOYgYOo3ismhkKj9HAXWzGPgPwbuqlEop3ixNnf8ZugHHs
	RrSwOhkLUifvDQNWqzODxUIQ6MgTzmUeQKZp7N0Lst9urbU1jO7rD2OLYnmr9bDlgsy5BFsTYRl
	xRCEmZ78PwHhiydH9wNLYMxmV+nSLb2VawluweNpALnqiCXaC9iLxRjXE86bz1HeS8X1Gmfv2ae
	J1awK8n8Vq5PVmgvhBgPYZEHOJmHYpBGkOmDOOwJRZN/OOsdpFvIty6Z7ysMu/Gy5MCkTFinuaV
	U8ihsZiAt4zfKKEs85EgQDOh9L50wVAbB4VN1VrYH0ck93IyyqzvjizzhcdvE/V428raeeApi8/
	MREwWoqYyZoY9TefIRpUQwZoykRQRJdHfqtHzVd2hxPP3YY7qZVIIC/+Le8gCq5k98I4+54Sdc3
	7CR0wYnlJ4NE5DEECeYRgzcAdDuqOqQCDIIbR0nV/pm2c4MpARarn53n0hekSANtQk2JsMLkkQm
	/7FJBMjRad5tOomPvMxf66AEu
X-Received: by 2002:a17:906:7311:b0:c59:8939:43d9 with SMTP id a640c23a62f3a-c59ea82d961mr426866966b.41.1798042541145;
        Wed, 23 Dec 2026 08:15:41 -0800 (PST)
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com. [209.85.218.44])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb48fsm339024466b.16.2026.12.23.08.15.40
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 08:15:40 -0800 (PST)
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c59a3761303so323926366b.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:15:40 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFHNGmiQuuS0DLLr3Ep9+JXOaDgNAjfwVvC6ZCA8NSN25TZdEik+Z09HqtFRSUFcAxJqAhuPVkTAqMm8BA=@vger.kernel.org
X-Received: by 2002:a17:907:2d23:b0:c52:5452:10c9 with SMTP id
 a640c23a62f3a-c59ea81ac68mr425987266b.31.1798042540345; Wed, 23 Dec 2026
 08:15:40 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ayqzfj2Z0jcme4Y4@pathway.suse.cz> <CAHk-=wgOs=mO_zSA3PH9sgFwh1jmw=Xn=wkjOpd=R3o0=d6jtA@mail.gmail.com>
 <ayvkYvMHUaXayMX8@pathway.suse.cz>
In-Reply-To: <ayvkYvMHUaXayMX8@pathway.suse.cz>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Wed, 23 Dec 2026 08:15:22 -0800
X-Gmail-Original-Message-ID: <CAHk-=wji=o8Sbx+JgFa+yjBAT+9uPttJFYE3OE9zvUW7hzrmnw@mail.gmail.com>
X-Gm-Features: Aa3M54p5v6C6qZIxhbRSfGpYeuRXlzSDLhDUTWvnrBG1qn-TlMl8Hss9lBOAsFw
Message-ID: <CAHk-=wji=o8Sbx+JgFa+yjBAT+9uPttJFYE3OE9zvUW7hzrmnw@mail.gmail.com>
Subject: Re: [GIT PULL] printk for 7.5
To: Petr Mladek <pmladek@suse.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>, John Ogness <john.ogness@linutronix.de>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Rasmus Villemoes <linux@rasmusvillemoes.dk>, Peter Zijlstra <peterz@infradead.org>, printk@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Kees Cook <kees@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Wed, 23 Dec 2026 at 07:13, Petr Mladek <pmladek@suse.com> wrote:
>
> In reality, I see '%pS' and frieds used at nearly 800 locations, see

That may be the case, but I am *not* willing to complketely break
basic debugging infrastructure. No way.

> Note that the hashing still can be disabled by
> "no_hash_pointers" or "hash_pointers=never" parameters.

Totally irrelevant.  By the time the oops happens, it's too late.

This is non-negotiable. Oops output DOES NOT GET HASHED.

Distros already limit visibility into dmesg etc and doing other stupid
things, we're not making this even worse for some bogus reason that
isn't even relevant.

KASLR is purely to make  remote attacks harder. Anybody who thinks
KASLR is relevant on a local system is very mistaken.

This "hash pointers in error output" is pure security theater and it
makes problems harder to debug.

                Linus
