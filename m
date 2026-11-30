Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032135;
	b=m10Taz99b1WuwfRSBtZuEOUC/lVJUOLR9hu8F/PGESXfV8OixD2bW2euQaxogy+JAhen
	 /FkiQVQgKSqyd+4F3n5RVGpFfNs1U2qE0WB/q1SOLQj381wnCYpnl4jv4uXmCQOQ8uYpL
	 2pRhY7/V3S/n3XXqwjUXjZ11MwBFEA0VQ0mxC/Kcfjm9jaP+UjpGEF+CKGqiyEufHV2m4
	 EM9LWEYsGpaE5Bg/mLAYPZY7ALXbRqtWUKmmv18Xdgp2vuDjNmQjvBmXzOR5pCsgfsWnn
	 l+1LbdDpPokUHlTCr/i+WgMyEXqO9ZQYKhCfDk/AYiAC7w1ZLU3sHLLCtg7QpsugGGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032135;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PNHWRLiEAmWQQDgzEFzmFnX5Q1er/BhLQzIQPJu6WZg=;
	b=Wy5eRJpNdZwCL1Q09aUZMQg2DM3+p5vRLmoGclCWKMAg2HmWqZURo8O2XVfrKc+w3hsW
	 xTCTc4hdbS4/M+AbB+ccOzK0qhRPH3VKDNH92h3fST4d7u7rGZj2mbx6LgBocUR7R3ueL
	 fovIqAsVO9iV2xQum7lsL1IogiH0NOCt9dIXtJoFPR1PWx77gto7rcVxl/oGO6qUlKfPx
	 WearYygCVilmd/fw9E/t/663OvqULM1/82SS6blx2CiPuKdsN/XTwAuJ+oFVTHAALUEag
	 LAekr4W5xEUTFLIKq1KfSqhC8QQg317/ovPaqDskPi14705UCoyLYQ6NfZjnDVstIhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eBdzt7s4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MWx2aO0H;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76A88606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:48:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76A88606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eBdzt7s4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MWx2aO0H
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9VBfH1866310
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:48:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PNHWRLiEAmWQQDgzEFzmFnX5Q1er/BhLQzIQPJu6WZg=; b=eBdzt7s4RVTwFTKl
	M6BFTpvpQltbDkGm6nTXYq/c30socBoEIMQInJtYiRhoIggHEsnLvb92vPHwoMEd
	jKCVGchg9ogJs4IKlxBcBLtqVlhcjy6vnT2zUGwqvSFRuWc3zuv1URHSMDF5YPeo
	k7ILuwA94em3FGytueaTmcd7Ov6RoJY+6bD+w0ZY+1BKrbAI6OOAeECf2tTFSDoR
	TbIs/4EJo21fxTa3KZB9mFivILLykFVnDNHyiFFKPT77t/1zeZtSskw9FJjyiHhi
	u9G6nFMV96P7xk3XVrphNiJEGTxX72uKrxvDuTpSvd5FTBbvHGDCZLqq/ToLM9T/
	J43xAg==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qb7dq5b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:48:53 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-91f2e2c3482so11087026d6.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:48:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032133; x=1796636933; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PNHWRLiEAmWQQDgzEFzmFnX5Q1er/BhLQzIQPJu6WZg=;
        b=MWx2aO0HBUfIVOEE0Kw1mn5QZ+VOFGhZ8AWdsRbVO3Gizhuk/tStfUh103e2Ano9kV
         OGfkS0Fz5f69ePUPESoCusbS65tJ9Aeiyvzzu05z+0mGnoHdwgRs0sjZ45ZSc2rN8KNs
         p13kc0fZNnboIjQ4KujPQA/bWdLyXs5Ey1nR29Rn80sZikZFwGxYKI0k9w0w09f6aZkA
         DV3D+zV7VkD8RH9s79X2NuIqrOG6V/oxjr7EWRyatJjt3hpXgAc9kpR/cpp4kL3L6wcp
         wyOK61X9QY0DjuYCpF9GcHtsJQgE07i4VvwCodvyVK12NymNN7kiwu5bkQoAUUPi+giN
         t5oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032133; x=1796636933;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PNHWRLiEAmWQQDgzEFzmFnX5Q1er/BhLQzIQPJu6WZg=;
        b=Fy07MxbJhw0GNHY0QC0hNnyI16uwG95Jfh3WaY9sqtwD+zyHspPRL22O2PsC4JM7WS
         nq071CB5b9wfopgWy1PZzBycpYhZsyias4fmsB0GCogn3IWBEL2xMcgE0MZkYBnfQUrv
         2hRgMOWFibgB3t0/0GfP0quLUNh2/YB3KldkBehKKR9Jtd4f8PnyyalHZXcfRcUcKUfQ
         0VSX399UqadVeN6GWaXOH7S/rsYnoVbZtyvOvZteW8sFgDK/4mi91Ern0NvNMK7YK4ts
         lKi1IoVcmzp5zp5vVBZ7kc4280XSFWD6Mk7oHzeZvsjTcyXIG503gin5hnwTLPhVrF2p
         e1hw==
