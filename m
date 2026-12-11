Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998608;
	b=0pIEF8+YNEv83Ryyp8i+5fxssE43x7cCAmfdM48dJ43fAsK19WSuowN1rR6CkygXv7yZ
	 jnh3t4AZsWwMxUUxJrKV19fl2vqG3o6P/mCanAZb2SWv3cNlBPzF3yRA/LY5F0LxO0RXr
	 RmPckvQYvquJ//sCUUoDFv0nm2NfbF+BlMqyBdeV1yGrzxM6TSuvl+zg/DhBSw5lnWeDG
	 XMJ5ZyFnpMwrI9l0m7ZvmBm335KellaVQ3RaGAvNsNDqpGN1Xzj7ipJsnWi44gm5bZomT
	 gpzTwk+9ZVqSNcuK/MpvC9p+5y0XIqcNqK2z3i2p642GInSTqaj41wCAzpfe4wjBgZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998608;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7/ttTcPJiHeSyktwkomHL2TMRmV9KHEpJV0ZbfNa/Q0=;
	b=LiSoy6XmW4o4NyHhTAh4rQxrvH78rs2f0PwQ5EV3lmAydan4v+VR96DboSJbMRzn2nNW
	 5GSQ5+NTmjjt/7zaQbzPoIwOv3N2lnjgwB1YZGj6XyMHfp2rbFOQ5dEhXG+v20qowDDYG
	 jnFzWXqYzU4zV9ff5zUuTCrEFuNelAgpJHwpY3h4ZuafIXP2g6jdHvW1BWXiqxMWi5/8R
	 tmqnQ5Kkykz4twVfDu5BuJktibnzdV607wkSYOx2DKUtDi6uiC3e8JURE07tpy2BHbVRn
	 isMhNxV5z9wOM8oUtQke2VAHYY/cBAOBE/Ja5lTfmPhCW834yFhrFvt+JjlaXv4HdMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mDLjWuJU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Y/OWfCKZ";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C04A606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:16:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C04A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mDLjWuJU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y/OWfCKZ
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8qGLB3115490
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:16:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7/ttTcPJiHeSyktwkomHL2TMRmV9KHEpJV0ZbfNa/Q0=; b=mDLjWuJUXcKk8dNI
	r542B2b+r4I9Xdmv2QgDU7MuTx0FDJ/H1ZrLFEooBna/H0RD4M25QVGj6qlFVWTE
	O9z2N+tLVjxy+kxEgzNzEJxlO8ZvxGzys7EB6rp37IMi1G49LQhC6BvoMAg8Jdd7
	D8hKgMsLJM9A5YsDjmPzZ2NlwF7eQhh4K/VijGRgw8drOMJ0Phtl8y4PGXtiFzkj
	DEuXOe/+Fp3gc5/zTjazG4+6LaLzMqJ5/CwhgN7gWjmAbWNcREqSDNZZBdU21Occ
	gmKHjRnfejCZTgzLypEtudJAe8m7HkJxc/qoE0nu3ZNkN7VPe5R77aBkqF6TJS7O
	u+U5Fw==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htk9xv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:16:47 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7cc450e6e1aso30219137.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:16:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998606; x=1797603406; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7/ttTcPJiHeSyktwkomHL2TMRmV9KHEpJV0ZbfNa/Q0=;
        b=Y/OWfCKZjNg4yWVlH/LBuDkk6KSn2zAANxB4i2zMU/IYpZZGI3HAwsmCR9ke3YUXfh
         Zfje4mg1J3XeSprGbs6tb1UwZiDhw6uoNbMTQXlHgJIM49644HoYvbGSXcw0KPkuAbFJ
         kX628AZMwCzuosQCVAsKCVNWwFCMkLeKg5dh4rssSIOjiZqKT8XgIMo5GaGu/T5lmDJY
         oQpLD0FWBgKZFyskrnUmlAWj8jBHG8hdtuI7wTFbwK6c9IqUiR+SwG9LZ0gOc3dvbyQZ
         rGAGjaw4cRp5OvdOGXNbchND7Fw9yyzZANT3ZcjkQyWFs5vD9XQQHgEnonVwKpO51Dat
         zV4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998606; x=1797603406;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7/ttTcPJiHeSyktwkomHL2TMRmV9KHEpJV0ZbfNa/Q0=;
        b=xf8QEnMtsf/XZ7cfw3BXbyIQCgGhUQ+tROr6LkFFUPuHiF+Z2iJDGvTi3KzAdLgpIC
         5FQBzEqrnFfIUlIWk7tdPXLcQzGpsZgr54+3se65XR+xov5qWlw02jvSuldsryv4ysyh
         x+0LA7lEFfByDcrSy+0zX1Y86fOewH4fmSoAy3G78ESd8kMGg0ry3qG1nf32Ks4FSKkn
         IquemZ578w70mdLhRgCiMs2tTtY1y/kY0Zc7t37NhhtqAwTHJQ1CPPsKu1RPqQXXQfW6
         /TD2/H9IQIhJDYwiAR5MS88dG8wyWS/ymDKP2R9ylaAUXSDV064H5j/Mcqd2Qbi2hIvU
         vCtQ==
