Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860158;
	b=zi6YjgmGdW9n2PAR6CBqj1FUEfJSK5wI6H4WNG12GmoQp88O1IXHWRgHceCIABLTopDN
	 eEcWQeK5GBmnEOmpbLQtdmAhVxKjDHBlFRw05nnCh1ODo6MI6x57yDww0f/8qy0FWkiga
	 6Y0J8b6H31XdY2wmpOyKyFPxOgEWjO9qbyV/4W3SCaVoSMhISrK9D5SnCi+xkRHS9nBFg
	 RtOw5rgDl9lN2zRwCMFPpmlOkCAiJzzVIAGYtuBmDuq+HiMlqpQcRr+uxWMHoZ9MIw2V/
	 OvnlZn79xSC5nx1PDQzWNhxyGQSMBG1VMSvOMA84xC7S5pYz+0YW0BIj4gSDQ4R9rEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860158;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hs22sbewkst5lNb2HmohJZpyzmvPNtf2bFytABnyiIY=;
	b=aEUarq0EbWSWB53sVbAx838UVFVMKPtYWmVsRI4o5uOXwLZF591yAqZFfl5XQeaPfnqK
	 n7UzVo0UraQyONeJnN+ykzoAig8rgeHjO86TUoyk3BSDv/NZoGAeEMO0vev/xxsgmCmVF
	 i4tV/wP+US2Tf04bxSO0PCD1OrmpElULx4EDkUjUHqQbbUPGcFDwmpRbYPj6NoT6YLBla
	 0qIHSI79XvVPAxayTtE95pl8O03FM/lEcivy598ADrso/ecJhvO4hGF84H5b+mop/jDKY
	 qf5i21mig9PHSSI1/2mpu8e8jLAKwm4giEjgyHHkGChWEBBgxC+B3voCEpe/NsUfp+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R5l5s33Q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=keBbIUxN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23BA1606A686
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:35:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23BA1606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R5l5s33Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=keBbIUxN
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV9F53295002
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:35:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hs22sbewkst5lNb2HmohJZpyzmvPNtf2bFytABnyiIY=; b=R5l5s33Q1+XK8G6P
	cnA9EaU1PXHsKUNZSjmd2g3FLyvv/r0xXnyBgpmb7N/JgV4LWgkTxu6LYO/jrxKD
	f9ZYRpdNiE7vZuCvs6MmL5eytjc5CRXDj0unUstLOco7xvyfQkdJi3IzNysgdqMu
	Yuu8pyK0YcHI+i1qzKpc7FApefyA+2qX9r0JtBcPuh/dbQScZc2GMiBZzhliuUlX
	eDh6ShbLuu6lUg5O9G+/m9y6DTmHy/XBcE3VHspJFp79phPsqSxDVE7mv2LU/6So
	ja0L1ezNP10Gb8O1odXB1v+mH2nggcdugjRMqumZ00lLRqq1zQH7zdBI5nRM5z2l
	rl2Rlw==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2qsd9t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:35:57 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f1dba327ecso45426e0c.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:35:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797860156; x=1798464956; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hs22sbewkst5lNb2HmohJZpyzmvPNtf2bFytABnyiIY=;
        b=keBbIUxNxZCHeE47A7YCKj5AIQuIeXnliXzisOLpZBPPRY1kPOM1eVKjt4eBvt8ytm
         upP6jxvBIX08LkSJsfQ91+zMR46ukIF9dN025qKUI7YdapLzzhaADb9PxGynzy4ci5oA
         auQ99Fp2BkgIAuJVPjkBQdWU/cnJHag+vmSC5344t7EzGRS9yY5yrY6k3/6E4QVYI73c
         P1oz45jSqSLuFQEQfxVV3+yxxlqotOWyU3DO4KnH8NiL+iTJymyRERH/aheaKf70a+sL
         HK6VNQ8J0w40VgdJw2EDkahi71lMwIIEC2ZljWYkmhI+pV0jCsjWAuApOjfPVX59V4QM
         KTuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860156; x=1798464956;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hs22sbewkst5lNb2HmohJZpyzmvPNtf2bFytABnyiIY=;
        b=b7fzOmyLjGtvZ5Yrt5Ze/H1VbWQUgoPRzfxTSj/pD9wA5mp9VhynpL+mj0kz0uVOWT
         /Iasf3NWJvIY66DsTisA1P5DYVvcVOYrEfofLVo1F97fcq1IzIkasGLBsfq3K+TeLWvj
         Gu5LjyYbQLcpbJyA4TCEP7u9gzb+Ac7qLUFjFHcfhfFXPKGezfjORL7Q4Xo0oq6x16XJ
         Le0Jhvgo2gDV3q2KKdiMeu8bNBCUcODdVHBbKQ6yEkOReGiajJaqyklSiYx/TXViyxP1
         PlynAst1iUbTS1hR/4wtqK31E/qe5w0TgQPouLkHPBTvxHCMfZl8Gz9iQKI/GrFpUNNy
         3t2w==
