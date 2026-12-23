Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798001564;
	b=5C2RI36j4RNfnCJaF4VJ/bub8/E60l2tafp3LE2gvFD8KZRgUjUxluxLsY45NHiLYCCB
	 hwZkQ2zxW7imAoId+B6cTGtvmMdy7kc/aEYIhfcVEaobBSEkceIfCmQaXUNSregNCBycl
	 olGy6svtrJv3gwYuum6AMIlIOa5GKqRDFxElwxJJoPDedgHeZqqZNQ/Ai/zgA7NhmtbCG
	 A6vcQGrWXuW6id1mD+qxM9rLWZpFKUxuF/u8Zt6EHv1xhGA5zcU1VJ4WuSo1pov6rKLE7
	 6AUU7ZXIxxtlnCHaxvsEHm7eGjASThIgo7Nroy16UCFAJec2FgtQXTTZPxeGZsTkc/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798001564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=w0xCOyVZzZVuz9BuMWrrvfpw6MS/Wh5VnOwkM/1VvNM=;
	b=nVRijvw4LkYmkVv1I4a3k9nsNMLoTWSiDe+QGYtYVRAklxA6NT5kJUHZjY4evagSl+Fw
	 gmTSADrAburgC+IazlYylbopxzMuKIxkdA5of86aPFNJ5wU0TOC2Rix5OtSjuPzx4pqPw
	 3XPTnqnyJlezhGJZN4U8bhdHu7/fGRzfblJEPUrqMoI0qqfXq4vaq5yiJEq+wLHenh4gH
	 ScPKqtyasVdNuiML4jkXL/uij3yeh+BCzfDv1tI+uERml7jVcL3zGSG0CjMKtaqhQHKoO
	 fjFMTL9Fm61arpemuUU9C9c8DlbuTBhRAwqUvr/55aKp0I/z8P6deClXvIhrZdYa/Zg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m1hwK2ip;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D8B3606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:52:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D8B3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m1hwK2ip
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3c29300ebadso9869501fa.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:52:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798001562; cv=none;
        d=google.com; s=arc-20260327;
        b=PUAqezw1T1Lrkdh6VmHHCUK48elJpY9WVQY+SasiOZcmG3NPa/coJm6bPeaShKVeui
         Rnk5U9PiJhIWKND/oXFJWEQMFOdRYV0PBo07eum46j1dsbC9gd9yc/2w4bcXtLKrHeoI
         7PXX9vBkcjC7RieKerWYaYcyG+yULAn3BSk/OagWq2W3cFak0YHnoJOHL1acJBoJKRsN
         oimAjCqLHZfu7s49iNgjNZN0uoOpWGzJb38AhnNvj5XM73SSTs0f6Gfkubj8rbomu4jo
         I17Gu10yscqZjKuDjhv93kxYYEa8J88ofYyefCB5ehZ3ZOtSapKv00LHlwDw+SP2mQ4B
         B+Ag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=w0xCOyVZzZVuz9BuMWrrvfpw6MS/Wh5VnOwkM/1VvNM=;
        fh=BK5Jm4yAyG7aB00Ov0sR2K+R8WE1gootHRrQCSpiIG8=;
        b=fFogYg9PufW2AoL+7izszW4T8F4W1Dqg+GyPSsP9qoRTWq+5kQ7P2VptEiMEalJqFQ
         UFmy2QP3MMZXrbVd/vNFzFux9t265kKC/gZpfrkhdErzGqRijtnH3tfq0iXBDa/cEm/5
         ToiH6BzDpuX6dey5FTe+DFx4AR0sOqXOAZqYn0ufoZBC1S/WlV4j/Worqinj4r+2vMtS
         hVOMUME0ESd0srrVkx6YoPiwoVNMVvczf0K6PxZ7hiHKdIjDG5/oe26W575JwldqXkQ/
         ZQXOyjwU1rTEAPhqybFMNEnLOLXzObbAUQlTC0gdiFEyOHh75zY4JCUFikO1gh5AqvHd
         S61g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798001562; x=1798606362; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w0xCOyVZzZVuz9BuMWrrvfpw6MS/Wh5VnOwkM/1VvNM=;
        b=m1hwK2ipoXHRZcbVgcgRJljkNxBKzrRfZij9+cStYPPX55QdEa46gie3/hfZmqnn1Q
         W9KLE8YGitqOxrXpxBYJPma8RV5ZfFPSdRdPexKBk3cYDitopFbdvg3jxLMM5QFU2HHm
         5jFQoKtmFl95P9/HEporFy46hNoMnUvcMOQzlTVmCblzwE6MzvhmPpqBoxMiU9Pnd+L0
         jQehWCx/yO+N1FUn0JQWsTIZFJSmVjc3tlHm3Gwi4dd/o5IYxC5nrXGrdwFhIA0788J2
         9hTcr5LzyH4rMeLeWOm4z6z2DBuUOI/KxoPi1dISYCqxvw/Po+95jbjeK0s4U9d7MVzU
         oA2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798001562; x=1798606362;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w0xCOyVZzZVuz9BuMWrrvfpw6MS/Wh5VnOwkM/1VvNM=;
        b=Xm0NmFQWpV4Z+O6NHADtLUWoun3oPbWiqtVCwBF++e5U28odTW67sLv70tF725e/cK
         YgZNxzrgLpqekVONQv9ce1ZQ0RlhXz+qe+RE3f+WjIIA581bvyzfrDlx/KJ66+Fki/qm
         FTyr3y+2DyvlDrfk3kC5xDLDCqv6FLVi/GIl7ZaAwvuZHGvFI0RRUbTvKYfMCoPJagfZ
         zZv1nK91ruWBhNZkCryVdORThhd6n7SblaT9bgbDnW3HKLJiGCGoBgUFsNKoQ3+fBBs8
         RtzPlGVDxaQmHK2HkvAJ9wW+1RP0LfvH2muVmwUIlfY3OBi7xTWKyP48m7CwTKkzYSD0
         aU9Q==
