Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419103;
	b=AXbjGncnKkxb/SedqYRUgHxSP4L1CZAenpZlOFH0mlSdfhAyXUVw8CzLDmwheIkU5AOT
	 fFycN+r0uAV5+q4fjwKk8+WXbidtSjiN1BuXTvu29USa9NuSQBgz0mdx5qQK6qI8CI7G/
	 WKZA1DRgbkLkzm40iobTANkAtQpd8Nur4pTJDrJ4/qD9ReVg4vYWNEs9fyrwlp4SOEaHT
	 SAYzhZ8YFiQGbxR0c0mYsfwvTzjVR0VBR53Q5Nf+JC6HaWaV5gW3ZVZRjwUblDRw0jvTY
	 w3Z/r+wA0iDyLybfNTi3V8+XN3aaTo7Qs+9nqFRbOppqQ6SP4mUlJovD6o9R++pWQfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419103;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fFILUVRNVhljB4YrH6bsR9qcvNNb0/ZPAYD/R2QFJDY=;
	b=qL0AM86t82IFw3LELV9TyDJZaLErHAv0N0WhNyvtJ3wIxOJhNJf59kWIUWxUpPN5AyRS
	 650xomLB77ihXXHlkKnPqnrpxEKV3yff7tiWsn4eoWRavQeWHV0egTbB3eb05vPQweqsW
	 9HXXbxr6IlIZyxKx44Njn2ctvbsfAw+F+VUPw3GTioQtOhBTqF1atKGGeCyEUq4z+0zpK
	 yqDkUSt43NlkdDTxEofj+iksU5e3USRD2LhaOevYHK8Qxd+Nm/tkMldo3RtBjTo1drlbt
	 x9afk97Ea9hXP/nGsv/em4lQ2FHPF7lHkpz/9UsF3JKwdxyg9lFFreUBU2e1r+UKsCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PK5rj4Ie;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TNjfGWeI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67B2D606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:05:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67B2D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PK5rj4Ie;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TNjfGWeI
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8Bx1J939801
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:05:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fFILUVRNVhljB4YrH6bsR9qcvNNb0/ZPAYD/R2QFJDY=; b=PK5rj4IernxL51pr
	Jw/oVqPg6xJmmaRjCM75bYEug6xdm0Mypn3AwLqNJBbPzwVJ5Iatardeh86mT8bH
	dzU8oKSrlMld3L2PwrFMyppRJiu6nEd5YmVFUX8eier6EDPYvm9uH6rWTB524aWk
	Bvu9TyRcvQSyPI5sgk4+pnDR1vMhNu8qDRxsajQ92Zo+Og0oYmgoi3tgae6KsHvx
	PiJGalWe67IHHQF8woJ+121Now+plcQS9vB7cN4WMbFagkCRWNVEP0dZ+Nzk4rpV
	x1x8jCe28MoU8gz7smfLm4JcMhb7WdXeHwje5TBwtNCsCQoNXG4EDc42IVeTXFZy
	sPtN2A==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp5bcpf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:05:02 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-550b1b21674so3126161cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:05:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797419101; x=1798023901; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fFILUVRNVhljB4YrH6bsR9qcvNNb0/ZPAYD/R2QFJDY=;
        b=TNjfGWeILYPPNLd5yNqvWM8t3zsylTf9wKqaKhioGE0rpW7P/26PtM3Yenr7gqTQM9
         2gDAmh3pEI/qoa/qMK7j/urRn0Wu8Dy01hAkQU/WJBVp9sO3+O4m2+7gC4nyEfGKN/8b
         t1BC4ZR1tlGGl3IUQP49m1roQTi+ERpNYfjmRHWjB42Q7BIaT05Br2BZNHbkohCcvtWT
         xIoxtEJ4XygjdSjYQVUJR1bwoxB9T9Ju1oYNxlSXLLup6tXDTyeTCXzbpjbxDOVf7Alt
         TiX+9FGkKbMavw83QRvSt9MyhYN6BW6IcVxUjtCajNlZ2U9tgJ1y51MJ0ET1ftloVFs+
         F2rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419101; x=1798023901;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fFILUVRNVhljB4YrH6bsR9qcvNNb0/ZPAYD/R2QFJDY=;
        b=sXVUgKLp+sDDqQ+U0zMt6t05RkTgHq2yTRwQSZdSmsbl5VBQUyRLZo8/96FOQE0xBl
         E+HS9mPQCCtZoCljsvJtTISUWxt63lD02hvzdu6pIg6uX/n8kJiVm04CFPMrIWwr615b
         Mu8kc3dPoJXoRu/0QUl6dVIVEF3CCtuKh7XUvDbAG7rJte/O2D3Jk0h4tGZZdNH/TEdJ
         Lsx1vzZaOX136mZvFsXIk7Dar8uDPDzb2HK8T1X4HpRnsiefhmkyM6+687jeikBX5Nae
         jEwsKxkVv9+KBQqXyV7DU8XV6Memy44hciE5MhUV0ijosOMo9z9+tntY0KMdJ3cFV78H
         s3yg==
