Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148960;
	b=bC7Ijajlw5iNc5UDLux4p/gt/T26pq8EkhWcOF9Fm9f/lx2/2Ct4HvBXNTKmn/cheiLB
	 Fhyhrjz9xXKZxSe5O0NJlCC0PvGc0IXrfYo5q/YuMOGaR4rNPV99VyzdSmLikwXWFS0LP
	 IUuy+QIxDeO9qLDRgx1sVgHoH+Z1cwbNvmPy+S+pxEQOl4F0kd4B8u3+WUod8Owowxm2F
	 AhB/8Hw63ZB6mmrI4KNzhkdTrtQSjyc3YRhIAHC3iUpTwDKzDiSrFUsJkF5CRO3UfTuJt
	 HOoT6P2AWZEGudFKD6gzBkavlqeSVyrnz4/SzlkCD1ztDAdbIRGmTpXfeIsbfeYb6gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148960;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5Nh/ZsovaoWTR5RCJagjQe2lQHerCdUmMJp8UWbcqsA=;
	b=SUfffDm5eZlseODyRl68A2mSZIIROErOKmT6akK+PPQv30kH/ZpTNWxizoqtvaiSvrAV
	 0hL6LXAJm8rcMPCZOwX2yZifiJP983D6bwW2tu7Z6tm5SDP3WbSHZrTlyloerusPiiilI
	 DR/eJn/NgsErGH2Xp6ftxrBm1qkUQ50Hxney1+1kVBUaaYh5K5Fh4QJFNIQfBr5+VKB9U
	 f3EQNsS22uYRlw5R/rz+A/uByBRondSQ39l6DBMbxTGc+nhpmpt6npcjA3Cwi97d0Ge9T
	 a+BvbsRbpwK6TXfkL5+ErAxcko69GN7fqe1GvPPHY716Je7O+wf0qG5KKSQlXuPV7fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HMfCN5k7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y8P9A2Xn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8038606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 08:02:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8038606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HMfCN5k7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y8P9A2Xn
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BD3wTck1284616
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 08:02:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=5Nh/ZsovaoWTR5RCJagjQe2l
	QHerCdUmMJp8UWbcqsA=; b=HMfCN5k7p8OVOAI1fCg4nNB7oO1Ysg+N7KEt8tH4
	Cfv9vf0ZwDAXSyIDWP6mYx0+st3u+pglQzZWka6sF6+bILSd/1mIElxDlrNHOLaP
	O+XtSot5XpTL2aS/WhYXWTWJBgyAnlZagBhXVtzIhcu7m4iLJ30wrAiSy76KoLgY
	4Ro6vcmQ6UO1xRaRKImyXsUZM9szTKruZGV1JG8QMfEsFqYqPRgmPseZo2Ys3icx
	fVbq4wOnA8c4Hajlafd9aoyW+MQT9LIKmScDReBM7Fijtpg8DntxazYxQjkCBhnS
	V1CuX6ZtRQnbS+nxhUZvOAlY8A2wbOidrRTnSGfcXGiWiQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyj3289v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 08:02:38 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso3691956eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 00:02:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148958; x=1797753758; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5Nh/ZsovaoWTR5RCJagjQe2lQHerCdUmMJp8UWbcqsA=;
        b=Y8P9A2XntrBp/fWAQbDiWXLDsew7fKszhqwX/nMJ/9JZ6pGtb2w8jJKr6vWSU0avcV
         cAghYqtCxg0sQlRXK/+AQHG8/dGEwK1oYPn2PUQfx66YH1AffOJhj+bqhdpVe6P/octD
         STZbnt5T64Fjh7pwQXlBYaQE8liZpsR5TEgSFMDFlGTG50E/9zkB6CNKeIkecJMjwgtl
         2ul0bP101+/4mUWU3dBht0cKzQ442747Z23/gItG+n9a7s0cRRqVpaomSyS2SyuDwT7O
         Ed75iHuH0KoFvqLx9ipWdxCxzHnn9Ob9XGTI80zg4Bp/95GdaTVEtQDaFvTaEiCbSwE6
         eV2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148958; x=1797753758;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5Nh/ZsovaoWTR5RCJagjQe2lQHerCdUmMJp8UWbcqsA=;
        b=Pqrs+VYmyjyoAkOtjHiiCpJI3o3hX3AVoDFHhJ016iUb2/sKFGQVUw+mMcjYBEmbQW
         it3Wrom7J8kAiqJck9TqxR4jhdCqt5vjvax9DJF3gB8fo9lPDgMNaT3IRd+zIVU5Yp6F
         WbUFa6EEMJKHAxD1X3KtAKB3aIIPsmCnz9KSFjYz8H7My+TzBvOLNJr1oZrjwd+iYT1z
         wAxRSATv13kiP0tXB0JpiZ3ch2lLdcWLCJMdIOyIXlDJnLvqVEiVR2wUfNjmHWBOnQO6
         cSI7DlUZ5gaFQah68Fm3Il6Gtr1wNricxujXOArYt4AkeFp+NgT2zEmUip02IDbP2V5m
         Un9A==
