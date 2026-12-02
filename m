Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227132;
	b=nGgHAkw8OiGRS/FQVNx0/Oii+qTHeZg6ee2R0irjVJlnHej+jWZmkPRJb7Hp6nh6ZrTj
	 CVJSPuYoxqZIVd44CRadB7dyoJd9qOGBEFKQZs0jT24WOJZUI5cwQcii57RW/t7VO+eHU
	 HlVO6NeADUniVwHbKb/a0pkITvGBYGHjZqCMH5i+Nf5qimYGM/42odQBckKznaaebiMuk
	 wYIMjeo0lSKOdiXO7JsYEmNCE/H1OrJx7K/avekkRrtFYPFtd/32oXg0Gml0S5bavNgRr
	 FlgNijKmtpj1c/CmA64kEgH3ooWfvSvqVaUeupdiMVoxRez1sPb5kEyoc/6OzogKoHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227132;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lh7m4Uxn19GxpJ4zUXXDEy81sBf8gPUF4fI6EIgpL7M=;
	b=NnRg0poEBumddlIyPimqm84MDFJMgIjwxR+Xlynfjr0MDmK65kwE10w9BU6+BJubvaxP
	 m3QwvvYidSs9hlpufR641kaXumjjNn96kOIG4p4Fb4h1VowxYo4IcADkNAZdwJM/uiUur
	 +CgWSFDtpGi5nPiggn7qnbTgyLzTrgHS8DWZeTMt9TE/tZ2Y1CK2FskoC+VxrtSOkmbHk
	 9hl6vrBNVYsLiENFg68eYDAu9kxhv+VD+Rh5z3lztNZw9rhsQlIBzH8AWw0u7tOhdn2TX
	 D8ER7ayEi+RSA0A0ZH9Bppvann6omQ137znwhIW9C+Q3qhWl/bJmLgUrMhYsWX49P5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eZulj5d6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="HX/qZQlQ";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 804D0606A325
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 15:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 804D0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eZulj5d6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HX/qZQlQ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQJCE1304911
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 15:58:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lh7m4Uxn19GxpJ4zUXXDEy81sBf8gPUF4fI6EIgpL7M=; b=eZulj5d6sBmw8BhM
	UB3GcEk+MmmV66y/vDg3CI5nz6nc1xg3NTZVa6qH4XjWKm1HGWqACW+oSuFanuJo
	0aE9z0KvirG906CgixxgBHwBGZAqM3wwJuVfanRs25AepPhbwMvyzVUX5ENBZX52
	jdref1la27MnMCYzG9bIPFFhyLJt3qn6bg0TR8W8wTC4PFQ3FEhc7Xrk36SnvFkU
	PU7fzaJVaFmVOSFnt2b3xvmYTef0ZR+6ePQf9tJICFfEE/gsw7JXuW5aexBC46wD
	kWKeb0rSp0YoGwKKiVLO72E79aodz8AFy//BrCkGRLy8EKQB3viBhtY0b+F5rBhY
	fgjQxA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj4316kg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 15:58:51 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9496156f74fso163040285a.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 07:58:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796227131; x=1796831931; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lh7m4Uxn19GxpJ4zUXXDEy81sBf8gPUF4fI6EIgpL7M=;
        b=HX/qZQlQbMtC9r5gSetQ60Eblwx0CGZ2vr9vjhTfkRHbMFz1rJJqHZZGlbugRdu0aB
         YuWxWdzrSZVSALBQUpSwFjNQw02ywAkFTn0kYGc3G2plRXYrmGBCPkF64GKYdf+cSVne
         DsmB+adS+0hKNqICFVAikCt9e+ZWo/X6p0FnGCinkdECDs+YdL7R0v6cDgWkQ1+g4X0Z
         qTw7VCrHLThAHeTpvtmu65S4Ta4Lhpt7v4XuyeC1tWceHhaeHUt9WkQgiN+L0mfZAARL
         VX9dpgR82pPbNp02xXiaCffiZPXaIFp85U1klirXEKQzD34SeVNQV4iXNm9dMnEKWk+E
         Ymow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796227131; x=1796831931;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lh7m4Uxn19GxpJ4zUXXDEy81sBf8gPUF4fI6EIgpL7M=;
        b=T6GGrmgj7+/2iUOmrH2aP2fNoT8qIjRsDaQMPGgWK5GjjZi3Jcl5z6ClYKK1OMcNQJ
         zQVu1jJG71Bg7rPR/AnwVU1TmPi6vfZFkAQkMerCmpM2guExkfh6tMjfUBEx6vHyJ84G
         jIamzryaQey/1sGVr+Tme8Ylgdzn4mF58ne2b+S6CEyxtWxLZpl9mw4w8EVQo04s2al8
         hvaZ/7nqr3WBYyA7xEFJUACKpZ0UEctPbMeD073kURe7OvwVJKzfS/Hf6LC+MXE8QNQj
         TtNgLLb5ebXDcx6St+zheJcfZ9MLjsPq47grDjBOqzBEkVdHUXgUWXS3U8k0lu2kntLU
         DZag==
