Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797027997;
	b=QRThlxws7kRud9LXyH7RTxPkZi6B/0QDmNNM6bsDPd8ryG1yGQV8G+i8JzbfoeteaDk0
	 KVT17k4Ive5/XRtU7cLxzH9j3SAVzH5tRy/qn6DLMEwysevu01pBdl13cXtoSt8Ewpgoq
	 fKyVp5jIddo/6xLHamd7sCe9G0vxj0drVXevK8biOrn7k7vWiXJ80Ts0CdF1UUOETktiC
	 Ta+ytgyWfYMNBpJct/sH7CoPVLIDk6gYPtiB/l9rok9nZXvJdoofluiTRDOlCygMV1ZFT
	 o0F0NTuGKN2Ry5E/5xHnonr+x6UWyDmtXK760nWtPjjguvZrSooCYFmkOnnQ2WLUOlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=9TUYhQuWzHrn8XExlVdQogswlArNOGSeCRB/OIEB5ok=;
	b=ZcjtzveerPZ4j1c/WIkrfev2Wkw5FJp0Gbx/QwUmNq3j65GfLFZDru5uKhFM9gVqMWfk
	 Yd0wAKvzE+NEV4qOW0Clcba6pXcP+YHKDxmInA/PmiM+TsdWd70ZXQrDReIrytDVR58Bo
	 aPzWCljYGQb9B1jnSVJryaHcJjGW4CXvw/P54nbC7Km+8r9WVpNkUEtP6YrvM0JCTT5/o
	 CRUQCTGwEx68P70zFM6ThBBxeByep7/xSSIQyo8fq4zMCKdQiwpJuRm8B2VF3meirpAb3
	 uzyP4EteM18vidirO4mIQrubZpj50oT5XrifZecT+B3gHMgHakj5IvgQcTu62h+RVyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kJjnDUFA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C85D3606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 22:26:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C85D3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kJjnDUFA
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55e97f091c8so11136261cf.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:26:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797027996; cv=none;
        d=google.com; s=arc-20260327;
        b=huMGNTniLWVCbwYmmgn50qRNKtnaxKCJLd8Wd5rgErbQH4yhXjuRUQ0c2JZhiHf8dW
         B58nUjuTx8Lm3u8mNcryaTt1c2+10aSU73aV3U/2/+pXWMYk3X9AqAtO15098EtCoM+/
         ALy5zW2UW5oLbjmNveSAUIPgkf5WQKi1flrphKatYiWBsbPcyUt9aGJcRHR3CyqGTHFY
         Q3NXpEpStpH+NvIF3vTQZOOY7paOxnbn+yhTnKQq/OmwnGhU/gBJKjzq+d4NAoQeic6A
         Coz+D6LKikoLYkT6Ycd4763clqUAXhUgh5hfzKhSqPurGqngJkRxZ/R7ekKLplky6LyQ
         iooQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=9TUYhQuWzHrn8XExlVdQogswlArNOGSeCRB/OIEB5ok=;
        fh=XmuWOhxA+qLrLYSocKKVxeoQvPRFxX5F2wuVoHQNrM0=;
        b=DO+ntdiHZs5ZN12R4rRjR6UPzC6dmqMUgUvNRkcraS9IvVqp9d3KPi9unsGw1yXr4t
         h1Y3bKn5KacWsKFIu2sJlBhtFJ8bdetWtrTakldzTm3SgpRklkmNRx6dZxTxQO2r1ho9
         FKEaAIbWgArapQv9AyWCvxOpVZk53RRb5j4VoEVptTXemnw9BKpFXKPqFec+C3/cdcMc
         tGuuWE741AlUk51udrI6qydM4qkx5RzEbPDkWmg8ggeRaLvSdJTZV5bc4Gdtq9HMHj8u
         5M2sG4gfUM19CW5zJ2rePg/2j1meRp3Km3QZBQr1bB0xZXNlAclms8TZx4lyq3WgOSAu
         rFQw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797027996; x=1797632796; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9TUYhQuWzHrn8XExlVdQogswlArNOGSeCRB/OIEB5ok=;
        b=kJjnDUFADsI5VixlS8eKvXdaEOgTpg2JOcLpUMCVG0l7K1Pw9QISF5b/KSj3UrI5pV
         qgLQp1vM2RmKl6b1W7kvLJNjRS8ZlVrLNK7E8A1P8YVshYDzWx1m0Ug+rJZEwHSrKAlN
         h6uxRZ42eb9Uoc2rc/cuRojMViol23LrICv77kc22RjzllmYdFKw5f3Z7gRGnBReCOQc
         ZpysL1tXuS+V/s3+kDXEGr0VoL0q6CWpRO7SI/2NQ7lnMzX+zwDXrfAfeuIvOcj2ostK
         aGgR2Qg3M895ql1QSrWVNoFWCjjnhpcFUaEnqhQPbOMmi/wxCIsNGFIdO20UTl5BYE+N
         RWFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797027996; x=1797632796;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9TUYhQuWzHrn8XExlVdQogswlArNOGSeCRB/OIEB5ok=;
        b=0o7SsvHNwgDqOqCzyusULFzgecpRkIleNOLK0MRuPx2vYA8snOuFAZUzScExn7tZsD
         z1TUCaCMydPamkZmRS/01CBlQ8BwNfQXdxADR7PSSCIoVHh7qifUcTmTktQzRzBZgcA6
         r4qMMGzq5gE8g6mIPnetioDJOH0zWyCsuHsiC5NL/qZAiGfqIxcJUj8kSvwRNefQ3d7o
         t54pjMPrQIC5zPve+GATNraqJqWW+K5x8UdyQUUXq/0bLMBD/9Zbr7H70WITL1/FEekQ
         7gfN0UbLzCP/BJqM3PwTZfeTu/AVgpZQvxoANvHOy0WC7xUu4fd6dU15aEJxrz9RTgqt
         6Axg==
