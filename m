Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814868;
	b=S26emINx8CF9jRz7rSqIXyPTRaQpT+pbidbO7tGHBeJNkQhlEXeTgu4zNKEYwisBv5aV
	 a4X0eWY+ckFKV6cKkfZuf5bU4vM22rY3jjGBYrljj3aRP4Lhwpo5dFch3BQ3f12cAO2qo
	 r12kzdJhgV9WAyKZpBZNYft6RCNKgemY2G8f+h+JeYIqxd/C641DAWIwtzUDx/yOTHLHB
	 S1N51AuUsFaHI5SPsvRUtLQA3Qdmuq3/y6XAuoEZa7EGfalBXqaA8jmiI39r7A44XjAdF
	 VXlKniMyiaYt6xz2hT0qQKkGFUO/X50w5SByO4OlPDm/MmPfybHpaWjhzCaQ4hDPTqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814868;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=qmQw0S8UvCnAhO/PhM2RWfmg+Uql5VUEVZq8fsUvECc=;
	b=GtwyA8oD1x6rCQ2adbk8cJR6uvZO6Hx1Jk9igN+c4arDuOSg9WoQ0xNVYrj2O0WG5nUB
	 E0g0Vayv090LlpQ8rOYIcmVXKHB3434ri2qWLOngKlNRGBBAQvVuFskiPOWMp/c6Tv574
	 4M+JOcmk3zMacNE6WmsfUmKCZMqBm5aYMmHW3xBEE6d14V5JeLx3MJp3i33Qb5T/hpTfh
	 0H/G+d3Zz6fve+LlAJpdPrQV+8A2xKRGtYj7ev2ZKDPHgD56u2oE1sdCosKZY1XyWGOvm
	 m2CIgioKzqp04o6UCINSioa24QwN3n9QiXEjFpS7h0bB8q6gnWeNQdNRw0JHmU2CIrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=htEr2wpX;
	arc=none smtp.remote-ip=115.124.30.98
Received: from out30-98.freemail.mail.aliyun.com (out30-98.freemail.mail.aliyun.com [115.124.30.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3BFB606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:14:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3BFB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=htEr2wpX
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796814864; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=qmQw0S8UvCnAhO/PhM2RWfmg+Uql5VUEVZq8fsUvECc=;
	b=htEr2wpXEG+gJogVui8Xp8PyUUHAZlQLup9YZWZhlsf/zllZsS/ZUtfN+r3u2oURF6FWwz/Ll3fGDcipGws3ji78r6evClkwwhWv45YqgTNYD6wzIepqlfwwysaeYIzr75DiOaniDS53IKiQnVfr3alaqwlC9J+d8iWCnZEzqYY=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R861e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XGtapJk_1796814863;
Received: from 30.221.145.119(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XGtapJk_1796814863 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 19:14:24 +0800
Message-ID: <e21da204-7698-41f0-bada-097034f72693@linux.alibaba.com>
Date: Wed, 9 Dec 2026 19:14:23 +0800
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
Subject: Re: [PATCH v6 02/12] ocfs2: reject xattr names that overlap the
 header or entries
To: Siddh Raman Pant <siddh.raman.pant@oracle.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Heming Zhao <heming.zhao@suse.com>, ocfs2-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <cover.1796639284.git.siddh.raman.pant@oracle.com>
 <0d95b1d8347518cd331816fa06991981bb7c3e0b.1796639284.git.siddh.raman.pant@oracle.com>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <0d95b1d8347518cd331816fa06991981bb7c3e0b.1796639284.git.siddh.raman.pant@oracle.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/7/26 6:28 PM, Siddh Raman Pant wrote:
> ocfs2_validate_xattr_entries_flat() checks where a name ends, but
> allows it to start inside the header or the entry array. A lookup
> can then return entry metadata as the xattr value.
> 
> Require the name to start after the entry array and before the end
> of xattr storage.
> 
> Fixes: cf1d6c763fbc ("ocfs2: Add extended attribute support")
> Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>

Looks fine.
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>

> ---
>  fs/ocfs2/xattr.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
> index 5fc71934b069..2d32cba2a36f 100644
> --- a/fs/ocfs2/xattr.c
> +++ b/fs/ocfs2/xattr.c
> @@ -1128,7 +1128,8 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
>  		if (ret)
>  			return ret;
>  
> -		if (name_offset > nv_limit ||
> +		if (name_offset < struct_size(xh, xh_entries, xattr_count) ||
> +		    name_offset >= nv_limit ||
>  		    xe->xe_name_len > nv_limit - name_offset)
>  			return ocfs2_error(sb,
>  					   "Invalid xattr in block %llu: entry %d name is out of bounds\n",

