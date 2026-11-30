Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043653;
	b=rwUW96QOj6r+lSWlcC/364EHxEP4JS/AxjTdhMjITdux1SD0fWyzPFtrwZjfDD9pb4LK
	 EFAl4wQou+I8iOOdTf2IDWknVwX6YLhB8NyzP49R5RXAMOUlurLNLCrbOl5NfRHq9aA3t
	 QQ8a9ta6fkCUaqZDPRMkF++eF+qBiXHKsvTQp4kGDPh2o6a9ZY1ZY+lKz5SQLG54difgB
	 jTMeFNLzc8meE7x7wmNZzbyh+gOdV07SUMhUgvmwWQgBc6d6cEAerGl66J7Bv/0Mj3kBF
	 1wmrtevSqX+6mk9+18AutPURtUk0B+Ow6hiOxfuPQ7T4FUOkPsLyx4/+1pAUnfhP63A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043653;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oKw7wLSJlbPiczohRKjt7NxesILZCsB4TO57cVUk7F4=;
	b=vWDjVjV1xzLxLeN9EuoX+s7SIJ99Lej+eElRbdrBWNbuFa6KkQ2Y0kht3J1D9hTginpt
	 mgLsuN3npA4/jmBvWR1i2gq1DJlGImvZWXjZnGk/vxOwl7e8X87ijV4Nz08JQlORx3KG1
	 a+bSmkUO2G3dGBPSm7y7+HuQ3Owj7N7MMNbezq3vJQv4/ziDVhOjROIJj77YZcJ5mfGF2
	 AVRPymxScJnflQ7Hdk4XVBxw+02G6Jwjr7dtvIAGM8d68RcavGaWwpqUGmb/NucpdASKu
	 H/tnLEzpc8eGgFOFX8lLBEfaA6PRT5uhQyJmIzuGTYGlF1824Vr4IEOxQ2EMSh8T9OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GFCDw4Fq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FmKvrth6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3F1E606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3F1E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GFCDw4Fq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FmKvrth6
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUB4g0Q3431608
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:00:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oKw7wLSJlbPiczohRKjt7NxesILZCsB4TO57cVUk7F4=; b=GFCDw4FqObou5Mt6
	kLhXTvf8LZ4p+GcxppFyqYm+Bt0EZfNzRmpkC3RcWtjfWoXnHz3qs1s+Q2Is40cf
	ZIc00oc5WZ3xYWA7If1MED1+ji8l37LW/t83gmESt/GSm20ySvkdlR6SAfdLy5mk
	I6MkmN2cxEJLKfs4DkvnTZ6Kc09jvNeB5qufTSPGFihy8/cMcygnJhuIqPzDJ/8V
	LdmJnHHRzrFkj3tavS2Oo9taYmdmUgHH7UzWX3YECM0xsqj4Pta+QTiL+A5viDZj
	GCG6uxnGddfRMqyABWSLpbeIR9C3uiX8X/wqofniqfFeHfqD4pvNEFLvhEbde2Xx
	iCqfUA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xygdmv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:00:51 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-943fffbc5dbso77378085a.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:00:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796043650; x=1796648450; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oKw7wLSJlbPiczohRKjt7NxesILZCsB4TO57cVUk7F4=;
        b=FmKvrth6Do87+frizeS97LP3zSpLNVwIsOWGTcHd68FhdB1BPehH3E7oSjmXl19yAH
         9qQZcZ8qszDgr8578NIyJ7YIIZlCa0tMruK8+PJTF0O0IHJIamUlHvDU+eozFAup5OmJ
         mGm+dM8HI3aRZuMNXx4r028OwHIcjFR/nqtnv2V1i8VKS2KuHCWRe/WORErbcXQQwJR6
         hIYOkO84lSX/62Gwju64lGMTmr2Za7Srwh++X+xoGVkBdgJ6N4PiqMQsoHYnrEytQbk2
         lvgpQ4YRCFxfaNf1BjOVqA1FUfIT7EkqhE6hImrtKfodiCLVD+JS3LAgd294dCoUWvCd
         9WsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043650; x=1796648450;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oKw7wLSJlbPiczohRKjt7NxesILZCsB4TO57cVUk7F4=;
        b=VnlPv9PLFHeqzTYQobrE2cAm6TbUzdV7jsuW/EsA/06tuAw3TZckHdnIMhNXisoj5f
         5a6IaOhS0I7X4it3+VkFrQ2WhazcJRm0+rfVtb/mg6bbv9mV6PSQfXj/8/YxiRVze68O
         8J8ELeIu6LWdP7Ed7JeK/ncgvbp+NGs9manUKgQRv0CJrIxBp1MfjgV5RWOo0bKYu7Vy
         cKwGxiTvXQktXqbRc+WKELYhcdCRjudUNcTeeWN0r9D7SK4Sfy0FkGCr7N1lkkuGoQUD
         Q3Zc8aaKEFTd38627CbjqHL3RqhoG8ZrIfKgNjyJj0olnYQt8fTERnMvZTKbgHGbKoZo
         hEEA==
