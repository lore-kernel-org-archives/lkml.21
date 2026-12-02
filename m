Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796230147;
	b=rrj8p0p6hO7+WIjbUgue0wylE7GQc/Bm5rOBAQFRvGQrY89mecwG2C5C/BlZ8E4FDA1T
	 8jKO+tHwwWQTmkMbQ4Hk0SqbiSWgVlUfzrp2d5RddMfTumdZsCxOV3tfEA2+AerNV8fhy
	 H+h0vXUDGzBv521J2r6gbX1yV87R24NggXzmJjXmhW4cP1a7KFuFeXI893M3c/o9MOx9w
	 MKV7tOIQScCODOTZDeOoRMkIRnEIrM1oc82AFjJPzpxre16jZn9khMTzMsUznYmKS8LGv
	 b/VQ7juD1tVhBZgX0sDpG61vqUeENNsP1LJFT/Q8qRHTIWUIUDqbLkDUKNWJgw20HIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jI+Rs/TPfHGGpIlb9qbttRZditrVWDYuiqyqwFtww5o=;
	b=yf8fHgnQt/RGJTNPwJGyMh10elJ1S6igbTeUI0JZbQCwhP/K9oza+2IUwb7soW6j5g+c
	 0TVb+jBs/mcknfWASbJl8dFTvVGyFbXKqEEcSQO6m3ynZAMDPO68goamanwwg4FJU7h7p
	 humH3ykjhJbI/GYPCVpt/mkisV6X4FLCjjuoBcmw5WY6cO/avxc0aGd/jE6JwaXl065FK
	 YiOl0uwUeyji+9tRLSBZRXsSY8jvwKscRNheHXKAVFvL4mDWAnW1GX+fJPeiwcBZTIr1B
	 9WUD02MOPl+PeBzmeoLzWENHIsS5ud4W4OGe9+j2ROVGo43EU4ULBVGlXhSN4HmwxVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nMR1Vfff;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6365D606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:49:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6365D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nMR1Vfff
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c50ac25cdd4so1644319966b.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:49:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796230145; cv=none;
        d=google.com; s=arc-20260327;
        b=V0+KgtEvG8x2KsdqszrOMzhuip/fXcJ0ghZHJqISKP2vvgFQvO24XJGzpoSPD5htRO
         k/WaKXIXIBupojR4+3LgKk92/pWCYsX2uRhMo+2/OGQwC3HZLYY3hC4o7BG55yNC335U
         MDnysQmMaUA+QrKxEJoySAjo5LKy3KYeHamL9YaZEhZGEwRJkyxEdbwi/C8ZWj8LF8X7
         5LN9UoaPchJu2ZazOXUnQn2U4EeYTGsIkNqH7hSk5RRBQoRshXRhdUqTZUVJs+5UHo4n
         68kz4ZQB9H/kT0Fc2/VvX2cHbcmKwG/RPCiWv0iSnJwRrU8OtZ0iU+NsH25ATTbGs8pJ
         A9Gg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jI+Rs/TPfHGGpIlb9qbttRZditrVWDYuiqyqwFtww5o=;
        fh=Uma0oE4yQxzEWQFBNIYRumSIIscLqhcw5/rZjuqUE2U=;
        b=iivxyxLMff4JoQr18L3wB0y/0EM5ACvhqaQCwjXfhpSBCH7g2vFPPBtLUjg7mK5SJj
         D8pYJS8PoI2YhWhKuMW4WcS9Iyp73Ve6Pmtzb9KzhvOS1xiDCWTtQrxPd9i7Ufh8a1b5
         HvktZ2JJ+3rAxMVNvcvQ71nnADlkVZy6Y7e2ASeC4e/wmtDq0yAVIWEJRgrgSqpGwkR0
         cKr4extJBbuBYmfOK+1WcDsd3BkJXcHRnSM58vxB4kEEOq+aa9ukYcb3XqbDuwuYchll
         FWSxJ/rKGABDPvp/7c9TIqQEzwvJUITplcYSudm0gB46i4KEknXLmlD/lPzvR0reuWQC
         U+PQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796230145; x=1796834945; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jI+Rs/TPfHGGpIlb9qbttRZditrVWDYuiqyqwFtww5o=;
        b=nMR1Vfffe5Np5jIYB+QGcdKUwrO+CguGblTnixY3nbDyWHhH22Gm+0EyO1Tgk0sGoW
         bAq7ewGIPPODALuRXsqw1HDq5a2/5eGabNNYsMzupb+1El7pbx4l5e43kz3+kK/K9qs1
         HNUsv0PwfOGhTYEdIgF/IGx3cCuRIA/7jZN7YXi69y/Y80f+xQpSv1y9GYiCOi/wZaBZ
         CkpNMcxejIMeMMzi4r1bP50uJplif74IwzL/+l3shBHCtoQ4xPYNF6bPbg4AIENhkVwt
         XdluNfUjZyN3VkeEMcXC/kGge+EOwRWqNIILOdu77P3pgKQrGb4nomg26rW0ezPZklaf
         q08A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796230145; x=1796834945;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jI+Rs/TPfHGGpIlb9qbttRZditrVWDYuiqyqwFtww5o=;
        b=U67ggrFPqY5TwKZ+JHW4M6TxsXtFU+qbP4LYvFWU4RQ/4kPGB9jWPJgOlFlCiP1TWg
         aI7N7MLjzT/LqxPw5X3bjJcDRCg3rrPhc3y1EIVA9ZSTXa6byMyh0SziPXDAnkAKOiRf
         MZDtZdZ0Iku7nSkApOa7eUJiz3dwKm6dF0fe7G1D1Jw+Ui0fRhSn2BSaD94VWSg6njJ/
         dkl9OAkbnH2W5Rj+Q8sX8/wWTENstGR+0IkkPNqzhgxT5xNxXoCcBkEE4GevZWYBntC0
         iWbimS24S2se13+LkIAApZUlnYFX1KMTqgmDcuM84fOBiX1aX2Rc5xB/fycULJNcZ4Rs
         U2Vw==
