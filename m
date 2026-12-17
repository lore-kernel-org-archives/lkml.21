Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502355;
	b=AOB9aANBhER81sN+1WWFHVhdhyRUDG/uacwZLvrItsuPOzXsqOFNijNiFoobn5k+gD1x
	 my75lIJB5SdzOryNS/Z5MbTy3NBaFDdOR36xE4stp3UrRpo7VhltctzaA7RmiYoIIMrXa
	 fHD/ke9BjgLxFlElMc33Gp+hi7tnc6uw/vU4USuu19AYv1Fz/Wu9MaFn2fT3UjB/tZagw
	 luSEnrZWVFvCsCArzlSST7xoVVjIuYbe2dN3EoBOJ2DhHGaomrOYk7+vK2V9ep8SXGcu7
	 5Mo/X66/Giwxv+cFOYheuvLh+lM34acE8H/RGqIgHXjzR4eE13przU5byxwfIsr71Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502355;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1/0M/OZjgGXcU4AxOdYSkX9hU55P7KhVOcHj82XE5mw=;
	b=Dwv9QxM/su/2A9QoBFXRgKKKjJ7pHRF9YsV/x18VPNbK+O22T1oiuka7ph7NzNgPBXgz
	 Tfuh1KPbwvSKuLVGlzLc4d8J2j0KKVzwVHlHsZ66uRttRYpZ3/i1neROJnKFpW/FUIQY5
	 c8wFLLT5B2jS4NuyxuJyUnx56XyIQSNwmNtnzC+PsSdsS32jEmbt+gMDfBoSjptQ3e50u
	 6kD2BeOeRrCsY2KB062Kb1Fc4uVmqVM++K3LdOvwQe222DXgW/sYG6JffskSigbhevWOT
	 lczZvsGl6h+2S2Ck4JMm/wV85UyALLNHA7e4DzkttJVwEnvS7ao1a2zKtT38ymp/yzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Fy+/WO08";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ahQLGZZn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF1D2606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:12:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF1D2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fy+/WO08;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ahQLGZZn
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cUVY508781
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:12:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1/0M/OZjgGXcU4AxOdYSkX9hU55P7KhVOcHj82XE5mw=; b=Fy+/WO08JjiWiqZT
	G2vXHukfy2nYMBDcRAuWlrj8zAe2hQ258yfgie5h5MG96YCKx5IwBPSUPWMM/uoc
	FPPR6KqH+7jV3auFyguA0B+KoM3Seuybf2FiKlrqMp0sXnuJ0DWsiV9qvUtIOkWt
	dzSnq0XJaHunnk5MiKbzjkN9TcqLSDwVXZmy835C8/Dvy6gdfz+MbiamAx5IgrVp
	qrWZiEbgvh4zdc2ZJRxnUJK/kHRIihoweIqO4OAfGwkvW+VHAYPugnf8Xu+0g8e6
	fBOgwScEq5fiNHnsIeOmCBsW+1dxmU7J+tnWT5f9wQ8xC1IxDp5x75TGQ7KKs1xu
	i1CQcg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn33q9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:12:34 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55ea8072fc6so765021cf.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:12:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797502353; x=1798107153; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1/0M/OZjgGXcU4AxOdYSkX9hU55P7KhVOcHj82XE5mw=;
        b=ahQLGZZnSy+f75lDCB/9mGLlwKbJ5hnSt1jxQMDgt7jtmm/Yqoid+y/O44Y2gBdd2s
         sHzRMuMe5KccH5h25aROa4yWUFwc0gF3YstbsGB+dLdSKuBa/tIF4Y45evk+bG8qFyI7
         FrD7l4diOPrHhV3zQRbLuZEE6KTn1tF5jlul1S2ruviIPEXuegxUBBIfRfl8svKbOhzg
         MSCpECEZqKN3iXRApPLklespZ6cyAbszAQBldJPySsCYCoMFr1Y0nyWqMdg7wsyZMaQt
         KFSmZkQNzo0jwb7M2VJXTyQQhVkGQYU7RpLKOEbmmk37XgOGBHg/js7tJQ0z42JLK38T
         H7Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502353; x=1798107153;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1/0M/OZjgGXcU4AxOdYSkX9hU55P7KhVOcHj82XE5mw=;
        b=lOVD6lHOBuUF+vR/zdIIX9tRrZSzrD4M4/rN+5cCxb4Fyn746uKfk7RjpZknWP10nn
         A7umUInJubdFjBV6JkrXTliAxHNxTJTo1lfs2Bj3MshI8BUKuTvuXnJVUfPQwVpXqM9J
         Aqc6CvgfYk1Uql8ytMv5Zd/4rNcYEXLg8W85FpI/k0F3IMTNHcyrKcNu2JZGX1v5uVGR
         t+j3LTnRWyrOme6O+W3BPtY3aZHj44vTBcx27mbPP+RWiZlrZmOE4eYnlKFs2WKEmcVm
         z3lIlXrk7muA3EZzdCxD3gJq54gl6qSAuEgxhEX3IMlq4nKae7tNQuhGd9xy5E5DtiSX
         LYyQ==
X-Forwarded-Encrypted: i=1; AL+hErGRKK7mbRRzbFVfdv0YTFF0SN4XQRBbwAjnqqJJkKw42vh0T4aK1Cykho2v1td8JIGBI7TgdK24NTrfTEw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEv3QRyEB68O0APipQOLFcC3T2atLTBSCkc7MQ3CYmjWvXjQlqP
	H5HXG7K5mkcSng/kUtaBH+q4G4LD6/6dd6qRMtAABEVPgD3Xyl1qgsF3NwTbsQl70568QERm9sp
	oMNzgnl+y37wKTLMsNBS4D/IZlFKrVr1diXl/vx0uW1dMW+sG67uPp3kQYZZ6TgX+0b9AA/lvCO
	4=
