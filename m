Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335279;
	b=e8otb4QGu104MVGVf9xmgxNh1EPMuOhd1HQ/+UAz5KxFEks9rULM0QpMRg/tV8l1e8TW
	 HvgDOREDJGnzEU+WvsCjUx/r11EiWUu61AXaxgRK6wdsArReLMvfm5S2CrbEuvIuK4y3q
	 pEuncliT7l5RXQj5/CovLn/aGTATuCjHDhLRG+ymg6KeF014u6aL+YAHOyXsWW0pnjrno
	 rixgxBz1MdQhqnDX2mPgDQljdRGjdLcQ0zPVm2/ozz002vMg5LQ2mu83HLr5jbmJSlB3a
	 q2QNxF8WejCN2tIc0dsAHqhhHa2pnLZVCGJgPXtzcND7lwzvitvoUfx2z5oeg/yHWyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335279;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IXhHB7F9hdaW9a2JUpwc5NUaVQ9S+uopSAL/kaWu8fE=;
	b=swjUY8ALizNK8sqkclEldjSKp8kLAhPjHVwpoDGU/ZPgMvDecBTUg1OzuKRNyfTxslIU
	 2rwCPdbD/QHnxlQ27/OMZcdTcME74MpN2cCrX1ppbwGPqrkXlUdclgaNPK/zz5FfM4uX3
	 vpVoUYxzZgOwKKGKkEzdHKg0kdMjMYixupnBqOpv9MNwxbQfkgSGyVbSXhXuLwFdYN9Je
	 srmsdZFfKPu1gauhUtB8nUN0alfp8lbO5XRYUWtKkOB8mGqF+fiCVEW47REYcJL7fUAY4
	 VKE8l3NRUaAOvuA4fOT9D4LY8dfI1aLExewBve9gZPdB9Z/4mxz1lPzqAaMjF3GY6ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K8XXg3FM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="gD/k9t4N";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA1D6606A324
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:47:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA1D6606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K8XXg3FM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gD/k9t4N
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFAPd0N144823
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:47:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=IXhHB7F9hdaW9a2JUpwc5NUa
	VQ9S+uopSAL/kaWu8fE=; b=K8XXg3FM4fE1ia4Ak0n2nggeF7bwXsxQny0cCWiB
	EwOflH3YiK9hTGANEQrztfsG7qRTxD3gqAB1Kv7xlhlExQk7eF83qwL0vt0Zm3Pi
	pgAx/Io//aYrQ37OkiBlR29yZzEXcPbyhzbe8biGD5861CBccFwgSfJtNpnBQHw8
	S4RSpUjAzDPki5+mWfoOvgN5yJduAI4dEZt6t4i53AVEzNWf3w5hEvwTONS4ddW0
	q/0uki9pyaAW/cXk/XgrEQ3ATDjvYxzZs2kJP2YQcKzeSRcNO4+Ahq0JpVZZU6lk
	9MdE1tkU7JB6Ki0Fmlu8mUU8pICDJowM0BO7U77inmcVxA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mhpus-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:47:57 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d7544d113so12887921cf.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:47:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797335277; x=1797940077; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IXhHB7F9hdaW9a2JUpwc5NUaVQ9S+uopSAL/kaWu8fE=;
        b=gD/k9t4NZ1B0Ha3mu1y6va/HOZgNywyB4cQt98Vu2+shBdvcah5TgfTAb3Qmo4gMtz
         cPFxOMuqMVUXNA4vRI44gfj/diNhZj2aFUGE9Nsh0/GlFdYWGbKjrzn4nZuLPpa0y5Re
         Q3Mvku5wo5/TyFDjqlvKJB13tHQq/+uJJk8ziyQFe1h3NzHFpghX23eYLIuUV7UQrT2k
         Qrx9RqQJrxZ7UjzPkFbVmqW0336CzoyqQHqQzsyqpI4MLyZnqiN6NKoXvOud3PZVLBu+
         2gkn63Y33TauY6Ov2KCmVdde1ZJA6LnP7L9I5y8m0TLbBnqsdJARaSncS59VIXgH5SA2
         4sPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335277; x=1797940077;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IXhHB7F9hdaW9a2JUpwc5NUaVQ9S+uopSAL/kaWu8fE=;
        b=Sd5RXgnPwEbYQxImt2OCVxc81GdNMRglbLTrB6xd0KiIi+Ahaqw1nkPldkfNSboh72
         8N+hoEbRJJ/BS6OWuJmVCOtxIydtJObl8MM72kZKzUWeswcA05hQy/1jIXK33WzOUgoG
         Pza+pEXAYbBLK6bLBaPOpn2t5h9fXUlOoEtVRFn15zx2GlZ8VS1vWaR2IgIzlZqx5EMH
         0zEwNkyfDvFViIebkXbT0eTsYebYrzu9bHj11vengDZXBPvFLicVF/erHm3x2eX+xkqL
         sWOH54dXZGg/yP/q92sccsk6tYF2QzhIAHAtfrkPlnaLqbPnpIg2s/2EkZAIWyPRps12
         a+WQ==
X-Forwarded-Encrypted: i=1; AL+hErESa4Eyq5c2sUGZtjeRQHDrWvJRhMEYIu7N88cPJ91eIMV1CdMpvoH3QIjiZbbL5iaVC4Y3s2YfWcducKU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEH8fCDjgnMvKK2OkKpIaczlhG4t258FxrATQTmc1tne4JePP/v
	MZ68ikGMoHLtc78bV2KGg67WcZkfiLbDTD9D3Vjbkn+EDK1z2iIN1hifBk0gPEBbJXdDVH5noFi
	otjikCP4usKhfOHBqKw2XBb09ssp1VgF/Hn/URXprYbU+3SxliKfCbEsGz/Q/B4MAB7Y=