X-Forwarded-Encrypted: i=1; AL+hErEYQPBvzNPAJHCCyZIaGCK5mmtu75HkoipFJ3n/aCZBWgOqGol438XxpaDsfqsOZZN1ckn63/RJ7Q8EXBA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEFyD/MDEQ/XTTMd/xKqyoalT4g1RYgRZHXm/3wamV0tAaqkFW
	IZpNe5MTJtl5fuEA98OW0lbu2cUxDwuYD/GUxJAvdbwmHV1pzULtJNmVQIPjaGNdGiPUhw73BXy
	kqyVJpIHvnkEG92pOM5/xkfb6TEW3Z7YN0bVbMgTXzhAeMU2TlANy1FYm+YrjRucH17g=
X-Gm-Gg: AZFdTZdVyAACmKyu2pJ/1uyVdRApNY3PzXJF1xcS5shSBPJtpPuaB0zRm+TaUz6DP2D
	QMaD2XJw5NfgqFsW8Klc5nC3Q872K8f9Mc8xjGEZzRYaaOnruto6v9eZyfZJJmlnduSqIrH3/JY
	C7skznXcCyk9t6AjMiuR7bw9ndzWi21GdTiRLKHjNzXhYm0MJnW/868YAMySlyl2sHbYUY3Nh6v
	EUr4hN0xbj+VsX4kNJX5Hvl92gNvcNSKK2P9SM1h5R7++MOGSDPNu2X+KB6xO696td2hTsK36/f
	8pURkxKjcDSUOxbuXHVhbAuMreqcUmP/YR+ujjI2TorqA/5RsaMCIp7VjnBnv4rRleco8/Zn8f/
	xe+pCjYkczzWFVuA379tgavcfxOXNwEAq6bmHxICXJjzlmQ4Dtl+w05D2c2eY6d1m5Te72MAbO9
	s3Nkfkw6lks8GHmlGFQ1S/j4OOeQ==
X-Received: by 2002:a05:7301:fa08:b0:387:7179:2219 with SMTP id 5a478bee46e88-389f645e2e7mr4552971eec.33.1797148958067;
        Sun, 13 Dec 2026 00:02:38 -0800 (PST)
X-Received: by 2002:a05:7301:fa08:b0:387:7179:2219 with SMTP id 5a478bee46e88-389f645e2e7mr4552943eec.33.1797148957522;
        Sun, 13 Dec 2026 00:02:37 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76aad68sm15093665eec.12.2026.12.13.00.02.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 00:02:37 -0800 (PST)
Date: Sun, 13 Dec 2026 16:02:31 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC 1/3] arm64: dts: qcom: nord: Add remoteproc for
 ADSP1/2
