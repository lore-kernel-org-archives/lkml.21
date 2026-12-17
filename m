Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797484641;
	b=HIsULQMuV7/7RJgDvI9P6ArFzDJxD3G4rqpMlwyFaeuH/ZKdF8c1+EtpQC4fjXjbeKa/
	 OIjLZAQjiCH0dRxp4efDXE7NE/lzja7LPebgGqmlzBmNqaB4rYAzErNVfvRrJjlnBikCS
	 kr967Wmfje4oUUPmdOls82jqkZCjYu2jv2V++bc6AZk4XtLMY/ccqDv3KVJvyR4rV5KHU
	 8HCkzkXoGwmhLpyjFOocoE6mCtuRfVM6U/JY+nf2Ud+nA95r9eFMdwpSbEOXD4VbxyJrq
	 Amf10hB+yl5zPTtbC/me3GEBcIVvIoVdAKMbXBMoK5FYBsJff1DeGcy16yOXw7X2AlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484641;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NiwSIQez05ERJ/sgsz56a3XGvOBAfW+an8PQCdX+kSk=;
	b=O6ylGLAieZ6e3Y94wNs3ZS5C6xGP2HD63zrrw6Ayuhp052ghIWa+eXC6S1koT/7VkGIA
	 XCMvrE+dI4usBNcAUyJvNTiCqbHKjrWsONtnl5XEnI1C06VpyBGtrpiFykkArMN4Zm5x9
	 /PIErbTAYHwmqF53LNyqJozNRizhP66cC9aARHJHuueJk38w1Li1JsRmAWr9bRY6YJ7My
	 A3T31hq60oZl6dc137t18KP54wMFjoJtn8Hv0lCu8qr5lcyryTnWhMYg17RoYst7ou6lt
	 Hpy6rem2dfi0GZnmpJTOYaeYt68aI687l6ObKmqaNKNPIkQmhVtWDH3fY0S9vr8sOHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQlsx0VH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A40E606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:17:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQlsx0VH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B964D1F00936;
	Thu, 17 Dec 2026 05:17:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797484640;
	bh=NiwSIQez05ERJ/sgsz56a3XGvOBAfW+an8PQCdX+kSk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TQlsx0VH5S3GgzmleBMyTdHaKl1DvRicQIkO20Y2Xe4VTj5coJL9W63G/MhKivVwD
	 6+mcYg7auLc/BDAj/klW25+64RjOWpE3m1uH7T5/8BkGBYH3nFbD9zVh8LHuSnmhLp
	 dSj/juAbhopMNh+o6LKxm99FbQLuELYo2XOMBo90YjyUn0Rw/I4SnyrUIqdgUMD5Dn
	 Ll3r17ALtsDU4Y300a6YSx7d+ubMCm12XHYjIU8OtB221rkctjXwVvE4aYtHLiGxFt
	 ckosTxyRdV/e+o313uL7tHPQdftXQin8vLEwwLCgyFpb9gBx+YVsLqVuMowJ9b5Y1r
	 tiZbw667DVNxQ==
Date: Wed, 16 Dec 2026 21:17:20 -0800
From: Kees Cook <kees@kernel.org>
To: Wessel Pannebakker <w.pannebakker@gmail.com>
Cc: Andy Lutomirski <luto@amacapital.net>, Will Drewry <wad@chromium.org>,
	Andrea Parri <parri.andrea@gmail.com>, linux-kernel@vger.kernel.org
Subject: Re: seccomp: RECV -EFAULT rollback can undo a concurrent SEND and
 re-deliver a replied notification
Message-ID: <20261217051716.c254f1-kees@kernel.org>
References: <CAMsnJWwwAyF-tprKnnwY8sCVVSBvSQEs=3JKevstZXCWAvRhiA@mail.gmail.com>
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
In-Reply-To: <CAMsnJWwwAyF-tprKnnwY8sCVVSBvSQEs=3JKevstZXCWAvRhiA@mail.gmail.com>

On Mon, Dec 14, 2026 at 03:22:56PM -0800, Wessel Pannebakker wrote:
> When SECCOMP_IOCTL_NOTIF_RECV fails in copy_to_user(), seccomp_notify_recv()
> retakes notify_lock and resets the notification to SECCOMP_NOTIFY_INIT
> without checking that it is still SECCOMP_NOTIFY_SENT. Between the first
> mutex_unlock() and that relock, another supervisor thread can SEND a reply
> for the same id (state SENT -> REPLIED, SEND returns 0). The rollback then
> moves the REPLIED notification back to INIT, so the reply that SEND accepted
> is discarded and the notification is handed out again by the next RECV,

Thanks for the report and the reproducer! I agree it's a real bug, and a
correctness problem rather than a security one.

v7.4's SECCOMP_FILTER_FLAG_RESTART_BEFORE_RECV gives it one more
consequence: the rollback leaves the target in INIT, so a signal now
restarts the syscall whose reply SEND already accepted, and the
supervisor gets asked to handle it again from the start.

> Only roll back a notification that is still in the state RECV put it in:
>
> --- a/kernel/seccomp.c
> +++ b/kernel/seccomp.c
> @@ static long seccomp_notify_recv(struct seccomp_filter *filter,
>  		mutex_lock(&filter->notify_lock);
>  		knotif = find_notification(filter, unotif.id);
> -		if (knotif) {
> +		if (knotif && knotif->state == SECCOMP_NOTIFY_SENT) {

This looks right to me. At the relock the state can only be SENT or
REPLIED, and for REPLIED both the rollback and the complete() should be
skipped, since SEND has already completed the target. It covers
SECCOMP_ADDFD_FLAG_SEND too: if installing the fd fails,
seccomp_handle_addfd() puts the state back to SENT and the supervisor
gets the error, and if the ADDFD is interrupted, commit 832b9b176be06
("seccomp: restore knotif->state when SECCOMP_ADDFD_FLAG_SEND is
interrupted") does the same.

It doesn't cover a plain ADDFD (without SECCOMP_ADDFD_FLAG_SEND) in the
same window, since that leaves the notification SENT. With your change
applied, the fd is installed in the target, the failed RECV still rolls
the notification back, the supervisor's SEND then fails with EINPROGRESS,
and the next RECV gets the same id again. Rather than reworking the state
machine the way Andrea's patch did, I'd fix that with a flag on the
notification that ADDFD sets, so that the rollback leaves the
notification with whichever handler acted on it, as your change does for
a reply.

I wrote a selftest that stops the copy with a userfaultfd write-protected
buffer and runs the supervisor as SCHED_FIFO on the target's CPU, so the
target can't run between the handler acting and the rollback. Under
x86_64 QEMU with KASAN and lockdep, its SEND variant fails 20 runs out
of 20 on v7.4-rc2 and passes 20 out of 20 with your change, and its
ADDFD variant passes only with the flag added as well. The rest of
seccomp_bpf gives the same results on all three kernels.

Can you send your change as a patch with your Signed-off-by and these
tags?

Fixes: 6a21cc50f0c7f ("seccomp: add a return code to trap to userspace")
Cc: stable@vger.kernel.org

I'll send the ADDFD fix and the selftest on top of it.

-Kees

-- 
Kees Cook
