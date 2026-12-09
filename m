Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826382;
	b=U9Zo4sooU6OVD6X/Xm0OxLT2M38mzdFk+IpkmqKqdcLN4zKs9LncVLfbMMPmkfrCYkG6
	 zPHcol2fDRmy3/w5lZZ4YxG4r6sFbfR3lgH08DS4b0qMVGIyUaw7CQY+pqsktYXW3aHuE
	 aN9hEnxAQHEOmLvsSSk3EQUZ+x/ZtSgYOA3/0sFXjpKvLmAMjnGOzys8l8T1AugxsJOSc
	 74xOjySrChnPHXfxQmx684OADvVbIIRlkEVTX++z4mDDASMwHR05la1yUo48isftshi1j
	 zMKCUssZaU2Ji3aOcArLz9OeQsHtun45WMTACnZSUxltsBFROEMmnLwa/Gi8K1hiWCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826382;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uGdpJT6TgyakeUe+oO1ydTJdjSxC7h1o8uqf0umN4es=;
	b=tmqu28N5CUOwta0EnFGM4pGEwZdYcoZgDPUq+rFqSrPlU0IjRXb8fMkqjczIP0MBICEO
	 G5I7c5ogUrO6Q0AirSmFUr4pufaUu9oks5iwbYdGPjee1YmMUnC//fWRm8kpSTZ30C4cE
	 C7OIOK5i5UoENHkExxTMnNuLCYbFt7JorNuib29x1KRpBIi1AEVxRRjn6oSC4QRv7APEB
	 QwxmsleOqVE0qlvz2Fns7T8DqdGN8WWghKh0044hf6yIeVrOvBxvggwK9OPmpNc2qYV9A
	 jGA9lVXN4Hd579a9e5CQx45Sh7Z3niseWOTMJggnKObB8h56eu1VSpTRM0OkDtiAcJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gf8v9YKz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IZvHVgCR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2797606A330
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:26:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2797606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gf8v9YKz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IZvHVgCR
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASkaJ2234393
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 14:26:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uGdpJT6TgyakeUe+oO1ydTJdjSxC7h1o8uqf0umN4es=; b=gf8v9YKzgOkN1cYq
	Up6y5ApNPXKYNaYfAiBUb5GnbzCbdnoAVB2/+5b0Jc7m+KHAQLMlpXc4qcAVXAb4
	waz/Gnao0wF90J4Gy7w4b2k0FyNf4ImbUKORrL3Au4NK3IQ/XqIq/7vOO21pJTnq
	HlIcAjWaYJILdnQ+Q93u2/FOgGwR2Y0kEifwATeC+U0UU9CZqrE88gt0aw+42+28
	Jn3o9SNT7Deld4R4PS1ADTPYV1S15jOMdOSazWSqcuS1Ozaki8PJm3Za4h3LxYzC
	UPDYUjYnPrNf9nEokwlZFhCt6PAkzzYTwcFs5gx2URD3PHYMw2wEKCaQs070wsK5
	8pUhsQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtcjr95-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 14:26:20 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f04580de55so6263325ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:26:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796826380; x=1797431180; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uGdpJT6TgyakeUe+oO1ydTJdjSxC7h1o8uqf0umN4es=;
        b=IZvHVgCRuzaZ8jJniBB5L8xO10sYLFMFLkDSTBcpNJIv2WF4IVviUVZzdG8Y3MxT87
         JjodZehv1Yniny56sZjgXxiaPDhn9+86s97EAwL1+k64U/fUuP7iHsCI2GFOKxkcD8rA
         AGYD0Z7TozuDwjiChATL+NPlFfKhegGPmtO+LsLjCuzOLPlk1jP/tPjDlUQXbakWNMPT
         U66Txuw5rhqMGAiP7gWMD9M6a6DeDjehdsePJMT1DroCaitjZzAhBdC2sQXbC2BAaM2G
         DWBDSsXQjNKDyVOs/04v3ISwbMGgK/FF4nOK2z8OcaPReDz5CxIt+IgjdndXxNsA2/x3
         t5hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826380; x=1797431180;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uGdpJT6TgyakeUe+oO1ydTJdjSxC7h1o8uqf0umN4es=;
        b=lgXnuBrxaR0ST5N0z/9sZDP6OmwGELjtUpsjO9DwkFFoU7z7vktRp/mMOxcRosr8zE
         m2AQqXpILMMFFMhHYMtX9QyZspsKV7N0/UOb1WS6gYIvpWn2ckiScCw3jbgND2NAaPsM
         L21aNu/YavwkgOPqSYp/wXcJhpHo/EFNbOHISFgclSHa2bHIo4xzMzXDOBO51E0pfJQ8
         t+z5glkVKoy4KEdOW4+136vbdBlqcMpvrAIqpAiYrwK/qiJlzR8qM8bbX6Qc0cuZeuaR
         7zipzzCTj8CFEcdRRMvQ6S5fA8xEHiF1boUc+3Wr/zxNDcs7aBfjJTw8H0TLMUUk211D
         PWgA==
