Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728384;
	b=lpCMV6tLJFNuk2695qK998eH63GW4Lcty3oVUMkjlfpiEDK/YwR+O4BiEO4sMEsqg4Py
	 p8IT84miIqjTrJDE7pf12KZNwEs4kd+BUFPnHo9G6mWCxljxT9+yz4EOJHCXs7itt9MVX
	 p8XM5U19NfW/oLdlyxkqZKBg6AjWszrSqJseLXSNjDpGxwSOG4oM/5BnOotHtYAND1K4W
	 w+p7BW4fXFQxJSKi6BByCCc3TawV1CVSiDg7Kw1KzjAZPd4D8EsaHyiSb3EjSwbq/pujW
	 v8RqetaTnlo81TFZ6bE77zWAx8BdYe3NIE/00BxeCCrOe9XdEnDvYD8+LdO9hu/g7Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728384;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=c18sNSUNw7RjtU4d6DWmpsbTeZi8jVxctVp+g24UXoE=;
	b=O1WPssyCXvS1pPHi6jxLewrCE22fDtqI93erOxJtV+t/louZRsZJtOG8Gt4geH6cFqtW
	 P9vUQmEinX7CXGh1SYRGTNEkvhBiQnvWuoptTVFJZJC6dzyVqpzpYm7GHavMeAhZbivkI
	 c3FncYwCz44dtgBnzdPfx41RTQ8lryqhDluUTBwlvGglFcCW+8n0hE60AUWatrl8Juzyp
	 OW/EGt2RwQJc8q8z0UJ/e7/erBEobMUfQjgdMJ+XdSNPwSa8+GKT7EoNH9QFD5M0lQe60
	 OfIpuVhR6cYYJke1EKyUT4P6StZpbnUExNsIxYAnfgbT1HRyYx/AQ7HlWteuSG4vBZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eVjeEAPP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E4QvFHVs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B24D606A336
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:13:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B24D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eVjeEAPP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E4QvFHVs
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88GfOp135926
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 11:13:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=c18sNSUNw7RjtU4d6DWmpsbT
	eZi8jVxctVp+g24UXoE=; b=eVjeEAPPPWT0ktXKvbnpo93fWfpgLd0mrRBzsBe5
	3rOGdOufkUFYW4pvR2GR76X0YdzDUHoz9jo6B4RGlbX2QoH5ata3UfvZRy8/zuNl
	hiFo3iuqHrfTsZVi/VdrAKXolvkNnIYH99QitJwx2APpH454l+/l6j4drVo+DUN5
	j4JY5WtdD1iT7zA+uNhao3x4bUk2qlgtlwBlmHfwZ+AnGpkZirtbqmbxE+Do7jkh
	j3dfq4O5y7OqdYrLSFBS7Pxe8EIXlYKDQRDlyAmrsthwAP4I46trriRdltgIQZ8R
	BdyRsMvnRCsW/5l7IKTRWlNJvdVwdkaESZD306ISJAe4vQ==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee890kun-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:13:02 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99c47fe8cacso3113127241.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:13:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728382; x=1797333182; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c18sNSUNw7RjtU4d6DWmpsbTeZi8jVxctVp+g24UXoE=;
        b=E4QvFHVsiESXGC4pqK8kQ4rrdY0ZnZbYaX4Vrv8v7yqKtkUJg2818dY9EkbSQP1oWT
         WddpntVCVgeY268NVMlAHI7IF664JbDFwGnafZJ5nVsj9zRLZarT3OuRTadcoI0DE74s
         S3xh9GqeRYeX3zZyEf+G9yob57igVF9zSI1U3JuNCiUi40QmWwDvMPHFadU2oDA6VEL4
         JFUoYrdDIOGnFirlJJsLOTRQWB6HSZVD6GqZnD17QsdaH5WaFFKUPuJhZkfFJnnUcACa
         0qv071ljNVdwPWocwnRKEOA+VSPGQ6VBYaKECwAp8YrfMgsqXTwlOcQV1qRYBw+BHBqM
         q24w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728382; x=1797333182;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c18sNSUNw7RjtU4d6DWmpsbTeZi8jVxctVp+g24UXoE=;
        b=XNjX4jCeyceFFHB7BWJCnwDV5z7/jAeVQZHNWY7pxGXsI3pCqr/xPaiHxBuIY9LG26
         lMwQ7NbnN9mtWY3Jirn+XrgOKDEZ1Uw4VVFE0PRabSq+UtOXvlOqZiVHHTIn44w/UXm3
         cMXugzcAPnERL6IUsV23hcHpmUr5+mjOmqM8EIIeaXI5yF1sD3yZ8vJ+YFOte/Wc6XuI
         Cqv/MW7dWluhRNH1O0nqEecSfTvper9pn8Fq4G3BX3xJpsdsSzP22SFgVU0ryFZ4v94p
         SWIlsODjES8aziVDAcW7KMlax2sWyYBrTiCdEHh08zG74EcJOxvdiAlyRmO5hDtOCMlW
         14UA==
X-Forwarded-Encrypted: i=1; AL+hErFxQ7AqrRfE055zUJZTqx8ogBaVEdlTgxvVP+hDl6vNXyTqgVNQXE9JG7mZve7sTY8+ESUovcSdhIwEuwA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIGKAVk8pIJZpiyr1OIuDtsRqXK9QANFtOkAJAinxhptKWI2Wb
	TjEK8yO56PN56Rrf6q6QsnX/qK5SU7rwk8NM9W5Rt0F2vezCOkZr39C/SKWCko4FmBeUT6pLRg1
	DckgpaXelQssRt0oAfJD8/g0+5At5GKvvOQ035/IufD5u9EBk3F6NFE9U98kXwpU5RLRABKf3LF
	E=
