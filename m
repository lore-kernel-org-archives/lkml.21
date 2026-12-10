Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912172;
	b=ickN+9vEV5EocGTRlFcBbXhbQ4jtoGiN2GSVH0s+V7rOjzKPPhy5zCurie//cVcamEtq
	 xwnjzzdETxE+bAdDNol3c6TBgLXfbsh1I+Gv6rs45jbbV+r4DIzCGB3nnviY8LRbMnKB/
	 X6AjBako7o88fRo/YeiNx0niIWiJpZJmDnEKvbIYBL0+HRivaDTBONOUcQvzokeQDAz7K
	 QK6Wx3D7UiMDidhNncuoAX2AczRZ4JstGOV9JQ0P6e28D8GLP2YnJ6ILz45hVb/l3+Lwv
	 i7oOrdhV/c3uoxVUThO2mNDN0pZhlY3wwEoIx6B5eTfFPIzZ+vYXDPpEgdLo+D3g0KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912172;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4kCFatliHDA+QDVkOYYxCB6R1ol3/dbAA1hf+51/ay0=;
	b=UEdas+i2pBz9Z1OIGWXmbN+1jvsYTZY0pfe6YbpgT12iKEc251IntE+30lJl13UhLTIm
	 8OYctcFZiMe0Fxar1vXxzO+Naz5kHbRaB0u+VSRUlu54U6MQ/Wcxkz9eMe+dk1YMV/ZnQ
	 BRvStH6QWg8hhMpjCrXKRDb7Z8CLC1S354XdtzaIXdlt70JX3WnhUYmtpz3YJNcDqKEjc
	 ij/n343hsUT2d+WxNDJK0dr+eVBSs8450J5Rbqph2P3ypydSvH6eYnAakayUXREqz2YwC
	 VTvQ5N5nY1JQLO26YdCaPI6HolcobJoFlXqvkhz/rTLICEZj+w7SzICZMu7JZhIhIzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=WKeQzYq8;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB894606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:16:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB894606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=WKeQzYq8
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAEBCYh2219609;
	Thu, 10 Dec 2026 14:15:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=4kCFat
	liHDA+QDVkOYYxCB6R1ol3/dbAA1hf+51/ay0=; b=WKeQzYq8GRAjrttYs85lFy
	cUfuYTNE71FYQVnU/yir6mHKNSzwJp0VFg6jLfMZcrrjsu8hQH1zOABmXZplrmXv
	L6l7RHOR5+a/YU0i9QL8tHwpzLS4XHYTAs8RozkirTwurkASDFYMtAkrzyBxuw5h
	Xe3rxmN2BjQor2bQxTIFRJ+/8f+aH5gAyfoelbIwxSTF6IyLaqukEeAGf1scw0gr
	EMU8B1NMRu38+cHll4CwMHOTkdr1oRc8FORfJHotHkBJxKkeYek2aNAfSINdLw6c
	zwlaKAoU62Voo4MxUjFXQGyGtsZxxhEl1UY0gl9YD8YCgEHx1GEKB6MnJYQZvSeA
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7xe4k-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 14:15:36 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAnaFZ2876931;
	Thu, 10 Dec 2026 14:15:35 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jftnxgntq-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 14:15:35 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BAEFYoZ58196318
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 14:15:34 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id AB4725804E;
	Thu, 10 Dec 2026 14:15:34 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C86C65803F;
	Thu, 10 Dec 2026 14:15:31 +0000 (GMT)
Received: from [9.123.7.57] (unknown [9.123.7.57])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 14:15:31 +0000 (GMT)
Message-ID: <2f299e1a-08d7-4552-835b-7216a3e93d83@linux.ibm.com>
Date: Thu, 10 Dec 2026 19:45:28 +0530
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
Subject: Re: [PATCH v3] nvmet: fix passthru reference lifecycle and locking
 races
To: luob87709@gmail.com, Christoph Hellwig <hch@lst.de>,
        Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
        linux-kernel@vger.kernel.org