X-Forwarded-Encrypted: i=1; AL+hErG+r6vLPi+ACxYdgAlYC6WKe+BFrAlbMu2UDONtQUqhmxKrjlhCFikHwCSTmb6yMkj9G9wb50n19JzG4Uo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtyiiKqGJOlVf/NUVW63Trnxcv/TNkLE47xF6btyLFKG1PPw/L
	KoVEqwxoTXc1w5SJ5kKDq6EcNd1HspYtEJJJ3vuHh4PeSLKg5Qjby6vNDA8CmPWaBCX1UvdthUE
	yJxZ9x+Z2pVSll3vFUwMZA17ieR1EjHi6BSeOxXSyD130dTbeFpXK/AEezaggRYYEb/M=
X-Gm-Gg: AZFdTZdqp6EK5xYP2wgb+No2jNIR6IG2Lcm3602NuGz4fV9NxL9OIVHY6AA8M7rQ+IM
	YISdg97qrl0X5z4thlcVrh5j/UOBrFPXLU239YXbQf3VwNkdzQZ1mn+q76xBvlU4Sd+0E6whqXp
	03dwjLXLZZATnIjgh+WF3xZqHGmwAVv39miIeamC/zobAdIFz5UPoti4EcauPy/4ZXdZ1kPCRdN
	uslvLn0iNVmd1YDFqNk3kcyonOXoaD0k4LP5rG+cM9BvwzjwGAokY8SAQpZh3i+udNk3itng+jJ
	VPgI+h4sMxioVYETvxyCCzOv0BW7xnO5YAlKnwdAoeA0eDZfzp6aEf6PUNJ7tWWBdB39r5zo9ic
	2EaL3PCQH/RPNTwmbLPmXzjPqmUGtf6coBEXN+UwhEiuVmt943Qx92yvQ7kHlWTWj0cuaDj5tiB
	2jJ4xL
X-Received: by 2002:a17:903:4590:b0:2ed:3057:4f79 with SMTP id d9443c01a7336-2f42c55eb59mr28632025ad.20.1796826379739;
        Wed, 09 Dec 2026 06:26:19 -0800 (PST)
X-Received: by 2002:a17:903:4590:b0:2ed:3057:4f79 with SMTP id d9443c01a7336-2f42c55eb59mr28631655ad.20.1796826379164;
        Wed, 09 Dec 2026 06:26:19 -0800 (PST)
Received: from [10.217.218.134] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f9584sm17348105ad.62.2026.12.09.06.26.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:26:18 -0800 (PST)
Message-ID: <29afe56a-8887-4f17-92e1-9c86529141aa@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 19:56:14 +0530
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
Subject: Re: [PATCH v5 03/11] usb: dwc3: qcom: Keep wakeup IRQ enable/disable
 balanced on failed resume
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Thinh.Nguyen@synopsys.com, linux-usb@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, krishna.kurapati@oss.qualcomm.com,
        peter.chen@oss.qualcomm.com, krzysztof.kozlowski@oss.qualcomm.com
