Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347003;
	b=FIH2ope8RwQOOLXE36D5gyO31EPdKrAzqcaHqjduu1SehU+h3F13tYBgLz7Humqm0fQm
	 XeUCTBc/a+VBBjDDjsn0Ey9IKEdqB79GGTE/9SzA+GPQavlCBdfZs71Lg06eowZ7rwAdj
	 ex+RM8QumgC5Jye3NdoymC7oreLO0DDunf3yXk/DQVmWHj5/vhkPFpMdAmWLLxrGAO2GI
	 YVqcmnqZvacI+NyBmpOZsTbCKtpKAqmWUIHjsTqNjXEg0ck42BoLBMPqIRc7Lrb7SV5nN
	 V2gmGMu3LKKwT+TXryL4QQ7F676QlhB5K0SAy0D/rTYXKVeiyig7PzAjMzI8WMuYs2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347003;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fwuKgRp/UmUI+OievHRa3tGid3O9ZiTPGNh6kw5dB5U=;
	b=CE++if4NksIAtjCaqgFp8uDBq/0fnrk4hEUMs4qXnq9FmzUjfsTmiiX0VseMPrApiTJ9
	 Kf7xTxWJNH70yEbgqbw9W1+6Dp11nTaZPNipZJEblrxVgF7N2fmpLBAbReZMGRFrfNKkG
	 Rkqc90gosEgVViUHEfZ/vbAFKpe8tyOVa26GiMo5p7Q7Y2mmlyoOEDuFW592ugrZ15V/4
	 01hre6P3wiP07fZRWYw/3vT5zvILR43p+iZErJri2DSpS8ezOAaZRnmiLB+lX995l25z+
	 43xlsPxOw131C65GtUxbVYr5QM6o8uYlBr2YvWe7bt7Txazc17flDO/LhuszxNktQfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FM67ic86;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y2xKf5pM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DABE606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:03:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DABE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FM67ic86;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y2xKf5pM
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1owp469204
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:03:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fwuKgRp/UmUI+OievHRa3tGid3O9ZiTPGNh6kw5dB5U=; b=FM67ic86SOa5eZ+g
	rVrTXAc0jXPB3jVMsweTxWSF98xK9vDwxze6s0e69eQtt7bTIJZO6+EgytjQLAwL
	eyE9O8EeGPbA9tBt6P4b4dIRDxjL0erQp2LBZTIWeLCnxlGHuv6fG4s1h0t+U5Y7
	CloehuwG9KHvAs74iTzOXnBSrxlvpOIGxgQyX9LDgLewUbs8zuqXSd7wkGXHbHLf
	T1rLxePmpqD2GN74CCWQ4xX4nNDEEdg0tspcne4sYkbcwAaixzVxZkTVCHa7eDjv
	YC/fVDe0hnfXMMEHyYWR04vAVw6KZQ5yDgUuDVRehwT0NzRiE2vXIIhLH8tCTLP/
	i01NeQ==
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgsyrf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:03:21 +0000 (GMT)
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71e0241d335so11055eaf.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:03:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347001; x=1797951801; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fwuKgRp/UmUI+OievHRa3tGid3O9ZiTPGNh6kw5dB5U=;
        b=Y2xKf5pMFkEWKYmyYjV8a6MfBy0cLJp6VdBXGFHS/P8d2d5/S+A2qgM9LOFelGctXR
         dtBAxtbWqzQFJXDWdwAtwAxt7OuXlmzHDX7Pj3cuRW2rmCuixNSPoMCDjSCYR6ZcH/Um
         fpSmoALntnzZYnyO3zegywiHhjfSRvgB3GXWGjR3ig9vWxYLbdBV4rWxJ4ZErMF1/dTd
         OGhTb7tVyEDd66QTb6lwfOHJVbPa5N1tsUMKmPkbDkTrt3qDK5xtLPOCaHmrU3GZkxmD
         pMG1N4GmT6kPvJQwNDgnxeSn6kj4U+/rwuA+gPlj1C+6NHZUG4531pZh2zFPHDenlmuD
         jdRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347001; x=1797951801;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fwuKgRp/UmUI+OievHRa3tGid3O9ZiTPGNh6kw5dB5U=;
        b=j+RKBa+bnAZGRk0ju7QZF1fwYsCDcG+NwLN+7OSEa6Z52DvrF1hQdLi4C/k/q8CbjD
         vQRW1qUOCCOo3ah/HKJowiz3ZKHUjCLpyzcYvY6+kjPfsvfL+0dWQJ8J2Y2G7oS6wCNW
         h0Mkje/mUrWe81KNxpXV++r72nqS1w+2WoqtKhHaMHxWWe4fl8e9aKAVOMo2cJmxBSdY
         jxDlT+XqN5V2/poVcwhhxMwj5CKSJ3U8vbIyH0AFSdBq/Fb8hWy3xJAV8S9uEyTSbhsk
         XVNLZ0sFUjjDX7VNAd+d2dMVQrnehQKFDGJY+Ytf5pEcNJtxyms8lMssEANIZt7X5lXu
         zfAw==
