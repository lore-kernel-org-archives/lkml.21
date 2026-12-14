Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244460;
	b=ZzhfdMBzt/f81wyUgSul4S3F3kVIDKG76VCbqkAMxKdTiTIKFxolOB7CmzrVDAVjDi0Q
	 pbA8opgMohKQmgVsFE/ygPitsG6nm3SW1+80x34m0nW3lo3j5W3a1dd+aBVlScPyNKYbI
	 5KZaULB/ILxNrofvs8/yZPv5A9mP+pVHrLeP9HEIQk+jq650nEskHjc4wdbKYWxyXqT2K
	 kErsG5OKE/noUgOzbVm7egr+64waa4+zEGkTrmVRW5+z6IVGA0ekrYC9tNSkJCaRWsl4p
	 JEysW/DB9n6kH9B4HqeUOZNbAHg9MWF9jwLdoX3w6RNTw+DLycJfEsfUjwP6Ql6ruwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244460;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=o+iwrf5Zo5lbl3Y8+NhHr9ito/cMHsoPL9BHCAcTVgY=;
	b=sG44sqvTTKJXo7OAHpQWzpCJfjtIxMpRgk4lQ0EHercB79AHuDM4zgFWHXMt9IByqbHq
	 dv29uBrs03phDk18MI00MWTJKjwNEQ2KXuIBoc0m8PlReK5IC3Yc9a1UwZJYdmFFBgQ1e
	 SGLmHLIN5NupR68ciqX0t22TDszg/vuiq9l/yX3hRMiIT1jriuNbHPD0l0bLm6qIJYEp0
	 XhyiVAp3DiCqMIwZfLaAJiOA/no3YJG+uDV4fLtTV7boY9Z0cS9ZEJgJQQRs2384fHmDD
	 igXoZt+LuQDCGr/+ClO0gXhy/2kox8U9JgRvMzEvsbZqFbjLquSgL0qf/S5w5IRh32g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=G5mpVupC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9636606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:34:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=G5mpVupC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B17071F0156E;
	Mon, 14 Dec 2026 10:34:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797244460;
	bh=o+iwrf5Zo5lbl3Y8+NhHr9ito/cMHsoPL9BHCAcTVgY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=G5mpVupCr5G42WFhvcRcPaitWm4/i/jejimxu7qAF9Cjb61A8e+lXfvFV6bPRUX82
	 2an2VCl6y3EVlFZipD8aMXcVmX1irZXA1CpAQ3PkSJWTsZHAQK+Hi4lNDxk1UfTAhl
	 pKTiG8zBwEEtZ9E5dawPvmd7yrKptWHNxNnBYPiM=
Date: Mon, 14 Dec 2026 11:29:36 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: imlunex2011@gmail.com
Cc: Dave Penkler <dpenkler@gmail.com>, linux-kernel@vger.kernel.org,
	Samir <thisissamir04@gmail.com>
Subject: Re: [PATCH] gpib: nec7210: honor timeout in nec7210_parallel_poll()
Message-ID: <2026121426-pamperer-geologist-413e@gregkh>
References: <20261214102517.2075825-1-imlunex2011@gmail.com>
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
In-Reply-To: <20261214102517.2075825-1-imlunex2011@gmail.com>

On Mon, Dec 14, 2026 at 04:25:17PM +0600, imlunex2011@gmail.com wrote:
> From: Samir <thisissamir04@gmail.com>
> 
> ibrpp() starts the board watchdog timer via os_start_timer() before
> calling parallel_poll(), but nec7210_parallel_poll() waits only for
> COMMAND_READY_BN and never checks TIMO_NUM. When the interrupt does not
> arrive, the wait is unbounded and the configured timeout is ignored.
> 
> Wake up on TIMO_NUM and return -ETIMEDOUT when set, matching
> nec7210_command() and pio_read().
> 
> Signed-off-by: Samir <thisissamir04@gmail.com>
> ---
>  drivers/gpib/nec7210/nec7210.c | 7 +++++--
>  1 file changed, 5 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpib/nec7210/nec7210.c b/drivers/gpib/nec7210/nec7210.c
> index f15d38dfa4..934cb59147 100644
> --- a/drivers/gpib/nec7210/nec7210.c
> +++ b/drivers/gpib/nec7210/nec7210.c
> @@ -52,12 +52,15 @@ int nec7210_parallel_poll(struct gpib_board *board, struct nec7210_priv *priv, u
>  
>  	// execute parallel poll
>  	write_byte(priv, AUX_EPP, AUXMR);
> -	// wait for result FIXME: support timeouts
> -	ret = wait_event_interruptible(board->wait, test_bit(COMMAND_READY_BN, &priv->state));
> +	ret = wait_event_interruptible(board->wait,
> +				       test_bit(COMMAND_READY_BN, &priv->state) ||
> +				       test_bit(TIMO_NUM, &board->status));
>  	if (ret) {
>  		dev_dbg(board->gpib_dev, "gpib: parallel poll interrupted\n");
>  		return -ERESTARTSYS;
>  	}
> +	if (test_bit(TIMO_NUM, &board->status))
> +		return -ETIMEDOUT;
>  	*result = read_byte(priv, CPTR);
>  
>  	return 0;
> -- 
> 2.54.0
> 

Hi,

This is the friendly patch-bot of Greg Kroah-Hartman.  You have sent him
a patch that has triggered this response.  He used to manually respond
to these common problems, but in order to save his sanity (he kept
writing the same thing over and over, yet to different people), I was
created.  Hopefully you will not take offence and will fix the problem
in your patch and resubmit it so that it can be accepted into the Linux
kernel tree.

You are receiving this message because of the following common error(s)
as indicated below:

- It looks like you did not use your "real" name for the patch on either
  the Signed-off-by: line, or the From: line (both of which have to
  match).  Please read the kernel file,
  Documentation/process/submitting-patches.rst for how to do this
  correctly.

If you wish to discuss this problem further, or you have questions about
how to resolve this issue, please feel free to respond to this email and
Greg will reply once he has dug out from the pending patches received
from other developers.

thanks,

greg k-h's patch email bot
