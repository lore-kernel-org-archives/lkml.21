Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.156.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796622985;
	b=WWerQGscYIes58WtUiz6GELx08zrcvc2PEmmjZl+84aaR62PW13a+MjNPsZ4awrRomrZ
	 OKMXgMITm8Mk9pnlH4wOvxDq8ix2SoQjZcvQm98WftQOz40lkKY5zW62+rn6/B0S1glhc
	 BkzJ16dXQRm2rWXbMXq14B+5OQQc8WXKwYK5tSpsG8W6SC976sxjrhm1A2exO71V3r02r
	 FHzD0YsOfAb00teYG1Z6o8imS4xRhNeWy1DB49OqKVJnyFAXmHoLAflN+3DG64EOXO+OT
	 jgLAKU83A23KG/gAsizlM5l2C8b1Tt99i0/jjsTQtElxYF6XGYeqEL88QfnKguo682w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796622985;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Date:From:To:CC:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version;
	bh=5y/o1N9M/kelDmiE82iMvff3RUHOgJid5ReoMKaFTxg=;
	b=nb404b/WvwDx49Hkkr6rqkpGZdHWBnQ1eCLC+kB06qiQ8ZbJ54QLp/M7EevhwQRXOVfp
	 3+yrGaCljpj+qFTeVXBTdC3cZU41L27gfZCWmJ5zJnvI5rC6EZURX9vtet9IynM0Wi0nI
	 hl5+PvTqpcZLzdCaXMPWzzQycEYnRZAnQ2Ert77psxWSy4TZxkm9LifoApLMN6/aNBgrF
	 M1/s6uZxuBos5uUPRbNIcA3FzcBFVx8ieNglTNyWRI/7q9LMlicIPMMRfXU8f+52Wq73g
	 fu1ZZqowGBvpy8Oc/8Edo/SbGQJ2U6y48loL35IqdYsqzGohApLdRyUvfWrB4SZI52Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=FJHlXNwY;
	arc=none smtp.remote-ip=67.231.156.173