X-Forwarded-Encrypted: i=1; AL+hErG/YulKYtoAd9fwTxHUY4r8giMWdPTWDZefSZTYxFy4Pe/+uFYTg7NnKF5fjn/frIeFkByxXbJaMSFhjxM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjGItqNh1E17+uMQcq0jkOAKG0aljiktA8uBSGxN+TBB++zSzp
	5uLEabpsFy7L798ltsv8abls2SbPZdoXkRsShC8izne7c9SubIzNDgjUAZevewesQ0soWiCRzlC
	sMhklBwE0sKvmbPrl39j+oIcUBAE1pCH70e1id8TPzf/iWaY+H4FvUfhkbNB1GyAnaO0=
X-Gm-Gg: AZFdTZf6mZAj1N2Dcy9j2TEMhhL76U5lffh3Uz1IT542PcrkjoBHs1MkAFSPrlQ4PGN
	2HO4Jeqvm9pgrwrLRwnQj/E8DkZBST2cy1WnIewAttSyEX0ahcWKZDsl995aNeB7rwDHPpHQUSr
	eEVl2sCHw1HolSyRoU0Vz/Y16MpMmEgFJivqi80/9k881lRhEGGtp+eoZo1wqZAX1nLDPRTrADz
	HGblXcvSMIX3DGOcotRmzipnzmvWYbX0yoykIt78wur/cASsqxOuoZJysiuUxU0d5PVIkmG/m3I
	8D1djHKxhWnB9533VVteB0h3puczzMaroaqPGalX55j8kIBrg3NLOlEMB56ShFDJQNlZJ7JHCnb
	GK9cESOFKM7Udm5bkDwngexCciT/f3ruxJb+aivqYlypq5G6LqLqa5ud3dj341K6XQhjgF8k=
X-Received: by 2002:a05:6820:338a:20b0:71d:bb09:6578 with SMTP id 006d021491bc7-71dfa16084amr1900222eaf.2.1797347001190;
        Tue, 15 Dec 2026 07:03:21 -0800 (PST)
X-Received: by 2002:a05:6820:338a:20b0:71d:bb09:6578 with SMTP id 006d021491bc7-71dfa16084amr1900154eaf.2.1797347000480;
        Tue, 15 Dec 2026 07:03:20 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56577f9080sm70888466b.16.2026.12.15.07.03.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:03:19 -0800 (PST)
Message-ID: <fdf02377-b229-45a9-aa1b-8ed2f06e57f7@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:03:15 +0100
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
Subject: Re: [PATCH v2 06/17] drm/msm/a6xx: Rename "gmu_mx" power domain to
 "mxg"
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-6-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-6-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: CE_02ztL87RrHsP45jtw2BTzwZc9ryzR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfX74FgN+NLvhhj
 9ZCT3vGOr4SHR3hhsaXl+uYeN8QigC1TRCwNJt54DHu0VWZ0orTQjv6200Wn8lmSjMgsBkXubEL
 mR/BpDdvRR7tzUsttIJAX27eHpoNYyg=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b2156b9 cx=c_pps
 a=V4L7fE8DliODT/OoDI2WOg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=51HODuyaohO2EVbHQWcA:9 a=QEXdDO2ut3YA:10 a=WZGXeFmKUf7gPmL3hEjn:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfX1h9OC+X3eHkk
 /vXOpECdFSuIN2ehSw9AHd35PN7bdhd6yHLiUPV23S7ks31utHzZ76AwJs6MeziZdSsWafdNwIv
 quNYjylEQnXj8hyOHLMBRd8Rrw2IwiHC7SpcL9mCR5TdCkzmnU+z56FTuDSyGOq/n5inZKW0RU1
 wJH/vExH0lrBp/Jz6vVHbEWF0HM+8oE7g9Rh4yGgf7LD1UERwrv8IKve+HAPNbFv+whJxqZFk+4
 cc5pVE830WcA0NybDwmqb4AZxebKhuTYWpYjzGFIDbS4L4QM4omSoJLKvXYVije4/M56ddSX0zZ
 hMYtDcp+0hK5C0AThv1D+Grzwe5viJ+r1oPYtzn4s1JXxfD5RO86ioZswwioTX3ZDRHnuEGcl4/
 hJ/8TF32Zh/UDvAdPkH+ecdfhoMnA+q+TkX94won3uAV/BCrrXoNsv/OF8Q/I/CNXZO55zgQEK3
 tIoFM09sVxb+nimsRdA==
X-Proofpoint-ORIG-GUID: CE_02ztL87RrHsP45jtw2BTzwZc9ryzR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150059

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> DT bindings for Hawi/Maili is now updated to rename "gmu_mx" power domain
> to "mxg". Follow the same on the driver side and also update related
> variables to match it.
> 
> While we are at it, add DL_FLAG_STATELESS to mxg_link like cx_link.

No, the commit title is "rename", so this must be separate.

Konrad
