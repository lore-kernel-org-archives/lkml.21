Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306839;
	b=LcljlScTr6CKzqhg2m/TTOPo9bSwywhvmqG61uvCtb7IhI9lRUdzrJPbQf8LygNiLAWK
	 h7PjaTtRI63aRytWuIr+qmMdkLAnuIK/DFid3upuUj7gNa8PuazICrlV/SqLMb0TfQ15w
	 rHueYE5DhdWXFh9iQajjVeNUFENVW7ySQK5zA/I2C7hKW1unVtScqLpYcuw0FFb/p3Pf5
	 VVuit5uuWsaAITY0688TjroiotbodUpyZLjVlIdZkDJs9fTvzChDFLrW3fTi+GhJipxit
	 qK7N5yKkmWpMqiENFgPepJr7ThUCxlr/snHQmOQVVef/btcZ3bfje/duGIeotztQq3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306839;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/7X/wXh8F46DT/Crwj6GiaGEKf2rEMIwwQfpSr1wPiI=;
	b=HWJHk0u491XKT1YH2sTqpufnpIbKPuVOFDsvX2uh6oeEZgAFYj9ClbgMSq+yk9a24LJY
	 v8zpDLRFg1VzcOqeDiMFuDUyOOHATQOWX5q+x3nKrKnl+zaEF5BXF/HN6XNA1u1zYMqNL
	 jMWe9xoP7b0nVHJcsLfzlC7KP8D4n64uaGzzxVyfudTRgGCv93UoFVA1UXFX6kfYFJVqa
	 2El9VDscpQJVI6ozaJy5vyOgsXX4xhGqhzwRxU90tiErN42aMIoHYxuGJpYAh26MTUvSd
	 4YFgbXvHf8RUJMVIs6YW9HKQiKgdfV6Il+z4t8gV35BJHzXKqJi0mBWAZew0ADP0S3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DBtdqZok;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="gDjqL/SI";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84B83606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:07:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84B83606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DBtdqZok;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gDjqL/SI
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Dn0CS3803237
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 14:07:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/7X/wXh8F46DT/Crwj6GiaGEKf2rEMIwwQfpSr1wPiI=; b=DBtdqZokyVpIE4WQ
	cl7AEZJz+xzchu4UELk+xozUrN/tAIsTXHvIxt0kqc8mtowNZ+YRN5jStzHpCYrD
	6G8u2r2y283SQ2kVvn6uwFui0Aj7tupk3kd+ZEbi6vdcI9K9q8LGVZGXfKsz1moX
	OmnVH570ocy7uY/DnAjjpniouB8/46dOejpJWBHxjMYYs4rgK3ARBShHNll3ocQj
	v1KNSKjKWmtlT4PU6KzkiMx/bU4grUEKUxhx134zWvg0Vs4CaA9yv+BJ9fFQ4D18
	87SxTHHwSXncbZF3OqcZzcBHjbRCvpHDOyYGct/CU17pT0zDiFOhe1yW4M2Chvo4
	U3AMSg==
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y7a7qy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 14:07:17 +0000 (GMT)
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-5727556319eso1360248b6e.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:07:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796306837; x=1796911637; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/7X/wXh8F46DT/Crwj6GiaGEKf2rEMIwwQfpSr1wPiI=;
        b=gDjqL/SIAUxvv+gUAslajx56W0UooVf52kaTuyab5qoCnaI6XaNtBW2XqpxwTqKGJT
         8Tld2FchupC/tXpifWp9AZ/VhGTb6+bfmFX1rbyTOyvJNxgZXBYTWUy/fkjoEVIAvfZS
         dXDvY1hfqILkLvx4piBF455KnphYGpJ3I5d5Zj7eEci6Wvi/CJyi6rWirfHzjNRfLLeC
         z17CPb5WfwUXDD03QgKKZ099EPjc7snbu4ZJM6hIeSkt5FfkzfSsg7edKL8G9C6B3fcs
         NF7UgdJnt5t8fYjNn6SVBKTJld2V4gncNo+mpNgPN2p8579mts8b7iruRIe9xNvfbr+N
         o3Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306837; x=1796911637;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/7X/wXh8F46DT/Crwj6GiaGEKf2rEMIwwQfpSr1wPiI=;
        b=n0kDHonBbOYPbamDHXixfUEmNw8BPygd5lhUwhZ2tvR6tFZDqnOTpk3wjFVgxnHiw5
         l3kSBeUJLavfemYv0IqFf6nY7kXab+xlLWsR6AmejJ5fTOtLpxb/bWYmBmHWiTDZwlfp
         idN31gVyWj4HGOAZTt2/ebZ/j+RbNigWx7gbDOJ2QNn2M0G6+IQgQbhZyllUIV5FBYXG
         2ipnz01L4DXkprAYYDm2wzpgdcj+n2qGqUTwoyX4i3JuuUVGPoY459o8lXJqJPYnsCVL
         MEPL034z4PUzOfqQtRz2Qq4kGtH9XZ7FAP2kgipH1zyBoDMYe3qc+SIbbKf7NURlk/US
         nXwg==
