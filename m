Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965667;
	b=pmK4krAlve1tZlDwZjqbV7Q1qFzMJ8fc8gvMznxndpEk13xH+wjzIp6nNfwSYqFAZ2OM
	 QdEAKJJLaaNwtVaGkuSRtrY4bLIieUA5ckA7OI7YKCUB0koZW2Sy0iNNV5B9ilAVLkjkd
	 6KGBz0RgOJBzyDtvB3OBcmdmDQPp2oz/q/EMzgdDAJ5gfkptq5McObmpij9l6L2oC7E0h
	 7BDv1i5YHb+QqBcqmxyqAA19ZyjWmyJJ3i9gM/R/Z7wl4zRkoXZao05v3J79yVz42ZqEP
	 grdYokNd1sAb0mkPTBdJpYkCpLIQ/tF0bLqL2LSdAI1TgpBAnuTd3u8nAmqgGHb3hhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=L/8koiTLTatl4tTXO9MFvW8/D+Jj/3Z6rTaG7GtVr6M=;
	b=zl5fhFOMYBoO8vBFfCNvYlmf8HnxGnSE9OIVwGQbqAg0n5tr31z9bV6ZC2ldMIjgr73K
	 2H6lxo8vPfpn3iIvheYlmwtGsk/D2Dz6rP6rkkzoEExgx5VnLVfScrwsQ6zzDSJlrRwLG
	 5mg7E09kS87xcTby/XIA+WVyD/dNyFPs6DWsVVZVUyw1n9bqjMc8on38eRvu/UTTBjTBj
	 e23sCdkOeFRYsZsrHhI0Ppjse8wAaV54259ZC869RYH/SH6aE25XM0PPIUBzV/+s9vlVL
	 SLzaZsO1HUZlS2/wRgKE+JJsg+OXPIf5e8eq9piLVSLwzshaeRJQfvNVjbQHTlqEHmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=fYHINo85;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 370C7606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:54:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 370C7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=fYHINo85
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c598f0c533fso169069066b.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:54:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797965664; x=1798570464; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L/8koiTLTatl4tTXO9MFvW8/D+Jj/3Z6rTaG7GtVr6M=;
        b=fYHINo85Tu6inLXZ6csYgIZ4KTNQkZKdYbrO3Yq7wdLNn99nsOlbQo0uHH9nnX6J2U
         t4HQWMh871z8WPsKLcBh8PefQQb9ltOjSxsmCVykyz1mnj5RJToTKQmZSVtJOql/niBT
         YPJjC3rzWYXkIh40Qbw0E1J4ov+mcddB/hZYA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797965664; x=1798570464;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=L/8koiTLTatl4tTXO9MFvW8/D+Jj/3Z6rTaG7GtVr6M=;
        b=UtphUKg4ncSxaOAmSHScnqJm2hvxvg8AEHUrsASiVd2a0NpoMs/mG9uPT9SDAo+Swv
         mhEERpsjl8yGdg4fFhOgqHAGGc4VI22yyN8ftYX5d7R5GZuweqa8cJExuXGcqY/Kyrf2
         tDDpL9dRcmRfd8Su5WyzR4Y4eFXLkASmgGaY3VtYSetGjIAzrrNOyZKk8ZE26zDrBtGN
         UCV41HCgKYBViJA6a0gysx/lZnJfPhLfgOf6YDEOgHvIu9rbgFmX9Czb/MG+5TBU6buc
         wrjb5uAtIiXNKbzHhqUYey7LUIPJsn0BjqPGr7kqhEo12vHozT2P8lGRlk1uU6u3iUPf
         vbOQ==
X-Gm-Message-State: AB4q+uFlN/HEfgrFCa48nBkaPhVMboVTgfPyjnVNIHMEMqckOdRun9k0
	5DipPuPNj8pBD3Oh5uHfDGcgmB4YvyWFBODaPg9o5oq+/lzgfAga8QSXFOly+zq903K/nRpbmPL
	dQbvWLZo=
