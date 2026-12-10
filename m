Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930638;
	b=orVwO4hUPPkl2LwgNgT3kWpLDb8p0hiOpqxg4PfPNDVdUSAbe1iUK28uMmKBTeC7uMTV
	 M5zy1dJsf8JbFDh9WLYZ47ItD/dO7bDSUeCLgg4PM/YPk3gOgUqsGdNB87oJAbHW7d5Gg
	 OCAiXu3rQAAZnYhIVdlVydZjhH8M26+BxpIBTBt5ph5Q+O58GPmh5v6AYG+kdMVuwDXiV
	 ra/SX2FwNgVC3S4jraAKeTnxS15i5KU/eVkDc2pbatDuNRP11/FPU+d4RzxnZ2DbPoG0j
	 Eud72vS0kk7etS4wu2eciHAEiEnkUgObf0HWvp1uh6NkqjLoPsINLtgO1Jlsd+6sGVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=1xUNr3YA5kkxq8wBqH/E5+c3fNzLktFTeyGQdmPyvmg=;
	b=SKJCDq6YmK4IdQjDDOUhRK3iQrhLpUUr3LC81dTuLCqUdW9QQ2F4WR/TjdWh8rMWCxAX
	 MVBsgdEZwT2oozdUlVC3yrgnV8ft5t+fjN+YVALYxwQYv1sdSjMFc+g6epacVzXjCyq3N
	 8hfg9T/MrqrAX8++5A4dF1EVqGf0/R0h11fT9cdN24qnXE9+e57ZoPvOXs5wfpRh0GhHu
	 xJGZeaiR8BqgsI/sQcdXpwUL73xMzskJYHWNypxBBst7DdUSzsCwRyz6z4rJaq9IXFN2F
	 jKbftMeniM0hxwZscVBX9F11BvzVqGdzCUm0yTtXK//QLSj7+4FTKxB9u8E8ff3If1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HlxDcbfO;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED794606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:23:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED794606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HlxDcbfO
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f146d5607aso8175ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:23:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796930637; x=1797535437; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1xUNr3YA5kkxq8wBqH/E5+c3fNzLktFTeyGQdmPyvmg=;
        b=HlxDcbfOQIl03ETK8/AR3CulJTuYdNAhSvZqoiI6f7X+BD8lOy19ybfk2jlDg7Hn+p
         ksPpv6jaOVDJjmxVbTrORU14caLLnpxnJ50kxlThBOPtG/ENilEp/hHUgnTV8d9QZNyy
         yRXn/Zvx5pz1N2sr68zokA0hkhGF7raop2JRkd5v8b2+qrsg8AF834kUh0y6vmD2Tfke
         cXU+Lmuzcqw8fFImigs8SQL9sh/Tnc6eHqWC+2Xb9Ym5SFbh+5lOgvuoQ6LpOcC5VGUZ
         UcwUF3al9KpagiJ0y+CZ9eJ8RBlm9cVZwIiA7BJe250TDyMVN1baYs5AUi/qYF1VKT6E
         g/7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930637; x=1797535437;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1xUNr3YA5kkxq8wBqH/E5+c3fNzLktFTeyGQdmPyvmg=;
        b=U7ld32y0uDdWewR2ztNw69z5FaVgdDrGLWsiRa6jMU/HvjKWGUe6RTex1vLsury+G7
         07KwGv8ehrd+VhBDUmtgkkYpYGDWnTzJ5WqcBHkKAKy/7HE4KkwhlxkOV7piklrBekgf
         2B4x9EaO5yP6mNci/5q5hjMKG5zcnZZktMmYsVNgd0/jkvDavfLQHNB38rMV5JoKXJmy
         8/1zAMdAdT9Ad3j/Q69MUpeA98QmXPFgszRUoM/FkuRMz/wVl5Ys2PEvWP0jWpuzNPi/
         wen/wfaYMHrqHZehvAIsp3j+NCJ8dceyeETkUdL0YfIqOH2nAUt/groazK/mhtJcHv64
         Nadw==
X-Forwarded-Encrypted: i=1; AL+hErEVRr6++NaYmzaiU3pxMToMBl85h849y7mFbfb/ho4imemZn47hWrIkaLUPAHcN/JzF2qIH1s0tF9O9wfM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLXxifzlWpQRfGi7pkYhqZW13BfG4pf5sCL+PWVxWWTaRqZqnh
	yr25wAG1C7XHX5I3FCCX7VyLidGMQty5hY/u7yJHQU0eHnO5MuibBea/Yf+21Mtwvw==