Message-ID: <ax5RFxPRl2zOBMwU@QCOM-aGQu4IUr3Y>
References: <20261201091727.415871-1-shengchao.guo@oss.qualcomm.com>
 <20261201091727.415871-2-shengchao.guo@oss.qualcomm.com>
 <e6bf5680-24cf-450c-98e4-cc37f891e41d@oss.qualcomm.com>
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
In-Reply-To: <e6bf5680-24cf-450c-98e4-cc37f891e41d@oss.qualcomm.com>
X-Proofpoint-GUID: tRc-fAUqWlfFcQGgLT_-07i9xqr78YQ7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX68jrzo0t3H+c
 ogdsAkZDLisSWyY7vJG0HMoGKaIVJog+XBK/9fBgLnhRfhmEJH4Qqz4u0/ZX3M94LcZwQqTEi0a
 BdY1nBJrtXS4hiS1cbRMB+fiGpSJGnq11/GthBX5U14AfSN/qjszP+BgwfRGQ/GiJG34iljX6ze
 YBCciAOLykYhmuX1Kz9Lkf5NsLTi3A7IFfxntXJxB3szzq6CxuYdMEwsA08D/SyLQ+HwW7TazIZ
 uJeX8x3z/Jqg8ss3zvUmgtTTwk8ccWhG/30OaeJg7L1LmmhQjinixMP0lDjJ/ljfQXF0Z/ufAXQ
 BJF/2fUc3tK4TjZ7NqqeCGGJ+UCZ5nE3r+GRu4HROqp0NE1ZC2mfnIztpdkms5UWl6maD9MIGi9
 2BUcmw6KoIK+C5pI5D7DPB20n3bcCiDA4P/dx6euTvGA2GQIvuixcc3IS4q13Dq8hj7tJnqvVtU
 PP14OQ1KcAT0LIR5X5w==
X-Authority-Analysis: v=2.4 cv=M4HYuCws c=1 sm=1 tr=0 ts=6b1e511e cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=20iNWRH9a0QWq2ZyCyQA:9 a=CjuIK1q_8ugA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX/Sj1Ym9k8VTJ
 qCfbpU+xZI8RUHsbRil7AmSQ0ygoPOzX+LUcdfacGxs1yNTzdjgoETtv1s1KxMp8y3yK8+Tz8B4
 x8AGI1DgUDsh9LRhaCEG/wK5DJsoveg=
X-Proofpoint-ORIG-GUID: tRc-fAUqWlfFcQGgLT_-07i9xqr78YQ7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612130031

On Tue, Dec 01, 2026 at 03:34:01PM +0530, Ekansh Gupta wrote:
> On 01-12-2026 14:47, Shawn Guo wrote:
> > +			glink-edge {
> > +				interrupts-extended = <&ipcc0 IPCC_MPROC_ADSP1
> > +							      IPCC_MPROC_SIGNAL_GLINK_QMP
> > +							      IRQ_TYPE_EDGE_RISING>;
> > +				mboxes = <&ipcc0 IPCC_MPROC_ADSP1
> > +						 IPCC_MPROC_SIGNAL_GLINK_QMP>;
> > +				qcom,remote-pid = <66>;
> > +				label = "adsp1";
> > +
> > +				fastrpc {
> > +					compatible = "qcom,nord-fastrpc",
> > +						     "qcom,kaanapali-fastrpc";
> > +					qcom,glink-channels = "fastrpcglink-apps-dsp";
> > +					label = "adsp1";
> > +					#address-cells = <1>;
> > +					#size-cells = <0>;
> > +
> > +					compute-cb@11 {
> compute-cb@b also keep reg as hex

Thanks for pointing it out, Ekansh!

It was copied over from existing code. I just sent a series [1]
to clean/fix them.

Shawn

[1] https://lore.kernel.org/all/20261213075441.37369-1-shengchao.guo@oss.qualcomm.com/

> > +						compatible = "qcom,fastrpc-compute-cb";
> > +						reg = <11>;
> > +						iommus = <&apps_smmu_0 0x0a0b 0x0040>,
> > +							 <&apps_smmu_0 0x0a4b 0x0040>,
> > +							 <&apps_smmu_0 0x0a6b 0x0000>,
> > +							 <&apps_smmu_0 0x0a8b 0x0000>;
> > +						dma-coherent;
> > +					};
