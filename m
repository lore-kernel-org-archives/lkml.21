Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287410;
	b=UhF3bg7Za4NKZNFvdx50YG7RvSSJ4FhqMlPOlKUVB0f0RO9dBEgdhq+Gn2OVwqlARciC
	 ppOyYlbdZ9vEnn5b5WWFBrifNbHIMDxoHQHrQexQfCQeRaZE3RHotBZzWnBr2WZaMd16G
	 NxXWrl+FZWfZ062iaYll/ylshiNKjc97yI3wGPbv3M/oTrlCUiwVCWL+B0KekXm25b5yz
	 LDzgwMpdLZQmpoZVffBoisZEEA9ILMnANojlJmy5/NtkqdrAgjHru58AEibafwaz9glsp
	 1dgiQG1f2pDth0ZbOQ+mnDoU81yfw3fvL0ogEH/jCip73xtFddvQn+eiaHxfab2vZpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287410;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ormvdBaFroZ7iobjF053Xl6oVWCIm4Sy6av+p/M6RxU=;
	b=gwFiY44RKEa16uwh8qHm7904gA4NhbzD1TpoDLIgZbxpUi2NcfvFCZJ8bx6SIx7zeRK+
	 c/nTksMiNlwPag6XpYGbso88fyWCOe8TFGwhmKUjRYrgmTcOCst8sYBTAT3Sry4x598xE
	 fQmpUGmujS5rU1AT/Q6QIAJjprS798GUjwejOYfB5y496qVtflKSmEEon6xv5DYrA4h/W
	 9MtR7ocobtQmgEZc5ysucqvtXY4V3NGP07t76Xqb5s5DtDmTSm9ZpfS8NI1iNLFavzZJ5
	 VOfQOl+IJEUlVxWV5/jDjUAXjkraZs4L6KV5DR4ssrOqsq0mtLtiS/x8viv4Rswangw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RzMfXY8A;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dgT9Qysk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3E7E606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 08:43:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3E7E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RzMfXY8A;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dgT9Qysk
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36kaYX1388686
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 08:43:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ormvdBaFroZ7iobjF053Xl6oVWCIm4Sy6av+p/M6RxU=; b=RzMfXY8A83xe6r33
	tQP+KmxZhLP7mzIuO+lEpghW4mRPi9vAF4QXxFpHVlqr8zAlHaMnd+BP48o8tUyD
	pp1ybLiHG+j2EC6gYqkwJ0p6QoGXqo2AMrwdtciEOg2epFLVX3qQjD+AisTrNizv
	6Z8sdZdwVNmnWu49CHOqHb+b8RBkj6cK7+ZkyRoBUo6L2p7jgB+SylUAK1jcng4x
	0dt2uKXFP95VE9TVu+9ufF7/nmYZNsYKHDi+C91kYqPi+M33Z2VAfN2hwa4BNCF8
	QtQURiIuG5GMs/f0S5sBfuyF0FE6EwZCY3yCP2TS6lGKkX9mashIvIHF7G0XV7Zi
	SX2RUA==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f28ext-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:43:29 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b597143a81so4601613c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 00:43:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796287408; x=1796892208; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ormvdBaFroZ7iobjF053Xl6oVWCIm4Sy6av+p/M6RxU=;
        b=dgT9Qyskrcq/hUF86SBz34XdRCj4HkwqxzqMBPXdn4xpEdAeFf17dGpQzaqRmhxXHN
         KiVoSivZjDvrZDn3UlX16fXg5f8vmc40Awve+l/9CesYYqeyzr5VWnyMFnHB1XRs+mCC
         pVW5zob5PiQ0smdcYb4VNMtLnW0LfH5OsmdkO9+Rio9y28diLnijC/lMkNhOhCNJzw5I
         +0yLEPx7923MfvVdwPZjxlw/iybtjoIbN+ZeEDkxbEvRMhV0xtkOfmTgMyXYzL8UmAj9
         olTbH0X46pahuUkbVDLrKe6FBQnwFL3eSC4OMC7wCCFdLh1DM+nFYSQVRz85mhaeuhGP
         E8uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287408; x=1796892208;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ormvdBaFroZ7iobjF053Xl6oVWCIm4Sy6av+p/M6RxU=;
        b=UYU322+JQh04BFBi9oiQ4/08xndniuwZGAf7rU7S1RrSXcBlrzNrRRfzCEKsxf9Xks
         Eqsx8qqCJQKezTLDTqOEzI49QY/Z1TclWDf2e+CYor68XogvXEEL2NI0VQkcAZ7MEOHl
         6pZ/ezFqzvYIZ2F3vU9cb8XhuNnGwvF7+9tGKrvKoyPMGlpTfPfH0sW6705lZLdeDiCG
         S+aQDq3ilpBie6gIw8cY1U6Ghx8FWFk/9hY/IJrIbklHttpDw/mD7IKJcZBatBxBvuJn
         lXarTgLztHK3ySHA3YuISfKjG7SFzJpLaSba7ZRWvE60j8HAwqGjh+YHf2H0Dx7OkHVZ
         1Lbw==
