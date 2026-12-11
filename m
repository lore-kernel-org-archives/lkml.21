Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005109;
	b=ABxTrSHwP/W77pjNac54dFa0cZ8lq/z2LV61mJk8OY3dIgqy5ygOPCaKDmYgjsGw4dIq
	 WiapXFeNF1LWvmDNy5G5GgTucXFGFUWG5d2vtoAtv2y7Yhl8tHZn1ld5JlcBGFralEI4h
	 9f8eBuATCqFS42aE07A8672mMh7AoiXqPNpHaxpu8nP+Ju5Rk/3aQ20ODoyoVRSNuyJuV
	 05hHIcy1x8/OCqnSBQ8LME63KQrQ5M3m790+aT5pBHz/sTQ47iHSyCRLH3T8VaonF3Hsv
	 ACV3+H2A9SFUCkDRpvOLgfsOo6jO3tSDkVtTVuwSJtdAAVYvAHF+IZyxRP+a8i4i6Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005109;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JKbnP/UNQI9ysHmsTSmBeYE9ZswVunKQMyY5rVXYWJs=;
	b=iOEW4BMMh0F2oqktlRmkQCQEkVpuHoGLleDPWKauqE692ySloTsb9ljh3xZpqX3cUgsJ
	 /rFOEIxYbycdX+mPF+nOXcTOgK0MBORA27q9WfkGvN85qJPtk3omBpIqjcGOF7r+j2xWu
	 Y82qrm48M9jtx0+Vc0GvHlBLtXCpoPPFyN4czU0oX0Vqfk9X3bN0aSYW99hJj/nNR1RxO
	 ZJ6PYCkwb8bb/uHysnQtlyEmgjMGbdiGzXH1nel1PGvTrmdSMXtbX7eBi3xGw3856fOVf
	 4g57RexZpZ3BH/96G+vYxdQ0JX/Zjp4whHVd9+bfLh4Bk2JvDQFCUgXJMjNtpm63fTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Eq51hTvZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ELgz4jWX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE94B606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:05:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE94B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Eq51hTvZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ELgz4jWX
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvH3T946330
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:05:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JKbnP/UNQI9ysHmsTSmBeYE9ZswVunKQMyY5rVXYWJs=; b=Eq51hTvZ2csAVNQx
	ot5v4MENhfgC+i5klL31Qrz2qg7soIHUVbHcgrXjMe1uuNceaZWDDXwLzd4YXrnf
	hHIznEXxeJvD252apRZr8ZKLybpE9LBycg6nrnbrnUGa2n8/auQb38N+A48ZzK05
	GZgDNoO4bhoVsGA7SrJoGTwWhl0QECaVcKTyVGBYQtnzQkSyQVy9LiS/njgvTiix
	0KMJTwfID8uTsXMGQaBwBd4wd6hpsmjWNBGuQHAq9TDKKOUkNdUlELgf6H0plJRu
	yG20FcfY+ZxmHQNPKnGPdtXWGtty4ricfRaqq5FlkETiBd6yNq8hczdOtWD4nKBB
	2ZUDnQ==
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8j55j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:05:08 +0000 (GMT)
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-57c59d5865eso165249b6e.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:05:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797005107; x=1797609907; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JKbnP/UNQI9ysHmsTSmBeYE9ZswVunKQMyY5rVXYWJs=;
        b=ELgz4jWXZs86jZgaHzDBfqbS5GhhQF++r/jPLLRzgmp7eWbPYudenf4KPH+vJMfqRA
         Sw6eR6AqpoDjek1O1qMhreTmZORWK1mWka247hTvTvPLkrWiZiufPvw3azgRyidGWBqH
         8v70cyF0CNONkBMDjmxiqEkULN/wf2NqTa2w40Sanu1maxRLFf8eHHohbtvyGNwJ4TKS
         4mD+JAIaIAm0YafSfUBNhMBy0d2sVozJ22J+2EDB48JI9CDmGiwh1/U3itu6VH6xRZAx
         DEw1yGbdrC4FhwzQQspM5m/onwVG5O18hymS5k+3kAe+8XIo88cDz2+5cIWRfKOoMZ15
         PGtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005107; x=1797609907;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JKbnP/UNQI9ysHmsTSmBeYE9ZswVunKQMyY5rVXYWJs=;
        b=UXJIOmD18bMjRhyCxDUuCurR3cULIAtZmKMM371sLU6P5GXBsswiyxnlqqTwbuDrjc
         wz9z8ONHzCY4GSLIASTMlfXyRDuxeDRFha/l8zOErHLxBB0yAsWLBmXUPg/2trccHYib
         bsEdMu/HVUgfoxtifkh6LhiuEhH+c86ZovOHol4c7YAIW0y0+ppMa2UacduJj0lUJUD1
         i34gkwOgc7Y9sm/mcJsRrGRxoGZ64v80dwP7R+Vsc7U13ZE9kEEZBPUPq88v1TB/knCx
         D8SNXTVpuOCrwZRvRuphmkXKaTXD40w/+BrbsE2zXAV2J5bPL+q07pg6m9sk09gbp14B
         oFIg==