X-Gm-Gg: AZFdTZcMNY7TdAgmrp1HqmtF8vu52poYpK7vuVp/+htSK4QpaKv2fdCzTpEncs/v+O1
	/Ep2TaP3Q2WqT97AwslTxXULy9N0MvNJMjsemA0uCgo5f7v/9mlyuHHN0US8PQ+9YDFuXhR4Dms
	Q8wUrhaIAjCigXAzAgSqNcMabD6s6cymuzuH6Gi5Z5iz8oszO3881MEuYBnCaJQksatYg+mr/ax
	KupwuAAdRivSp+kGIp4hOP/n0q4CgNZ4srEwx36BxaY9vNO2t5yqNQM9Un9g96RoxdWXu4kLyyG
	vjvsSJpPTp+eh5QSwmGSLCmwMs/XOQNL9LlIrdf1tupa6Coa649H6plQB1h88tTr1AAg96Fqze1
	VULDEJWhX+aff5ZV3SuEKL9YohAxwESSOu3fF7AiPgEhjjF3MrHpZWJIXk1xb
X-Received: by 2002:a05:6102:689b:b0:7db:2152:c821 with SMTP id ada2fe7eead31-7db34184207mr1673258137.6.1796728381577;
        Tue, 08 Dec 2026 03:13:01 -0800 (PST)
X-Received: by 2002:a05:6102:689b:b0:7db:2152:c821 with SMTP id ada2fe7eead31-7db34184207mr1673243137.6.1796728380961;
        Tue, 08 Dec 2026 03:13:00 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dbf82ff3adsm9966492f8f.19.2026.12.08.03.12.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:13:00 -0800 (PST)
Date: Tue, 8 Dec 2026 13:12:58 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Jie Gan <jie.gan@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 3/4] arm64: dts: qcom: kaanapali: Add CoreSight nodes
 for APSS debug block
Message-ID: <x5havzuwr6bkzao2mszlnrrsmw4ixevmcbn7c7qnoj3quk3eyx@kz6ylzuf6xaq>
References: <20261208-add-etm-devices-for-multiple-qcom-platforms-v4-0-4e3f42b072e4@oss.qualcomm.com>
 <20261208-add-etm-devices-for-multiple-qcom-platforms-v4-3-4e3f42b072e4@oss.qualcomm.com>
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
In-Reply-To: <20261208-add-etm-devices-for-multiple-qcom-platforms-v4-3-4e3f42b072e4@oss.qualcomm.com>
X-Proofpoint-GUID: fvRKBexeLlChq4Oy-9-geCzRmLgBE_dy
X-Proofpoint-ORIG-GUID: fvRKBexeLlChq4Oy-9-geCzRmLgBE_dy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXygCiorKNeLVq
 GMwBf1i+Jsb0iB2ORHbu7jn3JSjkMRSUH120PHIw4Ywkw+bkFFY/F1cNoTWRKq3ZY9azOPHTM3h
 Rd8aNy2H7shvOjaDQzZiJ6XAtMxxrtXkihKBPNhCZOMopSV8UTwhhtYuJcvCAyRVN/d8itN7EGp
 pqZfVc4KseKuvXOTOf4vT0kvfDo7SMvdd/mrSC9I6TIVX1U29OT51L8bSVCp8KKSd/XOY6s/oE2
 xkq7mgND/ETQSV6zOM5pDkstMCftma+BPNFCcRTCi5+AGqJuqn5HRazvJr/tD1V4MqE0BPQwSav
 LAodCfg/aHCcs6q40ZrM5zj3Tsamx+RRzI27E85UdgKVDGBKcMInHhQisHPGZDQshazpATyAJgW
 /r/BccPccwnkSdD1y866t9iuhWgZlFjDFNnpOsVFGctMTvzaRHL9bxI8BUq1MfDFCOm35aADUZA
 RGXzJ4dEN3cKNFcLtHg==
X-Authority-Analysis: v=2.4 cv=KIvPn1Fo c=1 sm=1 tr=0 ts=6b17e63e cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=Y4ElfvY1W1FPfAZC0MEA:9 a=CjuIK1q_8ugA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXwUs2cXGw5ra2
 UBiMiktxlc4kdXYYu4nvUncmVb0ka4Bit/F1zL2D+OTiY99iaOdeoUPYnSXd2mbixp6/Ga1yrHK
 eA+IeNxudbcSTcNgHpXh8CGzh26/aGI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080037

On 26-12-08 17:57:05, Jie Gan wrote:
> The APSS debug block is built with CoreSight devices like ETE,
> replicator, funnel and TMC ETF. Add dt nodes for these devices to enable
> ETM trace.
> 
> The replicator, funnel and TMC ETF nodes in this block are physically
> powered by the CPU cluster power rail rather than by a dedicated always-on
> rail. Add a power-domains property referencing the cluster_pd domain to
> each of these nodes, so their power state is tied to the CPU cluster
> domain and the runtime PM core can power the domain on before the
> devices are accessed and let it be powered off otherwise.
> 
> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
