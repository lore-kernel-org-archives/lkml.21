Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109018;
	b=R2tQEwU2t26R+l0ReulFHlUSVysH2jsBP6iwZaYJemHT5d/5Rb7qRDm+NP7Z0Nfxd5GB
	 WC9D6RjoNoVuQ/hs9bk3a+n8yEhGD+iNnEP9J3rhqVuH1l3Hyl0cMk7z0A4re51SVSEDV
	 aGFU/uYofh0+Mi23eTmsVLSIBdpywFjZ5K5Brs7PxRHwhDFT2MJAUnZ8HFN2aV8sWwFVW
	 U+T1WjciIYBOO8j3Zdh5x+yLe/dE+cQE4yXr9aB2XvORPcPA3fv0YwuoiccLK73wd1pjK
	 JDXpUVjnO1ltqZDWObsvWxVIHVOUEgfiJFc2soLdeor1sNb+LPgOQ/q40Wj/MJ3ek/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109018;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=603TTR6WDL3w6h9pLYQ5O6yh4a34c5DoW+Sz1oqJiPs=;
	b=P6Fc3fwVTStIvA/cyNW2ffyDi3BAq5C2hZV7C/yHsVE80MUO0C11VtXhpURbI89L2yP/
	 I+LuXT8AQfLzjyRKyu3aIZ6Q6rqO4JifUZ2g3Qoo0MjcLr6ab0TmGmJU6G44mCyypqKkB
	 EsjVboXze8c6zi1v/RlI6W9S8X5uzx1OX+TC+2d5a9l52QcxRM1XzjMLosLFv455eO4dh
	 40urZnK6qek/vdGLDZz55XuEmDv0lzbyYWLWVXyIxCGAdCw1qoOVXLMi5ueBJZ6ss0/Ta
	 vuVTpuQcHx24C6UDCWKp8+xjgEf0xCwl7NkUN8mo1LVgCKDiBfzGzpsbgEInryoA65g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=anVsx9cB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WOutdjBB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADCF8606A6A4
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 07:10:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADCF8606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=anVsx9cB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WOutdjBB
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12LSJa1946698
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 07:10:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	603TTR6WDL3w6h9pLYQ5O6yh4a34c5DoW+Sz1oqJiPs=; b=anVsx9cBLEl70JWN
	2Ja/Yh3gALBI2IjwyIZhvxfZynTa9vSwxNIJkbOFd1my6O5+OeYE02Wejceahx7r
	JkaW7axoe/6B0THJDhpe5uK0oGAAlaFK12rr+Cr+zwmCwXTfu/oLbGKNo1FiI/Jt
	331iMY0VqWiQLJAqccdSsvbrVfDHPdZyjBuYn2ZyQCimq781fNKph1+cOpurdRTy
	ubEacVpTAcetYY5RMiYP9XdwrLVDP3Qffy3XmWOm+B3mTYulxpRfudOGwSxKZ4Ez
	78/bxe5r3L5b12C/6/o0/RpBSWtOg9C2sygwKYOgu5ZrvffDyfdTULj0YYi9SkVp
	AH3wUw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cphu1nu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:10:13 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f045e399acso103494545ad.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 23:10:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796109012; x=1796713812; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=603TTR6WDL3w6h9pLYQ5O6yh4a34c5DoW+Sz1oqJiPs=;
        b=WOutdjBBHA9xhYjk9Fah980WeN1vNSulEO++aGKgR+UFxmO7uutS5uCG+uFEUImNmH
         cNqiSyjWgAeUt6EaiPSgy1/k8CeKZ4Vigyhs5qY5HTUTIBImbXxqHj+IWcVmuXY/yGHr
         WLmf/19OP2qGF23CGxqZEjKtNXvZS/AEGc9T2oJBl2CuWCbHOFkXYhZKqEgKDGVKco1E
         7tAwQxr5S+fgE2AQhSPcL75awuXaxZdxT04VeJ4GzjDWW7HHA19hWyaii53E3gZvmKp1
         u4Mwac6QLIbem+3Dqh4WOf6V4kQW0c1eJXFtbBG+H0gDZRB/78mu5gA8VXnRtNBNNrli
         SEug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796109012; x=1796713812;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=603TTR6WDL3w6h9pLYQ5O6yh4a34c5DoW+Sz1oqJiPs=;
        b=XF1pVfWElGHBcOWOZ4B4K7npwC7l9rzvoVBeLkUXm09bpgxl+t5h1Qdb14U+bpIm5C
         Hf0EoAfwLYUtBmiagYAY4B9PhWdoO3ZM1ty2r+JJR3vDdzV0TJmUSwaf8H70ShDlxjtF
         5wbqKAE3Q6BsY37H0LyZZn1wQpmp3tCriE3Ctbk5TjS+5gU70odizYP44Zo1LVsiUyFJ
         6LFEAda6hAr9fa73UjkEpcRIn5g6NCRJfdt5Ac2+2u39xsilDn0ZIxwmsZPW72JqlBSu
         iNOK0OW/sfteutmRQ0L6II28jfK25bsXSlKCpeOyscxtW+KY0/5UVr2saNvzIHGOh2mh
         bTKw==