X-Forwarded-Encrypted: i=1; AL+hErF3+yDUeuDEhEgG+RUTlRbeSC6AMijc9WRtvFIJHBw/xMOYr/fG5Bg05dHo/exHEdP8npQlT62+Hybc6uY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+rCaUF0/8/R6Sj0c7GmgzQd1+XK6pRlqSymzQs9C6iJ+72vS6S
	VU1C57hrCELlYE6Mbh2Zx3zV0/tDjYEXsFaY/60oU7H9wgv05Mbo6RyX7GSn/+yy65eQknKxF7V
	sRoffTKk8+erQw0Mr5KhLG6GG8iTyEhDjS9Q65MU3Td/T0gd865Ukd18qgCzqplXhfEA=
X-Gm-Gg: AZFdTZdYeoYMU5J+Eh+OnsVRal3bgtTP61tFy/b8Tem1mEHU9HjWec22ep9y7NPGYcv
	SCGYgxLdhG/eaSbW2Jift8ui1tirs/UYlflrPV1DTaWss/BINQZCrPd4jUwjB35tZ731onug6rC
	fHtHgP7HVOdKF981eSdk9ioewycpqxsEKTlyIBcsfniD29z2ZrgsGeh8E7QIZKky5RcCz4g5UHK
	gd0mDLyOmjGkivUOFGh28JveyIlVZXlVtNmj9wqTYtENuby4ZgstRJGhE/0hTBPlTQxsmMPTVNY
	+HVdLsS2ADWC0g1nLccW0PA8WSnc2s+xBsqV6biSKLDwc4G2zpAD5CIboxouHpyuSC1Q4TgPWTW
	Ww2YJ83oF/AkhZRz2NwneDBRvL3LjXmBivQMhzQXODSHwfDvlrnxHgDtWtV1c9AnwebbdTG/mQS
	lWwZuJqw==
X-Received: by 2002:a05:701a:8148:20b0:1b5:227:7d1f with SMTP id a92af1059eb24-1b55689eac0mr40645037c88.11.1796287408368;
        Thu, 03 Dec 2026 00:43:28 -0800 (PST)
X-Received: by 2002:a05:701a:8148:20b0:1b5:227:7d1f with SMTP id a92af1059eb24-1b55689eac0mr40645020c88.11.1796287407876;
        Thu, 03 Dec 2026 00:43:27 -0800 (PST)
Received: from [192.168.0.172] ([183.83.136.190])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm98647414c88.1.2026.12.03.00.43.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 00:43:27 -0800 (PST)
Message-ID: <e2c3e93d-0e07-47ed-be0f-d1f932c7be3e@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:13:21 +0530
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
Subject: Re: [PATCH v11 5/5] media: iris: Add BUF_ROIMB_DELTAQP metadata
 buffer for ROI delta QP
