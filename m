Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.65.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605514;
	b=xVidaTIHDRv85LePlnTUvLBbjzX8Rks6himPPsKaxMKRQ3shlsr89KipdwSi2f/MZkwX
	 EFO/P0TZIHjolJAD5N4aNeRHlCeicg8zbb6r2LSpi3izMf++tJWxdE6bWDZUSwUynXF+7
	 pzwx49Y5snlb8M2pQBWX4YULmo550IYmz41Dv3p0YV21+md/0CKZt3DCT4j7o9yVR0duX
	 YbjX0wTMEljnwdpTmPMGAsqfqqGfJju4jXOYK2okO7CgB5XQ7fj2knDPppG4VgOQKMGRe
	 3mbNC5ABgydvLMa4lhrslC/E+DnfeMsQz9h93uENoP61+DUUkaLOhH7o4sEdnH5HsOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605514;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=BHv6M8su8a1dW28rHgBrt6mimCquS9E5eRSk2Psxgds=;
	b=Dr69helgkIbN7dLu8IRvqqZzm6RWgMt+96tlSBZYxnuHBSedAcKKn8CONaqYhkz8Euv/
	 do5nT003g/i0B7yHq6X6RzMwNQJ4LEyrQXwEJXmIuukpdprvH3DyAwYaImNFMxbUTQyL4
	 E8NBlGGt/rmgyhlXyMV3RCTG0/zk5b9mg3YSDQCAlNLQdZpff+igiSuZTCvXTSMTMvwLH
	 /WUZkb2PeEFgReeRWZJy4lQ3Ka5j7QUhASYVJzijfeV6r9YPUH3rQwG8j5AHRL/0hiHVT
	 PYD1SIljTOBZRC+VaJ0FkHPYuNQ4Ky76ejX5cIx86r+U1uYAYPKn+cJL2NCTZWmPwfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens-energy.com;
	spf=pass smtp.mailfrom=errorhandling.siemens-energy.com;
	dkim=pass header.d=flowmailer.net header.i=@flowmailer.net header.a=rsa-sha256 header.s=s1 header.b="ClXPYJ/H";
	dkim=pass header.d=siemens-energy.com header.i=schuster.simon@siemens-energy.com header.a=rsa-sha256 header.s=fm4 header.b=gWQfuvyP;
	arc=none smtp.remote-ip=185.136.65.129
Received: from mta-65-129.flowmailer.net (mta-65-129.flowmailer.net [185.136.65.129])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28101606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:51:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28101606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens-energy.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=errorhandling.siemens-energy.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=flowmailer.net header.i=@flowmailer.net header.a=rsa-sha256 header.s=s1 header.b=ClXPYJ/H;
	dkim=pass (2048-bit key, unprotected) header.d=siemens-energy.com header.i=schuster.simon@siemens-energy.com header.a=rsa-sha256 header.s=fm4 header.b=gWQfuvyP
Received: by mta-65-129.flowmailer.net with ESMTPSA id 2026121814514403e8034a300019fdd5
        for <linux-kernel@vger.kernel.org>;
        Fri, 18 Dec 2026 15:51:44 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=s1;
 d=flowmailer.net;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=BHv6M8su8a1dW28rHgBrt6mimCquS9E5eRSk2Psxgds=;
 b=ClXPYJ/Hm6/z6vZuX81o5+TJbfamgzNTepNxMLhHy+SJ54Zx9e2dD5UxpA5Peumtizu8Ct
 y6ZU0dek8y5EwwX/U24gHEhnkNDoWGu+uMhbDMpdIk/cT/+KYAzCHLU45CZmjF8yqi2BC6WC
 vMNdtJgR6faXD5MZWPW/XwI/8A4kw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm4;
 d=siemens-energy.com; i=schuster.simon@siemens-energy.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=BHv6M8su8a1dW28rHgBrt6mimCquS9E5eRSk2Psxgds=;
 b=gWQfuvyPRIS/m9AZgKOZHC/yvnfL4vwFX8j6fPekGo+M3nK7vzw7W5bEsjZi35Vqb/aZYH
 d89q1AdDs09aYZRSYWJzuIVvyYJGT4X1xc29wZt9VkA0pmOulKrKBl19uFV+3wgfR3TJohvP
 VCEIsLPnualWPDIGifaKsUB1yiZwBY0R1Qw7+nX8h3P2ueEgXfMBWdIAgwroCbYIK6OHafAo
 /h4TqA/DVWcYQVXOTmXqgrpxgywYhk1NiUeT/q6DdqoOgh0Q4CmkJKWsXMqbuEO3BJ7ibFWx
 cKR0rzxWfiGa3FSaa7FE+3cQBKYQYbBysePNEyKPImbqep2whLSYzvIw==;
