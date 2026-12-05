Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796433487;
	b=zVCaRnX8J1bQE0EL9/xFeViIHjRfVZ6cq68P5x8CzTYuF6GVVA4DYr7AOWcqX/0z3z11
	 kz7jQ4ycqf+1i/7RtdZ8jjwrFZrT3Muawqokl5gG9BqXvBqwT1VFPAsC+c7AVT7NqF6YO
	 DPezfE279GN3vIHC3/lO+th19B2HUzZrbQjvKqdZiMUkDZ7kOj8IT66WPDtj7fUbF4sXu
	 p2WkVfdTC6NMW9rl1MWBRvSywAkXPs1whZQ97jC8wEV15Ap4Z81UJcr2QyaNSgmoK8cLR
	 JEzJ8BYNJfKrnvnUoxqptPmHPsRSaCJpPUdzNlfhLAYP/enoMz9Ykxa2F62gol7u4Cg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796433487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=P2CO/uSQ7MkQSQOMGxFJYeTIIo51PBYLc19BFRkL3PM=;
	b=PbGaD10RIRX2BHtuAKxRYu9rbbFvX73yPmvrZq2x8yxU/toOsZ2eudeHbcRV9qp1kYCl
	 EeOxNfr1xEhK8L+gGZple1+M40PFDH1tG+kMXnOVKEfxpr1F84fjVYh0zxWvMXTfc6RCG
	 bO7W2QQxOTaJ43BXlwwm+Gf/L/oDiADE/uzR5YubYEH1f0op9rdGTMWT6j1NUQT6eV9tG
	 UyXGxAhL/rReN0nXhUhE2dPhgqA/TBWc2TC+woMPoxW7jQIFOMh3vstsc2O0fFlt7ayr9
	 diaQ0jXAtr/hvY+gK4bC5Xyr8O01t5PJN9YkWDk/uICtkq8s1N+0CgAwTSmoAly4PLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DA2skzJm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3FC7606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 01:18:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3FC7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DA2skzJm
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67921b515a7so1433638d50.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 17:18:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796433486; cv=none;
        d=google.com; s=arc-20260327;
        b=EY7j6SwLk1JHZvLI2TaRvqrVs5yZncsQrB/vzywvU/TUPWDF2Gec+dcp3mLV0TOy6P
         tgFcNsGOtnHd9r4l6n6WuNKJhTLrdaxh8Zg2VTHR5eit9/dByAfcEX+aasj6Nt6ysm6V
         30RwUNQhSSSpXXcwj0klomf6kcUixBwMX7ySTrzEBHKQ6apXVrDw2hkeSr2UiQJhhDvT
         1/xT8q8d2IfepctBOws34shqxJBDqj0g6CyLlk4mosd4+I+QCmyp560ZY/V5E6db9Ysp
         cSWT+5x4/TmIH1S/Y/mIhspEg77OkXP/hVm2u0O/X3QAGzOjAhJNxb+xz88je+uU57Fd
         sM3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=P2CO/uSQ7MkQSQOMGxFJYeTIIo51PBYLc19BFRkL3PM=;
        fh=SDWA9Al/C7Nn0ut2zw6A57GDRbXeNOnptCu+XX2jr5A=;
        b=pk+XJCCsxnhS+3WFQKt0l6r5LAxaCk26Ln3DLihmvH0hVX72lp2oLcEmwfwDA9qqJb
         RTEmepUv0G+6nPEfrU2AX93YpUFSuOW+3GPkTcU/yALoqFX1msAJ8VxefkXQsIXOhljA
         qHJh7zJT95W9SbFuA7tpRFa6mV8thBgibNxICgnPEDiqOxfwnW9FgD+S7kPc1IccWZoo
         Ez9I2pUvkanI07sJdm4wP1KR7H0LAZb1JIhAI22zqtseFqYou1lf+IzS420oU7JkhO5i
         A26cCUl++aj86DTnbZXFxDIzogbqvxfbMjgfIG+b1n+VSfhZvA2msEYumdaRWbko6GVo
         G9tQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796433486; x=1797038286; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P2CO/uSQ7MkQSQOMGxFJYeTIIo51PBYLc19BFRkL3PM=;
        b=DA2skzJmklRXwSjqcX9V6eHlcbdxbnJDL8bULTVaYLfO/H/wVIog/PIFk9WRuTYl+2
         wFdWEPjYccSx3Lqy1sjQpKdGpscTEUluhekaLEQCSYcEsAt8W78G1t3MQC3nNO2HkcFl
         SerrvtfpmUwQQS7Jwkw8SgxtmpCxU+pNpbhyBmWgzkeDbpFB2itE/g/D5RGcgyr5qd+K
         4yDMW95OUX2k4qT8LirfD3Plq6zxbviADQ3ynoUaHan26i0s6Nv1CZzESIs0IL0WjFxG
         gVlSjnXxEED0ihL6yk/C7u4r+ID3lpBNF7TzbcanUanxubNG3rZ5kwCoofBqoDxMNe5A
         iFXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796433486; x=1797038286;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P2CO/uSQ7MkQSQOMGxFJYeTIIo51PBYLc19BFRkL3PM=;
        b=SgZjRR5Ij53znqF5bw2m7yEm5Gy9o03qvVm8X5KddkMCg1dK+kEHNkl7NI609DwGym
         NR57Wh+1imnMsxZWgkX+SGihYztY1MZo+7oSZXnTb1fwv+U5vGI7b85t9/tWoZGAkU1P
         wwXDjKliQjgQoSU5BXr+dW1D2EvpDLTsJXplur7Msoi1xshLPFbjZCa/9+4jD1CHOFiT
         7Ob19OyEArfGekmODm0kZMt9YpHP/BKZskMJAocrwLOUC71+6CfxYdzvRZSUpKrVgBUg
         YzYW583jGpbKm9V6vDb3zjc7Nrn2F9SK5HxxzwU8VaLnFJ1iHAJV6TELsLEpP952cGm1
         UjGA==
