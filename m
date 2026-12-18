Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600062;
	b=of/hR21o0iZAWWhqXGQkUZMQNNDPw5ip+//hS1DorcR4fSCr4x49iBGUL0mMHTKnHf6H
	 gaxToEW48P8ro/bwYq+VhmHsgu8uKUz+ZCJH4UDVDxlsme5YpLu+mX2mOsNO40h8NRf7n
	 GrSEGQi7JmgR+qOtwM+sAPVy0BHnMiRWc/Fpb+TQqE7rnAsfXm02FP5wpKe2LGwFW0+fs
	 v/gaIXIj62/zn5/G60bjA51BMMrD1zaPUX3EDM0nwoD4gYywKLLUbFShSKkjtbQvpZyrH
	 yrC4pdqI1E+JIRQqUwe01iXj6MSqEnznhn8nCdKmyLj7qnI7J+ds6v7fjuHCBeVuYgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600062;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uoGMYMW1hkGBWDgTYFrEByOkwfI5GbTTrQ2BSHLOAv0=;
	b=UjccBK3elVFtYfVtD1JfbfGTizoMqRmwZ0pWHVrMsNR0QB/YT6qOAw84ahDT5rxTAqLo
	 fv0n6t5bDU9uMx04+udwKOnUTjOIxQyW9hK2fErhGQmKZE8N90RQ6duPsgjBWs90XQedJ
	 6tXJqr1PRSasUtgssfDwh6niaDSijPjXGRu+L1ajHLKS/wwlMMJGon5FCu0aF2Tmx5qiP
	 AWFLrpHeuBkIV69XxVPhlzPuGSHgXhs3gbb4kugnAildQKIZNOg9mZ4KmT5IPGKk5q8yR
	 UnuMryEfKgLltAXWIlpp26O4sFSSfOwes+ovp1HtBL+WWxfXI54pmzogm7lZu3yDNpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p2PlX+Ve;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cARHhT+x;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1169606A339
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1169606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p2PlX+Ve;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cARHhT+x
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg3uI1084193
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:21:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uoGMYMW1hkGBWDgTYFrEByOkwfI5GbTTrQ2BSHLOAv0=; b=p2PlX+VeIaqGn4YX
	/6QsyPCMX7Sj4LmJJawSLvUImVC49CJ3NyFV7nuLJEINBUjWqj14Q33ZdyDX/RBF
	Ak3yu4N7PzcM+71jYB6GwN8D8EjD6SsKZ8I5JNcqLKHahp3o659mt61XTKcdvwk+
	APfpy4TTIXcEUfKndLFSOJlU4rDdJvuvL7Ae28ZHowG0FYIGCbVfzDCXdxUWrGFV
	bK5fXJPLq2C1YUJ7PZtGSqtdN2zk0KU+QX7ezVQhawwhPboA9xj+0UoMfgjAfusV
	cZoZsS/3O7D13xHT0CHXSFkO+v5qDBGkVNWYZ4w+xcKVT8vlcvHylRrjMCf3mmQY
	J/kJ+w==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hbvbx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:21:00 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f17b5dea10so95793e0c.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:21:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797600060; x=1798204860; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uoGMYMW1hkGBWDgTYFrEByOkwfI5GbTTrQ2BSHLOAv0=;
        b=cARHhT+xblkLHG0slkR+eSkHnHbVND84n7WcLBo+Jcte7GJiCBupmxXek92kYVPCx8
         96/K6T53Y5nxtrNFkfIsPHW/KnX7vGi1f/hrjH6Suo47Wlyt4t5XRf0wrNISEZIDc4SZ
         xwTuUSJoB0bipoBD3gvQHH+F0+v/yAKQfFsVclsRQFyz1yAjJWyop7XNFKHqlel+1qh+
         IcnN89kO0SBbHSMA4EpYdzInCZbnOOa+vxReskLV590J8jTASNOwh599snMW8usLYO+q
         CcKUIu73iJl4O5a1qZlDxUkMGeYlzcVQDedH9Hq0KDFHXZn0rtPjlgqdhFb0lQ+f79L8
         1/XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600060; x=1798204860;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uoGMYMW1hkGBWDgTYFrEByOkwfI5GbTTrQ2BSHLOAv0=;
        b=lUU6zeZTKBnU8Jox1JBi1JTrdpmADyCf/2nRpiAH7H/XPmJjc6KdvgZTcjl3/YXApI
         SvzNwxhCQtfT2AMKLmktm1E8uslY+Di9VdJsfwTnIBjCM4PEoJThrMoGbu0ao13SHbPJ
         e8ySI2+V61s2EvRYUh9d2THEzY9B5sel0a3teC1lJiDrL8hZ43Yw6Jrx9aZ1w9nXFzCj
         L1WCJqHnrtiQd04JOvQiUGBVcANabi9TovSIVrepWPr/wmpJf4yXijzPTv19gJk174ar
         sr5zLY9LXNhXs2mOyTSRFPwKojSEse4hNHGsByhiWZ5y5JofTUyGVBdvEP5PXNaBjG0t
         okLA==
