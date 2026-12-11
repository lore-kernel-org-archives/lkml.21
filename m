Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974162;
	b=0mDEfVGuaeU9SW7N0PfBMGKeWMZmKsY+Jh2FaSwrnXjNYanQIP+5eVqP6s8McDDACMiv
	 24BAXbxiWiRgtNBtPK3/4P6cm6JynOaOz4DsaRbg8LA5I6yJbCuztZE55XLoIEsU7tmjI
	 R8u67lyNTzYzXxuq0e1sSi1FZ8MGMX7MQvDZSrC6lgUzli1+s1I0zq35z1V7fHEoBDQQo
	 jtUIkq7leri3dEEso1SU53Bt7Y8+U+Isz1x/f6GhTGlANzoNNP5wQ7hBaYHcpuut3RoWD
	 PJx9PxcVPpfOX0r+bQ70BDUVi5gVsHbj5KpH4SFYyA/KDrIDTVmcXQi5jNs5jDFJfkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974162;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IAyFuUiGFeCL/sj1LrZ1V6xdrofmgYNF/avVUXb2E9Q=;
	b=UVW0qrIfENL3boGRilqYdfSIQmL1tELDhnYXKsWFM6so8UBOIaYAYACf3HikKQEVEBmd
	 S0tnM9D82OUsV8H35DKMkY/2IOYRYywLZnNH90eyXcssX4NNK8rYQBmLwyS+eerTXbZ/k
	 ETpBTa6kpn0vS8UpYR2ss1PKRUEA6u6MENyPp3QR62ZCc6RzET1nC+3ip9ALXRLFLLOgB
	 yJudjxv2zdT8HOranVzqQO+4XJncfSH3JqtsV30ZL+9V0iAI2yi0WYyu/roPr1cRBCVmO
	 kCYQ3RxYNQkaMzLhi6fEAgtglUuBqOqnBeTFodzDWbMox2jL5kLQs9ZjBc/hYl1oQOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MCXLHPwp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hh7NnVUF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44F98606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:29:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44F98606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MCXLHPwp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hh7NnVUF
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB6JTP63981296
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:29:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=IAyFuUiGFeCL/sj1LrZ1V6xd
	rofmgYNF/avVUXb2E9Q=; b=MCXLHPwpD+C7DJCW5lRiXa823iR4b5Xj7ru8gZ6c
	J4rLTlTOOlJp+lX+wRHdOXmhG8wR/2QNw3dJoaSaPoRwBdXwRp0IFTQcitaiou5V
	tc46ilEd6wAV4d1u07m4X5XBcRnYsO40xYYAGy7bvfaoiw3lRYLumhDrIGwWsPeM
	7tM1L3fd1RqDnZgnVnjQDd8iQv/uI33WX23KkxWTXsB/1c0hH8+wQA0V3WHf7oKW
	yiVOxSc/9RKDHs+7n06ldIqh84A+tAkf5yKzH5kpVjbsHXmU4x8PsrYb1Xm6Ccb1
	QZECrzoT7Dy6EgIbJ+M+ceOhDxxoE5/UWx7VgCouYfeXZw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8g815-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:29:21 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0651873abso4681795ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:29:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796974160; x=1797578960; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IAyFuUiGFeCL/sj1LrZ1V6xdrofmgYNF/avVUXb2E9Q=;
        b=Hh7NnVUFM+G5u6iq18jc0UT0WP5r8qQvI6kT0WhXfCNhRjRVB63b5oL9EPvYW4q0Xl
         0dnnZCvNXtRZxuEKIiewXZVPLqLJ2L4JhXeCQTXdT/kVpYxT5RikJPMduhq2CP00s2TZ
         wwxu4AEuQDO90UcoDRPZvP61xzif1AYteStSNW3thjlo6pQ6kVGjfi/gXHu3/56U4hdU
         GchvWMlgLdLd92I1WKLxcTsW2QbkwN3jbyca/G9RG1Aaj0lfCKYHt3lGqrvltTGLKlpg
         lz3fpolJjAf2HLNawHxuqXPW69cQmLzDPc89QhsJPc14gv/1PorVrOcsD7DP8pprr9+a
         S/WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974160; x=1797578960;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IAyFuUiGFeCL/sj1LrZ1V6xdrofmgYNF/avVUXb2E9Q=;
        b=PE4Tkc4VnRXyH5unYB38QzX7P1+uxRGyiLJ5AwVg4rv4yRU1ne5g9qFBe7+KReo8PB
         7lBIBQutIbU+YsMaUrH1h9UuBikMSOepWUG4ne9drkt3G89H9fHh+QHZqxuqm6GA+SUv
         DZFgOYDQN49pKzZu516guX5FTqPDjhEsl2Wntb6TtaeBOBnmjBdr+WVQ5KyGqGfosq3w
         j4+9a1EkfyjMn5BVYIrKgM/LkVKUAsr8j1NYhW+a0vDqiTuSmK0vOG9HqtE5recR03aC
         c8xphg/9TgO9i00f7mFg9Rd1+ybiB50Kcztu/k83unB8gIXsxxkkMR11b3QFyY4lZBL0
         ZdvQ==
