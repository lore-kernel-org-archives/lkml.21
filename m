Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814958;
	b=XwuEEElch/qyy/MGCdNptysFPABkxzsg5xIrZp0lsRTeNhKoPkTO8mtiMZBn2X1Jk8Re
	 /pZSEQobKJS/6v2/gJXByJkRAv9LKRRGJEEyydHu4W3YWLbwyK5JYCkfxyBhqVFKe3sZN
	 J9BgnZ9kCUIzFOqvEReTeyV/CtD4O7F7tXiDhrQzaV7PVk1613pCXccX8huCXFXLsmO2o
	 1+N8fWe9MCDya54R15un9yIMhxjauLusiZvdWdUhjMbJ+Ik0f0RztBnQEC/9aJCYBD9qp
	 X/i1olU/E8adDwZ1Dba8LH5bwwXixX2dtu5zMcxJqPuQ7Xxl0Dpithe0xlLkG02vPFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814958;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ClA//HlM9lc+rINESrkwTH3Z6VGp+i6KsJXhOI8DBW8=;
	b=1Jiu+9I9pBxdHUF98XwwR7zQDxw4rMYJI/tF02RZ9nglmfXURBzcVPZ5XCl4iiFo4JTq
	 48CSpe48/ZdWfPIrvTaIKjNIIdtg4JW4UwSwWiHeFW+HnYiq7FG+NVdS0nFd4u0uroxBR
	 g1EVLVHmMRVRHRu4jIHifk8QvClQxGCXMBSy/LEjCSqKq25Z6XU4/psqZ1fPKfS3794J5
	 /VSPXoZY3+hErWyso8XP8jAWZCx4WltvvpAVyiRXPxWhOm+vlh/76lir6/kneiBqyp3Nk
	 tC1+HTIpNNPEvXTGUouDPHE0RpHH6VDsV8MAbpzGtwPrI7oqx09p21IJSWq7uWREHAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=cdVnFfPL;
	arc=none smtp.remote-ip=115.124.30.133
Received: from out30-133.freemail.mail.aliyun.com (out30-133.freemail.mail.aliyun.com [115.124.30.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D12E9606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:15:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D12E9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=cdVnFfPL
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796814954; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=ClA//HlM9lc+rINESrkwTH3Z6VGp+i6KsJXhOI8DBW8=;
	b=cdVnFfPLMFzFLBpTfAdKSO6/4P1WzX07NfM8CMNHaUuZCbQrySlcN+Sfus+8aj1xOMV99RujZ1YoIClAnPDcS7OvVIzCJEwaEkFXgX/KW0rbSItYyg12CqpU+fnFbd8WoQntVMCrkrqPO/ARB16ZuyxuL2zRzdp9QScdup6qnOs=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R321e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XGtXRtl_1796814953;
Received: from 30.221.145.119(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XGtXRtl_1796814953 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 19:15:54 +0800
Message-ID: <8f9d0863-14ea-44a5-9a5e-92eaf3b2245c@linux.alibaba.com>
Date: Wed, 9 Dec 2026 19:15:53 +0800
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
Subject: Re: [PATCH v6 03/12] ocfs2: reject xattr bucket entries that overlap
 the header
To: Siddh Raman Pant <siddh.raman.pant@oracle.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Heming Zhao <heming.zhao@suse.com>, ocfs2-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <cover.1796639284.git.siddh.raman.pant@oracle.com>
 <9622f0dfeb3e0fe9ba2bbeeaeb2e513c64964f61.1796639284.git.siddh.raman.pant@oracle.com>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <9622f0dfeb3e0fe9ba2bbeeaeb2e513c64964f61.1796639284.git.siddh.raman.pant@oracle.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/7/26 6:28 PM, Siddh Raman Pant wrote:
> A bucket stores the xattr header and entry array before the names and
> values. The bounds check allows a name to start inside the header. If
> the name is empty, its value starts at that same offset and can overlap
> xh_check, the field that stores the bucket's CRC and ECC.
> 
> OCFS2 computes those check values over the whole bucket with xh_check
> cleared so the checksum does not include itself. To verify a read,
> ocfs2_block_check_validate_bhs() saves the stored CRC and ECC, clears
> xh_check in the cached buffer, recomputes the CRC, then restores the
> saved fields. The caller holds osb_xattr_lock during verification and
> releases it before validating the xattr entries.
> 
> Two readers can hold the inode and xattr locks in shared mode. While
> one verifies the checksum, the other can read an external value root
> that overlaps xh_check and see a zero cluster count in place of the
> stored CRC.
> 
> Require each name to start after the entry array before computing a
> pointer to its value. Use the bucket-relative offset because the entry
> array can span multiple blocks.
> 
> Fixes: 2cf82b46d5e4 ("ocfs2: validate external xattr entries when reading metadata")
> Reported-by: Sashiko AI <sashiko-bot@kernel.org>
> Link: https://sashiko.dev/#/patchset/cover.1796465362.git.siddh.raman.pant@oracle.com?part=3
> Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>

Looks fine.
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>

> ---
>  fs/ocfs2/xattr.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
> index 2d32cba2a36f..d9ce7a79a92f 100644
> --- a/fs/ocfs2/xattr.c
> +++ b/fs/ocfs2/xattr.c
> @@ -1280,7 +1280,8 @@ static int ocfs2_validate_xattr_bucket(struct ocfs2_xattr_bucket *bucket,
>  		if (ret)
>  			return ret;
>  
> -		if (name_offset >= region_size || block_off >= bucket->bu_blocks)
> +		if (name_offset < struct_size(xh, xh_entries, xattr_count) ||
> +		    name_offset >= region_size || block_off >= bucket->bu_blocks)
>  			return ocfs2_error(sb,
>  					   "Invalid xattr bucket %llu: entry %d name is out of bounds\n",
>  					   (unsigned long long)blkno, i);

