Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796922047;
	b=ohTBVWDkhSe7OcqpOZ2RiDZYjaxPUoN477+qV31ejlDcc8XRbFDBddnMWzmoN5iU0Nk5
	 gXlr54CYYY913xuDxMK/T6NQFsmNWLSGoaZa8HtYypX2pjKta172S98dmhnF3DiyHYatN
	 Tsou8MhqNf4JrU928sm1ESKXxIehz0dpkUs71eDcPfd9Gw/X5jgxbhnQxEf+gi+toGkWu
	 tJT+YjMpi1GCt0d1MDwGsFG6h8SdLvX7V495SuizysGtWJNYa0PTEGebY02lDHK44zUbY
	 AY/kYbilkV/3+eGvb/8bQF30ztcN/L7F9+K+prG6BFvg1K6FirSO/3WFhRW7qJKvIWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WaGPIdrCqW+RQs+VxZLKaKL7d0cfYyGLcntwufSKYaA=;
	b=had1l/pHp/CBXk0rW3ZMgzaU7zufRwiIIO/JIIyXNoeA0rnR6z9p3+wVWJBd93eYY06F
	 r7OL56l5pT1kU42qhtZXXZGwgTEu9/hq3XYElkmzZShqttDjaxq6wTUBoyWPDvP1RXavY
	 l1jrM/auraoM6FJtvtaCnW3XXFUJ/xB8thdgBOJgaS445lsHIgCcAS7Mho3LB/UmSr+qo
	 gpUVC45PKoGe8QD5OiOYXfM7RPX5c1tyZG/I0HUhBkV2lcQ4GIZMgVPUoBy8PHqZyn9mu
	 yqr+rU/QOA93MBIcCHGLKxkGyR6u4ucx8Eq9D4Mof4235/ZE0P+HRQ+BC1dr/I6kmVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M0fD3zF1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4450F606A680
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:00:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4450F606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M0fD3zF1
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c526cd606f0so3343066b.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:00:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796922046; cv=none;
        d=google.com; s=arc-20260327;
        b=gyVA+davrYIXmin93mSpPlCeoDIXZ6W6qiJqufvt0HjfR7xqN31d3aakJoP6lCRPok
         BX3I/+R04CtYtCRxLk5ltXMX5/vSd/7NXrG54x3X9q919PkqJgtJS5oYYXp3oWdrQBSU
         XqLN7uHAz9RLFpkGLagw/t/Up48MSdDHy4xuPPqdFhYAWPVT2t1jJrVi/Tj5/SQZtPTF
         DwnZiz3SSlFshyijurqrxUjDSFpWV2dF+eEWOxYlFv62H+Xbk/ceSI790CmrXU+4zz//
         xWtSNLsbe4EgHwlUiukB8eR0fPut787pz3Cd18J/SFo77owUz6OJenKYHJE3vs+fExyg
         FfzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WaGPIdrCqW+RQs+VxZLKaKL7d0cfYyGLcntwufSKYaA=;
        fh=pn9ZW2iCYdFQKmIgqbJ2nLfFzG91w474uO77P3jGO8I=;
        b=avi3JMOhYOxvJRltMjkM5X0F6DYMjR6PwUbLaFKRPGVpoI42DWoiBC2liCfY+1me05
         H/1x/GI7WZE3NIaAPAuHJyZLRl3qPOzcFic0kvqHfE25Us+/nwWqlOaH9XvvPlLhvaup
         lHVTjU3IzWtJAtAsfbIrfhZkXIAr56tCG1a/nIKiIppqTHuLLwGPcKAv/F8DiCUsaWv4
         2o503K8YzyuK6fMhajEKBpT7MLdxdYcZv/Y9OvP94j+oLK9wy+QoGtf3EtQMjYffodEZ
         2jmpBDd6lEPPPZ9qVpHiL+YwKpt63ViimrycucI7dKf48dsf58eyMb/YAazl14YynVvl
         qqzQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796922046; x=1797526846; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WaGPIdrCqW+RQs+VxZLKaKL7d0cfYyGLcntwufSKYaA=;
        b=M0fD3zF1oGEKcry/3Di556R40/p33qukX49xveiOzUIKjKXdu6WMWnkzUOXbWbyRau
         pPhgLo74oeDOXyy59GIO0ktotXMJZoh4L+bEWXK0Cgj1cToBTF3s8wmIpjdF+Jx1mqjk
         5zUGKYCjD6sRyYs/xYf9rLDGWT+Kn0oyGvb043Nk/0LXOp/r8EHka4h+J+vr4bH5Ko/U
         ndq/z+Jj9CVMa+we6C73azI//GPfjfaDn4gBC5XHIpN9IpM4MbOOC2yHTPZ61LwUEyHC
         L5MmlCh1DWLpARNlyH2ugZwHMQJmJsJl1cBvvXeDGHt4yvHupUSQSMlEMwz5z+g442Ib
         nKwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922046; x=1797526846;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WaGPIdrCqW+RQs+VxZLKaKL7d0cfYyGLcntwufSKYaA=;
        b=1S63mee/p5mhprpSCYHCfB1xd0y4PKTeHKwatRknyqQON7DXtQBy8/PnJ8/g5oT9c/
         52GAftYg546qZ2jKV2/K4XFx2uKC4YbQeU/I+IXxJhZrzmdjH6OOM8m4xordPWd4X8zy
         obC2uzjoPKh/jH4JxZFy+rKyx2J1S6bVWDj64WSqzXHoch4MQQa6DaXxff/cPgX36ReZ
         7nmY+rn7BtHeQUVdkp4TDclWdUW1asZB772zpGO7nmLG5kKh2aUeir6bc+6NWZ+0TLgY
         b4PTW+MUDoWMjMkaG8Prk20SpxeIMwV2WzYS0xc/qDuIE/hIxWFXWgVWzP7xHqE/Wa0w
         m+cg==
