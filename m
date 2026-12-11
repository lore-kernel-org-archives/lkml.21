Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980003;
	b=w+LuWkd4S9aCPYxuhTYi+0PfQxQ5xzBTRKRdeh3KpFKtZ2yfBpt4iDZB3/sFlJt/Qwf+
	 SPFvYCR+vagZvc9EYSvOxAiGRfkrEfrf+R8GCrkoUvXaKVcNhv4d3YctRm1fW8suNB4m9
	 n70hgnho7YQ1QNh+p8rU1J9zIk65irE8R1a1ipeY9PenKG9Tx7ZVNgrJBgF5DiuTIhj6S
	 8WVm6Op/zj9pYKSC2p1MZbIN1GwkXdg/a2EgkvkW5u7ezzqroWH0PIdeV4kaasEcn9ykB
	 THcsOi3l76c7RMdJLgmXwWD3c3tbH0MFf6EV1nNTWC/k72NXNHFTzrep5QZxE7iW37Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980003;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dwZv+EUlvD1Rr6/rSHFVd2CmMzT+Rv3aNbqY/HkD/M0=;
	b=oInlD982d/elX6czqIehxvP25NzKygYFJTV8BEa2BCPkjvYW3zhkdFy73k/zPh5JmYUF
	 i5Na4pbcC1z4rEd/jBXWlrew97zsH5kjwsKVl1HAqMwtLfhvcjqjEg4/KMJkj9e+t6cDz
	 DuATV7+bcj+cLZLaj2v6AJBfA572ZWY274wixbahXUnTqhsozMgV0JlmL2cojWPipVH6w
	 rb0yAsEVbT6GKQuQ4zrSvgupjxG1NgsHYoQTNdKhLZoKQ64jFlGau9tyW6ewmFSDcfHil
	 4KmjlXQ8zxlN1nSvBzInreI+r6PH1Mr5PEZwff0dKjrMtpYMeH7pAM1e4+a7ZRbKs2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LOQDWwYs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ln34sIRv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BADFA606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:06:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BADFA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LOQDWwYs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ln34sIRv
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p4lm1483769
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:06:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dwZv+EUlvD1Rr6/rSHFVd2CmMzT+Rv3aNbqY/HkD/M0=; b=LOQDWwYsv2uZLtf6
	EDjaO/0K+qltzv/NNCH13R2HXxV+zw62cay1BdeDsAKAYGrmBBfUIEHH0Up5rcIP
	RloUun8TF2yZTYMxwQSKOf3aGh3wXAmw6EyPf9j3Ay3J3I09/DByFkEG00dYRX2y
	/EhH4Ve8Ux58ATwWn8c7ccP5gVC5bleynyahwsXRKy244B+3UgWRXPuLRi6arVfA
	Poq5QEPa4Mkg+lbWKBJd51NWarn8R1DvfBrJgdaO6IE1yGf8ovbyjw+suA4Rm9+K
	BGKCzEVEyZ1C/EAtqZEhAgkxL+T9dRgrcGXEoUsg+d9AM2N29BrkXrAlyhpU7F01
	WAAxiw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukgjff-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:06:41 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5476f5bd009so2663081cf.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:06:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796980001; x=1797584801; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dwZv+EUlvD1Rr6/rSHFVd2CmMzT+Rv3aNbqY/HkD/M0=;
        b=Ln34sIRvfnVgu8SH883vYaX/NiQJZ6FbGockBeIE/dqing7DZc9PAVCm3rrP14WhSF
         JswLzO1QAyPfj1cFKS3fDtHwH7WolWhUwL5s/4nGPvx9kDgO1dC9GKog8VTzOEA1l599
         qcJ4ALBT8clpQM/DZ7rBxOI9R+7v1IfEkTJPkW+cEqoVBowxH5cf3JPnQoNGPCMB0G29
         uXoRDsqSik/DbGvaFMmlPBICF8+W/Ouxo1haFN/DZKiTs+XhxweO7c+VqgP/cl2KwX2w
         PeyatFhlIInlu+8jxqWwQSIbtpFs5hdY9KFoEAUSRjETa0nBTqwRVgs2tqDCOnYvfdqY
         mmXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980001; x=1797584801;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dwZv+EUlvD1Rr6/rSHFVd2CmMzT+Rv3aNbqY/HkD/M0=;
        b=kFgDMXk+8VAFVU7rfhylhElhNwklXfIKWffEzUyBGlQ3iVUWgutw0ZG8EXESt2UBl2
         9Rp8s4bKsCg4wzqRKvCTegvm/GqKlTZbo7wlJhso5nVidhg9qn4M3sxn4VYiCUlbSzEj
         3TWr5BisV2LoBENDjz1xQE/vyV9k2is5kQyj1wiiQ+SsbJgLE/wGMze757/IK0hLKxNc
         tO/tOK0M/6/UxhNlnWYqgNUH3LQqsQyUNOl1/DMEGeQaB7He4c34oPSpiL9fIF3JATaJ
         c6Dfq2SOQATWMNIelUeAqwm9ZhIJuwZXz8ofACMVXaPp78uE5bXP5L4lyJY7Rya46cxX
         qN3Q==
