Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032265;
	b=aItlnxiZVzCAN06bSeRUBrGdE6Ao3tY+6G3QKjEPNVdfO4gKAKeIMi6XXBgD4PFsZAOV
	 NAMsiMgfCp5Ds1xrjsJLWmoEZ+43PeWnWdoHzwJzlVmVnu90suXkLbBRKNLYwpXRJ3ea4
	 sGYUr3R84BNmZVtgRdz2Rnfpgx+06t4dwaYbb23jeA8q5gII0Ju88BzYg65MCPbpvR+o6
	 Ve51JTY7CHKBRgkxT3HUCXWWzQ5FHN2RhuxbY0J/kB16mgjZSSmhW5SczzRJqd1n2CaS2
	 q6CN4EDZg6ACYBSnyWnmIRr1c4t60PBTBzHX1OboMxdkPmF+uFnicjwPtehnhwHqyBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032265;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rgemiTOGoLdSryXMNhI/MlhRy8lzOBbdmLrCheNicmw=;
	b=njZdD0TF05fKqWjc5TFGIGIYptsq/ipNB0YoVx4aBeZkDWg9IcFr96t37xqiHsr9ECYB
	 tQp4lfilQqu4knkR+AlwJtmKPSEuRcs6iY/ndsIoyqIyABzgQYnA+yGPyi+GmY8utCmqr
	 saHafp8MnjJ1DypGcNu0/O78vdoepbig/XpSM7fGKMF6PTB/fsDICJew/C0s4rUy4nO9b
	 x6N6fYe89kHep21Bizb80XNeMD76vThfykP+IFwZSPohO6ndgHZxFZNdW3JO6aH8jUYUC
	 a2ZvydYPEkVMQuGnmM9ckQeSWSJf4YimaxvF7NldOU7ZZgZLJh1czX7rbz22Uzxg4FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="S7D/aj+K";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pz+HAJ9X;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99A1D606A6AD
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:51:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99A1D606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S7D/aj+K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pz+HAJ9X
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V2083018021
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:51:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rgemiTOGoLdSryXMNhI/MlhRy8lzOBbdmLrCheNicmw=; b=S7D/aj+Ku0Gq3k7m
	Deg4iaKnkSFX3kkVPjvDsrtd8cj7lWUoYtPYaLTF6sn4EFcmKv10t3Waj2WYkhx+
	IdTwXF+Nqm8ebjQd7LEjFe+hd3w0pEB1N5ToTfmmLKvdvv1W60+aMg2zLqcMmG9d
	Pnh0sZd8VforM6n5TVatgJLKhYKLQGIoSBViwhsETOl1lp+BlrsQ6laOt24SGZ0X
	1OTv2T4SN6lMKCnb8W7W0ev024TTqE2Xkx+41BWj60lWWwewsVk298MR5aTEflRk
	oOdTwU3leeCjQnGFNl5vnL3uihnnyan1rbqDeTdVwHGnYVN8lEM36VyaxYgSwOrG
	eaf9Lw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qph1yh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:51:03 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-53630cded29so32399771cf.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:51:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032263; x=1796637063; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rgemiTOGoLdSryXMNhI/MlhRy8lzOBbdmLrCheNicmw=;
        b=Pz+HAJ9XaWHzM8B/v9S8S17cboC27/PEpH+VDHP7aHhd0fFF7w4u2tLq3cJnwtCNX8
         id0nI/kEK+qAbmRbw/+voEl9su4CHSuLLPOqcr6CKvpasYTBjQc9uM6SrmlDle9dieDT
         9giQM+ql27qeMmjh2ysXJpOdbncvjOjtDMXxiIIFPj/4UtCB0mjBR2h2qx9ZkGPPVDfL
         +ry2jbGvll21UQ/9OxdVLkT+fLgGcYC5H9bo1vcBPTf6LChKi0nEy+TVrDKZA9B1QNDT
         INSEK3363Pzi1F9Bs/xcILvrYhaJxRZ+jrD/cW7q7IsPI5xkw/eHnZ4wAQKN02lsPRmz
         dSPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032263; x=1796637063;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rgemiTOGoLdSryXMNhI/MlhRy8lzOBbdmLrCheNicmw=;
        b=q2MBwVihJOH8lj5GkG9X4T3df13cu/wza31xVe1dJCaMYtRuNicligGK+gVU+zmlzA
         TsAzdIgh70TZbl8KINKQoGX2hSzwPy7ChOCkGizSdbtzc+eZx3CxABwLhyAyYACgqn8d
         NP3qpHOTORVzezEM+iPnk5xEbpCoPbWsLM4YQafg0mVYZtqpda0Zp8Du3nVp2PgTBnps
         K/u7/UcSMaYhbTcXED0ZnwTYllEpsoRHC8/Y9vxehpZ3IkBNf4lpBtTNOUA2rMdv+fK+
         LqyiOKDNa/Q1Wzr2AAwFaYUhpQQCrmVfvGIhmR8NaTWtmk5g5dO+eFUx/J5G3HZ661BI
         1XOw==
