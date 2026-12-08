Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757660;
	b=T3IsGei98RU2AV5s7xnwcJiYRSGsYEwQDby10FhbI00fyOoh9gHdFK1ZVsTRRTVQQdyX
	 Qm9QK6QiA+ArnicC8PbWS2jlY7ZpN8WPcPUebh4mz10/2KiGX2aI1fJWEi16XWRMkMTVQ
	 0qVFM9M4bp1dvWGiAEca5v6gnYfpjNOSyak7yEr+mppdWpRqgyONZNlREf2icD5r1JUgZ
	 iKkGnd5J4KZwfTCzh7za1OpcxlimPYVzr2XfVoeZTlj9/Jma6oe2DTmTPswnb8azRLXzl
	 uaXTfwfn9KVzsp4oFeWgndck2ipCpw2IGqSXnBfIQ61f1ICaY5QIR+4GxXH5R2XV20w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rANsrkLggElzLhLgJSgtQgO1pgcPrugvqRWce5WOu4s=;
	b=Oi87aPKyUITuAPf+qn244RR+CU4U74ZQ0H2EXwwAeGeuw2X38J88/t9i1az/CSAGgPsr
	 JG+ql1SVpl4JjvkS6mU9FpXnNuFg5L08rm0O9H6755qRXZgpeTpGBmwsu5rbtL5n+LLgb
	 i5pgtgH7fMuVxnrkkCyHSrdw23dfk0tEkVmQ0Q5ufXqhjHoolGCtMAX/9DAIfZM3MdxH8
	 vGuEzUzjfTMb4LN+P/JYbjJsWoCe/g0PDEJapYArJ67zt7MNyazx63pukSfa/I85Id/Jv
	 g61+SviPK5IC7eWBI1q8t69Ec+aOepABMAo8S/jBtum09wLtpq9YU6oqRWhyd2DW9qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=HmX91yEe;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E61B606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:21:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E61B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=HmX91yEe
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5552e47aa3so9120166b.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:21:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796757659; x=1797362459; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rANsrkLggElzLhLgJSgtQgO1pgcPrugvqRWce5WOu4s=;
        b=HmX91yEewdfLMjJNS4ucWiRFw0jDxDGjqlNuIMnoC2OU8Q8i2AEMzSfEumJfn3HSao
         FPnEX2obxiXGR3LKP0b2hA76rpzQdxdh0Fav2k9MQQ0YgyfBLkMlJ6tf4miVFmKpXsqw
         9lyYaUsEPwkbDERplxyIl2rV3+MWJFBfmCClA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796757659; x=1797362459;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rANsrkLggElzLhLgJSgtQgO1pgcPrugvqRWce5WOu4s=;
        b=sAGs1GyzTR1FFEQGJ4XM6yIit57K54CciOAtFFk2KgHaxVhssSVhSGF1T4S5RuD3CP
         WRIorCApVi89tv4Kdnm8JTaqb8NHVuHu5JCNddVTG/8CrZ3VqWr3p0bbizGaFRQP87PF
         zpNQAdp+mPpSVkwBGecG1DUGNFJUSauNFePoBPz90UDhrMx0Br56V41gAIcYl4qjLuuK
         pAxaibvtXLsEFH0X8TXfPAZ64cbJkKcLyaN9CwhpjIr2UGPRSTZBbnk2AMCy00286zgA
         QloCRqTexWlERRz/FE61oUTLJlzF5lpPH9PcexgSiRpItHWj1YPrppzaiQTkvLuLiGRg
         g2DQ==
X-Forwarded-Encrypted: i=1; AL+hErFkt74UPmOXkwNTIJLe4imB+GNwjW1PRwAibuZXrPwkA16WNq6GKbMA3Dc9TOYRCWRrzH+wAQXl458xR6w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/OqDm89MrJhpx/RAuHanwOC17DsJqE9NvWgMYm5OR+vOE48f2N
	VRBmsfJ1sECgtQjYW5Y4NNfZ9caDbP8v44uj43FPlN0W6Q15cEjAD01+QZxwQttyUNS7gSV6LoN
	9YgJB78NK
X-Gm-Gg: AZFdTZc5odQjK4u+5irCXX10kMTvJZQYj5TOBlBWp8nTJK8ukXtuG9Cz8aLbpyuHq0e
	gE+kzwQTUgOitQhngNYRtAeMGV6ku0pEW8GWmVI7BqYFVB57xCFzBZhdpmlMMH1V3673wqJo61W
	MsZgSwkJT/F35/g0CvqaQl3GhDFfpYPMAgYXeLbKTqX3oE+9Kc/EGVyy/l0mXm5XXp6Yr5EiLQL
	iTpRyoGVDg+hkBZhOwfGOO8pNnEi7eAORTfw6wTcmS/KGTKjr3JunThE24/EMtqaCiK17Atnync
	EoIj1FjBSMLYa4aFyQ7WLozYr0uaolijh9ZsRW2fbQBZ46kNldmKEhX7cAIgW1dCrwf2DqL2w4f
	+QYtxJ7mumsy5+dhliVVpeZufIKq1atkoggDrvitBrIEY7p9FOxep0NYWAHj/drh2YRMNiaS9V5
	rXuE4YRcK/Xjgfj9pnzjrDjBR3nNnO042MphklPMZJSFVqPf8xTytKYo5bRgvZnom7XUQopPlkR
	XDkCrwed7GqexmJbzvaY15yuSir43PYs1vU+mEDp9GU59Gd3xDucQpWG1HKY/Xvjx1Sm+SoyiRD
	tlnQ0QrcXDSQ8fcreCkkoVfWym4HqjzXVpzb+SLpjc+ND8N/a2CimHJI1oa3QigZX5U=
