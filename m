Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535104;
	b=X6Kkpy0ckz9zdP6dAYHxzf3XbJg2ifkYs5JopzJRikFDwUrs2/P2uajJ6Uk6X9JYRErU
	 fwBtYeljpFdSAZ7RmS+dTR0eY9AFIQvqC8Jj+hT9G7tFX2dRfBS9ZJEY+dBvL0cUW774Z
	 TtU9UwGw8NLbu1cWCGBTozO3eJ0A126zAK5csyM2wkaIyFJotxpdNsajT3ufv9EhUJG0A
	 aPJYuqsm2tfDQ19BycSnT+YhFCgXwth4opv1i2ibH2DPNR68ZnOW5877Ozq3n6Z+RFfiv
	 wFZq2UDmQ3yOrcqZQjBEtfrQ6tGHULonMo/8uTwxoz46STJDgPAtbMPG3oqcsoVDU7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=TZJ3U9uxDHxppIwd0TDCCVlrB3J/KEx9Lesrs4BeOhM=;
	b=GnxCYGhMi5Lqr9f9gQMxqhYktV1vpbRLYMnVwV09vxboNtTUjwTWBkWTjVaNyQLf/daa
	 mi1IiY5gD3XYdx+Y5Xy0piH7vBuvlHBeAUjKJbASOMtFLk6S5Ajj7gj/aKRqORXDN1X5Z
	 CSKSepcLWRDO/FqF0Ps3sZlyHQwiU2mFsScgQMnZ/qOQLpU1JFx5ngUO1zgUo+u6l9E61
	 rc3OjmVUf4LvulEwC7CXM8x9j5iemZ17p9EuY7OZkxiNl/KbILj96jMxMjSd+i4zIx/d0
	 4Pn2VQ7D+mqOAxi5OrmGpxVbBoczTE1/hpymw/wGcSVS4cFHF4mN+DSSXfX9pK8bahw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="D+3JXxm/";
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3A9A606A68A
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:18:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3A9A606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D+3JXxm/
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce14d974ca7so349990a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:18:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797535103; x=1798139903; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TZJ3U9uxDHxppIwd0TDCCVlrB3J/KEx9Lesrs4BeOhM=;
        b=D+3JXxm/HDOKzCoBFyT9FE3deqi0gK63x6t0YjYBJnA6PRLiT53KsUBJpArK1JJPw9
         HSCTaQGDJ0JoUoGkd8ZHgEx7YBfk2LfPXBBueS8fDXCV2s7RNqNvo+4TSEWvKzTLteOD
         ple7HH5VXKAabQOclZeu5IxYWCV6hEUYvicQ78WlFnuxy0Rb95fWv3PeVCCoi0sAT9cG
         0cr5E8ROaqOwQvl5XcyO41jCvThpcQbp/oUaeoaO2qjjhD9ucH1f42J9Iqzu36Uckib0
         ZCszpCnbGAYHkJrJSnEfBJXIITSIviQKNhNlqWyRwNzFOqZJQyaBzFrfG7MOi0X+p/DR
         diHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535103; x=1798139903;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TZJ3U9uxDHxppIwd0TDCCVlrB3J/KEx9Lesrs4BeOhM=;
        b=zZdAoTj9HeaTILM99iF8TczsI9M18zTcd4eSoG5tyXUHTKrtFc5rwKtZd7ETYgApDD
         29v9OGkylpJoGKoOU3BdncFug0eTNs+VgBc8cQvYL6Eg4tBvUCU8/CoqESZfTufDvCvd
         zozTNXJMvAS3MbggeMZjWJKXSt1Ny65NdL50P+tPrRA4Z0R5k4c4KCcIdrsIDCXfCYVp
         1xJB/Uws5HcJq+jZrrAPykhRZ5gXUv2zGAPESLV0LW3rkdZYdGZWueUIr7GOSTl57ltC
         ZwHXvBaZft26jOYKI8CVRSLaQWf4S8nJttQ7WzyxDX7O+mGe8uW2GZZr7nCO813Wx+Kj
         caWw==
X-Forwarded-Encrypted: i=1; AL+hErFB8/x7LE9qpRnB2GiZ6VzwILfoOQgq0QRK1rUdG/vvRwEcN82no3bflDQ35gjZfoO7OyJe6uQoB/LvEsY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6vimo3MZ3SmOsBRVSoQumcVazjIMsvhtz12itLvG9nX2occkK
	aSadMq/Fo9mA89T2REGtM4RW6eESZsvEeiZC+KKrkBEY0APBV3uRqlMleTd9qyjXyA==
