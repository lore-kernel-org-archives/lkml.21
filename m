Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299144;
	b=1vJmavxDy0BAMfuj4KKe7ug1krFTDrfoUOggzisrzIETMKYsnwKe7n1DNS3nV/RfDxnv
	 7ok+nQ+s6oIW5ZpjBbP/z3U8/hnB8UK1zVbiGz4DnTuQKIsK/2yi2mHn2d3gndHSVoLoY
	 0I+5+yotVqLaq1cDK77tq3+j5YFBhmEyJ/9qguz4knfEZ2rdZfJ3C3e4ugWyPOCeWKsa+
	 rEz2yLJve8ttYCl4BIm4DBzlwSpWYdrT6gEOcs7Ajxd91lPDYiAVwOWXZoC0ghaLZ8vPG
	 VP6DBwlFd3ibvXfWmvkC4OLAFqcJOeSZcBhkuTjZD3hn6eZUnZzTNWQtFM1HNGO/krA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299144;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2AHtiiMzWKMBfGMFsrUaO56FxgYw2AJl3FUb/nx38jo=;
	b=EroUTCtcHHWXeP+ICXaIcZE5SNH7pKNMX5eZzmQf2dSZDBdpiEyfTCte1tMLwChFP+8U
	 jdOsmkFwfWtAdZfp2KGvOc08Fci/20GIvhQeuc1IP41Z5nR1K8ZDjcfzIzavmw4KRG9u+
	 Vvg4IICjJiDcljqPm8uAKLWb2gomUpb16YvZtfEl0EhtL8qQOg+5YPDR7G48/LIjz09TW
	 pwu6TuruJqWtmbQGer+YPD2069Bs8XDIyckuL2ReX8Wu4wx+Klj4GQOA3iegxFlWFmOuK
	 QaZnjRV1yYCnbHm/6fc8qeQKZk4SNK3NvWQxoIOODDnx/4zeiCrZvrPFZGiy3njSEdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YHfmGqwi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dh95Mfo+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80E5A606A334
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 11:59:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80E5A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YHfmGqwi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dh95Mfo+
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AHD5X1091146
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 11:59:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2AHtiiMzWKMBfGMFsrUaO56FxgYw2AJl3FUb/nx38jo=; b=YHfmGqwiN2gRV5EC
	KmqzQCFESACvgfSeYRa6tkI42VptVZw4e19diGv8yZlbVhYbq2Hz912k/ZW5bC6n
	ELhVwrYTbAgdJvliZe6XGrlLfTZW90MjvQYpPiqX79Sze+DWRyJACyd5lIrUKjPE
	nZ7a/87lUEpd8MbmB5MNZqPXo94nXi95o9yJcSUHXQx1R80CDDUuxpMzb51s9Wx+
	/gUzOng7PxuEPs+SnGq7kKZZwv1N/V/mPDeOSs5lGnamGPyZMqfv3PPA8Qpr1I5w
	wFe0SR+ZsHA1X7gHH48wkDP65IJXj68vJ/NzcN88OdClyNInefR81hOSLXjZSDdX
	uZ29xQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jayjdtck3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:59:02 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d3ad11f50so21604621cf.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 03:59:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796299142; x=1796903942; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2AHtiiMzWKMBfGMFsrUaO56FxgYw2AJl3FUb/nx38jo=;
        b=dh95Mfo+KG76Udh0vu2VKMnWm9P01u3PXu0ablyvoxi+KD6mHbphgoddd1A8KTwVfO
         UgKGSJi5oB6GG5OsMkrw29jCQImvYB6hzOL+yYA+izZCD8bcXKblpwhb4TU5e7VtFEfP
         FhVnTVetgwDzuFdJp//SIpMhP0RluTBNSShFswIdqEKzM+PiwjZhcCwdiASa+onWDY3Y
         PqqGcY41+diXwY5fGja56AXxvF9FQSJt6ON9BOPzUOvKYg0nMRTwwG7DRGB9vKB1QL2N
         Mx0JeTJtANPjVUL0admQv2ytEkk0jR9VXqHkRmWZMjW+//dyFJbKp0PpSwU8saBS5hob
         DoWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299142; x=1796903942;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2AHtiiMzWKMBfGMFsrUaO56FxgYw2AJl3FUb/nx38jo=;
        b=bR9HPR/qEFkdBKK2gTo/QdMYa9wXIhdLXen/BWankcUmuFzLd92g5AWaB3nRxw2d++
         VKl/jYW2ab3yXnj+ZztxeBPVQHTMATX97z6Lh/25spTXhD+Kgt8lXXBVZ9Ywz+qf1li1
         9dQ28pm8KhM8XS7biKcimFBZZ9IJhIgidbzxqhjG9wfr2aVsEcTW+YQI2ugvgjFGZlu+
         E111caZ8SKPRWsuSrqdy3VdC1FT/GKD/SaRpKwv8V9F8a0e3zW3/RybMpiez1GfYKFWj
         s3nVvag5NaMIaaMaXVGzgvBGaHQlwCGKCEr1fsJwSZNdcqoPqRln8pHMRvh6iLdLFBo2
         aGnQ==
