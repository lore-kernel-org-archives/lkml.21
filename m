Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825587;
	b=TOx5HZ6yiZg6Jjhv/IVRhQkjQ/SY/iZ3NbOsCmbHaRipIEcOEYXEJQrc8+UWpjcc1k5N
	 H5IAbvUW8sZ5uXwh//D3JZMEQ4cLEXJlXx55vU3NoakOFaxh03sE3RZZh6nrd6eo+pYS5
	 IZAhs++oZO+rPZcIA5hNLT+2gblVSdQF3EsLYIgjlCLL2uJReTrqAbJVB41dzUQiSDE5Q
	 pUynLn0vMEOMZG8lHcQ5luVWoy9ucZ7PVTIJI9vsR5smzBob8PCNYbGLnZTPpgsCqddzi
	 SUgtWbtCncDBTdTZhueKdnZCBjM8jO7dIBm9D8Y2Pb1dyTsCfz/qW92CibXjSlweAHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825587;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GEc7H4gqBJUGhmExQXRdqFpdRdUobBA8FifMp2GDGKU=;
	b=Cl1pJQBV63HIxWyHzTuFhsiNaVvoxPHH1YT+txiMlGjXWvoj2vOR5gAQbyNP7l5DTxCN
	 AsisjBaXtiqvpFfkUwRu/V6I1os8EUPc6YHYh2XPjHzC92e718rqkaV819pT5mnUXtjRO
	 q69hFFQ0l+20C5otCLLVyOihOjjLSum6Vrz3j6yC+eRk9/3fLhPtxdvpMoVeTaMLvV8Tv
	 Pm+Or1FzwBGpYnYoQ1Aqe/fXdKGhAOR4Cc8tNVdh6lDy7eaXkDlqd/fl1L+1tQXrEGBZM
	 BgwUSxKula25SXAQDLKyr0HtOF6n9ZCKbfXWJw9YfVMLRDjI6eCzubteG9jKgrElpnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lRoboP7U;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N5aV2uYF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C24B7606A33A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C24B7606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lRoboP7U;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N5aV2uYF
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASVJG3721480
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 14:13:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GEc7H4gqBJUGhmExQXRdqFpdRdUobBA8FifMp2GDGKU=; b=lRoboP7U13uqSHBQ
	mac/heOIVXq/asOiH50qpnysYRs+LLO9ME5O/mTv0R0c+mx2N9iFzwjONG/n6d31
	bEKS66i/LhmoNIp6EbzT6rdZldQgJNFqwjwYE74ExQD2nvRITictNsl0mLecaxwo
	ZW/qBQ8xcBuX7wozSdUk+k+Njxydp8nYm9ga3hgtRjifc2tN27utz2vQ/Y1R6AWU
	xNNcRYw395EgtKYP4ETm+oOpY2y8tnMGQmWYC/3FzSn1u2VKIvz67JD1YKcBWyWe
	1qr7vhADyfqSH4GT8n851QSiBq524cujQvkzAu0nVi6wmDIGzw6OOuQRP1SfXoKq
	fa1Jqw==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerf23s4v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 14:13:05 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d2ca26a454so21784137.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:13:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796825585; x=1797430385; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GEc7H4gqBJUGhmExQXRdqFpdRdUobBA8FifMp2GDGKU=;
        b=N5aV2uYFgarnQeQdLSdhLaXcULZUu6i2CqGUxT3IG8ReXic5E/Tgr2pvc9u/Q3xVIC
         EEIycRJw6Zkn40DNru3S3ISUtVfjCNRnubNs4xXrsSRvmJnuSq46owELis4Oo37Jz635
         Pp5+GT1dmJ9XA+3BpnWJ3c/EF0gGZAsK5a2lptLY3lwLHhkmjRZ+LNjYlLWx66eyrYIL
         EXIZHaIbLDiUC2fg9MnKmHu9JGEVvaHS56mMlIDMu8FTU6ugIBoey1LWjjvlTNpG9ChE
         zemLLsf70yAQNA7mf3PHUdJNoHfHUvo8Hn603jnRhsM5FZAqG5JMD5y/UT66YaSO/VVm
         fvvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825585; x=1797430385;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GEc7H4gqBJUGhmExQXRdqFpdRdUobBA8FifMp2GDGKU=;
        b=uWa4VmtjfbhTmJ6LzPkqUWxINX3ztbVUYFR7AZc+/xvUZRDDeZEvC4CTAAtIFQ3ecF
         4cZlMV+h0Ci9Ohppecxtu8fLSnj8e3+DIXtDFCsH5YUehVcwEMAIvTsJLcxZpje9umlw
         1oWZNbRTCBT7uyScXAjJ8GPIfhSCytiybzoEyrQ4n6qd3DXM9XLyAt7Nd+g8Cm/Bg00D
         E1ZfLnvfSj3l5cYrFetAfo9joRKaAm8C8U0+OnvjHSEzCFFDNCT7mYFcCm4Qq3fEj95v
         MXOGq42Fm9xuWDDyTuXsZr612EMqDp8VYNSef83JAIz7VEZVMgPoavNFlbiqn0yq5Zt3
         HUrw==
X-Forwarded-Encrypted: i=1; AL+hErEQbFIl77jnGLbbwGDMWMX+oM9qiU/AXABovEFFsivo0X3H4nWrFgM+tkxHGar8aA+uS7vGc1dBxk1W2G8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8JqjUxOucpZsDZkPGKf1qz3WBPYIg6R7oUoRJ+q3QNUgwYKEw
	0qeRcBokUNAENbQawU9LGRcGfP64eGvGxFR1HLBAm6K8LrX295kYwrZFDteHjbO5QF67sKY/pA3
	Gpe8hQpTNdRiaWfs2uZ8P/iN4PbQHXMEMvl7xLNio76niNj3A14uUtmoCmGsx+kqMmJk=
