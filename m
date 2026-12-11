Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796985393;
	b=ZdLYt/mdkYQRG5fElU+pimbQ6+VpnmzhhlHhnz7Y1H92foAwIoVEKCgVZSnkmk1qt0U4
	 E2avB0AJyIX+jum5+3Ic0g/Eoqyt1a87i4U+7cZ6L9W5s1Pssx+WxYvstFGMvHGMw+HUp
	 F8AcfqNiEWvb+e7sWCPa8pGWHulb8CYIE+mOMq5R2PhqWMFNSxKoHS/dnALEcMPILSn1R
	 nrMyOB3rXb6QE5fr+501aEztlsPkYi/kxr+mAoP1U7OgU87TbeNJd/QixPiBwNz7Rcj8F
	 BVj8RkOnROnEbbr4Mxp2ERB5tteJxb0lTf5MmKBdPoYt501N0GrB62d8pqc5xYZpyOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6RdwV4aJUsoifdtM4BlWzqPUf3h8fhy5TbQcgbtAZoY=;
	b=j4G1O14ttkOBdOUAYaY672SFOP7XubLtI2pJWW6KUAHAfwhpBVrj8lZi9L1gXNKudQBE
	 Sh8f1+m/XdvNPY6tudKfLHeVW4qWpBNz4WgMedMrumc1yrJuPwS1apnCZrgL6cU/3jfbC
	 9VUF5hm7PLKNU0IbJIdvO5YtvjuxgIPFpea/0qKsibAg5EOtuLfDsoSnOjfEbb7a+Gq4T
	 9WTMF8yMX2JfjRYTXyPvHl7iRmDu5Ixqn3KzFUFA/2vMeRKk7hv11Vw7hmUnYXi39Rux5
	 37ZXhLmknPCtDawJBDaJazJIr573hvi1s0DCDOwvuUpT1RBp9HgIclsdMwOKSNVR7oA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=an89HEV7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A37B0606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:36:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A37B0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=an89HEV7
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so399826f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:36:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796985391; cv=none;
        d=google.com; s=arc-20260327;
        b=I7j9gkhu7e7x05loNmv2hZ7g6jxr2nJiCzmAjKguH9B1v43/YsHKtRtwEwV+25ALx+
         xb8AaGyYyA7wlbUIucrACKWHZAN18j2CxfI+1wWvqiUXevvwX/yVYNhr5Hdbll6Ebm4h
         +uC/Ja7/ZJXA8mCNdpE4T/fhZx8fOsEC+MB2qDKpXofzbxeritT5xA2xoqKHi8hp0tm7
         ORJ3MqINzE+OHdx965OZScqm6/DBEMuLKEn88dGcHbuv0CdJ9M8VaKFCljbpuQeWmL7+
         7ygEYvCmf9FxTjd/TUcyBZ9/EHx3b+zUWWyAnixKthc/chWbiKKbh4o8aPTFkXm6OSfk
         /ZQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6RdwV4aJUsoifdtM4BlWzqPUf3h8fhy5TbQcgbtAZoY=;
        fh=PwC61IL3gr/DvLksEUwhPRyKtxqYdmFNvqdvNOn5lEA=;
        b=sra2cMfISn/Jm0q9NY5N4qlrwfCnKoh2K+Me3BOT6D6wPnZ0Y+/63jKKNmfpHwykJy
         d4Rmd/Qc9ZRZXp06PJIHD4IMF15Zb1nSFZb+tp+mgAjZEKGBEw2LRX1lSLXJ+0hTK1UG
         bKdRTwTnv1kjDAMPYcCTaLZA34zgEoG/988EXzXca8lkTdPjgD9mIxt5t33D9nCYnySb
         WrVaZMhjvB3yoTCfUey8yN+peOXz99d08JcACjBE5jtrFdkjHLci/ZJso8tffEAs/Qx+
         pgARYiP7iOC5NHk/3N4QrUMGifscHpIJUQpInnbxO2iUn4+nRqD9Vmt/z7pd/vyEiaZ+
         duOQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796985391; x=1797590191; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6RdwV4aJUsoifdtM4BlWzqPUf3h8fhy5TbQcgbtAZoY=;
        b=an89HEV7bO1WpUANLLGQ+my1vPVHiO5MvJJrhZfnN/U8w/9lsLJ/85pBRQxtgXpqWJ
         D+rejOiolt85i/nleLGWkl+UetUApR0SiXgR1fNRKclncUtQgzUymWwgraeu3UvV/ZKz
         0NnnuuwjUNSJTSsKUKFbJ24KbVQzhaFuXEdlGmuqvSLyJzF3768WYh6UJ4e2C9zgCRu2
         9HvpetC+2uBBl013UHpmCeY+/YShH55K4R7BWb9ayGQp84mUIhDLaeiOVGxGyw8BKlUh
         7JW+LM9QzQ0QrUkmRmSGCfhLdxR2tm2INGf8rLIc2ebZn+m2A/ceHEK3g6a3zq7zKjDd
         FT2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985391; x=1797590191;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6RdwV4aJUsoifdtM4BlWzqPUf3h8fhy5TbQcgbtAZoY=;
        b=aQHKJGb/pvXbECC+ETeuLspaA0quAP5XyHwJ8Ss0i2Lm3eJXuWgPEQqJ9MjHJkvuYO
         3diDJY/+wWEJ5O2unXxDM8sg1BROFE6riEctveuRDcWF/sGTxBNE5j823pHQe5xfNT0m
         HUNBN9VwQmtulgpQZsl5CdjPCxTglRM3CQvPFUfZabPCgc8SieHN/p+gDqiyfg+beege
         X59tGkioNcPxRmTs1TTO/m6px1nMhGkaVXATkIOcQuA0jeLbP6PfyhebXKVSzLS7+3zk
         J10AaC/rAcmwdSJRAkuwZqmyg5Iqiy0mZdj014p9EFVm9ISgKEsiAV9bUcLYn/RZZrrt
         iL8g==
