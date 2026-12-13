Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797177078;
	b=Ki8bWNtdkGBmWt1nSv1ym/1wbY020Xcw6uCWJnqE379RhZH+FW4je2RGJDPBABkY7cP/
	 eMlif9+5zK2IuMy2FO+az2wGtAZ65WDgJ1cACANDWdk1ahF/P3um9sApCTFDpa2LKGcCS
	 NeJfabxsxF1cQ0nocAy9/eTWVBXlE78MtVdwztKaHriAHogxg+XVCuzbV+qp/85uPr/sp
	 RDLd4eMRTCtn/djc63wsjjb800zbKQ45XrmvPfOR16DKoP7CVZbaZqEovxZgkT15Hy8oR
	 mURMn7ZAbskcTMD7cGtRBlLruByAKhqchzoIMI5qnL/jbuwsk8Sjz9cmaumvQGFgUDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177078;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=T8YSm7+wjEc1CkwiunrW3C5s10NSP22JJ39Pb+PZCI4=;
	b=2KtI4SfWuQ8dHM7Gcc8T1/xq+UV2pNHmMgNVT4ZJq9AtES0qFSIWt+ze33oloAMEMoJ6
	 ky1vvC7aihHAn2uuKoIBhfzk4srNv/1fUDWbsiaD8BzEdYkWn42BOo1Oq9v7E5YvzHh5E
	 +cmo7ZNRbmosfZJBJluqkoxny8VmVUkGFW/o/bHT3sBo8gDMCcAWrFJft4GlNgVBpthHK
	 T7ZcpRg1U5DVVkr+G68ajT8zmqAW7YWDlmRv1ZdfTOfPaT7Xhmwz+7YodAYINfUNJ9Lzp
	 ZzB9UU0OTw/Z2iBZIpD50ZW/47L3TM5dB0uCVt1x3PmlQ91sU8l9Xoa/Q5Rq5J2bmgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GcBY68e8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B58A606A33F
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 15:51:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B58A606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GcBY68e8
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b5e346b658so21627217b3.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:51:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797177077; cv=none;
        d=google.com; s=arc-20260327;
        b=SfDrPNXZJFyruZASYJrqi2ugYCvv4TUdQUerBoDNEdvaWVHulBlqyKm21c/1zYUCbl
         84ccfpvwjBhoVO2gjLX1FwP3yamtBdm9QkgO6zStCA6H7T+pO4MaNAswCR27wMuUS5nA
         atgE5Pb50Md0BqL/PPtTSTzSDukNlVktYp+af7hBjb1hdFFxFwtMZWMHFSJTERmjIVBV
         REI7dQdjGyzWCO0f50Q2ezoDlJt8MI6L9ivmsS95feAsaBgko6lQwU8TAVq0a4d0tBoS
         rfy9pMmAi4FoTXyzUjBkVgydsFOrSbmGuJPlzESlOkUYXMbDZSFTO2yCeFqAf9h/lRkr
         9MiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=T8YSm7+wjEc1CkwiunrW3C5s10NSP22JJ39Pb+PZCI4=;
        fh=xdiaWKKg5swf2iO6vbAoM7F1D9w27/y2CNSQ5t6AFTI=;
        b=JTqBKU66SmLuSwLDHHiRWfaAP0lDb3Xw82wDkqANhzf2HpcE9cq7GwQPkQkxsOtRUW
         4zhrmZkmm1VFbh0FvU2T7kdbnoqwh2Lcw3tS2qXuqYKD3sftoTNg5w7hIxyGcigm+aee
         EJtVpgjXPms2bPuLS4ylAYm8XXiLC1RsxypZ4JhxZV7X+XahTUG0GurnesyBLEmHulF3
         1CIc8fyq8vvBjnW2MTeo60rxCcjcKN61sYnOEnbjBfxXIhhJu3bi70JJDI451T8AwVxD
         2S92Nc3RIJb84NtgUNERmxuvZhCeK+M5QythA9M8gPyqZeL3UAzqL98m/GHum81NI/BK
         BJ7Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797177077; x=1797781877; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T8YSm7+wjEc1CkwiunrW3C5s10NSP22JJ39Pb+PZCI4=;
        b=GcBY68e80Kp3nAWfI2TBaFcTn5Qrr6hauY7oOQuDRK4iYINAjKwJQSeSsH1h50q7Z4
         /9b8YYxMe5D3psI2fE3iX21K8amVNY7IzH4G7vvuPTxX0EtzCw0qpEpQwO3O2an34yBt
         PHipJ7/rcYvRERA/L3XQxaa03DIARm9AJtQCNEgAjJ+rAw3HsFvjaADpJL91uL2dOx6i
         o4AoE/NlqsFKJ3qPE8X/8vN2rIlevLVEToOEXqTqS+EwnS4VTJr8bUcLXSVQtK5H0lYH
         FdJiKVxHP22guEnd5J3ehonCBql/CCF5VoJYnBHmtmJ5v18qvfw1sw47dH2bApzYdfbG
         qG+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797177077; x=1797781877;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T8YSm7+wjEc1CkwiunrW3C5s10NSP22JJ39Pb+PZCI4=;
        b=e7X93NWAh3QG/xwvGEDr51sNHkHaqHn617bsynQNCTxSp0TQZfq3VaRytZT6Ak4tJE
         ercaPSBGmstiLA+Sqmd4uvuqGWaJUoCh5OwiqTJ4t8DrnhS0U0sVT9HykzT9rcnA/LM9
         Ue9he+jx+Hmb3elLCAZwnmNKlsf+G1Lb6G4ggpX9HGbNk3Q+HLuCDql5NdaMoyMRSS8S
         zusHg/+lZBDuYxBavP132GX7j8k2xy23WedkQoFPejcF9HcikkQr+ZqaOzUrff/2PWz/
         t5xfXMNgqEJJaJNUl7ulTwsnujbAbtcyA8FpZ6xFEwzYzIoMLp3mzC2HuI88Q522fZ3A
         qoFA==
