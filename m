Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797143748;
	b=vv/Sq9kngiKH01SkZBulaRAEBcDrvXCq3kIu/vYQgcr+cSsuN4Nku42y5QyKbi6bJ6wl
	 UzQu0i9cLFhyjMXHHu/C9qEXiQOTenv2ZdB2H/Yw/w8EyfRJA3MjeLJgf2EYojLpqQnVP
	 gppkffU6OG3il0lx/xgKBtmtmR9MpOxvPL0ksqlhB79v+li8jsPlAWn+CvwCxqWArLfHD
	 DYL/w4gOsb3rkVXv5THGFIsPP5AqfS4OLYiReirGqISJ2qr8DY/d+Xsgwi+Pw93xeDl2W
	 ysCD6Gi3Wy3/Ikx0UpeMG7pvgdxaM712YGBsd75jqMGTJIYH7AaRjELdZqnebn1DjMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143748;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vFx0By7agl+UHrL07n43XLVxcNtsyXSFia9ii8xHkSM=;
	b=ce+k+fBE7hYZW/knjRowJm5ZoABeD9goOcVEwQAzJudCzIe8n4fjhsLmkf9bCwB+z0eB
	 hDK6S5/O/m+WLTHuII6yOokpRECMT1NpZ7BcQcgmSDRklXBGKjXeZ1Yd3NqUn4xlBv/CN
	 344+Y1Wkp8M3o8mmU5/Xc3QUaWlBTNgi0w76q5pQ7AIInbE6sFmcRbFppemGmuRz6uDDU
	 dTaWJ+5rJAuAULM0rngKt9D3RKJc3tRPqyIEy7oYzoO69HVYgQrHrrpXfjFXAUkVnKoJt
	 HmagiO77ypBh7koUD/+RxAiOBdNH/VxfTstjlekOdswI+0gXEB2pWdScPoOg/7UgGHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZMT2oYcZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HySkK8XA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EEF3606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:35:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EEF3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZMT2oYcZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HySkK8XA
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BD6KBXv1129421
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:35:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vFx0By7agl+UHrL07n43XLVxcNtsyXSFia9ii8xHkSM=; b=ZMT2oYcZdW/U+RFO
	ITVEol0cl3lEUF4CONnhb4IgB7YUvn4oMQDZoA6vsUwCxwbdZzb5F0Q6fORNEX7n
	5qoT2K/FuYEPlQRxPQaAVC+ZUC9uTWj5Jc7SIR0ws0ERO6WvHdQwj6MJ4xlyET1c
	/kSpMVaRFCEwl/lv9Sew5rvSLvA9oVwwkX1GmUI6fUhHhpPRGXOQISqMQnuKnyqs
	iqMiddLqyX4KH04Ts4WgiRsaP68N2Ups7zABt+H6LTc20K/PPOvZ763wj/5bxafR
	TbP0GRa1o3VMu0LlhNw5Hp1MTxVn2bH+Q96rjiqHHZYjhZS7IY9yGt+KCjAsJObE
	OWIYLQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygta6qf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:35:47 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b574438300so482504a91.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:35:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797143746; x=1797748546; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vFx0By7agl+UHrL07n43XLVxcNtsyXSFia9ii8xHkSM=;
        b=HySkK8XADSA1AyIvAFnnzoAjSl3nue7epUuJrLVjjZHRfjqBw/zxBptZQx5jmW5urk
         zADf5M1gzg9IF5OAa29ct+nVxxuhGhblio3wHGS7iZHHfJ7UZjUJQRdzDdyWcLBmII/I
         Q50Zj+tLBae+f2Ey/MWiH6L92n5xcXxqVQSv5CgFUfXAb61DNSiaiBbYvsUFQ4RFcS4J
         sEZMFdAnYTGxnCNjaapr4WVRtwMjVdCkX/bffLG9GGmCEqGwgJXjjBCRK9F4LySwuTkQ
         tNWKx2oXL6Vb6bNk2eMyFfTcPAprIfcfea8G5KbbGs59gDUGLlnG5UkTWZA+axUBtFTJ
         Aylg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797143746; x=1797748546;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vFx0By7agl+UHrL07n43XLVxcNtsyXSFia9ii8xHkSM=;
        b=fTlXhTeY0Yz3cw/lP589cYg81+gfLo5YwUo2plBdvxOG9xqEzuNit3PbueKWiNbSyV
         iP80ZqedaLXRelZRcD9JhvFZuO1Md8uWGRTUSgDaxyWh29z6fu+iSFyuo9KWozCqsR/U
         4NMYhIoL39mNE5QuuaOFi4z/kBqITQ5FrpU722qNkFdtbJT5i0ylVYDb45q+C6hw5U5k
         10/zQxs/J+VMOzyACd979RShPKYMUW3LoZSE4S5pTrOUfl6c3yu58QP6e9qQilOwAAFi
         5vvYCfWLON3f/QyVOlu9nuHFsUoICNJ/R4r/32YvG1IBsUdEBdp9Yc8AxkxqHG5AlD59
         PjSg==
