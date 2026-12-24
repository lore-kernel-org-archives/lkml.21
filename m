Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798094691;
	b=vvD8IdIIuH7Rsl79WxXcBOHH3XzVT9o5A5Cs9thZHNHpab7bMbp0zj4l7sgYo2o6a85p
	 cOZdDXsKS7NinXgFMgOD3eEB/dfQrgNAmzgFi/j/F4Qu1+w6e1C96vGEvrt1VrAC05n+s
	 Tpb/iTtzwE3w7DeJMuUjNMRR16wFJSfVFo47TgRECQ0IokOjE4rHMGU0O6bIOYpfXTKe8
	 Ez/gRf15FGf5mg3vaoOGb/fGIaq7teYuM6rmiEVePxQ0UDbPDbHuUmK37OnQ0KBbXJhSc
	 v3cG5aezFsxzBvEwXUUrZs5Ydw8k6Qh+AznYVzvSn8k2vIXwrkf/X+LytyT5t6tONBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798094691;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dyV/HKHnvGynU25mC8lNJbi39osKNf2lniQZTZ9skdY=;
	b=fDeAGAtk1peZ+yv5EeOswL9TTiWZje4mvCso8iTenUpppN5lsYwFieOcecKYG/L6zQaR
	 fuoy8JRYnfuPenXqtZGHtoVd0OkfIGlIfXvFWILxna7ufSN/Dn87IGFwz4PnRPiEi1j2x
	 yF4djfKbIPwtXLOvSlu6KAd3H12eLGRTDMeyfEx9M9BceVy+7l2whvc4bEftPhmvvWE8V
	 3gI77Ilng7xSlwd4sPAo+ohZ5WqHozVJq7Vge38JXd5jizmNIaoRZSP5WuVrlnOOYTsAv
	 VJN9ee3kn07R8OYD7vuolL7/+Almfti6Ip83dBwMTZWSVHDX/anc7QzzULKm/BnCPCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b+PubFdp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YCwoCjUj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D779F606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 06:44:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D779F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b+PubFdp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YCwoCjUj
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SfvF2279046
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 06:44:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=dyV/HKHnvGynU25mC8lNJbi3
	9osKNf2lniQZTZ9skdY=; b=b+PubFdpPhEv0dwZ4LPPwmE0kRm0q9uwQCGl3Zoh
	tDkF8krhBAdgjDn7mCwJKgVVOXS+mEEQPAyQ8yGj0cl5c/I352eQGsx15BY3Afy6
	QiVsxSijNb/zHaFkg2o+XJ8MI2HrleO+cNx62XIFtmv/WSMu4+hXL2SU86w1fWIF
	A6pDffBc116mP9ZkkzjaVhvXdXHXPhgLan2nJKDuX07EQYc3WFwLCU0SV6JlK6qe
	ghe14lBEUB4o6Dmk6gWz1OKlkGhqg5aIO3V8X/0ygLAOWoW/IE8KbHnEW7efAtht
	gsNpWH054gJlocNLh9KciDFJ8bmNTDh3227Tr13tqWY+wA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrnw71c1s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 06:44:49 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8f298378f3dso319b3a.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:44:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798094689; x=1798699489; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dyV/HKHnvGynU25mC8lNJbi39osKNf2lniQZTZ9skdY=;
        b=YCwoCjUjVqNCT2vIubKzJ1Clsz2Duvb+VUzku8hCqA4w4lbkcg6Za+cTwF+4R+Gtc9
         Ipg0Owy6OmsJonTBgy9lUOWSvdWdZY3roNKDVe71LXfiF2RjYaOsfI6OHGmkyFT8DvmC
         j99j921/5poBZCSHaVvV7MkqJGET3xQcL6vQiQZHAXc7288AV453twvBRz12oCudA0E/
         nIzRMIOHUgf8uOC89ROGkrYIQ3mFL2a3qitQ5c/juV+VjunBpfhFh7UAwcIih1VAd7ox
         sQgOpyuVl+c76UWOqLa87npPdDm8eeY7miAG+QnDQgKTXMgnNMTccZ/yf7DyXwVINdXC
         smJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798094689; x=1798699489;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dyV/HKHnvGynU25mC8lNJbi39osKNf2lniQZTZ9skdY=;
        b=02p5ZcNfMnsGX6S4fF+3ZIkYgveuWud/BuuKca/Sk9kIEXhVRveHWj0VsGarEtBgpF
         Bj5kDY7eH+sCO1AmJgGbys1tqKwvMmLSpFt5y8frqrPq9OfS8q6wc+4YPdbq7TNhJVbl
         UAUp4Pg/p0y8oyLtJP/yYCMhG/2pCSY+G3FLv8h6Ode1tVbyymZIj8H7+ojDLNIDsXqH
         vQ2a2UPz2rV3xb/73XvRLoKLZWkr/pcJ1QmilMdr08HIJ6SokoVWipaKieJzwF0BncuY
         LFjc9dGZjbNOTGmTuBq+jZbL8PvZOEq6rmKbXVpGec1mvGVg5gcGOUav8hyzIa2sOGjG
         1Pgg==