X-Gm-Gg: AZFdTZfX5r2mOITxGXVaGj/MMLQP0aCMPXIKiXBoa9dhvZd3ALg70FH8O+0FTS0uoaw
	qSk/YtinS1WAqIXFZWnQHtcUegINMss3O0bJSdwRMOM1rKlzKenjXrDaJbgX9GChB7dEYZ8rut9
	lShEKnFDaGMy/oCwLR17jEETKPByoIh3tFgvT19+GpNJayAM40hfGEtiTD7w7TQcfiATrNO5XJZ
	WLfx0/1plAGn45m6PFpPXG/ocZJvsswWjCCdHNSmY5AR+6e3gPnEhQj8ClMUEGTJ8he2o5k28ZS
	yPcqNzWG9gTmE409dJnHTUpysuG2zO9Qt4FECuMGeNJjaNg+K+xYDUqRa/doilJT3v2lzYMkm6L
	/VKAOrtDV/ZYMw2mLjsLddAWVrb25esAIhplOq4Tku6U+g19d70Lm0WSDZQyAR1APkl2iIFHwzZ
	MhMZs9KQ==
X-Received: by 2002:a05:620a:398c:b0:94e:49e3:9f2a with SMTP id af79cd13be357-94f0e97fac9mr186605285a.1.1797502353290;
        Thu, 17 Dec 2026 02:12:33 -0800 (PST)
X-Received: by 2002:a05:620a:398c:b0:94e:49e3:9f2a with SMTP id af79cd13be357-94f0e97fac9mr186601385a.1.1797502352748;
        Thu, 17 Dec 2026 02:12:32 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b28675sm2663385a12.20.2026.12.17.02.12.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:12:32 -0800 (PST)
Message-ID: <53c9e29c-d561-4e4b-9da2-c8e2f2085ce5@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:12:30 +0100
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
Subject: Re: [PATCH v7 2/2] arm64: dts: qcom: Add HP OmniBook X 16-cp1
To: Jeff Roach <jeff.roach0@gmail.com>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261207133341.6866-1-jeff.roach0@gmail.com>
 <20261207133341.6866-3-jeff.roach0@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207133341.6866-3-jeff.roach0@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: uYsf8Uo97cMxh9zqfSt67VKaqb_LJjhm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX8d0OmO5ZcbEX
 HyMB9QNdVD2026pzedCjt42hHj4XnnKt+SbwBDVYMBGA+yyp72vhC1BHgeRDAWECmaXdmzVbZbW
 Va4hIRgnKLV+VMrXO1lCyKnU3sP9PvRItDm44IawMvkoFr7OfTFcAB9UrhItVvUvR3uaBNwps18
 hNOS5hndAtVFaPxw9iZm9LeH++gXCIRIP1aeyzpZ8lMe3SUIj5FQcx6ld/6vEOQ/CSYcDfsPjEE
 dqDqPKlCqyJetIysMrgO54k6o8fyCJwSdNSkGdyq2K2xk2q3xYfSO3tuwfuT60i0ahAF4uRm8Nk
 n1phZXGimGlPR/qxn26MSPSi3BQI1B7ujJQyCcKsMpweVNO4e3498zFhzd+ulgBe4oDqthowePJ
 rurBslZB9AlHrbEoRCPg2yzjy0cBao4T9wOFdxLnfuYGI002FXo74GkQqqOfYzTyWKNnRUjyVui
 lfuCtrb0iodlFam7nxA==
X-Proofpoint-GUID: uYsf8Uo97cMxh9zqfSt67VKaqb_LJjhm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX2RoNx+hTSYvF
 ifnGi+ninaP/+QMn3KtMFsf1gaiDPXHTIDnF9ZzLG+Dyg9/tiaE3XwBcrKScn6pjbmsea/5mMM9
 /gUrxTYjuiz1UVaEScYt7VgF1uJ+3X8=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b23b592 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=MnevhTvgH1cmTkAC0FMA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170040

On 12/7/26 2:33 PM, Jeff Roach wrote:
> Add a device tree for the HP OmniBook X 16-cp1 laptop, based on the
> Qualcomm Mahua (Snapdragon X2 Elite, 12 cores) SoC.
> 
> Supported and tested:
> - Keyboard, touchpad and touchscreen over I2C HID
> - Lid switch
> - NVMe SSD (PCIe 5)
> - Qualcomm QCC2072 Wi-Fi (PCIe 4, M.2 key E slot)
> - Two USB-C ports with orientation switching, USB PD and battery
>   reporting through pmic-glink
> - USB-A port (usb_2)
> - Webcam on the internal USB 2.0 host
> - eDP OLED panel with DP AUX backlight
> - DisplayPort alt mode on both USB-C ports
> - ADSP and CDSP remoteprocs
> - Two speakers (WSA8845) and two digital microphones
> 
> This device tree was written with the help of an AI coding assistant
> (Claude), starting from glymur-hp-elitebook-x-g2q.dts and the laptop's
> ACPI tables. I reviewed it and tested every feature listed above on the
> laptop.

FWIW this paragraph would usually go below the --- line to leave it
out of the git log

Konrad
