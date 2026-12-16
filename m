Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424737;
	b=0XPpNWNLdAYk1PxTI0K/9TyCOzfY/H5+s5I47cjANR/I5fX19xoC59GNuAHNfZqq3nQz
	 XMDuUWXVafhBo3/oocSCC1TMmOppkct8NGSAgtDJ2JkYHKK49dX+yo4CCDonuD8i+s4/N
	 JPZxQ7hu3Ro2ITrwqPP20xiqyhqOXzR6BjLuJXHy3heg8HYAxdFb8C900SQ+wCWt3Kfv2
	 si8KyYRByCSHxT7JQt70q33TzgnSdxJJrBLsK8G789QnKwnPNBiEAIQJjMSjhcZaAMbLJ
	 AZMM8L7PY1NGm+jZMlbbzrh902JnvujFadP8K2p7B1+G+7TszsP0Xq8YQummsvRHu2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424737;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7wb+Ho5G7DksE4+EEiKBTETSLEgrTr+Y3uaktlfbYsM=;
	b=sz1/K/UEP9sA1/gWpqr+xNmXeUN9QZHyU7VCmBnCj32pD9SqaN4tRvOG7CHCTNIkCaBy
	 2hlR/jrdfhcLoD84xg1oz1nfTVxkaNWRPsxvBGfze799hID/Z8yxgRO3jR8JfZFQLUftY
	 DKuTjx+uS943KTuHmS210Qgqprait/EpWJFQoLKqoFFQvd7BaTIj1S+Y1bzEOaIpTUd5w
	 AF27DqsEhIBpTqwVfnGVvHSXtOdAkEGsq7x528FfjCcX+6bSxmNCkjiPGvUGKXnncLPSF
	 Z8MYfnPWw3sFdfviNpmt7mJqNxSAzVKzM1y2leOKoULhKl8EEm2bN7ahRjjHeM5GLgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ktsHLO6E;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h9ngSAn9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4076606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:38:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F4076606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ktsHLO6E;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h9ngSAn9
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbgng900168
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:38:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7wb+Ho5G7DksE4+EEiKBTETSLEgrTr+Y3uaktlfbYsM=; b=ktsHLO6EM6wqP2te
	q6vwGEtMtiIZjb6mjwsn0UZG9V4TZP4EAV0418tsjSRYRcW2j3BZbO1gluThEjvJ
	eLx818OdBf4JQnlbVc5l9i5MTyn8najf+18q7sVSpSNPRFqgwfrn5lsyNUkNzsgy
	xRGc6NeDYLqCyBaTm+7z/HPtAB12j/AnA/9h7kj5fR0id6VWrEhftvk1iwO5SIBj
	NU1YGX5Hg1id38yv2W8mcJsoqnPV70s9/PdvMszWyiBEseH8jp/0ELNbbPNmOTkt
	xkvFrDxdNY2rD7tehQHpKviSkgOevdIvkZpK+yC9nFRFU4uwMZyyLMvLCuRJRZVh
	UGvIaQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1su6g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:38:52 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55ece5baa1eso2720721cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:38:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797424731; x=1798029531; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7wb+Ho5G7DksE4+EEiKBTETSLEgrTr+Y3uaktlfbYsM=;
        b=h9ngSAn9w8W7sJDrjzDXIzjlO769YzhYQuUDbxKtM3Zmwt1utgG4K2VfdkOCQhmXSx
         ZuD1HFwArifeM1wCZH8PdZoo1BUbRrvTm+71b8Ge6h0/Vk+0xyRMlGJ6q8vMr/Uaig7+
         WrhYUCkeVCFufpHR6ZWHUZBU8KJZmhkkpxUssGjWBzcF9OshY6klF7VigwHhUqeAfNoh
         BxWD2p7AScAjjg2J0ARhYbr+5zRxpJWPLxupNdaF+t5UkSrDJWuv3VbFR2vHfvQktwrF
         CS9OPqqq9Q6a/mEB4Dnn+xaI3BtW+YPtkmkIKwABaUyfT6i0eKCjKS+TZ6Z7rVkkfJgU
         vmVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424731; x=1798029531;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7wb+Ho5G7DksE4+EEiKBTETSLEgrTr+Y3uaktlfbYsM=;
        b=MJjcVZVy64oPFyXhfLeC0IUECjnqPPgeSmPQ2E74guJuDU1adrIwL4lpYAtw24VXX0
         oTbGAUfqY+JTBvfNN6ziWI9FqGEZlpS5MPqfvB//KzvSQIA0jUyoMb9BLTPRG/2pFO4b
         vsg+tIPhGHP1QD38ISvuV2I2uKJLiz0U1yvN8r4mRjEGj2spwCFk+Ao8gThIgWEr48jN
         C2JIXZUXVP3+iYjqZOv/NZ+9mczTDCOjnVEvgvyMkv6b7+vRRIkEdMPHdz8M/tRb3squ
         EKmcISXndcSywA7JQ2FomHysPTBkQUyCj8p0A7ERJMnxNe5k6WL1e8fPBJbFEcKaQuXY
         JIjQ==
