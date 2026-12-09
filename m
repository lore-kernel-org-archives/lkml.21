Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827811;
	b=SDBWizVyL6e132r64YI/KFXx/n4u9Qt3+pxJ/FTEOOKaL0ctrQyfZkfL4HlPFEWHUsUM
	 q9/pYHq5kW32yLprjky/IIvmAXc4tQ/CyuLy6O2JiDdSJofq8pIxzmEIqa4/FoJY/Uvie
	 OVmQw8M0da1NpJSKmZlnvVWRGLO93ixQi4zmpt1ufjfSs1/dPVA5ZcNfwXnhqmN9BQe4u
	 +3AM2K7Y6ROD7WVjb5LsuT3g59vuLTqJT+sKyU0q3fDS9ny14sn5LQxE0mEgWOw24DHXd
	 RDQUOFiESxFdqPoVI9gmULsMySJN+cCXItwo3OkZMnyLT0YHHKMCIu2pob7tJXMSm6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827811;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MrYkPw0KWnPttUaW+mnrxjUgGhEuVVCtRsq4F7nT1bQ=;
	b=Oujz4k+lkkJH1ZcRLuXvvMoInwV6MTjgf7vD8XUiV+NHpxUEcXW9WACIrEP0FIHJnI1v
	 FVi1nDYYYT+rsFlLFMfaXL+cP34JiPl8BuhL2zGqSeIsn8jYa2M3rZ5ifipruGQnf8fOG
	 73ny4/yB/QiCk2euJ2PIy0bKzOsTFkwrh0TV55i/qBh8CWPMxBVmeSnp9P24S9PXuPhgN
	 d4dTR9uNn1MZxWRDIlFkDqTyTjWNDRxq7jZLjF4m0QrTq0B56gd24oqNohgkZSihwSVLb
	 UzvAgzanSaP4BYeHys8lKm2/4JCR2Y3R5HAZxTYbbQrwZ7rv2U+TpkjhWU5D6hiPI9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KXNpUG1t;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XiWVBgiC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ACE3606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:50:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ACE3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KXNpUG1t;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XiWVBgiC
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9EMPce045628
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 14:50:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MrYkPw0KWnPttUaW+mnrxjUgGhEuVVCtRsq4F7nT1bQ=; b=KXNpUG1tA66FflJu
	zQF3WyX1XalVVSQu3+VS05MxkM5yAaExi8zY2+63RGi0OxV57gy9wr/dS657AzTv
	WEXaecu4gHJXaGtjulxRriglpsUlJxph4Q8m6fw/V/TcUIiPWOAUO6svuLp7MYZj
	wzHWszloNKmeg7AQkqxa/XPwLshm99OHUiypu1EA3JU9P/ZKF9scgqPn9OaCY8QN
	H7RJpMF7YvKgvGGjpfSgy1CYaUVEYbawqBIRVq0RS0CQGjmu5NRTrpmys9LwsZ07
	Cl8RgghXHHXlFRPzKbFsM6F9snFwLh6LMR19YVd3A75xA9/ED3icKc9YY8LmiZJb
	ddFvtw==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pqg4en-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 14:50:09 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f0282786c5so71055e0c.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:50:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796827809; x=1797432609; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MrYkPw0KWnPttUaW+mnrxjUgGhEuVVCtRsq4F7nT1bQ=;
        b=XiWVBgiCJ86gxtzobhXLMO5g0NC0vdXNZGJOkX5p1/fe4/qk4xKA5cRQeyKbYnbDXr
         0ENdipqCDXbd2vdxM5Nqf4+a6UnfYpbuPl1kDKDSjt+YxczwNAh/zGu2SnQzmViSZakM
         4ZXydmL8MXA1wf66/ZDM3u2VXXnxC/QSqmf7TenDKsjYhC3kEoqSgi8r87oieOXCMqMn
         bfru7gk4ZzqfEsCSDVKj7cFK2orrOtcFWHz5l/21VPLGCfvlNon3vJitQ2s19BwRPIdD
         z2IS4oVRSdRwGiKoPi3P5L2w3km7cQDTyU/uEW3DMApN57kdiaOZ5MrAuUv0FB3uc0f/
         RQeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827809; x=1797432609;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MrYkPw0KWnPttUaW+mnrxjUgGhEuVVCtRsq4F7nT1bQ=;
        b=bMnbEy2XHC2GwuJCcWrKH/5P/XurEIor11TxNKvTj7Tl9O6TGHLgJvk92LbX41Ohtw
         3h0AEbck8ueDmE8p9Ur7IdKgFfSWXm4vxbQVHfVvnbzACJYtB1VGGBgOLD3R+Q5GiOnD
         7ZnQiQpEZmgtjuK9KfMo14ktW25aLB7kMRO1YPZ9oso8/5hfX662AHH5Dk72porA2TXl
         /WSIXlMCjnnhydNk/KgDaGSzyuEnCO20LQX07Bm+TiAoOOen5bLCMi5W7w+eCfNxB2ES
         lmvMQT2EG8Mb5vLQnWdkiLO/HuN7XvycSsZ8R942GTr2iH0VsUcdSxY9cMt/IbkBqJiV
         F3RQ==
X-Forwarded-Encrypted: i=1; AL+hErHofFuwRCFS38Cn1wTlUf/UzhAug8iKMNguLMwU2KAKZFenzx2SaEfe+IE+u4VuQ5F97YfdRzTmNwzcVV8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFANgRDwFaIfuyPCBjHMDPRyUVnWpiLQ4AP59FZiZaK6sdx+7P/
	9BaG4eVdKsIOslj+D8LDjiuTbGTjxi/7RcDfcieaKDUJ6+eebVawrxQPpKRhskS7ni7XHBLJ3wo
	/jveY6lpjrj79+sPWniTuZgSQPPqrc8h4nfTTnuzktex/yyPYEtZ2FGsqaF246n6keK8=