To: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, kernel test robot <lkp@intel.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
References: <20261120-enc_roi_enable-v11-0-c00b95ea1b81@oss.qualcomm.com>
 <20261120-enc_roi_enable-v11-5-c00b95ea1b81@oss.qualcomm.com>
Content-Language: en-US
From: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
In-Reply-To: <20261120-enc_roi_enable-v11-5-c00b95ea1b81@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzNCBTYWx0ZWRfXzrqUmS2v9R/a
 aGlm4QnzAPjQn5/gXBkiglRbcxK4rINJLlH3iK1xI+E1hOQlBivq5X3LF4N+usQkagIp2Ttacsq
 1Rrrp/BEg2v/67MwGizZcb9VINU7xyPqJ6k4nQX92Y6h+PdLf6A1aYJzPQKZ+Oe0kLMDlVvPV1s
 /L6TZZWIyl0J3SYr3N1tIEnq0qGSP/aPeqnHPqm7o54QokOu5EyX3LmriygWIyMMWhP+hNSMwTo
 OvGfUjYckH+mganXInXzvJ+gvOB838GZR815x3hZTLRCJRGhj3ChqToUlSOGTVzSwDV9WYfmLV8
 xjaMVlQQVh1W3IoFZC2ybM8oQ3R370FXFn3U8oSZCczY6lVv4y2ibx739e5A5tcAFi9/fuV0Jtz
 NWpIh5GpYojUnUKDrCXkZFXlnbn36SxY7VJVdzoGorbAzB3x8vTGi0EZPi7mITMCX7UV0Mu010r
 Jx/IiL+ZjUkN10h52Fw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzNCBTYWx0ZWRfX2ChTh270Pbkw
 WJO5Pglqtf2CluWkxrW3cPTmaqfhCg4tSufwU44G8e5+dEU8ckKg3H4z7SH8m8ZIvAlD37xeBGS
 vCXBPg46/b03ANV9k1Khu/clHY+uSZE=
X-Proofpoint-ORIG-GUID: H6ASSH_0VBObCHL0OW_1UJtIFjVTkF3w
X-Proofpoint-GUID: H6ASSH_0VBObCHL0OW_1UJtIFjVTkF3w
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b112bb1 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=fjV5My6G2CU5Xc20peYewQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=d8zwdT0a04e4utu9XCoA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030034


On 11/21/2026 5:15 AM, Deepa Guthyappa Madivalara wrote:
> - Introduce BUF_ROIMB_DELTAQP as a new internal buffer type to carry
>    per-macroblock ROI delta QP data to the firmware. This buffer is
>    allocated on demand when the application sets ROI parameters via
>    V4L2_CID_MPEG_VIDEO_ROI_MB_DELTA_QP, and is queued alongside each
>    raw input buffer as an HFI_BUFFER_METADATA packet on HFI_PORT_RAW.
> 
> - The metadata buffer layout follows the firmware-defined metabuf_header
>    and metapayload_header structures. The s8 per-MB delta QP values
>    supplied by userspace are widened to s16 as required by the firmware.
> 
> Reviewed-by: Vishnu Reddy<busanna.reddy@oss.qualcomm.com>
> Signed-off-by: Deepa Guthyappa Madivalara<deepa.madivalara@oss.qualcomm.com>
> ---
>   drivers/media/platform/qcom/iris/iris_buffer.c     | 114 +++++++++++++++++++++
>   drivers/media/platform/qcom/iris/iris_buffer.h     |   4 +
>   drivers/media/platform/qcom/iris/iris_ctrls.c      |  28 +++++
>   drivers/media/platform/qcom/iris/iris_ctrls.h      |   1 +
>   drivers/media/platform/qcom/iris/iris_hfi_gen2.c   |   1 +
>   .../platform/qcom/iris/iris_hfi_gen2_command.c     |  24 +++++
>   .../platform/qcom/iris/iris_hfi_gen2_response.c    |   2 +
>   drivers/media/platform/qcom/iris/iris_vidc.c       |   2 +
>   8 files changed, 176 insertions(+)

Reviewed-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
