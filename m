Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796955497;
	b=32bfxcS8RGdmyk/Bp4Cb0Bd/4/AlBUS0e9FXj0UHsuu9WtW7s43Xy62S+P2N9wqKal25
	 5OIzamj716FfxFay3PmWpLb87JNGhPHgxW0q9u9KwNdXBBQ7WG4XJ5a96+jwchY9GCETO
	 pHGfQTeOiiQuK6b7FUzlaitdPPmtDTKtRqB0ITtqPs2zaI4QAeyYi0e53JzjcMLLAs39R
	 uuLmkGi2r714xQ+iMlkCTMN11qvQN3IhkutVBtrNjIpW5lvMsuSb1iUQn0yMvuhl+yJyr
	 AMCmRTQsFgE7cpUawuiWGNJpv0MZCxluTBFOaMs3LHVu+OJjj0tAiXU0t+JsAbZnqKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796955497;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0ci6sjgxKCZiF3P4qWIm7QqJXKp/2dQoBOvkyxuZ55A=;
	b=VDEz+VtPWMRYrRIQyrSPvsrb5vwbzR7Y5pBVw2odnYC8rHTP+OteJQTMJkGdPsx/YdoQ
	 Jwj6oxyayIuB9Flq0riG02VkQPL1Q3GtlhXj5jEKogVHgvnSIEK1sfYUeH5uyv/m0NbWn
	 IAOHbS2dN/oM1f3kVtRvD3rFrgJ78T7GTNsnyhoHVTyc9c20i2NDNAC0n+wvzwR4d8xDb
	 l+vDOVoTVe3fikG9jCSQAxQ8lNWtajQ92bF/96fkjK7kjqo2SLSGTtJp7onavU0j8sa/s
	 z6YzyrrZfRXM9gEWDQkjIUSHWLmyc4XHSI6GxhDsUh7qDrNyDHOBJOn3lic0RcWi+0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LG101U46;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CJOCNwyw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57EBE606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:18:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57EBE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LG101U46;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CJOCNwyw
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAKtTHp1376164
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:18:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0ci6sjgxKCZiF3P4qWIm7QqJXKp/2dQoBOvkyxuZ55A=; b=LG101U46HVGbc0Y7
	YolTuWs3Qpcup1G9nxKV3sXL01uQwBJ4wxOtv0GhpXoSn9rvum5UE/r9VDWLmmsV
	HkJczpNf/OvdXxPQZE9oXmXEY/mOCq6Mg4PxcR7447+HvxgrlCPHmbN4gwcsy++E
	lT1dIwpEnrNiCxvGcGl9i6bJsNkreoeVyH8Orlu3w5CPIrO91HG6Hj7hYgAxk+tX
	gSeDsDF73KgWF/atWQdcZEqtsFIVQkMJmOxnkL3oxeiLfVyQ3yjRHGl/AflzdFrU
	kbUIBI+4Duy9nyZvt5mduAUI44cO/kcrNCrm/JwccjU72m2hE1mJRDnCMdn3jItK
	VUXuow==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw0x6w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:18:16 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so401953a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:18:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796955495; x=1797560295; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0ci6sjgxKCZiF3P4qWIm7QqJXKp/2dQoBOvkyxuZ55A=;
        b=CJOCNwywE3Jn5dXQJz66s9CekKwkTcs+Jvx53nnCcbGbKCJFUQVh8Xqeth48jCBcXP
         yY0WsdOULmusBMNA2RgFpTUK7rieMTI5BzAScKuuNJYXAC6PhlXq3K8hNlE2ZJoCnMrh
         V+gIPx7MRRY4Fmy6FfuT0A7cmxSoDkZS1MUr8epOOSMTPD2GJZv28QZO8M/a38alQ5Eq
         nUee+jzvollZts8cpkbTUMsLwjHLZ3hyjISGuScw6AihJYv5KI+zdGSHcHBpNirIiHJO
         eC1tOQmoa7NHYEXQvOj+5jbavHe7aqlbPcfP24fbFqojyD+Juwi8y6W/1AX9KlAcUnrG
         ElIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796955495; x=1797560295;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0ci6sjgxKCZiF3P4qWIm7QqJXKp/2dQoBOvkyxuZ55A=;
        b=R5zxHShJf8C8GQ7k9Gng3thUi0hvFHVxvbFVR+qnOweY/NQ/O3Q1ssCvkvdbn+533f
         A+gqPqWdbxNsO+mb8qqWiBAvEajldpyAIj8TYnqo5MrasLFgWhvAxooMbna0/lYY84db
         emLrHHF8VSWFMuxYyILO/8+SDxxvq9y4cUACXya06pSaOpeoIM9qhzHKWLNvX7+b2hEn
         U22b4pgmvpZ0JNRYAGn6toUqaxpR5BVv2qns99n0qrLz7T0cZCqvCa8lewpH9pxvCq21
         383RafV4K6icmdyR3NSCf+JjTre9Yl9kPZWRjyXznMHEsBDs3GpTe8vN5Ba8I1WSYFLp
         PwyQ==
