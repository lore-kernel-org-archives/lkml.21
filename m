Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797370424;
	b=uEZMZe7UgPQ+75tr1xPdosKDIqYI1uWmdWplyVe22zIv7255aCJKlhRIf8lEHHXy6rPL
	 lPF+EteJCoOHqQW7WHkDExJ5lYeeB2HkhJPU53Y8m7LP/KnsczY2l0a0dGTTbwpuMI2b4
	 u8fvrD9D7HNCOFMmZcUEFZEa7G1dNY7LRQe3RakANT/BsH3ZEBZ8C3Ea61obkeYfvoaPF
	 kjL0hjonea5666K+9AFxvyS7ZQp9+EVmklIqoyqINXPc3rkWVYTaUd50DyezjI2WrTNSQ
	 Mhnd02F1Nzetnt0JxD/ddNNOqS3j3nLPCaHSsxIewcz/6jZGiIIgjPQMOVlbzxmzs8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=H9jMDX83306j42SfVootr20RMYOBeYj6TbOWtAlKuus=;
	b=I+qkaV9y6iJ5iTQzbLZVPj4cnX22y14Y8vHPL2+hTC+fR2sRPKtnHQ1EzdNbbrcaohHm
	 +ppRQs7jyJYoPQFCQoGxzz6lufmNaBaWaLBZ0IRkkpbKvk8kZeFgR4fJpSfg4pVpaoYil
	 8vv7ZEcVdhrAXMDzTU4Xb4OXImzmjv1jyPV+8rwC4ErTK0veLLuiaI3ZfZdhauRt/2KiX
	 oiOxfgxSnHssLAUOo4v55fdVuRNTNznKpjX4VWg8IM+8zWhj7OKkWwm1/3kA6a5yI+akN
	 Md715XOcVKq+IITPhnJyEttaS2xI+asz/UwwRbLljdwfu9FJjEcDmKCSfRJuWzZUF+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tHsWDGtG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD32606A337
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:33:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AD32606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tHsWDGtG
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67db35e7953so1235094d50.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:33:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797370423; cv=none;
        d=google.com; s=arc-20260327;
        b=CewWeQ++CgULPuDi9NR085JIM/NEAySwxMOTTFotlbo3VUmjUc1nLalLw4n69jAFnC
         TKf4ltLFJonQS6+wArhNARMXwoZZXEss+SvKHzplnqzxxIoDGDAVbtnaCm332XwL0PJZ
         pg+4q3pih7tlTGSXaNnwD6mQuH66CpRy65bmEwHNIRxPjgGbFMnr8bmYw+gjtDr/Sqqj
         M1xnqvFy3Fpdc5BSRdit0X71UUa6KustHXQ+1NQ/ifkSu09r3PNtjGZ3nGeMSpNdSyGp
         hJZC6JuMn5P3SgPNFsH79M/WKZeQpNNuVWzA7AmFfJtnjah+wgiTMXIBTK21/PgfoqmM
         oYqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=H9jMDX83306j42SfVootr20RMYOBeYj6TbOWtAlKuus=;
        fh=ARSSSYf7V/Jlt4+LtyGLqeHWWi0Plc4s9lSEzddwTXA=;
        b=npgYbdpg/NB36uViw0MsCO2haalmpiAYf0zpiV8vvEFjdgyPnnaaPjBRN7qySG3IHK
         Hvs0hc66WG7InBiS1qA2LvWv0COlqhMV74osa9oTPI5v5q5w3krtLnTDnCYeukYRs0FN
         /oJy9j1R6TINItzc9GmZ9bxlK3gIno+NkVII03ATujyDqLMSRhakyAMPeyaIBn4k+l1K
         X9sij/hfSyfi6zYvAUwOpJhlLX/xSfjvxzs/ThA5h4XbsaaDg0QfCJVp+/B1O3e5PiFT
         yzt5P9bXBEQqMVPT8K4ejWKYqyGrywXl4vAgva6TBdI5uhi5PZc38+bIwvLFp8QM8/EL
         X75g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797370423; x=1797975223; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=H9jMDX83306j42SfVootr20RMYOBeYj6TbOWtAlKuus=;
        b=tHsWDGtGaYoarE3pV+lPIc8HRc7krSeEyjwrDxxS09dKQjYrAQcDnEwJSWSJgNv6NP
         0qClRfHNCYqpPrk+wZX+PiSoSlsOMfao2mteQh5aFxAYDI+17E1cZ0k9Mi22uz3OGhot
         FrMtVK8RBl7d71dCO4/8pRDtsDNcbDxOL3AWD71Ba1825slr6KfrQgKXJow5OBnlQP2+
         wR5iqiYHKfkQeMVR+uDqwRrylTRbF6Wp+5uSL/BK+9CFO/2yh0LTJXhd2gTpgs8ObBO6
         nnjzDmJhY77eVeDLrS0x5N3Ialy8Xy4JQu6Q8jtMSAegvjmEoGbGGlwDAu/CrnTHh73a
         xUDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797370423; x=1797975223;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H9jMDX83306j42SfVootr20RMYOBeYj6TbOWtAlKuus=;
        b=X7Ke/sWTOfOKCl217ed0sGgnroTW2jtbQkzIiZbDJh5ubtudeM74boNzjBxmeDoHA/
         5OQfv1fH+Sh7cxbxiTuO7vk5wCXBjUtpK9PA0rmvspfwQ2pJ+i38WT044IRd8okON9Oz
         lbX28Al7WNzM2VW2JT+f1LZLlvE+adirQgglMjIAggtySvIXlV17J9dk92eIwc9mobwT
         NpDD4dQn1KgXyXTzJmDOrTapQkUrYe01+kzE1/RELrSSDUWZFzbYkmPdkuzTvwVoEpIa
         9s2ocvBmiIO6zoni3olfMkUOCkWqh1UzidgAfOT9bDZaPQuuRaP9Q+f0gdjUPLkojqrR
         Cvrg==
