Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997959;
	b=tV31nt5qbRk/Q6rc5wbunfgxbi56eckuBW8xx54MvFB/18Q0CLm7TUN3CIaa1vGv+ca+
	 lR8pckSWffTwv9y8GjzbWtuJVb8zifLaToF3BrU5beWMvKWn9aTOzSB2CPe5ohz16wMpr
	 ZuCLPMo/sLzXsy8/9SaH/JFCTTYuOphgs8pQvz1QPCixsQ7qUEAC2KCbwGce0lUASAVky
	 646dhYFnF7eSO2Wr1tBeVLZQJmTwR/UaeIPRw+aXWFkZeVhd024ko1dveLG3eRTI1ZtvR
	 piOm5ox4ma0q/0vjfN4rlobV83KBn5TQE53bUKb3RJndY9XA2HYXGCnpYGi95HQvNMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997959;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cwLqvb1BhK2D1BjMPdpt6wgIa6lsaMyDieoWGxM7dec=;
	b=TDNZzRJgx4NGeFWVyuXKxMPZ8wVmnfnsc7RuLBPduvmY7/g76T9Tt581uX5/hh0VYtjY
	 LFyz/XqiTSEDZaORC0udvzT+oQ19AOYHUs14Kc2jutZGLh2iydOneWS0viIfzTdqKKMaV
	 qrYki7FJkShIwUcZZpchVBngeAHXyDdicxounSEkWjwsJ7hg+S502BFZYGLQ4a2kiXXT1
	 bHkEjJHIw/111Gx75gQIT4aakgl4+/WJbrJU1j/Der6yG4d/bVWYU8djUAj71JF2pKcWs
	 TK/l4HdqD9MFoexVWuiuFyFaP9Ugml43WsmonEKAJU0Ip9OsaaUuKSgMfnpYbh/0mHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BiPNpW1y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bVSO+xng;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FCF6606A693
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:05:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FCF6606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BiPNpW1y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bVSO+xng
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pGrD2380588
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:05:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cwLqvb1BhK2D1BjMPdpt6wgIa6lsaMyDieoWGxM7dec=; b=BiPNpW1y89dMGND1
	gU8v/aPDAh4r8ae5zWoB0+8Dc/bvC+nEld1x+I2/cleVv7ksNm5KpZeQ2bdxjE2Z
	l25RgVJ25ZIjvv5qXMO2oTttJ3IQF1S1vj9CT0qADTlSnLEO2q/kEc/c8LCc3198
	P+dbqYmMHvcWDR6pbTOOkxLLgl7ceQBtRkecMcHqCbefyiYa3CdnrV58C0d7hNjh
	boiUXiF5AmKKiSIo2pPG1zVycpMB6EpqYtQRLnN3ybscQCvG1rGTxHUe6y5WZ4zw
	wf48apiN2x6VVtuFh6CpL2O9OIxPyQmLrlAzEQBuCZmoIY+dqHHEU2eLqwP0MzZd
	l+MZnA==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fbansr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:05:58 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f0282786c5so59370e0c.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:05:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796997958; x=1797602758; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cwLqvb1BhK2D1BjMPdpt6wgIa6lsaMyDieoWGxM7dec=;
        b=bVSO+xnghMKNnWXLlhDfsbvKJG+lBEC9eHXyepoqNw3ueVKFEMJQ7/dk08lU6fGHEf
         ioO8FkIV/WVFZ8NIJaOQXjxyNoTIaH3lCrmbcAaODIjVLjHC3BtumvDjlMi1P+daWbQ5
         8VqWJnyIDVGbIqcfECm9XVeMPJMSFaJ9lcLeMYg/343nwy7XbFUeMLNwSRdBwwe831iL
         iCN65nNPOtAkrP5L+N9os5/C9rzWgdgi+Ezg2Po+9QIUIDCoHN0LrU/ThZOKPI9QbYZ8
         a7mCltwdCuUCeLgqTnVDqsDjJM2A11L5DTFC/SMBdVbaC3Hd9MnC/W9wflONUxIrx93N
         kCpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997958; x=1797602758;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cwLqvb1BhK2D1BjMPdpt6wgIa6lsaMyDieoWGxM7dec=;
        b=jGL16xtw9iaXWfyCZkcVLhYDBXf5wcavmzzg+3A7adT3H30SxSievdU9sor4rJkWZY
         S9oAAyRqt0N5s2teHCtbAIYkAwQZZ7p+kIHzGLlwtlPnzkQi0+4xA0QXgGb6Aiqvxs9X
         A2mJWIO7Q+6QvJXqJ1AkZfWpXwda7kqSUEBEzAaXCSK60SwRV9PiTqJiCSQxRwFIpumU
         b4lS13iUoHwZbzeTHXkmXhTQOTt6S7NdvwY4tEn5bzRZ/qxEY9ECR2v9Vp4QzpJ2o4sw
         dDwj1jqeJ94sMSc6D19a/tJxz3rVeCdBMM0WWQCDWvO6RmqWXc01mKC0Xr1FezdoXZMV
         /WfQ==
