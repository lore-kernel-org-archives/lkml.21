Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724509;
	b=5ImDlh4i2H4UwcexX+SVZE9x/F4H7al+HD6OpAtvQh+YUlZH8nyLWSDbp5zv9mkDd70z
	 rfLWdzw/QpY7OPLUVHgNyGsGu3ujxT25ZTXg3DjNPSiquHe3IUuUFuh4hrstnSxfqxIeH
	 o7PSx5azo0LquYgBkbHusE9OZM4TgGKs0+7y5KgI+h5/FQABF5yU8Qdf0x0e+1axK0uPJ
	 JWP7CoyEOtaFqPCpFNKWXn142w4GvnYXWD8Nyb/cj6xlcbGSDyUuSbOS1A8RpP0890PzW
	 7f1/ID1iLpzSQHMBvfDh3KvVUB3v6/Y9L80B0qxVC7Be1Z1UNZufAfKLQHoVzZRLH1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724509;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=r3JubxeowtTmrUpmmRh5EMKB8NutrLQPzocyYhIx0m8=;
	b=j19t8WkJy5ItVxfsgepVHKnAd7byMYjl+XDQFe40nUoaTZiNtmnvasXfq0gVAUNvGFPQ
	 izzB9V1c9OPXGh0J2zDaSuQGTXoQIQvHr62RvjZTgvR06W3sG3KSjaALHxKcn41kwD9Nh
	 06BoXPl5TVytryUuMh50qUH4I48p+f00lcS5QUnuOH3TiCMSFeV9nLfK6QQAjSVeMoCvV
	 kI4DeA6h9X6eou1V43oQtfy1nQjtKhH//oSY17FkjTwI/uxb8ic1W6On0MuCHwqSml/WG
	 PqRybzLua48SnD/xRdTioaXMl8YBVEUFJnj8g7TrYpA39qZ+m1OAbrs5pr/a4k7XLHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OeDLodfq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="cHs4CMo/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FCAD606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 10:08:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FCAD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OeDLodfq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cHs4CMo/
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B87OCUk1432244
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 10:08:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=r3JubxeowtTmrUpmmRh5EMKB
	8NutrLQPzocyYhIx0m8=; b=OeDLodfq9Na1DDZhlDurM0fIVISHZJZJgxgknm1B
	BhJItAJWmqCLjmJP26AWX0T71ptB0DgbT23GxiHz2khNuXp58bF5fdn5By5yPsXv
	jmXIJErAxZqd/DqwH5/gVqhGsArSEKnauc2TrX8Sk7b6aLeWBR9ITOSQqzz1rfd1
	I24okgQ2kB6HYO4qf5ie7GJi51bb0Z4kD4Me38oU1Xh1UgV7aAzNc8LiksyxPIqI
	cgpsLpZ4XvpRHertuY5bvrHjiNA+FsuPQH/kcWbsUo7VJeF1eID8aDU++LT+cl2X
	f+yus8XcicNiD77MMFVt/aL6O3NOVg7/R4Vno35KQq3m7Q==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedfp8kvh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:08:28 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f20addba1so683657685a.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 02:08:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796724507; x=1797329307; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r3JubxeowtTmrUpmmRh5EMKB8NutrLQPzocyYhIx0m8=;
        b=cHs4CMo/5qqsR2G2trqxO9ChYhyMFDJfnI0yG2SCXBQBc1r/51pkd1gchtM5YfuhTo
         ieDxfa4p2S83dU9mW9pVfFnYMPPmFs+IZsdLkS6ejskh7WT9FeoXPlLxFlm7KmYCrEWe
         BCOP3GGX1bq6+KpGWE5sJaqTXwbHmtUZvA7V4YbuIKgESXeNWcp2WO1EOZYEJj9EE470
         sONZCo1pwQRpX/6xbMpVxxsZstLWHyXLQkGAEQVAQD6I79EJeKE/O73g2nbfev8kF3Z2
         ucfcheYIljiWZJNylpQaPUiORJC15kcmRRDt036BPWEbOUXHr4gn5ialWutLBWh8x/Ck
         JhjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796724507; x=1797329307;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r3JubxeowtTmrUpmmRh5EMKB8NutrLQPzocyYhIx0m8=;
        b=2x6US/x1Jcr9/IxLvaDEw5ncOcPpVqoj6lWYCm5nLlS0jF1s5CV1GT4Y+M8Zou0tpV
         EcNUQI6vX3GHhk9aR6Ia43v5eRHlZQzGVjd/cBBExxst9vuLaF8/Vds8r68XfRE1gbi7
         /CitzXKrswefN0gNSylQct5QaoLPvzQJ5wcrlun7mANJeBmzxqfbq3b3wQbJNlY+io/+
         cA6K8vbP08SljXHSZvgrDaq5mVTkoZbOlfzG7xkyPZ2QboemG2fpAtHR40smrUHp4lJl
         n3QN+wMueWqWFJnBOZYJxCUm3hgvS3WchuZ6m7iquDcyj8w7E7Kudn7ubOAHlm/XVpI0
         5CMg==
X-Forwarded-Encrypted: i=1; AL+hErGDVEl/vBgnwZBwEuksXamS+aNV82iqtFQr0EIhH1Iq2rwTTjOOtI8OEnzjpf8e64320oE9jKgxt2C38o0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9RYOqdxlNci36A27Sr3/PE0OLZ89bgJCQZzcn3y/GYedqpWbl4
	J+lKcVOoKtQRZD0cMds008A3UcHIrf8RFctM5Yf8lkUjvAmSoKnXk/ZkA2ZkB+Qtb8Kdvw/9139
	Gd7glm264VpNcoaniLQSLb8uZdNCXMEcso7ucCQZfYfzux79eS+atqFtmTYaYdpfMqEI=