X-Forwarded-Encrypted: i=1; AL+hErE4obhL9Aw+KQInsfp1dcFSfcIfyvneaRYu3HHzQEEur+bGczKmxHIag4P7C2fTcsrfDGRVuGpSyC5l0gk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcd3/S1XywLSMWBhbMnIorqKihLyWPA19H78oB2tUsFgHq1GpR
	z6yOM1l7kcB4Dml1ttLtnoLWpMb/Mk/yD+pd3hQRx9ILf+MVfJYZw1NpIGMLJFKfDQA3wRFk8EZ
	HyFy978waduA8xnlidrprJuGCtdUNpdBK5Ti1SnR/8/OmGptdqZSwUlWdXE6hboF281c=
X-Gm-Gg: AZFdTZdePhi95EJfLzDBXgENcBOXUlq+1rDouVfYx9wX8+444gCGU+9eb/HxqYZkwD2
	FZVVZxhPY6rVfRn0X2IkRlt2Gyv5YJx1uVOMZ9FXo8s4QLqkN+HflE4RsVDSoqy6IrCZHCFLHnc
	VlBcbFPcoN7xxx3ctegTiJQISADLX2GJ06pIDpDwPDCX6VGIa4MEtIauLeoJsUxQ1zKY7RClPpi
	qxUOoaWtkFlD+IBUtpFJ4ns2qeSmYotalH0K2easjrUAHjKcwarKlsaGxkKeoyo954V67d2mu3g
	C91C3xhFZuBTUAXGstIyHVemUnkOzKOKW/iIZNy5SC/N8/SBRE3P0BBPAdnLiQN6sD4yBGs9wdn
	sU4vbnI+ghIKkC+wu5aKNIpAQM3HZlztVyeyYLQVgV6iUeXsjTiVdxS0iCUyqAeWrRvukW5J9iS
	5g
X-Received: by 2002:a17:90b:3c11:b0:3ac:7556:8ee0 with SMTP id 98e67ed59e1d1-3b8ba6c039fmr837860a91.19.1796955494980;
        Thu, 10 Dec 2026 18:18:14 -0800 (PST)
X-Received: by 2002:a17:90b:3c11:b0:3ac:7556:8ee0 with SMTP id 98e67ed59e1d1-3b8ba6c039fmr837827a91.19.1796955494292;
        Thu, 10 Dec 2026 18:18:14 -0800 (PST)
Received: from [10.239.154.157] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf08f04asm756320a91.12.2026.12.10.18.18.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 18:18:13 -0800 (PST)
Message-ID: <d410d285-85c1-47ab-80fc-5ef8d75b53b3@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:18:07 +0800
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
Subject: Re: [PATCH v3 2/3] soc: qcom: pmic_glink: Add GIO pmic_glink instance
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-rtc@vger.kernel.org,
        Tingguo Cheng <tingguo.cheng@oss.qualcomm.com>
