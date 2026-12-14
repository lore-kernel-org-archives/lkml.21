Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249891;
	b=pUWhf1CLNIgg6rE7qB4IgDm0CgTU7wlx++/rW6Ku0OxPeeLUE068rMGj+wblADKxzEsh
	 wYOdX3+/hClk1yixHuDMnf8LX5WOxl3Zk0nfmEhTdyl6e7yCCisQ//LNnUSwYNpa1ZrK6
	 cOtlGNeguah7XmTdDJ+iUPlUGa+dKvlvPhC+FLobLDnil6IllgxIw+/xyc0+xkUUHL156
	 5rCWy8eCEXzFQmBrHF+89QWdeiRtpqEbg41k8xBIm6Ub1hecoUfdlqAwfSaGRJdJ3TP3e
	 JNOyq+D1nuHJArrx6svOF5qj1YtL6/YyjykQyCD3hviYn8i+NKjdj99rEYNFu+RF2ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249891;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ht25l4nk+ez6n8awLhW2Up7fgN/kUWUWsn7uDi78lqU=;
	b=d0PHB1MjcxMyz7OWy+R/Kx3FTglngP5hKlI2Oq/fTqf2r9eJ6Fy4yjQMDZ14eNYJ/ZY/
	 pX1UzNvboo3ue2wpfCbK1CoBH7oTdThSDuMhKFHUR6kxBq31S/2hpd9FF27FWI6TXI2PE
	 ZSbfPgGkSo3fWflnnXCpdNxc+V5T07bxqxlKE34gemDEsXogqc/u2McZSkaAGBPfxoIf0
	 ffm8gDy1E6bXsTLj9zUYEXJeXJCTRLjYEi6Zojx104sMbJasrLyeTq8LQj407TO+Sf/vF
	 t/Tym4YQFc+7OjB6YTskugHQ0D8FXxOpiLhPt1VtAjDJeA8hl1ae405to+IvqUX2gcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BfNDN+zL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NAODrSqm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E408606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:04:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E408606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BfNDN+zL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NAODrSqm
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHZfW1966775
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:04:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ht25l4nk+ez6n8awLhW2Up7fgN/kUWUWsn7uDi78lqU=; b=BfNDN+zL36o6K5Yc
	fWzfR1H9hqX38qz1u2HytiKvdeYzXioaBItkYoIbjxzekpmTHox2tRBDbLSDO5re
	5exfUl53MtAzhkA2mQNJCh1lmd3ROFP1aZU8GWvD9pJVlBzFaBMPBS9NRPsT4LUD
	b8qjqv9ReLmYQPkb2XWeLFg0FDcEBIoUqChXSyn34ubdSnHS4IDc8WGYhwQ9lEcl
	Uc1Ooi3SRrhmw95QMNcAIZcfjzA6y+sk1QguG4kPxQHUIgKDE2Iu/hb/Mk/lVx36
	g+RHC6j8/vnyLp4jqst3/ORzDE1uX/VY5hYA+yJ+a8yGHVJbqd60YyUMqiK+mOBD
	0sAZtQ==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu8ktf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:04:48 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7db061f9f1eso109430137.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:04:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797249888; x=1797854688; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ht25l4nk+ez6n8awLhW2Up7fgN/kUWUWsn7uDi78lqU=;
        b=NAODrSqm9boiZadHE8aPVC4CZqAxpLzWh1bk1gGusF5yXd3pzf1KxVSGpsEVwZRhu3
         JJT9sjhh+aoPyh7LM9EB6hS8lbquOSwK2MGdQm4AVe7aqv6/lQSG2rIDObwhfvVLcivL
         OARG1Gh6VzPfVhlAcJ572VpR79n9ik1ZA5yieSQxKPHTBH2XsijrMzcC0TdR7PAcGs4m
         NAb9FzJLbPwBtR4foJ5VZViPLtwXGNvePUfUYJU95auVgMx1eG8jCon5DM8ef4dxswux
         JKHbG/mzFCZ1wHJfkjsjYtY4axMREmooDdSzJUiFQC5dQoLcaVSFGa2FxvLDp229sTqE
         HHZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797249888; x=1797854688;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ht25l4nk+ez6n8awLhW2Up7fgN/kUWUWsn7uDi78lqU=;
        b=YLZIPpKdwjI1458B2NGj/nhY2iTI+eXjuPCVjP0q+Cip++0eXt/lpeq/UFtz5tPjoZ
         +gbzH7gpjrqOKqOx0+57NTVeTcTdDeZcGP6jWsFpi2adXfHFTMHkhUD+nukH8/mtfTtU
         UiYpj0uGWdwHTEG6yabbz/sEmKJjqeMT6AG0oqPIV8V5ZL6KQ0uQJhQd7N6D3Bm7oa/K
         1YwfwfMXv6hkqU9EzdiSndjN2ErAjXDWh4VUd8eIrYBJCoG2zJx97R9pvcf4FFd7ZPxE
         EAt06oeT93skAnh0C2zEvRFzD01ArhAP2x15M/8oocjMtRSZFu4yajmKbqdshltCmxBg
         S6Gw==