X-Forwarded-Encrypted: i=1; AL+hErGfIYL0WXQDs6nbYKqrJSUwAlBZDXNU4h9U1zhky1b7vDDZPMrvjfDxA4mE+E7ydj3DdHD/gvDnxpVCz+M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNCPfUg5R2Y7M7xupcmTNOqSEv11nr0MTHCtFpQmu+HD2efCv7
	ckHmoF25sGXqM6wFxgMdGZCcchWuHvPdSUZnMd8fNfRp4Ku6b4RcoPMrgZWRnBmV2J4YAPqTqZr
	+7HAjuUQ68OxIkZ942+Xy7i95KCBtE8jdZR/GcVAvFdFm3enkF6bgSkja+w/J14yeeYM=
X-Gm-Gg: AZFdTZfMC5PilyD9R8XceaN5m1HqzTQx0LNEYd8KeX5oeYadLKDjNU11cHog5548zlG
	u7RmQcE8FTD486fgFab5X/EAGQexSrvoRx1aViwZ79Zc8v6TsoY0daleoe1X0RhWriWvNV9ef9E
	kAwIuYa/f0KtWF+S5gbHb5C8qiR2xsySMHx30vJhgoZIwtfLoJqccDsaqP/MzhmAmQFxMlaxDWI
	PE5SXOORYSHOHQHOZTgp3JY3xLE5WLxMNALF/nHgCn7CLNRl94Dx++mj1Jw8tNULciCTa9/o0Fl
	MUsR5PJaAktvznw3ctWVaIZng3Vogr5MDf6m8LOHb8IWe5mHvO20imPEfSCCqIMHGfdX5kNtiZV
	RUoQ3bj7gBdDLN7l/sML/HytnQsqOQnM9xehnvCgLyTZzEqw5z1sc0ms/K1HHeCNz0uf09UJSJ/
	XEGL9bgg==
X-Received: by 2002:a05:6122:e004:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1bfb8ed05mr2786895e0c.5.1797600060230;
        Fri, 18 Dec 2026 05:21:00 -0800 (PST)
X-Received: by 2002:a05:6122:e004:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1bfb8ed05mr2786860e0c.5.1797600059679;
        Fri, 18 Dec 2026 05:20:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cadeb9sm267971466b.7.2026.12.18.05.20.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:20:58 -0800 (PST)
Message-ID: <b44270da-035a-4ac3-b589-ffc420f2c682@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:20:53 +0100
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
Subject: Re: [PATCH v3 23/23] arm64: dts: qcom: Add OnePlus Nord CE 4
To: Aditya Choudhury <mail@inferno0230.in>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Srinivas Kandagatla
 <srini@kernel.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Krzysztof Kozlowski
 <krzk@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
        linux-mmc@vger.kernel.org
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-23-33971f121835@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-23-33971f121835@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfX01tkNlZd8KEk
 6EL19lUhg/8gDT6/vS3az79+w2W+eDTuzdE4WuqvvYUcqsm74aknmhAX7hqUcc9FBBHi6gGDW0t
 fHUYkbyS8Dvj+Jl6e9r1DjIa1BHboapE0yIjoLLCyAi1sylSJqtP2EHqkeixvPVG41fIBM85nQU
 zVwgVp1XLtVMJFeGIW9WUnTEbNSEs0DC/T6gd0kyDM5+auOJp/Mf7KzcblTATmKCWlsOMtycYG5
 u4OIUQ58B5g64OMaTK+Ns75/MAxHU7W4jFVUzDjoi3RXspfvG34eNWXrGaFMPZL55hgdCXuYvHm
 md6N3FHipkIZaVxS3IFVeGneyuMoJDj6BEuOxbbFsvrATpBFcC6Edxukc9osW3oI7dtshI/aubA
 6JTKVoA2oZaUEz1gWHRJVN1GRYDfjgthHr4cOHTkOxp92BDhaqECU0LOWbbvsY7wLBPXzGmE1x7
 1adYfbXuNhL7GPSGiVA==
X-Proofpoint-ORIG-GUID: QVQ6WqTnxoEaaziEWFyr6LnpXiPGQkRE
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b25333c cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=nBubgT0UH4RciWPBCZAA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfX34DifWKnoWle
 koyyhjVRU2NPn8A6JfVv1qqYJ92sx2rGMoKZT39Ne+JEELttvNosL6iFpNnmlfPetX2PPUP1tU9
 yaRJ5lwMrrqpFj7BQxtqOi9aLYxwZSA=
X-Proofpoint-GUID: QVQ6WqTnxoEaaziEWFyr6LnpXiPGQkRE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180053

On 12/18/26 1:25 PM, Aditya Choudhury wrote:
> Add a devicetree for the OnePlus Nord CE 4 (CPH2613, codename benz)
> smartphone, which is based on the Camano/SM7550 SoC.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
