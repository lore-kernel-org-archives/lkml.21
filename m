Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575653;
	b=sQk9COYgzfM11ERgRX5bokrsTGPSLqCVFh1GcGZ73fE1guPH0kyELVahE7oajpuFk6+E
	 FTDV18cmz4oh/owyH9SujmReLmbN5ox8QV3uYYSNqA/LejzJEYk9OtmjTHKY7lBwo6zhI
	 IfFqgeWiOs4n7/vvHTkUDq15qKergpki4hbJDLF9vpEL9FiFO7Wy+XkOl3ornIcUPRTzc
	 6JBcrpnfT95NyRvIKRIKRrqJC6N7Malo6BziIxlr2GZAfn8tLZ8koNSSjNPZhpjkFP8m6
	 dT5U6XwaG0gihYitF3pRJxcFMj94jpUy7sLoA+awUORUBMCbXfVqY7XbEqgWfw4Yqlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=RfH51KAQhsFW40nrbJdCCkojccDf1Fbo1L02XGq65EU=;
	b=tewRe5XoCOockVQ6c1amEGAiUrepXwiKfyx192fSCdnN7wCzf89xPwxlWkIJCbhU7gKb
	 bXUJGGpx5OpwT3aYaZgG2gBXTgzM6zdcLopE+EqSSTV7cBMV98KXkuell1pVI0nAwq//6
	 ljFim1Hq518uvkFHtfGcTZpuqVjj5/Is26b887ECC+A+L1zRaR8A8nrlupiW3cDoNTnmH
	 Ehr+VN1lzZeJ0gINSfLIr/plRo4fa0CsX4fBShq6uY7fqH6GXRrNGAUAUyxSZZP3GCQsr
	 UckR1KqePUAW0Lncb6uuHqImvjw/B0KQLL7BwRkZ4Xt76uV3FPbeykSYRx3qJ/ApVIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kmlv+CK1;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67780606A334
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:47:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67780606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kmlv+CK1
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e07f81c279so450316b3a.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:47:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575653; x=1797180453; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RfH51KAQhsFW40nrbJdCCkojccDf1Fbo1L02XGq65EU=;
        b=Kmlv+CK1f4jnmg0upJLRXagiwYX+VgxP/bdYciPRCulpbYQPrykEGWb8dhN/8G2gRe
         OVxRJ5PM4OkbgxVnGp0Q46N4dR+pIqitdqRu6SfqRobqCbeVNWHVF46GFDR3lRSLHWmc
         qpZ+03FXSDUm6rLMamts/iBilZaP/wiRG8kqieyKoeLWERRpn8atEC/QJyzqrgMe1ZSE
         OiPt+3aBTXSN292oF2AUE44ldKIgs2j+9TlpHoZS798kpEx30jP7ysP4PVLJrvA1coud
         NrrNyNQXiJXSqj5d2md5uNHs+zb7PA0BbbydprHGZ/vzX7v+msFHzKSWxl3hsMkFnug+
         OFfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575653; x=1797180453;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RfH51KAQhsFW40nrbJdCCkojccDf1Fbo1L02XGq65EU=;
        b=wWA4DiQoZDk2YpNZKYxFkAK8Q2V7LxBczcnFeLlHnwMSBb72KY9zmGIQSuYXK1FmDV
         AzAGZj9jBXEo1jLMck+nKQljez4w3FWsApq1E2UOSVDo/MzlR1lwFpMfkXOfummuStGz
         UXtdibIiNWTyrFCKXmjrEdp4+7B0cz2Rn+I6pwTXEKpBCpQ5NFf7svi9ykvvQ/y2dEOX
         kvlp9sdgrlcZes1wnyTZ6hSmAgOsagE+LdaWgq7Cyxa1pmd4VyUMGzxlr0mb0YF2AGjQ
         GIBcClRazTUqnHCvOpR4Aj2D4C4L9Vmj08ghX7jjw+dv8x+NK7/4AvHeBqiVuE4psrsm
         B0eQ==
X-Forwarded-Encrypted: i=1; AL+hErFJSQbTHM7pwnlGqMFb83zUuAHUlnD68lmgLHyH9tFO7uiQoQFH979QJaCrFnozsYRJyEwCYBqM3ONEtws=@vger.kernel.org
X-Gm-Message-State: AB4q+uF72OGROPb0GsgFJ5uiQ5oP8N2f5wHOFRYt78mC70s0N2K059RG
	sfsEUpkIcSt9VbJXcZSmawhMKdknkt0oWUdFz6ZtHQvY4vKEzbVIvtBUcRgPgw==
X-Gm-Gg: AZFdTZdjlLH1pZHqC+GcjAtUqlMG00ebOprr6FkM+tllYqY9zAP4wnYpa/Ssf4XFmav
	OJiHtLoTUGWjUt0jYfx1Mmr1Ou69qQ9z8NktF1k5D0cXnCK6PkkjrgQHxgJm6WTCeVfOqi71Z1v
	g6t1UvU6D8itHmXuMhvrw1326UNKspZ3wQfhlap7btFvvtYmUEu++2qJ4DApyRJJD5uBKZldfRO
	SnHjjOvqofi7FFwowVYfNnL13Q37uyT6+cebFc931BRfpc0iOdlIbcuh5nsa01/JMrmPbQaN76q
	Am/IK+c5umVtgxn79L7xwMsJUGpBtPeuJQCeh0HWnbURNGmcRlZ8+8rFqek1T0z4o0Qqy5Zwlhs
	sfb5yLPJwmFM1UkP9nU1jlBJbjGywJy6s305Q9F3dauyN9AF8skEqjk+yATZ5G//7ve2rMvrV0d
	SXU4Wh985EBM8IZ7ovbutGAiS9ruMh0dcxWscETAkJUTNUbxLr6B6fNCPBJMWs6+BK4RjBx4GWN
	Q8WrmMeKj240jFbI/35dtg4qfEuFDyaPXf+f+I3ENwC3M4l6YrgsqSgzefp7STszk6binCJaCwZ
	o8ZXCKS8rT3VqtIGYBERImUFDxyFB8y/
