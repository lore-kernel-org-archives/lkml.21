Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300726;
	b=Vui9a2arkbCQOdLAb4+TDMy5aJwAjm/gOVqH4ZjepspCE3byzbs1dk0a4R8RatC9wPrq
	 xsHTCM8TOKDmwcW3gkMqw19SYBi1ga367+w8py9LdXWbRryZEXbFitX7AjZ4aZldVxwRq
	 8RfqLXslXdb+0CQq7c6FFYCefx2g1hArmXwkpf9/klKCNf5B2viD+rVybGclKjBZQvN63
	 ZhU/CHizYjezVjxMTbjmTfOCARFfzxIyxJcLhENTmMmHEXJWF3yKuzL7u4nE22udxX6Kp
	 xxUUeSB2EWz9ZQttnsXRfqJeDfFpNeca3Z0EUSQpTsQ0hIkUKhTOyvZDgAj5eXS0NTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300726;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/oLTqnC8Z641p9ExjLt6Hc/fKKVkK2XTy1eosL8um58=;
	b=lu2AXX+nsjXdQ02ZJFSKTSUydqJa6uxnOfYQ8U3uPdFVUME1+bBWsYdP4zBQ2or+BRS1
	 5FdAQKMEMnDLs/DWtwRNiemjOElRHKKuAyPtyh1I0KYqGU89Zk1NMPttmQPFWAocfvv7C
	 LCEsMAIamsFFdCpIYoK661dlI9HrO/AArps7MxIxzEe3PdTSQ81rx30+GPt/EgVFz1GhG
	 pRKGL5wfr8QvGSxZbuTKHhzwUyGc7ceHzEYbRiO/Uwc5v4/VcTJJS9/X9/30cY4HVsYSl
	 Nd3CrGRVhFbzsEbJdqnitMDrQ6xi+vkC6GQqFfaUktii9YFhbxt4KLsiE09d2nFZqWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cAuNPv41;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hxL1KPHa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 361C5606A336
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:25:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 361C5606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cAuNPv41;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hxL1KPHa
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGS9G2692246
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 12:25:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/oLTqnC8Z641p9ExjLt6Hc/fKKVkK2XTy1eosL8um58=; b=cAuNPv41xA2zI27S
	2H0BvUa/xCSZ3nSY1J/e0873ocJRRUWPt0yxPpxAbstbaIG4IIxFDiqkZp5B/oJq
	pwOv3g6YzzL2AvZ+GiXDofpipUR6iEEL5YtRLPhNLu223eJP4LSE+sLMwM2q1Psb
	VnLWHn3NXLCS8upB59B4YQUQwIijlwZsQuvhUN1mOMPQxzHIEmYglzVz0OiTi+ba
	g+75o6ZDuFqStrXFh6DtYQ2IOx0rgwc0lLXUC9RXleK43teq9tptGV8bQKqjkAJH
	UF1tO1xkm6B+IcrDS6A37xA7XX3LvQr/CaWS/A9FVtFfRcWrMwOMNOHZJK0bo61K
	IyhwVw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28g9s8v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 12:25:25 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-53657d237ddso22801611cf.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:25:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796300724; x=1796905524; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/oLTqnC8Z641p9ExjLt6Hc/fKKVkK2XTy1eosL8um58=;
        b=hxL1KPHaQYo/xCoucboZbimO1lYl2B2N62BSATDT9AV01hLhClntjyHXo96OqeJsF9
         t69WbMeDUs6EmntJjz0ua29IvEy8C4a/sVOcdvXdX0LyfOFRn8dNYR0o7OcJxVJf5wvW
         m8sze4XiLVHpaBvXoKYIXvp1HP6ocA2f/YKYVPw1EfKuwYCDqIWI5fvqjETx6gMCdy1j
         TDwME5R07k8+3GZZJtXRs2gJ+J+eKt/JK4xjBrDeGdaIQQiD7sx20txUP2pWaQUElJXD
         ASrgF0OzxEK+OWuLfCsQ5qBxe2ZhIlHR4vOXUaXR6L3x8YqsubTFrC1IAqrrBvUdmCZG
         klNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300724; x=1796905524;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/oLTqnC8Z641p9ExjLt6Hc/fKKVkK2XTy1eosL8um58=;
        b=YRgxDsm+HGqno2coSydrB5gqELlDUSqvYiorTQGkSd3JX0d2rlx81YH6xVCUe2sx9C
         RV7KSoaQzcolVW86DkKb0TOq/RS85xsBHhrfV4lIJbDKhGUYFERk0vXZsPNHry8b3yl7
         pTDcSpvJ1rafmTPwbWHUGm8FFpd2cwQoQuxOx/IB4jr3aeKmJAhestCKuQBjkwu+2r20
         RZbVlRJRpDtOPneCZ/6BUC7q+/b1YEHqgYAC4p7C0Xa1WeywaHhw3fJkKQXtTKXVZbz5
         v8AQSTywKqno0uTpRpi+1AJREJ1Ff3jYTN40mkiEkUTZr3ul879wEPBIFcghDsvonyAf
         5Zvg==
X-Forwarded-Encrypted: i=1; AL+hErHxSkoTQtYj3GgrK0q4NqPOSC7Vcw4ddFqbuixtsuKQfhvu1nmghHKxOiM3Za6y252LOmOPitTc3t0yGrk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8M/uz1ofeOOa2kEmgccYS2RxyGw3SMLH0nQIliPYlxrt3br+F8
	zoSTIHjnkNG14j03i66TI4o9CURFKT94yeNHLNKm2ow0G4hyxxV3pAnEay+WGpN5X+WE62DPEIw
	vfGfFrK+1rBkLwNjLlmk8JM+MFsdBUoKuWejHqv65mRtmUiCXqoqba8OTfgHyYqxjGhI=