X-Forwarded-Encrypted: i=1; AL+hErHuWcS2pe6piZm1EpzYP6g+IZ7CWFEHKEbu5C/7BgzPR+d6Z3zYXwh6exMOkH/+h9kt6SITWBY8phFP0Zw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGe2Hjt4dRFn5F87SxMkRBr2wBShuSgl+vIJjLYw2ft5gQskbgP
	9MdzsYq2ITLcrWOp3ZOeaDSLsDJy3RRg4rKfMg6sJch0o9vDIJzCkypSslJRUZcAbwJzrOL8pIW
	stHVmYSQQscNWpWdtGVfwuVMiIcN5Ekw=
X-Gm-Gg: AZFdTZc7sw+i/S1ouByvAuALwepBMJ3pjohrVJbv7viQhrGaZBVBXZJ4mA2vS1oNv2C
	1F1cfaTAoSiLN268XCxI858Qa9VJOV9cZfEjau/rQXEFWJTZ7e2QU16Lqy36ptxSaSF6VPSsyna
	vtck7ntJktpEf7PypFpmESznMGBU7AAbx9SoYYLXA3f1n5lS9nI76GzBoMhfDF5zsdJjpGNZqFS
	XxPRKW3hV37CYP0MX+hXg5mt6oMQzIVc5lnGLqo9XHZhZGrUpnXDTEHQFftaWJd6HPZhQLBKCoi
	TJFbGND108bUoJV+gfmhtyPHEXMAmwA8zphrLg42dXPh69DnuTk1YifkwLHAO7FSBwLTjAgfKIo
	oqKIG+LM9fzP+n+1tqzEOB9GPOH8uFwBxC5diBxi5veD2TFxkQBwDGoL14IlWWyrGzdQgqcqxuY
	g28LDszNMYJlV29f6koLEXLW6TzGNVaEbPtyIVxWRJfBTlTsskWE4/gg6yJQ==
