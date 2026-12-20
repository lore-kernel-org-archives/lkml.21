Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797770276;
	b=MYuDqmjKuhdTGKxgAc4zq8drp4+LkPf4rJ0X39mP3Az16S5C/7KTZCfTYymKOTzXx8bv
	 I1+JAgmGUwwhQs0/VaUzHWyCQPVXcq6duGg2sb6dQAIYDtcrt9Xatyh6r0H/Egb968jSB
	 A4IV3Jm/6DYYeKmxQ89Mlzfc87BmX/qB+Vs/MniKWdvt4DUfI9sFRe2NOr6vkNImHXM1o
	 QEZC0kYjtflOWlkoXbQ72oyYm6WNor0KX3OWytvaelVlSv9EZeIMPQZZ/tZB8HNyfAkwM
	 Xaw/XU+UmfGeNEoNm8PRV9WFOUoMpWm7Zar3BiwfBo4Az321Mtt2HpNHnQO5toLxoZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797770276;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=68Q98e6SZcP4oBoaWAAg24Sp/ofmKlMToOcGkOpI4o8=;
	b=x37uWkgtgdHOjnyPCZrJwYJg/JcNGckVXIOjllMGGBLjbi8LJV5l/rSEAYU77y6P2U/n
	 C6nuwvNxvhVvI/UEC1+badsjfA8DmdYgClwr+Dk6C828Xc5SHkbjCsf3jbZjQLcHv0+aY
	 qwaGTbbBkr5cP0XBRDGHByUs1ttRr8XBMN0uDvxY+BfUrKLbBS1853LkQp6qP7Bd2gFFW
	 AzOMzdBAaxq7q/jxICJ1M6GCJ1csOmigxuNwn+btpYKTAckOcjaz2z+yeUT73o62xEBuA
	 arKFvzxdLK/cnqV2+uYz78ejczrNAlmT5voF3/HKOcMYZXjyBlceIt/mcf+B9tkNAHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PYTh0MzU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ak+6HZ4o;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4452606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 12:37:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4452606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PYTh0MzU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ak+6HZ4o
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BKAO94S3875488
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 12:37:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=68Q98e6SZcP4oBoaWAAg24Sp
	/ofmKlMToOcGkOpI4o8=; b=PYTh0MzUrU1eXZTdwKDc5oeg9odZIfgplqn4hd6U
	cCnPVUqGQPysWWvni8inUnHfrQSJI5M1bH5LMHDQ2CKo1JSVanY7aJYuSujyFEzP
	q8a7gDNE1YInsG2Q7w42EUv5qm16O/Unvj3IfBkZF1dWX7hgx9EiJu7TdUsyiUbZ
	83FutFfljVf6Z0RbofZCl5HG+lFMnfY5HYYWQ/0f8LiP+jc9Po1gIDdYHMuEC2wP
	/VAryc3Mq8BLz+SKNXmy/R2L5jrp+JueeQY7DTjAhtQLQoQOqSnn5nLE4/pPBsXO
	psGp6nEuFTfnrxE/qSHxUIkq5b5D7W7px6WtZRKZjie//w==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngvru8gt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 12:37:54 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38abcd4209eso132886eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 04:37:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797770274; x=1798375074; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=68Q98e6SZcP4oBoaWAAg24Sp/ofmKlMToOcGkOpI4o8=;
        b=Ak+6HZ4oesXpVQ93sYSMdAt+BlLvpAkO7iMTv/lVz74NMCEqbvp5BzLV0pMw/IpLMe
         SLgky5VLHjaIUOFIopw9zK7sUwQrx8SDNQ4m/32PlCLbTKt3Ump3Y43hcZmh1LfNmH9D
         66fBK3f6cJoI0avdXsqmAH/PUXpmXq65uaNaAKkyOWIsZ0/qez2+OWt72eowiBJwHyA/
         o1SiavVj9S4keECpX1AcR05FEawRU8IR7chMkMbJPpcWMqEJLX8EIDDvmf1pgT7VYpey
         U+gO6JOxgcXwSmuw7rnCqFO+THNcYq1en67Xo6Wd9uM13XC9FVQ2n0Z7IAOTaio7h4v4
         ySgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797770274; x=1798375074;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=68Q98e6SZcP4oBoaWAAg24Sp/ofmKlMToOcGkOpI4o8=;
        b=iN1L7MlEVJpyXassPTOAKdhD0QDHzko1X/XZ/FjSY//TfcrGo8wKmGO+8uQKbs92/I
         61RUO6QOj4+3otmmtFqD4YW41ErgGXYIQpaGmWgEnpqt6UCCtltbAOsjt+gd/VahDhrs
         yPGwxXjtWujA8cMIpPBuLRBC1QJvjT+Qhh+Nz+rXI3EB8/KNMcoAROSwlR1u8kSn0bzO
         Ma+oMtLOW0vZUfh7XnlL6duYOQJuDWeBwlZNDCBe1wJcB6sWIRvUENPhlVRBqg7aNMMR
         /mt74xVsOCKRzfk8j1WEiCS08IgWJ7N2YZZ9bquoFVYLF5Fk0BCkIg6VsML4OKnn667D
         YAfQ==
