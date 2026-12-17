Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519528;
	b=teEzioKChvxuYDCmcvpc4krbCO1W5Y0kZMSF+b4sAxA81B3tIOa7lsTngj7VJnrCP8qY
	 3aVzXB3CiZDXmseQKYfXQziT77aM+s1piTBrtqrF9F0UJtzxyLyA4zSsu4bKCbeNrnGzR
	 XoV1EcATRm5DxebeBF9yTjEf3Yslipwzz9CfjcdBlo5nNfSFLRi/ZRmQfwrw/hXsfP0gT
	 kNI+OiUffnnE/W2a6bBHRZauRoYn7/bKMQN9ZCi9tgowOU8QckVPogNdtHIpvpUBCgpzy
	 sdBPKpwqQM/mg2Eib46fAa/jvo+LILkPcPJxF5+TnH4QYizCprrbm4YZ+ukzcseRBRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=mAxCEyUUyB1G+Q9L6MnOcdkgmt/m/fJladmmjcaRhZg=;
	b=jq+VeDINPnwrwRvFqzA387yFJv6AfVjhKmEN4QobxEnHmcBiX4aQdgY/dnQnsSIxO/8p
	 kPIgqeuEabO8/VY1p0LulC/Xadmct/ybikVRSZAaPd3oFrJuSydi/NbfqhJyGElj5U06m
	 OkQom+xahl+pTxs398Y25g+g2uqnU0kUvL0wGCsNRRyk8PHhvv0dv9nt5jcExs0FGNqlG
	 jLL8gt5ppWKf9QDkvQZiSbMI2leKJB6fuO9usAvbb024fDzP4jVMNYlZ1rPYI76XhHRoC
	 ONr47YWHMFvh6ms2SYFkrZ7it074EWjm4xq7kruYQafyRyEYFYP+jbZxatQDAfCsCPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=fjeGmus3;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67B4F606A32C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:58:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67B4F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=fjeGmus3
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-91e7af9a67fso4441236d6.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:58:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1797519527; x=1798124327; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mAxCEyUUyB1G+Q9L6MnOcdkgmt/m/fJladmmjcaRhZg=;
        b=fjeGmus3+2efYejDZhE3Yshhlxr69nofcm8TzlQ654y78uTcxcFv21wGm0IGkJm1f1
         ysMrobFH1AHwJbeFhYgfHtzpOpwUA3aiyIlIVhr4Or5tZ5K4l4ioUggXhJyAaIdz1Iiz
         PGjMLsGKEaQyt9dGK1q/loWgnC9OE96qLJoe+80RCw4XASEYuF7KIrtcYieClvSCp/wn
         oZsEBEJNi+LF7FKvPhfr1VgEaL2ysOu7+1i0tZiym7v7cd8IJiLO5zqNiUUXS4qEmI0P
         lAKDvSVapqGJq4ZPtuK133QbB3SlCgJzmHIvNAtzqYoP+ptM0ZHj1wPeiwdmPce6Btnd
         yRSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797519527; x=1798124327;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mAxCEyUUyB1G+Q9L6MnOcdkgmt/m/fJladmmjcaRhZg=;
        b=QahY5ukEWwDQWNkp36629gabwlQq9ht28xen/1VRdWpJQMjghKBscFeQ2Gi5n5TMS8
         bZhZW8LbAyIN7NEcUPiRpFP5JlhWUUdHdrZPHw4uXKNNLo/9E5fdeVmkONPS985TTv8D
         mEEt0cViMG0Lw1cRpGyOnv/jxrCzHxcHhlRT+N5iWMOnESOhpHAlXxm1lgSELEdmHSI2
         ckDvL3ZJgMmZYzHKHatyA/AT11YMIGU3RVllfvirrkop+4s1/327CLkA+F03RbzEZ6Hb
         7ZEnLnQMuS5DStKpkwljM1Pk9cT2gjzzb1Hzl/Lsewl/NnKcfH/UZF9UMl4DNgwHN41/
         EhJg==