X-Received: by 2002:a05:690e:47a1:10b0:680:47e1:3267 with SMTP id
 956f58d0204a3-680a5c06f5cmr28982d50.107.1797370423257; Tue, 15 Dec 2026
 13:33:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-tracepoint-batch-v2-0-16398b5669ca@gmail.com>
 <20261215-tracepoint-batch-v2-1-16398b5669ca@gmail.com> <20261215211338.GB2982931@noisy.programming.kicks-ass.net>
In-Reply-To: <20261215211338.GB2982931@noisy.programming.kicks-ass.net>
From: jim.cromie@gmail.com
Date: Tue, 15 Dec 2026 14:33:17 -0700
X-Gm-Features: Aa3M54rSJBGD4ua4MHJIWrxD3DhiU9kxB1D-Q8yrAdDzQRrosi3jcltEy2rS0bU
Message-ID: <CAJfuBxzOEL2pfnj4MsgD4FibxSzwq7tPGfqwNkogjvS=FqVWQA@mail.gmail.com>
Subject: Re: [PATCH RFC v2 1/6] x86/static_call: Add arch_static_call_transform_queue()
 and apply()
To: Peter Zijlstra <peterz@infradead.org>
Cc: Josh Poimboeuf <jpoimboe@kernel.org>, Jason Baron <jbaron@akamai.com>, 
	Alice Ryhl <aliceryhl@google.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ard Biesheuvel <ardb@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Shuah Khan <shuah@kernel.org>, 
	linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 2:13=E2=80=AFPM Peter Zijlstra <peterz@infradead.or=
g> wrote:
>
> On Tue, Dec 15, 2026 at 11:34:00AM -0700, Jim Cromie via B4 Relay wrote:
> > From: Jim Cromie <jim.cromie@gmail.com>
> >
> > arch_static_call_transform() on x86 patches each trampoline and inline
> > callsite through smp_text_poke_single(), sending a full set of
> > cross-CPU text-poke IPIs for every individual site even within a
> > single static_call_update().
> >
> > Expose queued static_call patching hooks mirroring jump_label, while
> > isolating static_call from jump_label's global text_poke_array:
> >
> > 1. Define HAVE_STATIC_CALL_BATCH in arch/x86/include/asm/static_call.h
> >    and declare arch_static_call_transform_queue() and
> >    arch_static_call_transform_apply() in include/linux/static_call.h.
> >
> > 2. Factor smp_text_poke_array_try_add() and smp_text_poke_array_finish(=
)
> >    out of text_poke_array in arch/x86/kernel/alternative.c so callers
> >    can stage entries in a private struct smp_text_poke_array without
> >    holding text_mutex between queue and apply, then flush atomically
> >    under text_mutex.
> >
> > 3. Add a batch flag to __static_call_transform() that skips live-text
> >    memcmp() short-circuiting and queues pokes into sc_poke_array via
> >    smp_text_poke_array_try_add().
> >
> > 4. Implement arch_static_call_transform_queue() (falling back to
> >    arch_static_call_transform() while SYSTEM_BOOTING) and
> >    arch_static_call_transform_apply() via smp_text_poke_array_finish()
> >    under text_mutex.
>
> I'm a little confused -- probably because its late or something. But why
> do you need multiple arrays?


  In v1 both arch_jump_label_transform_queue() (under jump_label_mutex)
  and arch_static_call_transform_queue() (under static_call_mutex) dropped
  text_mutex between queue() and apply() while sharing the single global
  text_poke_array.

  Because cpus_read_lock() is shared, concurrent jump_label and
  static_call updates can interleave on text_poke_array (e.g. CPU0 flushes
  on full and drops text_mutex, CPU1 refills all 256 slots before CPU0's
  BUG_ON(!arch_jump_label_transform_queue(...)) retry), and
  smp_text_poke_single() can flush an in-progress batch early.

  Keeping sc_poke_array separate avoids holding text_mutex across
  static_call_batch / static_key_batch (which wrap GFP_KERNEL allocations
  in static_call_add_module() and dyndbg queries) and avoids changing
  jump_label's existing queue()/apply() locking.

If you'd prefer a single text_poke_array serialized by holding text_mutex
(or a batch lock) across the batch instead, I can look at that.

I have a v3 now, fixing sashiko's v2 findings.
