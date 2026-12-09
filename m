Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815539;
	b=5dzDWQwORGgJh347/AN9yCJJCvQuO65bemm7fzEBJ0Ioeyj63XrdSv6Q2JQ7HQIKgzkK
	 SWmm8ssLsQYRAQw6Khnw7duyMmbFYwFInkhhAZt4G3+aECDp9nwOjoLaUIj+IHKPToDnw
	 Ch/e7rXxVFG0aXkye4A/WPMfEShw5JFr43LLeH99nvfuyojUVA4xrDYMJmSjVowZuZ0jC
	 ArMI5dbhtAmMBECs0lzy8z7qqTRJ6CggKz+DQM6i3pFSRd3xhfW8c6QVnPyd1mBReBy0l
	 0bg2NVcOFKFTI4s85Tnast/x+48D3laAvECmj+PEdnjRyBJ+U5nNksYUsEPpSUyk1Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xgSMfyXFDPxtZbj/hFkfxGX2vF5BIUw/D0ICJWqQzvc=;
	b=1U7OFmv7SyVbA65Q51/lhejD7WwBsppwCRwdNQZiG+XhpqqcAUHAByjK5Jn14+htptgq
	 FpMBdEGJpWtKOWWKj+Zz8g2sIum1b2GzsULZlz5hMVigJ7j0SRpfsTz/DKADF/4FJ5Xjj
	 yE0Lp6a6Dc+Bq/t9Y8Y599aSNiz3jARkgbnE5fVkzyvu8ROauseUtaauuuAe+bFujBuUR
	 8SP9jzPwTOtmxslkZLMrolgAZfE0mJGSkncBYy7gXUzJ/mGThYHtjeFtw3td+RD/ixV0M
	 GQrHoQAizCMmylSSfCnUUQFZfDKGjbT83vYpoGhLsu65BQsdK0t3lF6TsNyddyA8/4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kVeuMUBT;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DF01606A334
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DF01606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kVeuMUBT
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so555295f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 03:25:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796815537; x=1797420337; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xgSMfyXFDPxtZbj/hFkfxGX2vF5BIUw/D0ICJWqQzvc=;
        b=kVeuMUBTk8fmLKA0Eef+2E+36f8Wfx3gSU0IvnG+7dFO2LANWYRhOfqcL16oCCu5ns
         qGYfaYTR4evOOqum4lyMgn7ENszYEwi7+TSKxa3TldineCzkjhwhUcAbJGNiZca9UJF8
         OJTvd7poEfBstdhfWrV9ctE1OgplYKMDUkQPANmvAYeWiZCMvAVkGSuIzJOm7ft78S8O
         JNDPp/KwF7cgVat/jUDsacUXHX4b2m/iTos3de7U2Yalvb1VDvQ/5aAHvH0dsGmGO6wC
         qGyXDdlIClgop3MA33p/kef+5CbV2p6SeM8993F0ADtVPfJlf4M+p8duZ6s1B9vv2Lul
         V8Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815537; x=1797420337;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xgSMfyXFDPxtZbj/hFkfxGX2vF5BIUw/D0ICJWqQzvc=;
        b=a2iFUxxD8f9nZkni3+CucaiV3o5Rf9hkPcWZGvET1z3AxcMKliPlNzz/znR1tWjNLV
         t66jfeT8oBNBPRrTV7/m/Z0E2LmyloxhTBexY30mrldCBPeNFMZFY67O9c08WRu3/5Q+
         RB9pMbr0LwQ2PfRUnpiMJnf7NBqf+HxN3nvh5eDZdoCdYNs54ZFbRo7Ldcy0y791ixYE
         +82jXNgsZWGBijKdUerQsMsCyyMC84SXTBIa0haBa3je6frfUuKGwpZjhGoKYxBRKwgR
         NoDd5WAQQsbiFOJYomUo8Lg87fkiBnS9V27+b2BxsR/GcAeWKpCfj4i9yFaXprKT+5AM
         WXeg==
