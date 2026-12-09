Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820348;
	b=cYijt0KlqMMJmNrLFIzAa9jy/4acr+qhIFj+9qTGs1BJwLYvI0yAXDjzFJMNSnndmOFb
	 BVm/JCUpULl80jqVJ4jvxhNeCwR8tlufrketaQXFlzFEmutp7TuPg/ACNuzwYPELx00zH
	 DrzesDjVyIf6UxL3CfX/VgViEPx/Yw5waolK1Kv2BQ7i/QL6icR246dlE1peE+qzMpOCz
	 gPHoR/3tQ5AYXyr+J90xGjX3T6iJELAG5quI6n9oHfrMPUf1E3KgMO81gpHusezDBv0eQ
	 cW9wwUphrhzy9BsxgFmoD1rW62b+/CVy9/8ZlsrlxRxMe0tT4MzVbbx3v9ApVOXQSXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820348;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=x2dAjfjbLCJ47IXSG1NsgwbrlamxB85tiziaTFu7h3A=;
	b=tDAQ1qI/sT29pLcNxxYdjRUyKX4PBIHYGLaxP8lkax+Ktd4EGmYtYK5cuVyOUuh9iWS0
	 L7mS7HR+B7OZxhtcKl8CTeR2CzcvRsK3jwZV1/cUXVtkcnyK633CACAd/kyHSggoRgnUx
	 ZNBQzVTfQLISlCRpvtqk9FfhT0D3+MlDe9khBwjbgNHqwpTN63UF50Wqp25tUgL5DI1xu
	 kvuHAn/mjA4iyagFF1kPkSuTgg8etaawLhwmfI1P9M934jtIixOZxms9Q2d6nqA5BZn7K
	 Zp8C2+t9c2ZQIkqoWfkWlLQDgziL2UwbWClSNxKTqpozYIq7LVtMe2ckvcQ2bXXl8kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b="qJY/o5cC";
	arc=none smtp.remote-ip=115.124.30.98
Received: from out30-98.freemail.mail.aliyun.com (out30-98.freemail.mail.aliyun.com [115.124.30.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97091606A338
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:45:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97091606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=qJY/o5cC
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796820343; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=x2dAjfjbLCJ47IXSG1NsgwbrlamxB85tiziaTFu7h3A=;
	b=qJY/o5cCWxvw3s0qk9KeinJnq+fOolgXL4fvPGOP16wfj5djbr+tz/LGZe97U+0lysD3EZQaqb8cF5nus13zL0DqD7xvK7giitnfa0uLOyJx/yGUIfVk7fH4lfZ+JoUmdkk5nTsKjij9FPHRKsw/KkVEsp2zWHyRw5nMUZPGbkI=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R711e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XGtjHNI_1796820342;
Received: from 30.221.145.119(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XGtjHNI_1796820342 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 20:45:43 +0800
Message-ID: <046779b9-a9cb-4226-bf8b-3ee9c855d15b@linux.alibaba.com>
Date: Wed, 9 Dec 2026 20:45:42 +0800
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
Subject: Re: [PATCH v6 08/12] ocfs2: reject misaligned xattr name offsets
To: Siddh Raman Pant <siddh.raman.pant@oracle.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Heming Zhao <heming.zhao@suse.com>, ocfs2-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <cover.1796639284.git.siddh.raman.pant@oracle.com>
 <2a314892102ebc7047c10032afa30679c432a155.1796639284.git.siddh.raman.pant@oracle.com>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <2a314892102ebc7047c10032afa30679c432a155.1796639284.git.siddh.raman.pant@oracle.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/7/26 6:28 PM, Siddh Raman Pant wrote:
> OCFS2 packs name/value pairs backwards from the end of xattr storage.
> ocfs2_xa_block_add_namevalue() subtracts the aligned size of a new
> pair from the lowest existing offset. If that offset is misaligned,
> each new pair inherits the misalignment.
> 
> Check the alignment of xe_name_offset relative to the end of xattr
> storage in ocfs2_validate_xattr_entries_flat().
> 
> Fixes: cf1d6c763fbc ("ocfs2: Add extended attribute support")
> Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>

Looks fine.
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>

> ---
>  fs/ocfs2/xattr.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
> index 5eccad5ce0ce..572994321762 100644
> --- a/fs/ocfs2/xattr.c
> +++ b/fs/ocfs2/xattr.c
> @@ -79,6 +79,7 @@ struct ocfs2_xattr_set_ctxt {
>  #define OCFS2_XATTR_ROOT_SIZE	(sizeof(struct ocfs2_xattr_def_value_root))
>  #define OCFS2_XATTR_INLINE_SIZE	80
>  #define OCFS2_XATTR_HEADER_GAP	4
> +#define OCFS2_XATTR_ALIGN	(OCFS2_XATTR_ROUND + 1)
>  #define OCFS2_XATTR_FREE_IN_IBODY	(OCFS2_MIN_XATTR_INLINE_SIZE \
>  					 - sizeof(struct ocfs2_xattr_header) \
>  					 - OCFS2_XATTR_HEADER_GAP)
> @@ -1226,6 +1227,11 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
>  					   "Invalid xattr in block %llu: entry %d name is out of bounds\n",
>  					   (unsigned long long)blkno, i);
>  
> +		if (!IS_ALIGNED(nv_limit - name_offset, OCFS2_XATTR_ALIGN))
> +			return ocfs2_error(sb,
> +					   "Invalid xattr in block %llu: entry %d name offset %zu is misaligned\n",
> +					   (unsigned long long)blkno, i, name_offset);
> +
>  		value_offset = name_offset + OCFS2_XATTR_SIZE(xe->xe_name_len);
>  		if (value_offset > nv_limit)
>  			return ocfs2_error(sb,