References: <20261210122630.497-1-luob87709@gmail.com>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <20261210122630.497-1-luob87709@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NSBTYWx0ZWRfX0KYjqVTuQxuO
 9HrMRpfFQVzwtuIINwU3hPgql35HGR2P2kyWSR/OtCPSDkNNiVyQc/4AOb+xY/bd+zcVs2qNw2+
 9/Z6uLml/3LOfCwKt4N4lVYrP4UbcnqUHmc3nKvjwKGiCpQNkLwUJEoVRvp60/2V4aK6Q4kieIy
 ULKiWnPOO+gW2m+CAIvR2T4hkyEFpb/UvRlFrr291a3QLpULh+ebilxNP53CymqEWafNbIL9FOr
 cokp3QbU3fz6k9HNaHXyiDmlCIx/bEbN2AKSmb3MzD5izC7pypW0Q6XpuX9lw0Oow+XFLDZlEdZ
 iyLniokA0tYI3vqVfTVYKgG8xcWRy9xzIX3AgvFdHVRkV6nj4h3pBFpHn05KdfLbhUA3r6o2I7w
 ikQLDd/yHfoKfywBrNekDcJGyRkGUYLgkp68UKOZuwM2MRDGFP5ZwfB6bCmfrHA+O5xx+IOyQO7
 a7Ihk9HoT1bFlpLbclQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NSBTYWx0ZWRfXzXwPUkqXzo09
 oLNnvTOb2ZX50UubTkmgDEDdhk9cnG7e5rZPLkaIen+pMUQrRra78F4W9D9k6AwD2FJHSBZwlga
 8EwbmUZAPr2SWqLHKB9qju0x768hJCY=
X-Proofpoint-GUID: GmWU_tbq2W6GYKF5k6qg6X0EC-C8PYu1
X-Proofpoint-ORIG-GUID: DIUcY44xfK4FSmZIPcL-Ib7HTXkHe7Rb
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b1ab408 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=SSw2-B9WyzJjQl2wQ78A:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100055

On 12/10/26 5:56 PM, Bin Luo via B4 Relay wrote:
>   #define NVMET_MAX_MPOOL_BVEC		16
> @@ -817,39 +817,63 @@ u16 nvmet_parse_passthru_admin_cmd(struct nvmet_req *req);
>   u16 nvmet_parse_passthru_io_cmd(struct nvmet_req *req);
>   static inline bool nvmet_is_passthru_subsys(struct nvmet_subsys *subsys)
>   {
> -	return subsys->passthru &&
> -		test_bit(NVMET_PASSTHRU_ENABLED, &subsys->passthru->flags);
> +	/* Pairs with smp_store_release() in nvmet_subsys_passthru() */
> +	struct nvmet_passthru *passthru = smp_load_acquire(&subsys->passthru);
> +

I looked into the Sashiko comment about pairing smp_load_acquire() with the
corresponding smp_store_release(). After going through the LKMM documentation,
I think the point raised by Sashiko is worth considering.

Accessing subsys->passthru using READ_ONCE() and subsequently dereferencing it
creates an address dependency. Linux preserves such dependencies, which provides
the necessary ordering between loading the pointer and accessing the object it
references. This means that using smp_load_acquire() here should not be necessary.

So I think your earlier version using READ_ONCE() was correct. However, I'd
suggest documenting the reasoning in the code, as otherwise this might be confusing
to someone reviewing the code later. Something along these lines:

/*
  * Pair with smp_store_release() in nvmet_subsys_passthru().
  * Loading @passthru using READ_ONCE() and subsequently
  * dereferencing it creates an address dependency, which
  * provides the required ordering.
  */
struct nvmet_passthru *passthru = READ_ONCE(subsys->passthru);

> +	return passthru &&
> +		test_bit(NVMET_PASSTHRU_ENABLED, &passthru->flags);
> +}
> +

[...]

>   
>   static inline bool nvmet_get_passthru_ref(struct nvmet_req *req)
>   {
> -	if (!percpu_ref_tryget_live(&nvmet_req_subsys(req)->passthru->ref))
> -		return false;
> -
> -	req->p.ref_held = true;
> -	return true;
> +	struct nvmet_passthru *passthru;
> +	bool ret = false;
> +
> +	rcu_read_lock();
> +	/* Pairs with smp_store_release() in nvmet_subsys_passthru() */
> +	passthru = smp_load_acquire(&nvmet_req_subsys(req)->passthru);

And the same reasoning goes here as well.

(BTW, my bad, asking you to add smp_load_acquire())

Thanks,
--Nilay