X-Gm-Gg: AZFdTZcMrB+m7WnavxmBWLr7jdJ7ctkut+mz8vouCSvnLuGnnf1z/Uc9DamN0i2T9fx
	iqWkzN4Jietjtxhtb3z+PyiBc3yc02IbWlAhxxkXth8OyVYBypWaXKAsZ5+EdMhfA3jXI3T323U
	GYDgefDNHXYzs4AZHykb/nwkraxKZpsVQJ2DwSVh1VYF2rHT2VK/D531fdA+IUNSZWoHO4qc6qi
	KZRCMIzsfZjfeM5sSugMD8vGVQkt6hIe5o1fVoEPLUL9x4J/YffHzwWrBEUULm1HtY4EsDYiXp6
	VJqs+KPOPwduHmUWz+eIpU74s/NMlhsRxQhM6rbME6cI7juq2COFTKpaG4UlhRjx5yG9qp+xM0L
	eBuNx8MrnpFZ/HkN9pWfouDLS/j6RsbC65zBoezJxVwRbrIo4W9GZaHDZ19wxq1X9D/TKJ88qyI
	+OEP4PSyJIS7FXS+5VTLA1n6rjXxKt6e5n6QHHBOtnQHh6MZnEKL1molSRv+m0paG8q5ibKQol5
	AFVLN4PKdJ6EE7RvP6fB7sjL+mqN6j1+JY/6Oimf2SMLfSL9WCGUux3D8JBMVVBZuVC0FK/lUTF
	2kNtvGyn0MK9wgXyHEdbdQY/ykRfd/TSt0tK5qmQzRvFiTIRTMoexV843mcxfs3gZaeIT9GTLh9
	msTgvaAHO18Vj6oLeCgXzheUg
X-Received: by 2002:a17:907:60d2:b0:c59:a638:7767 with SMTP id a640c23a62f3a-c59ea8114femr194745266b.21.1797965664410;
        Tue, 22 Dec 2026 10:54:24 -0800 (PST)
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com. [209.85.218.42])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm264383266b.84.2026.12.22.10.54.23
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 10:54:23 -0800 (PST)
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c598afac7ebso172262966b.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:54:23 -0800 (PST)
X-Received: by 2002:a17:907:2d08:b0:c59:a41c:63cc with SMTP id
 a640c23a62f3a-c59ea810d39mr200116366b.20.1797965663608; Tue, 22 Dec 2026
 10:54:23 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221113810.4cdac8dd@gandalf.local.home> <CAHk-=wiFwrt2p4CKfLLN-Z9yEuYBh6E9gwcQjRd_g3mSmuHUyQ@mail.gmail.com>
 <20261222134604.480a3fcd@robin>
In-Reply-To: <20261222134604.480a3fcd@robin>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Tue, 22 Dec 2026 10:54:06 -0800
X-Gmail-Original-Message-ID: <CAHk-=wg_Rkup234eWg6DQ3k4htRqEDF7oa1+SMVTmTSX+BvUgg@mail.gmail.com>
X-Gm-Features: Aa3M54pomjVespho-qnQNTprjbEJFh_ZQWCmrlQiYAilEwyXExiNG6b5tbaObew
Message-ID: <CAHk-=wg_Rkup234eWg6DQ3k4htRqEDF7oa1+SMVTmTSX+BvUgg@mail.gmail.com>
Subject: Re: [GIT PULL] eventfs: Updates for v7.5
To: Steven Rostedt <rostedt@goodmis.org>
Cc: LKML <linux-kernel@vger.kernel.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Anubhav Shelat <ashelat@redhat.com>, 
	Youling Tang <youling.tang@linux.dev>
Content-Type: text/plain; charset="UTF-8"

On Tue, 22 Dec 2026 at 10:46, Steven Rostedt <rostedt@goodmis.org> wrote:
>
> I could require the perf capabilities on top of the permissions for
> showing this. If perf can start it, then showing this gives it no more
> information than the task already has. But right now, a task with perf
> capabilities does not have access to this information. That was the
> point of this code.

I understand why you would want to do this. But at the same time I
really don't want a root tracer to then show his hand to everybody
else on the system.

Even if it's just the format information and is mostly entirely
benign, it's the kind of information that people shouldn't have access
to by default.

On a desktop like mine, where I do

   echo -1 > /proc/sys/kernel/perf_event_paranoid

just so that I as a normal user can do kernel profiling, I'd
*absolutely* make trace format information all world-readable for the
same reason.

But there's also a reason why perf_event_paranoid isn't -1 by default....

So I don't know what the solution is, but it might be to make the
default permissions be 0600 or something like that, and then let
people say "I *want* to expose this" with a mount-time flag or
whatever.

But I'll drop this for now.

             Linus