X-Forwarded-Encrypted: i=1; AL+hErEMFxuHjODCPPTQIHdjxrdcpeYugGGaK8xGvk+aUf0PYh2muuEk/K/q8e/ZM0bvufkFSmbvnhH3vB6AGZU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+rwE+951jGDyZAKXCA945dTbREBYi+1jTQIUW4CV4bWzl1mDsS
	b9LXIlM5mMlu51F21+79pp3ViQbTjWk5b6ayA/TSfOdaD5cQ63bk6PXdj8G2Hq6vXf+onaeh0l0
	j9CfZb+RNB2xK9DZDhQBcX9NIm3z2LJLp8i6SUTTb5EyphNLo63yO04Zp4PgeodaBRco=
X-Gm-Gg: AZFdTZevNmqkJLpKy2muxBZy+/zTYYgkeUQ+W/tGUuwCov+l+DbS+we1JbDspYgPEEi
	0nHd12m6HDf9zc7VKzPSpaXAN1N4uCQN5pZX6awDb6gBk3pP9MEhof2QkuE+6dbkMd1qsOTgYU3
	U9WIdvq0QVyUGJIteZmF0cBRPOZhlFP5hjojKe+9E/pL9yAoKdgmZIqYCj+JCkvef5UMrkxsDJ0
	lAhxlBqu5D87frCk9Ax3ZQNPSiha5l5hXRjy28D3qJtHoubLmPjtLKt8szAI1WNQV495bCLl12N
	Ce3SJ1tN8VpqIB1T2w39GL5QHiN+KGyxfxXNk9iGe2951l4Za1nSaw0WYC7jVMMGY+hWhjunK/2
	Z53u22DX9sPAU1Qzx0eRWYMF8+D632n13BKEPrEt81nrWC1MXabafy/1rTHiTiEDLHsgorgc=
X-Received: by 2002:a05:6214:8616:b0:921:2f88:41a2 with SMTP id 6a1803df08f44-92134aefa33mr804123906d6.4.1796032132730;
        Mon, 30 Nov 2026 01:48:52 -0800 (PST)
X-Received: by 2002:a05:6214:8616:b0:921:2f88:41a2 with SMTP id 6a1803df08f44-92134aefa33mr804123576d6.4.1796032132262;
        Mon, 30 Nov 2026 01:48:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aebe94fsm1119143466b.49.2026.11.30.01.48.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:48:51 -0800 (PST)
Message-ID: <999caa14-5fda-445a-8957-333f89985c86@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:48:49 +0100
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
Subject: Re: [PATCH RESEND v4 03/20] arm64: dts: qcom: kodiak: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, Val Packett <val@packett.cool>
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-3-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-3-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: km38ISdWLdXQ1VSZly4tevhdWUaDRLui
X-Proofpoint-GUID: km38ISdWLdXQ1VSZly4tevhdWUaDRLui
X-Authority-Analysis: v=2.4 cv=VaBir1p9 c=1 sm=1 tr=0 ts=6b0d4685 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=T-IcixKpUlyPSrJjbT0A:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX1OexXcfOADQK
 J/3sWBckjVca0ALwXa9P5VQjTk+R6/khhlkKBTi6oJ5mICZ3p9mG2qqUKc2U4tvi2QGFGh+TG+x
 cjRtvjegesdw60vXjRm2AtRquF1Y9ow=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX20bDvA6zXXyh
 XKsY95R5nuQAk1ZBU3bZBEyn9bptEyzcsdPb+oHjc5ZZwoiWejkq6oAqsJASgto/Hql2YwG0cMx
 /aF5G3teO7FeJY8A9DwCTE0xzE8W31xEhu+WRV1a6OBo2XSw+asu5U6i022UoPsGTkHIzWDpzgS
 4ziWxJiMHYk9oHD6VGUauQU6w/lpC2HtaKJcqIqODCvAr5ndbml2vEL98s3JvEIJKaEpiU4Y5Qr
 n5MPZE34t7c5/Y7Zko12BxBL4vMe8XUHSiFRwoD1/k2GMS+NtI/RzV3UIUR1DpYC6QZaPbc/a0t
 Ru1WBzgH8mkdU2bsty+EOHGU5zxZnR/YcNo/K0OKBGlG5rRGC8HY2T3GUDaQYXJXEZSv/rahBMo
 4Y+J9uGqY4nSvakfbLGMENqGkAwx6aXMwFTfHbZw+yx6JdE8+D6mwfxtn1UIZ1bEJsR8jUuPfKE
 xEZl6pPM5CzhHrJgK8g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 bulkscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300038

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On Kodiak platforms, the Adreno SMMU requires a bandwidth vote on
> the GEM_NOC path (MASTER_GPU_TCU -> SLAVE_EBI1) before its registers
> are accessible. Without this vote, the SMMU may become unreachable,
> leading to intermittent probe failures and runtime issues.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> Tested-by: Val Packett <val@packett.cool> # sm7325-motorola-dubai
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