X-Forwarded-Encrypted: i=1; AL+hErFWc9nGlAkWGPHyNJbUK6Tg5Mf/sDDs72CZZNlvukhtnaZ2x59K8fmm7AAeH+CqMAYzRxbCprqRDj6nc0c=@vger.kernel.org
X-Gm-Message-State: APuU4Z9lyQ7k92hq0RXf+PxeoSSEFHAOYkj/C5ZKpavyx8nh7ZDtdJNo
	dSwJRtgAtLu9S4bLfoVlc5QrpelASDnVap6graBEd/+F128+9fuF14wy7RZAfYMrQKT2SUI3JR9
	kNqja/oV4SADmII3PLak76FQB79U/NnbZ9rrmi0Jf
X-Gm-Gg: AZFdTZdSL4euQofFzgJ2Y9VlE10+E3DeC+Zyl6ejKPfQVeiEO+4Y0l9QQ89lWstAYSw
	ZjRe/LuPoo3WN0zXwxBKa13O0mKg7vOQSjMbi7PbH6axDI9mYoFCEFYjCU1nFp35VddS/5AA6K0
	WDcbmDnXUbBOGFBHKa2ewm7u+3snT+AjIZ4JktyQjC/Xooc6x2t71aahbx+89hY931FntVbMZIg
	LeqE55tmOEJD4XPeYRvuNqsDgfzaxU49NM3VBqZc4Y4CjQGJvFhUDUwNYBM+W9jRJN35TVPeF9Q
	xk6MECfJQcQ4uTFZ+7vjndVDbBF2Mv4KCvMcBT4gIPiho4D9vv0Ei9bb92Q+5PaM7FT3SwZcJcE
	PWW4qXrQITQ9pKzq2laTZ9V3qKZADBsUAaYL/JLHqshLMKyrjcCObHlx3NreruJPgxxjV0Ohy2/
	8hHyl3XbXIJ6z99GnTjVxdotTxEiFtdrz4dXYYHqQVmH+A
X-Received: by 2002:a05:622a:1907:b0:54c:dbe5:7246 with SMTP id
 d75a77b69052e-55e990b4215mr72480791cf.18.1797027995087; Fri, 11 Dec 2026
 14:26:35 -0800 (PST)
Received: from 176938342045 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 11 Dec 2026 14:26:33 -0800
From: Ackerley Tng <ackerleytng@google.com>
In-Reply-To: <DNI6212UBFNK.1BMAD5VGSF2GP@google.com>
References: <20261209-selftest-teardown-from-anywhere-v2-0-fa01689bdf1a@google.com>
 <DNI6212UBFNK.1BMAD5VGSF2GP@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 14:26:33 -0800
X-Gm-Features: Aa3M54qcFpbt34C5Yqkhjha2yv2EcuEYRpB4cN8uy2LlUGCrqGivulvhKvePthQ
Message-ID: <CAEvNRgGmgcn7FLbMQ++eCr7YJvWLMGNTVuPLuPD2ZyMu8K=KyA@mail.gmail.com>
Subject: Re: [PATCH v2 0/9] selftests: harness: Provide global metadata
 pointer to allow clean teardown from selftest libraries
To: David Matlack <dmatlack@google.com>, Shuah Khan <shuah@kernel.org>, Kees Cook <kees@kernel.org>, 
	Andy Lutomirski <luto@amacapital.net>, Will Drewry <wad@chromium.org>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Darren Hart <dvhart@infradead.org>, 
	Davidlohr Bueso <dave@stgolabs.net>, =?UTF-8?Q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Sean Christopherson <seanjc@google.com>, 
	Alex Williamson <alex@shazbot.org>, Kuniyuki Iwashima <kuniyu@google.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Chuck Lever <cel@kernel.org>, 
	Jeff Layton <jlayton@kernel.org>, NeilBrown <neil@brown.name>, 
	Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>
Cc: linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, netdev@vger.kernel.org, linux-nfs@vger.kernel.org, 
	=?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>, 
	=?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Content-Type: text/plain; charset="UTF-8"