X-Forwarded-Encrypted: i=1; AL+hErFWLa6oFFokmp17NMKycqjC3TbBoTpWLlOpeJbkbb8qPIlDfEuNK5fmszuE1MFqJEEuc2pv4ryyJkgcj0g=@vger.kernel.org
X-Gm-Message-State: APuU4Z8PvnL80JPUgrQv4Qmox8Be2YeWxPGBASFRX7bcuU1T86NpZoS3
	DQ1kZe83CgQ4WQV+PeFrTB3MGtFvjVruySVhDgCyvQr8AvUhoCNeAJduC9MXKOBJe6bDL76RC7J
	AzSaW8MxYzbpU+h9VgUBABmpXuGzGsvb3g1CO8o9JbXo+nKnRG7GdsiBuYYU77/NNoGQ=
X-Gm-Gg: AZFdTZcqlrjdvRcUhueft2WD/mXp4dWCL/uw/dN92r+c0JgsTwXSPeVjkZIKjQdXRT7
	d2UQNMCxCVZX6OfRHmmjytTswkWwwg6YYZfVO4oLgygSP14w6U/dKpUbQ9Dksf6szw/S33TO0RR
	hQkcz6Pm9Ogy+RRsWSzEwaM5AdpMUO8lt8VlrhhR800OSOBBIb6RNXOWSrA3SMDkkRFqZKgFWXb
	VaA5eZYxPMkolvAjuVV6LdttOeo3eVJNDMI6HNGbOyEzA3WBHUgk+23HjFC5P1qqTx6KkiKLvkg
	CXFePPzaHNqYwwjRBfb5Ef1Gc+VugOM88MCRBLd4sYMiBMh4cpCllsdLpQEPN+1JFOHI4/gYB7m
	MkGnS5NKj/MG6G6KmieDo7FGxcmQXHW+wS7U5eCJo1aMOJGAqF5RHwpfGdJF/KnpKB4QRfg==
X-Received: by 2002:a05:622a:e31a:10b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e2ab58127mr16847291cf.5.1796299141723;
        Thu, 03 Dec 2026 03:59:01 -0800 (PST)
X-Received: by 2002:a05:622a:e31a:10b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e2ab58127mr16847141cf.5.1796299141295;
        Thu, 03 Dec 2026 03:59:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae661b3sm1447819166b.16.2026.12.03.03.58.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 03:59:00 -0800 (PST)