X-Forwarded-Encrypted: i=1; AL+hErGBkIeCBMuxJxTh0X7ig4uxfzsVyCUKzpl8JWeXhNTEACYgJA7yfC824lXkFeffvWOCogy7uFZaYtJiThc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHh7VHwuCRqoCG9X1VgwWI/q41Xg90+wZEphhGdypDzKDFZW1uu
	dUAkq31Enbiri0evtMbxYzOhSCIX8ezEyw+05PbkTzLkEtFMulvLmDNrjqlFSNCAxwo5SJXHVUG
	qsFw7Fe87TCROwR0Qq0RI3dfm08Ek0CLSnzyw
X-Gm-Gg: AZFdTZez9PvrWiPft19jQDGJI96GuYM1AOWypWaZLpZSrZqoLIdKBA06CPlysBXBjTm
	9uOmYd8/mRo38Vr5I5K0PIL7X5mG9xwbbZ8k72TDJtxrVuNZM1UMypzdmlZF8j/nhzFz5kFJka8
	n6QTzUGZxbCFAf/hKn7wD5BagD17nPXnXAYft1gyNjpNgpNQCj2LKL76AHc8qdQyRIkFWZvhsY6
	p97eedxpkBoP2m+JjZgBnjjcmf/mEhkw/T5QiMfnEfsqMofT2O3jUobOnUuQkAw7uNdEYKsjwFg
	BTSBjUP+4niCCT4jPe/fJE9eugck0TwD2BPGZIRnPnJPGh81t3D9wd4Y6mGmRdMrRd7D4GIZF1v
	Y1vG7WwsFh2IJFYewVxintQG7Xx901Cn+kGUxx4s1GkfkPkQ1Ve/IHbJQj0jKvNhaHejTb/CeFF
	HcFsA4SGXJJLiXT9eJ
X-Received: by 2002:a05:690e:1441:b0:67e:63cf:63dd with SMTP id
 956f58d0204a3-67f6a3a7f07mr2595134d50.10.1796433486036; Fri, 04 Dec 2026
 17:18:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129-jump-batch-261128-v2-0-b1829d2429f0@gmail.com>
 <20261129-jump-batch-261128-v2-4-b1829d2429f0@gmail.com> <20261130115509.GL2668804@noisy.programming.kicks-ass.net>
 <CAJfuBxxhVUZyTEBSPzkuek1rpQVxZLesPm6N7TPq+c9TjHTx8g@mail.gmail.com> <20261204232718.GO2883950@noisy.programming.kicks-ass.net>
