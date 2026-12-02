Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170203;
	b=wnXJwgOZY8J0kWSVXqmWkrppCtcOB4+MbPnM+GwiVoIc9uCrAdMrjinvY378u0kz2OMt
	 NloIRLrfeI08WRIRnX4X+u38UQbLF/99rKtJQVMFmi4Q1VZrmI0eVl711LaufDbZ27lnz
	 GLGk1vAXLpZIzIc5IvGG93GGtg6DsYNRRMxyyj/eEbHTsH1vlSTe0BX/gityEMznVN/UQ
	 5NdVbkyg4gjKWLYU7jNGEashOf1Wel0dVHGzsjfG++778RBpHizsuNC0V/j0NUQt/CB1N
	 7riFmKr4jsMPyBNxjWp6CqI1m1J2Hz9SKcMjdL+e57S8I9vh8S4iMWP96xLxWsQTcQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=tvXAVtZ1/++FUqJHjDTaZDvaQN14X4trtHnx7w8DNXo=;
	b=ld51P3/mMt1qvVxkFAG1pxMD06DcYgqqicsCg7+3R01P4CFTbgsbn5F3hTvAzZqTmwOv
	 UXEu0txSvmbzeEWpUaXG5/fFw+WCfIfhGn6LqmaE2E236UQaxN2zTJEDeKDIyTpuE9c1M
	 hMeeXmKUddIeG0RlIEAAiGjPtGyyfcFp2I8F5aU90v29Hxpy6uvOs+PoC/AVPj9oLKW/C
	 rdcJaWUYa/jafx4t1XW+xmG8Ygo4bBDgik1riJN8Bo+3dDfiPe2oZ86CWIgDAeoEeAXwa
	 rrQONm2M/rbn2TX9BY6OBxP9/1vb/AnIEArDJCu3bhc7jlVqL/bRZnmbqUHNeMKl9IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TX5GbX+I;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA0D0606A327
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 00:10:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA0D0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TX5GbX+I
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f04fab527eso92745915ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 16:10:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796170202; x=1796775002; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tvXAVtZ1/++FUqJHjDTaZDvaQN14X4trtHnx7w8DNXo=;
        b=TX5GbX+I4+8xx5bi60EnHmFtu8Cg+HDP7x27clPGGZaVrhzNu0OcKSkxB+i0u9J/hz
         ikAtKCNit0zBuwxBkKm8TbCz60+tqAukieJ3+DYBW+eGNe5g2PwOFgrFQXfVSNv6OiPh
         CV9ayP8MWLDh+u12MVewfjzrF08H5KrAeZWO5EFTQQ9SVCIbowmrhnx8C3nqAVpqS1Dq
         ZF5YK3biowabXJ26ooQr6XKdp9Ci8VKiUy0QSqla6eRP6luGZPn7a3fSukQfvmrpC67H
         eY+yrw0YGDPAPFdaNFuuIMCzVBPBZxnhFILXTbY+TWActMwzu2+9pRy2X11osBP394KF
         7LdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170202; x=1796775002;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tvXAVtZ1/++FUqJHjDTaZDvaQN14X4trtHnx7w8DNXo=;
        b=lN8p8KypV0XrWcpGETBPgdIr7y1pTsG6bxyZD+d5b7KvY8zuNFpp6pUVD3KLKYHXbE
         Zpu2xd/v0y10qIaBrwPUWSh/XG1MX4id80IPw/LTqBlbDlAdRgSM5j76BSzjVpIpx1w3
         tABrjSWCmTNlD0zW5bxjy0VAT4ud1ABWp4C/TkV2X3LMzAQiPagKLYKqNc813OBLDa1q
         cXy+1yzDyTLHA4wIUVXNx0cutM+fDC/W5IYILVdF4MwaK8qmNdBSsTq74uZAvx7mE0aA
         J4BgsA5KGnCcCoHD6aCiONBRTuT8tkpX+enEneAfnioBlvL1JaQX2iYshz2s8qWjdDLR
         IPew==
X-Forwarded-Encrypted: i=1; AL+hErGlbvN7Wf5srFBU4500JC8q21hEpTbiol4fPxZsvSIasnCimCWlsT2ZoWeRAX3UhzaTFTyid2C2GQsVHGQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z907HRSQW+/+YfZjTLcF+TDOAoz0Idgygw3OVnf7Dg8zw5SdKyB
	iVfpOvnDOgu44E+OY4MItVUDeenx5HE7s5Ce6ORffZxa0Gk6XA98cWxUskRot0ls
X-Gm-Gg: AZFdTZcrtkpN2Hw9odPpP+ZGoQfm1x1RDLpahI2p5P+Xfv2FLJFR3alp0znVQc3WYSA
	57Amqr24WCtn3nxhpE0ATVk8QuAJ7+Og05b7qDqu5fmFG7wezKIygS/6wuU+EbF9/vFFwOrGywC
	X9rb71+HoNB1CEWfvhNl48vm78IHWXMx8cddZqcq1+uWTbt7jGmUgHp2E/+7T8J6AY9kPjkxZn/
	WZakAscTNVmgreLZw/ryonRMpOagVTOcBPbd6ItniUP45vqZJH8kqbi3tkBkjN+DgV0odSU/MMa
	SJL5U7NtGaJYg/nOQSYq94WeP0np90cMBAhO1P4Xx6eIxPihTattpL22Fnb4VFcoESusdavkyLX
	olhvDfbl3jlmWP9wqy+7Cr44vosLQMu3xDLiCGw0k5AnB43nqJ4ayoBqSZr0B32S9KaPITbXeRI
	ODqmU7yvcZdkITima9NqYUazmi5vhEIk4I++ebRa1mee3v3OKVdnCveD+4b4OpP0lHTVNFpaBQc
	QupXkGj2UmZLMfc6/gPPfzqTDb5S4A6yGSKmCeaOI/LjPTaEmRfqG2n0dIA4L1lbYfGQYlNX6KA
	Lx3AtuU0dO62JsEvHKtl+ffGVkQgOORKhRjvm2E=
X-Received: by 2002:a17:90a:ec86:b0:3b4:889:883a with SMTP id 98e67ed59e1d1-3b41c9bacbbmr41067733a91.66.1796170201959;
        Tue, 01 Dec 2026 16:10:01 -0800 (PST)
Received: from localhost ([27.122.242.71])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm61617190a91.3.2026.12.01.16.10.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 16:10:01 -0800 (PST)
Date: Wed, 2 Dec 2026 09:09:59 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Hongling Zeng <zenghongling@kylinos.cn>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org, Baolin Liu <liubaolin@kylinos.cn>
Subject: Re: [PATCH v5 1/6] ntfs: mark the record dirtied by a resident write
 in iomap_end
Message-ID: <aw9h10sSQyK73Gnq@hyunchul-PC02>
References: <20261201111321.747420-1-zenghongling@kylinos.cn>
 <20261201111321.747420-2-zenghongling@kylinos.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261201111321.747420-2-zenghongling@kylinos.cn>

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index ce916707f69b..920a1aa917fe 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c
> @@ -691,7 +691,8 @@ static int ntfs_write_iomap_begin_resident(struct inode *inode, loff_t offset,
>  	iomap->inline_data = kattr;
>  	iomap->offset = 0;
>  	iomap->length = attr_len;
> -	iomap->private = mrec_ni;
> +	/* The record can be an extent record: let iomap_end mark it dirty. */
> +	iomap->private = ctx->ntfs_ino;

Could you trim down comments in this patch?

-- 
Thanks,
Hyunchul
