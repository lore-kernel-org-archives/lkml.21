Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.156.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797828708;
	b=azH09Sb+e9vp7rrBVUxH8YO9hmBAtWl3vVVVRiAj/2IPuBcich3+pszcPtHf7qOmjueQ
	 q491ePccpW2SFiDUDLjx/QMZC01OWks0hF4F37CgmCzkS73RGtAlsJLMDL2FT2FOoftKM
	 wRmOUTsTxqEni2SZgB6g0jb9sj6/FHKIMM526djL7SPdDqkHaBRvvBjCW6d8CvDYTLRgQ
	 Fa0Eop4i9SL3gaqfV3PPTJMdpVYH7mvwviKypHCF2VYzEtVVedwe+DUNALtgcwyQVoGVC
	 +QyZKeWcYwi5yrMoxzDLPhrGKlxxN2LClRqf0ztLanTQaHw7eHcahxswUEdDgHvPwdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797828708;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Date:From:To:CC:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version;
	bh=itfYU++n32hYsxgpu1eVpuzcIw8FRK8zhu8nyAVxKBM=;
	b=AWglgbkgbfT+TuNAy275GPnP1+xUuQ7nKMWbAgyXXxdSI2itEYvsfaVsdGnIC+b8yXgq
	 GUeKFL+CGujtyn+xh5X7cKZ53i7NxnuNdVMiRWSf+UfHgYGytnbJI6IQjJqj8Bq2bfd5c
	 eeNz5moiy0Na2BIUDVghR/xFXfthWcivUPXvbtLoH4HdFfWW58TMBKv9wqZDLqb9Mmo/M
	 jbvOXlCSErOb4hP22ZvkGy1n97q+Bdh1HW3toHACKZu0RKux3L1KoZY9cJkAIqolOR/zM
	 PKeLoBfH2NaUWeXzFK8C//ZB/7TYJADz+aEQCr6eeH+T2Esdunwup6S4G3GW3G1bnMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=P4jOUts9;
	arc=none smtp.remote-ip=67.231.156.173
