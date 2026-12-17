Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797473750;
	b=zh2X1yt1zTnD1VPn08YcO6+VanXdQfTqldNm13owPPb91zdrz4fLOZENvD5snvl7Kea8
	 GNAIy3dbCv2f1L5iQjsK5sVRDReH7itGqT1oNZK6RAgu6tm72WzW7rAe4xeuHhGFdv5uw
	 g1mbpEdf6V856PznedkDHkBDFycBbds1nCx8H/llIuAsyeqcuFcIPTnN8+sf41nkfeDE2
	 COj2A06QyiWDwfkbBu2177kp/v4rlNvlGTqeUi1ShzCemg/yhyO5afcYxzIReKhuI+ilr
	 s/aOBpiKUvxmRfuAhBH0flVnKIBHwX0MvzalDMDkkVk5wjapoIVMmzyBmsG35TWCmwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797473750;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=BIpXBBK+2lYTssrphDb/GtDIeYycSC4Eo3SSfcEzoNg=;
	b=34R8GN0eaUuY1u4q2irA8bSN6HAwVAArkVbt0XM26JbrGbqT4SgH2N7QJP7rErRIZDow
	 qgnzD01CXb68hqejPtyJIXFnMcNhPRCpAuul3AsZqXcKXjToAhkyORBhzlWf3CpkXhPx/
	 q9juKy6RIb92+/Ffy4/F7OVjIkGPGos3iq8fWnc9deJSCGCwHCf4XZUgbRYxgRFdwnp0w
	 AgDMNSH/O/+XBSf6C9vWyH5+UYUdHMwM3sN0m+094t6S6KdCdaX6/3kEt0SLVsuj0PPY3
	 iu8wE6ysysQyWArMFnU48Wl6HOqffbwLjejqvHMJZDdkWFEPV5bc9zN325UmRqrn1VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=WvSw2wMU;
	arc=none smtp.remote-ip=115.124.30.118
Received: from out30-118.freemail.mail.aliyun.com (out30-118.freemail.mail.aliyun.com [115.124.30.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF8C0606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:15:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF8C0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=WvSw2wMU
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797473746; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=BIpXBBK+2lYTssrphDb/GtDIeYycSC4Eo3SSfcEzoNg=;
	b=WvSw2wMUPis0jknk5/yAK5ULohrciQ1tGITbBdonxW0qrTTeEUyYjiwGJT1gWKoNlrxib571RzszWkSrCWZAVMRoEcYcOg7E0Ioo5WbfrRiHrdntgxAqvH23vFGiYBmM3CF14R3gDcEbPXDCi2kYtGI/sBFSkkokO0orW4G5j2s=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XHa9pJg_1797473745;
Received: from 30.221.145.171(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XHa9pJg_1797473745 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 10:15:45 +0800
Message-ID: <128e4ae5-74bf-49a7-883f-c2f871ac901f@linux.alibaba.com>
Date: Thu, 17 Dec 2026 10:15:44 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ocfs2: use the on-disk size of an ACL entry
To: Josef Bacik <josef@bacik.io>, Andrew Morton <akpm@linux-foundation.org>,
 Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Alexander Mikhalitsyn <alex@amutable.com>, ocfs2-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <20261215-b4-ocfs2-acl-size-v1-1-e80723f82779@bacik.io>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261215-b4-ocfs2-acl-size-v1-1-e80723f82779@bacik.io>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/17/26 4:17 AM, Josef Bacik wrote:
> ocfs2_acl_from_xattr() and ocfs2_acl_to_xattr() use sizeof(struct
> posix_acl_entry) for the entries in the xattr, but that's the in-memory
> struct.  It only works because both are 8 bytes, and breaks if somebody
> makes kuid_t bigger.
> 
> Use struct ocfs2_acl_entry instead.  No functional change.
> 
> Signed-off-by: Josef Bacik <josef@bacik.io>

Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
> ---
>  fs/ocfs2/acl.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/fs/ocfs2/acl.c b/fs/ocfs2/acl.c
> index 801a2f56ad08c..95bae30a3c30b 100644
> --- a/fs/ocfs2/acl.c
> +++ b/fs/ocfs2/acl.c
> @@ -38,10 +38,10 @@ static struct posix_acl *ocfs2_acl_from_xattr(const void *value, size_t size)
>  
>  	if (!value)
>  		return NULL;
> -	if (size < sizeof(struct posix_acl_entry))
> +	if (size < sizeof(struct ocfs2_acl_entry))
>  		return ERR_PTR(-EINVAL);
>  
> -	count = size / sizeof(struct posix_acl_entry);
> +	count = size / sizeof(struct ocfs2_acl_entry);
>  
>  	acl = posix_acl_alloc(count, GFP_NOFS);
>  	if (!acl)
> @@ -66,7 +66,7 @@ static struct posix_acl *ocfs2_acl_from_xattr(const void *value, size_t size)
>  		default:
>  			break;
>  		}
> -		value += sizeof(struct posix_acl_entry);
> +		value += sizeof(struct ocfs2_acl_entry);
>  
>  	}
>  	return acl;
> @@ -81,7 +81,7 @@ static void *ocfs2_acl_to_xattr(const struct posix_acl *acl, size_t *size)
>  	char *ocfs2_acl;
>  	size_t n;
>  
> -	*size = acl->a_count * sizeof(struct posix_acl_entry);
> +	*size = acl->a_count * sizeof(struct ocfs2_acl_entry);
>  
>  	ocfs2_acl = kmalloc(*size, GFP_NOFS);
>  	if (!ocfs2_acl)
> ---
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> change-id: 20261215-b4-ocfs2-acl-size-1c9b1ed8084c