X-Forwarded-Encrypted: i=1; AL+hErGSg1PdfP/io9UMMLeQfVdb2fif2bVOvsA704e8eMH5k6R5bDNVGmNgY7P/IIPGS3V1c3xxOK9emCxsjls=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8DYMV8nQ/omzE/KHdn9HR9LIp355v+72HbPvV/4oRo7MARy1u
	NRQIbYqV7sfZZQUUZdJ2AjjsdAceIAkG8B1TiCzB8beFOkwRsmDLVNRkrRdhhwxPK/iWpyxDo7/
	piUP+OihN0mNBKk53OhIEacFCQmpNBparURa+w7NgkPYUTFDr533rgAzue2ag3FwTmFI=
X-Gm-Gg: AZFdTZe9+FoyRoz2bqvNS/zEb9IwNNGhBjcYs3JuWh+0MF6QdFks79hUF9Sazs5eLVd
	+sCDxhlwI4FLrRjcSsLKpiEgj6aQAJzpf9sXaE04vyS5eTBEl71LOdeySJjFCP/zAfCS608rDen
	8UMu8jTGi+qaLVBqf25KtM3YLwc60xfTeqPbj2yusLOzhJohgpKvr0DS2i3pxCrvUlDLMKlz2ou
	a50AveZf4NxFo5wbrWuKieqgGfRzcZiY+YLe4y5Ee8OEqidGpiL1PVFamlBPfZ5GF4UXovGLcnJ
	th7XzZPn3F/0VUeBI/AhspQS+iBzKo/Py4kqTIwXm6Qw4muLmDtBb3EWcS7aQt6MYJVsbFiCFZj
	JCTH0CDoPx0BzwbLyYxch9XZY2Ghx47YAUxzAeEHdDoqg0deJstCArzHp1fGMXRC7LkOURqf7SE
	NsjvsPpg==
X-Received: by 2002:a05:6122:152:b0:5f0:6027:a2a4 with SMTP id 71dfb90a1353d-5f1d89af037mr1748124e0c.4.1797860156425;
        Mon, 21 Dec 2026 05:35:56 -0800 (PST)
X-Received: by 2002:a05:6122:152:b0:5f0:6027:a2a4 with SMTP id 71dfb90a1353d-5f1d89af037mr1748091e0c.4.1797860155965;
        Mon, 21 Dec 2026 05:35:55 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632c41sm174252866b.52.2026.12.21.05.35.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:35:55 -0800 (PST)
Message-ID: <ca0d95b6-19db-4d4f-8a3b-dbb17b68496e@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 14:35:50 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: monaco-arduino-monza-camera-imx577:
 Add DT overlay
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
References: <20261218-monza_sensor-v1-0-b2bc4891c1fc@oss.qualcomm.com>
 <20261218-monza_sensor-v1-2-b2bc4891c1fc@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-monza_sensor-v1-2-b2bc4891c1fc@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: RwNA7gosjgkwL4LWCRQaiXbZ4-sUo_di
X-Proofpoint-ORIG-GUID: RwNA7gosjgkwL4LWCRQaiXbZ4-sUo_di
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfX/qcXVrrur2GS
 GnR8/Y3KGyL8LAMuEF9RH3FzW3goh+WmO0p3ftjXAztKwcM+hWq7Fx48Wm2xWQbbLXHFPr1qhtx
 fCgnfAqDLnSUytbAZdloykEpqswJvNc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfX9XEVPXEoALBO
 mkxGisg4sg395C6TfUXvNcXxYQnvTVUuO29lEPnRbKP5fAjJBWH+KgRzqcqAa3FSR3xGNCRlN8j
 qgkytgBx15aopLF6v2m8c7q5PuZf1BbKficlfuFMXEElobD4QXDRHw5eQqZAmlT4YnU2Xog+Qdm
 ixPjPtPrxu0UtcBfBadZWjQ1U4S7bd/ntPEb9Ps+pznFnpCXG9LDpipgdDA6uYRQTTcnUDF9rr7
 N3pZup+nCWywKOosNfP7sZbc1pI9LfyWACeCFlPmQ4i7szJt+vBYJZChIbrdQSzuoW4tsbFB8gB
 OiKDcWH7Xi052M1acw5l7m+kmtUO2doNNExAgI4s50KFrglKOGa75GFbSw4BMwQL51zWqRbK2NM
 VBSurFGph4eVCppfMiPFgDtiV2OjKA9xetnpn49ziEJ21fVf2hH2JkHMHKRK0ANuz+Az4fQTguX
 NWGQeTygloeXIpu5f5w==
X-Authority-Analysis: v=2.4 cv=GqLXaU1C c=1 sm=1 tr=0 ts=6b292b3d cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=fNMmvbdrdlD2suN_VgQA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210032

On 12/18/26 7:40 AM, Nihal Kumar Gupta wrote:
> Monaco Arduino Monza board does not include a camera sensor in its
> default hardware configuration. Introducing a device tree overlay
> to support optional integration of the IMX577 sensor via CSIPHY0.
> 
> The IMX577 module provides the sensor clock from its on-board oscillator.
> 
> Co-developed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