X-Forwarded-Encrypted: i=1; AL+hErFampCuNLBFMFP7v0jXLM77UyybQ0pUEyBtFdYtln82GH/bb9cy5fVIgRdYC/S26mJQkIfsUol8RlQJ6sQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMLHl8N5vu3ZoofoWe5aXOPRBkYSmz/QD61yCzXq4ciCCdMtp2
	54pe2o8kwjwY4cLynNha93Iw332EF98mWAMQuenbWOj+vkP5ZSmIvMftNWRHA16Hoy7cxhLihQh
	A0n2eU9gYAdnuWyFQVmjACZ32JFbFQ54=
X-Gm-Gg: AZFdTZc/96WzXzicsEXWuV7afbmXTwUweSFILKKN0Qj5h8u+cWI3PbvgCh2iIKFMqXC
	djEwQnBT7r7rDszt9o9QX/EUgh8Ke/BNat02LdV1azEGqZ8yG1Elc1lMrRvqT+opHBjNuB2hJai
	VBqKh5Yp5M2mXfurykuoHS0PNxQTw6PXF6kLA8axQJ1DYf/YuBVypZjjz62WTWzJIXkU0CI6nQh
	RAJXnAgo9h7vFKwAen6rk0OkuVTjoA93f5xBHkf+F3jWxySLDm6toF+1L66pEm8TuRmejhhYMJn
	FC0dMsAUIfq3d/mh5LUWBZFNn+JqBqO4dzaoL0GnK4YsDFDuSYVlV1+TkDg78wGT0RoPPK484JN
	7kwJCcRw81v5JUxFd9vPSpuxc6loG70xxFh1Uxr7GKDjZJLdiDMAoaeosr4K6FigOj/rZrXFtP3
	r4gzqLgIOtbGBUeEs=
X-Received: by 2002:a05:690e:4002:b0:680:1799:486c with SMTP id
 956f58d0204a3-6806424865amr1844109d50.6.1797177077351; Sun, 13 Dec 2026
 07:51:17 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212-jump-batch-261128-v6-0-3c6a1664e80e@gmail.com> <20261212-jump-batch-261128-v6-4-3c6a1664e80e@gmail.com>
