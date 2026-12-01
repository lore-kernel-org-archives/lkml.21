Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132925;
	b=tqwpuOoi3jtd7AHX68f2+O1r0//yIZ8si9qe7vTY8XsJU/aj0QfkNGN5FXAZZoIG5x67
	 ViByT3Ywi3vlwUnSlBJZiD+i4tMc2JySyl7DqYWmqxl0Hhihy5Mv9/vtbP4HTubCU0NCu
	 WzNHuGmI5zNY+mWw0cnoS101Vh8Bri2kR040XLXTSo75EN2Lywmob/7tzKtj2lXqHJGO3
	 +8GPszOz0s+UjKTcYi81r968PZLyhJUCpwOGVO8tOZgP2GqSeEZ6IIzJebi5/J2DLBa0+
	 GKWfiw44UmuJzPtoOvj9OuY448GFO+7IBEr8Hm/oWfHXs1sq8S4cH7E3GNVU6I88Rkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132925;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mH9L6ZyAQ3fIJ937qTg3SBTf/SuTMYiCW5JjCX4zaKI=;
	b=osWUrgeXVsCdh0llHdVM+PNJ+BUPIQS3eE4Y4GTAQ32WPa0tEArJ6KloIwalKWt6fY3F
	 LWp6Cq4/6NXRE1INnO1js35PH6gzq3qb32M0EpVDLnF2BWx2wEm2KBLq5G/kR8NQ8VK/v
	 Y9A0A2dFnC/gxZUyXSeLwqYGDUR61x58pmu4yOERa7mrED4JVWaXJx5MNNe1sAqrteGUR
	 VyHDNBhWJK+xnPrFpXGDu8d946hhMaCveFx9h8DNI/K+UCFGKqA79bWA5eUspF+MjecHn
	 vOiO2kkrzmHDrSpot0jr68fgv24TuNuGU4G/UOVOM1m6SF/1BBwpZeqOPobixmhdEoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LEvDReKo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HEBLbgbh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2977606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:48:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2977606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LEvDReKo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HEBLbgbh
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1XLF2471034
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 13:48:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mH9L6ZyAQ3fIJ937qTg3SBTf/SuTMYiCW5JjCX4zaKI=; b=LEvDReKoakjctlU/
	n5Uam41ghk/VX3IPJ118kSBaJlpouU/r0AUI5vGtL6ojKgg0U01UasJRXk8WIOo1
	TFPLHsfKKH6oZIXSF/eCCHFb+z988sJSvzy7stLp5ZrLgxI+CceALf74sf/8vsPc
	Ss87jFH87rFVZNEb3Dkg7CoQyRsdYTWB9KCtbQq8GfMy1potL6UYfsaiboDB3/qI
	TOYEGr4w4/93nOO9IhShIWeOtMByjvL4vBPvSRcHDe+B7/ff0nJammvqgyv0N8u+
	XJntUycXx2eHOmCFo6SZDi2gmARESWx15s2PUv73hKbIqnyR9vbAwJvw1NeegYVg
	F4h4EQ==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke33148-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:48:43 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-77f133855b9so411925137.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:48:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796132923; x=1796737723; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mH9L6ZyAQ3fIJ937qTg3SBTf/SuTMYiCW5JjCX4zaKI=;
        b=HEBLbgbhIlIq3QPcG8d7qwYKJoutf4AXqYdIsTy1lnfz9Bltvv75MYA2aBybHjLiNv
         lb3rF6LCEs0YxBFVizgXZHvm/5VMXOmsOsMStOPz2oUo6PylTgRPR+BaKwmSMfYOSg4y
         cePWRmAa3Lw0kPVzJOIZ/yTfm2Q9PZBb5FN/EJW1mwWK0o3QIfHunkLEFCrYmTrSD/Uu
         oEL/EW9ojh9AevYUD9vtC+8CtpsrrUfLRu3e0b2xBpPdSWrgbVBGFrNb8SEQBwmo1cQI
         R5bzrKMzH8QKNIpNE6K62GnKnLh/F+kIA1Fx6hsmA5XQxI7fmI0At+PSqFaT8LA4KIpk
         uYyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796132923; x=1796737723;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mH9L6ZyAQ3fIJ937qTg3SBTf/SuTMYiCW5JjCX4zaKI=;
        b=AZdN+FP0FBxWki9qq6ViWhONqFVaFmjoxZbdQ7xUMLcWzKkGtFyf9+uGJZ88pCA7t9
         5BC7qaIzxEt26vQUj7cPalmNFD97saA+H4CbLtYa5NaejVB1bTCwXUGN5Sko14+E4+p/
         vEyIKCckkNis+ohuNRvq4K7oyu8oewIFKFd8Ay+iEex4d8K+4AtcwoviM8lx3rWwSx54
         ozQD3Hxn6DNdyn5VXQbfduIWQD4scyXHBfP3SPpck71X18817wqNnRrcUkg9D4AJccIK
         qmWY3QAxmHkNjpcPboDB4T4FRroj8Of1X7mIxzmURa6eRizbCeERaLr2Pm11WKY42oJO
         uFkQ==
