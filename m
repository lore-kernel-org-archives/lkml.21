Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798170369;
	b=0EvUfVgFuycWQbj2HAOSnmC0tOrbq/mqZBBZ8PZlF1JHQY2Kn3p8tctdVX1GIffftJr/
	 pwPOIX1SEAQCciNYbqJO8PFp+6UK6UbpkzO4fc18E/c9ph6TsUkHvHHcZRDoUYN+NQ0a4
	 eMIVuT3bQ+xdSwI7fgtZnn1V4b68ehyD0TJV/OhxjXh5D8IEgksoCp250Qu2pYQqivLFZ
	 HqCNERobWZd4EhtaL5JDTQqQdX7+0bhYTG7gMR16ft1MXy67MWKd1C/0A1tNvm5GKwxXh
	 UJYuFScWAS/hqCPXeNtCYP2GFOJ5GVPruz7oJigQ4iDG8WPWt8I/4yAOPUZhRPFh98A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798170369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xAQjVZ3ZzJ3CcADi7dLsIN4UGryMa48rr+dEX1NIAdU=;
	b=l0tBvXvjn9zIOs6UE9mzwa4d1JJPqLLlEZ8NNw/c7f2tX7dhUKKLH1LNQGDEMKaF326A
	 JKYn7kRyPM7rJsGLPCD/cQLcCdPD8gfxzXAijZXfnP8nC6exoEqtSYDxV9+Vm0XuKPJwH
	 87dUI2j7mh0oC01p2sHSPJlLIHRIcYrukS47ndWWJtUU3Cia4gY2WdG7TqIoSI9ifsVJw
	 GPEMtMr/pMpq+TnxaYkVwb5D1tgTsi0CoYvv2y3EGgpvLGudUumKhmvGf6cNjFUJOM/jn
	 G50GUrvnLEBXb76IZWyd1KVUaA72WIVTmafISzy8L4D5pS1/pdMYKyfpnQcyfbXjbyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=K2tH1mo+;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B44606A321
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 03:46:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37B44606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=K2tH1mo+
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so23367925e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 19:46:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798170366; x=1798775166; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xAQjVZ3ZzJ3CcADi7dLsIN4UGryMa48rr+dEX1NIAdU=;
        b=K2tH1mo+j9LLr44nBVOnPvF3dbc0SImYVglCF/9bkIcsQ98vDOaYxbMumrkKTkWXi3
         vB1XfD7cRxLiynqllveUaH97GKUOIZ79YxJpdopfebsnTmbWxUOAO9arZzksVvxXIPPF
         DJ1wXoiQNnyaYCAO1hnHh8oN4h5Dw/75ea4lAjuOw3Ul1JgMd2J12+tjJm+4Qf9boLFB
         8SDXPSswHnxDYBmXt4ltgwrUc7Ez358OgAkWOWNPDSbT7ceH9IdOcJgnVtNKKj3IWzDU
         C1t3eRZcoWdlrgWjj1mlZT4e2mU7CXFtPw0Vn/KvhZUeYW2Z6Y8ayIAUr77TqFABUmlw
         Z74Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798170366; x=1798775166;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xAQjVZ3ZzJ3CcADi7dLsIN4UGryMa48rr+dEX1NIAdU=;
        b=Jug6MHDbuRWgxVpIs/CNbpx/RoyQMEo1OLyu1SH22yvFMtgC1YU7BQ9KnEVwzZkoDO
         wI4xD6mOWb7nmQ/LI7bVEdHzdiZsIiZPpDvbq+4SJEN95iwVLBr8LapSZ1AvGQSiFh0S
         EFd0y83CU9OabIKq4AZFYVS8eWavCYaKq0aOiLCvs84DI042K/LFTplpYev1uDvE0Uh2
         Lo6ksEFQTv4w5lvQSqiWd/Zh1paRRANt1b7ugfESSGyBNVdLnKsTsA6AHRjaNNAQhnXm
         rxx8356eKLPlQyhj7bRga8/cKcPxeMf9j2SrosmIxXDtx5qZ6JFdZCiPmt+NJwAotoGz
         Ih3g==
X-Forwarded-Encrypted: i=1; AL+hErFJPwulg8ruvltC04P+ubnbqBRPkcMfP8i+lfuEPxgSon/B9icpJxStBJtmtkvOmkOOZhDwSh44KaoescA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhVD7TAeyGTPdoonuw7IV1Yt7ihv7SsrYuT9lfM560fQeKDuLf
	gNtN/vQhAgbV9bNboDvH9Sl42+6zfMrMDEU0BH+rPST9B589g5gw6TVM7GwWec/aDMg=
X-Gm-Gg: AZFdTZcxnNBB/XO+9EaIrrC3pj1Q1jFZs/yf4A2I+CQnbh+spBLwDF4NBbzySj/txzS
	L7LwSn4qs9lH3YoEpTBHAOdhe9Y7nIiIOBoFxCKejhTCqmDulK1T1KQQMWMoXRUxYMiB/fWcPkt
	xdaZMK3nMM/hqdJCTYp8OA7Sy3/h1lSd0ONuLh2myblLPsxbFM8BFnW59OnW0JomlLeG/C6zFkB
	IUcVmzJD6/LSKHBlP7wRoeqM9s+xSP9k7icvMPrSzIzqFv4fGM/G1NAtLQgYFZpvs47kBGTpQwq
	h6yikgkOX5PNdcnu4+2xXnK+tx1tlJBPV8ye95X/p4Q3tlCgM4T4t/8uUiKFdvYHpn9uvWVOFYD
	/C8fqMC7W9dcvvjgNqX1Ekp7Op5/ihEuiwK7E8lJ0dsMWAT04lGzQt9AJfHf55m44nnruXQrniu
	/i27r6l/VbKyzXfVQsWUGw8sjOkeEM90wk6/Uw6IKnh8EDonr/ywhZYWOEVCKPbEy/kK/pHEcEI
	NnrkRLTRIOkm8mT6Q9bp7v2qW6mi0n28dNpDDH/kHToB11jMbxlrf1ySRejWIXu6Mnprdj1amEd
	/VHYJZhSScD3tEBDc8swZtodY9uUXzW/bH7EuvAB9hAaMpK6w50Jl4O6JXUDSHGCrtz42BDTerD
	3BvZIWHtVLwWk1gw3Hzt6EKGZQDL9q7/B
