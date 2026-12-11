Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018962;
	b=Epgs/STLpPWNSbsGLF4zBV7K6LG2nsPoQr6e2dpYcKI2GP6uf4IhMBrZbrMt3zvGE/iE
	 2iqeQEab1wh/bh+pBqY8eTnzh5Sy8rdn89NBv4jKyJMLeFz3jcnWuL+yY3ZsyejxMHATE
	 bEwS1h7IB2H/U3FavWL2UrW3bFoxoZaJ5VQ9kT6236YQnP0xEKV8dboSBxVkuDaRzSU4u
	 hif3IFTTWK4RBiSqA6Idw3yuL+LusL7MnHS9Y0Sc8X1degviLUO2AUWp/gKSk9v98dqYR
	 HSNIdtxORkwLh4OKkThcVpy/+Oi/gFH75HQDlXhEeDpLri7fa9aNRg4MaQVsfvGChSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=Rm01j/HRCQOxlfmwqbfGWeBlcnxCtd3+jnVMUg7e140=;
	b=g08+vPVEZnWP0nj/XWCG7Q3CnrMG4z/X5wHlp27GToHOkoMFNGpKBKCWakbRpvov1vy9
	 rRpyamH7Cm33duxCTF29EgFt97turCIht/GnbshGlsopz+J/clA4VbhVXrTV89MWhM4Ot
	 S7neU+nzkjSetlnGDQJF2/PxzdpHR9lPGxHGz7sglaaITZaMfrcyiXHwMN9e0zSSE5PVL
	 VBCfgO5OqT73idcAqOj1wFWMMuNzAku0QA/0eAMGbUtSPSWRKi2CM8wtUx0NlP+CfHwQN
	 cVeNZJc94kZlnYWjDOCrZFEPMyEdIzoWAKMxcVc1PGF9Z5/P+86EQA9RZgHIvsaXSbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FWM35zyW;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F6FF606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F6FF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FWM35zyW
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f49818eabfso2718225ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:56:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797018962; x=1797623762; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Rm01j/HRCQOxlfmwqbfGWeBlcnxCtd3+jnVMUg7e140=;
        b=FWM35zyWCoYBLlRIKEGu9tSfg9L1spTKfwYHAG4xX/wpyjc0OJd/blo+wPMl/2yEe+
         bD5SjCFhTRqlCQ30F5V3WQcKGfdQO8lcSEX9oaDLbncuKjIPzY4hht2GT4QNu7hEUWGj
         a+SzOH6zK0c19rD5uqlwqkVbHK3oNDEcuTJIfZf85MNdEclLXtQDQspfgAMPcKV51jEU
         zs3jHvaj9MBFMDdf2MpKFCgYRhYUVfMJJV4XNH21WbEfBCCOMMxK86NhSpGBqVEgZ3cb
         ihpkCjQUC8i0KasikdfmoxXsGO+5i5wxGwdBy9rMTZzWvpvheBSityMCrT6Dz7BOZQ0n
         GEiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797018962; x=1797623762;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rm01j/HRCQOxlfmwqbfGWeBlcnxCtd3+jnVMUg7e140=;
        b=ABikAaoX2HT9Mt4/waHkkDPu37rLO/zQhGOkH4lCLhcHZsXsn51nwP0/ylvxQnSbqi
         OJ6AjORkRXcXvpavQufpwsWJrNPv8C8Jc51GMuuWknorObufCUvT4V18gYkUlGu34cLY
         ZlV2Z+ucbS2LcZJVlsC11/A0xNj7SILEGDYAQULHzIBqFOuD0rIH7WXb5uDKLkMiB1ib
         XF0sJy+4cQOhD1km31VrmtEwc7oDYgGZaezuovPZXqHX6X4OqftVFl9dnssG6ms9sk85
         TlXPJXeFntJOW2kce6NiXm1arT9LmhEU+/leH3sIjpdfPLSSbR0W/fahOjl+xUegTNWc
         B4Fg==
