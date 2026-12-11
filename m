Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796954098;
	b=o3/Vjb+DkA2nrTPA1h6LAmR1Sl9U65oFJtt8Wv1MU8ensUof6I5YLRy1YSKVWrhJXopT
	 R7GHeKQm002AgI8egDpRlzbk3GArwsvV6cuGXhY3KFlafLFlBDrj6FSJqix1Aw9Gw1rwO
	 nNkoPYO3cIlL0KpGljwn9ssPVUx/HGD7+KiM3XESMTHHjN9oBMA/InaFzYWD1DkpOVwyL
	 ASrvvB31h2rYZPnF1slkNReRTs+B+DbjhDPTsu0d5niwDga+sjnqy9ZZ52QdCuP+RAYhN
	 grS9852ksVH9vCn02CP5i0+ytd/TWz/hzg6i0Ndd6Dfa51/7qGPQOpSYH6Q0IqV4pIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796954098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0HaLbpyP8jFYsvd6zFYygKEeUdA8iH1yHx4wNszXxn0=;
	b=r2C56nn/cGwGTKa1XNBYl1No8NB3FJXLAznVlQVb3NqwuHUKdG7YQYjAuoIBFrOklZnM
	 695tDp1m+PmX3TxgcIsh+gefLpwdVo3SIfaFE01Y6OS7DX1b+iNV6bf0kfKQXRIbXLo4e
	 nu/0nSRhRp+kc8XITWZpFlEXd6cbomcnI+nJxd8fXLga6rMJbsUvv9pRMKGnCHDIvL7iZ
	 9hUPi4Nu/rb5XSU9x2tXCw2XvSN8UN6EOFySqiMjwlCSYOpyQFF6lrcPadU4+NO06PZiN
	 07VSz4lE/wFpdzuqnGanxy2bL0JfMYlqQ8SPY3+EJafXN/Zsvi4sQOhr/WPPPP6Xw1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IH72wEEE;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00B2B606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:54:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00B2B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IH72wEEE
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-949657a20d7so41296385a.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:54:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796954097; x=1797558897; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0HaLbpyP8jFYsvd6zFYygKEeUdA8iH1yHx4wNszXxn0=;
        b=IH72wEEEba6l3yZCfxwrzLs+6SQLWEqMLUBTSlLZkKBrHDDpBUxZvZEJ+PpeCJ/Lti
         PJr06r6gytYFjJGzKUufwMYCqi+o4Vh2gPJqlp3ru3BrMgLghJiF4QM/yMPpdiHDGtAh
         ERwUlr9H1uU8cxzsY28a3i8ohaNU/1yBBwhPW8WBoENFtSlI1ykqHbO5bQ8lMfzJwyGX
         fq02QbvO5oVcF097vFmSCGcpZ5a96ws7Yv0z+Wks3rszmm68tLUOIdbJfEYSkdDRZx+1
         ptS4ReaBdNst/Urfljf9F+cWwQ5AtxFrTK5xa3UCg9lTtXTMcWLPNOLEOct+7tqF6Ws6
         JN1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796954097; x=1797558897;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0HaLbpyP8jFYsvd6zFYygKEeUdA8iH1yHx4wNszXxn0=;
        b=UM1uw2OiC7jB27RglBm8aUOE4k5os3w79EIf42FWzLgYXTn7BuJgJ210/vRP66zu9f
         xrt+3f9DX4M33U149/0uSnADffqpHBaOk2xZMxZcSFpimXlpBM8ZCymLmt41mHyrGecv
         zMa8Z/dtMJ1ofFu0IgbAL198avdReVXqCOh72/bflAQEjGaK2Q9hIEVXKSVcnSx4HNX1
         L802zr8vsxzGjnaF5pIz+PSTZMSNz5QJn+xRh3Qt55pISYBkY8QEr2aCc6vPxb0iV+e3
         Enbkt5x1B/PvW/5xkBDFY/8rqt+NM28J3Qzys6DVSkbYIMmLCEK48ir6KtAgZyP5P4vl
         H8Gg==
X-Forwarded-Encrypted: i=1; AL+hErFhdi8t4Cb/fjrAyBekA5qyrZJPT9oYg6YooTxrqAgfAd+2uon7/9KPH8Fv6421GpCKy02d1/6KoFR/LFs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8qI6CezDTfbIMhwsiTUPkB7GNCQtmHRmULZ+LZTv6BFgcf3eVm
	qxC0NgRGLBcktqwiAMasVxYHPqx8gT4Jrc1IqNv/d2hzS30+qoddcuaA
