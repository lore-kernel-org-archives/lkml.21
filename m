Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493789;
	b=UMLqOEn3DRM8j4seP+P+P1HiRLrrjOm/JTNy1QyCEVRn2FsiLLVGhwKsEyQC9aMTOvw0
	 0LAp6f0+fM9/II/BU2WE/s6ohQpknMb0IulG3thK0+fAx6/OMeukVZKpY/q3pDCXInPVd
	 9Zi5pfOlKu/+qNcNegT+d0SSxEKPtGrIh0oIRZXPic6mmiMWxEfW08NvvMlE+0mpPFiLF
	 UNg1Ppl2bt/XYroECZkzmJ0uZJXzU7OXspTBEO/9kLMs71s9JgIjQ2MC2PqAdEM9KSBd9
	 za9+Efgsjj9g3pKvE69U7iXrWXONmaZlBMPotzeAY9/AAXveYVSw4Yz7HSjh9XbXITw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493789;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0re9NF0LASKap+spScehhgbM81kic+yQIYU8DHmuCB8=;
	b=svjh3WXL0VErPSydBbZnLjK4wEEsrN48e7X04/XPPvoV7f0Mg+HHMtyr4+cMKigCxotP
	 O2adRKX5PfAehBQuxge1TQnT24VkNkDR93diGjJokO7SOyRf1QeQbCjsYJt8AoM9pXSOp
	 fzJMx6SlzH7Y/WWcYvPiD7PNwiTu+YlV1ghQk75JuC/teXpKyaN0BUROxeRBG+5hXSIRf
	 fZVnFN/Lv9gpftr31y9pl/WRs+6LAKNsaqNAWkXQ/AY0OL/OEWJmW6rD42DnNndql4p8Z
	 Ci9gnnH9gA+HcIERKbQ7g7DE0J8NTtSzkipN7BimwA62N7GmE2ErVaHSrY6E9t8zj8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lnmlsXrY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JsbHA2Ml;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0B05606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:49:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0B05606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lnmlsXrY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JsbHA2Ml
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7blnl1417609
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:49:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0re9NF0LASKap+spScehhgbM81kic+yQIYU8DHmuCB8=; b=lnmlsXrYElaebmhO
	4h9ntSpcJ8Mp7ZSD/V8/eVyt66VdW8DWI1WjthW0H75GFb21Vy/td17DlMga21YB
	83e1eoou22eC6LNxXI7YuVczuZQIsn9mmSlNXryTUxVM3zWxNN8Lk7aJYUolxCn5
	jZhU1PHZPQ5nBhQJAIb7Eytgp4+wNWlkVbhMXpCkurgxA+wksiVkLqdaEdicAd+5
	TG8tIBE2Rws5YUYYR7c54PZ3WchBnA+jwcjdSKCF6Mb7qANNoCtWFaTJFyxFX07f
	x6qR8a3R4qjQxOezJwRCpxJIXe80ebJD2deBamf1R2HO7zEOby1n6UE2p6hyKE+G
	xoUGmQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxrgrq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:49:47 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso489479a91.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:49:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797493787; x=1798098587; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0re9NF0LASKap+spScehhgbM81kic+yQIYU8DHmuCB8=;
        b=JsbHA2MlWeaOp5bFZLhhmQEgpgYNK3c4TUUrB/dnDDBew/wI4tDyPt3xiH6Srv9Ze2
         F7spzMt8kGxS7WJMpu8id7b7uG400ubvaqvjlIyLWl83ujUKmdCXFPUQbpPHkHaHy0d1
         zYIqPqGkkMmTE5+stYTnmNo5ujxo1jVHjBqhfRfCvWl1bJSYhYHq6GHKyk5togaoiybR
         QmK2h2Qz17GO1AZcSTnfwH1a6hLtjaiRkEdEazNFseroXiBPVjvR9lDCSbZLFo5JZph6
         MG/c3N+NDeQLu+5pa5i7kA0mVKU1oLI7/A96GcorefkK6MrWpsX4dAJEr5C8TwSpUL6S
         +Q3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493787; x=1798098587;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0re9NF0LASKap+spScehhgbM81kic+yQIYU8DHmuCB8=;
        b=Txu6fMcYYQlpz5zcWwYVRbOWvHiGM8uPc+qSMbfhIMLZnitTd9VGH9IijqJ2cKwnUy
         Lc5XjJm5i12SJtCyAX353WElcQh45tsuA2ILjJeG5N8hwrUb9664A16+lE3L7cPhgZj4
         QOiFB6xxVObx1vCnXD+k+UDz+iUkKwN1ZKuA/oKbIdbeFkd/DBHVmOULZNRzW7s2AMLQ
         VAaiVLYxQmkXFhmmhldsldyYyx8XHQ5/xljJ+n+GHk/j3xZWyxUxgmeu2iqlKj6ziRYH
         k8TN9I1otD29CORKjxolsUJiuXc5V37AePfpsgGTVnFgFSjgZBfOUKcDF6YzEAE7qB9f
         uqcg==