X-Forwarded-Encrypted: i=1; AL+hErGfBOA2JphLUxfbtdvjY8KnHF6UjdSd1VYnMPzgMpbuEfqB7X7RkLrDC9UEMb4hAZhLQzVj4odBY3bekx4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+SClYqr6+DYeJzXJ2TrVNyE5OMOxEVXW1qp+gptyv+f4Ayz3Gg
	SCCzIgJkrPQvSrFX5JiJizElDiEUA4Qwu5bKW1qa+4l9kPnOqmcggbUV
X-Gm-Gg: AZFdTZd7bbFjThW2ScUCQTLyuNjz9xyN+aS5OxPbLJnIC85cw25RCY8U4g9qZwR7Xpn
	AL7nxIRPwWYfDDrikiiMZ7Dg/p0zLWRWSOdUo646BHly/qfQeslcIeug+9nkM04RUKeRzSOmfA6
	X5xcK15LONknAIN/2Z4GG7BNlhtet3wk2DnohTUuOkmEmKGH4+Vt8UcJ1WiN1k/tS+pP+P9L5D6
	5xt2V4GJdL1FhHIVAK3o1MYakqRILGVnx7X9mpkT2tMzXL5OVWr58z0/a6CyjmRaRUKBZdLm6nP
	TziY2OqhhK6KhfIwDsIw9q1ydgbpk65aJtNRv1Vhqjp/nEy1mTXn0YH0WPkpjnBhPh5z4I2oRhp
	Hpc178oTNUKreFk7yoI3QTAXJgjef/iC1Ak5ojF6WN2ptkFHOvgicGVpBoZU156hOFk76dKLZAo
	TV/0n1zHrxLSB8KlYm+Y9pnRf4qgqho8XzxqwHdFJPEInkCXsfJFtVeoMuSWSMeOul8Im/PRHTE
	p4YNC8XzJUZI/xYpZ1YuEUMrIxRPc8nAlr+GT5XXObFMZsuk2g8cb8NVYNdkgB79jmO0ZyZrS17
	y1vgYTaIrVdrakZzYUv+gAcXMVI41KicLRKpUveCv80TU7awwt5vby6OTADvOZws
X-Received: by 2002:a05:600c:8b17:b0:4bb:db77:2a61 with SMTP id 5b1f17b1804b1-4bc0ed2ef02mr46137895e9.22.1796815536984;
        Wed, 09 Dec 2026 03:25:36 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e031b150adsm5448295f8f.21.2026.12.09.03.25.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:25:36 -0800 (PST)
Date: Wed, 9 Dec 2026 11:25:35 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Usama Arif <usama.arif@linux.dev>
Cc: Al Viro <viro@zeniv.linux.org.uk>, brauner@kernel.org, jack@suse.cz,
 gregkh@linuxfoundation.org, rafael@kernel.org, dakr@kernel.org,
 johan@kernel.org, pablo@netfilter.org, fw@strlen.de, phil@nwl.cc,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, hawk@kernel.org,
 linux-fsdevel@vger.kernel.org, driver-core@lists.linux.dev,
 netfilter-devel@vger.kernel.org, coreteam@netfilter.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, riel@surriel.com,
 shakeel.butt@linux.dev, kernel-team@meta.com, kas@kernel.org,
 harry@kernel.org
Subject: Re: [PATCH 2/3] seq_file: let the opener choose the first buffer
 size
Message-ID: <20261209112535.1abd1229@pumpkin>
In-Reply-To: <20261208222408.67218-3-usama.arif@linux.dev>
References: <20261208222408.67218-1-usama.arif@linux.dev>
	<20261208222408.67218-3-usama.arif@linux.dev>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue,  8 Dec 2026 14:23:33 -0800
Usama Arif <usama.arif@linux.dev> wrote:

