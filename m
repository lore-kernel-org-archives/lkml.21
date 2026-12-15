Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360263;
	b=IxpewW0QJIIwty+I/f8yCU4XICFntGzS74em52LLBgqgBDg1Wadv+5NOEuAuzTu46WZR
	 gY+o4UXlF9uQ6T+qVSNfDsQbLYb6VBe26e6dxkC02PCEAvVQUuAksBXZ5lpk+7NvWOz9D
	 6AbgfOxAXBbwP9Hl8sJYv4iBMSSe4XwLvBjUMJICkTe7aX6Md+4iSLNHXMwX5k7ZqWW9R
	 9ZcXR1HTqcdLMNEW+EYq3rfxoZcBS+/ziBWpFMpHQ1EvLcb+PZbfqkFxYfK9KyzEnCrpt
	 zsqzeUxtSYdavaDSZCyE76bFU0k45Re3ZwuDXbaW+fRXW7uQN2oUcIS4T7gl4OqzGUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360263;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Y0WyUpYWbydVeS0i9awbA+9+bEwxab3qNvuWDU1UtE4=;
	b=Z7iIeUhTE4PTnnbtRVu62UOfA4qOv9bGW8uJCXTyYddOTnSfQnbbvkLY0DdIiBRkZb6D
	 OpauQECBSFVeJBzR7NDkvTSQIxOLaoSsWxxYaBOQ2+7REvqFUvm2DtItzcUCohL0dQ7bZ
	 qlIO1kUyDoS5eETwUneQBAIOXEx3+SokNEM15RW7A6CI2aLQoK302Z6FAfXnbvQ5nvwTS
	 bdYLDOnm3AwC9t1GVR4E6xE7qJXc1EFZHcnlbXKVL9EHS4lpk4inzHepFYcImPXqpYhsR
	 aqqh1d50ZKoVSvdku87D5yd0GHMy3VZOoNEnkBuLgDpqnSdsi/8yWDGkSmbXzByljSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YHS8hXHz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YtAWlCXv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57351606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:44:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57351606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YHS8hXHz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YtAWlCXv
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFIe3Hb2028557
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:44:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Y0WyUpYWbydVeS0i9awbA+9+
	bEwxab3qNvuWDU1UtE4=; b=YHS8hXHzgN+DukOLOgM8uytHMN/FKo6bYFHcQPi9
	RJnG4vfud8MLCSr+UoQtt6HARScC+rG3Ia+3RttQ6nuyJM3Nfiiwsgu8PoYv5Zxc
	PALQIUgGPZqO5zAuqrUTU4uCY4L+neGVmmAAJ6nRDxW50WRjDoocdDuk+GtvmVCw
	SThBZr08+WpZedaUfyWIkfRez3v6z9/U/MH+PqaL5F+G6F/bxlp4hhTOIGyNB54b
	WAley9alDMO9ygkqEvBa31eDpzu5RHkYxku7bBUzbdFbHIWNm7yOnPD5tDQ8MQIb
	na+EdcH6LFxayCYjb3I+Cn+xrYdDNpvjO2qbeV97JZ5z2w==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f00jk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:44:22 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99089f9591aso285414241.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:44:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360262; x=1797965062; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y0WyUpYWbydVeS0i9awbA+9+bEwxab3qNvuWDU1UtE4=;
        b=YtAWlCXvqqWKAtfFk0cSfSJYaanbEaD08z0utWndpKOIZfTBCCPiQpEiiJ+jwAaaNV
         jEUcsdScvGsUSKRQ6Wr2zLF+PAS7Q5wtBp5Qv2fj3vaKWoQ6wnDOkA5X665UKrvP42+D
         zt+a/lcWg85Nv4rPm3xbziJw43mDSGEJzlZO05pPx2G35NQV28fD7X86xZlBNmXaGabh
         D0pjJ7u4WOYrvlRc9q6y2DdqtOh1vyIy7MU3o7BdDRxZ1evj8n8bDqmzvXtqbVS8r+J+
         gOxS1R7bHa3BIo1yq3lMzkVLdmZ/ZuSFPPgYGzPhtDWP91R0gdPUGQJVfhUNQ7/m85Nf
         i/WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360262; x=1797965062;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y0WyUpYWbydVeS0i9awbA+9+bEwxab3qNvuWDU1UtE4=;
        b=EBGog2QFdvYA1BhyHMKaL215TFH9pvMP6F3OSwnPEoXSiL7Xa1lDEfQDiYYJpsEvhR
         ey2Zd3+5qCUnDtcwBVETmO0WbtCFOxcPSO+o2kQuszuRNMXaWE4E79u71swBEJN6fp9n
         VyzLjgIyj3PK7Z+QzP8bCa0mFl+zZnXGcLUNSX6ufxlkk3WDO23ra9Ahg+S+m1/eh1Q6
         mp2apVMhVJMNFfMo04Uk6iodroN5xxWEVqGALFGDGMM2nT81rqhTJ6Z0gyl8BmToMIt+
         d8WqY+4DjuAiuLP6I9Aep1HvFDQv7pZkJ7JejXJthSVeetibedYL1gvU32imM8+oAMKX
         HpqQ==
