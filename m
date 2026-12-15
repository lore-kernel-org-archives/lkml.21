Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360126;
	b=Bj9g4E9Qg/mhRQA+6xUhW7vi+rTNjbJ6y9oJa8lhYJeQkFoTj8zRlwtMwQiFhq4vCca2
	 OY8W2nGW/VUmlqTILNBKElEfICEzb/GBTrUwbYYcz1ndOu3DeaGuDcq6sj0vJs2sgPNkR
	 GyrTFW6z+z2Slm4U5VbMxyHa1Y9tG6mp2Bd65Rf2u1LryJMCYexLz0bRRUSNkXORqizeb
	 qMKHviHp6CI6Vjx3hgwy8SmZlcDMZ8BFqcptTfzzcf+XydLRohiD0APHDEIqQsLsD5kBs
	 SWBONceo8kxgxaL5Vn+79u8KJ0VIfMw3q0cB2K+P1kMKWh3jLCVK/Dn3vQwFfxGOKDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360126;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bfXF1xB/02EqIfXeMiuhHBxZ6oNng22pi+FALHzePyQ=;
	b=fhq/18ef9GBF21PmpY5VsMlQDk4C0LP6dlhFgKFcPUKScwwSTf1EXzc4YvtJONkncG6M
	 Ly5qHR48+n2+qaLhDb4vx3234vdeqLWibzmpgNZ2FINAtypzMcX/yExTKtw2DpvRu9KBC
	 YQ9zDwyR5B1rPLOKfcuIzZfdfpLzxCV8PxWZyL42aqRa5hfqrEnlPzEd/h8UrLQEky8B3
	 4ikYKrFJVmSwPtp+rVMIJ8QAIBnYgHgWFAVBu5OCXJdHCTuaNoRzfXSZ3NwFHVTLLBVD0
	 yPkrTUcgUyQXeQJe3N2zDHOpu0WYxfyd3arEn/pY5iiDi8i34Dw3Q5sHtwdAq40gUJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lfFABHdq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PaXwuJc7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBBD1606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:42:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBBD1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lfFABHdq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PaXwuJc7
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFIe4t32028661
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:42:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=bfXF1xB/02EqIfXeMiuhHBxZ
	6oNng22pi+FALHzePyQ=; b=lfFABHdqobdXeXmzsRd6/NpFOEP4TLdlqOwcoAZK
	qCRrT0PdxMq1sQcRdHpN9v2uIoqBqY1qHV7+JURHJaMV8G40V7XhZXeVsKcX7DYB
	H730SzIoTeIcy+C3906wbEIOqUqINylWhs5ee5ff1vxKYnBZzj+ut7MptXKYTo1G
	YioPyv34bFsQp1qwmAjNjqwdoFlaX5TNDUFnVNrdgqOMxqBH/vK09OzlzSDPQOT1
	62y8jxR1G3Fs9SppRkSsme9ReaEZ7dJKJ2YV2rhMJ9cM1cjelN8o8Uy1SMzi0pBz
	+kiGOlLa7FcHvNltzIkKciN0eV8LtrzN07kbTXKaXTkkeA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f009c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:42:05 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55e6eed6e76so26216771cf.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:42:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360124; x=1797964924; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bfXF1xB/02EqIfXeMiuhHBxZ6oNng22pi+FALHzePyQ=;
        b=PaXwuJc7rjcoLR1lzXByUWqQG54wnmaXQrPC7x/QEOY0/wP6CpZ1bRVramdpfBvcgu
         F54aiAM2qwMNdvn2NZCYLpxeeqOrZeWMvzWpPynFKMvpWGmAxUxwViPpaDm+jOA4xbC9
         PEdw8UW6/fteGvUhnF7SU+JDrN9a+YQJ2A6Y0stAApasFrxbhUq2glIEVm4XK67RONOr
         lMkeOJsIAuh0QdiVkMamDoQPZtrroW1E6mHskJI48L7XS2zTIpssFEOY85bDj9OqzYGw
         NEL4a8GCMmfIRhj2QZp6GD5FUlXYIyp1igPBa5aIefkv6i/bwGOCswpwMc2VwOj0putk
         PhHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360124; x=1797964924;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bfXF1xB/02EqIfXeMiuhHBxZ6oNng22pi+FALHzePyQ=;
        b=i9e2ic4BYtKX9eauidNZwdNgwolWcF1ZBsf9HUkJKnO1EgwAz55yTXcL/u0vtr19QL
         vnWZqXNlvTIha5nYLR5E6Jqz+pgM4OwdydsOFKzMZaEUdIPMLevrxK8LMSFPa+F1wzvg
         KnW1PGap3edj1qUu/kNWE5xhz7e3jDV7wRiBvcJQpjkFQfpzmmQmwb6c8i3NRfdVcYZa
         HZxrxxOdc0syhglEStFn/chcHGYs4cd/K0Tangj1qP7fxTZ3bMjkXH9TJpLuYtSPkMP3
         wyJswUgrH7KaXPlH8Pk5xfr8zS7mVX7TLoy0JWBCq8JBB3/92eW5TzlcNwQdtvLl2MCA
         ymAg==