X-Forwarded-Encrypted: i=1; AL+hErE/8o5TkJZkVDBTDQNbYN+spzDRVo9C3kCmr6cTXoZNOxLzDmt7mpaAW6V/le5CbVIf3Q6wjtRCULZnEGg=@vger.kernel.org
X-Gm-Message-State: AB4q+uH780n7aXaDKXNiLJ8KcqLRJVCuQpskrlne4Iyv0oRuWXGbyoae
	53OxGqmAbnMP0sBf+uMORgc/lHXYEVg6MtevMjG8r+skrgHjtEDvVDwRzM8k9QdY5AUHfFVVt/v
	wwT4CDMp8NQe5D24nQE7q7yYAGn5AAfGgk6dxDoxEIRFdbdNwZ6NLdQE34fN+L6bAl2Q=
X-Gm-Gg: AZFdTZd4UD7BlhsA3J6HPH+o7D25DFAhDKLL+9ikYI1EeF//uwZ+gnnIvO3aAasq5Dn
	AqM8LRh76bFQlNdAWY9TQBuLWg+TzhrDPfTld7oPnPuiS6etdlr8cLXGeg7g8fIqQzp3Xyi56dB
	8hGWeetM2TWtCtBWt2DA6TKoXeF2IciiV3Ay385PC0LyGNCZzpcDA0aBg0+DfXpmSiL7GRYGlY4
	hz06XmSNVwl2AYrcQY0CKR7CdhnOU2F72A0jf8G/u9uI293Tc8pjg+y4cUxtNvksZaOvtbffVcS
	N/9Jz+SWZvbNtwW4j6JUCq1l4Bb/AsGULY8K7zGoi4kWYbANym8dlCwELUtJFpEAzw8rT5XmoJA
	HgzgI/t5YQfxGL6vJmoVom0LNlVhublw3ADQQ1DghX+4opam9bkTFv5b5bcMhkXVmveJO6IqJ6H
	QlVMoMzTbd6w95yA==
X-Received: by 2002:a17:90b:1a91:b0:3b0:97b8:d6b7 with SMTP id 98e67ed59e1d1-3b8e068050emr2713886a91.42.1797143745937;
        Sat, 12 Dec 2026 22:35:45 -0800 (PST)
X-Received: by 2002:a17:90b:1a91:b0:3b0:97b8:d6b7 with SMTP id 98e67ed59e1d1-3b8e068050emr2713864a91.42.1797143745180;
        Sat, 12 Dec 2026 22:35:45 -0800 (PST)
Received: from [192.168.0.4] ([183.83.138.158])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf507f8esm10872118a91.14.2026.12.12.22.35.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 22:35:44 -0800 (PST)
Message-ID: <ba395834-0bb2-4aee-bb5e-e3616747057a@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 12:05:38 +0530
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
Subject: Re: [PATCH v9 1/2] arm64: dts: qcom: kodiak: enable inline crypto
 engine for SDHC