X-Forwarded-Encrypted: i=1; AL+hErF7D+IrS4+6+O/iZjtNyhC/luTjXa+xgTQyVbOKTju5A7cuYQskVp1WwMnTrDOa8RZGmwBgJkXAGmc3Ud4=@vger.kernel.org
X-Gm-Message-State: APuU4Z97fF8OlPklJwchH+O5kLWxvfSqjUiON6aV9rPsW+EDVFIPEF3X
	NecjRHUIBjHh9JRXevljHkg/SVJDx512mAvhyGmqBdfNtq4+STKymALunEDHF12ijzCpS839sIW
	dZ0jxy6/MWBAq0nD8uksuhMObA3AY8zGi4IQDCLb3FC30VhDbvl2wR2KbyvRU/K3VkjE=
X-Gm-Gg: AZFdTZcwT4lxKk9RVM2wZ8bIeNkdzF75AIh2zw3/On3wlEJqebQnePydi0n7rskRVtx
	Ta2KjHa5tGezC3OTfpoQde85cVHTDEwvPNxl+crdHoDP2ln7OB3RLkQEaCKIacnzlYAcs0ns5Gn
	BGO9J/+25weuclefTMAhhX1NxhMRbKeHIbNEEDGAziXD9RvO/kI8c0YxjrCQHmebVVq0k/AHNIq
	G7E+LBAWZ7Vf2uNvoJqZf64904It5C6lbCPSNbjJ7veocjWyGKkDQKOopSw5AiEm+KApmUVYfbO
	hQqd4nYTNY8fH0jmmkd9Ft594paI+hQAdeoacf+P6nlROGCCWuVjsh9MIKusl0o1p2GKg+4jNAz
	jXvZjVXBjrtAW/ovl3plrUIQOH3RYhHIXSTZQaK9BD3QSKbWiSmkNF33LmgxZH8Ui1CFIFPU=
X-Received: by 2002:a05:6808:8011:b0:53a:5069:cdef with SMTP id 5614622812f47-57fc614ee67mr4236957b6e.4.1797005107269;
        Fri, 11 Dec 2026 08:05:07 -0800 (PST)
X-Received: by 2002:a05:6808:8011:b0:53a:5069:cdef with SMTP id 5614622812f47-57fc614ee67mr4236899b6e.4.1797005106712;
        Fri, 11 Dec 2026 08:05:06 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bf14b3sm96103366b.86.2026.12.11.08.05.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 08:05:05 -0800 (PST)
Message-ID: <90e24f40-92dc-45e9-9759-286e476ad093@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 17:05:02 +0100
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
Subject: Re: [PATCH] clk: qcom: gdsc: unwind power domains when registration
 fails
