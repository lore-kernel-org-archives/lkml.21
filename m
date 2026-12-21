Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797836347;
	b=uE/haYQrsyombp3boW4Ew9gKcd1jAVm/6+QX2aoDFRYzDIJPxj2dvlsDelmylDQa1lz9
	 hk+im6ETCV+ByYqlqg2fuXggw1JhiQaSlPR819TLQmdgtkbDOE2NYnyElBEsD4JsFTvzC
	 eqVbbtQIuGcHQWFxAATEyCgkiPM8VA+EajaHF4o2/0fSjB/cztSDQlM1donffnlDf0NEf
	 RCJ/mjxzsWM+mUj+HFP329aJQ7Zqm7a/XOmIlNB/PWJmH3+Padbji1U1tf01cO9KhFlvf
	 iooNZYfml4wr3pPFpVj/1h+CgH+0IATHxSBFAs9r5kKGEvF7Auan7Cf4vOSIY+kXoDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836347;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pchnqvey3Icf485eDIkveWfQKljqC8+Q/FAjYVEB/Ng=;
	b=hMZKn6z7hHmPDya/W37hkn9ENcZt2RgebqqBkdh6Ix8mZmEGEjOIFDvZyYXhn7/5OTWv
	 x6GEOe34HJ/LabBbjPwvA4CyymDZF+ckZuh0YiziWMiBPdGL4J14PYOlIxKM0bglpfk4V
	 dW4Dw06BFxe1x3UXCGoD/HpY63LxBpiltssQZAuriN0ftEDwFPvP8wSrUcQg6/PEzKeLF
	 /ydYaJBUfyAXFn+j7tbKz5oPJKEwX2yJScDYBMDXl96lNjKd0tGF/4mQL2yx7XEisRfJ6
	 VcpufbJZiMptEHXDti8xB6PekHfqgQWSaHTudHQZ6KrvNNxTvf85mHVvByh/lrv0oAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EqfHvda+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VXzyiBHn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68DF1606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:59:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68DF1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EqfHvda+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VXzyiBHn
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL6fd1Q2634455
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:59:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pchnqvey3Icf485eDIkveWfQKljqC8+Q/FAjYVEB/Ng=; b=EqfHvda+QPuPWc6V
	ntVwJCxdsyouY2nnXjLol1y7A+SDOhEEKAlTMrZmTal2uhoimwvJya/5IWXTNtRk
	5yfq0ABq3ew8AkUJTJzFlrK60hu7oNTAaRE43dCgE2jhhp19Q+VTrEL9sXImxUj/
	Bx8j2yTiCa7UvI6+TEfbHaMX6eD8A/td3Dlha6aPDea8WlrYcMHsSVEVtKSlenUr
	9Uybe+QpauT/Frm59dbGlTQvhCOyRuj/EWr0W3pe+tkPXqm0l/4s/lBXKrDQz/gA
	AIywRMEd1xeoF31EQu6Bt54aS0nJh9OGjke+1/IDZRvTaLGfwjPRmfPNqXiR4nOX
	GdzkIQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2qr1ve-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:59:06 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b7f8421792so2947030a91.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:59:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797836345; x=1798441145; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pchnqvey3Icf485eDIkveWfQKljqC8+Q/FAjYVEB/Ng=;
        b=VXzyiBHnmbwp3PjaEh52q2wd6TRi7b3oHeCAYKqjUhJFkUX2m/XH9DZuCUYj/9VFz0
         9Ccumx2ixp4AH42kN+ZU4QGvxpPAFpueNMQ8TTqFuayV1l7PoFENtkL7dyxaoz9UlPKs
         7lG08wnChRRcdBD50095kQiKlQX5YmpMG6yZLU37FhUpgkS3ukQaBsdvCZMs/4yxp7Np
         k2Clc3pFqgGfyuhZdAPF8mC+svbQtrf1gpkxBXHZ4sb5lBqEbFwwl2jGrPu4lM5duPuv
         tFJE839i4N6G/ltS4dyKNJLYjM7azwdQWIm+8dTVcJc4PPK1bKdHNS3TtZOLy/cV1Otd
         D37A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797836345; x=1798441145;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pchnqvey3Icf485eDIkveWfQKljqC8+Q/FAjYVEB/Ng=;
        b=jSsrFdXL194RtWMAeoTVcp5rGzRTrkP8R5n0Pa55s3mdilWwsFKxvXy7vAcmVXJY+Z
         kp+fXKXItGJNYYbwFnTzRbqSnn70Ey+1JS9nvwJwHYzIysD8TbOP4mN/dw43oMhoC4TL
         Z/rNt//BA+K39NxsGrksLpY4bnUiutzFsn0YgYmxSUXbNnHiNp46IssghIEYmpPPjVsK
         psKIa3ZIhnw5mjFAqixmUp3ILHbsz0ih68ATnsisiGaxwOpgJ9x1ctfNDOd91CTTT1aL
         U8fzgd6hRZEwIdrDG1fXClOe4ZFRZIAArYFj39IRlQS8mTweec8/7BlGNJUYsXnIHZ86
         an0Q==
X-Forwarded-Encrypted: i=1; AL+hErHTQjhI2vaue8BbKswtmT0kDvxmGRKJs8Icy8KkH3SOVbWv+0fHgKByNS/oIdOE9BPWeEY+1s6oaeS1mb4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqiquAiwrE3O7aNWw138FAazZwWJt9Dyt6g0+J3IhP83KqgsNl
	HGb0weTMbNpGpng/25MCU4+EpRufnfY8IFalQjSlKaHYqd8tyP6Vnnqcad1YAALCA8OOFEtJM7c
	9mALcqtDnsCIfiNLJKdhyJoheGy0iCOk9Yl3S88fHlAx+GLkQ6RXN0N1w71sIFb6fwVs=
