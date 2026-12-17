Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503405;
	b=hahFFhRsT/mW4zpXUKvyqr9RqcbcA+XtHUtOMS40Lqn5Dqsr4TswRbGBefOFfPVTPu7S
	 aET+gVVeAdU1WJNrXnk6F1g+onuY3MQk0fi+TUGtqXbG/FUfoTf2M7zSUBeDsDwP8cqd9
	 BzR+BmGo+HwgH+n3Zv2kZd9HC41ivWbqcrFgLFKkSlveDoM/8S+1PhCQ7YetUTpxfOfzf
	 cJ6VJY7ub4+wVPI+sYKmXnppusA/utiNGlH9ncoBIKQuvmiBpGmAtvEj/KYmr+MzDQoxF
	 zuD9u6iUXEQfC1Cqyu3l361Msn9vl1tdEUYYqNz6fiaIZgG9TjQo5xMwEqnhJK75dmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503405;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Krocar+5kTdd8k2ZW2L112OUXGV8BnO+wCx+A/SjkkQ=;
	b=UsGFmRLx4VLLIiFQU1F25y3MnTlJgOR8F0MQTaAr9sCs21f2AmoEifwtNvBphzkimd/j
	 Gvi7i8G9hvmsNvdnLLfIsPZJDKKggWk2jDSNLqKKgnGCcOAH10rx3/n845P+KWjmf3BPe
	 BrC6poyKuVEEGop7kTmeTx3EC30yzu1fRFLUEj+kZRPnyC/rQ9uG9EB2dHCQUIadBoUvx
	 tAMFHNwqzqnWf35EwC2mWQAFvtPJOhSj8VQCJtpxykCRLWlRChwp/4Omv8YOtBGNVw2Da
	 6b4iBsged7MmclL8BbgVgEIdQ/k9/MLhD2oGxebBPpcETLhAyE3Fbvrct//JVy3rYJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ea1gefqh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gUy0xP5O;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B38BC606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:30:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B38BC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ea1gefqh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gUy0xP5O
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH9iTTP3860036
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:30:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Krocar+5kTdd8k2ZW2L112OUXGV8BnO+wCx+A/SjkkQ=; b=ea1gefqhFVdwSPR7
	ap+UuR5Llm1XPpsxZMP79bSTj1YxmLu1J0jTm825/vZAnmulzcWea0OqywyeA72C
	0PW8hHnTkq9tuzFbHXkTqvB2mjTdsp2/m6ds4C2x0ofmugO0GDzdffU80gn9oS8m
	np7rG6CzsDDSlb7yQfd2nJg2JJ5nf6jhCJaZDWfEM6Cjbot4yc9w7vIpgVy5+qJt
	+ObJ4jCDJEXyuqWgKXaFjWjFnuhuQVY24xiqzu6ygRsSY6P92TGoyv/978nSbtCT
	tNFvDs9F78mFRctLEzZLRCiG54dsTDqr6Gb97sfRAkDhF/5NtVXaXQssvRHmazxr
	xdcv+g==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce86ma-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:30:03 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55f5dd405cbso1698931cf.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:30:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797503403; x=1798108203; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Krocar+5kTdd8k2ZW2L112OUXGV8BnO+wCx+A/SjkkQ=;
        b=gUy0xP5ObEc7P3o1B/pPDbkzFhILtZD1tqGLDD3nRR9MK6iADNNNxzSuI9WjXLPpyV
         ro65pu8wf5R2x1cxWaAXAmwQZcKgGnFBUrNa18p5Cy/CKxTFg728X7vXRidvCQ6sQ3d9
         Ot6C1rWMIqAukItxsaEpstXBtd2S6a23ie7nMgsyGN3A4cBC1b9NYMi6s89l75K7Otb+
         Vf4mQuZHx8RykEJQfGDBiyQyAyWa7jaVuQdXlKYryVz3AOaUELJt2QdbUCOQ17fTEHGS
         4F6PPFTP8YWAUL/hz/uM3NQYLgSKarYtneVFxFqBnpc0wBZ6zGmLWOJgpiWohrNwD+Wx
         zA+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503403; x=1798108203;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Krocar+5kTdd8k2ZW2L112OUXGV8BnO+wCx+A/SjkkQ=;
        b=PGptOaOPb6YmXJI0+y1G1JWC7W9jgrHZT/Y6BzvqCyNSQK2o8Sa40fXjrZg3sMglPN
         VsdYg8hr9M4a3tS8T6ZS5N62Nfbs0Rtu55UDj0hieH1JKTgOH7yAyGDUtSTzn4WfWjs/
         2XF7fHCq6HLpROcoDMrUWPAFkCgiA/VhbFFbytQsgyFSZbcXMKIA9DloqvBPWRF7kKjM
         WV5xovCbjWKhcpnxTTiBwhm/ixFhnkbPcuyjTXNBTYjpxZzpKs15gX7PSK+/Dz2SETZ7
         +tAboH8UtcANv9w6zncNY4rXanSTWLIeVXzXsVLHBE0/rlTnjwWrxKovMKtAt6Ognasb
         O5xw==
X-Forwarded-Encrypted: i=1; AL+hErGdvVojSL7eDW0M8GTRBnt79sBrRuHDJTwqm844+W202VKFTuF4FEKUpqz06kJGZDnwyyJqvUiuLNsMUIw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhot9AOBNLuzwGM889NIj86ZBXAVCU68fhvvaFmmEyjojnUSf0
	CENNXpUWZaujsvitJvYDTT+w+Eq7XPH5KhnZVEP67wDnRz/j8c5xiFo+U2Gi61Vw9X3540OESl+
	GoK/P9qTRb669sNrmXACks4IPD/HoLuNfupJq3mS6+CFzBiobmRbd8dSYRMHgaFeqMSM=