X-Gm-Gg: AZFdTZddr+ORxRly4C9R3gP3ANshTxHVYFfu7v1DtJ9j3sLWW+PQx0STCNk7UspsdjJ
	11+h88pQ+G0IKh2j20Um0h7WwugpBZ3s/iLg4Kdf/LqDUMBOp9ftQpUCNKd3A6UxE++Llz7i3Wx
	qMX4PK7xrOQ1Wtd1ksRCT6lrt8eSjUpup4o+Ban52EBHw8SZt1k1VmzrLMGcz7bc6Vr0G+kKe3z
	1SIE4g+yF9I4mGk8jYUzccnVj0QXKuNgTGV98rVTsLc/X1OUKJVV55KsGZVTQYSh8EGAX43PXuL
	8E+3Qbg1Z8vs6fs2JYcpC0wPdRg3z0k6UzQMxosxGkRiqgBaTiWxmB2qWNMfzPbgD4v9sbiXgYh
	EH8PCUG42iAB7jpNsJovYctYc6j2TmIEoFev9BRxtXCFXW5nSq/vygryXeKSMAoNB+tnnyOVCli
	bwdl6mjFtam27I9t1iXHjb38oeumb22GC+dR+W/rto6N8onKOHttTS7IRNnmHNXmvoqGE6W9JMy
	p0405fmjs6KfU7C6BtCF0kKBOEsDcRUSYBHzlhmMsSXDLVKnsG7nbFz0g5xd5CRCHqlyXY3rrdN
	HeHkrY3SRM/FZ4pqD3xiVEt+wFKbzYpiStbPacFztCTp+QIoj3ejvqmlSMhW0UOehZ5od3+oPib
	4FTRpf63duouXO8Z4qBp+t3FEeXmb3izR5ANz8V7pg4YrPEpsP673+4LOWP817vUhwOaLEyNqlg
	Odqek2ZPYpkjm1sspoyjfAmz8ITbAz+uYuhmKistDr2kwmXQocj8jUDq57Ab+5i3aTjok6LqwVd
	TGQav2L9DuXu1Ph4g==
X-Received: by 2002:a17:903:2410:b0:2f1:b8a0:2238 with SMTP id d9443c01a7336-2f45bd0e838mr3426095ad.36.1796930636905;
        Thu, 10 Dec 2026 11:23:56 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b9382a6bsm338291a91.2.2026.12.10.11.23.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:23:56 -0800 (PST)
Date: Thu, 10 Dec 2026 19:23:51 +0000
From: Carlos Llamas <cmllamas@google.com>
To: Nicholas Giunta <grahalt@google.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Arve =?iso-8859-1?B?SGr4bm5lduVn?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
	Miguel Ojeda <ojeda@kernel.org>, Shuah Khan <shuah@kernel.org>,
	Lyude Paul <lyude@redhat.com>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-api@vger.kernel.org
Subject: Re: [PATCH 0/4] rust_binder: add support for idle thread timeout
Message-ID: <axr8R-G6JCn_eRkg@google.com>
References: <20261204-rust-binder-thread-spindown-v1-0-8702c42d4437@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204-rust-binder-thread-spindown-v1-0-8702c42d4437@google.com>

On Fri, Dec 04, 2026 at 12:32:45AM +0000, Nicholas Giunta wrote:
> This series adds opt-in per-process idle thread timeout support to the
> Rust Binder driver using the existing BINDER_SET_IDLE_TIMEOUT ioctl and
> BR_FINISHED return command, along with kselftest coverage in
> binderfs_test.
> 
> Today, extra binder looper threads spawned via BR_SPAWN_LOOPER remain
> blocked waiting for work indefinitely even after bursts of IPC traffic
> subside, preventing userspace from terminating idle threads and
> reclaiming their resources. With Android's libbinder default of 15 max
> threads, this can leave up to 15 extra threads per process parked in the
> binder driver.
> 
> With this series, a process can opt into idle thread spin-down by
> configuring a millisecond timeout via BINDER_SET_IDLE_TIMEOUT (defaulting
> to disabled, Delta::ZERO). Only registered looper threads spawned via
> BR_SPAWN_LOOPER are eligible to time out; main threads registered with
> BC_ENTER_LOOPER and polling threads remain exempt. To keep at least one
> ready thread warm for incoming work, a thread whose timeout expires while
> it is the sole entry in ready_threads defers its timeout until either a
> peer joins ready_threads (waking it via notify_if_deferred_timeout() so
> it exits with BR_FINISHED, unless timeout was disabled at runtime) or
> incoming work arrives (waking it via push_work_inner() to deliver the
> transaction instead). On timeout returns, BR_SPAWN_LOOPER is suppressed,
> and Process::remove_thread() decrements started_thread_count on
> BINDER_THREAD_EXIT so threads can be respawned when demand returns.
> 
> Series overview:
>   1. rust: sync: condvar: add wait_interruptible_freezable_timeout()
>      Adds a freezable interruptible condvar wait with timeout so Rust
>      Binder threads can time out while still allowing process freeze.
>   2. rust_binder: add support for thread timeout
>      Implements BINDER_SET_IDLE_TIMEOUT, BR_FINISHED spin-down,
>      sole-ready-thread timeout deferral, started_thread_count accounting
>      on BC_REGISTER_LOOPER / BINDER_THREAD_EXIT, and UAPI docs in
>      include/uapi/linux/android/binder.h.
>   3. selftests/binderfs: extract shared namespace and mount helpers
>      Factors out duplicated userns, binderfs mount/unmount, and
>      binder-control device allocation helpers across existing tests.
>   4. selftests/binderfs: add idle timeout tests
>      Adds FIXTURE(binderfs_idle) tests covering default-disabled
>      behavior, ioctl validation and runtime reset, spin-down/respawn
>      cycles, BC_ENTER_LOOPER immunity, and sole-ready-thread retention
>      (with automatic SKIP on kernels without idle timeout support).

BTW, I'm not sure if this has been discussed but do we need an
/dev/binderfs/features/idle_timeout entry for userspace to determine if
the feature is present on the kernel? Or simply failing
BINDER_SET_IDLE_TIMEOUT ioctl would be enough?

--
Carlos Llamas
