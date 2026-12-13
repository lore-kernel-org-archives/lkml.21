Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.121.94.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201252;
	b=pV04Z+ycrzcXqOommGb3nX311Hr6vXjEGr+V7I6zwsZZiHEh8J1ABoVqewXK8m8wWNeP
	 Pwe7Ju72syv7dPjeeSE106exkU8lJm9RFhUw9b23ZzOCGdSAycQ/0M5Tx0Bf29wQ7ZJko
	 rRm+JiHXwEPlQwP2I+hTVeH8F2WGceVKRFHz/fHP+23cq+1Mc3GXqqU8UPzJeKv0pnQ/M
	 D9TKfyVjyU6fueGGv+eTlMGziv5nlGshh3wvxb86bCDw9Ee2JjoQlmDuKpf6M2KhIQkHA
	 PZTHE0bsLmfCmFDL4UEAogySCzX61mUtHY9QRaWEkWtrOGRu0QwE57HQOa+yzRKJavQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201252;
	h=DMARC-Filter:X-KPN-MessageId:Received:DKIM-Signature:X-KPN-MID:
	 X-KPN-VerifiedSender:X-CMASSUN:X-Originating-IP:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer;
	bh=0yHusIx9J4oWJGMDDmNySZj6a9HE2SeW4ZM9NAoIlYA=;
	b=ctNOcEbWELeML76jphcfMGrwvC/TtvS9BDqXkHjoni+S/sTZmsHZQVbPSv8+DGWuVMjd
	 a7cqhv5CRls7PTqgxIP0VfLUz1ZD1SG2cWJfmWTAueKFXJS0Up2x13Wdiap6MyB2QFlXQ
	 z8S4GxBqsCzSedmWepS4BJ3oksUpvf8PfcT5XBtCfcnADbRVC3kHQF3w7Q1SKY95AF4jE
	 i3RgqdCgPjSYsPM+lRbqrmAvM6U05i+KUacrpJfD9jLT+mSMUVbKnQFh4tVLO7RZzpFy3
	 et6Ql4ud5yUr3NKnvf/ZVtI2moqD13uVkwdps5VbiLNBVMW8IvkfyUNG52HY5QqUGUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xs4all.nl;
	spf=pass smtp.mailfrom=xs4all.nl;
	dkim=pass header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b="ick4T/ho";
	arc=none smtp.remote-ip=195.121.94.184
Received: from ewsoutbound.kpnmail.nl (ewsoutbound.kpnmail.nl [195.121.94.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 345F3606A68D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 22:34:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 345F3606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=xs4all.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xs4all.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b=ick4T/ho
X-KPN-MessageId: 4c226a79-f745-11f1-98aa-005056994fde
Received: from smtp.kpnmail.nl (unknown [10.31.155.7])
	by ewsoutbound.so.kpn.org (Halon) with ESMTPS
	id 4c226a79-f745-11f1-98aa-005056994fde;
	Sun, 13 Dec 2026 23:34:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xs4all.nl; s=xs4all01;
	h=message-id:date:to:from:subject:content-type:mime-version;
	bh=0yHusIx9J4oWJGMDDmNySZj6a9HE2SeW4ZM9NAoIlYA=;
	b=ick4T/hoBC4cTY9442Iui5BsjCaHmBqcJ2WSjTMPc3yMMB3R/72zcsGkZqk/LCQnp1kYJ4Uk+Sc8l
	 JEyspK3wo4//fNQ2e74U8atlNP1xM+1EKnKwZ6e+uAswytx0vvMM3xgPX/qfupKGjbJyTkGFCnM2uO
	 yzVd1hZFbbL2iWozOyg3EfgDK1obAzc8JmG2GWvvVmf/0pzOIILBtjmYiVvh5lk7dqzoL/jirPVIEu
	 cbU4thAjyqDHkMUn/qxRN6X5NeFr40vWbw7Q+s3ToXcMhTkZHSGN30fu8oqUgdPdD5fzyvoNrrD7mL
	 EwMoYoSkTdpbe0WAPqgYsYTgLP2a2Cg==
X-KPN-MID: 33|FbU0fSPoTxgeqErWBf1T/PkMuHL7kcS9PvBMChdDpAHR4Ii6aX/ha5x9a7YGZqw
 4FH93Ji9EAy0nAU1VTL8Fbm3y7M9l9YPOta6AM4sC7j8=
X-KPN-VerifiedSender: Yes
X-CMASSUN: 33|p7neuoyWNpSWFl7smweoMbmJpuI2dgU1nwnJd8IF95Pyz6gh0YSZvxcv63pVP8a
 Z/Rvo2ElKlug3qB068Ox8Ug==
Received: from [192.168.122.1] (unknown [178.226.154.85])
	by smtp.xs4all.nl (Halon) with ESMTPSA
	id 4c0172a4-f745-11f1-92e1-005056998788;
	Sun, 13 Dec 2026 23:34:02 +0100 (CET)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 8/9] vfs: change vfs_lookup_open() to use do_open(),
 not vfs_open()
From: "Jori Koolstra (CIQ)" <jkoolstra@xs4all.nl>
To: NeilBrown <neil@brown.name>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Chuck Lever <cel@kernel.org>, 
 Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
 Jori Koolstra <jkoolstra@xs4all.nl>, Trond Myklebust <trondmy@kernel.org>, 
 Miklos Szeredi <miklos@szeredi.hu>, Amir Goldstein <amir73il@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261203035012.3171433-9-neilb@ownmail.net>
References: <20261203035012.3171433-1-neilb@ownmail.net>
 <20261203035012.3171433-9-neilb@ownmail.net>
Date: Sun, 13 Dec 2026 23:33:51 +0100
Message-Id: <179720123127.1596269.8914593640205027091.b4-review@b4>
X-Mailer: b4 0.17-dev

> The vfs_open() call misses permission checks which should happen before
> an open is attempted or accepted (Some ->atomic_open functions do
> separate permission checks, others complete the open unchecked and leave
> the VFS to perform the checks).  This can be addressed by using
> do_open() instead of vfs_open().
> 
> Much of the code in do_open() will have no effect as the relevant
> LOOKUP_ flags aren't set.  Truncation will be done (which nfsd is not
> expected to use) along with some audit logs and security hooks.  The
> important benefit is getting the may_open() check.