X-Forwarded-Encrypted: i=1; AL+hErH/Be9iFojrH07EgB+fTDLX6cA1If16vkacKMPIEBRg5WAtkLm7GWC6AQBuhwlnguDkEIOyetAPIpgdHwA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8w/Xg2/uyHtdsidp7KOfo+GhgxWiKdHBMmqGtFWqPsfT7LVGqi
	JGezs09KXFcHd6H6W6R7KULJaA2ocPRos5bcsOwb7mDvOqXVETzl9AmWxKnm4n8S92GOvICGUyp
	56GMo5zJ01xprk67GJUEWJz3lpTNtvOQAIN2Ci1EJFmbo734JimOWTXkrB+Y/KKBmPsU=
X-Gm-Gg: AZFdTZd2bg0NOipsjZ/pq7xl3YnU+Nc3WTkq2Ipk1w95uyJDYPsNhPea0Kv2U1vxx+E
	ZDDTR152rpjO8JQDj9HmwixYyRGFSWikx4qZ1F5CnJeZz53iWh0or0B5CkkANM4LiBrMCG4o1zY
	PzvvjWGs7WiLNRmxL7e3fE7uvMSe20+ZWJahRJHTj5HgqLnyk3F/MbZ4h9MtEG8LHdj10sYoexw
	K26/BYsnVOvHvFnJpqtVSsdND1QuMbTetYX9hz+LUg6Xm0qIzKMRy5wJcedh5QsJoEoY92y+NM8
	csAZ77nbsBnwbdeFaU+fOCaDPJcDMfpzu0NyqqPqhj8cfhuLMSSzepsz2v9u4U4ZcKzcv7vA1tx
	nGl9vHz0FPJ/UJPMODpS4tray4YRHjA08RfNIL2IDk2j3Eu+u9yJiADUjVpSf8i/FoHiXRsktbq
	OZhLuDdUtW8Vc++7ooENOKJ8mAnJm+QXltWvEpfJLItOh5O5EUvPisLFmihZscM9NlP/p17qLBA
	vY=
X-Received: by 2002:a17:903:228e:b0:2d9:216a:cdd3 with SMTP id d9443c01a7336-2f03f1cfe41mr379855895ad.18.1796109012472;
        Mon, 30 Nov 2026 23:10:12 -0800 (PST)
X-Received: by 2002:a17:903:228e:b0:2d9:216a:cdd3 with SMTP id d9443c01a7336-2f03f1cfe41mr379855705ad.18.1796109012000;
        Mon, 30 Nov 2026 23:10:12 -0800 (PST)
Received: from [10.190.201.40] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f147a9esm176429315ad.72.2026.11.30.23.10.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 23:10:11 -0800 (PST)
Message-ID: <8a1b4011-57f8-4b73-a554-1e773dbd6342@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 12:40:06 +0530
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: Add HP OmniBook X Laptop
To: Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
References: <20261201-omnibook-v1-0-48e94b2e4414@kernel.org>
 <20261201-omnibook-v1-2-48e94b2e4414@kernel.org>
