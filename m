Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796303785;
	b=4PHkIXSpydC66bdN9ou2vbqcXu0V1ceozcO2UpZJp1UCh97S91qbkinva4cRk8oKdNNO
	 OMW2AApM8WoXumUAPIAcYcx1w4zBh7BiScVeaX9dfODrqRmo6BRCjFRj9nf0lF9y7Jjs8
	 1KGBas1FpftzgeOhYcXGSWf3NNY6e2RNLU8oOkBGotypMjnTRGtPUW9K8tGEDg9LqgwBZ
	 X7malXR0YZsFYmaE+38AGvt4DGnlouhCPDKgS7JGkzuw0jb5pBWoI7Es28yGtD59qD/2U
	 Rh3beLW40fEAzMWyKP4NPFk79lanLTo86NT6lo/hZVVevxNIBe4X5B/Oai4ltlm7r9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796303785;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hKmGLSEnAdLieSrru02m1IwAmCybXWRDG8/RP5ADC2E=;
	b=At42FCm/GD0FQf4KFYDfxtR+iWjxxflQKWvVg4gPeFWb0ZFslqlRzZoZ9UDVmajZapp6
	 MIM7nA+mLqH3HX6nC+q5mmjMpOjC89r2+riKgM5+wVI1nuvI0RVKFCiYwg0qk2am9BsKx
	 QUxyJ96msEowyxnoJnVx5CmkJGIPF34uRgLV3WshhyNtJI1Lcpz3NAjZbS1a7bU3pNo3L
	 ieczExqAZqut8HjpT4LnQyWLBXStZNzKAXVtzpkH4sbnN8CgQ3eP3zWzTFS1kvpIUSkCX
	 8n5ZrIrqMj63ZUI15UOF5upYsAAarHgibVlBMCQifxbagOBznapk7k5XjOcwVjBbHmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bz9anAfg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZPc3V5PU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09635606A338
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09635606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bz9anAfg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZPc3V5PU
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGDAn2283130
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 13:16:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hKmGLSEnAdLieSrru02m1IwAmCybXWRDG8/RP5ADC2E=; b=Bz9anAfgS+acOpyQ
	dJ+33PwteaXXNEL7koH2RskLP0bZEMzD1xW6X5n32+KVctuYM2iYcWx80Qw2dwVP
	VB3PDZ3hHQyhqUZfz0k8xHdgjSjGbWGneRiW9uYd1moE1H/bNZt4LUV9qSsFWKya
	0zCWt69jJpnPolCHwCq/ubUAb0c+j1y8kXLil9YCHMfViM7Cm+ojEX+CJXL7OJNU
	gbigI99AeXJzHnsHwiN7G+PPqYzjWh9p6foJgeh/PBV33+eYIBnq4+tI8d6MDby7
	HSOcQX49C+zduaEnPuR3c4cgxgdjH5SQodCzcKPFnGBwOTyO4i+GLacLGfqtn5AD
	Z+fR5w==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f29kvr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 13:16:24 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2d1f86515so608129137.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:16:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796303783; x=1796908583; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hKmGLSEnAdLieSrru02m1IwAmCybXWRDG8/RP5ADC2E=;
        b=ZPc3V5PUQxb/EMzt6WtW5JVK4EwyQfluStBfRJi9cDKP7Hu6DJyA1Zkw4uQpJX6TWO
         +Rwb5g/h1EKaEXJqLpOYuXgiNdTZ9a+UAh5tTpbxN0T1HIK9Aw02lnzUEon/p5AqXhpB
         D8+ISdXHwy2H8oJ+tT7yezS1qgZbNsGN//oBVpPhxS9wV57CexIJyQA0MO8dmkEBHqBK
         2gl9GsvJKwqEoyATRLge5J/veVJohLIhuptSnP3K7iqx/RsDOQkoEwYDV3K88wxfY3XR
         +EOBO8ebT6e4WtHSM62KEEueBI9VBktL6y1on6hEdiQUZhBlVmiUNUMelevLXCbQA9YK
         Ug+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796303783; x=1796908583;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hKmGLSEnAdLieSrru02m1IwAmCybXWRDG8/RP5ADC2E=;
        b=Mv5NZZpQr3bFbwh+2vTFFwl2IM/6cakrIN+eKL56aBrf2yVZ7px/A4MHqImD4ePEwc
         gfCTy+me64JOKlPMJR25hCBG1pR2+Ut5AJFf+wogOy9yIl4WlADh3deTLf3HLaqFnXGq
         WTHe/sf3trSSRcywZ4k0iuyt+l+61vDWcn2LxJh1FJd+OV9tv61vFtuiZmrT6ngIhQBT
         +hNde9PlnJCmlkMMXmxtojimzWMceA9jW1jAhunaytHrkYvN8ukspBrscY6y7DTisVUa
         0NRMfdoSzWtps+LWZ6Ck4fGpl3fSV1koYpozELT6bdKnoxwjRMabHHVnKiMgwHrMkZNs
         Iktg==