X-Received: by 2002:a17:90b:5868:b0:3b5:2cc8:23a0 with SMTP id 98e67ed59e1d1-3b5e069471dmr7851511a91.41.1796575652679;
        Sun, 06 Dec 2026 08:47:32 -0800 (PST)
Received: from skinsburskii ([76.135.114.51])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6166ab02esm4598217a91.2.2026.12.06.08.47.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:47:31 -0800 (PST)
Date: Sun, 6 Dec 2026 08:47:27 -0800
From: Stanislav Kinsburskii <skinsburskii@gmail.com>
To: Miklos Szeredi <miklos@szeredi.hu>
Cc: fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
	Robet Byrnes <byrnes@wildpumpkin.net>
Subject: Re: [PATCH] fuse: Cache unsupported ioctl requests
Message-ID: <axWRn90ZveqkpYRL@skinsburskii>
References: <20260914-fuse-cache-no-ioctl-v1-1-70a05053ef0f@gmail.com>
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
In-Reply-To: <20260914-fuse-cache-no-ioctl-v1-1-70a05053ef0f@gmail.com>

On Mon, Sep 14, 2026 at 11:36:48AM -0700, Stanislav Kinsburskii wrote:
> A server that does not implement FUSE_IOCTL returns -ENOSYS for each
> request. Cache this response on the connection and return -ENOTTY for
> subsequent ioctl requests without contacting the server.
> 
> Only cache request-level -ENOSYS. Errors in fuse_ioctl_out.result apply
> to individual commands and must not disable ioctl support for the
> connection.
> 
> Check the cached flag before preparing regular ioctl requests and before
> opening a file for file-attribute ioctls, avoiding unnecessary allocations
> and open/release requests.
> 

A gentle ping on this patch. Can it be merged?

Thanks,
Stanislav

> Signed-off-by: Robet Byrnes <byrnes@wildpumpkin.net>
> Signed-off-by: Stanislav Kinsburskii <skinsburskii@gmail.com>
> ---
>  fs/fuse/fuse_i.h |  3 +++
>  fs/fuse/ioctl.c  | 12 ++++++++++--
>  2 files changed, 13 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/fuse/fuse_i.h b/fs/fuse/fuse_i.h
> index 97d356588d00..e9d8b48069dd 100644
> --- a/fs/fuse/fuse_i.h
> +++ b/fs/fuse/fuse_i.h
> @@ -720,6 +720,9 @@ struct fuse_conn {
>  	/** @sync_init: Is synchronous FUSE_INIT allowed? */
>  	unsigned int sync_init:1;
>  
> +	/** @no_ioctl: Is ioctl not implemented by fs? */
> +	unsigned no_ioctl:1;
> +
>  	/** @max_stack_depth: Maximum stack depth for passthrough backing files */
>  	int max_stack_depth;
>  
> diff --git a/fs/fuse/ioctl.c b/fs/fuse/ioctl.c
> index dc3a188f5d72..3ae50a25064b 100644
> --- a/fs/fuse/ioctl.c
> +++ b/fs/fuse/ioctl.c
> @@ -23,9 +23,11 @@ static ssize_t fuse_send_ioctl(struct fuse_mount *fm, struct fuse_args *args,
>  
>  	ret = fuse_simple_request(fm, args);
>  
> -	/* Translate ENOSYS, which shouldn't be returned from fs */
> -	if (ret == -ENOSYS)
> +	/* Cache request-level ENOSYS only; outarg->result is per-command. */
> +	if (ret == -ENOSYS) {
> +		fm->fc->no_ioctl = 1;
>  		ret = -ENOTTY;
> +	}
>  
>  	if (ret >= 0 && outarg->result == -ENOSYS)
>  		outarg->result = -ENOTTY;
> @@ -233,6 +235,9 @@ long fuse_do_ioctl(struct file *file, unsigned int cmd, unsigned long arg,
>  	struct iov_iter ii;
>  	struct fuse_args_pages ap = {};
>  
> +	if (fm->fc->no_ioctl)
> +		return -ENOTTY;
> +
>  #if BITS_PER_LONG == 32
>  	inarg.flags |= FUSE_IOCTL_32BIT;
>  #else
> @@ -492,6 +497,9 @@ static struct fuse_file *fuse_priv_ioctl_prepare(struct inode *inode)
>  	if (!S_ISREG(inode->i_mode) && !isdir)
>  		return ERR_PTR(-ENOTTY);
>  
> +	if (fm->fc->no_ioctl)
> +		return ERR_PTR(-ENOTTY);
> +
>  	return fuse_file_open(fm, get_node_id(inode), O_RDONLY, isdir);
>  }
>  
> 
> ---
> base-commit: 68142f986ff04b2b70b31db00f719bf690f64a9a
> change-id: 20260911-fuse-cache-no-ioctl-1bb573a27597
> 
> Best regards,
> -- 
> Stanislav Kinsburskii <skinsburskii@gmail.com>
> 
