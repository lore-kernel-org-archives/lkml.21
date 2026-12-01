Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796119449;
	b=EqgdAYVgK+gyQmj65mzZnPXcmb60+uoME8q2E1hgkuAl+aQL9fX8mZSqycKBdpeBrFSu
	 gM5fFW02riR6ZSUq/aMEF7gd332hmra7WXLhvrbwzQX03CzhNi31ZBug6/0tMbg/71O/U
	 /uI1kXOdJSbACPiNYOHKmdTcCM/bmPuRJpPVe74ATwx6/Ty1iA9Xgqu01kYrwKRZdpi2S
	 8LW3LTHJwyz47nGweXGluF0OzdeTI4RcOtAAIW8PW26q0uC8R9g91vdRHmsmjSsuI+b78
	 lb8at/TEYrDu2ci3OK3KIZDmv/9KwWzuoOkO93RQbfH4Z1KuXLXw6caKk4e+yTUpiAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119449;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=W2PFcMK+oyq+zHdFhgF1VejHx2wTmtdAPSGO3vA6CGY=;
	b=tIWJdmBG0XBOPwN9WAPN7yDhIFvWboPOOy2ut21XJxF/Nbx4uOcuQ3tHgXIPJd1yKlCO
	 ZqWVx5GokNSX6/+WPTrK8u+2qv/gUVyjWZPkN+uOIYIEoPRa68ts/oROoNn98TOKx1FxO
	 FkiPqqgx+stk9BaM6rJRuPdodmE02u+2JMY7Oinl85N8Ow/jSN3T3JVf+UBN3PdQEi9Bq
	 y64XTUIOoOj1AWnqL07XkqII1+o3M/AMh41YG51p5e8LA4Xf3AIwU7MHge+mvENln03xq
	 cOm/GCjzQg9LFirVH3sXC6PjUrPq4IZrLrYg9APkZ0rga3gfiTxrrdzmDbpW/fWpQOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jznl+SGN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BXJ7CzD4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B396606A327
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 10:04:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B396606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jznl+SGN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BXJ7CzD4
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B16mg3O469078
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 10:04:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	W2PFcMK+oyq+zHdFhgF1VejHx2wTmtdAPSGO3vA6CGY=; b=jznl+SGNRnO7k2jS
	/N1FNpSytLAg18TCmfKAx/bOWh6sMJOealvBsAwH5Cvbd8Qy0v88Dj/GkvfZdoc5
	dkkOK7fB2ARwnNaWVcXySVbogh1dTKQOzw0ffbQbPYTV5ADc8D7i9MtxO03ZBEvt
	EIYqtzoFynGXm/ELGYYdqbwKRYUYYIBHnt6Ad8EwQ15mqnWPXo5LLh+o1CkD0inK
	aPZht1OGigUUgZopG+iaHg09MsisROKANBvtQ9UJhZXHajlva40tMTlyR+LeO8AY
	OSk/6yi4ue+vL+FOb8nWDa2CT4VuLIhfMIsr6AddkPN00g7Iq2BbXLgews7f85qP
	jo6x0Q==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa20tke-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 10:04:08 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0ac2d8225so71966585ad.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 02:04:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796119447; x=1796724247; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W2PFcMK+oyq+zHdFhgF1VejHx2wTmtdAPSGO3vA6CGY=;
        b=BXJ7CzD40JqDnx2FQ6gsnnLiHyH+U3TdZ2Ef2Krd038MjX+3Uew+YqXhCjgMmMs4qu
         oVxP/Aq31Uioi3omGed8Y5wguoVVWDbF65terKw0Z5A7GPtNR9gueUS8YuRElUQLDncW
         w0tFbQeIZOv7p3/M2mnfkwvdNqt/8yulVTyBXSpdBO0uXPVduEZrX9AvoBOXN1ES47mQ
         44O2Z3Lu+ivYiLzxJXxw4By8MWCFbvTX/bqkCJ/B+5oVotAq6a1ZHfcgM/9FuHuabFMQ
         bA0EJph+es0PW021QDeRbjZ1td/nlZnRSTmkIt8F5ebmA/bHpHXZOTRqkiVy0OA07kyK
         exLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796119447; x=1796724247;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W2PFcMK+oyq+zHdFhgF1VejHx2wTmtdAPSGO3vA6CGY=;
        b=EEuVajQR+8xzvfOCj6reMGK6Ncd/rpmSTV9P8m/9LSIk10hApbXIIRwZeRMN2V73W4
         2CoFwZQwS+T8H52Z1d9BsrUWi8ZKD78diBdUS+RB+QpZp306V9w0neYZdUETVafYVdXG
         tIEJXa0ITY6Ot6JoMPc+cCyGPzmtmpO53Ay4GljYcy9PfGkIlrf4Ss2AJ6ruLNJmo591
         BKEkAoVlvRxKsnnGK3KDfQeRvvyf3L4SMaoVF/B1+iLIKmkIqe7Q2eAE9cSDQ7h1PrXQ
         roxa73aWloroCE15WZDCaikBbYBiGIIr0oZCmYH/UsKXhmpeyR11maKBux6UIhikUted
         KcLQ==
