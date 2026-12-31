Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721961;
	b=ZN3AnP709U5iTDefO0NGslcNKCPXsEJgNuk/arF8WxxXtZqfyvEfWfF8sKJOTxrRmGKM
	 +MbwszhW5zHPw03zSrEmQtP1sIJgBZDbRM6gl6ONbHcK5vqpFbzzJGdrNt3UXU3tQefJF
	 0Pqiq+uoqXKRb1L2nqVo0C1Ck9P0ErtaXoC2aqxVTVF3byR6b5MAeDbnPNHG/Mwo9wmJT
	 u9MgRXbRVWkzoWCEFRRpFEqjVlbbIWN7IUVNs24Rwruo2uyfgf44mciOXI/t29YNZeoYJ
	 4aqrIF4GwHHaGCeqcuTUoVSKsDPL5SJUxFuHGiYTpF/+llSC8ivOo92JkcPYsLmX9Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721961;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LcfZvPaW4dTguUou//eyln2kS+s4uJ3Ayl/PEkeDPR4=;
	b=Uctgyzyna2XGUTAbk/allo/GfaAkKe/2ybALP+GUDJfyglcNK1FhmGEDB1OcS1gLNJmu
	 XYAnfyItO6vZrFapCTBkyrnBsc1P0ab9ykF2wwcDsl++ccPQG720EdjzBe0v7+FEZ4uY0
	 hgUDtpbYuUuy8ZNNwkJbmFJh4naftzvZUh1gEpgtRRnjmb8kEyqNf5HxdWpBPKGLuIqrM
	 NmO5jkov7EvHFl3TGYc1APjkIwWoH10ne43tCw9sccJPM6xqQcwDwy/tN4X5J9E8Zz8lT
	 /uBFGOD6SNbK09MYojKLTG0iC1TjMW7nIeRlFgK2hA/MPlXdSVVEk4/hsucUZ6qrehQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dbmhjefz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I0c+sTYU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F614606A684
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:59:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F614606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dbmhjefz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I0c+sTYU
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCfxHZ2243647
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:59:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LcfZvPaW4dTguUou//eyln2kS+s4uJ3Ayl/PEkeDPR4=; b=dbmhjefzxSrsOZO8
	C5wBRmhtnw/fYA8uQ4KJ+fie0gTi4XcqdDW5Jm8gi2K9rTy8CVOcv2dbslbjdqpQ
	2W+O4unXai/1ViLFGLjfDzsToucEVW/oUAWHIguO86RrI0Kf/X4SJNssPNLibWfo
	KxECs1BnNweeTlgho4rWUD6Y9cGI2Ksw+EAzIrCCAmBx2MFl2unAfDxCz2ysQOLc
	bjqiv4tqLAZID8X6gqVVbWA1N/KI6z4a75JS/6k2AdWDL/Ig3WRI1e9nQlqOW547
	eYPtq8hvZSEc5R/pm4io6q358nuAp0wV7AUWM/96bgcCo8hmqNRNIBD9yAoNqz/r
	EeXrdA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m1twb4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:59:19 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f82255c3ecso42373585ad.3
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 04:59:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798721958; x=1799326758; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LcfZvPaW4dTguUou//eyln2kS+s4uJ3Ayl/PEkeDPR4=;
        b=I0c+sTYUO29ZgAVYTvZsl3xY06C4ph1/FXzckJwcbLr6LWD+CtMq2zme97nyX19slm
         byWNuxtbSNMLtJNA3vcgiBgAhH9GTzHYyovFStEUJQjrPrv6OABP7bHWFHtofiCUm0D4
         PzkupdrLdlKV3NJdCm8D9CY5i/Ikd/0M8RflCL2d/uHHBBqMn21VFhHGgk31v8cAcPGH
         F1UpoQFgNHoRAuFde3bQ2nNntE4OSAuKNFrknpcnJnv6lhyEsLJXZ1k2IYkPGZN6XWin
         wYII4d5ZrpOyAmB7O4mZwM64jkp4LSEFo/OSES2Vw96ukhJKq/v4X146Vc0EcnjkPjvx
         athQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721958; x=1799326758;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LcfZvPaW4dTguUou//eyln2kS+s4uJ3Ayl/PEkeDPR4=;
        b=V7TPsXO4E8BHblwVvYo8pNaTj+lmRXSIrXaorp9isCyBgyB+4B+G/ss93QLD3UXQyD
         Gmap/NOGcFN7g+bTu0NpvuK1QZvE34x6bKhdyUxkDSnYlTuJX+CXrDRpdJJuY4S9866n
         jyBnC4HOp1h3+zIoGcy8i6MBtWlDbbeMyW0TyX0b4ULc+XwNA3maiYIQ4ppaIZjB2kof
         Acc2+kL7tnzfjWEZL2dR9RBzWR5Dxqo4jFoQ79hMHYB2X7f492cpYFyt3wtizkPDIcwH
         GyDTZSCQ8URFJyEERMb3afOB9efQKZe8tyFk0/BK0vfDFFdPNRX0ByQYtS4RUQx4c9i7
         NUsA==
