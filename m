Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908555;
	b=AR1pYKLz8ihicHvSvAmanQOhU8PYD6De+sGh+wzOqSk7BpRTFDCoF3Ny3R7n7jGPU/4u
	 JB1O6TJlb3hoj7fmVRzLRWTeXGsFNjaxwqX93NWu1GSy0MsqW3nhzWsUFVwIblYWXQ/R9
	 cTMZxstWc5KWXlpp3xnnEohMu2XZwQt8s83eH5BaRZAh5zwZpspQP41EoDbszeYfk3B8D
	 3+7VyFrK8i682buCiHVLTzxMhKFPkFVH0XtRSwib8XPyhgy2qFWmGyO6ITbh3z/Bph3A+
	 h3DKChBQx5d1KP5a34D7mZcOe2OlvmdmnJQQVTJdgqPi+gu5Y6KJ5Z2JbvFehqEYypQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908555;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DrdKc8sG+pRn1ZoMkejKfBR+qO/dyW1iVU9vIlkFzew=;
	b=0HYZYL9RSOSmi6aFYume7pKyVXyarxOHvhCzTiTZj/QO/QPoR9BOgyn5ctbLN9ar7ubN
	 Lbklq99aSZUBi8LHuAV1B8iN9oaJm+NB3jSS10BxcqbgT0QrjZisRrsHKJc25LCp+xbiK
	 sL/J3n+EGMTnjHoLmSvCGCsKiGHUVwDlrAdS+ANZ2ddzqwEBWEa59ICCHXfw9zP30e+BA
	 hkYQrTI9upLCHx/D2BlFKlKoNUcG/6qoqZjlb0yxw5AR4LYlcyIS6owcE8BoXejHxPUG8
	 UfsYFXvXdT0XBiibtL2/lLwknkIuAbxqZL18iyAE0S/GqwzZ3kAGRvKj7E5hSvUBtkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DBaMmGt1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YkY7zoMa;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D8E4606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:15:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D8E4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DBaMmGt1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YkY7zoMa
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7OCD23749396
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:15:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DrdKc8sG+pRn1ZoMkejKfBR+qO/dyW1iVU9vIlkFzew=; b=DBaMmGt1VAeUa4ny
	q/+KCKAETL2Phbxm3POhKBUDrGW1I9vA0JAyZtc/9bFKUqzmlB8NKK9oWXSu7yuK
	vBEstrH/K+l3zEPryhhK5CxrwruCKrBozX8Fg6yWJcSxCYV2mgp34KKtNnvCyamu
	fhFe7vNZQQJNS0AOiip8vqSnrQ9vfDk+zzMVuhgSnXqbVEatBdF7pDmvT1l8XVbW
	Wp4cXrbqSH0dbFpLWwNHKmBTm1ReZYNPAbJMm7jazrJcPT+yZ0Dgs2tt+r+ycONg
	tR5/g1MUAC+Jqi0/wCeQrmAMEp9z1DJITuyPSROErwIq07OG+BQ0EcJ3srvONh8b
	WkMUXQ==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnph99p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:15:53 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-990758837bdso27615241.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:15:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796908553; x=1797513353; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DrdKc8sG+pRn1ZoMkejKfBR+qO/dyW1iVU9vIlkFzew=;
        b=YkY7zoMaJ5CCGnXeJ6doLaEco68WcvgnSFfIjhKI3bjl2XKxcq1gCaL4TfNaP1i95W
         NBP2aNcr/x3wwgFRKYT9zyNCQoBfh9BblpMy6tjI8tBaMkpkMBia+1wU6yk+hMLllva9
         p3KJUwcQyfgRVX1PhbHedqGrRcV6U78uODL/V/qByfj5lfP3VGiqtezoJyXwWdZ0v4ek
         vsMFLdIWV1FQ26uUfRqApgPN9V8MphuS61Ae5U5y0LOsSE6B43AdP0pjNzzpxQ5qeHN5
         ADAwV9d/psrStdB/J3jMGYwG6P0RCJKxue6lQ2MQll3w1NxwAhbpf+a2W5Blat/0jCIx
         Mbhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908553; x=1797513353;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DrdKc8sG+pRn1ZoMkejKfBR+qO/dyW1iVU9vIlkFzew=;
        b=yIadf45Pgg4uF1JLhkzVNKIyfFo7dYBXvi1Jh4OpEgHzl15SwvKjA5UsSfY3UQLdZV
         pjGh73rvcZkvBlvfrOn2BtKnRi/sFjpcXMqqmFo+Qonbtys7gNu74dG8fziBFVL37uH1
         otOP7xk7Y16gl6KXlZ7T8L9lAEMZfNIZvg4UZgwBUtHjTDHiRi7vKFag5JaXKqn1H8Dt
         KKlVI9Id4W6Xj1lYGznv7AQQbVREC+LmTEDo/mSvjOGp0iR1vRCyDFBYrNYEvAq7jcX9
         yb5H6hQTlU8hki8xo+HfaFjCGeo513K24MH5f5kcrMCmCMzq7ScoXbBD1koX+ABcMjht
         t+UQ==
