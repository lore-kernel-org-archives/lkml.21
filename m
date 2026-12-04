Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379899;
	b=nSVIdzik0L97KA2WzsAqo9i0UUxJ+lxXqMUB4bL71PP06jqU+PM9gsCzJBi95fyepp3Y
	 AaF/fEJZES34XepBWqNEXjxtYFemZltcmQFvROXW9qpO/nY7LtcKupgBSvlKPTQ8fDckh
	 s2M/CMQ2cXdAxtovxXBcJsUm9266hek/u7dEPEjuroGrOt6M5HXyosUkm+OicrAUvYbxO
	 AhGE8GvZYZlEQHxdMoXqA+NhKl+3IV/DGYuRBAS4sa95gMMVy6vYYeFXrVthirDaWRG/G
	 eKoVKzcZShxnHbDHomTKNQEhQS2z2tpGshbMmU5ehonC3IMyzNzs5stz+qMIlIsde0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379899;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 Content-Language:From:In-Reply-To:Content-Transfer-Encoding:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=Q8mHt4IMm52gbv64y/qDTvQUtXItMmkS1Q52t2MpML0=;
	b=rfOv6dGRlTy+gqlvcDSpz57t5WY1OjBV9Mjqskeqp8mvn4EVGOfM8BcDEKTQHz2amZkf
	 Ztm6ZSCvL2QRzTcWuMSDLT2kSYuS0NCDqJbpB5mmAcVYR4tBbuRj/L33IJhLE5Qwdv8vu
	 ZHPQUw9tZSqy90EYOU+EEjHW1N9E22JEppfam9lc8HZfHMAAy//4qaDHj0zLxS7pIvPBp
	 qX+3dmlkdvfpgBD21e8Et2iz429dCZEUQwJz7LI/0ZHeCDQkvGvsuJVUJ0JLKfU7Z+CL6
	 tAKlCOxR1qMFMWC4Cr2tYtU3ttCNYtjE1B9DWda8H0p+RVSqPSLR3zCgYEW42ss9H3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b="Ejq/iDXq";
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C768606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 10:24:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C768606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=Ejq/iDXq
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261204102456euoutp0253a68c5bf242f068c4e6959bfc7ccbd0~uBf98EDD03103031030euoutp020
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 10:24:56 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261204102456euoutp0253a68c5bf242f068c4e6959bfc7ccbd0~uBf98EDD03103031030euoutp020
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796379896;
	bh=Q8mHt4IMm52gbv64y/qDTvQUtXItMmkS1Q52t2MpML0=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=Ejq/iDXqLkQu7DcvsXMGnvXlnrlq8yUaJ7jrD/sCuOjivGR/vw3qIfNHqDf+wDsj+
	 VCcDQNVuhRGH2H5/kiiHi4ffRJkx+EvPKUWcIG5opcR0yreZbvqldLGJQGgH9nVRv8
	 YtHIqZhCp+tLsWmWyh+E5B/hBYrN2uj37fVkkLIU=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261204102455eucas1p15b1f1bdc59e3bbc6d67eb44199113eaa~uBf9DApld1986319863eucas1p1o;
	Fri,  4 Dec 2026 10:24:55 +0000 (GMT)
Received: from [192.168.1.44] (unknown [106.210.136.40]) by
	eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261204102454eusmtip1d24dae09c6c5d64bcb48610cbd052dbf~uBf8mPl1e2149221492eusmtip12;
	Fri,  4 Dec 2026 10:24:54 +0000 (GMT)
Message-ID: <21ddc233-c57e-458f-97f3-63771d7fc6ea@samsung.com>
Date: Fri, 4 Dec 2026 11:24:54 +0100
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
Subject: Re: [PATCH iwl-net] ice: Do not free a preallocated node in
 ice_sched_add_node()
To: Przemek Kitszel <przemyslaw.kitszel@intel.com>, Yuqiang Sun
	<izaiahsun@gmail.com>, anthony.l.nguyen@intel.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com, intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Language: en-US
From: Michal Wilczynski <m.wilczynski@samsung.com>
In-Reply-To: <66f02676-a5ce-4e5d-9bda-26e23fe91418@intel.com>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261204102455eucas1p15b1f1bdc59e3bbc6d67eb44199113eaa
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261127100723eucas1p278389983a51a1f070f5b3944b753ca8d
X-EPHeader: CA
X-CMS-RootMailID: 20261127100723eucas1p278389983a51a1f070f5b3944b753ca8d
References: <20261119055731.55798-1-izaiahsun@gmail.com>
	<CGME20261127100723eucas1p278389983a51a1f070f5b3944b753ca8d@eucas1p2.samsung.com>
	<66f02676-a5ce-4e5d-9bda-26e23fe91418@intel.com>



On 11/27/26 11:04, Przemek Kitszel wrote:
> On 11/19/26 6:57 AM, Yuqiang Sun wrote:
>> ice_devlink_rate_node_new() allocates a scheduler node and stores it in
>> the devlink rate as priv. When the parent is set, ice_devlink_set_parent()
>> passes it to ice_sched_add_node() as prealloc_node. If allocating
>> node->children fails, ice_sched_add_node() frees the node with
>> devm_kfree(), but priv still points to it, and later rate operations
>> (setting tx_max or tx_share, or setting the parent again) use the freed
>> node.
> 
> nit: commit msg is too verbose
> 
>>
>> Only free the node when ice_sched_add_node() allocated it.
>>
>> Fixes: bdf96d965a20 ("ice: Add an option to pre-allocate memory for ice_sched_node")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Yuqiang Sun <izaiahsun@gmail.com>
> 
> Thank you for the patch, and props for resolving Michal email to his
> current company :)

AI agents are getting good these days :-).

> 
>> ---
>>
>> Notes:
>>      Bug was found by kbound, an internal static analysis prototype.
>>      The fix was written with the help of Claude Opus 5.5.
>>           Compile-tested only (x86_64 and arm64 allmodconfig, W=1, sparse): I do
>>      not have E800 hardware.
>>
>>   drivers/net/ethernet/intel/ice/ice_sched.c | 3 ++-
>>   1 file changed, 2 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/net/ethernet/intel/ice/ice_sched.c b/drivers/net/ethernet/intel/ice/ice_sched.c
>> index a5c7a4e1ceba..dba6cc912b7b 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_sched.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_sched.c
>> @@ -210,7 +210,8 @@ ice_sched_add_node(struct ice_port_info *pi, u8 layer,
>>                              *node->children,
>>                              hw->max_children[layer]);
>>           if (!node->children) {
>> -            devm_kfree(ice_hw_to_dev(hw), node);
>> +            if (!prealloc_node)
> 
> this is correct in machine-code way, and shortest possible C code, but
> semantically wrong
> the condition should be `if (node != prealloc_node)`
> 
>> +                devm_kfree(ice_hw_to_dev(hw), node);
>>               return -ENOMEM;
>>           }
>>       }
>>
>> base-commit: 6055ab4d82e42de89871db03045b568ed706ef50
> 
> 

With Przemek comment addressed:

Reviewed-by: Michal Wilczynski <m.wilczynski@samsung.com>