X-Forwarded-Encrypted: i=1; AL+hErFNzSdrw9CjNoHNZzunfECXEKM8VjOKLLc98wwuQ3sDvYEdlOJecf2/Rq54kwSpVwy2e3SEv4tzO6UEArw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmBxXHwzJk/2JP9HFMeZiqxoq8FLhpB6ndkXQ/v6yOI/kYEFjp
	BOSdnnQkc3CgoIK2jPGT3G/GywaBAX2AUenINCFE+/pL5z0snJguZogSGo6rkAgof8FN50qz9/K
	pbYo7x3swwk2y3ITExOfMzWMinmwbzhJhV5r0ZkbFGNFr7EFPkDFslP0M2TC73ybdhX8=
X-Gm-Gg: AZFdTZf5LZW4W2ItXY0cgPYAa2ESja9ysjdu/ZAKAi1RsfclzwZSfgpunO6T54pK9zx
	WymDRx3vKWLHbFpbTaZR0mfSKRaFjs/UN+HpzHxHTyFv0lbU5LJZKr9WVYnpFu3IG+IDyifdEj5
	09Yj+xtKTYAi8eCDqgOL5fdGsgQIhvnsTpfQiuKBtNuDMuFsNefFcO+0Id4TE52a8egDUvDHxNt
	iR3PvDpW19Pw7V9vo9z75lB1SXFvxY/mo3ER09KrY0L3nYYV8Q1EP+cbR3ex32++6oYd6UnexQd
	KqEGVVeHsv9kpdSYLo+zAoaM30/qSarKcuiIKT1Lx6Nkra4qMQdPxUODq9RuU4XBnkbAwCap1Ik
	gHRPHWDahmg+TJrAUDp3cUSymbX3RfhnBhiLi6m96Hkg8SwdKsVruwOaKaBx/iRx6PNTFHjp/mT
	sUrXgvpLhC87ZE9HFLXlGufaaY8T5zEodYWIefo4//XpMF8VoETi9ttoH7mLS0zx8rBKjyPw==
X-Received: by 2002:a17:903:22c1:b0:2f5:4c9b:7041 with SMTP id d9443c01a7336-2f77238d778mr273564005ad.50.1798721958288;
        Thu, 31 Dec 2026 04:59:18 -0800 (PST)
X-Received: by 2002:a17:903:22c1:b0:2f5:4c9b:7041 with SMTP id d9443c01a7336-2f77238d778mr273563675ad.50.1798721957837;
        Thu, 31 Dec 2026 04:59:17 -0800 (PST)
Received: from [10.79.113.96] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f594cb6e6fsm248230795ad.30.2026.12.31.04.59.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 04:59:17 -0800 (PST)
Message-ID: <5a107457-3df3-4e00-9810-fa4908728516@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 18:29:11 +0530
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
Subject: Re: [PATCH 2/8] dt-bindings: mailbox: qcom-ipcc: Add RTSS client IDs
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: devicetree@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        linux-arm-msm@vger.kernel.org, Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>, mfd@lists.linux.dev,
        linux-kernel@vger.kernel.org
