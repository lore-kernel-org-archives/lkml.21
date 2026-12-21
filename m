Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870388;
	b=ev+C8N88WVvcZfD0JVmNI3pOQmhxzyN4dIoQe/ZlPX7mml6qvpEtLevkFjTp7VeKSzsI
	 F5rY/syn/pigoXIpPqN5yjGrrNt6ixj8PaTWKedtpUHJbtOcrfJeJyljattF5QWqx4/kI
	 iscODCk2bDAtl7zA3IQTV45kBnbQ/PvpH9ubb1oLSTZwCRLAigVsMQFAzhhzyDin/d6Q3
	 SCm1aVme4fUzdYL96MvTqqm4QRR3hrUpJBtS4CG2nFZSyi2pZloq/2NVK4QVyULm2JecF
	 xyjq15W+qIQ120mK1gABk8G/sxtvB6/c7vdzoSbIXqF3NzyOzSIoB2dpKBuBNj+ZpXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=f+k7dZ4s1baByZQeB0Abz1V5buIeHZEaLOxf+Ip8ns4=;
	b=CauhP/z7cFHF7F9dkfkFkXp5rINCj0rGybp/SS6xUiEB0zF3LhNO/FdfwlySJpA2AAJx
	 WKUsaxX55Ege59pzmJcf3PxpJC6hkFcTGwHqbGHd7XSyvHtw4M7QDeAV0WzfczB4jt0yh
	 oyJSv3mTs9z9eqGegupZqaWs51DPEu+2KrOiKymdI9ICUCiRXaQGTf4nYNG6cqipTn88v
	 hTBa1Z2mu9rl2gcFFOior8hSeeDSPYRiaZQn8vcN13TXeAA1Xna+6ITFHbS5SRPxGBq3/
	 T0vdHhqGX7Y/vp/oZtvPHG5PZXUeHqb26lQrPTZVe07zkxFxgnbV/+5ExhE7Enzd+Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=Mx4DlfI0;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3EFF606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 16:26:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3EFF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=Mx4DlfI0
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94c649bfee7so315555585a.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:26:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1797870387; x=1798475187; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f+k7dZ4s1baByZQeB0Abz1V5buIeHZEaLOxf+Ip8ns4=;
        b=Mx4DlfI0s4kigVqeK0HUXN/9xbARWjqlxexsMi9wUpuzNpWH+mRtahh3CA0ftxqOoU
         PXR2V9ZFJMk80Qdza1FR7ulrFN560s6OGUBBySL5GO5rnl9zuQfI/iy+rvbw1lNs15j6
         2+Voos0BmC5+CMwFw0x9Fd5KFvKFgCumyTAuDKT8ed4Elmw8fKAAQ1u0M5deIqQeTJ98
         owBYTk/1yh7DJZBEQZtpnz/vBk7IflJHAYDgcCeBjcM3spcU1CUn58oD2xGTU1w5uy2Q
         uBPKAyL+J5GAf7wE3met1+3rHHuQd3/B+REAgcINvfm7zjFLr2bbY7HuNXDKrwhk3HJw
         ty/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797870387; x=1798475187;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f+k7dZ4s1baByZQeB0Abz1V5buIeHZEaLOxf+Ip8ns4=;
        b=n/CgcMmyuTSJW7JhHxxZTVwSK1nUr08X1N0SDWRqRD3dH8VFHoJLyvGP2r9bITKJ99
         lvV165htmWexz2lD6ZIv7TlXushUmoOKW/qx9pXPHfD9lYg31VJj+UfUOdEML3T1MK4N
         qkm1aLFUgEldKOxKRit5Uwu0wNZ7FOIvsiQz1ahzApmKEfw3kVZc/UjM/MgpqZaS0cBJ
         xa+yT31cemq84mL1VQus4fqwYKf+h7kfg0E6t7I1MfigwallyXGeEuFdB3Qg81FTyytc
         +00k1kmjcdNx2I0c+Kq7e8FRb30tNoAPpR+dL2olf7w3ksNhsAp0OpktK5uoQkXH4OTz
         rDBg==
X-Forwarded-Encrypted: i=1; AL+hErFZWhIAt/vZAoh4YLc7TF6zZKGomphVmFKoc4QXsSySYUEMoqxEiWWkaM7xERzJOqxrmlO9YFdk0xK26X0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzpmPsHn2HiHlAAb5Q15xNCm4mHHlc7V0R4kUm6XlvnVhM8bJL
	EKdXbwIOjMN6COZIYBeG/DbQaSgW2FwU+/w6c0gA0ebqePzpFTYa2js9mKBBiVFUaw==