X-Gm-Gg: AZFdTZdD/YnmVNjiyTOy1zcgG7x+SqHW06BVA1QLjSyP7+i1uC0wq673ysakB/keWuZ
	odQCE6NiHG89ILR/HzP6RdIIahdp5357jL0xV6YIhb5hQBn+7fb4MTBjm+UIxr2fKn94L546iZA
	jeUzMJrLvviPQLsPaXob1qLcjOSrVDZGwZ3158OcO2KvUezbJG7k7rAz6fvgmU3GSHvVGvVAiRO
	RiWqEkvNJhHJ1ekiQtz4sEmd0brOd+WHLfATuJipRMUUCF/FbIkNG1SklJCE2TMrMPClBNcZqEj
	A9UVpNyRt+o0GiR+uu0fGg2ZENRHqT8Exm/uLL/3DIJcT5QkLkpYGZByTQExnXM0QcVTTu9pDTb
	QrFluDTVyRG6uWK/Rteyx4aAD9YnuKq/ahpwUZ1voui20vkwMiYIVnqSnkMHewIyg4UZN/3CKvc
	4SBlTF/Q==
X-Received: by 2002:a05:622a:e308:20b0:535:f9db:3b86 with SMTP id d75a77b69052e-560509f6055mr17744201cf.3.1797503402934;
        Thu, 17 Dec 2026 02:30:02 -0800 (PST)
X-Received: by 2002:a05:622a:e308:20b0:535:f9db:3b86 with SMTP id d75a77b69052e-560509f6055mr17743741cf.3.1797503402292;
        Thu, 17 Dec 2026 02:30:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e8fe36sm159912066b.25.2026.12.17.02.30.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:30:01 -0800 (PST)
Message-ID: <188ed936-74ad-469c-a04a-d677a8d83a73@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:30:00 +0100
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
Subject: Re: [PATCH v4 3/3] arm64: dts: qcom: sc8180x: add IPA node
To: Robert IJtsma <robertijtsma@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Alex Elder <elder@kernel.org>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261206-sc8180x-dts-ipa-v4-0-ec706490b5bc@gmail.com>
 <20261206-sc8180x-dts-ipa-v4-3-ec706490b5bc@gmail.com>
 <e3d4b816-dfea-454e-bcc5-171b63ddd216@oss.qualcomm.com>
 <CAPcTEm_V2yxfi=0wtzpa2M8KkiAGxEJpC57rSvf1LrfKsmH7iw@mail.gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <CAPcTEm_V2yxfi=0wtzpa2M8KkiAGxEJpC57rSvf1LrfKsmH7iw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b23b9ab cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EyaKNtefXHNIQigzVS8A:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: WZaRi-ZI10aZ2A7U7mlqdDfQxG2lRf7n
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MSBTYWx0ZWRfX/eOTOKhvmoCK
 gep2KtDwCI8AfbBmmY8XRd5LJ3CUVON6jdYvhjaOIrSSWWIsj1dcCn8Bnq1xjfRKmaIrhYAMdA/
 H0Xj/J+EspZOqbnnTecRfRLsRD4jQt0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MSBTYWx0ZWRfX9R40ScbQSioo
 jUASE9Jxbo/I1I0qvtupkes+7Prt9ZpC7ZAu6pel2Yn11HwRPPV22oCke0WGeUqAWAF3y9V8BKS
 sQYoXM3qAUWJEHLIE46pQzml7C9vaOugMCSR8FHmwz3TiuwPatnx2DizGXnqQvEWHEwJRw1xQYO
 svU7MLmd8B/E8JzTjUmk1flehaZOlm6uTRIo786DMm4m51vKfAUc7bjh+Q0uBX7Ja9FkZFXlqbI
 94GYcbEVqUBirXlt7q8g0jEIEqyaQykeKeHrtieR6/Bz9hrBN/pVMsUalDWJMdInr95fpwo7MSy
 h0DlZVHOoyLnm4TOknmb5MgEXESsKz/2CvwV6F3MMnPHrfn/nC+jZim0fqLQcMtG2CfIfdil4Xh
 s4PFk04St7mGF1ylOKIehJTY4wEZl2+aSpuV09z86fmh0vO6H0eoA2/9GbG+y9tf7WZFgQmrxcr
 Axl4XPzn1zwdYYICmkg==
X-Proofpoint-GUID: WZaRi-ZI10aZ2A7U7mlqdDfQxG2lRf7n
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170041

On 12/7/26 2:18 PM, Robert IJtsma wrote:
> On Mon, Dec 07, 2026 at 01:26:53PM +0100, Konrad Dybcio wrote:
>>> Delete ipa_fw_mem and the IPA memory-region property on sc8180x-primus,
>>> which does not enable IPA and maps adsp_mem across 0x96e00000..0x98a00000
>>> (matching the existing gpu_mem deletion).
>>
>> Why though?
>>
>> In parallel, I found that the GPU mem region should be the same too
>> (i.e. undeleted)
> 
> Only because sc8180x-primus.dts currently defines adsp_mem as
> <0x0 0x96e00000 0x0 0x1c00000> (0x96e00000..0x98a00000), which overlaps
> 0x98700000 (ipa_fw_mem) as well as 0x98715000 (gpu_mem).

(0x96e00000, 5 MiB) is video memory for a change..

Konrad