X-Forwarded-Encrypted: i=1; AL+hErFx5mJvSYJ9gUPl9CvO2kVZDvOk8bo4fjGeffrftnXlCPmkj/FJza1m0Q93NczvwUvCC541ZYLEjRsUshc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEilmLxINQwBtBHjCgNfKtc/4o9VvjEbBQEJIhQHV3SJo+EoUyI
	iZNuDQEiKotqIOijFhf19wJ0ViaqzFoWPO88vQtFR5n7gi6bsdgmMKqMFWYkgyfbjbcjmqboWoa
	F/G6vQ4meqA94YmNxPUJ9H6Jhs8RuLXjX9MwqKYF7KCXyGNKvII45iws3MFKiEnmxotQ=
X-Gm-Gg: AZFdTZcrurh0vAGWZH73z5/JXRLuJgfzx35wMgSpacl7c4nxrG6Yr3hcWNH2bNjc3DX
	3IZrrvk470vvf9437iQL2ObTFws4qyVCzt1SzF34K2Ks57iHyV4WqfK9ZH3GOdkE6TyBG/JSW47
	gm6mALasMOD0AK8ctyukalKrlc6MHn5md9PnTDD0iIpvOgWrjQBAVdOjF0O2UGk2p2Nvt7YvqES
	Glufy0hBvDfn1p7J5gpIkZZSMuYPt0KKbLWIk3dXWcK01g3O6JWBNt2ZPWnX0zhoS8tP/4WI1uR
	nyYdqtZgbd9GNQ1R8W/CNzWH0wU0g8x2OGo2Qc+0LlVoqM6/A49JGcidKvpg+wOGfzGJnGTGi/j
	vMGXq8ARXWnd7Sofot5fMlPwShf7pq1nYN2wEnhCnzOuZ9NcD6v5X3P1L76ei2DXnBkgAVuWfsb
	sy6hSPBw==
X-Received: by 2002:a05:622a:8c6:b0:55c:2657:9cb8 with SMTP id d75a77b69052e-5603de02fa0mr57802501cf.5.1797424730951;
        Wed, 16 Dec 2026 04:38:50 -0800 (PST)
X-Received: by 2002:a05:622a:8c6:b0:55c:2657:9cb8 with SMTP id d75a77b69052e-5603de02fa0mr57801811cf.5.1797424730226;
        Wed, 16 Dec 2026 04:38:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8036260f5sm1835443a12.2.2026.12.16.04.38.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:38:49 -0800 (PST)
Message-ID: <65efeea7-be7d-40a7-aa85-cb7293aad1f5@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:38:45 +0100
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
Subject: Re: [PATCH 2/3] platform: arm64: Add a driver for the EC of the ASUS
 Zenbook A14 UX3407QA
To: Alexandru Serdeliuc <serdeliuk@yahoo.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Hans de Goede <hansg@kernel.org>,
        =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: platform-driver-x86@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261216-b4-asus-hamoa-ec-v1-0-54a0ac6944de@yahoo.com>
 <20261216-b4-asus-hamoa-ec-v1-2-54a0ac6944de@yahoo.com>
 <f13ada18-ddbb-4135-8dab-b1653004a7ba@oss.qualcomm.com>
 <e6e83126-47cd-4884-ab88-e5ded4c72d1d@yahoo.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <e6e83126-47cd-4884-ab88-e5ded4c72d1d@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MCBTYWx0ZWRfX8I8eBxzCi9wD
 T5LUHteJ4XhGgvN6RfKImKOlRGoV3Gtg0vT0jFieliOHS3+dSJtvkM/yqlOB6j4R/YvD0wgova1
 +zEGDRpcigsGWXRKUJbFDb2LzrmSkFdzAiSR1XXzNGcWLmIKZ3ba0LphiMTBM91UKHSAh/bL5cP
 X2+LjObWZvrKMA74YDGPeLwrh9ZcjXYzGFmL+f2BMc/F/kiQiZB8FgmVzuWcE2ZAGmye4Gwwtge
 4hw+3wPqQx+Dkqqpb4YJoXatJAr9uBcTPswsHL4tRtjNKHnTLKEnkiC9Ah3ttblS0tXl+YRzx4g
 b4XWkKi0FkODSSMzi8XZnkuOIWuz5wNqEJu1VIGXyEll081haWOOZrFQx8puCJyAmC9GiQbNSNM
 vYOvEeZiutI6byFNIQGfEUz+RS8MBc5jqf7CxZzqjnOJV6aVWXKPONeh5SYtHjV57KJrZuA78Ly
 y1rHBrpLxNi6gwCLdpg==
X-Proofpoint-ORIG-GUID: 0AMPv_yM-Sz4rMFk_VVeQ-8wyLlyzZ5B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MCBTYWx0ZWRfX0HK8RpEiJHrh
 BXEmRAcfnIM4fz3nEKnImcKCcTd5v9oMCBPVV8fVhu8z9pdan8nOwdZIbo4awuSF05aMCaVYV2+
 zGvusp0Pb621uffBhNn3omuK9WJee38=
X-Proofpoint-GUID: 0AMPv_yM-Sz4rMFk_VVeQ-8wyLlyzZ5B
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b22865c cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=PwCngG6mf6fvt25k:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=k95cKpEHDzzcfcEyQQgA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160050

On 12/16/26 1:33 PM, Alexandru Serdeliuc wrote:
> Hi Konrad,
> 
> Thanks, that part of the commit message is wrong, the temperature page
> is there with a different layout. This series only does the backlight
> as the temperature part is not ready for submission, so in v2 I will
> just say that 0x76 is missing.

Please try to do it all at once. Modifying bindings in the future
to accomodate that will be difficult.

Konrad
