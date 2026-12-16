Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428656;
	b=lrE22bbH65D6tmmB6A1uGedtMyirrTryHDJ9HP2EeBzM38zBFfGDm6N24g+297DJpIbH
	 rFv7O5u4keEp6QJzNbbL+lq31V+cXXC8Ej24Vm+BN7oNpxBK6IMtQciNxVWZGoj7e8ocR
	 0MFkuv61e+0+NB+isqFZt8paxIZRri0MjL7NhP2dVHksECOnT/0XfPyetEX7FzKRxwfBQ
	 C4Wk1pSqiWFRHjexDmQl1OQ6GjA9dxwvfSnXLOiP6RGvsBca2jkTYdgz0ghM/7iQmSK6h
	 uTy6232b30/34CKimr6rRxUGWL4nTXzEMnFZqjD5Xs9kyax7cMVhKpdnqHgdF0ZStyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428656;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hnpK/C2ScmanszvRdzDJbKoGA6Jl1mjCevuJXUOCIxY=;
	b=3temWW6BgxYGRwJnYs5hXuBQsd1L/8YBYYv0pm+pWm4N4XQpE494BnuahN3V9NeTg0tv
	 iPF4SiiLVg7Qf0sJKW63TVyPtjmlS2s4XC2yxZrO02StMVJFbrCBYNY2h31uSz2lub7zb
	 qzqeB9fgYMD9N9u3G1g+EJv1627JWKTKa7X26ZTVkgV/DAFqhyfCc7vlvPtjPjY6UjbwU
	 hOYQsLvgWjm2TibGUQL+gvA+4HcNoq0urXvFwMaZ0pf0aY4zeOXteoQ5t3dK+XEn3Bhh5
	 RWTMvs2lIWj/gbj+Maka9uxjkTs7JJKpD7K5ZQ06Ux1xvlD5jLF3LGbNbiwlHfJNMBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=faxOn5ms;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 447DC606A327
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:44:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=faxOn5ms
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 733FD1F0156B;
	Wed, 16 Dec 2026 13:44:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797428656;
	bh=hnpK/C2ScmanszvRdzDJbKoGA6Jl1mjCevuJXUOCIxY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=faxOn5ms+kfAViEk4jf73cChCGQ9/G+BrIdFrZ+stp9YFhwVM9iMjDiyIGvM9pwAE
	 Zhy77reQyND7B59DcjZVtEFXjusRhFAWaDUvSQ9wVC66te6EYtwuMRrWJgqOHNIcSy
	 rC9AmcHHb/yIgsJNK2XTZAhD8bX6hsi5893qHoQg=
Date: Wed, 16 Dec 2026 14:43:49 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Rosen Penev <rosenp@gmail.com>
Cc: linux-kernel@vger.kernel.org
Subject: Re: [PATCH] uio: fsl_elbc_gpcm: make irq variable signed
Message-ID: <2026121640-unblessed-winter-e9b9@gregkh>
References: <20261006174157.44710-1-rosenp@gmail.com>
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
In-Reply-To: <20261006174157.44710-1-rosenp@gmail.com>

On Tue, Oct 06, 2026 at 10:41:57AM -0700, Rosen Penev wrote:
> The conversion to platform_get_irq() missed making irq signed as errors
> are returned as negative integers instead of 0.
> 
> Move variable to keep reverse christmas tree ordering.
> 
> Fixes: c8295feb756f ("uio: fsl_elbc_gpcm: use platform helpers for resource and IRQ")
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/oe-kbuild-all/202610061847.h2hn65y5-lkp@intel.com/
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---
>  drivers/uio/uio_fsl_elbc_gpcm.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/uio/uio_fsl_elbc_gpcm.c b/drivers/uio/uio_fsl_elbc_gpcm.c
> index 08cb150fb12f..73528e8d73f6 100644
> --- a/drivers/uio/uio_fsl_elbc_gpcm.c
> +++ b/drivers/uio/uio_fsl_elbc_gpcm.c
> @@ -303,12 +303,12 @@ static int uio_fsl_elbc_gpcm_probe(struct platform_device *pdev)
>  	char *uio_name = NULL;
>  	struct resource *res;
>  	void __iomem *base;
> -	unsigned int irq;
>  	u32 reg_br_cur;
>  	u32 reg_or_cur;
>  	u32 reg_br_new;
>  	u32 reg_or_new;
>  	int ret;
> +	int irq;
>  
>  	if (!fsl_lbc_ctrl_dev || !fsl_lbc_ctrl_dev->regs)
>  		return -ENODEV;
> -- 
> 2.56.0
> 

Already sent before you:
	https://lore.kernel.org/r/20260904012511.191397-1-diegomancera.dev@gmail.com
