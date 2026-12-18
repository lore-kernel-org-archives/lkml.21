Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797606369;
	b=d++TCETECySHX9AVH8inEZi1G2biBtZXeMAhW7rXKN+54Ef9kqjE2bttmqs0OcNowegq
	 /XWIj3bVInRQsSkTTsIOhzWX/iwUPEKPTA3uD7JlpLTdO7dGWNoJW4sf2FJ+yQQ7Kn8Un
	 Wt30L/HPfyRfap2I/yLjdAh/tVpDgi5LAObkH4tBbjwpSbyLl3votE4c8Y1oHknryVyR/
	 OdqsJZ0MSzfJi1u9dHbGuMB8eINqwEFVBZKQki0V7ewUHYfZm+ysRICMPB+j9mxvgIV6A
	 qikxfZX2csN5OG3ZazaS6GVGFpQuwHWqBcf18yF5q8YDxBP2OGJvWpSB+r7bStwbKrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Gq2BTtL8GD6us8iX0hiB8SFayTWSkEoF3G+iDN5sp7E=;
	b=LjvhHN/7sLKjPc9fErpNzlq86iuvEopok2M4mt1qNRNvF1C97pgnSblb4DLfqqWkZTwt
	 OQqNWhXThyvU0vDBJwC5sDu98hPdGnf6VixoPs8uyxyE8XxGJcHLLapbiCa2ODeC1C8ET
	 bxtIYXs7O3SLTRLpwo4iYpZs/G1iWOOhNe+FATqSvjyjeQLtERTcvGLCqbAnvSHVsjptT
	 T65x6WcYZBygGPDD7qUCKkGglsBlAg6D4oH2Q6NHFL1pKCQrGcNpTSibOD7kFHb79fHqH
	 lFTumqyHD3QIaR5pH8wZN1yAgCNPWoix/MEtI1VJeffoV6iGZdq5c+bMWFVCCh88kJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="O878J8/x";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A00E7606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:06:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A00E7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=O878J8/x
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-923f3cc84f5so13634266d6.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:06:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797606367; cv=none;
        d=google.com; s=arc-20260327;
        b=IoJ5QpGSaTbDFOGQgpfGnts287/pSkAdzaMF0AAs7TE/ztPbhAQ0Ryx/iEYPshTT8l
         anA72Mwb2NSk56M4oHFlWVzqLGgEgRyecUCy9GbGmmzH3xpVZYVE6amYLZIFGAQbiQpc
         FLsfrGltlNNxB0BjfETJmMfn0qVJaylVcd8NzzBJ2vrMufSNUp5uWmMueXDMp+XCXvEv
         Wmg/IiBsw2p1R1zvW8pdVvcfBhwacEg67hu/lu/p1E2grFUZVxRIA3aAAUCarGmQRTFr
         EBNvTAlpHYbpVagMhLMkkZph6OFzXH6A92QskdowIyzNA9sQaINnfFtuHQ7OOhBe3HDy
         exXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=Gq2BTtL8GD6us8iX0hiB8SFayTWSkEoF3G+iDN5sp7E=;
        fh=VoxCmcwDaK/AtDGACmUR+WGA8n/vG73xrgQ4uiSx2y4=;
        b=T1Ob7HvL/ZhGquie7lVV6KgRiHMQKbJg//jvhGOWWQotvNsw+ftjKYn8mnLjADcBzM
         zPXPnC5+qVNfV5Fylk9vWgVG5JHhC5sP4tS9nyze/r+VXfBTl2KaQ79VCHdbRREu+mX1
         LOt8jqFZH9tk5hO8KYQWysVnWFEebmSGx8JPIOnmDjocl6+hYtd/rtUbocN3K3dpMq8L
         O7inzqA8Y1DV2f3olzWkCld0lbnI9M7iKb4AzM9ORmgHh8QUfVU6KGejbG6/03GO3PAA
         jJG2uHI/iV3T3z9zvMVg98kc8bd2fgV+vxYCr5Ec9b6mv1jLvyj/be+NRurLVg6jIQYK
         zE7g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797606367; x=1798211167; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gq2BTtL8GD6us8iX0hiB8SFayTWSkEoF3G+iDN5sp7E=;
        b=O878J8/xPjZjOTD5ijqi8L/7nZtYW4fpn5Rj2j5JeEgnL2UtenAAMqFS7qQXTpKayq
         arez+2EatbxNfsd5IcvQb4bDbpx0saOfLT7LEhXoZcgwZ4l0k8tnnsbTh1HiwDmbJxXE
         A2Cs96rW4/S11JUGmTofAcUIVQNL4cCOgm2EMiYC80QuWM+LGm09YdAjWbeu+y23u/iz
         d45TcaPF68x3Mj6fuxzVFnekCTa2vNAWAfPP5v7WU2+sNRMlbcSDwoxkL+KjlViwKK/Y
         8I1DkTDlB549VQ1RYnelSyT5ScbDyeMh4H9G7IetvPew/vLCNBPYaJgE1VPIk3+VFlJ9
         +fOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606367; x=1798211167;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gq2BTtL8GD6us8iX0hiB8SFayTWSkEoF3G+iDN5sp7E=;
        b=a+wjUazxpkPZ2lAjj2p4xkY3AE0XSuyS74A/bvYAos5Ht2JzT5DpAptgJHaqOyf0Ak
         3x+vi+UDglGW8dW5zlMzLvxKL4l0627zS+WvN5NNPz0qAwzS5joqQRmXIpC+pQiZx8TM
         fkYI5uGA3dBptB/3IBBgkoezTfSb+YO+BmGGoxxc4ne/mVUGuMbaUEUxlYvAzYIHNUL1
         SNphsiEuRjimzWb+eYZRo75Vrg9MX3QUnLePY9vl8wz4olsixIIUz0D+G+pUO5b+Y4Oy
         f+kE/gqIeqymRJ4+TRO6XJhkqm+Si9x6/oY2W8dcIQcRQdCh/3t+ljltVWE7z57i5JUF
         hFkg==