X-Received: by 2002:a05:600c:e544:b0:4bd:993b:bc0d with SMTP id 5b1f17b1804b1-4bdcf8e87aamr137674595e9.35.1798170366606;
        Thu, 24 Dec 2026 19:46:06 -0800 (PST)
Received: from [192.168.1.5] ([112.22.227.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb815599a7sm24043760a91.5.2026.12.24.19.46.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 19:46:05 -0800 (PST)
Message-ID: <259cd843-0aaf-47d1-a727-8f7110ade834@clyso.com>
Date: Fri, 25 Dec 2026 04:46:00 +0100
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
Subject: Re: [PATCH v2] libceph: allocate osd_primary_affinity before updating
 osdmap
To: David Maximiliano Hermitte <davemadmaxxx@gmail.com>, idryomov@gmail.com,
 amarkuze@redhat.com
Cc: slava@dubeyko.com, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261221011645.62913-1-davemadmaxxx@gmail.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261221011645.62913-1-davemadmaxxx@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi David,


On 12/21/26 2:16 AM, David Maximiliano Hermitte wrote:
> In osdmap_set_max_osd(), if map->osd_primary_affinity is non-NULL and the
> kvmalloc() for the resized affinity array fails, the function returns
> -ENOMEM after having already freed and replaced map->osd_state,
> map->osd_weight, and map->osd_addr with arrays of size max, without
> updating map->max_osd.
> 
> When called from osdmap_apply_incremental(), this leaves the live
> ceph_osdmap in an inconsistent state where those arrays do not match
> map->max_osd (and are smaller than map->max_osd if max < map->max_osd).
> 
> Allocate the new affinity array up front alongside state, weight, and
> addr before mutating or freeing any fields of map.
> 
> Fixes: cf73d882cc51 ("libceph: use ceph_kvmalloc() for osdmap arrays")
> Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
> Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
> Tested-by: Xiubo Li <xiubo.li@clyso.com>
> ---
> Changes in v2:
> - Add Fixes tag suggested by Xiubo Li.
> - Add Reviewed-by and Tested-by tags from Xiubo Li.
> 
>   fs/hfs/brec.c | 31 +++++++++++++++++++++++++++----
>   1 file changed, 27 insertions(+), 4 deletions(-)
> 
> diff --git a/fs/hfs/brec.c b/fs/hfs/brec.c
> index b8d68209f..8ef270fa3 100644
> --- a/fs/hfs/brec.c
> +++ b/fs/hfs/brec.c


It seems you post a wron patch here. Since this has been well tested and 
reviwed in V1 and no changed needed. So we will apply the V1 instead.


Thanks
- Xiubo

> @@ -150,6 +150,8 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
>   	}
>   
>   	if (new_node) {
> +		struct hfs_bnode *parent;
> +
>   		/* get index key */
>   		res = hfs_bnode_read_key(new_node, fd->search_key,
>   					 HFS_BNODE_FIRST_REC_OFF,
> @@ -159,19 +161,28 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
>   			return res;
>   		}
>   
> -		hfs_bnode_put(fd->bnode);
>   		if (!new_node->parent) {
>   			hfs_btree_inc_height(tree);
>   			new_node->parent = tree->root;
>   		}
> -		fd->bnode = hfs_bnode_find(tree, new_node->parent);
> +		parent = hfs_bnode_find(tree, new_node->parent);
> +		if (IS_ERR(parent)) {
> +			hfs_bnode_put(new_node);
> +			return PTR_ERR(parent);
> +		}
> +		hfs_bnode_put(fd->bnode);
> +		fd->bnode = parent;
>   
>   		/* create index data entry */
>   		cnid = cpu_to_be32(new_node->this);
>   		entry = &cnid;
>   		entry_len = sizeof(cnid);
>   
> -		__hfs_brec_find(fd->bnode, fd);
> +		res = __hfs_brec_find(fd->bnode, fd);
> +		if (res && res != -ENOENT) {
> +			hfs_bnode_put(new_node);
> +			return res;
> +		}
>   
>   		hfs_bnode_put(new_node);
>   		new_node = NULL;
> @@ -482,9 +493,21 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
>   			new_node->parent = tree->root;
>   		}
>   		fd->bnode = hfs_bnode_find(tree, new_node->parent);
> +		if (IS_ERR(fd->bnode)) {
> +			res = PTR_ERR(fd->bnode);
> +			hfs_bnode_put(new_node);
> +			fd->bnode = node;
> +			return res;
> +		}
>   		cnid = cpu_to_be32(new_node->this);
>   
> -		__hfs_brec_find(fd->bnode, fd);
> +		res = __hfs_brec_find(fd->bnode, fd);
> +		if (res && res != -ENOENT) {
> +			hfs_bnode_put(fd->bnode);
> +			hfs_bnode_put(new_node);
> +			fd->bnode = node;
> +			return res;
> +		}
>   		hfs_brec_insert(fd, &cnid, sizeof(cnid));
>   		hfs_bnode_put(fd->bnode);
>   		hfs_bnode_put(new_node);