X-Forwarded-Encrypted: i=1; AL+hErHx6taDj/fuUOOsNfU9hzj8WgLLVgRpgvo8kbkXelAxNPd/jPMkaIReeEHDqEb4+ZTV1lOJOGhLJEBSxns=@vger.kernel.org
X-Gm-Message-State: APuU4Z9hzh8T/f1/PWHYz75MIYQVmgy1UIvLQrY8Fjb5ki5+J/X8NXzw
	S4pjFH6OGQEJRMdBwaXMjPFXctxFNQArmE8R6+k46YmPMgfgyA1faG7vqCx/Nhc2XXSXS8PyPJX
	w563LNlqjDP78O/7j+m/3JawyxkR37WrD1ioWe7mqiBnf75FmcOyEyRKHM27lfQ77gZU=
X-Gm-Gg: AZFdTZc39R8D0jA0q7aUcKHoOSstw4XkfAKNe5Sh9k/jiDqjlR6/TO0VApG4Aukz1CA
	oaWT3PhZ5OKUNvzZRKijxQLWh5cuK6oa1gRTjfFF53WeEGZr1ZxZUEHS4kwetwWxlZM0QQK43s1
	C4tih0inrusl6jBDVJP8+NPXB3oijBvwwnDGOuiwTxEEHqVI8m/OE4AsLFwhvUpKF51woL44y18
	gYXRYf8gZGFThHDsA4f7Eudmsyn3fpK2iiGmVEvVVlMuw8yRvXfxvPu3N4jgy/2I7Ml3wKQHCb9
	4AXQJadO6uxd3UW90IIX3nlfW+PJZVWs/6PRIRfidBNIfEC4gz333kpYKg75yzNAkk6LDVwF5EV
	PZd+b5foRJZuJDGZjkR28NXCNa8BK+2tBM1NPtj0eaCRHVnVPtCr5jTHQPAJaB0wtwO4wrx3Ftu
	tW
X-Received: by 2002:a17:902:d2cf:b0:2dd:b6e7:ac1b with SMTP id d9443c01a7336-2f03ef3d3b0mr407997345ad.2.1796119447316;
        Tue, 01 Dec 2026 02:04:07 -0800 (PST)
X-Received: by 2002:a17:902:d2cf:b0:2dd:b6e7:ac1b with SMTP id d9443c01a7336-2f03ef3d3b0mr407997015ad.2.1796119446867;
        Tue, 01 Dec 2026 02:04:06 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f04913a77csm173833795ad.34.2026.12.01.02.04.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 02:04:06 -0800 (PST)
Message-ID: <e6bf5680-24cf-450c-98e4-cc37f891e41d@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 15:34:01 +0530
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
Subject: Re: [PATCH RFC 1/3] arm64: dts: qcom: nord: Add remoteproc for
 ADSP1/2
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261201091727.415871-1-shengchao.guo@oss.qualcomm.com>
 <20261201091727.415871-2-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261201091727.415871-2-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0e9b98 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=jMnSl_CaGKSVjqL440gA:9 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: MOEijEeJQwAvtRHqDjLfWiKV9k7xnSVv