X-Forwarded-Encrypted: i=1; AL+hErGLRfXw3MbBJkTpUZ1Db8SAPuM/v4A9DcHrGa9aesp2alZIZdskD47+u6alczVa67qEooCngLJYo42dXrU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9SZFtVNKv5i+tj6d2xqKDEiEMWtYFzkehBa8Ej+Xvyad+LJ7bp
	McfXPVX1RL9CSfBP92W4t9XKAUR1ks7AsXLul0oyp8aD2i71H02FgaTyY/gG8s4RzwjBkFiYjPb
	d6z8M+sEbV9k/gJfDg7nZa+QoJ8zxt/CRLMZMiFwWdRnMHxt1P7CEtnls3I2q91fnZ7U=
X-Gm-Gg: AZFdTZePS6le/CNEORcDdCPJyZjyW8GxfjkOr/6+wBg4g2ZDu/xisQVSaVsw1BuFl6U
	CC2FtkO8ITGOytizn0NQKLdhzY9Ue177KWndqKietxYkPloXSaGooIyWgxteJvK+vGColsYrz7d
	XA3ZPxT7GPa3uQZylW82wgEzBsU5H62pHnRtTh7VEPN9ZcX9H1R4dKigxu/9bFe8Z3f+K5gs1CZ
	/RqJHweIs0qp7zdX1DYadXvactyWdlpUC+PB9Vvw9xDR5oHROZL4O9SN5fqSDQ0iKLaTKUnIz6n
	BcKDx1EUvADcbRkMFG2S3M0PZxyI/RJihd7aFHZGUs6ZPFQLTZsDKnKKtmKMQ4UhUQG30KdZxqY
	F95AL31jJ4vz26qOHFX9qm9PWwL1pE+n6HZoQDrGxGNTw/rjnxJljhHBlgP8R9EpDPcdq6QU=
X-Received: by 2002:a05:620a:2310:10b0:944:12fe:c8f1 with SMTP id af79cd13be357-949ba68ae5amr5734817185a.0.1796032262985;
        Mon, 30 Nov 2026 01:51:02 -0800 (PST)
X-Received: by 2002:a05:620a:2310:10b0:944:12fe:c8f1 with SMTP id af79cd13be357-949ba68ae5amr5734813685a.0.1796032262456;
        Mon, 30 Nov 2026 01:51:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8db37sm1133720266b.35.2026.11.30.01.50.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:51:01 -0800 (PST)
Message-ID: <59dff1a4-672d-4c5d-be0e-e92ab5ee653e@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:50:59 +0100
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
Subject: Re: [PATCH RESEND v4 13/20] arm64: dts: qcom: sm8550: Add GEM_NOC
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
        linux-arm-msm@vger.kernel.org
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-13-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-13-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Ep5hytLsl4uztC-n9jRz8RDw0tGeMNjB
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d4707 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=hxsashYKOrg_e0hSxz8A:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfXy6juBCHQqwl7
 rFSnFYEX5CaUZ0FDauwDeFFzE8KY+dFsjB84CFbSsXZt2xD6XpY7QeU1IyzP62YTiX+AxYwMZ4n
 etBcAYr3ceQ0ukZ31hETyP2oruQSs6o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX4PFFpaj7IQ/Y
 SwrELQSH1Jl5xdI6vfPcNiU3Enn3aoH1coV6cXUAj5JwYwfGKrcDX2+hX//WPxo0y3BRO98lf5Y
 92xqVJ5OgwaIT/mDDQu3KZOlzt61VESReeyXWY5F21k3Mcyizpexs8let/iUT+gexxGkpC1oXsx
 76WeYhsu//p4Ie7GcTR052bOuYzf9ZFNIwzFdoebW11oSIP7ZD+fKpgk5hENeruUdMEMXFfRzMf
 KY4FN5gsq5IJRgnQW2jgKCEPq0xgFe/WFO5WX85eddjjGer3BaIGv6G0DUFdgIq8LSvepL1TfvB
 NWCoNJ1kuhUXV1iqYg8O/ZleFywzzdFgZ+TF5ulXGzhNUro5RDB4nrph2SvrhOZQmJrvcTgsNbh
 Bbnhdv2GKXSiIaPFkC+vI3gDZh+c2Q4AikNauTXG2uP+C2k9gWf8aAmBD/AoipHksT2bhew2fXr
 WSPl/qvi5GYQTwRfkcg==
X-Proofpoint-GUID: Ep5hytLsl4uztC-n9jRz8RDw0tGeMNjB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On SM8550 the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
