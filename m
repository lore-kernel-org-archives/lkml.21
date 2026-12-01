Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796149004;
	b=Mu4DxM5OqH7Rk7gtn17icJEed3R00lz1olHXN8ntGgcmhtmdU/8e3eNWCnsB97HQzpzg
	 eXDnKe/UeroewpgZyWk6HA4JcXjd5LnzWT69TRBlQJbURwwdM5ybK0lLm/KEhU3TA5ZyP
	 hR9h0DHCN57TTdd0nQb2X62NCAnP1Zde98CV7skKLhS4yBWqe4Knoo90uyFyUdpUkIkJ0
	 mqLz+H9dTKKeABdlml867GerXZ53OKakKJBPk3ii1Sbml4ZeabzxwrIovB2PxRaSNYUpY
	 m+1mdQfiK+GSRe7Qb5w72YWHAy9e5WK3Iw31FcR1EsEVAuHc29ttE8JSm/A0EOuLLMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796149004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=TF2PDbV5OydZzsbyspC7GTB4k6g+4GCD7rDBgBChBeg=;
	b=3KipiI2/vEncmRBpYL4Y+fBGOKbjmkl9/j7LHY5ksMwjUpCEvfeeLCmyb4RSY4S8dCfD
	 lwctdNzaaETxVquZu9Wk9Z86TZqbYTTk4xEAUm/nnj8fPtcPVLBnqaHNhO1Wilmo0EP7S
	 cOzxSuVKBOp+clwHHO7THbUPp6bWHoNUcnzwoAVDqo7/9ZV+nELlt+jhEzdow41/SuOv9
	 Phzaf51RSOfuRvck6EAz+K1PexCRVy2WZnBUSRRh45IzEqrOkfWqZDaNE7u7VIbUbQRxh
	 lc0sjYOPoni4FEsJ0X8xpw3hYfFHj75Y7dX618C+vWmjvkU2rkPCc4+tOV8mZCiu1WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0YHqRcq7;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55BEE606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 18:16:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55BEE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0YHqRcq7
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3863db981d4so16691165eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 10:16:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796149003; x=1796753803; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TF2PDbV5OydZzsbyspC7GTB4k6g+4GCD7rDBgBChBeg=;
        b=0YHqRcq70ldmX3PaN77EbkguD7B69NBBD8hrFKxrl6MLfH1TBcY8XVz1fCzqADwkxO
         aAaPlxQBTi3C/PQwjJvMsiQDsORBXihIz+FUN/NJwC1/es+YDjBtMq3cZaBvmYWDtuiz
         Kev1CfZizAPkC0QtCHdZdbo4Rq+nlkxrCgUEVkd5ir52oG+/D0k+s0Q/Xj8JiI6OOwxg
         67ww1Kc7IafLgMcEoQ0yHjE5bWusKtQhsZ29NSSSWXdF0HlYk6SJaV4aTjTZDfbMTsVX
         OHs9JuF34DRwdjDtyK1Xc1O3w/DuIrFPeZ8K45Uf48SkuZjYpM4k6rICijXAkR4aoA2L
         rHcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796149003; x=1796753803;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TF2PDbV5OydZzsbyspC7GTB4k6g+4GCD7rDBgBChBeg=;
        b=VTHJmpTU2IgzeTW9lK0wBEa0cpl53LglXMoJChmH0pFYfo6PLim5L5hbq1Z7bJWuQp
         /zfHBg1gHrkrXMPyQwZrg7vGOLJr8EixysUj/FF/IrWly9i0U+KBV5CEmEQYGzgv1oGt
         C/pbwNGssUDXR97rP7Dgh5XRL+f39/pu+KITstuuO6Xj6RbyY8Asxjcm29uMtqibJnCV
         ecup9pMoGQXSQNAU0i4QLOosKOnwZrIX8Cge0sBDJa1gIRgQRFqMnUd84k16nHhx08Dj
         ysYRtawgL5JvypX4oFiwY7hHQXYPvg31wmk2OZzWOmKyo1k8PJncny2mNZ9nArD/YuZI
         W/UQ==
X-Forwarded-Encrypted: i=1; AL+hErHN5CwpK/1+afAAB7KrVe175sS8ECanTaYRZLI1U+1/SZaodIDIH67VBF70N8am7zhdAVe/uH+GnGTqEYs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ipsCQv/ahVchCWaDgipfdwYKjO8Xhi+mOt+KlggMOyfHsylCs
	Vs/Uw7Y4V96jPAzTVpQUIqMIPZgIdPRViQPtGLrWBJvk8ZjIyfNsOjrL