X-Forwarded-Encrypted: i=1; AL+hErGw4VEQyYxU9Op7DyfBNALeIpZqAGtAb+kQ5skfF1B20vvuHZST7LlDkK5zEHN21iJswshWKp43EByDZXA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPa5uq1KmTAUtWh/wSLeZjqvqV3ojNISFnpPPSPUxtgJNCULQk
	IfPWVBJ/iObZfOzkA/vnCdY7kh4zNcoShi39rN69cgwsOiEVSeG1fHpyIa0DefF5BXf6smCU5no
	z8AapyPlt3FRoYTb4LaFSrHx02pLgnqwZICECjrmo2a/qrA43nz8PIOVzqxXUVSxfslU=
X-Gm-Gg: AZFdTZdcRxMsb0Yv9JDQBPUa1+SlAMU/8s4YxJBVVhl9DE9VbXD2QQJTsLhwO02bGnD
	7pSn/eiFzfMWiVOKaivyy+0gABUnw9mXdS/dfyWUPcSPh3Wf9lQjs4UkRpqAvdLL4iD/IQdRKG0
	t802KysWxJddGmboK1ejh5mhlTfn5EYPI6DlW1MGWse6OpyXDgi7ruOfdD8Q9b55maSItf3z7jK
	/FktBKzow8kShac5QMv1gi1DhuGT6O5u60FaBBewS2o+/qSyaowsusBic/9KkDhpgucUbsfBNQA
	n7nPDMaAI4vb008AUK0Raw8J4G11Kf/b7PSFGIwqRsxgr6GmoBuZv6dWXegKOUJHS2DCGNKSs27
	ACtmiaFkfkqZ1v8Ib8XqV1XJ6Hn7i41dUv1/syrbkTViXBBegGoHOGi+/91kdeV8n8UoP6jMp1C
	5/qQfXlxlDsvJLxaxiKdl5/4oKghPD1hevWq/wd4qO9K8CsDzsqvsUuOQcV0uJRY9t3/LfLlM0
X-Received: by 2002:a05:6102:3f01:b0:7cc:26e4:1943 with SMTP id ada2fe7eead31-7dbd04664e7mr241300137.28.1797360261706;
        Tue, 15 Dec 2026 10:44:21 -0800 (PST)
X-Received: by 2002:a05:6102:3f01:b0:7cc:26e4:1943 with SMTP id ada2fe7eead31-7dbd04664e7mr241267137.28.1797360260958;
        Tue, 15 Dec 2026 10:44:20 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403ff93asm651013e87.30.2026.12.15.10.44.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:44:18 -0800 (PST)
Date: Tue, 15 Dec 2026 20:44:16 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Xu Yang <xu.yang_2@nxp.com>, Peng Fan <peng.fan@nxp.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Peter Chen <peter.chen@kernel.org>,
        Pavankumar Kondeti <quic_pkondeti@quicinc.com>,
        Stephen Boyd <stephen.boyd@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-phy@lists.infradead.org, Greg Kroah-Hartman <gregkh@suse.de>,
        Peter Chen <peter.chen@nxp.com>
Subject: Re: [PATCH 09/10] ARM: dts: qcom: msm8974: add the HSIC USB
 controller