X-Forwarded-Encrypted: i=1; AL+hErEDkqO51240SZL2n3OhH/DnBSVuXbiFhKQpGX6zbsXzsNb0InVZ95E6QjqoCjl8DRzvc8F3W/uTO5Opv+U=@vger.kernel.org
X-Gm-Message-State: AB4q+uElNR1opSeZDGz4FqblYb25DG6Z5ZtcX12P2zJiorophq/Ehbf9
	aTblZ4Sl8H/02m27t/1Ls3M2IbpnJOt72OolggCHAkE23iMQS8S8jXuAtSt41x+bu0aFK6rzVcH
	alyv7GnzPAxDrhBzRlEkG0Af4UibmjbJFAzTf0/qLd/K6xs2hxe84EE/ATSMgYmXOuko=
X-Gm-Gg: AZFdTZf0EI//s/DPD3FMV4CTm3LPiWwlxk3upT2fB51ToFA58qQBUfAohqBX10n0eCB
	HIhjTGLjK/S4mrqbgxTDr/JGHEdWggaevCmVCFOtGJCv/teijZhbo2T3sWYavgwsjw2kW3Bu3Oi
	aMYgdT9FQ90dVtM/7qFSq9qLPimApEMK6kaBzMZqLEmV7sjLexEJ3TX5+mnSu2ydy/y+w9j9rVF
	BjZcE8J1n6wdiXXtEFt3lIzf/iNW5tZyQdEye6kBRrmmD4kRJFyKM5wslPeIVqgy56gqTouSg5b
	y+DubGMJiYd7FeRQS8BmsHZCdZE08p/ABvhQ+EYzlov+mSGk2a7jP+O5syw0ilSpxnJe2+uhOCO
	uBAmAWN67BMZKUOWUxs4j6ptDEusJLqWJ8KKEOcMf9t63H79lgLfnrknYRyBcskAbJi1iR6BnNg
	k5p9cDlp/jvziHDWflV9fUZSKu0Q==
X-Received: by 2002:a17:902:e541:b0:2ef:fb5c:36d8 with SMTP id d9443c01a7336-2f47b8fb994mr17170705ad.29.1796974159754;
        Thu, 10 Dec 2026 23:29:19 -0800 (PST)
X-Received: by 2002:a17:902:e541:b0:2ef:fb5c:36d8 with SMTP id d9443c01a7336-2f47b8fb994mr17170465ad.29.1796974159250;
        Thu, 10 Dec 2026 23:29:19 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990e57sm10223305ad.33.2026.12.10.23.29.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:29:18 -0800 (PST)
Date: Fri, 11 Dec 2026 15:29:12 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-remoteproc@vger.kernel.org,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Subject: Re: [PATCH v3] arm64: dts: qcom: nord: Add EL2 overlay for
 remoteproc SMMU mappings