Content-Language: en-US
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
In-Reply-To: <20261201-omnibook-v1-2-48e94b2e4414@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Op/aWC/t c=1 sm=1 tr=0 ts=6b0e72d5 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=o7GSjv2neGuWR4mQyu0A:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: 2wUCnGcKkzgmEoSXAnHIljeAkh0bDiSW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyOCBTYWx0ZWRfX9ZE5PEQXWvRq
 PQjes7yB+optoozVw8SNW9TR7nTkexO5DT6sRDw6KyB7tH6noR9NqDyZAFH9XwtOc8fW1X1a+Wh
 U1gdjRQuuduza7741ZHckhEgsBg/1Us=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyOCBTYWx0ZWRfX6vm6qj/OAL8x
 UEbQpqPLbE4VhA0iU1PMdfDGMQgz81vWx88lmkByEM9fe5o7f3n10D1pUHr+qDDKFflPnnabZlu
 E3sLbOMx3r3dnHrjMKR5FaB6aMsR3yqHlvPb7XPewa8LNV/AAAzYyN+QBw/BDK62hMQD0d6o+ab
 at1hE/AfB+BVnd2OmF/eSuJ86qM3UE37EAYY8XylRSIuE7HI8NXj6PGlyh0zPjTWg21Kbs9xihe
 w2J0Z1tyC48K5ROjpy3MtCy8Yhx1llvb5vlHv+g0tcSr6GPGbMhTznxc7CXZXNippPy1i5Oqw8b
 Kxb7ACwyaVEo61KyIt4q0FCekb02MaawAVmTQOs3GfAjGNC+SOf/0kotksTJacQeY5oQUGqjblX
 lW55OwkiSqsIQoSNof11XAzkxDJmcwLb3CHtYVMzk62UcGH9Xr1ohPRcLkci7PTKD3kDOa/CD7U
 WBFT2WFuFZ84ePawREg==
X-Proofpoint-ORIG-GUID: 2wUCnGcKkzgmEoSXAnHIljeAkh0bDiSW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010028



On 12/1/2026 12:03 PM, Manivannan Sadhasivam wrote:
> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> 
> Add a device tree for the HP OmniBook X Laptop 14-kr1xxx, a laptop based on
> the Snapdragon X2 Plus SoC (X2P-42-100) codenamed Kalambo, which is the
> 6-core variant of the Mahua SoC.
> 
> Features enabled:
> 
>    - Internal eDP panel (samsung,atna33xc20)
>    - 2x USB Type-C ports (SS) on the left side and 1x USB Type-A port (HS)
>      on the right side
>    - Internal USB2 camera (HS)
>    - Wi-Fi and Bluetooth on the M.2 Key E connector, through PCIe4 and
>      UART14
>    - NVMe SSD on the M.2 Key M connector through PCIe5
>    - Keyboard on I2C0, Touchpad on I2C4 and Touchscreen on I2C8
>    - GPU
>    - aDSP and cDSP
>    - RTC
> 
> Features missing:
> 
>    - Audio
> 
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> ---
>   arch/arm64/boot/dts/qcom/Makefile                  |   1 +
>   .../dts/qcom/kalambo-hp-omnibook-x-14-kr1xxx.dts   | 658 +++++++++++++++++++++
>   2 files changed, 659 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
> index 19310879349d..d61e5dd3b96b 100644
> --- a/arch/arm64/boot/dts/qcom/Makefile
> +++ b/arch/arm64/boot/dts/qcom/Makefile
> @@ -65,6 +65,7 @@ dtb-$(CONFIG_ARCH_QCOM)	+= kaanapali-mtp.dtb
>   dtb-$(CONFIG_ARCH_QCOM)	+= kaanapali-qrd.dtb
>   dtb-$(CONFIG_ARCH_QCOM)	+= kaanapali-xiaomi-nezha-cn.dtb kaanapali-xiaomi-nezha-eea.dtb
>   dtb-$(CONFIG_ARCH_QCOM)	+= kalambo-crd.dtb
> +dtb-$(CONFIG_ARCH_QCOM)	+= kalambo-hp-omnibook-x-14-kr1xxx.dtb
>   dtb-$(CONFIG_ARCH_QCOM)	+= lemans-evk.dtb
>   
>   lemans-evk-camera-csi1-imx577-dtbs	:= lemans-evk.dtb lemans-evk-camera-csi1-imx577.dtbo
> diff --git a/arch/arm64/boot/dts/qcom/kalambo-hp-omnibook-x-14-kr1xxx.dts b/arch/arm64/boot/dts/qcom/kalambo-hp-omnibook-x-14-kr1xxx.dts
> new file mode 100644
> index 000000000000..7ed0c42c5ea3
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/kalambo-hp-omnibook-x-14-kr1xxx.dts
> @@ -0,0 +1,658 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +/dts-v1/;
> +
> +#include "kalambo.dtsi"
> +
> +#include <dt-bindings/pinctrl/qcom,pmic-gpio.h>
> +
> +/ {
> +	model = "HP OmniBook X Laptop 14-kr1xxx";
> +	compatible = "hp,omnibook-x-14-kr1xxx", "qcom,kalambo";
> +
[...]
> +
> +&gmu {
> +	status = "okay";
> +};
> +
> +&gpu {
> +	status = "okay";
> +};
> +

The gmu and gpu nodes are already enabled by default in glymur.dtsi, so
these two `status = "okay"` blocks aren't needed.

Thanks,
Gopikrishna