X-Forwarded-Encrypted: i=1; AL+hErGoONWYlvPowBZ50Ql3iddopDLGGBF2FuZIxdwjvlHrQPuPjZj7mKF919He77HX32+liARrQuwSNHmVb8o=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkmV3YF/48B7i9xnLIT4dNTQ4JEcVpzAtccxdbYSpz19Brx8sY
	KtO8NBm/xoEHrM2UiICjxZQU7Xbcd9+fjV5y15Fm7de2eucpkGrHLepz/5JjUyBhlA5+Kd9f2Ju
	hfr72xiccZ17uxuQjOiZiN/Xw2pGWol+2yUIl50rFaHrnhyypCo3g8yZcuz/596pB2rg=
X-Gm-Gg: AZFdTZeUvwA1MYCC9Qg4iWFXFDNJTq7D4uWg2R1b84LaQOkfcW6Snwu7v9QRef0aLLh
	1nI9tT9Ms9tLNex/Udy8KUy5nKSiDHsCqisryPI65qRa9NhNn3ca8J6T/yvM9vVjXlPc29dLrgo
	F/6HiaBK9MM70a+IXl3dCZUtuA7WN7oOnTyMH8wUGzZ5u1em35g/su2PJ/7E7IhkJxMCPoNrS8f
	Ka9EMSnjyV2VAFs2WTTRRRqKgwmsF/4bGPFlFxGa7Xpotv9GTAD0mxMm2LIOLj4wD+rI76C26vI
	Nn3uBz4aSJOh5wywQ+HI9+EB3U5skCoE2ZDKY6ryfJB0Go8NNqvRzbTUjnnysPmMjfQOIeLQKa6
	iasXiLHmiig7q2e6AiqFKdrPoUXXb9tjGCHcHdkC09em39ZLoH5ATXqhioWtckx/fb6sC6GAVvy
	uzJRrr//gp0eB9g0D9ND6Wb8v5gNnd1Ugg9sStpLFYtIDMcxYS0dmFjUWr+QbuK2DcJfVdXDLkL
	RoXl4M/P8OXGgGhcORLXxj4oQPs8lrvdsJHJFVB
X-Received: by 2002:a05:6a00:21ca:b0:8e0:8d65:9615 with SMTP id d2e1a72fcca58-8f274df21efmr10774651b3a.3.1798094688733;
        Wed, 23 Dec 2026 22:44:48 -0800 (PST)
X-Received: by 2002:a05:6a00:21ca:b0:8e0:8d65:9615 with SMTP id d2e1a72fcca58-8f274df21efmr10774634b3a.3.1798094688333;
        Wed, 23 Dec 2026 22:44:48 -0800 (PST)
Received: from hu-vishsain-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b2d0sm11830480b3a.15.2026.12.23.22.44.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:44:47 -0800 (PST)
Date: Thu, 24 Dec 2026 12:14:40 +0530
From: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Ruchira Revdekar <ruchira.revdekar@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Avaneesh Kumar Dwivedi <avaneesh.dwivedi@oss.qualcomm.com>,
        Akash Kumar <akakum@qti.qualcomm.com>,
        Khalid Faisal Ansari <khalid.ansari@oss.qualcomm.com>,
        Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>,
        Vishnu Saini <vishsain@qti.qualcomm.com>,
        Nirmesh Kumar Singh <nirmesh.singh@oss.qualcomm.com>