X-Forwarded-Encrypted: i=1; AL+hErG3ASl55Bx8H1q2mEtQPHxt7f05SgY5hZdR9np2dKGHkhL/rT0GOGPESji8VtqMsnPkA6t9Ft81yhDu27c=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4u9+TX1aMyyfCfueZWRMat7DpwX5PfG/xQlD3qtkirFNKt7RA
	S75ORKMEwo6KNjnqD1qnJAmpcwvthsCbOAAxO6wzQXAfKKu4LTsEgFYDLNdDj0P4/Q==
X-Gm-Gg: AZFdTZfXh0O7dGfoxxGToIzW407zYsgDb/N2vwtiWQIv2XfDZxKHjnyqXGcl3VyLhPg
	2xH22EnSXD2extyo7J9mAxTPAvjYzJlqpVEzA5EcrqI7M2qqi/17v+71yidHDVzDYfok+yt7jqE
	yzYOJJhiB9Xmiayb4whZmEoY7Xjuq+G+mfq6PWpuM3rgYaJw1ab+9j3AZaZlYhCf8KfYPVw2G7/
	CkXjmpGA3WLZbAa1BLWOm0Ymdf+BNXQSCcDpIPC6r2wgOAn1lLbGzHyuOhqoNCQCgQlEOmPnxmm
	nT4TN4aOh9qUft3Nf2W8EV+h1wKD975jUOl6jczEEnP+Pka9Aq4oK3Rfft5b/YhmZ+mpnV45TGr
	JiIz5OjgpeMw6KDmcVe1JtwR1/BAf0m5TsIi6r5ZBEJvHqteUoB8SzbZBAZS+jgGj5vcGEFVHl6
	YIEINcNeogmP1g0muC4xyqXinXYniyUszI8nAqCjBKkPOXsCn9Etl9rY7s8PA0/6hPAI8oEjW6O
	+aB5d7ifsWRHh0knA4Bh5Z7ehIWFTTRIMxda94Pr3ntLbwNeClK3XA+Z/2SLGnXN9cJpJwrhTfN
	MTg+o9GFlOgC9v20Ya68UNliB5Y40tnWwu+cuPtRRcC2mjCOqN/hEHJhfbFWHFdOADiQ9SZ0CSx
	uGnTdxOxubPGk5A==
X-Received: by 2002:a05:6214:5344:b0:921:91b0:b6b5 with SMTP id 6a1803df08f44-924533a6863mr36954996d6.50.1797519525665;
        Thu, 17 Dec 2026 06:58:45 -0800 (PST)
Received: from rowland.harvard.edu ([140.247.181.15])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92435841e7asm46156526d6.34.2026.12.17.06.58.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:58:44 -0800 (PST)
Date: Thu, 17 Dec 2026 09:58:42 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-bugs@googlegroups.com,
	Krystian Kaniewski <krystianmkaniewski@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	Andrzej Pietrasiewicz <andrzej.p@samsung.com>,
	linux-kernel@vger.kernel.org, syzbot@lists.linux.dev
Subject: Re: [PATCH] usb: gadget: f_mass_storage: use kern_path() and
 file_open_root()
Message-ID: <1e27dfcd-a8b0-447e-9396-6ae4add72e7d@rowland.harvard.edu>
References: <f403ecb8-069a-4a9a-b676-70d8f92c872e@mail.kernel.org>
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
In-Reply-To: <f403ecb8-069a-4a9a-b676-70d8f92c872e@mail.kernel.org>