X-Gm-Gg: AZFdTZcjWvR2xtfgQ15vmWDMfO1Bps6olcHH3XQob5TyHFDEsPpDowowee6HKOVJYKs
	VdkHUyWfYA2jVXCduXvXQrBdnK1WdDfFiWMSxHa81+8+ljqPjnaKb4+w3nb1sdyx0PkKhN7uyec
	wrgRacKY132RtHaBA7NvTFmiqIpoIMp1ac6oJOoEkSayQ7Cq3ifIQfz9sv5EGIuHvKrxnvwChVa
	alqc8xINvjfvuu4AK+Fo/pMfwIYyMWLsfJUpF/UBX1Kyv4anDUdntv9fJNUHy7IZk2caQ9MmThZ
	OJFukGzNbJbJrOtWSBxWtPfe1g0xMfIWR2BPSv1rsQN9eiNcK1IBHL1wbaMw+9fqG39d4X2e14N
	ZMa0xpwYnau8tXhUDPg2a/aVE7h3dr2o//KVjKAmo2L52jvDJYhGBTcAPGZuX
X-Received: by 2002:a05:620a:29cb:b0:949:6ece:8aff with SMTP id af79cd13be357-94a82cd2ec7mr1994861385a.55.1796724507411;
        Tue, 08 Dec 2026 02:08:27 -0800 (PST)
X-Received: by 2002:a05:620a:29cb:b0:949:6ece:8aff with SMTP id af79cd13be357-94a82cd2ec7mr1994858685a.55.1796724506799;
        Tue, 08 Dec 2026 02:08:26 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc078a155csm37057415e9.0.2026.12.08.02.08.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:08:26 -0800 (PST)
Date: Tue, 8 Dec 2026 12:08:24 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Haipeng Lin <jimmie.lin@gmail.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        =?utf-8?B?TsOtY29sYXMgRi4gUi4gQS4=?= Prado <nfraprado@collabora.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org
Subject: Re: [PATCH] spmi: mtk-pmif: Fix SID bank calculation in RCS
 interrupt handler
Message-ID: <o3ta237lvm5vcvid655qjmgbwod3w5yqyd53xrb4qhtjv4beei@hnk6hmd6z7px>
References: <20261208-up-spmi-mtk-pmif-rcs-bank-v1-1-0ff46b780a18@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-up-spmi-mtk-pmif-rcs-bank-v1-1-0ff46b780a18@gmail.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMiBTYWx0ZWRfXw5sht8PEE6VA
 OfS0j7j2H7IjxKMwtIBifIMqmPN+CMW0NoLRdQLswh4ZarVUErZmaGMniMYpzENRTxeRGK1Ak+3
 8+9TSXVvht6NCp5zwRTnoaLIW00RNSY=
X-Proofpoint-GUID: IcVmx7te_ObSdUp7NqtGAwqEMg79x6Tc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMiBTYWx0ZWRfX5dXerVUKGSYg
 myxi8Jx7ikYvrPxmEsVFimh5dvqjgbtBu5qq9mhvSubSU5CEaR3X8xhmbp82B0iWhVss2d3/Ozl
 DuhwoSRy9gMJFho+LkSVC62Ln73joP3weE2eGVz0B2uuZBijETxjnX/nNTDFBe90OzaE4BaEK9d
 LWUieSwY96htCi+/9kLs7Fd7KxhChO0ztG4rsp3VGIN8NZ3PDjKEMhT0DVNI+DIa+6Yhn9bbbYf
 01DVd8rsZfjtI0P7s6ff68IcxxaFlHYoXpbawSgcFQ2Gyu4/lAMqAly0XFiqRZ1R6z2HGhzVXaE
 FSiHsx7GYqn2uU6Kqr3NaEI0tegjC9DePES2SgI662dSqMcfir6BibwHi7QydLtYEJ6Fcs08c6p
 tPVlLrStda+N7An+qKT83P+DnO6MYNsNw0JtooCcPn9vCwjSvUzN7NtrZCOJVM8MQiDwefbcRpM
 oGnOoHisF13wyLzwEvA==
X-Proofpoint-ORIG-GUID: IcVmx7te_ObSdUp7NqtGAwqEMg79x6Tc
X-Authority-Analysis: v=2.4 cv=CLG/zhrD c=1 sm=1 tr=0 ts=6b17d71c cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=N0kxO0_B7cy9Ro93dEsA:9 a=CjuIK1q_8ugA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 bulkscore=0 adultscore=0 suspectscore=0
 impostorscore=0 spamscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080032

On 26-12-08 01:16:18, Haipeng Lin wrote:
> Each SPMI_SLV_x_y_EINT register holds four 8-bit slave status fields.
> The clearing mask and mtk_spmi_rcs_irq_eoi() use an 8-bit stride but
> mtk_spmi_handle_chained_irq() divides the first set bit's position by 7
> instead of 8.
> 
> Divide by 8 so the calculated SID matches the status field and each
> iteration clears the selected bit.
> 
> Fixes: ab1b3469fc28 ("spmi: mtk-pmif: Implement Request Capable Slave (RCS) interrupt")
> Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>

Looks simple enough to me, so:

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
