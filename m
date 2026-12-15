Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323426;
	b=NnPabeYnIz/yJ3GW0PwbKn8aEIstkYnGnIeKJLwaWB1WkGEidyXzF0Ee/Y//JIO8zya3
	 z8moFESqp2PONMqYXRGNyNUAhQmyQ4CPXeR1jdxH3eAqqaLYs7hSCXKbyhPxQr4nmX53D
	 OmETLDDFNdX8fwgUC3Dp/INBui12uOuZ4BfTbDMGM59vMAGW/OvqqdbBm8k6so2ZXooe4
	 xF4iCwcmTubyCq0+aeSKXQSqAZXfKO7UcYn3+nzYLYYJXIY4IrcO3zSjTq5kcOVMLWkWk
	 yjhczjhDuo1fEYraZ0gCbbQBrFohFP3JX0DeFDvQInbozmrdaUqUGb/uyS/sjncyGXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323426;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lG3BlEPgZSmbWh+L3oM9ZzmIPeSYGFuyWMSdk5ZVoGw=;
	b=cvlUK7sw6GnWQ/7k9U4VQliR6rPSwqkBuDdDCo5zO+BcwJPXa5Zh4UQUR+cinEfhANS1
	 RVuP71VBbYGBMdXt9KHlWT3nbB4CAxWDa3Vr0Ox+gZFztanBJuq6QUupEyCwDJT3Q3rQF
	 UOPjaxJAq8EeVtnPU5MtLEsqmImuMaIQSUl/d+W1wbygFSTjDGfyHuKQiCqy6Ornlo15P
	 JFIxuij+QHMv+WR5deSMrqqzZ2a47OBBtLzhOcJfzTnJ+1HLcfwRGl1t3oPxYhcy3+HcA
	 eMLyClNSNL4+KgVAPXOHNnmaTWqpQKMdQ6m/82to06CMkhxd9xtT9iSoT4101TvvzMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JMcV+CjV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hIX7FOxI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86C36606A32C
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:30:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86C36606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JMcV+CjV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hIX7FOxI
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF53FvB144732
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:30:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lG3BlEPgZSmbWh+L3oM9ZzmIPeSYGFuyWMSdk5ZVoGw=; b=JMcV+CjV0PpikAlA
	9K49+QaVEE7mF0hTeq8x6EIIWQIEN2aRXhj4nmO5cEuW34tiNzNBgc784k3jD5e/
	3kCg7mqAklXueCu77ZeqNkeuzaRO2vshcZUTHxg0tTPL6Km4lELQ/JBSySF57QM3
	tYhI9G8f2Ydv+gpiiAS48lschYIU9DIpy0TQRbcmFvepp9cSE09VJHnFl5iPFBPc
	AK22TBHatMSb1/lNqvYdp5ZDw8MeiUJgdMazPajbohbvXdEX2c54Er72q7A4U2Bs
	y2z0XotWmjWxHWPRz8frlgV8BTjz8bzbtWDaWYNHTpswsw8XSTo3M9vU6l3QpixO
	EW2PBQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mgrhd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:30:24 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55eac84f7b7so1196901cf.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:30:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797323423; x=1797928223; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lG3BlEPgZSmbWh+L3oM9ZzmIPeSYGFuyWMSdk5ZVoGw=;
        b=hIX7FOxIJPQZQ4W2Fd5S1KbP4cZwjBTU82YHNE7VE+FNAvwJU+eFOPh8K6xXvrnSQs
         wQU2d80Dd301ye8KoHwGkz/RT6AjxJcwDYuXnaH0EDhzv0j/d+GCSX0/Lr2nWutll0My
         7b5MDYWNnrc0sLZcO9U9yXzoJZtj53+WXy2YV0zfBoWxegsrpLOlvQGlJY1SLKzRHBRD
         myZ44cvEFzR6NHm42dmqepym0X+Utf4OuTJwlL/IdiZVp8NXwZLs/5/rIQPM8h6f5HCk
         +LaIm9ZFUwx27EKN+w/dle9KGvt8bIKxhBBHWr5LFjm/Yt+7Kiu0wxeoqO7lZ6GwE589
         QZ1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797323423; x=1797928223;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lG3BlEPgZSmbWh+L3oM9ZzmIPeSYGFuyWMSdk5ZVoGw=;
        b=ecGDvwH8J4tT1ekmAbTbzkbX3x/3U7ZLzswzI4dcSUFLDo4q9vBtDbXFVOc38E3eJh
         iHCtM9gmfwII/D2+HvLEoPFcdVX4DMigcsLgk+ChA3trLYawp34NqkT/MhB57FJNDK8d
         rzL5q/sUoNGVVVpo43behUfhJtK6DNf/v+MbKOwlrRURf0Zjo8OJywP0Ly+5M8Bm3KgZ
         dYigwlMbkQm0/eUIYvrno/aYkZpytcnYh3BAc+VZb4anGt5tegY1FMq1K1s/ao4zD5jS
         0UMtSvdorTB3fyxyzXQDDnWKRgKgR+S/MJyoH12Fh9BIUzxxN/xO5zR4UZxLThyUwUY0
         qFuw==
X-Forwarded-Encrypted: i=1; AL+hErHBj7/MswkQY3nE1DXb7bGTjjUJVZ+f1AIe8HU0D/seNVk46mx4b7lJ2mjMFppVy8kadt5JhyNzyalKbEY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/uJUs2ByJR4UlRqCH0SvbmwK+pAOsH+DDCnD4LGU6/M7Mkmegi
	meGLypoxl8KgjIQED+2uIfrXwvrpGXK1zEIbzR+jixA69vNp7lKyhExzQDXH6CfRxEpyp1Wvpff
	GpI/hw9gmBshXguH3PFMf3kSnod4NB+t8VfEIl9XZwKgAQSv903Sw7H5vCAN1t8UEFfs=