> The first read of a seq_file allocates a PAGE_SIZE buffer, and a record
> that doesn't fit makes seq_read_iter() free it and try again with twice
> the size.  sysfs_kf_seq_show() needs PAGE_SIZE for ->show(), and with a
> smaller buffer it forces that overflow until the buffer has grown to
> PAGE_SIZE.
> 
> Let the opener set the size of the first buffer and have sysfs ask for
> PAGE_SIZE, so that the default can shrink without every sysfs read on
> 64K pages going through 4K, 8K, 16K, 32K and 64K buffers.  Unlike with
> seq_preallocate(), the buffer is still allocated by the first read or
> seek, so sysfs files that are opened only for writing, or never read,
> don't pay for it.
> 
> Since the first allocation now uses m->size when it is set, clear it when
> growing the buffer fails.  Otherwise the next read would retry the size
> that just failed, even for a record that fits the default buffer, and
> fail again where it used to start over at PAGE_SIZE.

If you make the function allocate the buffer then, IIRC, all the 'pre-alloc'
code can go away for readers.
That would let a whole lot of 'slightly dubious' duplicated code
be deleted.

Once the buffer is allocated (by open for pre-alloc, or the first read
otherwise) it isn't freed until close - so it doesn't really make much
difference to the amount of kernel memory a user process can keep allocated.

David