X-Forwarded-Encrypted: i=1; AL+hErErrbCHB42Ko60C/eVV006mebRV0gh82O+4KbHz66lYiot+wK9l1bm+M56N1EF/oEfO4egTYuYLys18J9M=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8q+NeupPjVlGwmJSnZVFtxaCkUrwP6ApZd0hbV3k49Ts+iUGO
	X/VI1/eMui/270fe78qQ/LTGmgVP/ZcgY5SmpWB0CNM6UkHW66zPNVUDM3d8mIvUSRQdhxfOBPS
	5BPK/MjwbU2Tej0+4hsLcn4BpTaKY8akjwVr1tGU4
X-Gm-Gg: AZFdTZdeb0FQbmFOxztptivmBqlGCps31jOAp3kvbVjIJWokdK6GeB/VDd8x4fIhrgz
	d0FOBpKIZUJ3VJ0GDs5tER36fZ9HLXFyCPSccE345+eg0Q/J1SG0VUvnAbkKJXibzS0tRjMwjSn
	eWN6+MSaBNCcGH2CvRVzq1WNUZDsLDVy5iDEGhuz+jrOiFsrOYk7yv+QFgWkjbdm/KofDQr9kYH
	Vv/hFKTrlMrG9hy1wwodOjL7vSaO9KJ0BTB3ObJrAShkDWP8Zkg3BfUaZqxzAmSQfMN886HR6ww
	sQaaMu71K8CYYq/b2BFku37Xjit9zYSJagKASUWJFO49EqY7mGuHuhcz14aS38+EgG0dCYj3xmJ
	lOOTJwk/DQ7edbGtouAymNc6gRBPs2tuScMmLx0aVnUgjnNk1JuaB+0Lb2M77Nj7WdiRCltliFs
	6m9eBEVemNgNU=