X-Gm-Gg: AZFdTZcMRp3kMKkuwjPRS/q2bMTLx9WVW2s8T8MiCoGPP+3C1O8eoey+2lxUpry7sH9
	y7/5XQLFHB/2ZzE2raivT8Mhnzi13SwYUtAbyJs8ZRsNC4rPR80hC9JzmTtDfNKj0O9RxES9ll9
	vVbbkPbnhupkuZNoVEYNFVHp6ohmOfITwEDoXMDURrzf5pw4EILh1LBaMeaZ4307vyERLt3Jx8e
	lRc9gRF31YHjRmiuVFU4RIKZWsHJeXOMlU2OKr49amgfp4q42EUdR76VZ+YLuvuk/+nQ19M9F06
	5V39/C7iM8NGmXTsSM3TzVaGI6jtam4EQhPde0bCSmxeLlDWRCbdlqcmndRXgJ9APwi2xocio1O
	N5lHn+qHdXFw5froYRiSFt2/tA0kxU+Hxv7ciXJP7Wb5bewPcS1f6se0hcBAxIA15BnLtbRIbJ6
	xX0Pi8wNT4ViTrOw==
X-Received: by 2002:a17:90b:5288:b0:3bb:9176:cfbd with SMTP id 98e67ed59e1d1-3bb9176d1fcmr998134a91.30.1797836345268;
        Sun, 20 Dec 2026 22:59:05 -0800 (PST)
X-Received: by 2002:a17:90b:5288:b0:3bb:9176:cfbd with SMTP id 98e67ed59e1d1-3bb9176d1fcmr998113a91.30.1797836344826;
        Sun, 20 Dec 2026 22:59:04 -0800 (PST)
Received: from [10.218.42.123] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb75416c47sm5346185a91.13.2026.12.20.22.59.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 22:59:04 -0800 (PST)
Message-ID: <e1ec4507-2520-4865-9d47-c018c3879b0b@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:28:58 +0530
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
Subject: Re: [PATCH v2 1/2] mmc: sdhci-msm: Enable ICE before enabling crypto
 support
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Eric Biggers <ebiggers@google.com>
Cc: linux-mmc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-scsi@vger.kernel.org,
        stable@vger.kernel.org
References: <20261112-qcom_ice_pm_enable-v2-0-177e454d6f22@oss.qualcomm.com>
 <20261112-qcom_ice_pm_enable-v2-1-177e454d6f22@oss.qualcomm.com>
 <6f4ca9a0-28d2-480d-bfd7-715db553496c@oss.qualcomm.com>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <6f4ca9a0-28d2-480d-bfd7-715db553496c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: -lWY0elPC3xeKro7sD1lttLA6iLgENEh
X-Proofpoint-ORIG-GUID: -lWY0elPC3xeKro7sD1lttLA6iLgENEh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxOSBTYWx0ZWRfX9s6I/NAyPG9U
 b7/SK5+9iGLuhu9JfLVzBsKO/8pg1J2cmjxrRaN09/KeKwC7ed7qg4q3AS0aq65pmKlMC59Xxgu
 u9stWU7vjV/oNJkENwOzh8fgOVtzpJQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxOSBTYWx0ZWRfX9D36gKCGDjip
 yHTtuVmzi4j7FboMIPbeijs7XDg+oNDz6UMAj7Ia+KXFFgEws2SV7fYzKL3PUZZY85rkEjB60Tt
 LFC0+XtyAo6em9x+ou5ZW5CksEXxgkyV197yqDTIum7ph0FezI3wBPfRW8rBTy15vHnx5Zf8K+g
 zMQiTrSy3/ihsUJTSWIwpuhRwz5IMMP2ZwJr505bbaZYFJ/V2eT2vSVwC3Bzr4KrFnsBBxUmAeo
 Nm9aao3Z+ipsZcUdrQLckGDG93kFAF+aHWNBNgyZZedD1keowiEvvkiOd6LyBQL6aF9IhmrQHqp
 IV/GPKqSHoBGOScEoG5ZJSrCrgAU9A3M6AafDsqTR/QSSKkyKBuN34JeGkkNq7AllhPQ2vcXUA2
 IJsHyCj7cyTc3bhjlN5cMh+MxpBKMGgVkbcYgh2Hho9+tjA7tvl61NnI6UlQ9bynoKk+pvb39LS
 SyIlxAwjRMX2oKdF/1A==
X-Authority-Analysis: v=2.4 cv=GqLXaU1C c=1 sm=1 tr=0 ts=6b28ce3a cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=c1d53tB02GU5F9NG7IIA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210019

>>  static void sdhci_msm_cqe_enable(struct mmc_host *mmc)
>>  {
>> -	struct sdhci_host *host = mmc_priv(mmc);
>> -	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
>> -	struct sdhci_msm_host *msm_host = sdhci_pltfm_priv(pltfm_host);
>> -
>>  	sdhci_cqe_enable(mmc);
>> -	sdhci_msm_ice_enable(msm_host);
>>  }
> 
> We can now just set .enable = sdhci_cqe_enable
There's v4 sent for this series[1].
Kindly ignore this one.

[1]
https://lore.kernel.org/all/20261216-qcom_ice_pm_enable-v4-0-2c5ffbbcb1a0@oss.qualcomm.com/

-- 
Regards
Kuldeep