In-Reply-To: <20261204232718.GO2883950@noisy.programming.kicks-ass.net>
From: jim.cromie@gmail.com
Date: Fri, 4 Dec 2026 18:17:39 -0700
X-Gm-Features: Aa3M54oCqr4y3sfWYawBcYzgq1Wc-n-543r7Dm-4GjU85oBr-vcuM9LGnvtv4A8
Message-ID: <CAJfuBxzdvXqzUi7df1EaUYEA0ha+hnJigXuUM2QZkVswvP3bYA@mail.gmail.com>
Subject: Re: [PATCH v2 4/7] jump_label: Add batching API for queued static key updates
To: Peter Zijlstra <peterz@infradead.org>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Josh Poimboeuf <jpoimboe@kernel.org>, Jason Baron <jbaron@akamai.com>, 
	Alice Ryhl <aliceryhl@google.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ard Biesheuvel <ardb@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 4:27=E2=80=AFPM Peter Zijlstra <peterz@infradead.org=
> wrote:
>
> On Fri, Dec 04, 2026 at 12:18:30PM -0700, jim.cromie@gmail.com wrote:
>
> >     Yes, that worked well -- I just posted v3 built around your
> >     batch_owner / static_key_batch guard design, dropping the @apply
> >     plumbing, *_queued() helpers, and STATIC_KEY_TRANS_DISABLE (-2).
> >
> >     A few edge cases came up while wiring it up and testing with lockde=
p:
> >
> >     1. Added batch_depth and a batch_owner =3D=3D current fastpath befo=
re
> >        cpus_read_lock() so nested batch guards and _cpuslocked() wrappe=
rs
> >        don't self-deadlock or drop the outer batch early.
>
> Urgh, that gets us firmly in recursive locking territory -- and that has
> proven to be a painful place time and time again.
>
> What sites actually 'need' this; and can't we fix that differently?
>

Agreed -- no real caller needs nested batches. The only thing that forced
it was turning static_key_*_cpuslocked() into inline wrappers around
guard(static_key_batch_cpuslocked)(), which nested whenever a batched
caller invoked a *_cpuslocked() helper (e.g. jump_label_test() or
sched/mm callers).

Those inline wrappers also broke EXPORT_SYMBOL_GPL() for
static_key_{enable,disable}_cpuslocked() and bypassed the lockless fast
paths on unbatched *_cpuslocked() calls (both flagged by Sashiko on v3).

Keeping static_key_*_cpuslocked() out-of-line as thin wrappers that
assert cpus_held and call shared __static_key_*() helpers (lockless fast
path -> guard(jump_label_batch_lock)()) fixes all three:

    - static_key_batch becomes strictly non-recursive (no batch_depth, no
      batch_owner check before cpus_read_lock());
    - *_cpuslocked() still coalesces when called inside
      guard(static_key_batch_cpuslocked)();
    - existing exports and lockless fast paths stay intact.

> >     2. Moved key queueing to jump_label_queue_key() (handling 0-site ke=
ys)
> >        with jump_label_flush_key() on revisits (e.g. "+p;-p"), plus
> >        static_key_disable() falling through on -1 onto jump_label_mutex=
.
>
> Its not immediately clear what you mean here; did you force a flush when
> a second operation on a previously queued key arrives?

Yes -- jump_label_flush_key() scans jump_label_queue[] and calls
__jump_label_finish() before modifying key->enabled or queueing new
pokes if the key is already queued in the current batch.

Three reasons:
    1. x86 __jump_label_patch() verifies live kernel text before queuing an=
d
       BUG()s on mismatch, so queuing a second transition (e.g. "+p;-p")
       before the first poke lands in text panics.
    2. Flushing settles an in-batch enable's -1 -> 1 first, so a follow-on
       disable, slow_inc (1 -> 2), or slow_dec (1 -> 0) sees the normal
       settled state.
    3. Queueing in jump_label_update() via jump_label_queue_key() (rather
       than only inside __jump_label_update()'s site loop) ensures a 0-site
       key (e.g. __init-only) still transitions -1 -> 1 at
       __jump_label_finish() instead of staying stuck at -1.

And in static_key_disable(), checking (val =3D=3D 0 || WARN_ON_ONCE(val > 1=
))
instead of (val !=3D 1) lets val =3D=3D -1 fall through onto jump_label_mut=
ex
(both for an in-batch revisit before jump_label_flush_key() and for a
concurrent disable racing an enable).

I'll drop the recursive batching and find better wording for that in v4.