X-Forwarded-Encrypted: i=1; AL+hErGfXJXPrbFpPO5nNjP9RBvBm5SVWAuUDi2R82dynH2xB5Ea9CJxYPptV2YBe/OgNdfRqv8EOBzR09ZWsXU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSEg/OrGve0Y8wgLeauTGYUjMwsHb723noGaj9Q4m6iYnd8Cgc
	f1ES4iaInLF+UhgkbNA2Bc4A4YsW5bIJ5Xx0oJuJzlVPg1rV0zMv9HmHsn9tqygnCv+QrWfGBY4
	UcWLULbcZaW7GLpjbvrlKJo0bvDa2+gJnT+O1G8xriWA5jJMnJPuQW5hDcB6latCYvfg=
X-Gm-Gg: AZFdTZdvvwgtwXmeSDSX3MWdYBdsUCzI1ZIE2lR5VlpHJBwK4ZwZ+c90RIQ1T+kF8JT
	Wylqf+VlZk8wbMYqmqKizA3XqDmTYaMPQest3DkI+cDPKGIYJtQ9BvOUQzqj0uHjR3pvrRzy5Yb
	VCsJ8wv/hg1q4pcT42len9oGpc8+EysohLPRCQFbFezgMjHYxU6q5XsGSrXYY5BW1MqES2e6ZPq
	voS06YHznGAhGK1ACVI0A+zw6KAcCcA4Mh/FsTRbs/ICO+Jnktv3ece39JzvBgjYMwry6qPViva
	IJ5Rb7iO+0KAdXNuZtQCDn4KLONb+TSMIpfPhFscNfHoag76K0Qd9X7GdTRcdBc+gbzkOi9ena9
	+ucCWQdVCZCQEZJ9dGxZvehHlq5cV44dO7ye9F8UDtf3Z0hx4io95dXMIwBN0ifGKP06Jhjp2Kg
	==
X-Received: by 2002:a05:7301:4188:b0:38a:a795:b881 with SMTP id 5a478bee46e88-38aa795bb60mr3610237eec.14.1797770274159;
        Sun, 20 Dec 2026 04:37:54 -0800 (PST)
X-Received: by 2002:a05:7301:4188:b0:38a:a795:b881 with SMTP id 5a478bee46e88-38aa795bb60mr3610199eec.14.1797770273594;
        Sun, 20 Dec 2026 04:37:53 -0800 (PST)
Received: from oss.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30051csm14772506eec.5.2026.12.20.04.37.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:37:53 -0800 (PST)
Date: Sun, 20 Dec 2026 18:07:46 +0530
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Yijie Yang <yijie.yang@oss.qualcomm.com>,
        Yijie Yang <quic_yijiyang@quicinc.com>