X-Received: by 2002:a17:907:1b14:b0:c55:9198:a0ea with SMTP id a640c23a62f3a-c5596236b94mr40657366b.12.1796757658864;
        Tue, 08 Dec 2026 11:20:58 -0800 (PST)
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com. [209.85.208.48])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7e25sm5264666b.17.2026.12.08.11.20.58
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 11:20:58 -0800 (PST)
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b87a240de3so146505a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:20:58 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFU7ijDwRl8+nASiKKiEf/xE70UifHXYc92jA4E27G/1RX77wCZVlEudril26NYGokoe+jcBHLZp6Bgbeo=@vger.kernel.org
X-Received: by 2002:a05:600c:8b86:b0:4bb:6f45:2a6d with SMTP id
 5b1f17b1804b1-4bc0ed21f62mr6881605e9.12.1796757327878; Tue, 08 Dec 2026
 11:15:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207195925.14861-1-mason@kernel.org> <20261207195925.14861-6-mason@kernel.org>
In-Reply-To: <20261207195925.14861-6-mason@kernel.org>
From: Doug Anderson <dianders@chromium.org>
Date: Tue, 8 Dec 2026 11:15:16 -0800
X-Gmail-Original-Message-ID: <CAD=FV=WBc-moJsiVAm+gZc1x=7h6mOFXzubUQWyN0bPPdy0ikg@mail.gmail.com>
X-Gm-Features: Aa3M54pe8reOvyrWVCpy3lxst42xmKwka_8ls6trvcPe36vqO0RwKhoKwj1cTow
Message-ID: <CAD=FV=WBc-moJsiVAm+gZc1x=7h6mOFXzubUQWyN0bPPdy0ikg@mail.gmail.com>
Subject: Re: [PATCH v3 5/7] kdb: don't read the parent of a reaped task
To: Chris Mason <mason@kernel.org>
Cc: brauner@kernel.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net, 
	andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Felix Kuehling <Felix.Kuehling@amd.com>, amd-gfx@lists.freedesktop.org, 
	akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com, 
	kees@kernel.org, tj@kernel.org, bsingharora@gmail.com, eddyz87@gmail.com, 
	memxor@gmail.com, yonghong.song@linux.dev, martin.lau@linux.dev, 
	song@kernel.org, jolsa@kernel.org, emil@etsalapatis.com, 
	ihor.solodrai@linux.dev, jason.wessel@windriver.com, danielt@kernel.org, 
	kgdb-bugreport@lists.sourceforge.net, sched-ext@lists.linux.dev, 
	linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Mon, Dec 7, 2026 at 1:47=E2=80=AFPM Chris Mason <mason@kernel.org> wrote=
:
>
> kdb's ps and bt commands cause a use-after-free if a CPU is still
> running a task that has been reaped.
>
> A task that nobody waits for reaps itself in exit_notify(), and runs on
> for a while. If its parent exits during that time, the task doesn't get
> a new one. kdb_ps1() then reads the PID of a freed parent.
>
> The fix used here is to skip the parent of a task that has been reaped.
>
> Fixes: 5d5314d6795f ("kdb: core for kgdb back end (1 of 2)")
> Signed-off-by: Chris Mason <mason@kernel.org>
> ---
>  kernel/debug/kdb/kdb_main.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Reviewed-by: Douglas Anderson <dianders@chromium.org>

My local AI run pointed out two nits, both of which look valid but non-bloc=
king:

1. **`__rcu` dereference on `p->parent` (`kernel/debug/kdb/kdb_main.c:2200`=
):**
   `task_struct->parent` is `__rcu`-annotated
(`include/linux/sched.h:1100`). Directly reading `p->parent->pid` is a
pre-existing sparse noderef warning, and if another CPU is still
running (either via `nokgdbroundup` / `kgdb_do_roundup =3D=3D 0` or after
a roundup timeout at `kernel/debug/debug_core.c:718-719`), an unmarked
load can race with `forget_original_parent()` or
`__ptrace_link()`/`__ptrace_unlink()`. Since `kgdb_cpu_enter()`
already holds `rcu_read_lock()` across the session
(`kernel/debug/debug_core.c:592`), using
`rcu_dereference(p->parent)->pid` (matching `sched_show_task()` in
`kernel/sched/core.c:8221-8222`) would fix the sparse warning and
ensure `READ_ONCE()` + address dependency ordering. Not strictly
blocking since the plain dereference is pre-existing and CPUs are
normally halted in kdb.

2. **Header include (very minor):** `kdb_main.c` gets `pid_alive()`
transitively via `<linux/ptrace.h>` -> `<linux/sched/signal.h>` ->
`<linux/pid.h>` (same as its existing `find_task_by_pid_ns()` call),
so it compiles unconditionally across configs; explicitly including
`<linux/pid.h>` is optional hygiene.