X-Forwarded-Encrypted: i=1; AL+hErG30JzXdLJCjAcR2lp5wSjpbrIN5R31P0pwgqAm8i22thgYKE8vXkXTinN7vl3S+AvaIskgKNnoiyDtpy4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbfb4cHINlAlhifKZQ0d/jAp2ijCXFnRNtTi8RCsbKXeDia2i1
	vYup9yStjHhem7jCmXX5ZbliymxlYEA3TAjEQvTvd5f6UMcMkICawgeh0c9KVp9skVHXulO4TYo
	fCXjhBT8esCWGuH7EJxSqofqD+jCx0TKMOzjCZTTR
X-Gm-Gg: AZFdTZdccVRdAuvAH9xtrb97ps7WLAT9Fu8qis19UB275JEOLvs1pQxQz0GD1DmWZyt
	7MyHNGRwbsxw8DFYiUwP9W+3qsLJuN/dDrmGKilu77rNf9ysrJpccM3UH0on5M/tkRU7rB4KViW
	W4B6FqZnA2oQs4sgO1ambE/ruMjIJM2PB2xnD90FAEaof8vIIjN4fksK9WcjTdlDOukiom8E7zj
	cQIIxSIW1/wHdQtkQ4061mkwfziqSAb8BPgjECADH+7NL1IlsHAxk9n/Db2qI6drYWgOF45zeuj
	8BeYVtVZTGsLKXlD0ZmsNioerRvAcptu9H6V+8zNI/gfpesyxhLSctiJ1ugDQAu1wvMltBkgEOG
	EOPwPQBgCJ6L/iRUn681Ggwfht/wrSvWNIQREsokr4YkcXzLOgwSGXLt1CcBVn4dW61UGP+sNNY
	csxaB981e0Mo9kTu/1HkF9oLYYQIlweG98dGxJw4VJZ4oojn7qyYwz0PG9eDZC7TkHuA==
X-Received: by 2002:a05:6000:2287:b0:4d3:3bd9:9b4c with SMTP id
 ffacd0b85a97d-4e33fcb958emr3647911f8f.30.1796985390318; Fri, 11 Dec 2026
 02:36:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-rust-binder-thread-spindown-v1-0-8702c42d4437@google.com>
 <axr8R-G6JCn_eRkg@google.com>