X-Gm-Gg: AZFdTZdxxC4rN4Hkz1WQS8rAxU/bEi1YA2QSPsEFyByxjVoOrgPkcbFX8lw/Pxwwy8t
	Ch6uxGqjTfFB5tFBGpV49aFmLp+irYazYgBudD3Ma8LqVO+zoukkh9VNXycHhnfLKFfAZtzYmNQ
	09gRy1tids/PgHLb8EWO5h4QKPx3sqSzRzqBAghK46N8HEjAkojC3KZvxpWp/uOC0Y2ClecXnvJ
	ybyUe7E1CnMdoFTvtrW3K9icw/fd05arOaAP+YSW6zycpUgYnco9ol4N0lFVerDEOqh7UU4xmP2
	YQgmYmS2THpdVR6K7x7MbkzkTS7Omd7fN1wKqE3Qw3F0cyo1fAjsKuSUoethqV/KgG0x4kXxvZ9
	h4UChxJvuWjsUyFYZLhGtBESMyyrnM1L2BTdcmJ4knOhjpEKcrauSBTLD4Ge6ljC7cyTLNvPdnT
	woJ2Wwn+p7nXyFf8b8eZbyeodpzT6s1gJaUN0AClmGxQSCo9LBuVVRjIN+jFSoocLyu09BeLZnE
	078XQ3UJxhWT1lYYhRIj4kduxMpmORZlW9BjSdNxZHeqI37HoBud4AXKdZpAjyqNt8VOKdu0/cY
	it7BWa3HvjCFlytw7yvD8+NjqNOo2iZjL+tIbWIseuP0Gm2Gzw90eITC3fN7oswFegyNZ4sir5L
	UUdUOerNKrKpJZjvUzvrd2A==
X-Received: by 2002:a05:7301:2222:b0:384:2662:a7fe with SMTP id 5a478bee46e88-3856c9a1180mr33575879eec.1.1796149003236;
        Tue, 01 Dec 2026 10:16:43 -0800 (PST)
Received: from li-1a3e774c-28e4-11b2-a85c-acc9f2883e29.ibm.com ([122.161.48.149])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e99fdsm127866659eec.5.2026.12.01.10.16.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 10:16:42 -0800 (PST)
Date: Tue, 1 Dec 2026 23:46:35 +0530
From: Mukesh Kumar Chaurasiya <mkchauras@gmail.com>
To: Renzo Davoli <renzo@cs.unibo.it>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
	Christophe Leroy <chleroy@kernel.org>, Ritesh Harjani <ritesh.list@gmail.com>, 
	Michal =?utf-8?B?U3VjaMOhbmVr?= <msuchanek@suse.de>, Shrikanth Hegde <sshegde@linux.ibm.com>, 
	Thomas Gleixner <tglx@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
	"Dmitry V . Levin" <ldv@strace.io>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	Andrew Morton <akpm@linux-foundation.org>, linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH v3 2/2] powerpc/syscall: Return the preset value of
 skipped syscalls
Message-ID: <aw8O86C11mccjcn9@li-1a3e774c-28e4-11b2-a85c-acc9f2883e29.ibm.com>
References: <20261030084926.1068384-1-renzo@cs.unibo.it>
 <20261030084926.1068384-3-renzo@cs.unibo.it>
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
In-Reply-To: <20261030084926.1068384-3-renzo@cs.unibo.it>

On Fri, Oct 30, 2026 at 09:49:25AM +0100, Renzo Davoli wrote:
> When ptrace or seccomp skip a system call, r3 (and CR0.SO for "sc")
> already hold its return value, set either through
> syscall_set_return_value() or directly by a tracer, e.g. with
> PTRACE_POKEUSER at a PTRACE_EVENT_SECCOMP stop.
> 
> Since commit 05c033db7e9a ("entry, treewide: Make
> syscall_enter_from_user_mode[_work]() indicate syscall execution"),
> system_call_exception() returns syscall_get_error() for a skipped system
> call.  syscall_get_error() is 0 for any non-error value, so a success
> value is replaced with 0: the value set by a tracer, or the val of a
> SECCOMP_RET_USER_NOTIF response.  Among others, the seccomp_bpf
> user_notification_* and TRACE_syscall.seccomp.syscall_faked selftests
> fail.
> 
> Return the error from syscall_get_error() if there is one, and the value
> in r3 otherwise.  The error path is unchanged, and a success value is
> returned as it was before the conversion to GENERIC_ENTRY, when
> system_call_exception() returned regs->gpr[3] for a skipped system call.
> 
> Fixes: 05c033db7e9a ("entry, treewide: Make syscall_enter_from_user_mode[_work]() indicate syscall execution")
> Cc: stable@vger.kernel.org # v7.3
> Suggested-by: Mukesh Kumar Chaurasiya (IBM) <mkchauras@gmail.com>
> Assisted-by: claude-opus-5-5
> Signed-off-by: Renzo Davoli <renzo@cs.unibo.it>
> ---
>  arch/powerpc/kernel/syscall.c | 9 ++++++++-
>  1 file changed, 8 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/powerpc/kernel/syscall.c b/arch/powerpc/kernel/syscall.c
> index f7412556a9e8..7b35b895b70c 100644
> --- a/arch/powerpc/kernel/syscall.c
> +++ b/arch/powerpc/kernel/syscall.c
> @@ -19,7 +19,14 @@ notrace long system_call_exception(struct pt_regs *regs, unsigned long r0)
>  	syscall_fn f;
>  
>  	if (unlikely(!syscall_enter_from_user_mode_randomize_stack(regs, &r0))) {
> -		return syscall_get_error(current, regs);
> +		/*
> +		 * The syscall was skipped by seccomp or ptrace. r3 (and CR0.SO
> +		 * for "sc") already hold the return value, set either through
> +		 * syscall_set_return_value() or directly by the tracer. Hand
> +		 * it back in the form syscall_exit_prepare() expects: -errno
> +		 * on failure, else the value in r3.
> +		 */
> +		return syscall_get_error(current, regs) ?: regs->gpr[3];
>  	}
>  
>  	if (unlikely(r0 >= NR_syscalls)) {
> -- 
> 2.55.0
> 

Reviewed-by: Mukesh Kumar Chaurasiya (IBM) <mkchauras@gmail.com>