Date: Fri, 18 Dec 2026 15:51:43 +0100
From: Simon Schuster <schuster.simon@siemens-energy.com>
To: Tobias Klauser <tklauser@distanz.ch>
Cc: Dinh Nguyen <dinguyen@kernel.org>, Ley Foon Tan <lftan@altera.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next] nios2: fix stack bounds check in __get_wchan()
Message-ID: <20261218145143.jb5lb3mz7ow3mx4x@dev-vm-schuster>
References: <20261217110542.17406-1-tklauser@distanz.ch>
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
In-Reply-To: <20261217110542.17406-1-tklauser@distanz.ch>

Hello Tobias,

thank you for the patch, nice to see some further activity on nios2!

The patch looks good to me and makes perfect sense for now (as we
currently depend on CONFIG_THREAD_INFO_IN_TASK=n), so your analysis of
the split stack layout seems sound.

However, I was wondering a bit: did it work reliably for you?
The way stack-unwinding is implemented indicates that it expects a fixed
stack layout including framepointers; and indeed, some cursory testing
indicates that its not reliable:

# sleep 1000 &
# PID=$!
# cat /proc/$PID/wchan
0

So I guess, we require FRAME_POINTERS for this to work (and indeed it
works if I add them, i.e. I get the expected hrtimer_nanosleep as
output)? I see no real problem in doing so, but maybe we should make
this explicit?

diff --git i/arch/nios2/Kconfig w/arch/nios2/Kconfig
index 9c0e6eaeb005c..b4d14cf1799f7 100644
--- i/arch/nios2/Kconfig
+++ w/arch/nios2/Kconfig
@@ -1,6 +1,7 @@
 # SPDX-License-Identifier: GPL-2.0
 config NIOS2
        def_bool y
+       select ARCH_WANT_FRAME_POINTERS
        select ARCH_32BIT_OFF_T
        select ARCH_HAS_CPU_CACHE_ALIASING
        select ARCH_HAS_DMA_PREP_COHERENT


Otherwise:

Reviewed-by: Simon Schuster <schuster.simon@siemens-energy.com>

@Dinh: What do you think? If you have no objections either, would you be
ok with maybe taking the patch via your tree? I've (yet) to complete
keysigning...

Thanks and best regards,
Simon

On Thu, Dec 17, 2026 at 12:05:42PM +0100, Tobias Klauser wrote:
> __get_wchan() walks frame pointers on the task's kernel stack, but derives
> the bounds from p. Since task_struct and the kernel stack are separately
> allocated on nios2, the check typically rejects valid frame pointers and
> /proc/<pid>/wchan reports no wait channel.
> 
> Use task_stack_page(p) as the stack base and thread_info size as the
> lower bound.
> 
> Fixes: 71995e4d004f ("nios2: Process management")
> Signed-off-by: Tobias Klauser <tklauser@distanz.ch>
> ---
>  arch/nios2/kernel/process.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/nios2/kernel/process.c b/arch/nios2/kernel/process.c
> index 151404139085..c2a48a7f8d4f 100644
> --- a/arch/nios2/kernel/process.c
> +++ b/arch/nios2/kernel/process.c
> @@ -224,10 +224,10 @@ unsigned long __get_wchan(struct task_struct *p)
>  	unsigned long stack_page;
>  	int count = 0;
>  
> -	stack_page = (unsigned long)p;
> +	stack_page = (unsigned long)task_stack_page(p);
>  	fp = ((struct switch_stack *)p->thread.ksp)->fp;	/* ;dgt2 */
>  	do {
> -		if (fp < stack_page+sizeof(struct task_struct) ||
> +		if (fp < stack_page+sizeof(struct thread_info) ||
>  			fp >= 8184+stack_page)	/* ;dgt2;tmp */
>  			return 0;
>  		pc = ((unsigned long *)fp)[1];
> -- 
> 2.56.1
> 