X-Forwarded-Encrypted: i=1; AL+hErH3pRi92Nr1yI8DYv52rYgXiKEyE6erqKQdnqQuM/gSDN5ujuQDwHPw6JordSRJKYAepGGb3Ih/CYu7z6I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcPtXUZ4RJjiODgX3HCn908u4w7V6X87Gfebu6V2jTPGG67PGe
	rLaS2GC7r6L+UKWNq9jqEkKCC3T9xytRiHv7BUp9WxeVyel1G8X/+4FWMI6tle0+nCxh3Iz5Qm5
	7TZON2tFt9SsPC3WYTOP9IiDP2QLmRLvM0xqa0uzoRUgIetJTX35gXiciE29wXHBEPo8Xi6gUVO
	s=
X-Gm-Gg: AZFdTZftjLalXafdGsedUeso4CpEk+VSBsD53CbRK47gfbJf7e87wh61bs7290deSKG
	mvec61M8S7hlMfSbQhcEylF4wcHcA5w1CtFU47ixy7Njw/LH4JAKt270TFxNgyiD0MeTTGssl3q
	7GQ5FS3eZ8b64eIq9sGkhzC9FxnnBCXKVLP5b9GDyPKOU2K1/wjposEf1zhQpE37CeP+snBzc/R
	il3jOeu+jOLJa5SkzFwwzoe9QrW4VN1D2CDTplgcdlCW+9wjuf4k5Fq6S29fmCN7ma7IQYWvCA4
	S93Jx51vMcz1cNq2EUiYRyUjVDWK59gqneiEJGvEl5IwLDYwj+/xccFh25XUFYp5aLau4HyMm+3
	LzyOwXytjx+xByCZUi1dXH6TojTs9gCtjtF3GfMgcYj1KpNlXU+dr4jbDPVEYz8ZBTKwOfNNl0l
	sHSeovefDfCmYB7heObIV6H0bjFbAuoba42bgmU1uNda0jKpfj/KbReY29la4OGewZhY3MfEyU
X-Received: by 2002:a05:622b:183:b0:55c:5ebd:881e with SMTP id d75a77b69052e-5603dd8d500mr3080091cf.21.1797360118158;
        Tue, 15 Dec 2026 10:41:58 -0800 (PST)
X-Received: by 2002:a05:622b:183:b0:55c:5ebd:881e with SMTP id d75a77b69052e-5603dd8d500mr3079591cf.21.1797360117368;
        Tue, 15 Dec 2026 10:41:57 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm640091e87.78.2026.12.15.10.41.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:41:56 -0800 (PST)
Date: Tue, 15 Dec 2026 20:41:54 +0200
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
Subject: Re: [PATCH 06/10] usb: chipidea: msm: keep the glue device
 runtime-active