X-Forwarded-Encrypted: i=1; AL+hErGhhRDj8zNQZAuCTAc5yvSSnkqYXs2USUbcbg6VQLfhesSX7xQ4sOk7TKmnSkBTnQDTgKu20POT13pq+do=@vger.kernel.org
X-Gm-Message-State: APuU4Z+IeaWY3uLSBGn/Wo0/7wXtRWoQgrqDWH8wlmPwuhd0e0AtFLCF
	jIrQIe4k23Xmcm74n8w3Jpp16Qcim6VDzwX15nZTlgX8W8eFigLubiv0mKkFGhAM5gzBcnKrvu5
	TbadhoL6LN+pVcmUDvpZFztExUefhjPmDjKDFPewOqOTYuZoAHmwok6w1Cs1zQjYOQhQ=
X-Gm-Gg: AZFdTZdLRd8i554ll7wndOy41XxUtJBIwI9fZXXOnYwEK21k3ZOwhnPApA6f6r6joTa
	P0h/pV0FCYZ7UAXrE3EUv8qW5nqEIRcVICe6KL+6mHxTMgDN0t+dJaeg+OCws+Vajq5ZzdtP/8J
	MmfESQoFV6QbeARBUmbXFSUe35MhYaN2LE/vKCKuHoePPCFBVRSyhC7e8w5UIYiOtQSOQ22kXTC
	Qhzr0hyq0D2FBDs3O0yZy7XE9n694zDUn+aLsoLRzeCnyWoLkx3pLZcx5ktwEcFmokUo7nYFokG
	KwsiNnV8FOOs+T9dlvLJQLZ+AgzNCJW1gZswnddVSaeS4JsMOrgNJi7x3AJTtDT0CSKJBXBhCOe
	pJRiDjRfjcD1qgKzWtV+Amm5X5NdKE18Gm89Q076ID2ya+YLoDqUlBOX8nu6NalZN1Mv0PxQ=
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr6349431cf.1.1796980000852;
        Fri, 11 Dec 2026 01:06:40 -0800 (PST)
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr6349091cf.1.1796980000384;
        Fri, 11 Dec 2026 01:06:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0656aa2sm60254166b.10.2026.12.11.01.06.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:06:39 -0800 (PST)
Message-ID: <c2f412e8-5700-40a8-8434-ac23bf07d085@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:06:37 +0100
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
Subject: Re: [PATCH v2 1/5] usb: typec: ucsi: glink: Handle a restart of the
 remote before the work runs
To: Vladyslav Tymoshchuk <tvlad744@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Sebastian Reichel <sre@kernel.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Joonhoe Kim <26rote@gmail.com>, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261129134442.579-1-tvlad744@gmail.com>
 <20261129134442.579-2-tvlad744@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261129134442.579-2-tvlad744@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: ErYAaB_pBsV1I7FpRO_rJcfzoXB1Wg3V
X-Proofpoint-ORIG-GUID: ErYAaB_pBsV1I7FpRO_rJcfzoXB1Wg3V
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNiBTYWx0ZWRfX/vq1iFCVtlCw
 7dP41jTZj+mF+wmcoMXFAkwC0bLvsz+0MvQqfWt2G4sNQ3qbGrOaNF2GFieVwEltGlWR7L/Ps9G
 IwsdbcnUQpg2Aopl+G8gxHs5VdFmrXSYnMUdXhcOxjv1/X/4TMbGb5vUg3y58kKjUkSN0/FcEZm
 +P8L7Exi32YaJO9hQprO0xDBw9LP2z/35xHfdA7KD0UvIAQClqK1N73St0+JzB2Nr1wAnji+DEL
 57BWm+7GQjWsTaSacNLDb+F9vDG2L7Is1RZjXUetw3mtXH1JzOUVG2SCHsXgjDyxAncoMm7DRf1
 UuOGf7lWq1houN/XyG71c/bt8w16mlOLmksSaHyEDAM9XMQkUohF88GKRppbE9F+a2Bg8hZKDGl
 GTkp23t7ls/7WIjlyolfw6+2IGlSQls6TBR5kWM87Vufr3EtYrsYWs14zfFlU76fR+jhHU62IrB
 /GSBU/jlmnJsW7NuGrQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNiBTYWx0ZWRfXzu+efm1BQSGj
 DyUhOSbGN/2S66r8tQmZifmIiu2wB2/7ooMa1p6FNC3JRD+1GrjE6dHbGAtVtWY+Ptz5ClCH0f5
 82qAkV5rOCXJsad4KcGt0I0RWvdl/Cg=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1bbd21 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=8g8cvIIJr64e1QiM:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=pGLkceISAAAA:8 a=PPf8kqn2ulLSSKh5dDIA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110036

On 11/29/26 2:44 PM, Vladyslav Tymoshchuk wrote:
> When the remote service goes down and comes back up before the register
> work runs, the work finds the service running and UCSI registered, and
> does nothing. The restarted firmware is then never initialized, and no
> longer reports connector changes.
> 
> Remember that the service went down, and register UCSI anew.
> 
> Fixes: 62b5412b1f4a ("usb: typec: ucsi: add PMIC Glink UCSI driver")
> Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
> ---

Sashiko has a number of concerns

Konrad
