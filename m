Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600805;
	b=O30YATtWtudbg8qIl3KtcqhOFkM8XnrivIzVH3AXGMUngDf1lPmuEuMyfGDpLRkPx/2j
	 Ofb/JQiCkKdHFlfNSuJ4S8DrRjsJ9zfxNg0qaViVEgcYihONLyipzow20DTQVBBlXt5DA
	 govEqzv0DBcdIXOguSbPL8XuRMCP7Z6jcSe7ZIfSApkwTrwndJT5f48HViZyVQZmI2gWx
	 nVxVSg/zzVVrtsAvCGKy7R1EH/YFE3eFWKSkyH966ByBduwn/WFXzGrZ7KXaAP2bYAZ+i
	 8ddrXbxWde1GtM2AKaV93Y6CcQJuO46ZXGEg3PhipFeRjZq+XD6xuWVbUK9DZXqx5AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600805;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=tyemowXCV+XiPj0h4ryQ0+/qP4nav+P7HbLGMXUMLho=;
	b=efQK2RKcRA6IaHq9aDgJwUdWlBsV+ZvnuNNDgy/3i1DbD8QsD33DRY0dEAqyCJ5kClC/
	 NN+w1D5f4lW+niQEokM+LW6x7vBJPFexot5di9nBP11JMvrUmo2AVHiErzqmgSaeB6Pf0
	 VgFBsK0CvfoiX6EbG8zaHTuHG/7Hx5mwabofzJavTKUOneD/k+hnAf/tXB/KqztyDTdAC
	 5jH9Lf/Hyw9pREqkUKvObIcpdAtgKseQDIwPi05QYf+UHkwwnzyVfwWKUjk+Z3JwFNspH
	 C5sVg/awwo1Qs8bOj+Z3l3/QVW//G9EP7yA8c4h/crpe3pBgVPViX3hGe3Y6+IiEHmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="e6bB/H5l";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0102606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:33:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e6bB/H5l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA95B1F000DB;
	Fri, 18 Dec 2026 13:33:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797600805;
	bh=tyemowXCV+XiPj0h4ryQ0+/qP4nav+P7HbLGMXUMLho=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=e6bB/H5ltHGLvFaTbOQEAhpT5J/JwjBnQS2AXDCmpmsnR/c2qJZtR6h8rav6LK9rl
	 kSPDU/qObYqgsm5ijcg99TLfnLuGcGewS79+od31qnV8YTBEfs2EdnVBShGNr01JK0
	 nrRG2Bw5tLMToKG0vMGcbmxC+U0f/h1kpIJ1VZburi3fOWQdhNdZx0G0/I9TbSJfrh
	 9s0TLWrCCH8wjCGERZ+FPXFRMcN+eEwH2k/IZWAO7OO6MGwebxOM7npkOQKal14EFI
	 1tJjpPeAxEEvlT1WyvXOwArOXQfSFtzWCKn1xoeSFIBk2UQeOhfdqvaAKouWM5MqjF
	 F3K6JeGjYM1Bw==
Date: Fri, 18 Dec 2026 14:33:22 +0100
From: Frederic Weisbecker <frederic@kernel.org>
To: Zhengchuan Liang <zcliangcn@gmail.com>
Cc: Anna-Maria Behnsen <anna-maria@linutronix.de>,
	Thomas Gleixner <tglx@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	Cyrill Gorcunov <gorcunov@gmail.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] posix-timers: avoid hashing signal_struct addresses
Message-ID: <ayU2IhqSu9VqV2Nk@pavilion.home>
References: <20261213055323.1118952-1-zcliangcn@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261213055323.1118952-1-zcliangcn@gmail.com>

Le Sat, Dec 12, 2026 at 09:53:23PM -0800, Zhengchuan Liang a écrit :
> The POSIX timer table uses a signal_struct address and timer ID to choose
> a hash bucket. PR_TIMER_CREATE_RESTORE_IDS allows an unprivileged process
> to choose exact timer IDs. By creating timers and timing lookups, a process
> can determine which IDs use the same bucket. Because the hash function is
> known, this leaks the signal_struct address and exposes part of the kernel
> heap layout. That information can remain useful after the process exits if
> the same memory is reused for other kernel objects.
> 
> Lukas Maar, Jonas Juffinger, Thomas Steinbauer, Daniel Gruss, and Stefan
> Mangard described the POSIX timer hash timing behavior in KernelSnitch at
> NDSS 2025. Exact-ID support added later makes address recovery practical.
> 
> Use the thread group's pidfs inode identity in place of the address. It is
> public, stable, and globally unique while the struct pid is live. Reduce it
> to a 32-bit seed with hash_64(), then use that seed to hash the timer ID.
> This retains different bucket layouts between processes without putting a
> kernel address in the hash or adding state to signal_struct.
> 
> Link: https://www.ndss-symposium.org/ndss-paper/kernelsnitch-side-channel-attacks-on-kernel-data-structures/
> Fixes: ec2d0c04624b ("posix-timers: Provide a mechanism to allocate a given timer ID")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zhengchuan Liang <zcliangcn@gmail.com>
> ---
>  kernel/time/posix-timers.c | 11 +++++++----
>  1 file changed, 7 insertions(+), 4 deletions(-)
> 
> diff --git a/kernel/time/posix-timers.c b/kernel/time/posix-timers.c
> index 5eabec168c66..2d01d6c0e8dd 100644
> --- a/kernel/time/posix-timers.c
> +++ b/kernel/time/posix-timers.c
> @@ -11,6 +11,7 @@
>   */
>  #include <linux/compat.h>
>  #include <linux/compiler.h>
> +#include <linux/hash.h>
>  #include <linux/init.h>
>  #include <linux/jhash.h>
>  #include <linux/interrupt.h>
> @@ -32,9 +33,9 @@
>  
>  /*
>   * Timers are managed in a hash table for lockless lookup. The hash key is
> - * constructed from current::signal and the timer ID and the timer is
> - * matched against current::signal and the timer ID when walking the hash
> - * bucket list.
> + * constructed from the thread group's pidfs inode number and the timer ID,
> + * and the timer is matched against current::signal and the timer ID when
> + * walking the hash bucket list.
>   *
>   * This allows checkpoint/restore to reconstruct the exact timer IDs for
>   * a process.
> @@ -83,7 +84,9 @@ DEFINE_CLASS_IS_COND_GUARD(lock_timer);
>  
>  static struct timer_hash_bucket *hash_bucket(struct signal_struct *sig, unsigned int nr)
>  {
> -	return &timer_buckets[jhash2((u32 *)&sig, sizeof(sig) / sizeof(u32), nr) & timer_hashmask];
> +	const u32 seed = hash_64(sig->pids[PIDTYPE_TGID]->ino, 32);

Can you add a comment to justify the use of sig->pids[PIDTYPE_TGID]->ino ? Ie:
because it's public information.

Other than that:

Reviewed-by: Frederic Weisbecker <frederic@kernel.org>

-- 
Frederic Weisbecker
SUSE Labs
