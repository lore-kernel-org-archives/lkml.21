Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529866;
	b=GG69FLzF0697jZ/e3PWvgkQDn9Ye7NzbSnBOJ/PXvsv50Lmlt3lrarYEZbwrs5m0OLvm
	 d2LPTZvJQZmOBkK7dMtW5MbfJF600LV7c5Amy4rA9w9i+jBbmXv/JFhh8q2dx8bhzF5cE
	 7exKJrIdMlEahlyGd7tStXgxxy+GYW87sAmDBEZi38DSGlc3oAU8a7jTClHZ7vtW9q7/Q
	 QW5C3AmaVZSia0s4KvdaLgWQoDO0p4N9HTNK403ZCG/8cfRyLKCklLuwdnnyOMl0oF0pu
	 /7TTjNSicpj0pI4NKY+sk3jqOh9ODjryuTwwx4OnK7eV5UWka+bBlyOxd9Ef6gVfUUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Tkgu0Qf0Yeb3FqzdOkEkLB7V8ATPQxqRWtTTC0PSXlY=;
	b=rXZWJAXxIjV9RGcAy2PPURODWSkWSnmijASQtuYS2qlpe9AZRMpuKbrl55ODr3Ou5IsA
	 D4Nq6vR8ntXK6aRNyYRvejl5D1trtwWlir9plF5+NBw/QYZEaf5qVMuUvq00hEoKSoJDa
	 Qzcy09SG0r8mu0EyimUaha+j7j8pj9Max5ft5TP7UNbC+bUxOJqAilUFNDRkoy16IKbMJ
	 k/eFR9fr0pojtpGq9Ozv44AyvJh197MOZFZCMoMhHZzYDmIG8GjcYMp7IcfIEELNVsK6P
	 UX/OEFQVkLKP6REe7yJuPQmrVX/F0lX3lyFzdKGYl5L6M+8Nf0AfsQFQusXy41nAJ7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="amQ6z/3u";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EC85606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:51:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EC85606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=amQ6z/3u
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a32576da88so641764f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:51:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797529863; x=1798134663; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Tkgu0Qf0Yeb3FqzdOkEkLB7V8ATPQxqRWtTTC0PSXlY=;
        b=amQ6z/3uwO90dnQc3N+Us8KaAdWOgQm3UWfKBV2wXKMH5+LAk4i/N4GGvJwHRaxXqW
         Db/fHt8bQvDq848AoIHbAhUhAURdaiaCqCdTiS19rpE+BzTNFQchdWHORtJZSJqvENfN
         zuwLyzTxSEXf2aaVMnPVsVO95ojHTbAtcnl/xj9KfBCRkiXe3q7wEFWQn1G3SbNAe4xB
         q6zVd0Oc1rizoe1HlaaugvSn4H67exxalVjaCsXvJKljBucHe3xYJGjb1hnYtPDXeP0o
         KmFG2ekt5Ww/DtZaEgxJCzEA7ijEaftCRWJmopWwuqbUlSZ3vsgDqR5s4jNzF3QoNgE7
         mX3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529863; x=1798134663;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tkgu0Qf0Yeb3FqzdOkEkLB7V8ATPQxqRWtTTC0PSXlY=;
        b=kESgIPNtqaTpoZkiciyG8J1wyO131SQrM/OiuVVmH2O0Nk6pCcNkovEcKiArxO8I2g
         cfgrzLPIyMmh5oU4syVYFFxrsz7Kw7jUkZq8PCp1k5fNL6MNr+fRsbhQyE3nVtwbQzz5
         x7ntfZ2gR7snRZtovaoC+fzFxtP2MX0uMN6IBmqamOzWhFWnLpwSuUpzFQVNIYC2xkM2
         1eGB4sWrgAfdbI5MpyQwI5MWiLIGL84lBln70e4d8ZE4LWT6Rm9apFc74+CgkytFxD1I
         fMrAJND8OURaAJ9RV2/stTRu9VP1Czb0JB8SbhxfVjVG2x5dC5TxwYwxa2q7GERSh8Hn
         XXnQ==
X-Forwarded-Encrypted: i=1; AL+hErEQ/9Ei0ZoootE5SYrBxrH6Shj0kdTHfkF9UIqWWg7nhkgUmwir8Lsr+M2HUKFj0aSXOnmLBj9g4+v4h1Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkB1fRZ07mNzBRC9b0yzGifl467uhPVeEVqJ/CDNj84DZ+tqru
	WRHE08jIWp4Cl8Zx3BPbJTQbaCOCFlzI8YOl2PSTh22QkipVRyuOiUVk