X-Forwarded-Encrypted: i=1; AL+hErEMv9baCnYltsLdCwvht2WS22PaSJRDJgNlTXmWuSfEXfIspiaZtcLB8fnbX6i6/alKR2/vxxllmmuL9ho=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSDBq1mMAjq4JwF4xe/dN1Q1qPqDIWH4GKxryECcfRljEhvaZI
	7a86bcXeDZIVZp1xRj5wz1yqv46nhC1fyWfkw9P5T/PEJllGkczmEDFCupxJng+GvI1v1l7wnPl
	+9JC5uXoErQ1/TRTPUp7WbHpDOfj8UqCxWu8wmgfA9PAnP0bUM79Po3FOmADB6sP3/Fc=
X-Gm-Gg: AZFdTZdeAJW9GAUID2DLXUvs2QqrfQdGtAK7Hc9xo80VYsQdGlELEBu1n3poBFPf9HK
	K8/wnnxRAbSCFMO7/Mj1IUskT/v7C0l0+lCOlf4EvkImmtqzYDuECprBX9zYmIFIn4gmrUqwiSx
	zROt9JQNsj9xa57UUOpl2edKxmcJxbdvre3z84iFPiVskT2yxLpjSoV0npR9nl3iGZ7zwdeo/Cp
	fYq3nIFSVNNH8GIutCl8xjBNK8yavlpvotp5WvQJPJ+hXviapSQmhWxP0GrdMHXMk2Ti9F1N2a9
	+rwx6vsG94bKt0mDigbKhbV4joSjNqejyLFBif223hcvomkrD38flvlMojDWzGu23u53XAocXcn
	mtE7vCFXW3m/FGrUG5sS+2lY3gEQJUPV83fpKWo5uS8/VxcpyyJzN7e+1/i+mVjGIx+XxpcM=
X-Received: by 2002:ac5:c011:0:10b0:5f0:3528:df2 with SMTP id 71dfb90a1353d-5f06c0c949cmr760284e0c.5.1796997957655;
        Fri, 11 Dec 2026 06:05:57 -0800 (PST)
X-Received: by 2002:ac5:c011:0:10b0:5f0:3528:df2 with SMTP id 71dfb90a1353d-5f06c0c949cmr760231e0c.5.1796997957167;
        Fri, 11 Dec 2026 06:05:57 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d09509d0sm83371066b.22.2026.12.11.06.05.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:05:56 -0800 (PST)
Message-ID: <e0c66fee-addb-417a-a2fc-7246d161ea26@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:05:53 +0100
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
Subject: Re: [PATCH v2 07/10] arm64: dts: qcom: sm8250-lg-timelm: enable
 SW43103 panel
To: Abdur Rofik <rofikcoga@gmail.com>, linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org, phone-devel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, linux-input@vger.kernel.org,
        linux-kernel@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dmitry Torokhov <dmitry.torokhov@gmail.com>,
        Ivon Argel <ivonargel13@gmail.com>
References: <20261118120714.31505-1-rofikcoga@gmail.com>
 <20261118120714.31505-8-rofikcoga@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261118120714.31505-8-rofikcoga@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX4mxg1f7fl6mm
 4oZ/aUHE3XVDZNi8yqMRbV6Gd40vE/r7gYazxeiYR2rjbLFJoF9MIZBffkNH3+bxUk5bmi8LJb4
 9IN9NL1mYCbCohg84nX2CQ15MsGdEec=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX2vYVQjjN3Mkd
 SaA0h1VrEjse0FMjmLyLvO6GWRBBTYGYZHLbEM2mKuFMM56+9glQ9P3rJ1/4QbkGQUw4wtJcRVn
 8xAT60bGSI2dpdPBOIfInO/QhrRpsV3M7zhRXgrwi0aUkXdBZFFIstBMspnm2CdV4eBIcRkp4I7
 wIa33HPKGBClTWaNz6av3f2dUTvfo3AuqM8d3OxQ8zI71BmtIhm1FjpMgoz2kXTzMTNjr4e+eUa
 9hkdZDgiMXcX3/tkM3OAYDXl/2FDNEk/n3G24mLf4xWA5QB7wDRJYLTehPkVZy4FHG8ve35OvR3
 emLMogNI8lRNd0iUNKMMXYw1jLYZmN6Nl7eOLdEEvxuKdaaw8j40olmhGOz2rbwb2IV2QTTsvoz
 Hi2PyZWddfxb0n7RyvsULgIUyG/3v+J8ofH3pkdS5Z1Hm/inbPRCGB8A5rLoQRnYKXL+LKqEtPT
 scVnFnackoA44nPsouA==
X-Proofpoint-ORIG-GUID: 5MW1rhYgrGFfn1ZXq5TplSD6EVqAo0nP
X-Proofpoint-GUID: 5MW1rhYgrGFfn1ZXq5TplSD6EVqAo0nP
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1c0346 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=WFEntY7N4bXrkElhsh4A:9 a=QEXdDO2ut3YA:10
 a=3e4dQu4VzkYA:10 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056

On 11/18/26 1:07 PM, Abdur Rofik wrote:
> Enable MDSS, DSI0, and its PHY. Attach the SW43103 panel with its power
> rails, enable and reset GPIOs, and four-lane DSI link.
> 
> Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