X-Forwarded-Encrypted: i=1; AL+hErFQL1kT7k5y7jLkxzAKlmJDEUEjnXVrhmknJmOZSRJQdG9RNOPPFyJO5IL7dCOy3sVG03IC6ZV6tm/JzXI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmOicQCcwuGGPokTYhF1WHSAAnNtm+NbpV6QPGfx+9Md+VYq5l
	s+K97474MpWZ6V2qg3RVwX8XxOhoqoxPEAf7RHsL9UGITelQ4aGa4rKa4SbK37QZWT0IOJXWcyT
	/r7E1JNKNHfEvEV3fXkd4w0pMIaEOgcvdQ4m2IJapr0grt/eyPGDZoNdt2IV9UducFZc=
X-Gm-Gg: AZFdTZdbioyPnkL/VnuHpaYOXCGfpqN+jJ4pX+z4qKRTaT2B3w+SOSyncUN2zFDJPRc
	PbN9+G3mcNs6uUZ9yBMgpjR55j/0yTSMHflMxdXe4S5LLw59HtrjC1qL+Fvc48bVGBCIa33IRwV
	Wq4fO8TxRRrl+jXNTM7EgquXHzEzdW49J8Z3kUxUxX3/lFVRsA4sl18xdqzzxf/vGNHDOMRfItw
	FUIfuqpbOpE84YQUpYte+vdfz6GKrBvIXi6EzkCyAE8mCCYgUXS7u+fkqRrBwciMOLYlWhjKhTT
	hc6VyNHegKGoWc1e3pNaUq1EmzfcMFnFhdB2o61ZgBjmzmz6LmRNAVF87jyvMwIfAINoOSanZhB
	/J433GZZvo13hTjT94ufLqK9Rzy++0fDHqPKnFAklBW3wB9SkKurjDAgbrDF/r2HtBJuaoMfUpb
	uEk0xMtFBhShDGEYimVPbH6uv+aBIKCWIOcnjL7BBguRRkpV/QU37WSw==
X-Received: by 2002:a17:90b:28c4:b0:3b9:5a5a:89cd with SMTP id 98e67ed59e1d1-3b9701dee27mr793133a91.52.1797493786735;
        Wed, 16 Dec 2026 23:49:46 -0800 (PST)
X-Received: by 2002:a17:90b:28c4:b0:3b9:5a5a:89cd with SMTP id 98e67ed59e1d1-3b9701dee27mr793109a91.52.1797493786263;
        Wed, 16 Dec 2026 23:49:46 -0800 (PST)