X-Forwarded-Encrypted: i=1; AL+hErENAlW7nmeieKASdQAarzztX/cHYgZ9MP8JiwvDQRxSPSkdXt1bKyvhBhjNjGpAPoKisyRCF/cIIVjkar8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1FCdSANi2TLq50LRC9U+RB+zOB5Vnngw44SCiRoQzAGrT9Ezk
	tBk6A0JEIvtWvGJxU2miEB2wB0/vOjznau2ScgqWYjX5eSG3zwSQXgm7pVQVSpNxr1DdoAWiZZx
	cZACkM9LASt3Ft1ZIbF73EPUBzMFzlWdyxOLelITNOZ4B8P0YjQbh6yIUkzUyOMAJMbs=
X-Gm-Gg: AZFdTZfEEDhm7xCrygXMHId6fc5s6O3ul/xeJcqsgwklygNg/gnZi33qU7e4aNwyds3
	YUczo1IIiHLL6mnp2IlUklKkRzstbxXSrqAc4FkHzX8ovcM0kmrXtzL8nh9wSEJ78heGdkBcqs+
	Qi3o8ehADX/rDpHC7QS2ENiORP5Ke9abNGiassk+u9MvVhY7Er0Rhc7JZPmDrqp4c5dLTmdaZh/
	2DqtqSpITjEs+FOrzvS9IOLmlB8e2eGZVRkUeRehqTZWcNu776eMuhlkG3C5Ohe+abH9xiQLCAb
	J02owonIpgHxlIuOEsBh6pSQCrqR8sbPEYg4mR7DUCC5EkGXN76PlqVzkbafLHzBkMQ02rP0IjP
	n7GP1L+hs/HVUSlI56Klht/bzIo6lVeN+4J93Qh+weHnlnHUBZRj9TEwLazLlN6RXWm9JNUIfP/
	+5gGYEuA==
X-Received: by 2002:a05:622a:6f03:20b0:560:369c:1a62 with SMTP id d75a77b69052e-5603dcd7f59mr38046371cf.1.1797419101246;
        Wed, 16 Dec 2026 03:05:01 -0800 (PST)
X-Received: by 2002:a05:622a:6f03:20b0:560:369c:1a62 with SMTP id d75a77b69052e-5603dcd7f59mr38045741cf.1.1797419100632;
        Wed, 16 Dec 2026 03:05:00 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb1a2csm68025166b.36.2026.12.16.03.04.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:04:59 -0800 (PST)