Message-ID: <7wrms5nfqbelrtldn2gl4gpuwymqbjhsffqaauzjocudks5l45@kakews54knbk>
References: <20260810-msm8974-usb-hsic-v1-0-e5f93ea76ffa@oss.qualcomm.com>
 <20260810-msm8974-usb-hsic-v1-6-e5f93ea76ffa@oss.qualcomm.com>
 <c72378dd-edde-49c9-833f-d107f6573989@oss.qualcomm.com>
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
In-Reply-To: <c72378dd-edde-49c9-833f-d107f6573989@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: i2iG5qEwqmwkw4P1v8nhzQgcL60UpunU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX4NeyBPvoNi+t
 Ink/gHyYN/+wN05Mfr1cngruFVpNkW2WkKZ+Q+QLd4pXkDHtkIvBAA1dAnUICJJLVYYKRXV5Evr
 PljHOVw8Zfp6THK/LX8HhN4zAePbhIkTOA8VblCZyIooode6EJ9jedBA83ghz1JJ/tdc0amoL8V
 SLJGYYuduSoCucHJc4Gxm+dZMf5f/jQEdBq8nUVW10a+4KBdji/5e8GbJCsxrap2b5lImaFfTwH
 p7MPZN6whaT4hKhOkD47rsEbCGcJ6Ih2J6FD6dvRHMBfQlhgxm68eKyqNVViPyOpMAWI/erMeE0
 d2x1lS3fA0R1f+2PU68MS8YHHjXZJoBIqiyOwqzonCIt5KGsVqMGxNpIaQVtmLERWZNFWjN+U3H
 J/rjYGmLk/20bYvQ0TL82nRZd5/Kj/UNmEBj2/z7AJJCh6+G3wVc/NjYUaVbKcAp8OxeWYqGLPL
 pAa4R7x5yZDjNquUD+w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX+w2WLBU+CjIM
 z8CS5elWqldayyXevH3Vsu8vAoPbNYsCEy+O8xoto97oQKG0XZojdzr3clCCmkW/ZKzlJzDioS4
 Zh/RYCYx+Jm9DQkGfE82R/st6T5Mf3w=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b2189fd cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=JfrnYn6hAAAA:8
 a=EUspDBNiAAAA:8 a=hdWFvRFsCkmbXaADS14A:9 a=CjuIK1q_8ugA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-GUID: i2iG5qEwqmwkw4P1v8nhzQgcL60UpunU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150074

On Tue, Aug 18, 2026 at 12:02:14PM +0200, Konrad Dybcio wrote:
> On 8/10/26 5:42 PM, Dmitry Baryshkov wrote:
> > The msm chipidea glue enables runtime PM with pm_runtime_no_callbacks()
> > and nothing pinning it active. Right after a successful probe the
> > driver core's pm_request_idle() runtime-suspends the glue (the ci core
> > child has runtime PM disabled, so it does not hold its parent), and
> > when the glue sits in a power domain - the HSIC instances live in the
> > USB_HS_HSIC GDSC on msm8974 - genpd then powers the domain off
> > underneath the running controller. The EHCI register file reads back
> > zeroes, an onboard hub's connect is never seen, and subsequent bus
> > accesses into the unpowered block wedge the interconnect, eventually
> > taking the whole SoC down.
> > 
> > Pin the glue runtime-active so the domain stays powered for the
> > lifetime of the controller. Proper low-power handling can later be
> > built on the child's runtime PM together with the HSIC wakeup
> > interrupt.
> > 
> > Fixes: 2d0cdcc5a0e4 ("USB: gadget: Implement runtime PM for MSM bus glue driver")
> > Assisted-by: Claude:claude-fable-5
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> 
> FWIW downstream seems to implement "real" runpm, so perhaps your
> agent can have some fun with that

Yes, and it's a separate piece of work. It needs low-power handling for
the PHYs, the HSIC wakeup interrupt and restoring the controller after
the GDSC is turned off, for both the OTG and the HSIC instances. v2
keeps the usage count and the commit message explains why; runtime PM
will come as a separate series.

> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> 
> Konrad
> 
> -- 
> linux-phy mailing list
> linux-phy@lists.infradead.org
> https://lists.infradead.org/mailman/listinfo/linux-phy

-- 
With best wishes
Dmitry
