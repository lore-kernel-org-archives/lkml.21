Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328003;
	b=JV1IOwhgl/m+d7SC2F9dWhmlQB+XpgZT0JCc9Xux7HmlJP1DxBGYls4H4V/X2oPPoYiw
	 w2flP8Qsh7svQ77I/YT5Jh7Ppscl/2nC80sVWJYuuZSBSyr6kpr2Gg5KYpmeoAjL6mFOp
	 dP/uiUkyJDFk/JmRNBcnWG/wrwji18dXWr0nGvnpm5FmRnoFvBBiAO+BNV494zKvW7gqu
	 wAsAp5pHpPInm5IprTZxGPPNz1AEG8HIlZZQvMqImqzZpESu4pyxQgrwj66Fmu4SHykxe
	 r11/qpv9H0Qq1+DRg1Z62+gf3uGkeiqERgAo2HBLi0C70y9dGWkDwL9UO2xQXwDDvDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328003;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NYLPMywjHG7Pnk29hfmUFWGZ32hH1Itd8C8SKMac994=;
	b=i1KN7M3MVbOj0WXlWp+mUIDeiapfuamqdhmjPAZpmwrpTJfdcViwAnkeHj68TPoyuHNn
	 YDHK+IEe8PWrNScAqcTqG19/Stgc7wTytfbkMrJCcXxx20QS3bjCM9H4dNanmaDHe9RQZ
	 b2gLypguuSbF86dSXSpCwyZouatx1R4JYed/VNUr8Lw8s8G+bPdjTeY158JnRNwRO1MpK
	 iJ81wl30a3tCDgVpMAp04if0zllDQSSvpS23uUHAdHedZlj5nTy2B4yliqoCsyCwt+Ob4
	 +kIrAv6Rp32DjtSdDw+B6On0rOawB5E1aACU4rMwkQ+21LFlZIyB3wLcIbOwbeLWjkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rq7toguD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ckFtawoM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68065606A689
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:46:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68065606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rq7toguD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ckFtawoM
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9VOBn726349
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:46:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NYLPMywjHG7Pnk29hfmUFWGZ32hH1Itd8C8SKMac994=; b=Rq7toguDPtAOJZP1
	ZCaWu9uwOxQbRMJ2QPG9X1ORGxy4BDqz2K6M9jUrzBkozJ9yJai2/otiWzd+eCc6
	xd/Kw2MawyX1mGIT2pl+fsRa0mpCD7Y2N/GcqHVGDCWxey5xmaxKW8nnI8SFq4Pl
	pSrcvhNR3baRU7KN2VjuxE5q9e6Pb3leZ+dUjSGtypb2B5zCLkDEtMVbY2IxaGaW
	KetbOfB3HFyXYtv/xOT7wQkXD5+nCWedVE5t2cWj1XhOW9WUXwMZyTeN+NV6HCWH
	DFgSp2HS3bCVnKusoK/T1pODwfP+0/d1qv3VyblMsn5UlkFYkKWi4Ji3U0kPhcZI
	eEnOPg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuht0fy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:46:42 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55dc507006bso1505551cf.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:46:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797328001; x=1797932801; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NYLPMywjHG7Pnk29hfmUFWGZ32hH1Itd8C8SKMac994=;
        b=ckFtawoMKfRQ5BsbOOPduiCFfrmmgoxQAc0IApkA7/2xYxJYw8L/uk6+fqzQLJBKD6
         HcYDCkkM70uqfJCOfyMnlnB8s5tSRCZTyp9u4O4X4FRJZmUQ9IE091ZF4fbz1mPdVqO6
         D4n3Vza6i6NxKD1SbDmL5Rm8LoMTtzMSg5q4IxZxTcA/YLpGnG4WFRKyHPObzxFyUj72
         5PjKaN0bChMpjb5Y85SaXX6nooSmfBmsUU1KJT3ywQ3T+FD557IfShikI9NsSdhlgfcX
         MlJkmlfQIKhYiFtjh6ke8IhXjdHasHQyky0fLSGZOeGZviXNj+gmWReLZ50QztiJ2O/L
         UiCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797328001; x=1797932801;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NYLPMywjHG7Pnk29hfmUFWGZ32hH1Itd8C8SKMac994=;
        b=hLixxDp/QG9VH4Pmzgv20XHmgpM8bRuGOuqyDGRTCeJDf7x3aMTyuBkDVhaKNaADqv
         Rrlf8swJyPUKztPdDPVd7OC4Sjn0HboaDQrqJOqH+Ezy7VDwwcf1iAbkRu2/ThDT2muh
         UViYoT3c8f0SMcWt1BuKi4HERdBvSJZDQj60T3EBHsX/07u2W9LQvh+n95LIxglLEvZR
         wtgpv6mIS9drljg2WagaFc5khG8OmNJmAZauxMp3OMHtZRBDfv4lxa/bWTpMkvXX8jNP
         WAg/bdpUFi4mU7EyFcY7fKKdOhBKmwV/w/yWP2nhEflxJG6EaNOjgGylINPRhq9iMktt
         FvLw==