X-Forwarded-Encrypted: i=1; AL+hErEqx1kLWJnLJoc0T2QkpWweS8eILKmXoVFPj0rUytCp+lChIjDUGgQayhTwUcQ0bZwRIGPYvwy6HwoGQwE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/c3QwAVrdBwYUe+sAD5oHkp/I5F4IdQAkWfW7leBYm1r0mAc/3
	v+ylAXSoOtCpqaE2LZ6hRic0emyuLLka2RBYW0rbQswJt7gBPD4IegqEkWr6C73SGBgW2GXpXiw
	eAoHnUQ3Sz6EO3kF17Me7pNmdwGv7MNVtmovAdnKv
X-Gm-Gg: AZFdTZeLaAnMl74YI8tg8d+kdaxd+OIEPO2j98lqRkgZZ4x7RVajgAVoHjO1RRid7sq
	Cu7DNuRQglKKSLtE6pBzkmcS2/Fj6Ngfa2Cqygcl/HEMoWspNu7QG2uZiQbwoHtwz9CHDMDlTW2
	1SFaNrP27DYaGoBE+0rXmfbDK37X3IKkpqzQHeH6u7/cpF6vr8QSZlRrXUlNQ8hUHoZZ67ccIQV
	mboGKQ0D3xxZ71cB4FaUZKPS/5gBFkQw1T5IbuC85/Spgvs+7PXva5GEw99I1+zMfix5Ndk0FZX
	TfTm3E49w3kCON2z99TO6CfhY3f3nmkMvMGTNPep4YFRV0wSCzMZzwoqSqxhb/u7Y39aftWbiXt
	vECylMAsCGPqdsTp0CyNrd7MdvgoXqQaOjrbiT34wcAUcL3MEjorMtuAmXYWWdRLLOm1yM6nQEh
	h4kdpAjm9UeSPKexO+tYx9q0FBXdqTR1NGdqBp2JlPRLYoHmCLP9kKuOcZ/YLXgS/6oJTddDigF
	yeeAUnL2jlhtCjZ6nuU0oCrzEHK7oKytA==
X-Received: by 2002:a17:907:8511:b0:c55:71c1:4ce3 with SMTP id
 a640c23a62f3a-c55960f3f50mr480694666b.3.1796922043580; Thu, 10 Dec 2026
 09:00:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
 <20261209163830.476066-8-jthoughton@google.com> <20261210100636.08ecfdc4@pumpkin>
In-Reply-To: <20261210100636.08ecfdc4@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Thu, 10 Dec 2026 12:00:06 -0500
X-Gm-Features: Aa3M54pRkx-UmyKZIT17Za5989crNGevXwPO9_kKesc2zfqOxd69a7ulNPWyiPk
Message-ID: <CADrL8HWkjKOL7W5s-Psk4YGYGOmJBS-m9fa0PCKHyOAO0V9JYw@mail.gmail.com>
Subject: Re: [PATCH v3 7/9] uaccess: Refuse and warn on user copies when
 current->mm is NULL