Subject: Re: [PATCH v6 3/3] arm64: dts: qcom: talos-evk: enable ethernet node
Message-ID: <ayfMGgf6fYeFfOms@oss.qualcomm.com>
References: <20261218-qcs615_eth-v6-0-540d2af629e1@oss.qualcomm.com>
 <20261218-qcs615_eth-v6-3-540d2af629e1@oss.qualcomm.com>
 <274f4eac-9d34-4694-b15a-2229bf58387d@oss.qualcomm.com>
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
In-Reply-To: <274f4eac-9d34-4694-b15a-2229bf58387d@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDAzNyBTYWx0ZWRfX3ghcPHh0Lh/j
 cj4jCjr3N2trutw2CKOPaJJ1o0puxj+SwqWgEZKwp7lafx5hHa3E10G0BGjZW2+1T5NnMPla/aH
 wvHsPjoUVrP1NH6soNsTPITyzSHBpS9u/fSQXqBXTLzUCRjh83Tmh88DBTv7RnJrAWbQCIqLPQ1
 g2elXVavjSjQ4moN+WTMRl0z9dU8IB/PqQ/dS+5hGqmAmlw6t/0ePRgy7dFb9Agrk1wT0xgWwb/
 +nEGxvbis4Y1BrEKUjAddUgxIyNQEVIbdTwFTQ3+UZmp1n74x8UzPxthA5h9fD2SMU9LwYElY3j
 De/1/nVQ3OudKuOCksi34rKnruapF5Vn1YS/A0DbGVmAOjxh+94IjQzVs4qBT6sTyOfi7nkFiQt
 igZe6Eui7PihssViJaYMTkGUTLeqE8JzN82AXokytqod8nTge684CduK13b3aLmvKmgHsyglTLL
 vM56I/VcnnjTrgyJicw==
X-Proofpoint-GUID: Hv3XGyLH4hJ-tS7hNRyOL4zQpgV6sfQ9
X-Proofpoint-ORIG-GUID: Hv3XGyLH4hJ-tS7hNRyOL4zQpgV6sfQ9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDAzNyBTYWx0ZWRfXz7rlb23Gn7oh
 q+DMP46QczFeYTtQTW9JP2nMSB+k1gF5oygjJ8QYD6w+MyOcv03fWPN1Mnnn7M/aT1ZM6cvRORX
 OZvkX/o2jskiRjIy2EbiUix4tnQIKvE=
X-Authority-Analysis: v=2.4 cv=FM2OVOos c=1 sm=1 tr=0 ts=6b27cc23 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=AJ2sGVijLHz5hjSanlsA:9 a=CjuIK1q_8ugA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0 spamscore=0
 impostorscore=0 phishscore=0 malwarescore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200037

On Sat, Dec 19, 2026 at 12:29:09PM +0100, Konrad Dybcio wrote:
> On 12/18/26 5:52 PM, Mohd Ayaan Anwar wrote:
> > Enable the Ethernet node on the Talos EVK board.
> > Configure the RGMII PHY, its reset GPIO, and its interrupt.
> > 
> > Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> > ---
> > Changes since v5:
> >  - Move PHY related pinctrl states to the PHY node.
> >  - Roughly sort Ethernet pinctrl states by GPIO#.
> >  - Use "ethernet-phy-id0022.1620" for the KSZ9031 PHY on this board.
> > ---
> >  arch/arm64/boot/dts/qcom/talos-evk.dts | 45 ++++++++++++++++++++++++++++++++++
> >  1 file changed, 45 insertions(+)
> > 
> > diff --git a/arch/arm64/boot/dts/qcom/talos-evk.dts b/arch/arm64/boot/dts/qcom/talos-evk.dts
> > index 2ec3710a227a..c95ed55eab6b 100644
> > --- a/arch/arm64/boot/dts/qcom/talos-evk.dts
> > +++ b/arch/arm64/boot/dts/qcom/talos-evk.dts
> > @@ -112,6 +112,35 @@ vreg_v5p0_out: regulator-v5p0-out {
> >  	};
> >  };
> >  
> > +&ethernet {
> > +	pinctrl-0 = <&ethernet_default>;
> > +	pinctrl-names = "default";
> 
> Hmm.. my views from patch 2 are challenged :) is there no eth PPS
> on this board? Would muxing that pin be wrong in principle?
> 

No, the Talos EVK doesn't have Ethernet PPS. QCS615 Ride listed GPIO91
as the PPS pin. However, Talos EVK lists it as a QCC8334 reset.

talos-evk-som.dtsi already configures gpio91 as a plain GPIO
(wifi-reg-en-pins-state).

	wifi_reg_en_pins_state: wifi-reg-en-pins-state {
		pins = "gpio91";
		function = "gpio";
		drive-strength = <8>;
		output-high;
		bias-pull-up;
	};


I will post v7 after the merge window in which I will move
pinctrl-0 = <&ethernet_default> and the ethernet_pps state definition
into talos.dtsi. qcs615-ride will override pinctrl-0 to add
&ethernet_pps, and talos-evk won't carry any ethernet pinctrl of its
own. Would that be fine?

	Ayaan