X-Gm-Gg: AZFdTZdz+1m2WZDmqigRNM4OzEcWrJph/D8tUuIMP19iqPAEguhNZeQPPN/++zfj+tk
	rpH5xNbFr65oAsLCn6ytqYEiDkPtv4jUqNV8PwSoipCI7RG135mfJP13hsO+NIFGlAyBtoCdkXK
	5InQPPtxSDpBAb5ZvQqct5WR9hESmaA6SbGkFNaRpyK+osWtMqczENF++8GksNiOVRKjknCov8N
	zQ8m8yU3fUNhE4plpQEAZgnxw/kXI5QKxy19kx8vkRu0rdeWJAP2CM405U4yZUNlOgF2eTzFa5I
	ussD7w8UNQTKVP1LQAraSz6DEILGCgfe139AzMPN/AqoQB9HB4anODqYbmhbPTyxdWKPNriSQKk
	wtj7ndp1x01wYmoZVIZX0l5Kglwi361btDNpvGQU0x5eKS4eUq2kJ9cx6ID37Xn1i6R6oZHxWGj
	u0tuxVh5RUJU2NlSaqwTdvCauBxB6WtJbftymXpci22GbsI+beRDrOzDhQAzye0zrGtLdM3JzO0
	DsIIk6mTxRQOti2eGMpRU4ayKTKOu8BPPNDhD6bAIDzg58cmJAkOIyCIXsc6NDVH0h62gTck0Eo
	16UfYw3n14/ChscNO8eRn7jFnfnscDM0v8c0dgqrdHAaaovLL6QH92jpN7XFvctkiN5TA3XAxqp
	U8X7hbrq0nLMpNOxZst353a5UHyPkPNqy4Q==
X-Received: by 2002:a05:6000:22c6:b0:4a6:e1ed:771 with SMTP id ffacd0b85a97d-4ec1d5ac680mr4479069f8f.34.1797529862751;
        Thu, 17 Dec 2026 09:51:02 -0800 (PST)
Received: from localhost (178-84-201-199.dynamic.upc.nl. [178.84.201.199])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb41f07ccdsm9621199f8f.3.2026.12.17.09.51.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:51:02 -0800 (PST)
Date: Thu, 17 Dec 2026 18:51:00 +0100
From: Amir Goldstein <amir73il@gmail.com>
To: Josef Bacik <josef@bacik.io>, Christian Brauner <brauner@kernel.org>
Cc: Miklos Szeredi <miklos@szeredi.hu>,
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>,
	Christoph Hellwig <hch@infradead.org>,
	Chris Mason <mason@kernel.org>,
	Chengguang Xu <cgxu519@mykernel.net>,
	OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>,
	linux-unionfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8 1/9] ovl: fail syncfs() if an error made upper fs
 read-only
Message-ID: <ayQhBOP-jIU_fgCz@gmail.com>
References: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io>
 <20261211-b4-ovl-containerized-sync-v8-1-38df60ef4bec@bacik.io>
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
In-Reply-To: <20261211-b4-ovl-containerized-sync-v8-1-38df60ef4bec@bacik.io>

On Thu, Dec 17, 2026 at 11:13:15AM -0500, Josef Bacik wrote:
> syncfs() on an overlay returns 0 without writing anything once an error has
> made the upper filesystem read-only.  With an ext4 upper, dirty data and a
> write to trigger_fs_error, syncfs() returns:
> 
>                     on ext4    on the overlay
>     v7.4-rc1        EROFS      EROFS
>     now             EROFS      0
> 
> In the generic emergency read-only state, which ext4 uses since commit
> 0f366307f44b ("ext4: use the generic emergency read-only state"),
> sync_filesystem() returns 0 instead of calling ->sync_fs().  syncfs() turns
> that into EROFS, but only checks the superblock that it was called on.
> 
> Fix by making the same check on the upper superblock in ovl_sync_fs(),
> which still lets a read-only remount of the overlay succeed.
> 
> Fixes: 0f366307f44b ("ext4: use the generic emergency read-only state")
> Signed-off-by: Josef Bacik <josef@bacik.io>

This is not specific to ext4.
Both the early return in sync_filesystem() and the EROFS check in
syncfs(2) come from commit 1e05d7077d1e ("fs: add a generic emergency
read-only state"), and the overlay misses that EROFS with any upper fs
that calls sb_set_emergency_ro() (btrfs, ext2, ubifs, ...).
ext4 is just the one whose own ->sync_fs() used to return EROFS before.

So I think it should be:

Fixes: 1e05d7077d1e ("fs: add a generic emergency read-only state")

Christian,

both commits are only in vfs-7.5.super, so maybe take this as a fix
for that branch, independent of the rest of the series?

Thanks,
Amir.

> ---
>  fs/overlayfs/super.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
> index 7268391894c29..1a5efb2d07800 100644
> --- a/fs/overlayfs/super.c
> +++ b/fs/overlayfs/super.c
> @@ -286,6 +286,10 @@ static int ovl_sync_fs(struct super_block *sb, int wait)
>  	ret = sync_filesystem(upper_sb);
>  	up_read(&upper_sb->s_umount);
>  
> +	/* syncfs(2) only checks the superblock of the overlay for this */
> +	if (!ret && sb_emergency_ro(upper_sb))
> +		ret = -EROFS;
> +

Style wise, it would be nice to keep this before up_read()
for line by line parity with the syncfs() syscall code
which ovl_sync_fs() mimics.

Otherwise:

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Thanks,
Amir.