X-Forwarded-Encrypted: i=1; AL+hErFQFkCM8tUuhunkZSqfNkfriiU7Je+/3YjVM6wmkVsqDxws+sJQwKwrhNvvoUBJEVXkwYC3LhJVoU3DjAA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Ek8GbXqbkq6vrgFo5VsompXgmGpWnAqpaNARamK+o5kmyjsHD
	KLM3gSroVK0hWx4c8wpzrTask5Cg1Yb5TB047IUHXRaFzFavHT0jMO2knG/qFyiX2mGnxFX2Ek+
	FGAOYAOk4fQlu5go/ND7HFfWyPu6PPEIVZkIR4KCOCT0/ul4Eur2/Edfeer6aqsuDDjA=
X-Gm-Gg: AZFdTZfDSsRWqnbwn6vWcHHTmGdkVN8JtdERT1jfIcFJQw3nYrYS+oxSBe5wikGT2wS
	QhsFc3lsakRqwQASyE3yHI424EVViJz/SDw1qAUWviHPBM3Z4FCuFa9jN75iEUvx639GNJAr/K4
	JU1SqvXlYNXKNcQnN6tLNhwC3qQpoYEN7jqFsTsCN8u1evdw9XNev6zo9uaq+MjmfEZvPiaDGe2
	zz/Y+nCPJe+bAmGyrD7ijuBQVlCG7l4BhsmrE+YTxTaxvdsTuG+QKA4WvqWCBok++1XZQ5zK8Rh
	/x4zU63Bkfcws0JKW53AtrSR4g+87DelOrBCaraPxPcoXnAc4hibjAKew5cOvliEmvJRII5MqGv
	uMztCg7o8roQBYGw3wt2epjFfffrvzhir0BL5K5/bimguroc3IkNvVsmCzB+SaA+fLvurIg==
X-Received: by 2002:a05:620a:6695:b0:949:a3e7:e0e8 with SMTP id af79cd13be357-949bab1195fmr6269381785a.4.1796227130676;
        Wed, 02 Dec 2026 07:58:50 -0800 (PST)
X-Received: by 2002:a05:620a:6695:b0:949:a3e7:e0e8 with SMTP id af79cd13be357-949bab1195fmr6269378385a.4.1796227130165;
        Wed, 02 Dec 2026 07:58:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba37109b55sm15953867a12.32.2026.12.02.07.58.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 07:58:48 -0800 (PST)