X-Gm-Gg: AZFdTZcvIxxsxoI66oxO8fXlp71EGnvdSs3NHZHl/b/R8M2CsLh59PX9c1XAV/ltBxi
	2NacPGLLVMGLU31CzyefF+HP0YBEYkY743vVFFn7utnuaI6M6zygwbsusejg1yisyB7ca4RM/uZ
	5pRFgWREUsV1crV7duZpifmhioiCo0oEA/PEG2MW8QVuVa3ZM8+v5pAfb6WKfgia0mlIqoAF1v1
	N6kvbKY7EQHFsaayza1dQCyJ7nv4Nu8PZu+Dbzrm1q39kTVwr+z8HjHcpBGCB6XClJK6Hsl6Nu8
	A8uAFh5mDkd0CZPyRZYOgsk3NL5jXyHxddWVff8m0N00qSvJsquRvkIRsNjYOB0H96fI3c95mBR
	yJIlsp3OER6f+7LfJXlzygWDaJPKwoTvAkOxkn/Yz4kXQ5hd1w6jjixtFahuYZA/fcDT2xw==
X-Received: by 2002:a67:f0d5:0:b0:7db:228f:226b with SMTP id ada2fe7eead31-7db4ff2cf25mr493902137.1.1796825584858;
        Wed, 09 Dec 2026 06:13:04 -0800 (PST)
X-Received: by 2002:a67:f0d5:0:b0:7db:228f:226b with SMTP id ada2fe7eead31-7db4ff2cf25mr493865137.1.1796825584276;
        Wed, 09 Dec 2026 06:13:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6665ea77sm727770a12.23.2026.12.09.06.13.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:13:03 -0800 (PST)
Message-ID: <59ee0ea9-64ce-4cd5-8fc6-83557aaeaba2@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:13:01 +0100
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
Subject: Re: [PATCH v2 1/2] dt-bindings: arm: qcom: Add Xiaomi Mi 8 family
 compatibles
To: David Heidelberg <david@ixit.cz>, Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli"
 <gpiccoli@igalia.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20260915-dipper-v2-0-cbade54919ee@ixit.cz>
 <20260915-dipper-v2-1-cbade54919ee@ixit.cz>
 <20260917-heavenly-weasel-of-criticism-1add6b@quoll>
 <b324f0b8-0875-457f-936c-89b858d082fa@ixit.cz>
 <0fd3e0a5-33f7-4bc6-9146-dcaf035c3ef5@kernel.org>
 <222ff97d-2c06-4c84-8234-8495602abbcf@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <222ff97d-2c06-4c84-8234-8495602abbcf@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: RKNGgNQoYS3SJ26wXyyO2qbWFkr7FgOe
X-Authority-Analysis: v=2.4 cv=CdOdd7rl c=1 sm=1 tr=0 ts=6b1961f1 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=-VnlOF3B9i587MYnH4UA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-ORIG-GUID: RKNGgNQoYS3SJ26wXyyO2qbWFkr7FgOe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfX/hvKNsr4n+0E
 cSGnkI0z0RwPxzR9cBy9EFj+RhDnrJMzl2BaoKB+DsHBzlk1wJcOhoCM5HfAcT9F570Q/I2Qtm7
 iSaNmVoIJkU463NAN1WBZ36w4vGTsJQILLgNPJRMXyab09LdqhgGRJKbRSrm5uHd1QuZevDd5X9
 erBCrMz9xws+qCFbmUXIcqjQQ7FNB49VG7kpE7xB0cOi9oe5ctst/Hj9h9g58+H7aT2tWJgLGCM
 gMDmBOsXkcAxBiGFl+egSTT0DSasQuaNA3JP/A1RQb3YH/lA839EehSlx8fyCs1rXax9vLVKfub
 ygQ9OIgFpH8uBCDFOI38BnS7AOf3j3JqX8xrVevEmM+AOUBA1flhtG5pCptFTkvCiCqw+Xfzoyv
 QLIkeKWIBx43FWG9juCXapOFw2bBnqK0cs/JcudklXkHT7GonO4gz1fbmvS4RNcgMmGJJ+qIgWq
 Ii/P8CpYpFlU6YjKW2g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfX0Po17S4Y+8Ap
 AVWX98PXx9bHREmKqXIuS0qZ47fvnafidL0YdWigqhhZIikyNIO0hq4ClD3J3UDJ0VHT189iUue
 EpX7jD0Z5ER3vKJJUMnY2lkMKOP7NE0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090053

On 11/25/26 8:38 PM, David Heidelberg wrote:
> On 18/09/2026 10:40, Krzysztof Kozlowski wrote:
>> On 17/09/2026 12:25, David Heidelberg wrote:

[...]

> The change would be such as:
> 
>        - description: Xiaomi Mi 8 family
>          items:
>            - enum:
>                - xiaomi,dipper
>                - xiaomi,equuleus
>                - xiaomi,ursa
> -          - const: xiaomi,dipper-common
> +          - const: xiaomi,mi8-family
>            - const: qcom,sdm845
> 
> 
> The files like (because the dipper doesn't imply shared base):
> 
> -#include "sdm845-xiaomi-dipper-common.dtsi"
> +#include "sdm845-xiaomi-mi8-common.dtsi"
> 
> firmwares would be:
> 
> -       firmware-name = "qcom/sdm845/Xiaomi/dipper/ipa_fws.mbn";
> +       firmware-name = "qcom/sdm845/Xiaomi/mi8/ipa_fws.mbn";
> 
> but for specific devices inside dipper/equuleus/ursa.
> 
> Would be that reasonable from your POV?

Why do you need to show this lineage in the compatible string in
the first place?

Konrad