X-Proofpoint-ORIG-GUID: MOEijEeJQwAvtRHqDjLfWiKV9k7xnSVv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzOSBTYWx0ZWRfXycLuONHbujOT
 vqKGLXCqHwkh9LPg3xbLat+LvciMp19EpShnPF0YYW1T5l4jDTE4f2fCT6+bZRg4zjgevoQLgyM
 VSm61cS3CEFOPAZoIklUHjjoTb8kCU4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzOSBTYWx0ZWRfXyKbsUA2dLW8j
 f3Fo+ksWb1XG3X1A06WZ35CK3g2zWowN4pkdyh95vCtySSQUwIPQROQTjpogjmWhRH0JK6JKGdn
 0PeKkJGCWX+8tY8nrwRYYiPa/uOuE5iQQdF5QPDEwyvmITGul8Euo/yxdqMq9wdjg363lgpDCnA
 5igdt4Jz7ZY+0rg/w3r4qaWGK6Q61QFEkPpuTVCx9GHv39Q5W0RFHRCTzoTeGGYsSerRQQsWCGw
 zR54Q7Dd4GRWm9btSCuRfM3euTu4Pd6yy6Yhigow/qIVWfe5/mbChOhFWi9DqumiYHs5Uupsamg
 /aQ6AA6DhxRlTmmwyMvtbJQR6KKvswmPfZAbpg0vaBUIxQm3OIO4JkFpKBcWQ44i01nA3lyT1IN
 6o5vFkOTX3qVrpp1hnl7Cgn/FBNzKktrTp2xo+kfY2IGS5yDq2gWTTVgG5Feg8GlKJhqTVyKiTu
 8x6Fi8hRa9QpAuNsSlA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010039

On 01-12-2026 14:47, Shawn Guo wrote:
> +			glink-edge {
> +				interrupts-extended = <&ipcc0 IPCC_MPROC_ADSP1
> +							      IPCC_MPROC_SIGNAL_GLINK_QMP
> +							      IRQ_TYPE_EDGE_RISING>;
> +				mboxes = <&ipcc0 IPCC_MPROC_ADSP1
> +						 IPCC_MPROC_SIGNAL_GLINK_QMP>;
> +				qcom,remote-pid = <66>;
> +				label = "adsp1";
> +
> +				fastrpc {
> +					compatible = "qcom,nord-fastrpc",
> +						     "qcom,kaanapali-fastrpc";
> +					qcom,glink-channels = "fastrpcglink-apps-dsp";
> +					label = "adsp1";
> +					#address-cells = <1>;
> +					#size-cells = <0>;
> +
> +					compute-cb@11 {
compute-cb@b also keep reg as hex
> +						compatible = "qcom,fastrpc-compute-cb";
> +						reg = <11>;
> +						iommus = <&apps_smmu_0 0x0a0b 0x0040>,
> +							 <&apps_smmu_0 0x0a4b 0x0040>,
> +							 <&apps_smmu_0 0x0a6b 0x0000>,
> +							 <&apps_smmu_0 0x0a8b 0x0000>;
> +						dma-coherent;
> +					};
> +
> +					compute-cb@12 {
> +						compatible = "qcom,fastrpc-compute-cb";
> +						reg = <12>;
> +						iommus = <&apps_smmu_0 0x0a0c 0x0080>,
> +							 <&apps_smmu_0 0x0a4c 0x0020>,
> +							 <&apps_smmu_0 0x0a6c 0x0020>,
> +							 <&apps_smmu_0 0x0a8c 0x0080>;
> +						dma-coherent;
> +					};
> +
> +					compute-cb@13 {
> +						compatible = "qcom,fastrpc-compute-cb";
> +						reg = <13>;
> +						iommus = <&apps_smmu_0 0x0a0d 0x0080>,
> +							 <&apps_smmu_0 0x0a4d 0x0020>,
> +							 <&apps_smmu_0 0x0a6d 0x0020>,
> +							 <&apps_smmu_0 0x0a8d 0x0080>;
> +						dma-coherent;
> +					};
> +
> +					compute-cb@14 {
> +						compatible = "qcom,fastrpc-compute-cb";
> +						reg = <14>;
> +						iommus = <&apps_smmu_0 0x0a0e 0x0080>,
> +							 <&apps_smmu_0 0x0a4e 0x0020>,
> +							 <&apps_smmu_0 0x0a6e 0x0020>,
> +							 <&apps_smmu_0 0x0a8e 0x0080>;
> +						dma-coherent;
> +					};
> +				};
> +			};
> +		};