To: Jesse Casco <jesse.casco@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Abel Vesa <abelvesa@kernel.org>,
        Herman van Hazendonk <github.com@herrie.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261110173354.41274-1-jesse.casco@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261110173354.41274-1-jesse.casco@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MyBTYWx0ZWRfX1gqgFs/Z/bzT
 +2tos4OfgBouzR/jO+kr2eX77b/NaOB9ECknBusGt74cAd2M2RcpS3woIbO3n5TmwRbxT7ZpBB/
 YsJhrwxtcm8DcaLKVbBIke3niHNqkY4Yt4ZAxxMO2lfV7phVdF86ssfLYncm8Kb1oCdnxZ7wNXJ
 W8IVs82ohMXjdMAlFGemM/fiyxmHAFChn/xbBvv8em8DnnVuYJVcUI4VFPSx1Jp5x5F7v+yzNbi
 e41/k62ZofZ6XKkyTwbQ4am0xvBn2m7+RRJvTJh3qheFWpNgT6GAuydWdTXR7iohZNSklhHj0p3
 ffg2p3yN6qi59eA/GTFp2OHdi005ULiXHREvsjBPHRCUsp+JkRwHwzQilmzOr2pv4Y/2h4/BZMx
 bWjbqjn59mPe1THhMhxydh9R6lCFO50sle+Ifo6aJnefFwOrItGKmUlPxlyW108FwIg/8DVmAlv
 0C89L+588px+GcTHBMQ==
X-Proofpoint-ORIG-GUID: 9FcuARM9q9ueSc6HmPvQaIAk-50g1NzO
X-Proofpoint-GUID: 9FcuARM9q9ueSc6HmPvQaIAk-50g1NzO
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1c1f34 cx=c_pps
 a=WJcna6AvsNCxL/DJwPP1KA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=pGLkceISAAAA:8 a=wT7DeRT3O6BQZuhCp8cA:9 a=QEXdDO2ut3YA:10
 a=_Y9Zt4tPzoBS9L09Snn2:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MyBTYWx0ZWRfX9iMkYqD/gxVm
 UsU/AvbClSrYM1xblEoFRSDTl0U1SafcJboSoC8Rgn+tvp7rgepFcyyB+MKMBakKXV8xuc6aueF
 odQEjgPttmxvSkAjnUanLvtI8W8+FU0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110063

On 11/10/26 6:33 PM, Jesse Casco wrote:
> gdsc_register() leaves the power domains it has already initialized
> registered with genpd when a later gdsc_init() or
> of_genpd_add_provider_onecell() call fails. Callers only install their
> gdsc_unregister() devm action after gdsc_register() returns success, so
> nothing removes those domains, and a later probe attempt initializes
> the same static struct generic_pm_domain objects again while they are
> still on the genpd list.
> 
> Commit 86b23609d5e1 ("clk: qcom: gdsc: tear down per-domain genpds in
> gdsc_unregister()") made the unregister path remove the domains, and
> commit 16ba98dace9e ("clk: qcom: gdsc: Fix error path on registration
> of multiple pm subdomains") fixed the subdomain part of the
> registration error path. Make the rest of that error path match
> gdsc_unregister(): when the provider cannot be added, remove all
> subdomains and domains, and when gdsc_init() fails, remove the domains
> initialized before it.
> 
> Fixes: 45dd0e55317c ("clk: qcom: Add support for GDSCs")
> Signed-off-by: Jesse Casco <jesse.casco@gmail.com>
> ---

[...]

>  err_pm_subdomain_remove:
>  	gdsc_pm_subdomain_remove(desc, i);
> +	i = num;
> +
> +err_pm_domain_remove:
> +	while (i--) {
> +		if (scs[i])
> +			pm_genpd_remove(&scs[i]->pd);

Do you think we could introduce a devm_pm_genpd_init() instead?

Konrad