X-Gm-Gg: AZFdTZfOPWfaO3CCLvPo5G2iB8z3ZV6NHtzJOzaNekuLL9h/+M4AKbllPgg8mhtuaut
	E4gklg+2uI21qpdH0g+FFPmd7fQvSbNUdUGZgCdedIy9Ulne7x0mPQF2NtWOEPNe1/CS6TTFZ3A
	Gji5LZg3lpqVsY73YbWmwvnkIAJ+Vh1TGN6MsZbvCbLbrX7A3s3r3yum8yWrsnqVDi4zuxVn3pp
	CEifHaUMVjVAJOSziDhOzmNPkpdIHDIsOeCkGKVh2BowivwooCcFjZGzv1Hy44I8JMcv4AATJ+7
	kb1IWdoJMOjyXkOmMdkm+2a83UMW028q8jY3j3BkQYLBO/bjF8OEBVEhF3JrW6EMtmU9D+OK5ka
	rMIMQseyM0jD0tUEadxjxIqsDwpaX1foQSId262Z1r7uNbIvs00oe/YOo2fCO7rvDM7BxSUjqqC
	69zHnWTKzSdXLaD44tOTJX0Yk+8P9OS6vVTfaleHj7UQ3IW5k8VbY5hGVUCtJclMZUbB7cVeVpl
	UHqzu+JWs/he30HMlU7LVY9oGae2uuUpE3IPWxtMfs6I6/9cu03GIfPeXtHHNR1BydPsbdRX9NP
	0TUGRrPNClkMbVET25FIyMLVsy0DAI4D26W/WxWxi2Fh+4J7Pssh+MYyMFoOWN5Bx1TQ5ddKc+B
	CF2B3eWmV2g==
X-Received: by 2002:a17:903:160c:b0:2df:90d4:7758 with SMTP id d9443c01a7336-2f548b4e0c1mr23973075ad.23.1797535102652;
        Thu, 17 Dec 2026 11:18:22 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm82532105ad.13.2026.12.17.11.18.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:18:21 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 17 Dec 2026 11:18:21 -0800
Message-Id: <DNN90HLXOUJU.1EI44Y736A3EH@google.com>
Cc: <linux-kselftest@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <kvm@vger.kernel.org>, <netdev@vger.kernel.org>,
 <linux-nfs@vger.kernel.org>, =?utf-8?q?Thomas_Wei=C3=9Fschuh?=
 <thomas.weissschuh@linutronix.de>, =?utf-8?q?Thomas_Wei=C3=9Fschuh?=
 <linux@weissschuh.net>
Subject: Re: [PATCH v2 0/9] selftests: harness: Provide global metadata
 pointer to allow clean teardown from selftest libraries
From: "David Matlack" <dmatlack@google.com>
To: "Ackerley Tng" <ackerleytng@google.com>, "David Matlack"
 <dmatlack@google.com>, "Shuah Khan" <shuah@kernel.org>, "Kees Cook"
 <kees@kernel.org>, "Andy Lutomirski" <luto@amacapital.net>, "Will Drewry"
 <wad@chromium.org>, "Thomas Gleixner" <tglx@kernel.org>, "Ingo Molnar"
 <mingo@redhat.com>, "Peter Zijlstra" <peterz@infradead.org>, "Darren Hart"
 <dvhart@infradead.org>, "Davidlohr Bueso" <dave@stgolabs.net>,
 =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>, "Paolo Bonzini"
 <pbonzini@redhat.com>, "Sean Christopherson" <seanjc@google.com>, "Alex
 Williamson" <alex@shazbot.org>, "Kuniyuki Iwashima" <kuniyu@google.com>,
 "David S. Miller" <davem@davemloft.net>, "Eric Dumazet"
 <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo Abeni"
 <pabeni@redhat.com>, "Willem de Bruijn" <willemb@google.com>, "Simon
 Horman" <horms@kernel.org>, "Chuck Lever" <cel@kernel.org>, "Jeff Layton"
 <jlayton@kernel.org>, "NeilBrown" <neil@brown.name>, "Olga Kornievskaia"
 <okorniev@redhat.com>, "Dai Ngo" <Dai.Ngo@oracle.com>, "Tom Talpey"
 <tom@talpey.com>
X-Mailer: aerc 0.21.0
References: <20261209-selftest-teardown-from-anywhere-v2-0-fa01689bdf1a@google.com> <DNI6212UBFNK.1BMAD5VGSF2GP@google.com> <CAEvNRgGmgcn7FLbMQ++eCr7YJvWLMGNTVuPLuPD2ZyMu8K=KyA@mail.gmail.com>
In-Reply-To: <CAEvNRgGmgcn7FLbMQ++eCr7YJvWLMGNTVuPLuPD2ZyMu8K=KyA@mail.gmail.com>

On Fri Dec 11, 2026 at 2:26 PM PST, Ackerley Tng wrote:
> "David Matlack" <dmatlack@google.com> writes:
>
>> On Wed Dec 9, 2026 at 8:38 AM PST, Ackerley Tng via B4 Relay wrote:
>>> Hi,
>>>
>>> In an earlier RFC [1], I proposed having the kselftest harness expose a
>>> global pointer to the current test's _metadata so KVM selftests could r=
un
>>> fixture teardown when an assertion fails inside shared library code.
>>>
>>> In that discussion, Kees welcomed tracking _metadata globally to avoid
>>> having to pass it down into deep helper functions [2].
>>>
>>> Since the kselftest harness runs each test sequentially in its own fork=
ed
>>> process, there is at most one active _metadata per process. Tracking it=
 in