X-Forwarded-Encrypted: i=1; AL+hErEGCmjZ6869YYrySpvDYRusgUsSGxMNiDSIeCHbqMii22HPbhj0UKJ6t6zTIPjYx35qppXi+HGAO06/PlM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9m+ObqccIopFbpi/CQZLLr1CdMmZj47bQw8QOGPZjO2MxCRloJ
	7APkvYOI4v9CAw3OEqJ8jdTOIIDTAgLht6uMOrcu2oIy5J+pvlNgk4bx7lIFw2NTYDB925EGCIG
	O7wYRddhas0mkuy9fikogqZpqkQquXhZTnBO8BgoaLkTNnSV87qgh8lwbE0JhHtFkNPc=
X-Gm-Gg: AZFdTZffXixyzhN8bew/Mim1RKixTXPbCfWcRhMF/sM9SdRVS6t0Tu9PQvfgfRcManW
	CJ9uzE7YkLGGBJhSoGp1ZkvRS0iglo8+t13Pr/h0cg3PlF5jcp1GFMsACtoDznXFc3QwM841s33
	ciwmYa0bodJtwolH/hrZ/KElft938I4GsUmvIhjCrzHJLlw4Klm57MStPfm8NTigVHFMU52j2R8
	V4ymbw9YmtU7s+t7zqtwgQouV39II59DynzhLf4pS6n1bdN2FaT+zA6GkXJNTEgZbfEaGmBDNdW
	BvUR5MQIgw3bl0z5fo6MtEQEsfiuVbLpz2CfRVdFSn0VsbUzg7ZMEztWCauHW9RO2FdVAUTW4sd
	lfSL7TUd+8pAqqhLNUe/Ymmy68HDH9cEKLZTexsnF0t0C+7JnlZzpcNMYjkqqQFrCL8AFwg==
X-Received: by 2002:a05:6808:1490:b0:4b5:7880:14ef with SMTP id 5614622812f47-57f0d56bbb3mr2404614b6e.6.1796306836589;
        Thu, 03 Dec 2026 06:07:16 -0800 (PST)
X-Received: by 2002:a05:6808:1490:b0:4b5:7880:14ef with SMTP id 5614622812f47-57f0d56bbb3mr2404548b6e.6.1796306836166;
        Thu, 03 Dec 2026 06:07:16 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0419c2sm10336509e87.52.2026.12.03.06.07.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 06:07:15 -0800 (PST)
Message-ID: <c0ef2af8-26de-4c0d-b550-82ae306a34f4@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 15:07:12 +0100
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
Subject: Re: [PATCH v9 02/11] arm64: dts: qcom: ipq5210: Introduce RDP504
 common DT file