Subject: Re: [PATCH v4 3/3] arm64: dts: qcom: talos: Add Talos Lyra EVK board
Message-ID: <ayy/WEA26KFelL76@hu-vishsain-blr.qualcomm.com>
References: <20261125-talos-lyra-evk-v2-v4-0-73d768714a5a@oss.qualcomm.com>
 <20261125-talos-lyra-evk-v2-v4-3-73d768714a5a@oss.qualcomm.com>
 <1a034dfd-a8bb-4b7c-b281-a313b325ce31@oss.qualcomm.com>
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
In-Reply-To: <1a034dfd-a8bb-4b7c-b281-a313b325ce31@oss.qualcomm.com>
X-Proofpoint-GUID: -ktGy_YHfqbirFpJV-5U8GXO72K2RTVJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyNiBTYWx0ZWRfXyd59HrHyJKjJ
 lf3JRVg9WesVo5CM8is8ZIryhMG+BC3tTaY38eVN0EEHOsKVfoJI4m4rvD0dsAfdpLCNxF1H6mv
 ngw+DmmVOPsfuXu/6UR2yYZLV/hIrcJSJbdb2MlAq4f/Cvmw+ly+TmOuW6MjUanrYzNGMDaujJH
 /Tyrsc9c0WWevlTWxdOVTBQhBAWCaEmRiZIgr7a+K49sgyDcODJ+MPWhq/Y37Tr0oivWK2GGEX7
 cthLD36K9tELEqOKtOaYFHYQiZRORSwJ0Ha69QXRH5Kx82itI7DmTLQcYTP75p6q/Oxlyl/1/+I
 cjdhdcOl6MaAs+J3dpB4vN8gQOsheG8wBJXWDB16UmVsVB0vmJJBJMndjWqOVJtpmTv2GyMKdnJ
 NlCmmWPYpw5FbAZFNxcciEV1TszqOQ9RCg4UepGY+xjU0bRXB9uSvMaM7q4Nl7ot7O6mD1Z2iHV
 OnLBq7bkIcZn/tW1SwQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyNiBTYWx0ZWRfXzDqidW5nc8Gj
 cSOsLKqJ+dGhuzHcySBa7/pPVkGw1Z+nae9kdvTB7QFZhAKaEuS/v2TBFLqTivi5qFffqvqj2GS
 sn41PWPQ/5rVaBBkM0mfDbUeZMAu5ws=
X-Proofpoint-ORIG-GUID: -ktGy_YHfqbirFpJV-5U8GXO72K2RTVJ
X-Authority-Analysis: v=2.4 cv=dNQzC+Zb c=1 sm=1 tr=0 ts=6b2cbf61 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=85VEYsVFj4Hi-_p-SGgA:9 a=CjuIK1q_8ugA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240026

On Wed, Dec 16, 2026 at 02:57:19PM +0100, Konrad Dybcio wrote:
> On 11/25/26 8:12 AM, Ruchira Revdekar wrote:
> > From: Avaneesh Kumar Dwivedi <avaneesh.dwivedi@oss.qualcomm.com>
> > 
> > Add the device tree for the Talos Lyra EVK platform which combines
> > the Talos Lyra EVK SoM and Lyra carrier board.
> 
> [...]
> 
> > +&mdss_dp0_out {
> > +	link-frequencies = /bits/ 64 <1620000000 2700000000 5400000000>;
> > +	remote-endpoint = <&dp0_connector_in>;
> > +};
> 
> No HBR3?
HBR3 is not supported, cross checked HPG. 
> [...]
> 
> > +&tlmm {
> > +	dp_hot_plug_det: dp-hot-plug-det-state {
> > +		pins = "gpio104";
> > +		function = "dp_hot";
> > +		bias-disable;
> > +	};
> 
> This belongs in the SoC dtsi (like for kodiak and 7180)
will be moved in next revision.
> Konrad