>>> a weak process-global pointer allows ASSERT_*(), EXPECT_*(), TH_LOG(), =
and
>>> SKIP() to work from any helper function or thread without needing _meta=
data
>>> in scope.
>>>
>>> To allow clean fixture teardown on early exits from anywhere, this seri=
es
>>> also adds test_harness_exit() in kselftest.h, backed by a weak hook
>>> registered by kselftest_harness.h while a test is running. Tests that d=
o
>>> not use the harness leave the hook unset and fall back directly to exit=
().
>>> Because forked children should not tear down the parent test's fixture,=
 the
>>> harness also records the owning PID after fixture setup completes.
>>
>> Could you clarify the motivating use-case for test_harness_exit()?
>>
>> Since each TEST_F() runs in its own forked child process:
>>
>>  - Process-local resources (memory, mmaps, fds, including KVM VMs and
>>    VFIO devices) are already cleaned up by the kernel on exit().
>>
>>  - For host-wide / persistent state that survives child exit (like
>>    temporary files, netns/daemons, sysfs state, etc.),
>>    FIXTURE_TEARDOWN_PARENT() exists and handles exit(), signals, and
>>    timeouts.

Correction: I was wrong about timeouts. On timeout the harness SIGKILLs
the test's whole process group, which includes the process that runs
FIXTURE_TEARDOWN_PARENT(), so the parent teardown never runs. It is also
skipped if FIXTURE_SETUP() fails partway through (no_teardown is only
cleared once setup completes).

>
> TIL about FIXTURE_TEARDOWN_PARENT!
>
> The motivation for this entire series was [1]. The test injects memory
> failures to test the memory failure path, and we need to teardown so
> that the test host doesn't keep thinking that there's a memory failure.
>
> For that test,
>
>   * FIXTURE_SETUP creates KVM and guest_memfd
>   * Test injects memory failure
>   * FIXTURE_TEARDOWN cleans up KVM and guest_memfd and removes injected
>     memory failure
>
> FIXTURE_TEARDOWN_PARENT() would work, mostly, for [1].

I think FIXTURE_TEARDOWN_PARENT() is actually a better fit for [1] than
in-child teardown. With FIXTURE_TEARDOWN_PARENT(), self is MAP_SHARED,
so the child can record poisoned_pfn and the parent can unpoison it
after the child has exited (and the VM and guest_memfd are already
gone). It also handles the child getting killed unexpectedly, e.g.
SIGBUS, which test_harness_exit() can't help with and seems like a
real possibility for a memory failure test.

> Perhaps the second half of this series should have a different focus
> then. At least for now FIXTURE_TEARDOWN and FIXTURE_TEARDOWN_PARENT are
> mutually exclusive, so we have to compensate FIXTURE_TEARDOWN_PARENT by
> manually closing those at the end of every test in the child, or just
> always rely on process exit to clean it up for us.
>
> What do you think of always calling FIXTURE_TEARDOWN in the child and
> then FIXTURE_TEARDOWN_PARENT in the parent (both instead of mutually
> exclusive)?

Relying on process exit seems fine to me. The close() and kvm_vm_free()
in that teardown are not necessary since the kernel does that when the
child exits.

So running both teardowns doesn't seem necessary right now. But what
about making FIXTURE_TEARDOWN_PARENT() run unconditionally, i.e.  also
on FIXTURE_SETUP() failure and on timeout? Then the rule would be
simple: host-wide state gets cleaned up in FIXTURE_TEARDOWN_PARENT(),
and it always runs, no matter how the child died. The parent is
single-threaded and the child is dead by then, so there are no threading
hazards, and library asserts can keep calling exit().

Since self starts out zeroed, parent teardown can check how far setup
got (e.g. if (self->poisoned_pfn)). Existing FIXTURE_TEARDOWN_PARENT()
users (landlock, exec, mm) would need to be audited for assumptions that
setup completed though. And for timeouts the harness would need to kill
only the grandchild's process group and then let the middle process run
the teardown (probably with its own timeout).

>
> We can't always do FIXTURE_SETUP in the parent since stuff like KVM
> tests would break, the kvm created in the parent can't be used from the
> child.
>
> nfsd tests starts some listeners in FIXTURE_SETUP, which won't be
> terminated on test failure. Chuck requested a cleanup on Jeff's patch in
> [2]. We would want some kind of cleanup from the child (which started
> the listener) on test failure. Or we could have a new
> FIXTURE_SETUP_PARENT that starts the listener and
> FIXTURE_TEARDOWN_PARENT has access to that fd to stop the listener?
>
> Let me know if you still see value in patches 0-3 independently of the
> later 5 patches. Thanks!

I don't have a strong opinion on making _metadata global.

>
> [1] https://lore.kernel.org/all/20260602-memory-failure-mf-delayed-fix-v4=
-6-a5bc7db5a9b2@google.com/
> [2] https://lore.kernel.org/all/59d69859-6a41-40e6-957c-23159313956f@app.=
fastmail.com/