X-Forwarded-Encrypted: i=1; AL+hErF9Tpt2oYf3rzeuiDH5IA5Nr67/iGrQKIJn5+zPdO5xLpFJ4om+eHrPOuS6Yw9hpNscCNb+RLy+MzvXsc4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9sXNVwZLBRE33AwNmYKbqXZk4CHfZ99nD+FDK1iB5V3ty8vEJg
	TgJ8k44u795C9Oowz7usNr9bl7oH+faiqYVp7cQvlxSAnrATOu6bkcvJYrl/JRekg7CgMv8D+AH
	g5IQaeymyMoWvTZFRDlYIrcyGVi/FVA4CB+5/+0edRng7jZkbVQjKvenIold18r1yNDs=
X-Gm-Gg: AZFdTZeRXIECpwO8zluOAYpPrnaNIJUkY4M3Xq2ZzTiMy/KAJInytV4ln4x5uXaiUM2
	ZKNpLlnd3fCxea2bUU6erS1thV42fqc4kui0jQFC+UhfkxlSAvQX2xEHHDcce3TF/mn7U7xtapP
	B8BHJkRqe7DW+W0yB7ks+ZJD0VDoqhiZvHnA8taXV+YbH7WLH9+7Hwl7Ioc5h9OUurnz6QL/PqE
	VOwg43VHeKh2MBxEgimmhp3B/kiv2TNZ3h9CXO+T6rN/AsMfEsDpSElBG4lefERgMhRRpJGAc8u
	z+MPrYJ80x7xI23VnEuvDg1WsqiZfY/D9zEEz0R2cc1ycOyWBI42MKJJHzaXFbQdPebIpmcFjje
	n5dfeDsNZisK9mKaWr+XAlVfHditJYOXahQ6E1crHCuwLcG2BC4f2f3UZCliatAb1b6vBq9U=
X-Received: by 2002:a05:620a:a786:20b0:949:6e6a:e85c with SMTP id af79cd13be357-949ba997457mr6236253185a.4.1796043649920;
        Mon, 30 Nov 2026 05:00:49 -0800 (PST)
X-Received: by 2002:a05:620a:a786:20b0:949:6e6a:e85c with SMTP id af79cd13be357-949ba997457mr6236241085a.4.1796043649177;
        Mon, 30 Nov 2026 05:00:49 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc316bsm1148021366b.56.2026.11.30.05.00.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 05:00:48 -0800 (PST)
Message-ID: <4adfb2cf-319b-4cb3-91fa-0c956695c32a@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:00:46 +0100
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
Subject: Re: [PATCH v5 2/2] pinctrl: qcom: Add Netrani TLMM support
To: SignKirigami <prcups@krgm.moe>, Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261127-netrani-tlmm-v5-v5-0-f60f7b45c3dd@krgm.moe>
 <20261127-netrani-tlmm-v5-v5-2-f60f7b45c3dd@krgm.moe>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-netrani-tlmm-v5-v5-2-f60f7b45c3dd@krgm.moe>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MSBTYWx0ZWRfX32GeFjf1lccb
 4CE960defdEjkvw0YxBdPjUisn707Nrsr1N8NOnllFT3kvlMrgI8m58sBhs/pzQGMeelOTMaGLH
 eyQotFHQ3gi9ib9CpZwJ19xTO2eERFCprf8ENlysrOmoySyNMH2crWr84MzFSraO96XLSSp9xef
 KzW3MII5l1e3FAQ4DS16C8DK6BJZNUf9daWH8EEiaIuAMkFFaWwcD67eprjLQHQ8oShZSGSVqqU
 H6XAw2Qeg4UTZxSP47lElLZ+NCuQwd4wK41CNoid+Lr+yswqEsj9kRrZedA98lUQJK8Fv/vWr/n
 nBcXh4lqv385vPZV05krbrj1E4sDPIBlqasLQqncuiVtImAaZc02YDTPo8HOB9OivHGZZk6L5/O
 J3da5Z3KDNjedOcdhHuFjB63N7rd0RaswHBsbPYDeEkdTGDnuL3uRp+XbiyiSRb81T9JPph/cmw
 vHBCAYVg9IYL1Ss6EjQ==
X-Proofpoint-ORIG-GUID: iwgy4LAwAEgX6FAuPrUiVmiOa9GtPXJf
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0d7383 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=L9TtxRHmsHhiT3p8ir0A:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MSBTYWx0ZWRfX+nsgw2PsnH+b
 ETg04M2VtB2SAuSfzSTxsjgdGI5ThxcwfnxmtxUYP+cX0jfxro3ZOToH5dYW1Iu2LEZ2yK9oMsy
 FzG+LdUeCI2QPX7nlT1QFf9EHFdYpNU=
X-Proofpoint-GUID: iwgy4LAwAEgX6FAuPrUiVmiOa9GtPXJf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300051

On 11/27/26 1:51 PM, SignKirigami wrote:
> Add build support and the driver for the Netrani TLMM controller, which
> provides 142 GPIOs, pin configuration, eGPIO and dedicated SDC/UFS pins.
> 
> Signed-off-by: SignKirigami <prcups@krgm.moe>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