X-Gm-Gg: AZFdTZdLaq9YmDv9g0DwPxRmwyVijdVOtkzK7Nyhmp22FPCQeBgNnAfUqWvLWePQbcI
	BZUbE4CgvfDS0XJgAh9tJ1OSHMsPKMbMaaQbxbFah5qJBaf8r89oHtOLy7jZaA+NnX6Ka2zdu3V
	t8bPFDZdzrOjjAhGFMHu9wd5btDQP2ELmP6S+liqCmAHdlJLZ6xSf7a789r5eZlYlW1N2QzBRNf
	fg52S7GuwuxPCaZahi+bKIH7dhiGGUlZCebcJ39veZ3S7GXHpxfk91nCzkSe/3QOk3SjwzDW4cV
	wCFSyWEECy7LXoE/l7W5ZQ8cvTofpv+fvClK8Yt4o1KwB/A6d2SGXeHSfRpfgQPfhgzjYeP6MNI
	TiYa0op62kK0njALmzelKuUJZOrWVDVoAAa7EOgNWaHHcp8hMeybpWnwyMKafcaRcgIT7MA==
X-Received: by 2002:a05:622a:e9cb:10b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55e2a7cd52fmr18954861cf.1.1796300724025;
        Thu, 03 Dec 2026 04:25:24 -0800 (PST)
X-Received: by 2002:a05:622a:e9cb:10b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55e2a7cd52fmr18954501cf.1.1796300723626;
        Thu, 03 Dec 2026 04:25:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae6872asm1420695566b.13.2026.12.03.04.25.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:25:22 -0800 (PST)
Message-ID: <48b1e361-abb5-467a-a9d9-1bd70d923c3d@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:25:19 +0100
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
Subject: Re: [PATCH v3 2/3] arm64: dts: qcom: add Monaco Draco AC SoM
To: Faruque Ansari <faruque.ansari@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Vishnu Saini <vishnu.saini@oss.qualcomm.com>,
        Khalid Faisal Ansari <khalid.ansari@oss.qualcomm.com>,
        Dipa Mantre <dipa.mantre@oss.qualcomm.com>,
        Sravani Tella <tella@hu-tella-hyd.qualcomm.com>,
        Monish Chunara <monish.chunara@oss.qualcomm.com>,
        Ajinkya Inchure <ainchure@qti.qualcomm.com>,
        Kishor Buchi <kbuchi@qti.qualcomm.com>
References: <20261126-monaco-draco-v3-0-0b603afa1328@oss.qualcomm.com>
 <20261126-monaco-draco-v3-2-0b603afa1328@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126-monaco-draco-v3-2-0b603afa1328@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: xUonW-vJ_DoXKff-RNSdjba13a-EodAS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX4JhNpi4/t4T6
 sqVLItuPzEMIWvkLuOH6lZmV9ON3kClNsQlDuVOCN5J+2ByE4z/cd7Nw8yJRFnM8QQkB5uUPFoE
 W8YWK4P4B39DZ1/fMAiyeYCfgXQiGfQKXrO7EfnwABPt2zhh9nw1ET73PGcsJmJ7roG7GunIBpH
 2BTyqXtHz/ROYB/TwwAF1Z6eoQw9P127m55FQnr3i6ZuUwdiInEDg6ggWiHCYn+iiQCwIIiOa+g
 R0mi9XHeTkWP5BIjQ1/y8qQoAmGAXDOEW9aODmPDNbmG1i7uF5ElfKm+dBVsoVeYGQECRnbjYJ0
 7sfwkoVcD3NnmeFTQHngZNdrIqGPaa35EAxvjaYNlqY9IED2jpauAbYiz/V5nobEQjMtM/dqT1Q
 0rZvY2oKcewB4PmRLYV1pzEaMqBKY5ig2QITChR1i9j182mxVy9IzbRRsy/hmYTsJdhy5HwA5bD
 RBYOLJSvWGn3tDcZBMw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX7giYLAA9Pv2P
 UViAYiR9jV7zXFeFsRadP6DexnlTyXh0VLmM/Pr3wpBngWaQX7OBiaWNa58ZVCNVIHEw22elZE0
 n8nE0FQsI8NjGT0KktDnos9hSBfwkno=
X-Proofpoint-GUID: xUonW-vJ_DoXKff-RNSdjba13a-EodAS
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b115fb5 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=5QQVrCH12brKHxtpdQMA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030049

On 11/26/26 11:34 AM, Faruque Ansari wrote:
> Introduce the device tree for the QCS8300-based Monaco Draco AC
> SoM. The Monaco Draco AC SoM is a compact compute module integrating
> the QCS8300 SoC, two PMM8654AU PMICs, eMMC, UFS storage, an Adreno
> 623 GPU, USB and UART interfaces, designed to mount on carrier
> boards.
> 
> The initial SoM device tree includes basic support for:
> 
>  - RPMH regulators for two PMM8654AU PMICs
>  - QUP firmware paths (qupv3_id_0/1)
>  - Remoteproc instances (ADSP, CDSP, GPDSP) with firmware paths
>  - Console UART (uart7, serial0) and secondary UART (uart6, serial2)
>  - eMMC storage
>  - UFS storage
>  - USB1 in peripheral mode with HS PHY and QMP SuperSpeed PHY, and USB2
>    with HS PHY

Why does the SoM DTSI limit the mode to peripheral? And what happened
to USB0?

Konrad