X-Forwarded-Encrypted: i=1; AL+hErHY9eJgESVYzf8vqQwbYRkb6u3UxgRoEc5IUvjof7aNlHpJusLHTPyLOyGqr9fLPtivQX28v5n5IgpVi8Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z8SP7ymbg6mBLvH1/jEfKJqob/EURIbjtF5PbFUgBoU3BVkWObw
	BUT4NkU2YiUQpYc4ZLjUYxQs8w/6zyW0p+VwItSS/2ZKhogNtCJRGzwA/RXruvoUC6lmaX1NJxF
	CaRkEtfTTXIMf63OMedlXm2A9HPW3V0cmHVx9FHd7cKf6ARR/PkSwo3mcwv+OHy+dIgM=
X-Gm-Gg: AZFdTZdczy3qQx5x7Di9OcdLh4wEQSSncfHqf4/P6TBtvoDqH+4tk0b/1bwi8LT4YrO
	sBznZaouAd+pAzLJcX+fZuHNhwG0Bg3zi1WQOxjZHXYDXeOy7baPuKFoqNXqKSDUkuPF/EpEUDc
	h2eG/BisJvbhzBEkga8KkqCXQpnLjdZ29cRu4Yh1ETMav9aUFl6rnoMmtW+5SfJ1I47TSAd8Md+
	KFD0J7hQW/S1ZSPKksJZhVCMwjdMNAs7CkPcxD2hj92GtsW65yIXyBhJYjyLauQ7RSbgus3vSm9
	TYhXhXZdLK1awAqM2ubtuutqKMjT5JYwJaV2AKkDLGMIbfOr7wJ5vhFiaU2D+Qgu1bLIrQ4uhd3
	2499mChWqUKGYqUCG9Z6vEtIY8j+X3Ux2DgLSJisE62ImVKBKbav+EYBG0PL9yA1M9nhyPQ==
X-Received: by 2002:a05:6123:59c:10b0:5ca:7731:d376 with SMTP id 71dfb90a1353d-5ee8b009d61mr26822522e0c.5.1796132922862;
        Tue, 01 Dec 2026 05:48:42 -0800 (PST)
X-Received: by 2002:a05:6123:59c:10b0:5ca:7731:d376 with SMTP id 71dfb90a1353d-5ee8b009d61mr26822488e0c.5.1796132922296;
        Tue, 01 Dec 2026 05:48:42 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aeca720sm1252990266b.53.2026.12.01.05.48.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 05:48:41 -0800 (PST)
Message-ID: <bce1819f-c3f4-40e7-9a37-1697300a86db@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 14:48:39 +0100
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
Subject: Re: [PATCH 1/3] arm64: dts: qcom: msm8916-samsung-a3u-eur: Enable
 external cap for MICBIAS1
To: Vladimir Bely <vlwwwwww@gmail.com>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
        Stephan Gerhold <stephan.gerhold@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261129001334.988276-1-vlwwwwww@gmail.com>
 <20261129001334.988276-2-vlwwwwww@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261129001334.988276-2-vlwwwwww@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: kur-CRI_fCF3RO-8dBzkBrY8CPWXW5aO
X-Proofpoint-GUID: kur-CRI_fCF3RO-8dBzkBrY8CPWXW5aO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1NCBTYWx0ZWRfX4extcT6HkbVQ
 RyPlaPvKiZR0CCInR8fEbH3evk0O3vi/JnHWMQaAR9eTypGP0ivzcsL0v92p2R+d93vqeRQIG36
 AZlnlzLp285fFNxIDBAdIE6B7YKLHg3SBWQWDznSDTTDYfkAXo1VtM3sWxYzEPggZiFupN2DON+
 KCwSwqd4yyubCYxzxJLY86W/WjPyMSyOnpu5p3B189vU4Si7ROr5p/giTl8+K6zrXXC4VIMRtFq
 tgpx2IyqwwiRGpL6zTTBSud5194i1oj4lpOVbHrz2I6w5JbvF/iYbSbCMPDr7k6YKQ+mqqPi3El
 Odu8ycFx1kuf+8KzUpMH5AeJdGdQA7DlgKuv20SV2jRV0L6iZliKeddwrATkdbappYXnILJUFB0
 A5Ofm8JRyFG1U2DbYdOBGWvp32OfLULTnmyZ1v/D2uNRO95ZeRYCogOoKaew2L3dym8Te+95sk3
 HbPyNPAKmUGRS+IzgIg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1NCBTYWx0ZWRfX9YXT52eWAEaB
 Ulk7xsq+WFi5dlqhdfMJ36uhTpDaoS/T1HfM1nA1nReD6+t1IJ2JMOSXPsx5L5R1RomOi1eT52P
 KTYyb6xhguXiTKEGmK7AUySCbJzJagM=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0ed03b cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=U4I-awG7RyVy9Lx_oC0A:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010054

On 11/29/26 1:13 AM, Vladimir Bely wrote:
> The Samsung Galaxy A3 (2015) uses an external bypass capacitor on
> MICBIAS1 (matching the downstream vendor devicetree). Without
> qcom,micbias1-ext-cap, MICBIAS1 noise drowns out AMIC1/AMIC3 capture
> (noise floor ~1850 vs ~55 with the property enabled, tested on
> SM-A300F).
> 
> Enable qcom,micbias1-ext-cap on &pm8916_codec.
> 
> Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