X-Received: by 2002:a05:6214:1c44:b0:923:e6e0:dbf9 with SMTP id
 6a1803df08f44-924532cf18amr110273886d6.7.1797606366454; Fri, 18 Dec 2026
 07:06:06 -0800 (PST)
Received: from 176938342045 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 07:06:05 -0800
From: Ackerley Tng <ackerleytng@google.com>
In-Reply-To: <DNN90HLXOUJU.1EI44Y736A3EH@google.com>
References: <20261209-selftest-teardown-from-anywhere-v2-0-fa01689bdf1a@google.com>
 <DNI6212UBFNK.1BMAD5VGSF2GP@google.com> <CAEvNRgGmgcn7FLbMQ++eCr7YJvWLMGNTVuPLuPD2ZyMu8K=KyA@mail.gmail.com>
 <DNN90HLXOUJU.1EI44Y736A3EH@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 07:06:05 -0800
X-Gm-Features: Aa3M54q4bkkdhvaGXxuY15AF7S7Zhqy1ZzwY9A2qJTxQbJ1vl0oSQde8AcUPx7A
Message-ID: <CAEvNRgH4FcHb8sj5_or3mSQencf0vmZ_6Y7yhdUCavnDSPfLhg@mail.gmail.com>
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

> On Fri Dec 11, 2026 at 2:26 PM PST, Ackerley Tng wrote:
>> "David Matlack" <dmatlack@google.com> writes:
>>
>>> On Wed Dec 9, 2026 at 8:38 AM PST, Ackerley Tng via B4 Relay wrote:
>>>> Hi,
>>>>
>>>> In an earlier RFC [1], I proposed having the kselftest harness expose a
>>>> global pointer to the current test's _metadata so KVM selftests could run
>>>> fixture teardown when an assertion fails inside shared library code.
>>>>
>>>> In that discussion, Kees welcomed tracking _metadata globally to avoid
>>>> having to pass it down into deep helper functions [2].
>>>>
>>>> Since the kselftest harness runs each test sequentially in its own forked
>>>> process, there is at most one active _metadata per process. Tracking it in
>>>> a weak process-global pointer allows ASSERT_*(), EXPECT_*(), TH_LOG(), and
>>>> SKIP() to work from any helper function or thread without needing _metadata
>>>> in scope.
>>>>
>>>> To allow clean fixture teardown on early exits from anywhere, this series
>>>> also adds test_harness_exit() in kselftest.h, backed by a weak hook
>>>> registered by kselftest_harness.h while a test is running. Tests that do
>>>> not use the harness leave the hook unset and fall back directly to exit().
>>>> Because forked children should not tear down the parent test's fixture, the
>>>> harness also records the owning PID after fixture setup completes.
>>>
>>> Could you clarify the motivating use-case for test_harness_exit()?
>>>
>>> Since each TEST_F() runs in its own forked child process:
>>>
>>>  - Process-local resources (memory, mmaps, fds, including KVM VMs and
>>>    VFIO devices) are already cleaned up by the kernel on exit().
>>>
>>>  - For host-wide / persistent state that survives child exit (like
>>>    temporary files, netns/daemons, sysfs state, etc.),
>>>    FIXTURE_TEARDOWN_PARENT() exists and handles exit(), signals, and
>>>    timeouts.
>
> Correction: I was wrong about timeouts. On timeout the harness SIGKILLs
> the test's whole process group, which includes the process that runs
> FIXTURE_TEARDOWN_PARENT(), so the parent teardown never runs.

Skipping FIXTURE_TEARDOWN_PARENT() on timeout sounds like a bug to me.

> It is also
> skipped if FIXTURE_SETUP() fails partway through (no_teardown is only
> cleared once setup completes).
>

Is the protocol that FIXTURE_SETUP() should try to cleanup after itself?