"David Matlack" <dmatlack@google.com> writes:

> On Wed Dec 9, 2026 at 8:38 AM PST, Ackerley Tng via B4 Relay wrote:
>> Hi,
>>
>> In an earlier RFC [1], I proposed having the kselftest harness expose a
>> global pointer to the current test's _metadata so KVM selftests could run
>> fixture teardown when an assertion fails inside shared library code.
>>
>> In that discussion, Kees welcomed tracking _metadata globally to avoid
>> having to pass it down into deep helper functions [2].
>>
>> Since the kselftest harness runs each test sequentially in its own forked
>> process, there is at most one active _metadata per process. Tracking it in
>> a weak process-global pointer allows ASSERT_*(), EXPECT_*(), TH_LOG(), and
>> SKIP() to work from any helper function or thread without needing _metadata
>> in scope.
>>
>> To allow clean fixture teardown on early exits from anywhere, this series
>> also adds test_harness_exit() in kselftest.h, backed by a weak hook
>> registered by kselftest_harness.h while a test is running. Tests that do
>> not use the harness leave the hook unset and fall back directly to exit().
>> Because forked children should not tear down the parent test's fixture, the
>> harness also records the owning PID after fixture setup completes.
>
> Could you clarify the motivating use-case for test_harness_exit()?
>
> Since each TEST_F() runs in its own forked child process:
>
>  - Process-local resources (memory, mmaps, fds, including KVM VMs and
>    VFIO devices) are already cleaned up by the kernel on exit().
>
>  - For host-wide / persistent state that survives child exit (like
>    temporary files, netns/daemons, sysfs state, etc.),
>    FIXTURE_TEARDOWN_PARENT() exists and handles exit(), signals, and
>    timeouts.
>

TIL about FIXTURE_TEARDOWN_PARENT!

The motivation for this entire series was [1]. The test injects memory
failures to test the memory failure path, and we need to teardown so
that the test host doesn't keep thinking that there's a memory failure.

For that test,

  * FIXTURE_SETUP creates KVM and guest_memfd
  * Test injects memory failure
  * FIXTURE_TEARDOWN cleans up KVM and guest_memfd and removes injected
    memory failure

FIXTURE_TEARDOWN_PARENT() would work, mostly, for [1].

Perhaps the second half of this series should have a different focus
then. At least for now FIXTURE_TEARDOWN and FIXTURE_TEARDOWN_PARENT are
mutually exclusive, so we have to compensate FIXTURE_TEARDOWN_PARENT by
manually closing those at the end of every test in the child, or just
always rely on process exit to clean it up for us.

What do you think of always calling FIXTURE_TEARDOWN in the child and
then FIXTURE_TEARDOWN_PARENT in the parent (both instead of mutually
exclusive)?

We can't always do FIXTURE_SETUP in the parent since stuff like KVM
tests would break, the kvm created in the parent can't be used from the
child.

nfsd tests starts some listeners in FIXTURE_SETUP, which won't be
terminated on test failure. Chuck requested a cleanup on Jeff's patch in
[2]. We would want some kind of cleanup from the child (which started
the listener) on test failure. Or we could have a new
FIXTURE_SETUP_PARENT that starts the listener and
FIXTURE_TEARDOWN_PARENT has access to that fd to stop the listener?

Let me know if you still see value in patches 0-3 independently of the
later 5 patches. Thanks!

[1] https://lore.kernel.org/all/20260602-memory-failure-mf-delayed-fix-v4-6-a5bc7db5a9b2@google.com/
[2] https://lore.kernel.org/all/59d69859-6a41-40e6-957c-23159313956f@app.fastmail.com/

> I also have two concerns with running FIXTURE_TEARDOWN() during library
> asserts (TEST_ASSERT() and VFIO_ASSERT()):
>
>  1. Multi-threading: Running FIXTURE_TEARDOWN() in-child while other
>     threads are still active races with sibling threads accessing
>     fixture state.
>
>     For example, in vfio_pci_device_init_perf_test, worker pthreads
>     share the same PID as the main thread (getpid() == t->teardown_pid),
>     so a VFIO_ASSERT_*() failure in one worker runs FIXTURE_TEARDOWN()
>     and frees self->iommu / self->thread_args out from under sibling
>     threads.
>
>  2. Cascading failures: Library assertions often fire mid-operation
>     while state invariants are temporarily broken, so running
>     FIXTURE_TEARDOWN() can trigger confusing secondary failures.
>
>     For example, in vfio_pci_driver_test, if a VFIO_ASSERT_*() /
>     VFIO_FAIL() fires inside vfio_pci_driver_memcpy_wait() or
>     vfio_pci_driver_init(), FIXTURE_TEARDOWN() unconditionally calls
>     vfio_pci_driver_remove(), which immediately trips
>     VFIO_CHECK_DRIVER_OP() (driver->memcpy_in_progress is still true or
>     driver->initialized is false) and prints a spurious second assertion
>     failure instead of completing teardown.