X-Gm-Gg: AZFdTZfjwN0eZ9S3FOv/7W3+QYYQa9aDuInQXo0VbyB/Jby9lYDtW22kr5UNm/+WQbe
	wwOxOVb2/zMPw+gO30cEE5KTI8mPfkpCDL4vKjUhUwJOm5DVSSZAlwTXCIwgOOj7n8j3IzEu0Do
	1u5Oqc9Qa6UxdTogwfjOeNlorH63lF4HlSqNolclshomhsBArJFS+qtTQqP2C+8FTThoIb+ICqJ
	f71Fg25u9tbvU0eq9tJacNTuVzq5NLpgP0RWRRJkYMeLGdZosZ2Xvqz7PStNXsIPNY0rlF5KmO2
	kOlZO9EpIv7KjeGMKr6JztxhtcCLnY0QDncR3sDf+WqEi4qSTC5UistrWTg7lyuk5daArHBwfvx
	CwB0s4JeoGjoM3X7Z5TOwIG7lx+yDj9M4yHF95+8gITFm0bQ5UqhEFK6KKJyrSw1z6jHCjg==
X-Received: by 2002:a05:6102:a181:20b0:7db:2865:f44 with SMTP id ada2fe7eead31-7db48f0d71dmr1008524137.2.1796827808691;
        Wed, 09 Dec 2026 06:50:08 -0800 (PST)
X-Received: by 2002:a05:6102:a181:20b0:7db:2865:f44 with SMTP id ada2fe7eead31-7db48f0d71dmr1008513137.2.1796827808202;
        Wed, 09 Dec 2026 06:50:08 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66640960sm763303a12.16.2026.12.09.06.50.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:50:07 -0800 (PST)
Message-ID: <9af93868-d232-40a6-b5e7-b98cbd53ac25@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:50:05 +0100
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
Subject: Re: [PATCH RESEND v6 2/3] arm64: dts: qcom: Add
 sm8250-oneplus-common.dtsi
To: Frieder Hannenheim <git@fhannenheim.net>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Robert Oscilowski <drgitx@gmail.com>,
        Casey Connonly <casey.connolly@linaro.org>,
        =?UTF-8?Q?Jean-Fran=C3=A7ois_Bobier?= <jf.bobier@gmail.com>,
        phone-devel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261207-kebab_dts-v6-0-94aecc0b5bc5@fhannenheim.net>
 <20261207-kebab_dts-v6-2-94aecc0b5bc5@fhannenheim.net>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-kebab_dts-v6-2-94aecc0b5bc5@fhannenheim.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=N+68hG9B c=1 sm=1 tr=0 ts=6b196aa1 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=pGLkceISAAAA:8 a=KKAkSRfTAAAA:8 a=WE8o4AYwAAAA:8 a=EUspDBNiAAAA:8
 a=RDJzJV41rLCqGB0F5dMA:9 a=QEXdDO2ut3YA:10 a=vmgOmaN-Xu0dpDh8OwbV:22
 a=cvBusfyB2V15izCimMoJ:22 a=6aV5INxNnvWGCTbEtcBN:22
X-Proofpoint-GUID: qp6y6DccoF6KKvcbAN_CNkHdULJuFUaE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NSBTYWx0ZWRfX9upbIDJD9J1m
 tf3taw9DS+sLLoIqPcBjItoclkyhcx1M0ayaDIakQLvOnfjw1Pt333apn0ChTVgfUcgea0kP9Eu
 vgfRZqWcwR6P8K+W6ywbA7VM7F/a494=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NSBTYWx0ZWRfX+JDbOTzMmU+y
 Stm1ov8ldwn+DRt4M6qNcBVj9Crp4rylUVk9KY1cjFESFJTO2wO2IFKV5ArWbP0ABqP2gs67HbV
 Yfyqn1AfZ4k8wYWgHjd3zQxhs3VgrEJpnhLd6+OkjiVso3V1bpgDayYsX3HVKyeXbozs79SdbKm
 cMeSzGXL6fqf8x+06TWjqxKEY6pL4UNY5qmFoprXbuB5TLPkYvHl91y9Cc7VkFR+UF0ToBWCiGg
 qPbP8R3DlxRr3aAVV0Vf+lF88G9yC2B+AVfF8/MGKNUOp3X02kmqYiJgWntmEFgFZUVyCuHOl3Z
 aJ6Kir5whTjTNk64PEapA7OwJWfDBSvUF+MkLpLZRSw7tqTigF5CSheXHN+wknfVdumRs/tCNvF
 7WEMae4cn2Bfm+IrpLl8q8V7IxRz1IwPu0YrZpDQWwH1qE1qII5+FMmLczTZu15zkCPj9a78smI
 AkJAOjafMRRkBjchdnw==
X-Proofpoint-ORIG-GUID: qp6y6DccoF6KKvcbAN_CNkHdULJuFUaE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 phishscore=0 bulkscore=0
 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090055

On 12/7/26 1:02 PM, Frieder Hannenheim wrote:
> This file contains common properties shared by all OnePlus devices using
> the Qualcomm sm8250 chipset.
> 
> Co-developed-by: Robert Oscilowski <drgitx@gmail.com>
> Signed-off-by: Robert Oscilowski <drgitx@gmail.com>
> Co-developed-by: Casey Connonly <casey.connolly@linaro.org>
> Signed-off-by: Casey Connonly <casey.connolly@linaro.org>
> Signed-off-by: Frieder Hannenheim <git@fhannenheim.net>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