References: <20261123104727.1539149-1-faisal.hassan@oss.qualcomm.com>
 <20261123104727.1539149-4-faisal.hassan@oss.qualcomm.com>
 <2026120322-refreeze-shortness-edf5@gregkh>
Content-Language: en-US
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
In-Reply-To: <2026120322-refreeze-shortness-edf5@gregkh>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: SHfLqBWiM2Bb1qdjby6wSAqaqac5xzi2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfXx+xey4zM/4L9
 fiGDU6GKqh/c4sRSXFSkdF4MihOEQCco4DPict844dMVCqV6vEbhNYPcYNGVUL1m3OkmixhVx8d
 SATwrNJViOTENQhIjOq0vkVupoLcU7Q=
X-Proofpoint-GUID: SHfLqBWiM2Bb1qdjby6wSAqaqac5xzi2
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b19650c cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=1U5MBqgrOuqY4A2h5xsA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX0j0WPPC68fNw
 wB85QwbW4jW6O8s0bGZeswygB9bXwxQKhTPxyVcSFhdAN76BBhLRsaEJ7ooYJINs3R+lBfoVMRL
 bgfVZox5T4GvldNy2ktNTcRjMb+4C4pf7MwTFmnDJrIqg2Ow1ZXk3NsvOk8Sa/6mH/KNAVsPtuO
 hFqHQ7wQxvXVCKamNBlp49VmArZBquLNgktEL58FggMPrrccmFFSJioEXMLTzS7u3uudcWftXvN
 mFzTj805oe0Hh72caHYFQoxtQiuM3YUm3k57bkrGLKNgkyE95K35IrvgnBkPTWrnUvEZYEeyHJo
 lAgTBw87a93RYCTlfZvJalb3axonqyw2EUCYeQMTA1NxE0AIF2JMRkPLKu5TSrJrBSAnn7WoqZz
 oEjj/TtmJSRBZwz1dIYGdGJIOCXxwgDgQ4TAfqGxbrKd59VnaOxmIgh4XctdALp2g5Z9O1BBErm
 U91EYUov+jU4Nvsr64g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090054

On 04-12-2026 02:46 am, Greg KH wrote:
> On Mon, Nov 23, 2026 at 04:17:18PM +0530, Faisal Hassan wrote:
>> dwc3_qcom_resume() disables the wakeup interrupts before enabling the
>> clocks. If clk_bulk_prepare_enable() fails, it returns with them
>> disabled. The next suspend returns early on is_suspended without
>> re-enabling them, and the next resume disables them again, so every
>> failed resume leaves the disable depth one level deeper and host-mode
>> wakeup is lost for good.
>>
>> Re-enabling them on the error path is not safe either: the
>> level-triggered ss_phy interrupt can stay asserted, and the handler
>> can't make progress while the controller is not resumed, so it would
>> fire continuously.
>>
>> Track whether the wakeup interrupts are armed and make enabling and
>> disabling them idempotent. A failed resume now leaves them disarmed and
>> balanced, and the next suspend arms them again.
>>
>> Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
>> Reviewed-by: Peter Chen <peter.chen@oss.qualcomm.com>
>> Reviewed-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
>> ---
>>   drivers/usb/dwc3/dwc3-qcom.c | 16 ++++++++++++++++
>>   1 file changed, 16 insertions(+)
> 
> This series fails to apply here on my usb-testing branch.  Can you
> rebase and resend after collecting the reviewed-by comments as well?
> 
> thanks,
> 
> greg k-h

Hi Greg,

Thanks for letting me know. I have rebased the series on usb-testing and
resent it as v6, with the Reviewed-by tags collected:

  
https://lore.kernel.org/all/20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com/

Thanks,
Faisal