Message-ID: <1e91ce1c-3774-4d47-9792-a483a95413c2@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 12:58:58 +0100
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
Subject: Re: [PATCH 1/3] mmc: sdhci-msm: Enable ICE before enabling crypto
 support
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Eric Biggers <ebiggers@kernel.org>
Cc: Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, linux-mmc@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-scsi@vger.kernel.org, linux-crypto@vger.kernel.org
References: <20261022-qcom_ice_pm_enable-v1-0-f7a84086c651@oss.qualcomm.com>
 <20261022-qcom_ice_pm_enable-v1-1-f7a84086c651@oss.qualcomm.com>
 <20261024182904.GD2553@quark>
 <172229a8-a4c5-4103-a38b-e4cce3f18718@oss.qualcomm.com>
 <20261113035858.GD1742@sol>
 <304e72a9-2def-40c0-9314-0b7413e45e17@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <304e72a9-2def-40c0-9314-0b7413e45e17@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 3ausTurYRzeBircrzMCMQX2qZ1DfB8Hj
X-Proofpoint-GUID: 3ausTurYRzeBircrzMCMQX2qZ1DfB8Hj
X-Authority-Analysis: v=2.4 cv=QpLLTlyd c=1 sm=1 tr=0 ts=6b115986 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=xHN5GHsA1Xz9UORGGKQA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0NyBTYWx0ZWRfX8OAulkg+kPPu
 8/DdTz4f4CpV7wipUaLZRGmp5T1ZnOFE31cpsaP3BXNm75rU8uXQ/1C/I9rcHt1wYkyUu74gO0e
 MmUG66voANgkTOMbNxrAr3a/mRwOaBI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0NyBTYWx0ZWRfX41j8hsJMenIt
 bzM7+jVegkCpSIPxOdKHzOst2be2Y23YiApQsaSUXZ15fgN2cAxI+yAfwcPeYFwefUzMdGnWO8q
 Izwhb21bvoh+8Zq/WljFSXyIKqLaP4s3/oU5KKb9ioh1DoHt6k7gDksqT73iy2iiRXmf50n8NPF
 Yp6Yz+hxaO+76zKkmNsInGCxBfVIS3yMbh7ZCMZojULc+bwecBj7xEDvOnJL/pfym3TiUwwtGlG
 U+lB9WqjieDyf4Us2J8p0dNPYjAGINMbfgUMJAPGErRVYr207Bk4P+ghrVchjB7/hOiJ2oaXxPc
 jhMIYw4BE+SDHFB80FRHjJeoA7U0HTwfdnDuirpJbb2wDpyHRt6F3p1dg3urScRZik+twp+n4K3
 7t4xE1v1J52/gBvKVMj6YZJtxLAz9nMrb4BbOh139YEqrWqTydftXM1v14lKUKDVZK2c+YWtOjP
 u89dxnK7up/wuZhvgGg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030047

On 11/16/26 7:57 AM, Kuldeep Singh wrote:
> On 13-11-2026 09:28, Eric Biggers wrote:
>> On Thu, Nov 12, 2026 at 05:00:56PM +0530, Kuldeep Singh wrote:
>>> On 24-10-2026 23:59, Eric Biggers wrote:
>>>> On Thu, Oct 22, 2026 at 03:21:50PM +0530, Kuldeep Singh wrote:
>>>>> Remove ICE enable call from CQE path, since ICE is now enabled
>>>>> during SDHCI crypto initialization only.
>>>
>>> Sorry for delayed response as I was away on vacation for more than
>>> 2weeks and hence couldn't catchup on the thread!!
>>>
>>>>
>>>> This change makes the low-power and "optimization" settings in
>>>> QCOM_ICE_REG_ADVANCED_CONTROL be set only once, during probe.  Is that
>>>> correct?  Those settings never get lost at runtime?
>>>
>>> Yes, the low-power and optimization settings are set once and are
>>> retained over suspend/resume cycle.
>>
>> What about hibernation?  We recently went through this for keyslot
>> reprogramming, and it was established that keyslots need to be
>> reprogrammed after a hibernation image is restored.  See the commit
>> https://git.kernel.org/linus/8b190e9c0b36aac5
>> Doesn't the same apply to qcom_ice_enable()?  If so, this commit breaks
>> ICE upon restoring a hibernation image.
> 
> Ok, I didn't verify hibernation with this change.
> Let me verify and get back with results.

FYI hibernation on qcom is at best a PoC at the moment at the
current ToT

Konrad