In-Reply-To: <axr8R-G6JCn_eRkg@google.com>
From: Alice Ryhl <aliceryhl@google.com>
Date: Fri, 11 Dec 2026 11:36:18 +0100
X-Gm-Features: Aa3M54o6H_BGQlvMkXpugs2iAQ-0rS-F935GwFUtZK4EdCUsCcdvgFOeSGW5fJs
Message-ID: <CAH5fLgjkO5s5-zXG-3M5RYg+C8+3ixtsOXno9TFwsZBhx=p4gQ@mail.gmail.com>
Subject: Re: [PATCH 0/4] rust_binder: add support for idle thread timeout
To: Carlos Llamas <cmllamas@google.com>
Cc: Nicholas Giunta <grahalt@google.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	=?UTF-8?B?QXJ2ZSBIasO4bm5ldsOlZw==?= <arve@android.com>, 
	Todd Kjos <tkjos@android.com>, Christian Brauner <brauner@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, Miguel Ojeda <ojeda@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	Lyude Paul <lyude@redhat.com>, Daniel Almeida <daniel.almeida@collabora.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, linux-kernel@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-api@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 8:23=E2=80=AFPM Carlos Llamas <cmllamas@google.com>=
 wrote:
>
> On Fri, Dec 04, 2026 at 12:32:45AM +0000, Nicholas Giunta wrote:
> > This series adds opt-in per-process idle thread timeout support to the
> > Rust Binder driver using the existing BINDER_SET_IDLE_TIMEOUT ioctl and
> > BR_FINISHED return command, along with kselftest coverage in
> > binderfs_test.
> >
> > Today, extra binder looper threads spawned via BR_SPAWN_LOOPER remain
> > blocked waiting for work indefinitely even after bursts of IPC traffic
> > subside, preventing userspace from terminating idle threads and
> > reclaiming their resources. With Android's libbinder default of 15 max
> > threads, this can leave up to 15 extra threads per process parked in th=
e
> > binder driver.
> >
> > With this series, a process can opt into idle thread spin-down by
> > configuring a millisecond timeout via BINDER_SET_IDLE_TIMEOUT (defaulti=
ng
> > to disabled, Delta::ZERO). Only registered looper threads spawned via
> > BR_SPAWN_LOOPER are eligible to time out; main threads registered with
> > BC_ENTER_LOOPER and polling threads remain exempt. To keep at least one
> > ready thread warm for incoming work, a thread whose timeout expires whi=
le
> > it is the sole entry in ready_threads defers its timeout until either a
> > peer joins ready_threads (waking it via notify_if_deferred_timeout() so
> > it exits with BR_FINISHED, unless timeout was disabled at runtime) or
> > incoming work arrives (waking it via push_work_inner() to deliver the
> > transaction instead). On timeout returns, BR_SPAWN_LOOPER is suppressed=
,
> > and Process::remove_thread() decrements started_thread_count on
> > BINDER_THREAD_EXIT so threads can be respawned when demand returns.
> >
> > Series overview:
> >   1. rust: sync: condvar: add wait_interruptible_freezable_timeout()
> >      Adds a freezable interruptible condvar wait with timeout so Rust
> >      Binder threads can time out while still allowing process freeze.
> >   2. rust_binder: add support for thread timeout
> >      Implements BINDER_SET_IDLE_TIMEOUT, BR_FINISHED spin-down,
> >      sole-ready-thread timeout deferral, started_thread_count accountin=
g
> >      on BC_REGISTER_LOOPER / BINDER_THREAD_EXIT, and UAPI docs in
> >      include/uapi/linux/android/binder.h.
> >   3. selftests/binderfs: extract shared namespace and mount helpers
> >      Factors out duplicated userns, binderfs mount/unmount, and
> >      binder-control device allocation helpers across existing tests.
> >   4. selftests/binderfs: add idle timeout tests
> >      Adds FIXTURE(binderfs_idle) tests covering default-disabled
> >      behavior, ioctl validation and runtime reset, spin-down/respawn
> >      cycles, BC_ENTER_LOOPER immunity, and sole-ready-thread retention
> >      (with automatic SKIP on kernels without idle timeout support).
>
> BTW, I'm not sure if this has been discussed but do we need an
> /dev/binderfs/features/idle_timeout entry for userspace to determine if
> the feature is present on the kernel? Or simply failing
> BINDER_SET_IDLE_TIMEOUT ioctl would be enough?

I think we should add the file.

Alice
