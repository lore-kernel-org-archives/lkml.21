Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859435;
	b=hn7Ynm/dMi27XjKdqVmyWpFauXJHPRfa/gcq7805rYakK9qjs7ZbZc0DFGTuKWLS0PTc
	 kxnq0olavIxDjkMMrMeHU3bwVQgJt9Rb1ZNttjij+tzbLKrE1uM7iUL+tgPPs4PwAtpmN
	 NPa+FCb1ABHqLqwhpDWPxkSco7rPnM2tVCxAMRweBY4ggCxTw7IumhGw12fFZ8KuyfkJG
	 p0tfpxgWnNT12/1StcyjS4xtwDV6H71gcCtFdp956bgbkRLIcqsgWiWHvu4HHsxoTdhz/
	 fwQX8qVOKDckJpUJC8QrSnMKZTYNPyEM2oLPlJLfflHEe7AzRcPpC8OnA5J61eqs9+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859435;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=yUBGOwOa6bDjMfw4brobN5VY5ZDajoL2aGX5MYB3xpw=;
	b=TCFbzv0r0feC65WesOmLuqkTPHn/xrmlngYOQLtfNYotNFe2QGh0UxWsDplZnmNwjhCL
	 upOSlAkNQZqkFMjiEhNwZB0IzCTv7xuXdc7Nb9HAor3S4B51f7nis1nv7FamcgK+I5okm
	 dhnyUUpnqe/QyBabMnj5JXROzl5n0RsPrdmUvZpzxzRlltWvxrIN8GA4OAOILb4bXCB1M
	 TNETxxHWOnR7814EyFkFiPNSZnWJ7oaRFdi6cCBxeWh7HrCcRIZ/hSjAa5mReEDng9wow
	 SyoXAXaHRAFszJDBiW1mOhGSZVC6KGZLsq84P1swHx+5TtrJjXFIPqOI0R53++WhIZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FK4CuViw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3686606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:23:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FK4CuViw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBBFF1F000D9;
	Mon, 21 Dec 2026 13:23:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859435;
	bh=yUBGOwOa6bDjMfw4brobN5VY5ZDajoL2aGX5MYB3xpw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=FK4CuViwN9JnfLdE+WIcLNhfBPOin6TM7akrGzd6jR+8Qn6WyNq/HsUIpNCxAwj0Q
	 hB5HF0MAyFxWcHlH6Nq6oFseqHt9tZuRFSABKmylyLSIMXHEXd+9OMbRP5uRh/4KTu
	 q0jG2mEHzA5gcnLxNHxOM0NWTuj44Vsfj2lChpeIDXR5zDe6SR+caPh6ZDjZLgxfZx
	 LsGV2yy6mIvPdYItP5Ajst/BytpR7TqqIO3qngzcmvfkD0b8tJJ2JppMlte1Z5hnrF
	 +nAvgc46TtUsBOXIvrpzArFtjIohrEeXM+mX/WwUrEYmZbtY3gVEmMbO1Wm1Q1ERBv
	 +F3qqadfqKVkA==
Message-ID: <f67fb7ce-ee17-4b9a-b02e-f7c751219bcc@kernel.org>
Date: Mon, 21 Dec 2026 14:23:41 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] powerpc/code-patching: add "memory" clobber to cache-sync
 asm
To: wangyang <wangyang25@otcaix.iscas.ac.cn>,
 Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin
 <npiggin@gmail.com>, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
References: <179784542787.438758.5085458909128796548@otcaix.iscas.ac.cn>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <179784542787.438758.5085458909128796548@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



Le 21/12/2026 à 10:30, wangyang a écrit :
> __patch_mem() emits "dcbst; sync; icbi; sync; isync" without a "memory"
> clobber (unlike mb() on the error path right below it). Add "memory" and
> explicit volatile so the compiler cannot reorder surrounding memory
> operations across the instruction-cache synchronization sequence.
> 
> Not build- or runtime-tested on PowerPC hardware (verified patch context
> against current mainline).

Have a look at:
- 
https://patchwork.ozlabs.org/project/linuxppc-dev/patch/48284701fe497bb4f5bede5c55bbce9d70309562.camel@kernel.crashing.org/
- https://github.com/linuxppc/issues/issues/480

> 
> Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
> ---
> diff --git a/arch/powerpc/lib/code-patching.c b/arch/powerpc/lib/code-patching.c
> --- a/arch/powerpc/lib/code-patching.c
> +++ b/arch/powerpc/lib/code-patching.c
> @@ -31,8 +31,8 @@
>                  __put_kernel_nofault(patch_addr, &val, u64, failed);
>          }
> 
> -       asm ("dcbst 0, %0; sync; icbi 0,%1; sync; isync" :: "r" (patch_addr),
> -                                                           "r" (exec_addr));
> +       asm volatile ("dcbst 0, %0; sync; icbi 0,%1; sync; isync"
> +                     :: "r" (patch_addr), "r" (exec_addr) : "memory");

The memory clobber is valid, the 'volatile' is not needed, see previous 
discussion through the above links.

> 
>          return 0;
> 
> 