To: Shigeaki Asai <asai.6265@gmail.com>
Cc: neeraj.soni@oss.qualcomm.com, andersson@kernel.org, konradybcio@kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        sophon@radxa.com, konrad.dybcio@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20260707-ice_emmc_support-v9-1-701c86f3c25b@oss.qualcomm.com>
 <20261212111436.1509928-1-asai.6265@gmail.com>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <20261212111436.1509928-1-asai.6265@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=FayiV5+6 c=1 sm=1 tr=0 ts=6b1e3cc3 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=wmAobgfnpG+IN+BnlS451Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=ksxQWNrZAAAA:8 a=EUspDBNiAAAA:8 a=Gf9NfAZgQCBrcEQnxWcA:9
 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22 a=l7WU34MJF0Z5EO9KEJC3:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAyNiBTYWx0ZWRfX169WYuwSqFC8
 OVQFrn5qc0uAHztwcK6w3NWc/yAtoZ5wiaZjOhcW4/UziIgi7UB60H7oZCdCWw5DePcKV5QVdNQ
 F9bPMIMg5kXi82aV8fT1TbCfKg6T7tckYEY2SnRYx05zd1ksK4rpu1a5RwY/5wRls1siuVdszHn
 5me19qjIo+X2Ijgn+yxlKPnvB7OatdoOH2FAzr+Mv/HLC96Q4QN4xiWYUMHkXLAentMGulXAmkO
 +cMnfVgv8bnjxJaltxDKsIaGiJo6Vi/pRUZbNTTvSNW2TRvNGf4d1u84jOy6DpWA3QjPI8f5HMu
 OiI1pIHV9BP4buf6CXs3dxQGMBi7DIgangz3nV1u1SRKfxve+nBnRtWgKSj1uex73zUb3khLoES
 NgzEPUDily+9HRVCgcs37oHFTaKHsLN+dpJQMJzlIx7hI2esgKOB3AzXgfkYMgPwlovzDeWcrOF
 8E+KYkT4Dcqy2bZHHdA==
X-Proofpoint-ORIG-GUID: 4QOtQu9HXGiKGLZbnHbT_T4uIgTJYwZf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAyNiBTYWx0ZWRfX43/eR1fkMi//
 IK3kgHfFUqLsjJwRNvSKB2DYJ9qe1UWJi6LW52AIDrr6Ve5+SYsHENDzHq25ELpFB5TOwWOm62M
 8oYlssyW8FJkYGbnW2G5kWhRChxWXmg=
X-Proofpoint-GUID: 4QOtQu9HXGiKGLZbnHbT_T4uIgTJYwZf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 suspectscore=0
 adultscore=0 bulkscore=0 phishscore=0 malwarescore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130026

On 12-12-2026 16:44, Shigeaki Asai wrote:
> I am running LibreELEC on the Radxa Dragon Q6A (QCS6490). I am reporting
> an issue that has arisen on the Q6A following the commit 2cbc3fca923e
> ("arm64: dts: qcom: kodiak: enable inline crypto engine for SDHC")
> that enabled sdhc_ice by default.
> 
> Issue:
> With the device tree (DT) left as-is (i.e., with sdhc_ice enabled) and
> the kernel configured with BLK_INLINE_ENCRYPTION=y and MMC_CRYPTO=y, the 
> system resets during the boot process without any output, and then 
> enters a continuous reset loop. No eMMC module is inserted.
> 
> Observations:
> I have confirmed that the ICE probe completes successfully:
>   qcom-ice 7c8000.crypto: Found QC Inline Crypto Engine (ICE) v3.2.0
>   qcom-ice 7c8000.crypto: QC Hardware Key Manager (HWKM) version v1
>   qcom-ice 7c8000.crypto: A supported HWKM is not present. Supporting raw keys only.
> 
> Subsequently, the system resets when the deferred probe process resumes
> (occurring before the sdhci_msm entry for 7c4000.mmc appears).
> This was verified via UART with the keep_bootcon parameter enabled.
> 
> Environment:
> The kernel 7.4-rc6 with https://lore.kernel.org/all/20261211-dragon-q6a-feat-fixes-v2-0-213d08b9c7df@radxa.com/
> patch series; boot firmware is the Radxa WP version
> (BOOT.MXF.1.0.1-00549-KODIAKWP-1).
> 

Glad you reached out and would like to assist in possible ways!!

Can you try with this series applied too for sdhc-ice?
https://lore.kernel.org/linux-arm-msm/20261113-enable-ice-clock-scaling-v13-0-258dc817bd63@oss.qualcomm.com/

If still issue persists, kindly share the logs so that I can check more.

-- 
Regards
Kuldeep