X-Gm-Gg: AZFdTZdsjkSsyyJey5VNyQZSBjxN92HSBE7x6XPrb1lsa9VptxiGRW/VUp0o4bwAwmQ
	A4Qi+il2Kw+SoS2tOnwU4Xf9rZofz8Sk+azv09GTczq05E2hWBWE6ZbFalVZ2uQZnL7eSbEkVsY
	VxC2glnplvgw84X0YUImgL6oceTqtQkS34GNrI6yesWlXxYdAPYoys9vnG+zX4awRWlsG87MTQQ
	Me5DFrlNLZfdRkXGMuZvmXg8TeGiafkhDVJ2A+XCJ/Xpbp4G7SqZvEhsX6t7Uh08iXv1XPPfiDN
	ombcGwApksuVNvKZGhx87rT4iiR8mVsXnkudVdkVJhGRIZ2wxnngl1lLs1A8QULGBpIe40ENg4l
	kOIPrkO/pD3X/ItBYE7mgd0JpIdxGjePPb0xq7kxJs3A057EMCkIRlR93FFH2k3Ebfo8cw/WRGw
	==
X-Received: by 2002:ac8:5e13:0:b0:55d:32ed:38be with SMTP id d75a77b69052e-55eab5aab78mr167612571cf.56.1797335277051;
        Tue, 15 Dec 2026 03:47:57 -0800 (PST)
X-Received: by 2002:ac8:5e13:0:b0:55d:32ed:38be with SMTP id d75a77b69052e-55eab5aab78mr167612141cf.56.1797335276434;
        Tue, 15 Dec 2026 03:47:56 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f5807sm3330996f8f.22.2026.12.15.03.47.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:47:55 -0800 (PST)
Date: Tue, 15 Dec 2026 13:47:53 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Nabige Aala <nabige.aala@oss.qualcomm.com>
Cc: Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Andrzej Hajda <andrzej.hajda@intel.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jonas Karlman <jonas@kwiboo.se>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, dri-devel@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v3 4/4] arm64: dts: qcom: glymur-crd: Enable HDMI output
 via PS195
Message-ID: <dyhar67m7zriasguncxqk7bkye6so4tksqryzhbuve6snyslhf@effujdhz4ggg>
References: <20261215-mahua-hdmi-v3-0-be6111fdcc8e@oss.qualcomm.com>
 <20261215-mahua-hdmi-v3-4-be6111fdcc8e@oss.qualcomm.com>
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
In-Reply-To: <20261215-mahua-hdmi-v3-4-be6111fdcc8e@oss.qualcomm.com>
X-Proofpoint-GUID: K-vwzgZYaAvZqJviSyHRbG1MfNAyMDM3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfX0HQiN1QxZc1M
 mNJi4d0GbNcJo64p7VYgjrV5lKIXGNJAbUj9KH0je4skxKgRMhRGZvEFvKgfe/Qox+2Jexe7Yyv
 W61DbhdCSZda7z8zOmU54hp8cPcV09vmrLceakASb8ooCwXDRpKcc3G1jz+FkCTk0N66osAaYYS
 JAn3HiZBTJ4cpodi+USTkkFNlUt88O8vIkgA0r8Q+lG+q0QLOyo/EDF4effLzXYYvMmxAO2Litk
 Qhp99C5SU7JzT7NzBDpi8DlyMzJs1Gqo3egMQCfiQFcOLp0Bbt++B38vILJQ+PYyAlu7K1pUELX
 zb1IdobIeheJJpuagkjjJidQJelXUP27906GvarO32TffKuT2toE5JTt6C0JjFZr0K7QBWlLacI
 X6vZTwYDE4eSrt//qFcZhPxQI85pw6WrHl8LWngOkBY3YBpe7BtGWarg9vzqKWqC13r6SgdngLk
 A9EO9yopidBp9k5da/A==
X-Proofpoint-ORIG-GUID: K-vwzgZYaAvZqJviSyHRbG1MfNAyMDM3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfX3Me2bwOAweaR
 CLPF0RVPpsNFBc4mbVsQUWnLpasgir0eETGGDMmvrq2TEhkwn41t6bxTkVngvkIQk0AKoxn09Ya
 8MuwfC1IWCEmpz1R/dMLIPstgmx3JK4=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b2128ed cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=PNVNQbLzPbY7xtuZYiAA:9 a=CjuIK1q_8ugA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150046

On 26-12-15 12:42:46, Nabige Aala wrote:
> From: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> 
> Enable HDMI output on Glymur CoB/SiP, Mahua and Kalambo CRDs through
> their shared glymur-crd.dtsi.
> 
> Describe the PS195 on i2c13 (qup1_se5, GPIO52=SDA GPIO53=SCL). The
> PS195 GPIO11 is pulled high on this board, selecting I2C slave address
> 0x48. Add the three HDMI power supplies with their regulator-enable
> GPIOs and pinctrl states.
> 
> Connect the four-lane DP2 path through the USB2 QMP combo PHY to the
> PS195 DisplayPort input, and wire the PS195 HDMI output to the HDMI
> connector. Add the GPIO126 HPD pinctrl state to glymur.dtsi.
> 
> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