Received: from mx0b-0016f401.pphosted.com (mx0b-0016f401.pphosted.com [67.231.156.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3BE5606A31D;
	Mon,  7 Dec 2026 05:56:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3BE5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=FJHlXNwY
Received: from pps.filterd (m0045851.ppops.net [127.0.0.1])
	by mx0b-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B73STLJ1345063;
	Sun, 6 Dec 2026 21:56:07 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pfpt0220; bh=5y/o1N9M/kelDmiE82iMvff3R
	UHOgJid5ReoMKaFTxg=; b=FJHlXNwYFeiu4BI5qdVfooHSyOu/0z6psBhp3tqqp
	97is974KkCg/bnMclpR6PefTE1UPSkVlziZrcMMqFDKd24ALlCaza15HD6KTt6H/
	3WiaV85aN5npQjYHcSYpi5prVcA+5jZeTzgljoDS4O7apSU3/rj4whGgP09nA9qi
	MTpYmVfZjs+Y2tqed1b43DTIirGL3FLALeSL7PpWLRn+hSYopHCtLSDWfkh/Vhy9
	0uMhkV/wUbIh4SQ8zEkMQ7TRVQXQoVo1nE8HszxpBXT6ctcVHaTlUeMVHQXXhum7
	Mjtx4KnDB9DGixEDIqYhRXo5OOD1FSnxLUnyZuwlSyGDw==
Received: from dc5-exch05.marvell.com ([199.233.59.128])
	by mx0b-0016f401.pphosted.com (PPS) with ESMTPS id 4jdkbmrfp9-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 21:56:06 -0800 (PST)
Received: from DC5-EXCH05.marvell.com (10.69.176.209) by
 DC5-EXCH05.marvell.com (10.69.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Sun, 6 Dec 2026 21:56:05 -0800
Received: from maili.marvell.com (10.69.176.80) by DC5-EXCH05.marvell.com
 (10.69.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Sun, 6 Dec 2026 21:56:05 -0800
Received: from rkannoth-OptiPlex-7090 (unknown [10.28.36.165])
	by maili.marvell.com (Postfix) with SMTP id 14C7B3F7040;
	Sun,  6 Dec 2026 21:56:01 -0800 (PST)
Date: Mon, 7 Dec 2026 11:26:00 +0530
From: Ratheesh Kannoth <rkannoth@marvell.com>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
CC: <sgoutham@marvell.com>, <gakula@marvell.com>, <sbhatta@marvell.com>,
        <bbhushan2@marvell.com>, <andrew+netdev@lunn.ch>,
        <davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
        <pabeni@redhat.com>, <netdev@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net] octeontx2-pf: Fix potential SQ buffer leaks on
 allocation failure
Message-ID: <axZKcF28vTqIr31m@rkannoth-OptiPlex-7090>
References: <20261204130235.2418526-1-liguangshuo@mail.sdu.edu.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20261204130235.2418526-1-liguangshuo@mail.sdu.edu.cn>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMyBTYWx0ZWRfX1Pr60/qXg68G
 QLqFv/IybjX2BRgA4w6JvO7m+aI5YA9sW4GlvOc8+IZfsK5970UqKNwjNxiFXWrCb9QX1IFSiJv
 gM3HOf1N0M2vZUGbzc6KH8O01ltTC++jEN8jH1ScEcwy9AOyHiLluQEhAPQdyfminsvlyIQ3CKb
 oZB99V539cbRsTWn7xLfyM2TFjNaWAKya2BAmPtPQfgGWvbBOgObt8aA4MIISAZ7vR2q6nWIxjA
 WnPa2uPqGnGxoi91hNUwwERTm46pko4TVof3mjyzqPPmBjukQVWjyyBXB65nEK6TTikrXEEqNWE
 IABaK5T7lZPbQhegpMmnkFLl050+VxbD1Z2K1g1NwqEJAnaXadUjpTGtK9bomIVDHvscE9/96rG
 uTJnfzf28GijkYo9968vZOVRKIKKN6CmlkUrpESzC/WZMB6dX3niqER0aVHcyg3PK+W/Rp6WBcZ
 iXBU3JXa+5PrN60JLvw==
X-Proofpoint-ORIG-GUID: vMF3gx4dmHgw-djL3HzdYUZQGHREF-Pn
X-Authority-Analysis: v=2.4 cv=MonHeGae c=1 sm=1 tr=0 ts=6b164a76 cx=c_pps
 a=rEv8fa4AjpPjGxpoe8rlIQ==:117 a=rEv8fa4AjpPjGxpoe8rlIQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=l0iWHRpgs5sLHlkKQ1IR:22 a=QXcCYyLzdtTjyudCfB6f:22 a=X6WDQYxAEMkcQEeh3_sA:9
 a=CjuIK1q_8ugA:10 a=wU6CqTgRoXS9cGK_lSIY:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMyBTYWx0ZWRfX0PzEXxg60gzX
 8ceyhR+FALn3L7lIRdr6J6KFOwhB5+Dn7nYhuPXs6yAdbcD4Yu8GXosUl/AIEQb7qyI/f90clzD
 pRInodKvbKqhtubfCq+N4f2LqQX3JXM=
X-Proofpoint-GUID: vMF3gx4dmHgw-djL3HzdYUZQGHREF-Pn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01

On 2026-12-04 at 18:32:35, Guangshuo Li (liguangshuo@mail.sdu.edu.cn) wrote:
> SQ aura setup can fail after allocating buffer pointer arrays and
> buffers for earlier queues. Its caller takes the RQ cleanup path and
> does not release these SQ allocations.
>
> Free the recorded SQ buffers and their arrays before returning the
> allocation error. Leave aura and pool teardown to the existing caller.
>
> This issue was found by our static analysis tool under development.
>
> Fixes: caa2da34fd25 ("octeontx2-pf: Initialize and config queues")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---
>  drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
>
> diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c
> index b11389a841d1..caccc3b2878f 100644
> --- a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c
> +++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c
> @@ -1610,6 +1610,14 @@ int otx2_sq_aura_pool_init(struct otx2_nic *pfvf)
>  	}
>
>  err_mem:
> +	if (err) {
> +		otx2_sq_free_sqbs(pfvf);
> +		for (qidx = 0; qidx < hw->non_qos_queues; qidx++) {
> +			sq = &qset->sq[qidx];
> +			kfree(sq->sqb_ptrs);
> +			sq->sqb_ptrs = NULL;
We need to handle this at "fail:" label, right ? (for allocated ones).

> +		}
> +	}
>  	return err ? -ENOMEM : 0;
>
>  fail:
>
> base-commit: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907