Message-ID: <axumSG_gloR8IES-@QCOM-aGQu4IUr3Y>
References: <20261210-nord_soccp_el2_dt_change-v3-1-bb20e0b5dc62@oss.qualcomm.com>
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
In-Reply-To: <20261210-nord_soccp_el2_dt_change-v3-1-bb20e0b5dc62@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyOSBTYWx0ZWRfXxZuSFD9xl1/w
 PYnGb+briZHR16M7mJn1rMz3qJtUiub2aAevGg4S01jP5HJzxeUpZz9AK59D/+IvrcQ5rIJ1yTE
 XPOP1beQHnR1WgqY/N6MxjM5n3ewWOp9M50KWNrz2LMSm4lmdPLn9C4W0b7qwFcTxelayOv6EtR
 sbq+JgZXDjpdPdZ+n8uOvm6p1/5gMpUiOKvKJvUQ8Pdxdvgy+5x5lD5+nMip6VkpFPvtypTVkLG
 ojHacIc//q0A/sendx8FBa6mOaIZ8yT5qC8Letqqn8zfBr7VR3VvppeO6Aaek+9hyRIFe/yLi/3
 kNd0nVN4K9cy2ra0zDLjb0RrxW+cOElQQpoM8J2F6g6THvu8s1sVTAcSqa98psk6kmZRXlOMjkP
 WV/2+Gao8nilYf/5KWS2GE9+qngqKbbFPqV7AuYw9hnYVAQvFHEHj+uhjUAGKN3ZoYu5r0bj6Ym
 P7P2z1AwisOBigZ5WfQ==
X-Proofpoint-ORIG-GUID: trCggr9WxMWio9qbYhNUKkoMIaI64pBH
X-Proofpoint-GUID: trCggr9WxMWio9qbYhNUKkoMIaI64pBH
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1ba651 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=EbmjFad9-Y56oQMUvNUA:9 a=CjuIK1q_8ugA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyOSBTYWx0ZWRfXx+W4TNviAubw
 eKduTRq/UeE//vZFXUuT/RfR+wAt6ngkUNFMyEQTxou2u+pNqUz9JIb1H7RTh+Jp0LaIT63WT34
 3VibrAwriO7K6QwN00LeOZ+BhCA+8oQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110029

On Thu, Dec 10, 2026 at 05:49:13PM +0530, Anurag Pateriya wrote:
> Nord boards currently boot Linux under a hypervisor that manages the
> IOMMU streams of the remote processor firmware. When Linux boots
> directly at EL2 without the hypervisor, it owns the SMMU and must
> describe the remoteproc firmware streams itself.
> 
> Add nord-el2.dtso carrying the iommus of the ADSP, and CDSPs
> and apply it to nord-ride-embedded and nord-rrd to build
> the -el2.dtb variants.
> 
> The base DTBs are unchanged, so the existing hypervisor boot flow
> is unaffected.
> 
> Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>

[...]

> diff --git a/arch/arm64/boot/dts/qcom/nord-el2.dtso b/arch/arm64/boot/dts/qcom/nord-el2.dtso
> new file mode 100644
> index 000000000000..2bd816ef8703
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/nord-el2.dtso
> @@ -0,0 +1,28 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +/dts-v1/;
> +/plugin/;
> +
> +&remoteproc_adsp {
> +	iommus = <&apps_smmu_0 0x09e0 0x0>;
> +};
> +
> +&remoteproc_cdsp0 {
> +	iommus = <&apps_smmu_2 0x0360 0x0>;
> +};
> +
> +&remoteproc_cdsp1 {
> +	iommus = <&apps_smmu_2 0x0760 0x0>;
> +};
> +
> +&remoteproc_cdsp2 {
> +	iommus = <&apps_smmu_2 0x0b60 0x0>;
> +};
> +
> +&remoteproc_cdsp3 {
> +	iommus = <&apps_smmu_2 0x0f60 0x0>;
> +};
> +

.git/rebase-apply/patch:94: new blank line at EOF.
+
warning: 1 line adds whitespace errors.

Otherwise,

Reviewed-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