X-Gm-Gg: AZFdTZfSCd0r0ZS/fwZb0WwzW0HSm/r8Dr3scyPtD5yoAl5X6eWKxX1D4H6KX6cnyqD
	QORWU0hRtE2hJJOHyxSLLVHOEjMEIHWOG6GHpBMvm+D1RmaGrsrd8v2fw86TWLL/j0alf3hfhpR
	8+TKvMDWL3oaruiDr4dfegLeoeC5XEVk7sltHhJ9ZJfSVJ4fVU34mzwjYrEodm588ncqxElue2v
	uz+tBgK6gxhGFaD4WpKImTC3zt09RuMWf/hjBvhqi0aieS/PSFYMnL+36Hk6gIJndz1b1+vvi5L
	7tqzvgLt+qUS+U197+afwCfF5I/00i/6sJpc3C4mCcKzj2pCuvQdykwA0YVQ3l0IZ4xhHBID5F6
	sm3SIR6UA75MYymiNENG90nEwn25fyaflFlpJzBswIGZqRmxAlAEKUkhVtUIngQ5q8k69Se1IGm
	MTtfAWA7rqSd2UrYAobKIkIssUbiBX6GXcZTRZ3CIYYPKGmYrRugpnBniFaGAs/8+RGh0JSjkMX
	zFmXt5PVADPFv/OQTHE0pt1vRntZrUoKMh+xlCMwej71NeD4rBcQoGNHdhk5zl5K0Ox0n6GcreW
	WcKDESuF+P2k5zpLwiIGmGT8FR2FQce/mAdfkDF/dtxkSgjEPC4eKIkZLcUEmwu4nVXO17h4f78
	qghkLF9kIrsc47Gpihw==
X-Received: by 2002:a05:620a:414f:b0:94a:c232:5bf3 with SMTP id af79cd13be357-951dd4bc941mr1482786285a.48.1797870386452;
        Mon, 21 Dec 2026 08:26:26 -0800 (PST)
Received: from rowland.harvard.edu ([2607:fb60:1011:2006:2008:aeb7:73d7:d8ff])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9527177d31bsm511601485a.9.2026.12.21.08.26.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:26:25 -0800 (PST)
Date: Mon, 21 Dec 2026 11:26:23 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Krystian Kaniewski <krystianmkaniewski@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>, linux-usb@vger.kernel.org,
	Andrzej Pietrasiewicz <andrzej.p@samsung.com>,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	syzbot+da381387152f0dd8bedf@syzkaller.appspotmail.com,
	syzbot@lists.linux.dev
Subject: Re: [PATCH v2] usb: gadget: f_mass_storage: use kern_path() and
 file_open_root()
Message-ID: <b7c77bd2-766c-4535-976b-08fa08af6c1c@rowland.harvard.edu>
References: <20261221145516.1166281-2-krystianmkaniewski@gmail.com>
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
In-Reply-To: <20261221145516.1166281-2-krystianmkaniewski@gmail.com>

On Mon, Dec 21, 2026 at 03:55:14PM +0100, Krystian Kaniewski wrote:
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
> file_open_root() instead of filp_open() and released with path_put(). The
> type check of the opened file is kept as before.
> 
> Fixes: ef0aa4b92cf1 ("usb: gadget: f_mass_storage: add configfs support")
> Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
> Reported-by: syzbot+da381387152f0dd8bedf@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=da381387152f0dd8bedf
> Link: https://syzkaller.appspot.com/ai_job?id=51bc4b0c-018c-49b6-ba27-c5a411bdae5b
> Signed-off-by: Krystian Kaniewski <krystianmkaniewski@gmail.com>
> ---

I don't understand how this change improves the locking situation.  The 
original code called filp_open(), which has to go through the steps of 
resolving the filename and opening the file, requiring the sb_writers 
lock.  Your new code splits these two steps into kern_path() and 
file_open_root(), but the same operations as before are carried out.  

Why doesn't the new code also require the sb_writers lock, given that 
it's doing basically the same thing as the old code?

Alan Stern

> Changes in v2:
> - Restore the file type check after opening the backing file, as requested
>   by Alan Stern.
> - Keep rc initialized to -EINVAL and use a separate variable for the
>   kern_path() error.
> 
> v1: https://lore.kernel.org/all/f403ecb8-069a-4a9a-b676-70d8f92c872e@mail.kernel.org/
> 
>  drivers/usb/gadget/function/storage_common.c | 21 ++++++++++++++++++--
>  1 file changed, 19 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/usb/gadget/function/storage_common.c b/drivers/usb/gadget/function/storage_common.c
> index f026cb714ee1..4251108e5109 100644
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
> @@ -182,21 +183,37 @@ int fsg_lun_open(struct fsg_lun *curlun, const char *filename)
>  	struct file			*filp = NULL;
>  	int				rc = -EINVAL;
>  	struct inode			*inode = NULL;
> +	struct path			path;
>  	loff_t				size;
>  	loff_t				num_sectors;
>  	loff_t				min_sectors;
>  	unsigned int			blkbits;
>  	unsigned int			blksize;
> +	int				err;
> +
> +	err = kern_path(filename, LOOKUP_FOLLOW, &path);
> +	if (err) {
> +		LINFO(curlun, "unable to open backing file: %s\n", filename);
> +		return err;
> +	}
> +
> +	inode = d_backing_inode(path.dentry);
> +	if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode)) {
> +		LINFO(curlun, "invalid file type: %s\n", filename);
> +		path_put(&path);
> +		return -EINVAL;
> +	}
>  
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
> 
> base-commit: 190437dbf86ed6ae20b8d57d45f9c559c49abfe9
> -- 
> 2.53.0
> 
