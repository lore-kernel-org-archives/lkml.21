Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797615453;
	b=v9tFLmEO4y9VDGqaBQ66fh5RclWs2ONMA3BMv3tI+bfvd6PdwDTadllL0+xC0u8GdZDm
	 zZJcMeE5XPqIUv5TXeAygu9s6eCpNDfOEaQwl8Zwt3c/abNSG7t90KMiVXjvCtWQFhMjA
	 rE5GeK4uWT6kpulUPKl6sqsotl+/BR9dzfGJDmmVSwtwl6kiIdCYF/i1bNjq4cMNV38W/
	 uKmzlBStLPLdULGLCQqJpqe8vZn+NpMebo2nAeKy9pRrq2T2TvXOB9evtbH8QdznkcpgE
	 uHtLGsRoj2lvqylONPefKY2pkRrsZXZXlMF8WbcXYeXo0bRtL639LxcDnN9eQIBsGlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615453;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9Xp9AK2YsHR6hCwLjw7guWSkkshXhe6KCIlBt1NnzFA=;
	b=SImuzVixoSq+w+6aVVqALKmGqJcRvcWNB26tfdfAIB1BcF/NobHxTfYfRJdcOH13mfWe
	 VuE/30EUjjA7fQmwzG2uWN0/cmOIxzXU5WIOXjrn0cO/6gP7l+BVL0aPrO/wZLHeamrVq
	 RMamXHpqngHn3KDnvYkzXivrtNh6cjZwLAEkXDDNTrqGkG7F8CL7e0885zt9YGohaDbsB
	 6u7O6yW62dJtcLNbzZYMe5LWtYXJp3jDPj/m47EC0jaHAnf/1qfptGJDqSp3/lRGhSvKw
	 ixCYlmBBZyyL+cVDfjrNveFy19v32Hrr5f1jBSspoednkqIsaK5ZgXfa/ltPhfZ2VRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R3V7Dine;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 845A4606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:37:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R3V7Dine
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60BCD1F000D9;
	Fri, 18 Dec 2026 17:37:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797615453;
	bh=9Xp9AK2YsHR6hCwLjw7guWSkkshXhe6KCIlBt1NnzFA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=R3V7DineVu5P33vF3eNOf3JMuFCfo2W4eDKgXNa4tDVXuQsX2w4CG3AKxMuhhVvuI
	 sBFt2w4LY4UjgxcsKiHf73iwZJi45A4+FMUK6bycRVMNZUyZsbX9q7fuLe0/GRw2aI
	 KAN2AGamTc4S/DjL8x7NxiOF1bUpX25hZqPrtK26V2IqVl7YB7LXcWvyiAP4PeEHmZ
	 BCA2+iifDPQRRTdMIkJMoDsa9A+IzdnaNYtmaWuBtFv00bNoM12z2VHtNABYonNqI7
	 CpIBQIHNKHUG7fNrfMbv0y3Qi+cfZv4G8qL0xFRvYg4AUtTaHYHFBzvuGs1QxcRpVk
	 Aj/XHM+cY7fpA==
Date: Fri, 18 Dec 2026 09:37:33 -0800
From: Kees Cook <kees@kernel.org>
To: Wei-chung Hsu <weihsu@google.com>
Cc: Russell King <linux@armlinux.org.uk>, Oleg Nesterov <oleg@redhat.com>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	arnd@kernel.org
Subject: Re: [PATCH] ARM: ptrace: return -ENOSYS for user-issued syscall(-1)
 when traced
Message-ID: <1797546499.250ce2131ecbbea3@kernel.org>
References: <20261209223459.3959288-1-weihsu@google.com>
 <CAAaw+0XPrRagpm0uHx=Lo5hL9VK6kYpnyt=-3_BDeXvLe5jJDQ@mail.gmail.com>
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
In-Reply-To: <CAAaw+0XPrRagpm0uHx=Lo5hL9VK6kYpnyt=-3_BDeXvLe5jJDQ@mail.gmail.com>

On Thu, Dec 17, 2026 at 02:13:41PM -0800, Wei-chung Hsu wrote:
> Gentle ping on this patch (+Cc Kees and Arnd since they were missed on
> the original send):

Thanks for the Cc! This looks right to me, it's what arm64 does in
el0_svc_common(). And I think it was me who broke this:

Fixes: ad75b51459ae ("ARM: 7579/1: arch/allow a scno of -1 to not cause a SIGILL")

I had an LLM try it on mainline, with an emulated i.MX6 board. Without the
patch, syscall(-1, 42) returns 42, both with a seccomp filter that allows
it and under a tracer that only looks. With the patch, it's -ENOSYS.
Filters that return an errno or kill, and tracers that skip an ordinary
syscall, work as before.

One more change that's maybe worth a line in the commit log: a tracer that
turns a syscall(-1) into a real syscall now has to set r0 itself, since
the first argument is gone. arm64 is like that too, so that's fine with me.

No need to resend for me. You can add the Fixes tag and a Cc: stable when
you put it into the patch tracker.

-Kees

-- 
Kees Cook