X-Forwarded-Encrypted: i=1; AL+hErHdobV/womssRZIXv8eNhMLYADw1/mpWCNsVU2aQ0rIErnOMFVlwKBWx6jcW3SLwAyRL2ZBqAwbAUbJ3DI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8HoKyS5atzq9WmTKMAtcldzpPnp4Z6lJNhalJn066dT0jD16Jr
	daHhNq6Th9KRvlfayacdWuuxyBTz1oZTIaoLwkALnjMer1S/QX1D/kuq0IawZ39DCEyieIxF5t/
	mBEDdI0BmnglZVjIqEOqCZprVzmq8Pew=
X-Gm-Gg: AZFdTZezf+HCEeCBBaGktbCIRN8rc/K3i2EIukqySAL9tHeQ8phqBqHCLsh+1F567Ax
	SG3OAVfqKBl4aOg9+YL1giBUBKaGcwYSAO0RQFJNXW6McCojGDVWRHAn2syqcO34X+SqZgZE4v7
	YPcxMWl1CQ8bWQvyWiq04xzkFmbFw4covT6OZpdU82TT3nwOT4EYgXEPfLNzdB9Zb88RxjtGaCL
	85fwRAA6Bgm2t12dP68wsGw16KxNv+KErz8HdXlqTWSJkNoodT/G/8Qi7kEn5T6IJJBQ0U7egSb
	sADMt2S4/43Y1O28eNM5sNmVoyqcBfFBRQeIlGgis1DRFDZweabEoGeGo3bNlEm1TyZZ598QbMS
	h9ueaY/6Y4tyXHTGwz+kpG0L5Mr+uf8f8KYnAr87Y4wAfAMecySxaJHnBm021fEhiB0yJwykprJ
	66uK6wGSBNLaGeXoQ=
X-Received: by 2002:a17:907:2d91:b0:c51:982e:28bf with SMTP id
 a640c23a62f3a-c51982e29d1mr2064271166b.40.1796230144456; Wed, 02 Dec 2026
 08:49:04 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201042523.444837-2-bestswngs@gmail.com> <20261201163652.61db0e63@gandalf.local.home>
In-Reply-To: <20261201163652.61db0e63@gandalf.local.home>
From: Weiming Shi <bestswngs@gmail.com>
Date: Wed, 2 Dec 2026 08:48:28 -0800
X-Gm-Features: Aa3M54oukJXHy7AuALqvvz07X5Hn6AZIhTny-HjHBzefgL_TgVqVV836nLJ_P0c
Message-ID: <CANgPUi3n5KwTaR58aTZhSdGrVLVAUKGN1ovF51_W59fcYGQKYQ@mail.gmail.com>
Subject: Re: [PATCH v3] ftrace: Finish removing subops after a hash update failure
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, co+bba0c6b49150bef3@bugs.sh, 
	Xiang Mei <xmei5@asu.edu>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Steven Rostedt <rostedt@goodmis.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=881=E6=