X-Gm-Message-State: AB4q+uGBvrHpia/vu92xV2S9BIZ+igMuUonFzjnOWqhycPLDRDtFtAUw
	mGoCtiNjhO4kpV4esVtgSOAme8e8tknSgXJyQnzNQcIS1Yv3QUB51i3zKB/UrDPxqhp/kRNb2VT
	8XWQrWK5UCvMMDjNl6t7wRQcAblcHystXtAS6
X-Gm-Gg: AZFdTZdvSqqKCzAd5lrzBghr0OJiAGKKdf8331ERBtTgDHmhOlmgXVtwjJOvKFEnT7h
	mwYh/rQ4LfU56Fvat9oY6SC84FhqnD+tZMvsrwJFUJLgPY25ezUib8Gd/0ZFefQJz7+DOb5sKfb
	n2bUZAeigDgYfKmit1Y6HZLHC3pDLgPkaeEMiKvZq6SoE0YodHbTe4Ad/vOC8CtxGwPrhzsz5rl
	GHGDnXI/mu+T1iikREQXpOgiGYVZtZITYlTsB2M14UHvhIO6J9dVFMoz0mTk4dhvPs/D9GxX6U9
	DvQcurRI2bOFQF3E2cq/1diNQLPZ84VD9Vyr0vhZkVmiLMiA1ikFJ5BYGIMKUEVTmrNm1vc50zk
	6meQhwdbLEd/7FMH8ryXhVdDQ8V9o0MQJ8xxkHrI0ZsN3XbaprfpqOziomx2w8bi0qCYVGd1l1U
	JchGrrSgZ+6m4s2qygDTYyASoTPPhJZM6I30LbrRFLXWpZ85aT
X-Received: by 2002:a05:651c:3135:b0:3aa:e460:a1e with SMTP id
 38308e7fff4ca-3c3f0717165mr1137871fa.8.1798001562120; Tue, 22 Dec 2026
 20:52:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261020001124.974063-1-xiyou.wangcong@gmail.com> <20261217051515.828f66-kees@kernel.org>
In-Reply-To: <20261217051515.828f66-kees@kernel.org>
From: Cong Wang <xiyou.wangcong@gmail.com>
Date: Tue, 22 Dec 2026 20:52:30 -0800
X-Gm-Features: Aa3M54p5uNVzgVYhujv9c_Jk0S4rmuP9eilylueRZfsqf7rfJRptohggre2oLNM
Message-ID: <CAM_iQpW6yNVnAmbi-fqbzu-op8tRStcm3K=oUzk5H-2nYCkxkQ@mail.gmail.com>
Subject: Re: [RFC PATCH 0/9] seccomp: report the result of continued system calls
To: Kees Cook <kees@kernel.org>
Cc: linux-kernel@vger.kernel.org, Andy Lutomirski <luto@amacapital.net>, 
	Will Drewry <wad@chromium.org>, Christian Brauner <brauner@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 9:15=E2=80=AFPM Kees Cook <kees@kernel.org> wrote:
