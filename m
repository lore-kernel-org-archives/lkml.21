Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797484521;
	b=Q1Gnl05CmVes9vpSKT5fDVxo43B0Acz2buEAa/OIWRI5UydqaVbiLArczsg79wH8l5M3
	 lSaGGtO5uTpMWJGeYoc/7iT7dmNNIb4Mp98cffyMVt4/WaILxEP0TRqyCV/KnKOLxLc2X
	 +I3C0OnxIgCg+BF07VR8jENkJohycP+PAaYF1UPqCVtaQCQj13JgcYKVAF6XS7XEgq4Pm
	 zv95oc4WlooyGOaIXYhDU4CpKyZ9VNHxMfSJCUHq0k0HGMd4s4s5VyV3uFiJ2XwMk6rDP
	 NuvpChDoS5MchFdgzxqMk2NmXdAf5WKmJ0vphtWMDSNZ6rCGRL/+9WB14qB+vapIanA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484521;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cqWlFE3eO3C866RBfdVujYB4rvvkkyxBFuEB8GFfXVA=;
	b=nDHOKgpSZ1ETq7+bej3IJK2rIEKmkKRaN4a4P0jNtY0aKrL/kJ8aT5j/ufaZ5jHj/T33
	 +DJe2zJqVEoACjdJR8jqSPzoZA1cykgsT1wzFivn2PXHl3ZhctytKCYkKzwYJ3ICnIgXH
	 l/GCz60zAyPTDglLMJGZOfUK1DTHfc3g3zIu6jT7q0gpmT+8sAg7cXDWknTG3aEciy5FM
	 mL8fFr4nAy4hM9QKIo3is+MaPDtwDEjNa4lpF8w/+vYOAUXi9dB++vAyoVj1NSFj4elir
	 wm/JXMNW4avR8M0m5tdrD5/UK5qjQ8Duf8/sd6ZkXmhwUU/qMpWfkXHeq/i3IdhLySw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G74fVFfr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A54DD606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:15:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G74fVFfr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F8061F00936;
	Thu, 17 Dec 2026 05:15:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797484521;
	bh=cqWlFE3eO3C866RBfdVujYB4rvvkkyxBFuEB8GFfXVA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=G74fVFfrPfaUyltHkv/yGDEt+S2+WmLf1R/ktSoUtBL2gOH27TxwjlY4/uUkUQQI3
	 bsMggGbGVo7uEW5cFQ9KKYWqlSwaIs861LN5v/Y10LI3pI28DGh9cwyo70PLmjZXIx
	 EQ2Bh9wEfOIV/HvoGKk1LmDr5zy8vNWgwYm4DzQyYSn3LM4kE3iCJRZO0tosBOajWl
	 NjEAnnE4oTyJnJN9ai64SyLIffdvfOib8QWana8l+17//NqraX9n7bxNMRRHl7ujhz
	 jOB9PYUbKGe5ugF7PYWIzlxzZM6hc4uBCc+2bt+N/v9xU26Z/4ui8AomY1Xi5btlQI
	 wVXW+D4XJ/+Ag==
Date: Wed, 16 Dec 2026 21:15:21 -0800
From: Kees Cook <kees@kernel.org>
To: Cong Wang <xiyou.wangcong@gmail.com>
Cc: linux-kernel@vger.kernel.org, Andy Lutomirski <luto@amacapital.net>,
	Will Drewry <wad@chromium.org>,
	Christian Brauner <brauner@kernel.org>
Subject: Re: [RFC PATCH 0/9] seccomp: report the result of continued system
 calls
Message-ID: <20261217051515.828f66-kees@kernel.org>
References: <20261020001124.974063-1-xiyou.wangcong@gmail.com>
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
In-Reply-To: <20261020001124.974063-1-xiyou.wangcong@gmail.com>

On Mon, Oct 19, 2026 at 05:11:15PM -0700, Cong Wang wrote:
> A seccomp user notification supervisor that continues a fork never
> learns whether it succeeded or which task it created, so it cannot track
> the tasks below it. Today the only way is ptrace fork events, which take
> the one tracer slot from every task, may be forbidden by Yama or an LSM,
> report nothing for a failed fork, interfere with signals and waitpid(),
> and cost several stops per fork.

Sorry for the slow reply! I think the problem is real, and I like the
shape of RESULT: it's opt-in per reply, it keeps struct seccomp_notif
the same size, and allocating the record at SEND means the syscall
itself never has to. The tests and documentation are thorough too.

The series doesn't apply to v7.4-rc2: patch 5 conflicts with commit
f7952251ecc37 ("seccomp: allow restarting interrupted unreceived
notifications"), which changed the same wait loop. There are also two
fixes coming for the RECV rollback that this series touches[1]. Please
base the next version on v7.5-rc2, which I'm hoping will have both.

>   - SECCOMP_USER_NOTIF_FLAG_HOLD, given with RESULT, reports the result
>     as a notification the supervisor must answer, and the task waits
>     until it does. For a fork, the new task does not run until then
>     either, so the supervisor can act on it before its first
>     instruction.

This is the part I'm least comfortable with. Holding the parent before
wake_up_new_task() leaves the child in TASK_NEW, which the freezer cannot
freeze. The supervisor is an ordinary process, so if it gets frozen
first, nobody answers, and suspend fails for as long as the fork is held.
Any unprivileged user who can run a supervisor can do that.

Could the child be held instead, at its first return to user space,
with task work queued on the child and a killable, freezable wait? That
keeps the guarantee you want (the child executes nothing in user space
before the answer) without leaving it in TASK_NEW, and the parent
wouldn't need to wait inside kernel_clone() at all.

A held notification also reuses the id of the notification it reports
on. Since that id has already been replied to, a late or duplicate SEND
for the original notification can now release the hold. A fresh id, with
the original one carried in struct seccomp_notif_result (the union has 32
spare bytes), would avoid that.

I'd also like to see HOLD split out from RESULT, so the RESULT part can
move on its own while HOLD gets worked out.

> The interface is generic; only the fork family is supported so far.
> Results are reported from task work on the way back to user space,
> which needs nothing per system call. A successful fork is the one

Reporting from task work means the record can carry the kernel's
internal -ERESTART* values, as the documentation patch says, and that
makes them ABI. They won't be rare for forks: copy_process() returns
-ERESTARTNOINTR whenever a signal is pending, so a shell reaping its
children will produce them routinely. get_signal() runs task work before
the restart is resolved, so the record can't know which way it went
either. I'd rather the record said the call was restarted (a flag, say),
since the restarted call comes back through the filter as a new
notification, than expose the raw values.

One more small one: the pointer and the callback_head in struct seccomp
add 24 bytes to every task_struct. If the callback_head lives in struct
seccomp_kresult, only the pointer has to be in the task.

The pidfs parts need Christian's ack.

Thanks for working on this!

-Kees

[1] https://lore.kernel.org/all/CAMsnJWwwAyF-tprKnnwY8sCVVSBvSQEs=3JKevstZXCWAvRhiA@mail.gmail.com/

-- 
Kees Cook