Message-ID: <3x3rb2oumtiflf7b7vwasa5tbuft424brltof6athpqnjdvgkh@bavxk5gnxtbo>
References: <20260810-msm8974-usb-hsic-v1-0-e5f93ea76ffa@oss.qualcomm.com>
 <20260810-msm8974-usb-hsic-v1-9-e5f93ea76ffa@oss.qualcomm.com>
 <6f11fda5-43ed-46ff-851e-e571be749a31@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <6f11fda5-43ed-46ff-851e-e571be749a31@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: _XCA1wDLPTenK3_-V3-4csynhudJ2RBs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX0/u4x6MQucao
 ABFKxeNL4EqM9gaxtF/MWse7Awci9sPOn/j2k8gbtY4FhnS31wNr4HsEpXlym+r0S4NZTwyx1KW
 eeHRN1RkINmxMHj02pTO3qKg8wUP8oWAuKMzRX9r6DCtmO6s/g10ZqhhyEqe5Cmjt19IL0dMmbH
 H/qwxf7mvyzGpFAKWKBJuArEI1nT7WF1lckJYZ4IzZiiSmpxVqpcb9FENdjsmp5oWQW4bIg6wg9
 vu+sTK+CFXV5h5pGgRKyh/dagoDAny6sLdHB4l9cxqlaAFPxRwQ0iTZ9NKmbOBzEsbh1UNOdD3I
 lgyNRYA/ITfzKzcmjabmGnOfiLbkLWnRIp1V3D1IFqdis8MZoLcxExnTW0Amb9hOgbV8HQ1tVgZ
 jgsSbXAKRhSmFZpYVLw4xMSMxC3ITBWSdet4wBD0hfKf4WDbCO+IfznFoZZHPpUd0Qby5wWijel
 gf3892DkTz2lvkell6w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX9f7B7/7KUUXP
 gJbL0zPgbufLDunGeA+x0l0mNoI7HGcWfuzOBQ1r4BvLxTBr34E+v3/O8FIpPrlbI2T+YPl38ZW
 z27lH8IvFCtJCXdm1KBEc+XKM6v1Dvk=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b218a86 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=FM-B9fZMb5vGLN71cy0A:9 a=CjuIK1q_8ugA:10 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-GUID: _XCA1wDLPTenK3_-V3-4csynhudJ2RBs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150074

On Tue, Aug 18, 2026 at 12:16:27PM +0200, Konrad Dybcio wrote:
> On 8/10/26 5:42 PM, Dmitry Baryshkov wrote:
> > The MSM8974 HSIC USB host - a third Chipidea controller with a
> > dedicated HSIC PHY on the special hsic_strobe/hsic_data pads - is not
> > described, leaving boards with HSIC-attached hubs or modems without
> > upstream support.
> > 
> > Add the controller and PHY nodes. The PHY is a ULPI bus driver present
> > inside the ulpi subnode.
> > 
> > Assisted-by: Claude:claude-fable-5
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> 
> [...]
> 
> > +		usb_hsic: usb@f9a00000 {
> > +			compatible = "qcom,ci-hdrc";
> 
> I see the driver determines whether the controller is a HSIC one by
> querying the compatible string of the PHY.. fancy.. would it be
> desirable to have a separate compatible for the controller itself, or
> is it more or less the same vs a non-hsic one?

It's the same core. The only HSIC-specific difference is skipping of the
ULPI_TX_PKT_EN_CLR_FIX. All the other differences are on the PHY side.

> 
> > +			reg = <0xf9a00000 0x200>,
> > +			      <0xf9a00200 0x200>;
> > +			interrupts = <GIC_SPI 136 IRQ_TYPE_LEVEL_HIGH>,
> > +				     <GIC_SPI 148 IRQ_TYPE_EDGE_RISING>;
> > +			assigned-clocks = <&gcc GCC_USB_HSIC_SYSTEM_CLK>,
> > +					  <&gcc GCC_USB_HSIC_CLK>,
> > +					  <&gcc GCC_USB_HSIC_IO_CAL_CLK>;
> > +			assigned-clock-rates = <75000000>,
> 
> Do you have any docs that would detail whether we can run with the
> slower, 60 MHz clock here?

No docs, but both msm-3.4 and msm-3.10 list only 75 MHz for
usb_hsic_system_clk_src on 8974 (and 8226). The 60 MHz entry exists only
in the upstream GCC table. It also wouldn't save anything: the vendor
fmax for LOW is 37.5 MHz, so 60 MHz still needs the NOMINAL vote that 75
MHz needs.

> 
> > +					       <480000000>,
> > +					       <9600000>;
> > +			clocks = <&gcc GCC_USB_HSIC_AHB_CLK>,
> > +				 <&gcc GCC_USB_HSIC_SYSTEM_CLK>;
> > +			clock-names = "iface", "core";
> > +			resets = <&gcc GCC_USB_HS_HSIC_BCR>;
> > +			reset-names = "core";
> > +			power-domains = <&gcc USB_HS_HSIC_GDSC>;
> > +			phys = <&usb_hsic_phy>;
> > +			phy-names = "usb-phy";
> > +			phy_type = "ulpi";
> > +			dr_mode = "host";
> > +			ahb-burst-config = <0>;
> 
> need required-opps

Added in v2, together with the GCC being powered on by the CX domain.

-- 
With best wishes
Dmitry