X-Forwarded-Encrypted: i=1; AL+hErGC9GcE7PDh7A+pjjW64sKaC1IwOiHwdD45CSybrkVy0irP5oeegvFAi4tt3hAGKhfaLHoBP/FAapHaCDw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7iSViKZIZMxPNOthgbsibv2Q+oNbh9cCgSCQts4dTmMWy2r0N
	YVClFmFj2qqxLt+PXm2AEbPuOdIZzOVc3zU56FU7yAlS03BZ9joGpm6R3IZBQLJ5ZXvWYKhbiJ8
	ZYTxyTkncL0aPOJCYxiYMzeXN0kJObKOCy8Dbdh/NvfwmPGyTSVhjY7r+rAZA2rekDKQ=
X-Gm-Gg: AZFdTZemE6zb78QD8ty7NsqxB0Wi/1FTvL7LmQT553BF4f4Kp//b2Vq/QY2Xr+T8B3S
	yCyeWQpQNqQYoBMN71bd5mPHgLH8GbTWIvTzKng+SgJcRkfJ35o/puPJh5CH78TrHz+tQ8/0si1
	fA1w5Xf/3HUG0bUJPdOyL1Su2sYoIcxAS+OjZVkBaEf+YT9YqQqv01O+mB3xyRdW4ZHSQE5y9NU
	VLS7+bYY86KKa+Lz/uK133XHr93YWMKc4O95mYk+7dJLyauF0vOa4+z8E1tFdE4br2QZ4hOatWM
	dxvLHuTNJkg1aOUhSeV1SqsJ6XgxuRV16sHCt/inkBPaugZQ1QpXWU7MGcV6rR5+3iS/8jmiMNZ
	pI8JSXBuwYZUQN6uAwudekXgvuCzG5AYHfjpAuZl3B7aMDV6MHC+8hBTP9NtgaGgQFnp3//k=
X-Received: by 2002:a05:6122:c8a:b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5f17c848823mr3777938e0c.1.1797249888141;
        Mon, 14 Dec 2026 04:04:48 -0800 (PST)
X-Received: by 2002:a05:6122:c8a:b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5f17c848823mr3777901e0c.1.1797249887669;
        Mon, 14 Dec 2026 04:04:47 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601788f61sm171150566b.18.2026.12.14.04.04.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 04:04:46 -0800 (PST)
Message-ID: <9a767a96-4526-48a1-9b90-b0efe4ad1862@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 13:04:44 +0100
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
Subject: Re: [PATCH 1/2] soc: qcom: mdt_loader: Fix segment bounds check
 overflow on 32-bit
To: Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Andy Gross <agross@kernel.org>,
        Jeffrey Hugo <jeffrey.l.hugo@gmail.com>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