=97=A5=E5=91=A8=E4=BA=8C 13:36=E5=86=99=E9=81=93=EF=BC=9A
>
> On Mon, 30 Nov 2026 20:25:24 -0800
> Weiming Shi <bestswngs@gmail.com> wrote:
>
> > When other graph operations remain, ftrace_shutdown_subops() removes a
> > subop from the manager list before rebuilding the manager hashes. This
> > non-final hash update only fails on an allocation failure (-ENOMEM) in
> > rebuild_hashes() or ftrace_update_ops(). If rebuild_hashes() fails, the
> > subop remains off the list with FTRACE_OPS_FL_ENABLED and
> > FTRACE_OPS_FL_SUBOP still set. If ftrace_update_ops() fails, it adds
> > the subop back to the list without clearing those flags.
> >
> > unregister_ftrace_graph() has already removed the operation from
> > fgraph_array[] in both cases. In the fprobe path, ftrace_free_filter()
> > then warns and returns because FTRACE_OPS_FL_ENABLED is still set, whil=
e
> > __fprobe_graph_unregister() clears fprobe_graph_registered. A later
> > registration follows the stale FTRACE_OPS_FL_SUBOP state into an empty
> > manager list. rebuild_hashes() leaves its output pointers uninitialized
> > for an empty list, so ops_equal() dereferences one of them and crashes.
>
> I'm assuming the above is directly from AI output. AI sucks at making
> readable change logs. Can you please reword this to be readable by humans=
?
> Feel free to write it somewhere in your native language and have AI
> translate that. I'm sure that would be much easier to read than the above
> text.
>
> >
> > The reproducer hits this by enabling function_graph with a filter on
> > tcp_v4_connect and a return fprobe on udp_sendmsg, then using failslab
> > fault injection to force -ENOMEM in ftrace_shutdown_subops() while
> > disabling the fprobe. Updating the remaining tracer filter to
> > udp_sendmsg, trying to re-enable the fprobe (failing with -EBUSY),
> > disabling function_graph, and enabling the fprobe again crashes in
> > ops_equal().
>
> The above should show the actual commands used. Not a run-on sentence of =
a
> description. Again, that's very hard to read.
> >
> > Finish non-final subop removal on both -ENOMEM paths by clearing the
> > ENABLED and SUBOP flags and managed pointer, and initialize the
> > rebuild_hashes() outputs to EMPTY_HASH so an empty list is safe. Since
> > the old manager hashes may still include functions needed only by the
> > removed subop, keep direct graph calls disabled on an update failure so
> > each remaining subop filter is checked; restore direct calls after a
> > successful reduction to one graph operation or on a new first
> > registration.
> >
> > Completing removal also lets callers free the subop filter even after a
> > hash update failure, while graph callbacks that entered before removal
> > may still use the operation or its filter with preemption disabled. Spl=
it
> > unregister_ftrace_graph() into removal and synchronize_rcu() wait
> > helpers, and clear saved_func only after that grace period. Keep the
> > public API synchronous, and in fprobe remove the graph operation
> > synchronously while deferring the wait and filter free to a worker that
> > is flushed before reuse.
>
> The above also needs to be reworked to something that humans can read and
> not directly from an AI (unless its a translation of something you wrote)=
.
>
> Thanks,
>
> -- Steve
>
> >
> > Oops: general protection fault, probably for non-canonical address
> > 0xdffffc0000000802: 0000 [#1] SMP KASAN NOPTI KASAN: probably
> > user-memory-access in range [0x0000000000004010-0x0000000000004017] RIP=
:
> > 0010:ops_equal (kernel/trace/trace.h:1011 kernel/trace/ftrace.c:3416)
> > Call Trace: ftrace_update_ops (kernel/trace/ftrace.c:3464)
> >  ftrace_hash_move_and_update_subops.isra.0 (kernel/trace/ftrace.c:3795)
> >  ftrace_hash_move_and_update_ops (kernel/trace/ftrace.c:5096)
> >  ftrace_set_hash (kernel/trace/ftrace.c:6007)
> >  ftrace_set_filter_ips (kernel/trace/ftrace.c:6021
> > kernel/trace/ftrace.c:6770) register_fprobe_ips
> > (kernel/trace/fprobe.c:290 kernel/trace/fprobe.c:1020) register_fprobe
> > (kernel/trace/fprobe.c:979) __register_trace_fprobe.part.0
> > (kernel/trace/trace_fprobe.c:838) enable_trace_fprobe
> > (kernel/trace/trace_fprobe.c:823 kernel/trace/trace_fprobe.c:1483)
> > fprobe_register (kernel/trace/trace_fprobe.c:1553)
> > __ftrace_event_enable_disable (kernel/trace/trace_events.c:913)
> > event_enable_write (kernel/trace/trace_events.c:943
> > kernel/trace/trace_events.c:1995) vfs_write (fs/read_write.c:665)
> > ksys_write (fs/read_write.c:719) do_syscall_64
> > (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
> > entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121) Kernel
> > panic - not syncing: Fatal exception
> >
> > Fixes: 0ae6b8ce200d ("ftrace: Fix accounting of subop hashes")
> > Reported-by: <co+bba0c6b49150bef3@bugs.sh>
> > Assisted-by: LLM
> > Signed-off-by: Weiming Shi <bestswngs@gmail.com>
> > ---
Hi ,

Thanks for your review. I will rewrite the commit message in v4.

Best regards,
Weiming