>>
>> TIL about FIXTURE_TEARDOWN_PARENT!
>>
>> The motivation for this entire series was [1]. The test injects memory
>> failures to test the memory failure path, and we need to teardown so
>> that the test host doesn't keep thinking that there's a memory failure.
>>
>> For that test,
>>
>>   * FIXTURE_SETUP creates KVM and guest_memfd
>>   * Test injects memory failure
>>   * FIXTURE_TEARDOWN cleans up KVM and guest_memfd and removes injected
>>     memory failure
>>
>> FIXTURE_TEARDOWN_PARENT() would work, mostly, for [1].
>
> I think FIXTURE_TEARDOWN_PARENT() is actually a better fit for [1] than
> in-child teardown. With FIXTURE_TEARDOWN_PARENT(), self is MAP_SHARED,
> so the child can record poisoned_pfn and the parent can unpoison it
> after the child has exited (and the VM and guest_memfd are already
> gone). It also handles the child getting killed unexpectedly, e.g.
> SIGBUS, which test_harness_exit() can't help with and seems like a
> real possibility for a memory failure test.
>

Makes sense, I agree with you.

>> Perhaps the second half of this series should have a different focus
>> then. At least for now FIXTURE_TEARDOWN and FIXTURE_TEARDOWN_PARENT are
>> mutually exclusive, so we have to compensate FIXTURE_TEARDOWN_PARENT by
>> manually closing those at the end of every test in the child, or just
>> always rely on process exit to clean it up for us.
>>
>> What do you think of always calling FIXTURE_TEARDOWN in the child and
>> then FIXTURE_TEARDOWN_PARENT in the parent (both instead of mutually
>> exclusive)?
>
> Relying on process exit seems fine to me. The close() and kvm_vm_free()
> in that teardown are not necessary since the kernel does that when the
> child exits.
>

This feels a little dirty to me :P.

I think if people were running the test within some kind of
valgrind-like memory checker we would have false failures, though you
could say the test failure itself is the root cause.

Also see [NFSD_TESTS] below where the cleanup can't be done in the
parent.

I personally don't have either use case so I'm okay to just focus on
making _metadata global if others don't have an opinion.

> So running both teardowns doesn't seem necessary right now. But what
> about making FIXTURE_TEARDOWN_PARENT() run unconditionally, i.e.  also
> on FIXTURE_SETUP() failure and on timeout? Then the rule would be
> simple: host-wide state gets cleaned up in FIXTURE_TEARDOWN_PARENT(),
> and it always runs, no matter how the child died. The parent is
> single-threaded and the child is dead by then, so there are no threading
> hazards, and library asserts can keep calling exit().
>

Calling FIXTURE_TEARDOWN_PARENT() on timeout makes sense.

> Since self starts out zeroed, parent teardown can check how far setup
> got (e.g. if (self->poisoned_pfn)). Existing FIXTURE_TEARDOWN_PARENT()
> users (landlock, exec, mm) would need to be audited for assumptions that
> setup completed though.

Yes, and yes it's kind of a change in SETUP/TEARDOWN protocol so we'd
need to audit existing users.

> And for timeouts the harness would need to kill
> only the grandchild's process group and then let the middle process run
> the teardown (probably with its own timeout).
>
>>
>> We can't always do FIXTURE_SETUP in the parent since stuff like KVM
>> tests would break, the kvm created in the parent can't be used from the
>> child.
>>

[NFSD_TESTS]
>> nfsd tests starts some listeners in FIXTURE_SETUP, which won't be
>> terminated on test failure. Chuck requested a cleanup on Jeff's patch in
>> [2]. We would want some kind of cleanup from the child (which started
>> the listener) on test failure. Or we could have a new
>> FIXTURE_SETUP_PARENT that starts the listener and
>> FIXTURE_TEARDOWN_PARENT has access to that fd to stop the listener?
>>
>> Let me know if you still see value in patches 0-3 independently of the
>> later 5 patches. Thanks!
>
> I don't have a strong opinion on making _metadata global.
>
>>
>> [1] https://lore.kernel.org/all/20260602-memory-failure-mf-delayed-fix-v4-6-a5bc7db5a9b2@google.com/
>> [2] https://lore.kernel.org/all/59d69859-6a41-40e6-957c-23159313956f@app.fastmail.com/