References: <20261206-mdt-loader-overflow-v1-0-9bf8e7781247@oss.qualcomm.com>
 <20261206-mdt-loader-overflow-v1-1-9bf8e7781247@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261206-mdt-loader-overflow-v1-1-9bf8e7781247@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NyBTYWx0ZWRfXydTULvgCxe/j
 X7q9AI11y5LNcBjsolu1zYYXsSDHdcKaPgTHHqq1v9Sn+M9VspjxKozDGCdxsIVpEXNFlJc363c
 Dqemh/yHByWTZzC0KAGhVSim58Vu1X0c+ocEWU1FyqRXBaLlVfZ5VQCLhZGf+7lf9qgF6qvYDuo
 PzhTFXurd4o3i3eziXpmqpPw/sJUbOq1Hws5SYRR4f3HKE1saVOzMeOETTsOo1wtGnkAWR4/64D
 TQAviU0AlVl5plmWKjCXRAiY7ipEQW+35ygbvu3BNCH8CZv5xNpTClYjQ3LusrKG4ly1Gfs1Mmk
 cfyAihSqEt1NaDHBtKxmdpdP4PbfPhCELYgwhyrZ07IsGjtxPGsa0nRCsj4VUULvyXfY7ejz51D
 j6JVdZohrZJbUvC4taZr5H9OPBcgfFVXWD7G9Cl9UqM06IW7RY7Dh4DpvMErFlsrrGBRA5mhKqi
 ZZ7YW+p/rzg/moj2ycw==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b1fdb60 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=tDHUFU1o0ahlA1uDPosA:9
 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: zLIVayGX3QIPL1g1KtAy_-TVLOQP4YFt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NyBTYWx0ZWRfX6T4G8+dqHagX
 6wv/xvG3FZJYNFamk/Ugvsfc99NVw60XhumQCiRWYucX6OP65U8InoqGLPXdArgCC3NOA/C0e2G
 In1Y5MpBoWvAEAMN4fY7PeuVo2mjlTg=
X-Proofpoint-GUID: zLIVayGX3QIPL1g1KtAy_-TVLOQP4YFt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140047

On 12/5/26 11:26 PM, Abel Vesa wrote:
> qcom_mdt_load_no_init() makes sure that each loadable segment fits in
> the memory region by checking:
> 
> 	offset + phdr->p_memsz > mem_size
> 
> On 32-bit platforms, offset is a 32-bit ssize_t and p_memsz is a u32,
> so the sum is computed in 32 bits and can wrap around. A segment with a
> large enough p_memsz then passes the check, and the memset() that clears
> the part of the segment not backed by the file writes far beyond the end
> of the memory region.
> 
> With LPAE, the offset itself is also truncated, as it is computed from
> a 64-bit phys_addr_t, so a segment below the memory region can even
> pass the offset < 0 check.
> 
> Do the bounds check in 64 bits, where neither can happen, and only then
> compute the offset into the memory region.
> 
> Fixes: 7f0dd07a9b29 ("remoteproc: qcom: mdt_loader: Refactor MDT loader")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-f20c72c2-eeec-496e-8e64-0d17d216e416
> Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> ---
>  drivers/soc/qcom/mdt_loader.c | 12 +++++++++---
>  1 file changed, 9 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/soc/qcom/mdt_loader.c b/drivers/soc/qcom/mdt_loader.c
> index 0d55e9e0af3f..0009e9a03e17 100644
> --- a/drivers/soc/qcom/mdt_loader.c
> +++ b/drivers/soc/qcom/mdt_loader.c
> @@ -346,7 +346,7 @@ int qcom_mdt_load_no_init(struct device *dev, const struct firmware *fw,
>  	const struct elf32_hdr *ehdr;
>  	phys_addr_t mem_reloc;
>  	phys_addr_t min_addr = PHYS_ADDR_MAX;
> -	ssize_t offset;
> +	size_t offset;
>  	bool relocate = false;
>  	bool is_split;
>  	void *ptr;
> @@ -396,13 +396,19 @@ int qcom_mdt_load_no_init(struct device *dev, const struct firmware *fw,
>  		if (!mdt_phdr_loadable(phdr))
>  			continue;
>  
> -		offset = phdr->p_paddr - mem_reloc;
> -		if (offset < 0 || offset + phdr->p_memsz > mem_size) {
> +		/*
> +		 * Do the math in 64 bits, as the offset and the end of the
> +		 * segment might not fit in a size_t on 32-bit platforms.
> +		 */

I don't think it warrants a comment but I'm not entirely opposed to
it either

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