X-Forwarded-Encrypted: i=1; AL+hErEMDn/6Ur4ldDToWNySkBfdr0Vc/y5iWeHxCynukeKUarKZY3Kmf56U2tIJPMG5WDrwqW3Pz6/1TKAXJE4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGySAjPV/MpjPQIhaI+S6+c4C6drPmt0q61QfN3WDAY5hrNXmD+
	kSpCyRmBSfMUbICTdnsgh3zEV5mozL4Asd46FSPwEtbcH3nskmlQGW5hgTnF/btJnyRskpevOJD
	scDOIgc51JvOQzloZD5q/Fxl8/LUZGt9awJLjNp2UEtsbvaJHEU4Wj8bSCKswAoQBCr4=
X-Gm-Gg: AZFdTZf547R0c3ta69cpPVzlDC9e4P/kkRsd4hLI/AhLPSmaz5sS7crDO+qWDtrIJil
	LNzXAVoKm2c4+D6nm9s7DhDP6NkCBhbuY3F9l0EEIgsz0QcMHTIerM/h7K3C5m4pxajppx7CuDX
	iTh29Pa24BDRegn7w6kz1pKnUf63B3EYnIvJUIDIx53WMo7U6hecb7f0vcnsO4NQsq011p3lvhI
	KXpAkTD0JpS5Abesm/eNFIE5n8rzG/RcI6tCQqVEL04Cy2l4A0ArZPD7hZul8yX0GiP2XjmUApD
	N2BtC2QnWVmd33Fq6nnxN4+J20ZFTc4rHOvJhobVvBOyLFT/b1tm9JgOLkb4GvKPij4DO3CXFWU
	1M75TlVwBgwliQraXb4He1w64t2l+RGkBXKpUyiffX6NmM+1DEvrZ81IdRcH2x58OwKg0j9Y=
X-Received: by 2002:a05:6122:266b:b0:5f0:3828:11f with SMTP id 71dfb90a1353d-5f05660df78mr2653026e0c.2.1796908552638;
        Thu, 10 Dec 2026 05:15:52 -0800 (PST)
X-Received: by 2002:a05:6122:266b:b0:5f0:3828:11f with SMTP id 71dfb90a1353d-5f05660df78mr2652999e0c.2.1796908552160;
        Thu, 10 Dec 2026 05:15:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c8dfbfsm187541766b.74.2026.12.10.05.15.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 05:15:51 -0800 (PST)
Message-ID: <7afbc9c9-6964-4987-a4a3-d8c34b0599c5@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 14:15:49 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: sm8250-xiaomi-elish: add BT
 swctrl-gpios to qca6390 PMU
To: me@dawidwrobel.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Jianhua Lu <lujianhua000@gmail.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261210-sm8250-xiaomi-elish-pmu-swctrl-v1-1-09645897922e@dawidwrobel.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-sm8250-xiaomi-elish-pmu-swctrl-v1-1-09645897922e@dawidwrobel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1MiBTYWx0ZWRfXwD5Fe2oFC7td
 9qLoZmwiq7N6SKiOzfG74kAhyxYZcAO3/d8L7jMuvDt+FCnJKAgCOhEY8GBTXNfQZ/pFDGfG/kJ
 J4v9XHgWsS9xLAqmMyKd/EEtKM3Kxyto9atOzSviEmSOSW6rpT+1i3ow8cpL2rJQYvKdMfOuI90
 cjlR5O32AXhIR8x3KwAn9JCqRxWrrLMImXcvcHegQgYwnKiO4Ztu9dDJi6kvB7+FyTntzDR0snp
 96mVFlwsaBoWNOBSdgzONMU0idXzQiMKox5G49kg9bTJagtwn5IwpoWtRT+riZHZyP7IZZ0WvsS
 F0MRsjdY4/n41k6BziE/hf6Q9wX1KDAR3tR69J+TYHDRT/AxEUgnkPlAuqpxZ4lA0p5hSkJU++A
 kT2Q2V5/vgHTsxu7/1slwyApqTXYgcTbjd6v+X22NgW0R1VAArXWE7WEJ0uHr2deHV4szEnNqf8
 LvIXoohKAcis/BSwLnQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1MiBTYWx0ZWRfX42wTyI8KhVUq
 jUk71io/gPx0/TJJcxwvI/nVhMPUBe9b3r77axbhgiFqft3Q2L3U0Fhd0I6YO+4oTqfJwva3Eig
 zJ2RZITwKNkB5lSE/+xM09ZUfji9BIA=
X-Proofpoint-ORIG-GUID: oaVTziDeRmVsvg9hYNVT7GhlN2Q-vlcq
X-Authority-Analysis: v=2.4 cv=QtbLTlyd c=1 sm=1 tr=0 ts=6b1aa609 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=br21HGidAAAA:8 a=EUspDBNiAAAA:8 a=0SEgsm-Y3Fq4g8QQ6cIA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22 a=rq5_1Q1BYlbxkLLkNd_B:22
X-Proofpoint-GUID: oaVTziDeRmVsvg9hYNVT7GhlN2Q-vlcq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100052

On 12/10/26 2:11 PM, Dawid Wróbel via B4 Relay wrote:
> From: Dawid Wróbel <me@dawidwrobel.com>
> 
> Add the swctrl GPIO used by the qca6390 power management unit, following
> the vendor device tree.
> 
> Signed-off-by: Dawid Wróbel <me@dawidwrobel.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