To: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261112-08-dts-v9-0-c34de4f78fbb@oss.qualcomm.com>
 <20261112-08-dts-v9-2-c34de4f78fbb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112-08-dts-v9-2-c34de4f78fbb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NiBTYWx0ZWRfXxIODV6R+Dus9
 jgeggWWYDMKYBSZGxPXuQ4S7IZJPwKqn10zUAg7VT2W0hKPwvucLmvN2MUwmvJ6z4rr+TN5T5Df
 pTOY1fg74a3rWsD8jRZrxrUhwodPpTscRBMan+7aYcsScrUuANGsPyuNwBQiDSYhBCb5FsLAf2E
 H6AmylZotAaYZcxKEDLw+QMTV0MipbSGPepvYoqXPIqsMlekJFn8619vzq09YDlHKpMMDxtO+6z
 MIxj83hOan20N22e1K4wPQZil4/utf4eFqnp6l8x9nzyl+SfqZErSh+geY176NsAIpl8RgCZ/xf
 YzKxYfunnFZo2vC1sarFSmfNIJsuk9CzC1Y3B90EH2wPtrPrKoAHdPJf54z0D+3fpmzTQa5Yrtn
 iR53rT5nNycFUtUaKSovEhQSRK8PeT5OuqTHXuA4+6GLawIcZ5ePdfbZt5NUDNtC69xxDS/a5U+
 cRvyeZpP52igbJJfHXA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NiBTYWx0ZWRfXxv8PzEy6UOmP
 VqRNBdB+wEJOxd8SSSnUMTvBnsbrwVrKDzr0mFk+e1nWPWTY9TR5uE4Yoeh4GGIgj2Vu9N0hNi5
 e7c+i+3Au2d/l2zAPY6BgOC3P3iSsBo=
X-Proofpoint-ORIG-GUID: zipOG0iodoEfRnrxIdMqj_ashZ-tLFMt
X-Proofpoint-GUID: zipOG0iodoEfRnrxIdMqj_ashZ-tLFMt
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b117795 cx=c_pps
 a=AKZTfHrQPB8q3CcvmcIuDA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=UmvFHw9nYtAFbSz4J1QA:9 a=QEXdDO2ut3YA:10
 a=pF_qn-MSjDawc0seGVz6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030056

On 11/12/26 5:36 AM, Varadarajan Narayanan wrote:
> RDP504 has USB, PCIe and SPI NAND devices populated. EMMC and NAND
> share the GPIOs. The board has to be reworked to change from EMMC
> to NAND variant. Rename ipq5210-rdp504.dts as ipq5210-rdp504-common.dtsi
> and include it in variant specific DTS file.
> 
> Describe the fixed USB regulators, PCIe reset GPIOs, QPIC SPI NAND flash
> and required pinctrl states. Enable QPIC BAM, USB and PCIe for the board.
> 
> Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
> ---
>  .../arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi | 225 +++++++++++++++++++++
>  arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts        |  79 +-------
>  2 files changed, 227 insertions(+), 77 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi b/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
> new file mode 100644
> index 000000000000..6fb8666ffbfd
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
> @@ -0,0 +1,225 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +/dts-v1/;
> +
> +#include <dt-bindings/gpio/gpio.h>
> +#include "ipq5210.dtsi"
> +
> +/ {
> +	aliases {
> +		serial0 = &uart1;
> +	};
> +
> +	chosen {
> +		stdout-path = "serial0";
> +	};
> +
> +	vreg_misc_3p3: regulator-usb-3p3 {

Please order the nodes by their node name

> +		compatible = "regulator-fixed";
> +		regulator-min-microvolt = <3300000>;
> +		regulator-max-microvolt = <3300000>;
> +		regulator-boot-on;
> +		regulator-always-on;
> +		regulator-name = "usb_hs_vdda_3p3";

And let's match the property order of glymur-crd.dtsi

Konrad