X-Forwarded-Encrypted: i=1; AL+hErHVHZ1BkdpwT+feByarh9R8tBjYHeYsTkzrsidpR3hMAvJQ4a/Opt2aYSdGOF8kLZe8Ws7MPtjW7UcQ21o=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1StE1RvDu6ckgqRtvhjidf3hR6QZubPRdl0lRc7VmhJZhVfMG
	wo6kIiB2zjOEkxxOYvCRykQrFC3a9u6s4obWg7B3xLA/3lLO24yxzNOpsQf94YRH4g==
X-Gm-Gg: AZFdTZfBTzcXoI+UEtwxtIXZs9YfgCp52M/a0hg29wVMqDjcE5DEUKsvos+NYe9D5cD
	ljVxTTNIHn8UNbhx0cP8qAOJrApJtrQ0Pz8zABVdSFHGrR36Gf4yuHRUeZahFgvhBjCjkl0APEf
	/5faculKk8k4JxH87cfDvxx3kSNTnEHifN/quJLUeGiU6EI9Bzi96qAikkYw6KDSQ5OEOVH8UAw
	MW2ALutVDhWOwTsd6zogjrjXIrzMJOvhBqAtPZN6DoS7Pa2LqsPOYrVvqmgHubAx9iFpQXzDK6g
	rjz3thu3kptr/cq//paRdXoBSsoyqu7Y7RwP3DdNoX+BAR8S4lHsah2DsZveTkTHjQH/CZRN0oB
	r0PCIZx8jTW/m5LOldGZvMmYfXqkrxuNIC1gvsMNXZ+dqFZNBDzKrdWhzcIfCh/AW8XD8HpUivS
	YKKKkgzEhlDHwLf0OBsRPQ1DPN909mysEDGqsgagEwsb6oZRlokoHgfKwxqqhRgWE2i9azCUAE2
	wI1D6u3/nuBfBUx6LCMVwmW9Qn5aSUOO7YSFCgVcpzhFGX1zkgCj19vjl5Qo5bRaEEg6avDGt9u
	GNKQq+gImI4mfySBR41KgARyZRK2l0RxiwTwWs5icrqSZ3qOyAiM6mZgbJcjunse6lDsd2D3Mms
	FGGr87E7ZIg==
X-Received: by 2002:a17:903:3c2b:b0:2f0:45a7:5d10 with SMTP id d9443c01a7336-2f47b57c931mr38445285ad.8.1797018961223;
        Fri, 11 Dec 2026 11:56:01 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9ab4casm24831825ad.60.2026.12.11.11.55.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 11:56:00 -0800 (PST)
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
Date: Fri, 11 Dec 2026 11:55:59 -0800
Message-Id: <DNI6212UBFNK.1BMAD5VGSF2GP@google.com>
From: "David Matlack" <dmatlack@google.com>
To: <ackerleytng@google.com>, "Shuah Khan" <shuah@kernel.org>, "Kees Cook"
 <kees@kernel.org>, "Andy Lutomirski" <luto@amacapital.net>, "Will Drewry"
 <wad@chromium.org>, "Thomas Gleixner" <tglx@kernel.org>, "Ingo Molnar"
 <mingo@redhat.com>, "Peter Zijlstra" <peterz@infradead.org>, "Darren Hart"
 <dvhart@infradead.org>, "Davidlohr Bueso" <dave@stgolabs.net>,
 =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>, "Paolo Bonzini"
 <pbonzini@redhat.com>, "Sean Christopherson" <seanjc@google.com>, "David
 Matlack" <dmatlack@google.com>, "Alex Williamson" <alex@shazbot.org>,
 "Kuniyuki Iwashima" <kuniyu@google.com>, "David S. Miller"
 <davem@davemloft.net>, "Eric Dumazet" <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>, "Willem de
 Bruijn" <willemb@google.com>, "Simon Horman" <horms@kernel.org>, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "NeilBrown"
 <neil@brown.name>, "Olga Kornievskaia" <okorniev@redhat.com>, "Dai Ngo"
 <Dai.Ngo@oracle.com>, "Tom Talpey" <tom@talpey.com>