X-Forwarded-Encrypted: i=1; AL+hErF/9qLJLK3myDvWAwHbXKmghCTPnuFOP8oQwkCcHHc2gu5qfanJ6B7TGIjycnFbs8bby0cenE/LfJbR0bc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/eAQQQAzdPU/sezwPMzjmVe0/0lePLIGfhUX3KWcaGNeJtXSmj
	NQ/7exBTdNViKEVlEjVOpeivFptPW5Vfr97Ni3Qbm+MJZ/f1eSXPcTEVKq904A+eGQTfheIW6ln
	b+4fTy5VEhviYIYfJiXLSl7D4UWdrKpuqQDqNgrVhJ4SXhTz+L2cEQ5b8CsnADIoeMZY=
X-Gm-Gg: AZFdTZd+XNkikfP1ynAvj5GAThUZAWQkHS/ABLr5gTxTTqoNIRK0rnIUutpBbINLTPe
	R1U/Qy2vTWw8ogYVCjKs2V3uzKvWzK9Z9PUzpVU5nwduFWWyQ6aRfs+UiFwF72NyybSXxvFCJ19
	F6yOH5CQEIjbNJWHKzPj5Uv+kRDWbR59iSMeURuBR1P6sg0d5OpSuQq1ZLVYRUjFPEyCeQ64Dj6
	JjQWtX4wh7FpUnDbZ1CGUiBcLnXQaruprZLwOW4SHnNHafVv7BZVZwX8rOlUjJWukAeqgI7h3z7
	D/97pveTjXPN6Zs3XEj3cfqj83DIVwY2HigpUhItgJp6hbXd0evYxI+plTfPIKJvCN/KCFrMy96
	IDG9JmEzyxS+H6U10R9t4OhIQg6Q7S/TPVRVkyr+fXbFgvZySVeJnUk9xMu8eo1gDYpoeEA==
X-Received: by 2002:a05:6122:1803:b0:5ec:b681:f4ca with SMTP id 71dfb90a1353d-5f00f7cb121mr1252227e0c.4.1796303783260;
        Thu, 03 Dec 2026 05:16:23 -0800 (PST)
X-Received: by 2002:a05:6122:1803:b0:5ec:b681:f4ca with SMTP id 71dfb90a1353d-5f00f7cb121mr1252149e0c.4.1796303782750;
        Thu, 03 Dec 2026 05:16:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afdee82sm1313477566b.66.2026.12.03.05.16.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:16:22 -0800 (PST)
Message-ID: <96f0a4eb-8f58-4f85-a526-2057dacda8d1@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:16:18 +0100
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
Subject: Re: [PATCH v3 3/3] arm64: dts: qcom: sdm845-google: Require modem
 socinfo
To: david@ixit.cz, Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Miro Mraz <mraz.miro@seznam.cz>
Cc: Richard Acayan <mailingradian@gmail.com>, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261116-modemsmem-v3-0-24ebc7ed6eb9@ixit.cz>
 <20261116-modemsmem-v3-3-24ebc7ed6eb9@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261116-modemsmem-v3-3-24ebc7ed6eb9@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MiBTYWx0ZWRfXxhBjWfbuaeh8
 cj+cDfp6GMB0cQ4uozHnj4T7c9FecHR54XXcH7y0+M0pznoVgDuq5GeyppXem58WXs8UhvTY/Dv
 0n/LDZ4i4mT1KiXzgYr297/WgOd6+lAKS9DIdVnUOswfsZqnkmhFREcsz38ICs8sS5vgVhGJVYn
 ym9FfZGcVk0rW88CzR+a5nxhyWyw41MqNVesxw4zQUxrcpliZ8SEsp4HmdYcq+frUmBCW9AhgcG
 0M5UeUk4rT19O1TslG7/xdK2x/KKQRsLsdKwtv3DbMXdMzrajYacKmtJSaaeCE5LebTPh6RKSyf
 NgJ9zF9BEv/tivFFdqbdlfdqx2Ax8EP4wSTrd+4ArSk5JUQFCpoFjRnxrEkaU6P9i4JEfVJwUQ5
 7/lt9bztJbOn8aACfu48znB7rZrak4aavAYH5ERzqQG79O5l4ZJ+JmLhHCQscGofsFkyeRgfFy+
 ENs/q6oXTO7XVaoumUg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MiBTYWx0ZWRfX64NfmycElBth
 VFoohpPnnGpjs/oA7fvRF1oMg/trvqBBeFAGUTVKxu+Kh8qF4REqZcKSJC/Hrvg5lp5zBZavgF9
 s5zm1K66P4cPckeTVpmFKZwoF+/ej84=
X-Proofpoint-ORIG-GUID: mlLDOuDnWUlL24PlWFQB2NKXoM3VhWnM
X-Proofpoint-GUID: mlLDOuDnWUlL24PlWFQB2NKXoM3VhWnM
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b116ba8 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=5gv8d9sLQrmAMvluubcA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030052

On 11/16/26 4:50 PM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The modem firmware on the Google Pixel 3 and Pixel 3 XL reads the SoC
> platform information from the first vendor-reserved SMEM item before
> booting. Add the google,require-socinfo property to the MSS remoteproc
> node so the MSS driver publishes it.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