References: <20261118-gio-framework-rtc-driver-2026-10-12-v3-0-52d78a8f43ee@oss.qualcomm.com>
 <20261118-gio-framework-rtc-driver-2026-10-12-v3-2-52d78a8f43ee@oss.qualcomm.com>
 <7355bb85-1219-4f0a-89d4-a656e0046ad1@oss.qualcomm.com>
 <d0e8fa85-69df-42e9-8db4-42d50c6cda85@oss.qualcomm.com>
 <30d5a682-ee80-464e-9047-1056425088c8@oss.qualcomm.com>
Content-Language: en-US
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
In-Reply-To: <30d5a682-ee80-464e-9047-1056425088c8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAwOCBTYWx0ZWRfX4G8qNWMac4nQ
 gsCYLl8r9IEubOSyYWHvz/0TJtEezKToicQPoZaUkMVMUKGoK3YHoNPsFTKAiJHqSagEfevGgqK
 jLpqAPlNEP7TH5e/QPJY0m6y2GhQvYRk2KrncSKq96PS6jwtsMv2U9UKJ33MQUeCSNQUblKhHzx
 jGmqVSrY3RuKmvBOXW+ZuprlDrxes1zCv8U+/XFiHek1lSttMHHettiPqIofxgTfB4vtZJWXsDA
 kRxphSHuyNWdr5Id74XnwDX2XvfklijkMU61pSsPnCd032/htrMat5ouKQAJrItGpRsmPr28ky6
 jtnoP7Ob2L06Ua/I4aGpTLb5oWxjDSTVpFp5w/XIVvqTvD+Y5KFe1+l3g/hu52w/4GCI/dCltiX
 MfkPXtWERA0/40cHoMUqG1mw4VVNM5pTWt8gvxGGnBpQm9asblzWxHGKjF46031s3TY1mueIiRh
 bnjLz9hoGJU20EmKy0g==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1b5d68 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=XtvDSnUWYMp1Gsrrgi8A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: y0x0HVi2aVPISneantlJN2xEi-kWEkcM
X-Proofpoint-GUID: y0x0HVi2aVPISneantlJN2xEi-kWEkcM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAwOCBTYWx0ZWRfXwVXFaALByUb5
 DdukvGdtOKDXoJOd36Hbzw9IW7+kvw81cGslSDIYbflZE81YwBr3CMyFKv8tEwCjDMTn/HSWd0P
 suByQLAvMdiu8IUVJp/f9FDU+CJekB4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110008



On 12/10/2026 7:20 PM, Konrad Dybcio wrote:
> On 12/10/26 11:32 AM, Fenglin Wu wrote:
>>
>>
>> On 12/3/2026 9:01 PM, Konrad Dybcio wrote:
>>>> +static bool pmic_glink_gio_handle_alert(struct pmic_gio_device *gio,
>>>> +					u8 peripheral_id, u8 alert_id,
>>>> +					const void *payload)
>>>> +{
>>>> +	dev_dbg(gio->dev,
>>>> +		"GIO alert: peripheral_id=0x%02x alert_id=0x%02x payload=%*ph\n",
>>>> +		peripheral_id, alert_id, PMIC_GIO_ALERT_PAYLOAD_SIZE, payload);
>>>> +
>>>> +	return false;
>>>> +}
>>> If this isn't going to be more useful, we can just move this print to
>>> the caller of >handle_alert()
>>
>> At this point, it has only added a debug print. The IRQ handlers in each
>> consumer driver are expected to handle the alerts respectively. I wasn’t
>> sure whether any alert messages would need preprocessing before dispatch
>> them in future, so I added this default handler, which returns false by
>> default, to add the debug prints and allow to dispatch the alerts
>> through the IRQ system.
> 
> Right, what I'm saying is that this seems to be transport-layer-generic
> (and while at it - are we going to support transports other than glink
> in the near future?), so we should be able to move it to
> pmic_gio_handle_alert() and remove this currently-dummy function that's
> specific to the pmic_glink flavor of GIO
> 
> Konrad
That's a good point! Thanks for the suggestion. I agree it could be
moved to the GIO common layer. Also, there is no transport other than
glink in the near future.

Thanks
Fenglin