Message-ID: <d8a8bd3f-2c21-44b0-9387-a4bd91bc2da0@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:04:54 +0100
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
Subject: Re: [PATCH 00/12] iommu: qcom_iommu: implement support for instances
 on MSM8974
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Luca Weiss <luca.weiss@fairphone.com>
Cc: =?UTF-8?Q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>, linux-arm-msm@vger.kernel.org,
        iommu@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com>
 <1a469aa9-e4c2-4d13-b544-104f4065a14a@gmail.com>
 <DNKL9N72PJ8H.1NHBYD5SQGLCA@fairphone.com>
 <DNKLFLCVV31F.12Q4E2JOYZZ07@fairphone.com>
 <DNM1AVCFG9V0.1LQ7HV18BSDOL@fairphone.com>
 <8ca2cf12-82d6-4dd1-a426-f9ec29ae68f6@oss.qualcomm.com>
 <DNM1Y8O2Z2UN.2WPZMZ2YEWZP3@fairphone.com>
 <iyus27b47mkkwmaycamr3o42xrbs5us4br57k5mzdov22pcnvf@g55sx7n7d4po>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <iyus27b47mkkwmaycamr3o42xrbs5us4br57k5mzdov22pcnvf@g55sx7n7d4po>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MyBTYWx0ZWRfXxH8F4lPwjXam
 0r7u08OYs4ON+71nKQUqWWvXYG3VyMLTOqcYm5c1shJvy0XGaMeEA+MFCheHrCHjN5TiGvMdpGR
 Y4zwxAvr03P7gIZ74Yio4O2iy8U8kBU=
X-Proofpoint-GUID: 7IPXfPl0pKzeUpxYw6BEhFvN_u5oxf4L
X-Proofpoint-ORIG-GUID: 7IPXfPl0pKzeUpxYw6BEhFvN_u5oxf4L
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b22705e cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=mpfPiu8ox980EHx7jnYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MyBTYWx0ZWRfX+uSMomdlBr/E
 moiv2n/EKuViRVq2nJ4yT+DZqiAYYGM0DukP7AMVit37DavXi4Vsq+ZD+L7a8Yhy7p5c1SVEcWv
 Nu+q6851Q4XBdmlHbUdZR1OVc8MQKchz/KkBkj/Ii+2Vk/eTUvaqxuRByT8afUr5g5NHFsmTtWJ
 01LL9+SaYIkVNmLj4tPFPbQ/5EGBsCBHwaNq5ywVO0BpWGNLAJKcVzhwKAZAvuRj7WqN0Op8sPI
 EbR++DYVbTxABX3vrUxZtpYhJduEvESSz8585vC/2cGewxCma9cWK2DcucfnOOxVnbA6M2CcX/m
 GQ68UtWnN4FeQSZkHTnrJLQcDNylWjUXuAfzccwmpiVDtqaxBKGnyMu0bFNnnB7fiwaEMEZiKha
 DdUdq1HjUvoRgOT7HExGzW+YFR4lfkLuBiw33sQHWCV2q/wb15PabaiTbp8WRnFZ5cers0JtAZe
 NbvL+6EXjjEur73h/Ag==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160043

On 12/16/26 11:33 AM, Dmitry Baryshkov wrote:
> On Wed, Dec 16, 2026 at 10:33:37AM +0100, Luca Weiss wrote:
>> Hi Konrad,
>>
>> On Wed Dec 16, 2026 at 10:23 AM CET, Konrad Dybcio wrote:
>>> On 12/16/26 10:03 AM, Luca Weiss wrote:
>>>> On Mon Dec 14, 2026 at 5:24 PM CET, Luca Weiss wrote:
>>>>> On Mon Dec 14, 2026 at 5:16 PM CET, Luca Weiss wrote:
>>>>>> On Thu Oct 15, 2026 at 9:59 PM CEST, Michał Szczepaniak wrote:
>>>>>>> On 09/08/2026 22:15, Dmitry Baryshkov wrote:

[...]


> The bootloaders power the Oxili GX GDSC on and leave it on, with OXILICX
> off.

:///

[...]

> +static void mmcc_msm8974_collapse_gdsc(struct device *dev, struct regmap *regmap,
> +				       struct gdsc *sc)
> +{
> +	u32 val;
> +	int ret;
> +
> +	regmap_update_bits(regmap, sc->gdscr, GDSC_SW_COLLAPSE, GDSC_SW_COLLAPSE);

regmap_set_bits()

> +	ret = regmap_read_poll_timeout(regmap, sc->gdscr, val,
> +				       !(val & GDSC_PWR_ON), 1, 2000);
> +	if (ret)
> +		dev_warn(dev, "%s GDSC failed to power off\n", sc->pd.name);

Konrad