In-Reply-To: <20261212-jump-batch-261128-v6-4-3c6a1664e80e@gmail.com>
From: jim.cromie@gmail.com
Date: Sun, 13 Dec 2026 08:50:50 -0700
X-Gm-Features: Aa3M54pp70ZPs45h_oTzVYIOMcza7gtSffWj1cWitB1-2wW5AYdXXd7ISi1RUDc
Message-ID: <CAJfuBxz0OQsfCVg4mOEhsyvRdi0MoW4fBGMdjVWB-RHWD56Tgg@mail.gmail.com>
Subject: Re: [PATCH v6 4/5] dyndbg: Batch static branch updates across queries
To: jim.cromie@gmail.com
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Peter Zijlstra <peterz@infradead.org>, 
	Josh Poimboeuf <jpoimboe@kernel.org>, Jason Baron <jbaron@akamai.com>, 
	Alice Ryhl <aliceryhl@google.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ard Biesheuvel <ardb@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 3:47=E2=80=AFPM Jim Cromie via B4 Relay
<devnull+jim.cromie.gmail.com@kernel.org> wrote:
>
> From: Jim Cromie <jim.cromie@gmail.com>
>
> Enabling or disabling pr_debug() callsites in ddebug_change() currently
> patches each callsite's static branch synchronously, triggering one
> cross-CPU text-poke IPI sequence per matched site. Because
> ddebug_change() also acquires and releases ddebug_lock on every query,
> semicolon-separated multi-queries cannot coalesce updates across
> sub-queries either.
>
> Hoist ddebug_lock and wrap the sub-query loop in static_key_batch
> inside ddebug_exec_queries(). Disjoint sub-queries (e.g.
> "class A +p; class B +p") coalesce into one shared text-poke batch,
> while overlapping toggles (e.g. "module foo +p; func bar -p" or
> "+p;-p") automatically flush the pending batch when revisiting a key so
> the first state settles before queuing the reverse transition.
>
> 1. Replace mutex_lock(&ddebug_lock) and mutex_unlock(&ddebug_lock) in
>    ddebug_change() with lockdep_assert_held(&ddebug_lock).
>
> 2. Acquire ddebug_lock once in ddebug_exec_queries() and wrap the
>    sub-query loop in scoped_guard(static_key_batch), flushing all
>    queued static branch updates before releasing ddebug_lock.
>
> Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
> ---

Sashiko has offered the following (muted, low priority) feedback

Can deferring static_branch_disable() allow concurrent callsites to observe
updated dp->flags before the branch is disabled?
CPU0                                CPU1
ddebug_exec_queries("file foo.c =3Dd")
  scoped_guard(static_key_batch)
    ddebug_change()
      static_branch_disable(...)
      dp->flags =3D newflags
                                    if (DYNAMIC_DEBUG_BRANCH(id))
                                      __dynamic_pr_debug(&id, ...)
                                      __dynamic_dump_stack(id)
                                        <-- spurious dump_stack()
  /* static_key_batch_end() */
Previously, static_branch_disable() in ddebug_change() patched the callsite
and synchronized CPUs before writing dp->flags =3D newflags.  With
static_key_batch, the disable is deferred until static_key_batch_end(),
while dp->flags is updated immediately.
During that window, a query such as "file foo.c =3Dd" that clears p while
enabling d can cause another CPU hitting the still-enabled callsite to emit
a spurious dump_stack().

True, but irrelevant:

1. pr_debug only emits debug output, it doesn't alter functional behavior=
=E2=80=94
    which is why callsites have always been async against ddebug_lock.
    DYNAMIC_DEBUG_BRANCH(id) checks the patched branch
    and __dynamic_dump_stack(id) reads id.flags locklessly right after,
    so any CPU racing ddebug_change() has always been able to observe
    updated dp->flags in flight. Batching just widens that existing window
    from per-key to per-batch (~5 ms per 256-key batch, less for
smaller ones).

2. Two changes to the same pr_debug aren't batched together anyway
    jump_label_flush_key() flushes the queue before touching the same key a=
gain.

3. =3Dd clearing p while setting a print modifier on a disabled site is
a nonsense query;
    nobody writes it expecting atomic suppression of dump_stack().

thanks,
Jim