X-Forwarded-Encrypted: i=1; AL+hErEa5SmuRohPHC/oJwOshDaiU5ViEVI3aCyNORAD2O7nMsAUTmU0tiMQYcRdm8mKZ14NjtjYDY1lke1LQDQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9w0CvFK26rnmVpgn7oAQpdbaULZi0Pj9SsHzCh9S1Rhdydt7a
	EXdMmc2sJmjz+KybFWdXWrzjPNsCFceoGVvpUxh6INMGhONvGuqn73ryz3BafYbt7HFPxFsQzTO
	pem1e6L8YaMcZDU8fvrM5U9LsIDSnbJtXsalDoRSVTrJNNZHIKE6K3gUR1zoGPK38URA=
X-Gm-Gg: AZFdTZdsyS1A0R0+eG/qN6fs7TpM/WTldPO5PjQpP5zGy6JPewgikXPdeDLgKim5hm4
	OJotWzRCSu8P7nqBFiFVwdKZH2/R3gUTZV+/+aQNHYlseJia5hyL/mwT9qXU46t70LSV2JwmbGP
	E9iz1QH3TCv8idWccsBtzFyv8n8wg0zj60PVXGcoRtk6YVwWUNn1hOVFiumttEt0tKNfpJQFiCk
	I/OlwqpGVMhZxxt5TbzEOFYf/uJ+VXFob6pAKOMMOUG/UdBQom2TBlQvGnelXNdbsue3KlLK28S
	iWDzaaPngyjBhp6Mcw934m1Xl3Dzx9bKR+7RR0RkH7HCjYQz8g46aHd46++QXeD0LfgiuyvDIXd
	Rjd0mxQbvWGYzfZJ7/tHDlRLhhb2S806b7SOg7JlmPGsbJ2y6b/is/WgrWvtbDbXNf0m2MoY=
X-Received: by 2002:ac5:cb51:0:b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f06735d776mr2143336e0c.0.1796998606334;
        Fri, 11 Dec 2026 06:16:46 -0800 (PST)
X-Received: by 2002:ac5:cb51:0:b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f06735d776mr2143308e0c.0.1796998605822;
        Fri, 11 Dec 2026 06:16:45 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0656629sm87032466b.7.2026.12.11.06.16.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:16:45 -0800 (PST)
Message-ID: <fabd106e-34d3-49ee-aff5-b4d3c4ff4460@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:16:42 +0100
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
Subject: Re: [PATCH] interconnect: qcom: sc8180x: Mark MM0 BCM keepalive
To: Val Packett <val@packett.cool>, Georgi Djakov <djakov@kernel.org>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261116133610.990456-2-val@packett.cool>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261116133610.990456-2-val@packett.cool>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX56jin4MsHyA6
 hgUSN+lBSCZVcP+JE545XFvLjub6qldaUBLxeRWL+rzFehN48aOf8YkxDBDG7ax4A11eToSLUi7
 8bBnWE9XVeS4fAfOtiqbo1Npt7pMqaQqsJTgP9VH2lHydfp1lUskZcd2G7mq67ThNnl/lstQKyL
 Eebv3EFuqlDwv20yCowxjyG8liIPYmpeGOkzEtuClV8BKlojelIE2CUFnL23qL6EDsrTkymuqkR
 7vuzAxQJkqJLYCKT4OUuamssOa54+h7XsFETE47lqYtot6ZX1wRWaHupEupIQfjwfYw0isTRqg8
 WFppvxCLqZXITIqTyHHqfFKhk54gXiq7nG46FDQUXSAA/cbQ4CjKnrnfrwf5qUuvmeh3+ZFvNab
 BxN5BpvXZmSLV8HNEhUpHoyNJ1t4tvDiEHf0hk+XIysKJOydivsnpzeAU28Mbws43tu1oO8txSi
 CgNxQDPXD9iG9tUwbpA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfXxgXDXXaBqDRw
 R1pmcDVZoXC3rezfjWkRjc2GzW+3LrRPBiuJgChscQPmKnRqMCoLri8YcmHdFdMiiVSlECVUeS+
 bHpJo7oNulV4xSftiR8gXOTMijeLkls=
X-Proofpoint-ORIG-GUID: ufEBGjCHek7nW933Gp4B_MA5IIniso1-
X-Proofpoint-GUID: ufEBGjCHek7nW933Gp4B_MA5IIniso1-
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1c05cf cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=_-rhhg58FMnexRTHFW4A:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056

On 11/16/26 2:29 PM, Val Packett wrote:
> The MM0 BCM needs to be up at all times, otherwise (especially after
> enabling camss support) on some boot attempts AOSS can hang:
> 
> qcom_rpmh TCS=0 [ctrlr-sts:BUSY amc-mode:0x1010000 irq-sts:WAITING]
> qcom_rpmh         CMD=3 [addr=0x50084(BCM/MM0) data=0x600001df resp-required sts=triggered+sent-to-aoss] (..)
> qcom_rpmh HW IRQ 37 is NOT PENDING at GIC
> qcom_rpmh Completion is not done
> qcom_rpmh ERROR: Accelerator(s) at AOSS did not respond
> 
> SM8250, SM8350, SC7280, etc. all use keepalive on MM0 so this seems
> like the right solution.

8150 would probably be better to quote given the lineage, but
yeah lacking any other data I think it's right

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