Cc: <linux-kselftest@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <kvm@vger.kernel.org>, <netdev@vger.kernel.org>,
 <linux-nfs@vger.kernel.org>, =?utf-8?q?Thomas_Wei=C3=9Fschuh?=
 <thomas.weissschuh@linutronix.de>, =?utf-8?q?Thomas_Wei=C3=9Fschuh?=
 <linux@weissschuh.net>
Subject: Re: [PATCH v2 0/9] selftests: harness: Provide global metadata
 pointer to allow clean teardown from selftest libraries
X-Mailer: aerc 0.21.0
References: <20261209-selftest-teardown-from-anywhere-v2-0-fa01689bdf1a@google.com>
In-Reply-To: <20261209-selftest-teardown-from-anywhere-v2-0-fa01689bdf1a@google.com>

On Wed Dec 9, 2026 at 8:38 AM PST, Ackerley Tng via B4 Relay wrote:
> Hi,
>
> In an earlier RFC [1], I proposed having the kselftest harness expose a
> global pointer to the current test's _metadata so KVM selftests could run
> fixture teardown when an assertion fails inside shared library code.
>
> In that discussion, Kees welcomed tracking _metadata globally to avoid
> having to pass it down into deep helper functions [2].
>
> Since the kselftest harness runs each test sequentially in its own forked
> process, there is at most one active _metadata per process. Tracking it i=
n
> a weak process-global pointer allows ASSERT_*(), EXPECT_*(), TH_LOG(), an=
d
> SKIP() to work from any helper function or thread without needing _metada=
ta
> in scope.
>
> To allow clean fixture teardown on early exits from anywhere, this series
> also adds test_harness_exit() in kselftest.h, backed by a weak hook
> registered by kselftest_harness.h while a test is running. Tests that do
> not use the harness leave the hook unset and fall back directly to exit()=
.
> Because forked children should not tear down the parent test's fixture, t=
he
> harness also records the owning PID after fixture setup completes.

Could you clarify the motivating use-case for test_harness_exit()?

Since each TEST_F() runs in its own forked child process:

 - Process-local resources (memory, mmaps, fds, including KVM VMs and
   VFIO devices) are already cleaned up by the kernel on exit().

 - For host-wide / persistent state that survives child exit (like
   temporary files, netns/daemons, sysfs state, etc.),
   FIXTURE_TEARDOWN_PARENT() exists and handles exit(), signals, and
   timeouts.

I also have two concerns with running FIXTURE_TEARDOWN() during library
asserts (TEST_ASSERT() and VFIO_ASSERT()):

 1. Multi-threading: Running FIXTURE_TEARDOWN() in-child while other
    threads are still active races with sibling threads accessing
    fixture state.

    For example, in vfio_pci_device_init_perf_test, worker pthreads
    share the same PID as the main thread (getpid() =3D=3D t->teardown_pid)=
,
    so a VFIO_ASSERT_*() failure in one worker runs FIXTURE_TEARDOWN()
    and frees self->iommu / self->thread_args out from under sibling
    threads.

 2. Cascading failures: Library assertions often fire mid-operation
    while state invariants are temporarily broken, so running
    FIXTURE_TEARDOWN() can trigger confusing secondary failures.

    For example, in vfio_pci_driver_test, if a VFIO_ASSERT_*() /
    VFIO_FAIL() fires inside vfio_pci_driver_memcpy_wait() or
    vfio_pci_driver_init(), FIXTURE_TEARDOWN() unconditionally calls
    vfio_pci_driver_remove(), which immediately trips
    VFIO_CHECK_DRIVER_OP() (driver->memcpy_in_progress is still true or
    driver->initialized is false) and prints a spurious second assertion
    failure instead of completing teardown.
