Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796856367;
	b=oANe7ZsjxtSJsmjq0xDaoXCJYh2Y3Zr2lfD6k+pvm1J1Mv8gCrjIsw4GIf/qTRuu0D9+
	 fG35mVw7Ab3H+av9QlZQsMVrGiGI1dmIH/nwqWVMp0VwQDgyEGWaBjlpVDcbtP2+d+pY1
	 RFsfffyaeT6llP+vDhiCP+V1iyc5TCvyjVjTzMGdm4O3NdK8RxeEqs6uOti1DiK9IY6gd
	 41BZUR6C3qCW1pwmIJfMY3USoxnH60GA9xnJQ0QfxrKodCTHmhpaQLZCkhvVbI4d+DogD
	 XrHEzUHfG52DBXxdz2v8K/O6vs/XTLY/Ev15tgbEmgLlrInx5CCSLrB0IP1gnY4t5jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856367;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=beQ0+rXEMehN+1qQuwGmWmdGfy23ybXKpdt0nm2xSXw=;
	b=hs/oiTw8OVI264Xk7zpAA1PvvlCmFPuGm+b+YKTMN9IRkGNlOY4qDuPB0QhnSqOclJcy
	 rRhRTyBqrT6cBft8shN+I2efTocXxTMYxX0jgYJ18/kOGl+hcuyFczONj/31vvPkpla7K
	 JBRSCl9LRAllFkdiLp5lfrRIqZgONjgWFp5sfx9tH69Dpou3QQFOWJ8/w1YOw3z2MOxCr
	 lsCrnzGC/tlpfxutGCAYYzII6gdYtnumEn827xwy5aIOjcp2YJCOc0ZaMdx/K+a+QwWY0
	 oUDyqoPax7k3ZA6TGki+ijcBBMJpDuQJYM1Fmu7NqsvQIqTMJRK5eQycGP41I13HhcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nv6wSzp1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BC14606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 22:46:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nv6wSzp1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A8311F0092B;
	Wed,  9 Dec 2026 22:46:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796856367;
	bh=beQ0+rXEMehN+1qQuwGmWmdGfy23ybXKpdt0nm2xSXw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nv6wSzp1X4Z+z21NYzQE+cs/SanR7bL1DnZmU2BGFs3oAgJyzUGb5ZEO4BL+zsue/
	 r7KediaEJTqm4DfjOQqWIj2zL6QZABP0W17X+VxroyYmHIKWuqMfNQ0A5Gt4EP+beC
	 C399wTa9FN5eDx9eUBgnnG9Tg7cDfXzVtd/Zx/EwwKQSWnqGQwguyY/OcMY07uAqji
	 P12wzlclsaRKPSHLi3Wo7y8r1lqSUW9YVRCSQaFvD3UwtLuahbPEPJQhOXC2rbbN1V
	 nGtD45o+lE8yCFWobWHutokmvUbno+3nC7n9+dLOZYeNLcdpk3gmr+Qd4OOzliDHlx
	 l33fV1hNdmghA==
Date: Wed, 9 Dec 2026 23:46:01 +0100
From: Thorsten Blum <blum@kernel.org>
To: Pengpeng Hou <pengpeng@iscas.ac.cn>
Cc: maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com,
	chleroy@kernel.org, geoff@infradead.org,
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] powerpc/boot: avoid overflowing the bootwrapper printf
 buffer with bootargs
Message-ID: <axnaKV4FVPRtEQ6W@kernel.org>
References: <20260401160312.88459-1-pengpeng@iscas.ac.cn>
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
In-Reply-To: <20260401160312.88459-1-pengpeng@iscas.ac.cn>

Hi Pengpeng,

On Thu, Apr 02, 2026 at 12:03:12AM +0800, Pengpeng Hou wrote:
> The bootwrapper printf path formats strings through a fixed 1024-byte
> scratch buffer in arch/powerpc/boot/stdio.c.
> 
> Both prep_cmdline() in main.c and ps3.c print the full bootargs string
> with a %s conversion even though the command line buffer itself is 2048
> bytes. A long firmware-provided or built-in command line can therefore
> overrun the bootwrapper printf staging buffer while the kernel is still
> starting.
> 
> Print the command line through console_ops.write() in bounded chunks
> instead of passing it to printf() as a single %s argument.
> 
> Signed-off-by: Pengpeng Hou <pengpeng@iscas.ac.cn>
> ---
>  arch/powerpc/boot/main.c | 12 +++++++++++-
>  arch/powerpc/boot/ps3.c  | 12 +++++++++++-
>  2 files changed, 22 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/powerpc/boot/main.c b/arch/powerpc/boot/main.c
> [...]
> @@ -207,7 +217,7 @@ static void prep_cmdline(void *chosen)
>  	if (cmdline[0] == '\0')
>  		getprop(chosen, "bootargs", cmdline, BOOT_COMMAND_LINE_SIZE-1);
>  
> -	printf("\n\rLinux/PowerPC load: %s", cmdline);
> +	print_cmdline("\n\rLinux/PowerPC load: ", "");
>  
>  	/* If possible, edit the command line */
>  	if (console_ops.edit_cmdline && getline_timeout)

The overflow is real, but this is the helper's only caller in main.c and
it passes an empty suffix. I'd write the command line directly to the
console as follows:

-       printf("\n\rLinux/PowerPC load: %s", cmdline);
+       printf("\n\rLinux/PowerPC load: ");
+       if (console_ops.write && cmdline[0])
+               console_ops.write(cmdline, strlen(cmdline));

> diff --git a/arch/powerpc/boot/ps3.c b/arch/powerpc/boot/ps3.c

On PS3, the console write callback is empty, so the printf() calls don't
print anything. I recently sent a patch that removes the dead printf()
calls from the bootwrapper:

https://lore.kernel.org/r/20261105152737.359236-2-blum@kernel.org/

If that lands before yours, you can drop the PS3 hunk.

Thanks,
Thorsten