X-Gm-Gg: AZFdTZfwm+aRyLa1HKH7IfUkEITnrH1evxZKFUvo9DwvXyPDZ6pY8IucnnpG4A0vTB1
	YaMwdHYB1fz2wcWjwK0xUBE1+qv88GaI39sXbKsokTK5VVUdU/pZw3crrN2TlQOouLVWKYUgqNZ
	36BCPyUdU0Ld2Ciyb+bi/KIi5auBpCXaakxb9b/HqTBR/4tub9Qhku4+k4JpG9X80cFPd93ECAg
	OIc3Ra0HFdgEcx/U0wvSwCtDNgXkTKFhvze1BS6YGvCuT/y0Rwr9D4O8fCD0UEkAJR5zNp5C4gk
	p4sDYoL91A2kTKUdM0/F2MJ3rQnKaISXQxAy0y24lODgVdKgaEh5hn9kwJwV1nurQNZSK4AUnKm
	w74pPddiSWV4F+RddyCV8R+zDYjzBYYz9d1uev+gtzKBHyiM27xhDJMU3coAKFPcMwEyxy9rxYg
	OwlQs78rSZH/AqImAp8ngjFW61+NMzOSjPiAs/Kds/gJxOtEhOd72HS7sRdZjoMTrYyyXxU9v9a
	PMXJ0BmFwhJVEhD9FdJMpBaiioGEwuRIU5Phbbq004cqbfibQxsbXSuY6sDQBYSvcVIWvkRkpqA
	VSV5X/BW/srOFAWPP7dT7/xMxilsf9SesRTi/5nSbZdL173EYttkCqlIxEnDMGvMwseIK/hK6Wl
	2u8H+YH+fTo06E0hsOQRrbBm6DeGYthx6bg==
X-Received: by 2002:a05:620a:45a5:b0:949:bed0:b895 with SMTP id af79cd13be357-94ae6f0b917mr150188185a.72.1796954096766;
        Thu, 10 Dec 2026 17:54:56 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae50f0892sm104742185a.35.2026.12.10.17.54.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 17:54:56 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Josh Poimboeuf <jpoimboe@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] x86/unwind: Recover the fgraph return address behind a rethook
Date: Thu, 10 Dec 2026 17:54:50 -0800
Message-Id: <20261211015450.54854-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261207101214.GJ2668564@noisy.programming.kicks-ass.net>
References: <20261202001852.71375-1-evanfengff@gmail.com> <20261207101214.GJ2668564@noisy.programming.kicks-ass.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, 7 Dec 2026 11:12:14 +0100 Peter Zijlstra <peterz@infradead.org> wrote:

> So what is the point of unwind_recover_ret_addr() at this point?

Not much.  With this patch it is one ftrace_graph_ret_addr() call in
front of unwind_recover_rethook(), which then does both lookups.  The
two can be one function.

> And if the unwinder is supposed to handle all this, why is there a
> 'naked' ftrace_graph_ret_addr() in dumpstack.c ?

show_trace_log_lvl() reads every word of the stack itself, to print the
'?' entries, and translates what it reads on its own.  It does that for
fgraph only (since e18bcccd1a4e), so a stack dump is wrong for a frame
with a kretprobe.  v7.4-rc5, kretprobe on hrtimer_nanosleep(), a task
sleeping in it, sysrq-t:

   do_nanosleep+0x72/0x130
   ? srso_alias_return_thunk+0x5/0xfbef5
   hrtimer_nanosleep+0x73/0x100
   ? __pfx_hrtimer_wakeup+0x10/0x10
   trace_clock_x86_tsc+0x20/0x20
   do_syscall_64+0xe7/0x4c0

trace_clock_x86_tsc+0x20 is arch_rethook_trampoline().  /proc/<pid>/stack
has __x64_sys_nanosleep+0xa3/0xe0 in that place.

> Thirdly, since this is all conditional on is_rethook_trampoline(), I
> find it very odd we need to go call ftrace_graph_ret_addr(), rather than
> rethook_find_ret_addr() doing it all.

ftrace_graph_ret_addr() needs the address of the return address on the
stack and the fgraph index of the unwind state.  rethook_find_ret_addr()
has neither.  It gets the frame value that the arch code stored in the
node, and only on x86 is that the address of the return address (it is
r1 on powerpc, s0 on riscv, r15 on s390 and 0 on loongarch).  So it
would need both as new arguments, and the s390 unwinder calls it as
well.

> IOW, its a sodding mess, please clean up.

Would this be the right clean-up for v3?

 1. A single unwind_recover_ret_addr(), which asks fgraph and rethook in
    turn until the address is neither of the two trampolines.
    unwind_recover_rethook() goes away, and the two pt_regs cases in
    unwind_orc.c call unwind_recover_ret_addr() as well.

 2. show_trace_log_lvl() prints the address that the unwinder recovered
    for the entries that the unwinder reports, and keeps its own fgraph
    lookup for the '?' entries only.

If you prefer the lookup of 1. inside rethook_find_ret_addr(), with the
two extra arguments, I can do that instead.

Thanks,
Yifan