Received: from mx0b-0016f401.pphosted.com (mx0b-0016f401.pphosted.com [67.231.156.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B649A606A31A;
	Mon, 21 Dec 2026 04:51:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B649A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=P4jOUts9
Received: from pps.filterd (m0431383.ppops.net [127.0.0.1])
	by mx0b-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4caKg4035337;
	Sun, 20 Dec 2026 20:51:26 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pfpt0220; bh=itfYU++n32hYsxgpu1eVpuzcI
	w8FRK8zhu8nyAVxKBM=; b=P4jOUts9s9ZLS5MHsuFv0D22WsCIMC3X85MhcWQpd
	xBgqVipFtNGB4JKYt3ZT9TvA3x147xXTl6DWeIvi2SZt0xpo8J8agc3z14I/lqsx
	1Mw9xRAAQzliMcPAYVQMeW/m2C0NYQts2gpPHdWs6/HymjJnKXVulLbd7RxOIv0r
	ZdVWxRvdXiT835tsQ7IZwLeaWdJ7j7BtgdQZBypzN/slzkUj7y6x1R3yhIRx9byS
	1ei4gkyV/vrLDpguP+/xr7BDDIrFJVng+xYE0WOvo5Ed4EBfQQgVMYtTpiOnQHdT
	igiKTLuD+xkfcbcoAJqiVmG9yTcaYqegM/V8JIM9fUzvw==
Received: from dc6wp-exch02.marvell.com ([4.21.29.225])
	by mx0b-0016f401.pphosted.com (PPS) with ESMTPS id 4jpbja9kum-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 20:51:26 -0800 (PST)
Received: from DC6WP-EXCH02.marvell.com (10.76.176.209) by
 DC6WP-EXCH02.marvell.com (10.76.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Sun, 20 Dec 2026 20:51:25 -0800
Received: from maili.marvell.com (10.69.176.80) by DC6WP-EXCH02.marvell.com
 (10.76.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Sun, 20 Dec 2026 20:51:25 -0800
Received: from rkannoth-OptiPlex-7090 (unknown [10.28.36.165])
	by maili.marvell.com (Postfix) with SMTP id 7E5D33F7070;
	Sun, 20 Dec 2026 20:51:21 -0800 (PST)
Date: Mon, 21 Dec 2026 10:21:20 +0530
From: Ratheesh Kannoth <rkannoth@marvell.com>
To: Luyao Bai <bailuyao1997@gmail.com>
CC: Sunil Goutham <sgoutham@marvell.com>,
        Geetha sowjanya
	<gakula@marvell.com>,
        Subbaraya Sundeep <sbhatta@marvell.com>,
        Bharat Bhushan
	<bbhushan2@marvell.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S.
 Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>,
        "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        "Naveen
 Mamindlapalli" <naveenm@marvell.com>,
        Hariprasad Kelam <hkelam@marvell.com>,
        Tomasz Duszynski <tduszynski@marvell.com>, <netdev@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net] octeontx2-pf: Fix unlock of unheld mbox lock in VF
 VLAN setting
Message-ID: <ayiwSFBz30UUugve@rkannoth-OptiPlex-7090>
References: <20261220170006.3834318-1-bailuyao1997@gmail.com>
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
In-Reply-To: <20261220170006.3834318-1-bailuyao1997@gmail.com>
X-Proofpoint-ORIG-GUID: INqdlbSeJzp9IcPnPaejAz-KZAc5Uk2s
X-Proofpoint-GUID: INqdlbSeJzp9IcPnPaejAz-KZAc5Uk2s
X-Authority-Analysis: v=2.4 cv=OqbaWC/t c=1 sm=1 tr=0 ts=6b28b04e cx=c_pps
 a=gIfcoYsirJbf48DBMSPrZA==:117 a=gIfcoYsirJbf48DBMSPrZA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=l0iWHRpgs5sLHlkKQ1IR:22 a=qit2iCtTFQkLgVSMPQTB:22 a=pGLkceISAAAA:8
 a=M5GUcnROAAAA:8 a=hm3UhgmTW9oyAiYChkoA:9 a=CjuIK1q_8ugA:10
 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxMyBTYWx0ZWRfX3YYkvnP+j9bB
 q5vwrZhMTpSVHZbQs/UJM4xUuBjguOYsnT3PwsU9DoR4klfbfxr0AiTIyasObtqbyj4r8ClVLOS
 fDbEVmO+FmKdm3fL9xbzxI2OM6wXamZF0LzeofsW7p79Fy2KnW9c03DDJrNuJuJInM8i2HYSCiQ
 6+c/kF/gQlMZods03u46tp7okiKgHrdcBUCq1xtTLkKYBNdNge5kcBXE3+2xMj5k/KJs9o+O9uL
 ZHvK9v7KBwL7rqUpK8rL0ZQEBPzkGIs9bcKz6UAYn3HBFuqKG6WECQHaCG9Sw0wfSbDJ8BWwq56
 4Db3+hUL3Yj67lyvuFaYlCIdTrYlo0tcAvAEN7k+yyIcYd8eS60AKqMLpUkLOyTZsnQhG7WUeuj
 Lb/+0Iz8Mr4zXvueqRtSJzvR+jsimAe+hB8+4CbDOebCYUAYpkeZGgnu+hRYwiVFmAnEVjZT1HQ
 5iqRuflsl/knon/Vd4w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxMyBTYWx0ZWRfX3chB/OvXI6VS
 7+yPNVKaHo/Ldkf/FaAFk5jqW3FlOFKxknj4CMiYTCvW0Z8z/8g/VUjJONvrtC2zzbDllTzUIZq
 g/tdB4YoUXOGBbJTvpL4Dao9Yid2Gtg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01

On 2026-12-20 at 22:30:06, Luyao Bai (bailuyao1997@gmail.com) wrote:
> +++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_pf.c
> @@ -2691,7 +2691,7 @@ static int otx2_do_set_vf_vlan(struct otx2_nic *pf, int vf, u16 vlan, u8 qos,
>  	config = &pf->vf_configs[vf];
>
>  	if (!vlan && !config->vlan)
> -		goto out;
> +		return 0;
Isn't an error case ?
i agree, this is not introduced by this patch. May be we can address that in followup patch.

Acked-by: Ratheesh Kannoth <rkannoth@marvell.com>

>
>  	mutex_lock(&pf->mbox.lock);
>
>
> base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
> --
> 2.43.0
>