> 
> No functional change intended.
> 
> Signed-off-by: Usama Arif <usama.arif@linux.dev>
> ---
>  fs/seq_file.c            | 32 ++++++++++++++++++++------------
>  fs/sysfs/file.c          | 10 ++++++++++
>  include/linux/seq_file.h | 15 +++++++++++++++
>  3 files changed, 45 insertions(+), 12 deletions(-)
> 
> diff --git a/fs/seq_file.c b/fs/seq_file.c
> index a4644cdda7e646..f4acbb8f9f2d35 100644
> --- a/fs/seq_file.c
> +++ b/fs/seq_file.c
> @@ -39,6 +39,14 @@ static void *seq_buf_alloc(unsigned long size)
>  	return kvmalloc(size, GFP_KERNEL_ACCOUNT);
>  }
>  
> +static char *seq_alloc_first_buf(struct seq_file *m)
> +{
> +	if (!m->size)
> +		m->size = PAGE_SIZE;
> +	m->buf = seq_buf_alloc(m->size);
> +	return m->buf;
> +}
> +
>  /**
>   *	seq_open -	initialize sequential file
>   *	@file: file we initialize
> @@ -99,11 +107,8 @@ static int traverse(struct seq_file *m, loff_t offset)
>  	if (!offset)
>  		return 0;
>  
> -	if (!m->buf) {
> -		m->buf = seq_buf_alloc(m->size = PAGE_SIZE);
> -		if (!m->buf)
> -			return -ENOMEM;
> -	}
> +	if (!m->buf && !seq_alloc_first_buf(m))
> +		return -ENOMEM;
>  	p = m->op->start(m, &m->index);
>  	while (p) {
>  		error = PTR_ERR(p);
> @@ -137,7 +142,11 @@ static int traverse(struct seq_file *m, loff_t offset)
>  	kvfree(m->buf);
>  	m->count = 0;
>  	m->buf = seq_buf_alloc(m->size <<= 1);
> -	return !m->buf ? -ENOMEM : -EAGAIN;
> +	if (!m->buf) {
> +		m->size = 0;
> +		return -ENOMEM;
> +	}
> +	return -EAGAIN;
>  }
>  
>  /**
> @@ -207,11 +216,8 @@ ssize_t seq_read_iter(struct kiocb *iocb, struct iov_iter *iter)
>  	}
>  
>  	/* grab buffer if we didn't have one */
> -	if (!m->buf) {
> -		m->buf = seq_buf_alloc(m->size = PAGE_SIZE);
> -		if (!m->buf)
> -			goto Enomem;
> -	}
> +	if (!m->buf && !seq_alloc_first_buf(m))
> +		goto Enomem;
>  	// something left in the buffer - copy it out first
>  	if (m->count) {
>  		n = copy_to_iter(m->buf + m->from, m->count, iter);
> @@ -244,8 +250,10 @@ ssize_t seq_read_iter(struct kiocb *iocb, struct iov_iter *iter)
>  		kvfree(m->buf);
>  		m->count = 0;
>  		m->buf = seq_buf_alloc(m->size <<= 1);
> -		if (!m->buf)
> +		if (!m->buf) {
> +			m->size = 0;
>  			goto Enomem;
> +		}
>  		p = m->op->start(m, &m->index);
>  	}
>  	// EOF or an error
> diff --git a/fs/sysfs/file.c b/fs/sysfs/file.c
> index 02b98c109bbd1b..52be3f93e02b40 100644
> --- a/fs/sysfs/file.c
> +++ b/fs/sysfs/file.c
> @@ -79,6 +79,12 @@ static int sysfs_kf_seq_show(struct seq_file *sf, void *v)
>  	return 0;
>  }
>  
> +static int sysfs_kf_seq_open(struct kernfs_open_file *of)
> +{
> +	seq_set_initial_size(of->seq_file, PAGE_SIZE);
> +	return 0;
> +}
> +
>  static ssize_t sysfs_kf_bin_read(struct kernfs_open_file *of, char *buf,
>  				 size_t count, loff_t pos)
>  {
> @@ -224,6 +230,7 @@ static const struct kernfs_ops sysfs_file_kfops_empty = {
>  };
>  
>  static const struct kernfs_ops sysfs_file_kfops_ro = {
> +	.open		= sysfs_kf_seq_open,
>  	.seq_show	= sysfs_kf_seq_show,
>  };
>  
> @@ -232,6 +239,7 @@ static const struct kernfs_ops sysfs_file_kfops_wo = {
>  };
>  
>  static const struct kernfs_ops sysfs_file_kfops_rw = {
> +	.open		= sysfs_kf_seq_open,
>  	.seq_show	= sysfs_kf_seq_show,
>  	.write		= sysfs_kf_write,
>  };
> @@ -253,6 +261,7 @@ static const struct kernfs_ops sysfs_prealloc_kfops_rw = {
>  };
>  
>  static const struct kernfs_ops sysfs_no_splice_kfops_ro = {
> +	.open		= sysfs_kf_seq_open,
>  	.seq_show	= sysfs_kf_seq_show,
>  	.no_splice	= true,
>  };
> @@ -263,6 +272,7 @@ static const struct kernfs_ops sysfs_no_splice_kfops_wo = {
>  };
>  
>  static const struct kernfs_ops sysfs_no_splice_kfops_rw = {
> +	.open		= sysfs_kf_seq_open,
>  	.seq_show	= sysfs_kf_seq_show,
>  	.write		= sysfs_kf_write,
>  	.no_splice	= true,
> diff --git a/include/linux/seq_file.h b/include/linux/seq_file.h
> index 834daff48b7da9..a74415e75214af 100644
> --- a/include/linux/seq_file.h
> +++ b/include/linux/seq_file.h
> @@ -90,6 +90,21 @@ static inline void seq_commit(struct seq_file *m, int num)
>  	}
>  }
>  
> +/**
> + * seq_set_initial_size - set the size of the first buffer
> + * @m: the seq_file handle
> + * @size: buffer size in bytes
> + *
> + * For ->show() methods that want at least @size bytes of buffer from the
> + * start.  Call it from ->open().  The buffer is still allocated by the
> + * first read or seek.  No effect once the buffer has been allocated.
> + */
> +static inline void seq_set_initial_size(struct seq_file *m, size_t size)
> +{
> +	if (!m->buf)
> +		m->size = size;
> +}
> +
>  /**
>   * seq_setwidth - set padding width
>   * @m: the seq_file handle