Received: from ?IPV6:2405:9800:b661:3f9:b526:2b7c:876d:edc6? ([2405:9800:b661:3f9:b526:2b7c:876d:edc6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9457f8b5esm5375588a91.0.2026.12.16.23.49.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 23:49:45 -0800 (PST)
Message-ID: <025c01b0-7b22-4b85-9ea5-57b2c84f2061@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 08:49:35 +0100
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
Subject: Re: [PATCH v2 4/8] drm/msm/hdmi: Add support for PM OPP table
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-4-844fad3d958d@oss.qualcomm.com>
 <02a962d3-717a-4ad8-90d7-ab4422de9f11@oss.qualcomm.com>
Content-Language: en-US
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
In-Reply-To: <02a962d3-717a-4ad8-90d7-ab4422de9f11@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b23941b cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=5dHLMf0y6Tj-fdnmM_MA:9
 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: p8trww56tc7-lo1gOF0IbZLSfMSa3NDv
X-Proofpoint-GUID: p8trww56tc7-lo1gOF0IbZLSfMSa3NDv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzMCBTYWx0ZWRfX/pxm5zGuZ2CH
 Ppmpcp8O/NCkPD0VyRRjbQFtVlGqTHIaRl10s0LcwtVh4xuZF5SxfDkqOBXPCfbE0UxnR/9DU9z
 KAJpKIs1qx2oF81aZHBCm93RtOkCJ5pj/WUqj+pEji0FH0x+VnGMkWW3OlZiYaE2CVw8DN+4tCh
 ua+DJUNZXtfFXACtgvbGAChC5WNGZCw2TFuKxYsCu6zEakPSa7o4bYqWrGhQyL7IEWyvmGuZdkt
 wnfj6tbUhxNl/+vQWpgzmfAnSvWhT5TFrdIIrYW/+Jnz/j9aSOHAHbrVfcdqpgKbYFX1kIyT8pV
 XNYV5vhuJNTGMJDWv0lGto2UVaUrUPB7lefnOulHPswuvHMlXJAfmU6m13Ac6pf8lRnPKGcKJB7
 V3vG/n0lEt1j0aCFxFSuHqvYyvFWYVRMLxsxrQkr+KxILWul/ffarsa7lQgywGTufqeAjO9BexF
 23/fNcCng+P4pm3a3lg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzMCBTYWx0ZWRfX1A9B7F34qeyB
 kf+VBA0cWrYBJr+1E8dsrLw7YyWsinBldrHS/5cLKXygvt5nxoSJLZjw4jkP4XkkebS6/jmh9GY
 KLwf4U6hN26LembbKbvz6cx6sQfq8R0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170030

On 14/12/2026 14:39, Konrad Dybcio wrote:
>> +	if (hdmi->extp_clk) {
>> +		ret = devm_pm_opp_set_clkname(dev, "extp");
>> +		if (ret)
>> +			goto err_put_bridge;
>> +	}
>> +
>> +	ret = devm_pm_opp_of_add_table(dev);
>> +	if (ret && ret != -ENODEV) {
>> +		dev_err_probe(dev, ret, "invalid OPP table in device tree\n");
> 
> ret =

ack

> 
> [...]
> 
>> @@ -30,9 +31,10 @@ static int msm_hdmi_clk_prepare(struct drm_bridge *bridge)
>>  
>>  	if (hdmi->extp_clk) {
>>  		DBG("pixclock: %lu", hdmi->pixclock);
>> -		ret = clk_set_rate(hdmi->extp_clk, hdmi->pixclock);
>> +
>> +		ret = dev_pm_opp_set_rate(&hdmi->pdev->dev, hdmi->pixclock);
>>  		if (ret)
>> -			DRM_DEV_ERROR(dev->dev, "failed to set extp clk rate: %d\n", ret);
>> +			DRM_DEV_ERROR(dev->dev, "failed to set OPP rate: %d\n", ret);
> 
> If this fails, we shouldn't continue

ack

> 
>>  
>>  		ret = clk_prepare_enable(hdmi->extp_clk);
>>  		if (ret) {
>> @@ -62,8 +64,10 @@ static void msm_hdmi_clk_unprepare(struct drm_bridge *bridge)
>>  	struct hdmi_bridge *hdmi_bridge = to_hdmi_bridge(bridge);
>>  	struct hdmi *hdmi = hdmi_bridge->hdmi;
>>  
>> -	if (hdmi->extp_clk)
>> +	if (hdmi->extp_clk) {
>>  		clk_disable_unprepare(hdmi->extp_clk);
>> +		dev_pm_opp_set_opp(&hdmi->pdev->dev, NULL);
>> +	}
> 
> Can we keep the clock lifetimes bound to the runtime pm state?

Is there even runtime PM for the bridge? The struct hdmi_bridge does not
have runtime PM as it is not a device. Or you suggest to move all clock
handling to hdmi.c and its HDMI TX struct device runtime PM?


Best regards,
Krzysztof