References: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
 <20261230165239.3626774-3-ram.sargar@oss.qualcomm.com>
 <20261231-nimble-amigurumi-cat-b6a736@quoll>
Content-Language: en-US
From: Ram Sargar <ram.sargar@oss.qualcomm.com>
In-Reply-To: <20261231-nimble-amigurumi-cat-b6a736@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: imm3U8GvUfJNo8o-hmP-SDg3iRB0uL8r
X-Authority-Analysis: v=2.4 cv=X+/Hu2Te c=1 sm=1 tr=0 ts=6b3651a7 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=kabKJ9o28pRDmjrq__YA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA1MSBTYWx0ZWRfXzK+KJC724oec
 IH6/850AktFnAjWQTVuy9VapeyemsDVtHr3SYVkPpMaTdKXGWZl3ftNracJcoV6RlbiK4ZZznle
 0J2EI+dc+A+WwUaab3hkDiiITU27csikO6fE3u0rRYgz6jKIUXlazV8o0z6TEEKYpRmtJPLOT+E
 w36KDjDfD3jCpXywqTZJp8rcaibs2ugIyeIu1f5zK8gjTfnsygZIjnETD7ve3SOJxc+YPzm2C+m
 AIBQtEonac9PPid57ewMw6mZzyHBtF46zetnThzB8286ZuvzLRumAzRjG1QGCBJ8J2R3VhIn76w
 +t8tnfhChxXoBJJQedoV2WOAehDjBd5y7vT6cS4J6txqwF7NFzel2gigEOX7LY+cCoZRSrUBF6o
 nb7oc4yEmwWO9E/E6rWhhXpk5YpS1FFeBlMYZQV+2b27NqrEVcnHRc/TEMuz9TI76ubJFZPuiKO
 rn1SHJ/7X68aPejzm9g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA1MSBTYWx0ZWRfXzZjqDRSnkNwu
 40qNLqzFpsJ+SGpk+rUIu/xBVr//OCAajzQB8t7aZmnmszAT8kdYIzqgnQeTACD++B9zkYaRb7A
 /jsMAOSWD0JtJeKPK+X0FhjivWvioJI=
X-Proofpoint-ORIG-GUID: imm3U8GvUfJNo8o-hmP-SDg3iRB0uL8r
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 adultscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310051



On 12/31/2026 4:00 PM, Krzysztof Kozlowski wrote:
> git grep lemans gives me no bindings, just a few filenames. Are you sure
> that is how this platform is spelled? Although in cover letter I see
> "Lemans", so even that part is not right :/

Yes, lowercase "lemans" is correct. it matches every existing
merged commit touching this platform. The cover letter capitalizing
"Lemans" was a mistake on my part, not a different spelling.

> Where is any user of these?

These IPCC client IDs identify the RTSS communication endpoints
used for mailbox IPC between HLOS and RTSS on lemans and monaco.

The RTSS mailbox IPC framework is already implemented and publicly
documented in the Qualcomm Dragonwing documentation:

https://dragonwingdocs.qualcomm.com/System/FreeRTOS/Mailbox-driver-overview

The documentation describes the RTSS mailbox architecture, including
the use of IPCC for asynchronous event notifications between HLOS
and RTSS.

We are upstreaming this support incrementally, starting with the
underlying hardware descriptions and IPCC interface definitions. The
corresponding RTSS mailbox consumer nodes and kernel driver will
follow in a separate series.

While these client IDs do not yet have an in-tree consumer,
they are used by the existing RTSS mailbox implementation.
Including them in this series establishes the IPCC interface
definitions independently of the consumer.

Would it be acceptable to retain these definitions in the
current series as part of the initial RTSS related 
hardware description?

Thank you for the review.

Best regards,
Ram