X-Forwarded-Encrypted: i=1; AL+hErFmLXxbKA1AUQJQxax0uaVACTVZvG+8DDTOxp5ujhJDImCKcT7dk/SV3eOkzgew/JH7xlXmXmoTvtqcaRY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Q+gKJ6IeLiI0wb1fsoVARVhEnelFGqdZpxmI/ZftOcv+FglII
	Hs0lztneXwMk0Xy4LzGbHJwRUyvjlbZKXS/7nF3LpfJLQzTuK+WRWd3Pn9Aa0EpEfu6ZSniWK/D
	2r1dtRGWul6mhsi6ydhd98kYjtaw2iHVAv4IbjOJzE1EvPK7Gi3fTvS3/+2FHQp5gE+E=
X-Gm-Gg: AZFdTZeByx9ONtrwmO1zLVwnLkzYkpEOP1HvcdlrTpw5ZI2lFjmhLlMy2voAw/Dj9Z4
	Ow8HV2Hbwc42NgHu99BIe5k7OvoZ+8pzvdNjdS2pZCp2/intxEM43OBMUpnANRoNZ2FQfzYTNzZ
	Yja4jSwWmeRPr1+eUNzS2G6UzVWgJmlmQkn77ddxRVCDvnlqT91Y4Ev0D2YLuwEWAdHc3h/QAeN
	8JZtArXXani1t3w9/a4jItpRga3rXl2VPZhZb97cb4uhEjgxwMFdIS4OXJMJGEOtoHzYlIF8SxM
	D3Hhg2zys26RFZhEh4gIDYVXfBTxTKP+Y7WmWpjBcWfch3feromRvaWLiLgXB/24nRIE+YQJcQT
	uhMsEv4sMRtRk5FNdyZNcAwxiJ8if7CRVuEbS0hKUmA55iuVV1eaYNr0uh6ecvPHsABV3TFY=
X-Received: by 2002:ac8:45d7:0:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5602fa29c80mr33052761cf.0.1797328001439;
        Tue, 15 Dec 2026 01:46:41 -0800 (PST)
X-Received: by 2002:ac8:45d7:0:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5602fa29c80mr33052501cf.0.1797328000894;
        Tue, 15 Dec 2026 01:46:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657363e80sm39857966b.7.2026.12.15.01.46.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:46:40 -0800 (PST)
Message-ID: <3b40bb93-e3b6-407c-afcb-b6b12fa3773c@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:46:35 +0100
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
Subject: Re: [PATCH v9 7/8] arm64: dts: qcom: Add initial support for MSM8952
To: muzafferkadir@mainlining.org, "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Jassi Brar
 <jassisinghbrar@gmail.com>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        Krishna Manikandan <quic_mkrishn@quicinc.com>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: David Heidelberg <david@ixit.cz>, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-remoteproc@vger.kernel.org
References: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
 <20261201-msm8952-initial-support-v9-7-06eea7c97f69@mainlining.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-msm8952-initial-support-v9-7-06eea7c97f69@mainlining.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX/6BlQO4aakL/
 OewTSqqhoC3QDZylrd8VPz6S1aXwVjYYtkXZkOQM6aZ0OkbaPSSWqgwb94FlI9ymW6F5i1TdJPk
 7IaRL8OXAGdU7nfGiaBO/dW0reKhT48nerQ8PPs6G9yxn/ENL0/kmaCaUXa0kcja990ODLJDEZX
 fOtBKhlYrLeooxzr60lseJJojRFbUuryPUWK4i+kbQdP994wxw/LQe+crn+JkbBCU1VYO0vMuWO
 xhCweh6vsj5tfnXreJjrPi8u1xw4uM1Pmi8lYZQXPZPtfDpfHhNgfVn4m9bKfxHeTuXYppFs0mm
 k/64b0XYaTfaWuZugvukWZihiqXD0UIPyB+GVJFqyGcxNcC0GwK/EgZXC1AK93eha46/MBW89WN
 qur2h44hyTLAPKRDLKOnPMW0nBH47D0Vu9fyINCCXsdPny0CZzo5rbG7uiqhLOIrKxEjq7ElHUT
 sfH5q1dYkZNpIOkE7JA==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b210c82 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=OuZLqq7tAAAA:8 a=S0lA9zPEKkImxuqWPN4A:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-ORIG-GUID: O-38XiGFAOZ002usexkRWKxAkYZdMPjO
X-Proofpoint-GUID: O-38XiGFAOZ002usexkRWKxAkYZdMPjO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX++uRqz/TU8jx
 cELLdmo5N3swlBNxrkKgCYbOqbGWFte+m+mN+Bge3z3Nrgw4tz0rlHoOYy7Ap6GdRCOP3+C3VqU
 zqMh9RfJXin9bkS9qFrc+o7wDqSew2I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150038

On 12/1/26 8:43 PM, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir <muzafferkadir@mainlining.org>
> 
> Add initial support for MSM8952 SoC.
[...]

> +		usb_hs_phy: phy@6c000 {
> +			compatible = "qcom,usb-hs-28nm-femtophy";
> +			reg = <0x0006c000 0x200>;
> +			#phy-cells = <0>;
> +			clocks = <&xo_board>,

This should be the RPM XO

Konrad