If that is the major benefit, do we really need this tight coupling of
nfsd with do_open()? Can't you just use may_open() in place?
> 
> So change vfs_lookup_open() to call do_open(), having first set
> op.acc_mode to the appropriate combination of MAY_READ and MAY_WRITE to
> be checked by may_open(), and op.dir_mode, op.dir_vfsuid to allow
> for stick-directory checks.
> 
> As do_open() will consume nd.path on success (and some errors)
> replacing with a NULL path, we must get an extra reference to the mnt,
> and put whatever do_open() leaves in nd.path.
> 
> do_open() must be called even if FMODE_OPENED as some ->atomic_open
> don't do permission checks - it checks FMODE_OPENED before calling
> vfs_open_consume().  While it does perform all the type checks that we
> need, it doesn't guarantee the same error codes so we keep the existing
> checks and only call do_open() on a regular file.
> 
> Fixes: 536227b814bd ("VFS: add vfs_lookup_open() for nfsd")
> Signed-off-by: NeilBrown <neil@brown.name>
> ---
>  fs/namei.c | 20 ++++++++++++++++----
>  1 file changed, 16 insertions(+), 4 deletions(-)
>
> diff --git a/fs/namei.c b/fs/namei.c
> index e5f84988bff5..281e4f6f80af 100644
> --- a/fs/namei.c
> +++ b/fs/namei.c
> @@ -4741,6 +4741,9 @@ static struct dentry *lookup_open(struct nameidata *nd, struct file *file,
>  	goto out;
>  }
>  
> +static int do_open(struct nameidata *nd,
> +		   struct file *file, const struct open_flags *op);
> +
>  /**
>   * vfs_lookup_open - open and possibly create a regular file
>   * @parent: directory to contain file
> @@ -4789,6 +4792,9 @@ struct file *vfs_lookup_open(struct path *parent, struct qstr *last,
>  
>  	nd.path = *parent;
>  	nd.last = *last;
> +	nd.inode = parent->dentry->d_inode;
> +	nd.dir_mode = nd.inode->i_mode;
> +	nd.dir_vfsuid = i_uid_into_vfsuid(mnt_idmap(nd.path.mnt), nd.inode);
>  	nd.flags = LOOKUP_OPEN;
>  	if (open_flag & O_CREAT) {
>  		nd.flags |= LOOKUP_CREATE;
> @@ -4797,11 +4803,18 @@ struct file *vfs_lookup_open(struct path *parent, struct qstr *last,
>  		op.mode = mode;
>  	}
>  	op.open_flag = open_flag;
> +	op.acc_mode = ACC_MODE(open_flag);;

double ;

-- 
Jori Koolstra (CIQ) <jkoolstra@xs4all.nl>