Message-ID: <e1f73277-9f5a-4afd-9e53-6bd75059b725@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 16:58:46 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: shikra: Enable CDSP & Modem cooling
To: Dipa Ramesh Mantre <dipa.mantre@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        gaurav.kohli@oss.qualcomm.com
References: <20260911-shikra_qmi_tmd-v1-0-96c1cca82f30@oss.qualcomm.com>
 <20260911-shikra_qmi_tmd-v1-2-96c1cca82f30@oss.qualcomm.com>
 <372be891-fa8b-4d17-a9d4-2d7becf1ad8f@oss.qualcomm.com>
 <20e8628b-4664-4b61-bf4c-bd25d7cd6775@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20e8628b-4664-4b61-bf4c-bd25d7cd6775@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MyBTYWx0ZWRfX0E5UpFH7XLKt
 f86iaUSfzCFda0nqbwiEVsbF4SD+T1AppnOJGuwdCSNofmtL43sRbiDmxedan6+mV0jrgBBtd1A
 r9SOcEaxoISlW+lJ0U4b0M6ejHEalbd4wXOdDFwaZPRPKgeBqbsBHKroV4/Ta4Re+COQZ/T73f8
 cllGy2iBaj4U0fh9IHlm2CCDfighr8hLyka5apV6MN2kMcyOTGgYwzGI630xXGAGSMb6/jDbkm1
 gKRl/0KorjavaDHKtunV4owtKo9qHpNrSGj5Ivtx8vVLTAN/AoA6tO4Ol8qdU53zvJr0KGPKdE5
 24aHAd7Q2aU3gfEw01UHmol7trDGq4oxwmqspiBZTpwmAQLliOvte6NEdz2CW0S+dNsAyYj+w1k
 YcuPJFUrc8LemtGd1koQGFZ4bmYxQ08ncQxy1TytNcqVimjmiNn4ObkwWosUTvTXkHzQn3KeWwx
 81wVg+sExCmDhFzcKBg==
X-Authority-Analysis: v=2.4 cv=X7nHu2Te c=1 sm=1 tr=0 ts=6b10403b cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=8IBfM4BFXQV3sICbr7wA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MyBTYWx0ZWRfX1izzX4D6Vjdq
 j6RMD+Fvq7LuKWyjMI47H82CkmWRm0LmmcJUY6NU3XirgW9EpV9xpR4jg6fbvNoigtsVJYMvR3q
 anAdqG8OwEgdMWAFIAuao+e+dMkMKi4=
X-Proofpoint-GUID: 2p7BvAcJPc65culPraCPCHFpWzkHoqfA
X-Proofpoint-ORIG-GUID: 2p7BvAcJPc65culPraCPCHFpWzkHoqfA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0 clxscore=1015
 priorityscore=1501 spamscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020063

On 11/3/26 10:45 AM, Dipa Ramesh Mantre wrote:
> 
> 
> On 10/20/2026 5:29 PM, Konrad Dybcio wrote:
>> On 9/11/26 7:03 AM, Dipa Ramesh Mantre wrote:
>>> Unlike the CPU, the CDSP/Modem does not throttle its speed automatically
>>> when it reaches high temperatures in shikra.
>>>
>>> Set up CDSP/Modem cooling by throttling the CDSP and modem when they
>>> reach 115°C using the QMI TMD cooling device framework.
>>>
>>> Signed-off-by: Dipa Ramesh Mantre <dipa.mantre@oss.qualcomm.com>
>>> ---
>>
>> [...]
>>
>>> -                nsp-critical {
>>> +                nsp_alert1: nsp-alert1 {
>>>                       temperature = <115000>;
>>> +                    hysteresis = <5000>;
>>> +                    type = "passive";
>>> +                };
>>
>> No "hot" points? And no throttling at all until 115?
> 
> For this target, no throttling is required until 115.

Lemans/Talos has 110=passive/115 trip points
Monaco has 115=passive/125=critical trip points
Kodiak has 90=hot/100=passive,110=crit trip points
Hamoa has 90=hot, 95=passive, 115=crit trip points

Surely there must be some reason for each platform having their
own magic thresholds, but no one so far managed to clearly convey
it..

Konrad