To: David Laight <david.laight.linux@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, David Hildenbrand <david@kernel.org>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 5:06=E2=80=AFAM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed,  9 Dec 2026 16:38:27 +0000
> James Houghton <jthoughton@google.com> wrote:
>
> > Accessing user memory from a task that has no mm is always a bug. This
> > can happen from a kernel thread that is not using kthread_use_mm(), or
> > from a task that has already gone through exit_mm() (e.g. when the last
> > reference to a file is dropped from task_work at exit). KVM has had
> > bugs of exactly this kind, and other drivers may have them too.
> >
> > Such an access does not reliably fail. The user portion of the address
> > space belongs to whatever mm happens to be lazily loaded, if any. If
> > the access faults, the fault handler refuses to handle it and the copy
> > fails, but if the page is already mapped, the copy silently reads or
> > writes another task's memory.
> >
> > Add uaccess_without_mm(), which warns and returns true when current->mm
> > is NULL, and uaccess_should_fail(), which combines it with the existing
> > should_fail_usercopy() fault injection check. Use uaccess_should_fail()
> > in place of every should_fail_usercopy() call in the user copy helpers.
> > The copy is then refused as if it had failed, so no access to user
> > memory takes place.
> >
> > This covers copy_{to,from}_user() on all architectures, including with
> > masked user access, the user-backed iov_iter copies and
> > strncpy_from_user(). It also covers the unchecked
> > __copy_{to,from}_user() and __copy_to_user_inatomic(), which rely on an
> > access_ok() done beforehand, possibly from a different context: e.g.
> > KVM checks a guest's memory slots when they are set up, and then
> > accesses them from whichever task happens to run the vCPU, or to tear
> > down the VM.
>
> These look like hot paths that really don't want all the extra memory
> accesses and conditionals.
> Remember should_fail_usercopy() is almost always compiled out so
> can be ignored.
>
> I'm sure you can do static analysis to locate all the places where
> copies can be done that aren't always in the context of expected
> user process.

Let me respond to the static analysis point first, as that's the crux
of this series.

The KVM bug we hit in production (nested_flush_cached_shadow_vmcs12()
-> kvm_write_guest_cached() -> __copy_to_user()) was not trivial to
reason about *at all*. Several of us were staring directly at that
copy knowing it had to be the culprit, yet we still couldn't see how
it was corrupting another process's memory. It has many direct and
indirect callers, and tracing which paths can be reached from a file
->release() / exit_task_work() (or from io_uring cancellation,
workqueues, BPF callbacks, etc.) is hard for both humans and static
analyzers[1].

And new bugs can always show up later. The consequences of getting
this wrong are severe; user memory corruption is never acceptable. So
leaving it up to static analysis to get it right is insufficient.

If we could make "runnable without an mm" compile-time enforceable,
then I could get behind the static analysis argument. might_sleep() is
a useful preexisting analogue. If might_sleep() could be made
compile-time-enforceable, then we could make the current->mm check
compile-time-enforceable too.

Now to address the performance concern:

`current` is really hot (and is declared so, e.g.
DECLARE_PER_CPU_CACHE_HOT() on x86). It's pretty much guaranteed to be
in the L1 cache (or somewhere really fast to access, like arm64's
SP_EL0 system register) if it's not in the register file already.

`current->mm` is *usually* hot, but it could be evicted from L1, like
if we run user code for a long time without taking faults, context
switching, or calling syscalls that do uaccess. If current->mm has
been evicted, we're going to be pulling in lots of other cold cache
lines anyway when running a syscall that does uaccess.

And the `if (current->mm)` conditional will be predicted correctly
essentially 100% of the time. I'm really not concerned about that
extra conditional branch.

The microbenchmark results in the cover letter show no meaningful
performance regression, and that was with v2, where the check was in
access_ok()! I'm happy to try more microbenchmarks, but the results I
have in the cover letter give me confidence that this new check,
especially where it lives now, will not meaningfully regress
performance.

Thanks for the feedback, David. I'm curious if this argument has made
you feel more comfortable with the series.

James

[1] I'm not really an expert in what static analyzers can do in 2026,
but the call graphs can get very deep. KVM is full of indirect calls
too.