X-Gm-Gg: AZFdTZeTsZGMs+CapqQKBc18buXd89sbaWhX9jNmBw0KODu+YIFRUwONWYYdgYbJ/Y/
	tWiwdomvzk61+MU75v6fD2kU6Rgl3cU4pBjTCk05dOwmHMdKGj5KzQyzBeGCXtWjjGpxGhpuuxl
	2AJjmfSBBExUWvOlUA9U7gWCsAejyA9FTdHf4Wy9HAL7V8MLAvajB0PjTRIvnVyQ3DOFRzaN2bb
	LucqnTGveGdwpdWbZAvnXYOyJqVsQBOXwxAkbvkB7yyYiFKIEpwzHYu29sUy8Sdpcb3DYmpezno
	ERNMnd1BrrxWAXMLJdevV5bmJJT0W+xwpLNhdswKkR5JkCYVIXdVeKEHWyDeT4y2au54fKIHsPP
	Df+LnwT5Zuqzh0Sr1JvVWd8Gs40T65gHBfP1jpn5AwDCmnvwI5HDHfAdzth3CBEqx4Sc7+M0=
X-Received: by 2002:a05:622a:a7ce:b0:55e:d23e:834f with SMTP id d75a77b69052e-56030290345mr29958001cf.4.1797323422673;
        Tue, 15 Dec 2026 00:30:22 -0800 (PST)
X-Received: by 2002:a05:622a:a7ce:b0:55e:d23e:834f with SMTP id d75a77b69052e-56030290345mr29957571cf.4.1797323422097;
        Tue, 15 Dec 2026 00:30:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ee96sm31249266b.33.2026.12.15.00.30.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 00:30:21 -0800 (PST)
Message-ID: <a5b84b4e-7d75-48a9-806e-b58a101f84f0@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:30:18 +0100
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
Subject: Re: [PATCH v5 3/4] arm64: dts: qcom: shikra: add PCIe PHY and
 controller nodes
To: Linghui Wu <linghui.wu@oss.qualcomm.com>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Manivannan Sadhasivam
 <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Sushrut Shree Trivedi <sushrut.trivedi@oss.qualcomm.com>,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
        Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>,
        Shuai Zhang <shuai.zhang@oss.qualcomm.com>,
        Cheng Jiang <cheng.jiang@oss.qualcomm.com>,
        Wei Deng <wei.deng@oss.qualcomm.com>, linux-pci@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261112083355.3884737-1-linghui.wu@oss.qualcomm.com>
 <20261112083355.3884737-4-linghui.wu@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112083355.3884737-4-linghui.wu@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: AOg-vczLFvaGexXvBaz3XkxwFrpCp4xt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX4dfLxJOYTzgh
 flWuXbl6kfkCjtV0epQqp41eV/V3ozDYlZSvsoJlRjw7QkzKMiNVnLUx4BqnU6flRiw+PfVx83A
 Uu5enkpBIwceg6ThNB7IYTfSyYifMIiJ8RnfCGXT6TDcSvd7stGJ3hEdc54aSRU/YiAZKTWOAC9
 lg/dxz07V7ljBy23q9U41a6J9xC3II1o5jbxisA+h6k0phkVqp52+MvwHMsh8W8Lua7p0d0sCZM
 cswYk98W+P4uF8yDUVgYpqqolQOqLd4LFMrZqam3AoKSkIMh33bGFh5/zGgaLrXqBZqKzNU/dIV
 fKo3sDaOn1cSYbkWIydq+ktHdyIqrd91Yd06WrqTAelUuW1AKDy9CkARVgc2VpR+13Ks3vWMrM8
 drg0g9YDr9CPszP8nEMmICbdZG4ik9gJHF2tGty2YgO/l7ycFvsxftVUgmGVNoOtPD1oJwD5+2D
 OFy5LgyAHekSO1xdHOA==
X-Proofpoint-ORIG-GUID: AOg-vczLFvaGexXvBaz3XkxwFrpCp4xt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX+KZmP3iWQkS5
 P7UdCwdCAHke7IRNNMwOGl0yDAxgM8Cw44nGJ4q8J0M25UW066w89yvuZZZgj+B43es2XwT4ydi
 DyRr6xIm5jeTN4DrN4DybrU1I4FtWY0=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b20faa0 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=ZF63a5qkG-hTuJ-ig8cA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150033

On 11/12/26 9:33 AM, Linghui Wu wrote:
> From: Sushrut Shree Trivedi <sushrut.trivedi@oss.qualcomm.com>
> 
> Shikra supports a single PCIe instance with a 5 GT/s x1 lane. Add the
> PCIe controller and PHY nodes for this instance.
> 
> Signed-off-by: Sushrut Shree Trivedi <sushrut.trivedi@oss.qualcomm.com>
> ---

[...]

> +			ranges = <0x01000000 0x0 0x00000000 0x0 0x60200000 0x0 0x100000>,
> +				 <0x02000000 0x0 0x60300000 0x0 0x60300000 0x0 0x3d00000>;

There's another qword space in the high address space

[...]

> +		};
> +		pcie_phy: phy@45ee000 {

Please keep an \n between nodes, as the file currently does
everywhere else

Konrad