>
> On Mon, Oct 19, 2026 at 05:11:15PM -0700, Cong Wang wrote:
> > A seccomp user notification supervisor that continues a fork never
> > learns whether it succeeded or which task it created, so it cannot trac=
k
> > the tasks below it. Today the only way is ptrace fork events, which tak=
e
> > the one tracer slot from every task, may be forbidden by Yama or an LSM=
,
> > report nothing for a failed fork, interfere with signals and waitpid(),
> > and cost several stops per fork.
>
> Sorry for the slow reply! I think the problem is real, and I like the
> shape of RESULT: it's opt-in per reply, it keeps struct seccomp_notif
> the same size, and allocating the record at SEND means the syscall
> itself never has to. The tests and documentation are thorough too.

Thanks for taking a look.

>
> The series doesn't apply to v7.4-rc2: patch 5 conflicts with commit
> f7952251ecc37 ("seccomp: allow restarting interrupted unreceived
> notifications"), which changed the same wait loop. There are also two
> fixes coming for the RECV rollback that this series touches[1]. Please
> base the next version on v7.5-rc2, which I'm hoping will have both.

Sure, will do.

>
> >   - SECCOMP_USER_NOTIF_FLAG_HOLD, given with RESULT, reports the result
> >     as a notification the supervisor must answer, and the task waits
> >     until it does. For a fork, the new task does not run until then
> >     either, so the supervisor can act on it before its first
> >     instruction.
>
> This is the part I'm least comfortable with. Holding the parent before
> wake_up_new_task() leaves the child in TASK_NEW, which the freezer cannot
> freeze. The supervisor is an ordinary process, so if it gets frozen
> first, nobody answers, and suspend fails for as long as the fork is held.
> Any unprivileged user who can run a supervisor can do that.

Good catch!

>
> Could the child be held instead, at its first return to user space,
> with task work queued on the child and a killable, freezable wait? That
> keeps the guarantee you want (the child executes nothing in user space
> before the answer) without leaving it in TASK_NEW, and the parent
> wouldn't need to wait inside kernel_clone() at all.

Yes, I think so. A child in TASK_NEW cannot be frozen, and a supervisor
that never answers would block suspend too.

>
> A held notification also reuses the id of the notification it reports
> on. Since that id has already been replied to, a late or duplicate SEND
> for the original notification can now release the hold. A fresh id, with
> the original one carried in struct seccomp_notif_result (the union has 32
> spare bytes), would avoid that.

Agreed, I will use a fresh id and carry the original one in struct
seccomp_notif_result.

>
> I'd also like to see HOLD split out from RESULT, so the RESULT part can
> move on its own while HOLD gets worked out.

Will do. The next non-RFC version will contain only RESULT, and HOLD
will follow as separate.

>
> > The interface is generic; only the fork family is supported so far.
> > Results are reported from task work on the way back to user space,
> > which needs nothing per system call. A successful fork is the one
>
> Reporting from task work means the record can carry the kernel's
> internal -ERESTART* values, as the documentation patch says, and that
> makes them ABI. They won't be rare for forks: copy_process() returns
> -ERESTARTNOINTR whenever a signal is pending, so a shell reaping its
> children will produce them routinely. get_signal() runs task work before
> the restart is resolved, so the record can't know which way it went
> either. I'd rather the record said the call was restarted (a flag, say),
> since the restarted call comes back through the filter as a new
> notification, than expose the raw values.

Agreed, the raw values should not become ABI. I will add a flag and
report val as -EINTR with it, so a negative val still always means that
the call failed.

>
> One more small one: the pointer and the callback_head in struct seccomp
> add 24 bytes to every task_struct. If the callback_head lives in struct
> seccomp_kresult, only the pointer has to be in the task.

Yes, will do. I will cancel the work with task_work_cancel() before
queueing the record in those two places.

Thanks for the review!

Regards,
Cong