On Thu, Dec 17, 2026 at 09:05:10AM +0000, syzbot wrote:
> From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
> 
> When a user writes a file path to a configfs attribute (such as the
> lun.0/file attribute of the USB mass storage gadget) and the path resolves
> to the same configfs filesystem, lockdep reports a recursive acquisition of
> the sb_writers lock on the same superblock. Because configfs attributes are
> regular files, vfs_write() acquires sb_writers via file_start_write() for
> the configfs superblock before invoking the store handler. The call chain
> vfs_write() into configfs_write_iter(), fsg_store_file(), fsg_lun_open(),
> filp_open(), and mnt_want_write() then attempts to acquire sb_writers again
> on the same superblock. Because configfs and sysfs cannot be frozen, this
> report is a lockdep violation rather than an actual hang.
> 
> Fix this in fsg_lun_open() by resolving the filename up front with
> kern_path() and validating that the target inode is a regular file or block
> device before opening it. The resolved path is then opened with
> file_open_root() instead of filp_open() and released with path_put(), and
> rc is explicitly set to -EINVAL if the opened file is not readable.
> 
> Fixes: ef0aa4b92cf1 ("usb: gadget: f_mass_storage: add configfs support")
> Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
> Reported-by: syzbot+da381387152f0dd8bedf@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=da381387152f0dd8bedf
> Link: https://syzkaller.appspot.com/ai_job?id=51bc4b0c-018c-49b6-ba27-c5a411bdae5b
> Signed-off-by: Krystian Kaniewski <krystianmkaniewski@gmail.com>
> 
> ---
> diff --git a/drivers/usb/gadget/function/storage_common.c b/drivers/usb/gadget/function/storage_common.c
> index 75831f2c7..aa0b70f7f 100644
> --- a/drivers/usb/gadget/function/storage_common.c
> +++ b/drivers/usb/gadget/function/storage_common.c
> @@ -24,6 +24,7 @@
>  #include <linux/file.h>
>  #include <linux/fs.h>
>  #include <linux/kstrtox.h>
> +#include <linux/namei.h>
>  #include <linux/usb/composite.h>
>  
>  #include "storage_common.h"
> @@ -180,23 +181,38 @@ int fsg_lun_open(struct fsg_lun *curlun, const char *filename)
>  {
>  	int				ro;
>  	struct file			*filp = NULL;
> -	int				rc = -EINVAL;
> +	int				rc;
>  	struct inode			*inode = NULL;
> +	struct path			path;
>  	loff_t				size;
>  	loff_t				num_sectors;
>  	loff_t				min_sectors;
>  	unsigned int			blkbits;
>  	unsigned int			blksize;
>  
> +	rc = kern_path(filename, LOOKUP_FOLLOW, &path);
> +	if (rc) {
> +		LINFO(curlun, "unable to open backing file: %s\n", filename);
> +		return rc;
> +	}
> +
> +	inode = d_backing_inode(path.dentry);
> +	if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode)) {
> +		LINFO(curlun, "invalid file type: %s\n", filename);
> +		path_put(&path);
> +		return -EINVAL;
> +	}
> +
>  	/* R/W if we can, R/O if we must */
>  	ro = curlun->initially_ro;
>  	if (!ro) {
> -		filp = filp_open(filename, O_RDWR | O_LARGEFILE, 0);
> +		filp = file_open_root(&path, "", O_RDWR | O_LARGEFILE, 0);
>  		if (PTR_ERR(filp) == -EROFS || PTR_ERR(filp) == -EACCES)
>  			ro = 1;
>  	}
>  	if (ro)
> -		filp = filp_open(filename, O_RDONLY | O_LARGEFILE, 0);
> +		filp = file_open_root(&path, "", O_RDONLY | O_LARGEFILE, 0);
> +	path_put(&path);
>  	if (IS_ERR(filp)) {
>  		LINFO(curlun, "unable to open backing file: %s\n", filename);
>  		return PTR_ERR(filp);
> @@ -206,10 +222,6 @@ int fsg_lun_open(struct fsg_lun *curlun, const char *filename)
>  		ro = 1;
>  
>  	inode = filp->f_mapping->host;
> -	if ((!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode))) {
> -		LINFO(curlun, "invalid file type: %s\n", filename);
> -		goto out;
> -	}

This leaves the driver vulnerable to a TOCTOU failure.  The first check 
of whether the file is regular or block gets made before the file is 
opened, so in between a malicious user could change it.

There's very little overhead in doing this second check.  You might as 
well keep it.

Alan Stern
