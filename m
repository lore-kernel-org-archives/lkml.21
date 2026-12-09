Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795290;
	b=nQJmE0ltlW4RWoL+RBut8LeR/c1eYLvQ8qrjNtLT6yLCF/ZsaPFcOVQbCuG7NU2uZOcS
	 xF5US6GkuWejp/Sr0K5KazCkYvnV0ymPLucmfmaulwZaQukEkrxvB2oY+Y16Gk7wozv1k
	 vzikPesf/P5bPFklCfrrRcqeQobZC14xzNygpujBR8tDlaC6S/F8VZNnQlFmT1Iocm5wu
	 4Fa5mqtV2vtiqD+BaLaEiLuvy96FArL2/fRJ3eQgnRmHvM5DBqv2ykWI4nDO0MYZ6vVMm
	 2lW+WkSgJwCM35YmjENtb4sbE2DNAjdy0/5dKktTXnqfDqUXlxsEu9QbH9eb3yjOLuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795290;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1ctaUL/3UpYSlITWw+OAeYAGOdQA6Ot8PV49kFcTSwU=;
	b=achNyoFCvaWqdb7meL1m3MvtjwAmtcvG7ml/7VfRhvofRhGlJkEwmcZ32ZWzO7PQtw3Y
	 4CX8IorCkmnAdZr/e/QmvprOrNBrzACtGgwobskKklN9xCTtBUnVlf1O8MN4VUuyN5Zyu
	 EJgJsXchTPV83Wqt4dye66VNe5UfJdxv+ECuTCVbNgemjq3mjHB5xQsuFuPHWZoZbSqER
	 UuVCp9d8gcc/rOegj5qQcxF6oLHPQxxz/ZFfNA36gzPS7ZB63Wjipgsp57TwGKdCROG5Y
	 W7T0yuuQpogSWDyR1Jmh2WgYTaoFcUuAf8mvgi06RyYVvpFj/fOEURERxmD318gB8Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b1a0He1M;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jz1qU2TW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30D08606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 05:48:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30D08606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b1a0He1M;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jz1qU2TW
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B94lpLE3466689
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 05:48:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=1ctaUL/3UpYSlITWw+OAeYAG
	OdQA6Ot8PV49kFcTSwU=; b=b1a0He1MafIYgFjlC75wnZ18zCHnT+kIYrUfAtm0
	uVm7/oKUtjR9QXKa3DK8SkCzGlJdcVblE+0EE1fPmch9SS044cg1TUFUeTD7b5wx
	1PIXnjnICbNq1e6ieASrZ6BND2syZgOQDUZ4xSIPEN3egAKaI99FXfu8G7udfHa8
	UDbSYWYz9leIV1aP2iYrW21H3MDn+nlQfdrVV+ounUA7tSF1LRnL1wpyj82EhpUo
	zATWEz+6SNleJRZD46D+Si+Fbx3hOio24C17y7vxT9o/FibjvWKUcekiYyNFN06a
	Uliu8fo9Xw7eagpZwh5vhwFwVfryc8n6swmRvsM+jLi5Rw==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerh91th0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:48:07 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cde8c5d34a6so7521a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 21:48:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796795287; x=1797400087; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1ctaUL/3UpYSlITWw+OAeYAGOdQA6Ot8PV49kFcTSwU=;
        b=jz1qU2TWcCnNQa3E9O4xkibJOB+jYsGm39PeizbVSBLXqoRthDQWCUoS3Dwq6UGbXe
         a7n2X3jvvKTffa0zGYD19mFvdDVvfd/Zy2PVbVx98w84enpVNUVvj1GciSQGgt+82fTU
         rz7Aj8ghJaedW3r7XLv698k57pCM6JI2F0dfo9+5PZa+xWSW1UiEqtXx36vmbEFZWprs
         y6Cw0k8x74ySutuVHVBt4+GeroKoMRZouJ2HTRBw/U7mYtuAntqksFbWQMV2IBz+Cz7d
         Yxn15Rk9kKknDX16lCDjzs3uCXMV99rKC4c2HIfxpdUNlUJNHoFXNWBg8vKuPqdYVNBx
         Dt2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796795287; x=1797400087;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1ctaUL/3UpYSlITWw+OAeYAGOdQA6Ot8PV49kFcTSwU=;
        b=Yk35wTYgjhvbiz45pej1gbpkUrKpQtcXW8iD1rBvd4ZRzwiTibfhxHmZ/ZUQoeNZmz
         +eRN8z1AECBxNi7fgo1vA4MI8Xn+lNPjrL5B3I2AFcKTWMLmfLJ4bPIVmqXqTmgRvAJ1
         L0akn4iGo00BCfTIVmL7F/Bd9ZrsKYPm3MOQxTrXrE2nJvGzB14COCJHCOq85d9XSIPJ
         7nZYC994syQvLvKbu9PUHw+VvjsdZAEEmvXIrJEpROsTaBMgf2Mmp/dS+BtjhTAAdl3r
         J+cypYaVoMxeXN5aUPnjSefKWyQSM0LbovLl97jTdxKYqInd3AIGaEJCMsdCco4hQInG
         WgXA==
X-Forwarded-Encrypted: i=1; AL+hErG17Q6nBSqNt6DcKx74YPSwS/8usC7smSzzzYGhXq3HA5Zaqe4CgAGVAFjAGEMz261jYFSIy4J1ajTjZyM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zmL5+/Ry7Ew82YHcVjYVH518/OR5D6ioPIOjIBKXIjduhwqt4
	FHodVnwh9rYTn6U9Fh5csf7z4F6nC2vEC9xcfb9VCIeTz06kERBthb7QB/2Bc4IYJ2ahirQPmj+
	zoyFhS1y1T07YryOqi3rM0b6RD4G7wTm18SrngZA4dcMugJ5ACs+DoUnpQ0LXet7EmhY=
X-Gm-Gg: AZFdTZcVKDLXRhlPUvwtaog2CGXjF9+R9uMgFF7nZmQKvDAiwCpKUaHC68tdsImzX64
	mzok3ebNyhc638I31ve5gf1aceol1MAhrsq939QZUUw0j+Wap4V91aw4b1x1TEYx8rPJ0OM73rO
	nWfuk+aCC+Jl5nRdMpALwKmZ8XTLB7oow+8LJxy3D25N1BBczXCI2ewxnvRDv1VeIy7+q/8pLDh
	X6HTdBXs++IBr43rjRBDMJfjrRFkeGmQQeJj3QMo/LLsXSKaZcmtNIVc4aBocLBE4OQSdOwfqP/
	ckzxyBjShj26oIujXuRgP1aPVmnEDzetwW5hUniQ0CHR9MmKkxPXP/HmXp5CJ3CdrTXAlhSfNHo
	CRjKIPlJGL4qGQ9OThalxYs8V1ApyD64nHos4hA61vfjJ1U/nBhZ71MzOrs6COipyK0B7cxcM6g
	6fK8QcWXmEB9RobBw44QTn2JKPZ5CA2/qEbf/xtfd2625ZfA1sCKPRhNJUc1p0ycEsxk6FXoAWQ
	CVmRwTy6RXJWvLqZb5LHoeXhrJq
X-Received: by 2002:a05:6a21:e598:b0:3df:15f4:756e with SMTP id adf61e73a8af0-41cd6b95271mr814527637.1.1796795286915;
        Tue, 08 Dec 2026 21:48:06 -0800 (PST)
X-Received: by 2002:a05:6a21:e598:b0:3df:15f4:756e with SMTP id adf61e73a8af0-41cd6b95271mr814503637.1.1796795286497;
        Tue, 08 Dec 2026 21:48:06 -0800 (PST)
Received: from hu-vishsain-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1747951fasm752882a12.7.2026.12.08.21.48.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 21:48:05 -0800 (PST)
Date: Wed, 9 Dec 2026 11:17:58 +0530
From: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Florian Fainelli <florian.fainelli@broadcom.com>,
        Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-leds@vger.kernel.org,
        linux-rpi-kernel@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, venkata.valluru@oss.qualcomm.com,
        Jessica Zhang <jesszhan0024@gmail.com>
Subject: Re: [PATCH 1/7] arm64: dts: qcom: eliza-evk: Enable HDMI output
Message-ID: <axjrjnbzIpYrt4Hf@hu-vishsain-blr.qualcomm.com>
References: <20261127-eliza_disp_all-v1-0-a18be7f65fd4@oss.qualcomm.com>
 <20261127-eliza_disp_all-v1-1-a18be7f65fd4@oss.qualcomm.com>
 <9489621d-0435-426e-89b3-329b2293d565@kernel.org>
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
In-Reply-To: <9489621d-0435-426e-89b3-329b2293d565@kernel.org>
X-Authority-Analysis: v=2.4 cv=U5sHnuru c=1 sm=1 tr=0 ts=6b18eb97 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=cSziVDP4AAAA:20 a=EUspDBNiAAAA:8 a=kdOmtSX-DK5Crf9sfIUA:9 a=CjuIK1q_8ugA:10
 a=3WC7DwWrALyhR5TkjVHa:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAxOSBTYWx0ZWRfXwcRk0wp95gJD
 s7PdGzGape5b06d5MHBkeBuLmJQwjGd2kqDT1rp3p128PQbg75gZoN9ddy1GPweQ9XS/7GP9ICX
 hz2VodRKGcuC1Zo+yp2t045lTFmhqw3TRsg8015VRdOzwqCHYek5XkeQ3GCsnE3LyNPhsCY2A3E
 29QpMvN0esdvqTtlxdzOdPOT20gbxWSGgt0aae32E6tV7Ke8u/Xymq+omsegW3onxh2NoDn1hxk
 bktOvLYc7CGIipfIUrb+QizPLCP4IeBBiNf+EHeiO0N9YjMPRLl9/G9Am4ZLggIlALkuQp17Jkp
 /7NylIXu6ju72a9l2ifFOqj2cqvPIPKBFqfcMX8E38A0nbA90Mqs2QXcXrO/0ZjrGxTrvJGg4jR
 LrImw2WFP+FKgxkdzzh/2Q4Wa+7H7sodAe/68ZuDPUWUO+5KpSmD2ippdyXiNnKlYP+tVKav83J
 A6kxeA/76HWoNOiJUiA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAxOSBTYWx0ZWRfX8vDtGiid+/X3
 1G6euR+c8HVJh3+9Yi8ybd+6X8Kw0oO9evbHTSvvZrgRlGgL/OzJE/Ztdxg3VLiKor19xcnO12D
 8v/JFhmoy8wB52C9klx2Yleeh5yRns8=
X-Proofpoint-ORIG-GUID: 4pYRz-R97kV9kqnb2Ii5fv5OTiLJ1gT_
X-Proofpoint-GUID: 4pYRz-R97kV9kqnb2Ii5fv5OTiLJ1gT_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 adultscore=0 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090019

On Sat, Dec 05, 2026 at 04:08:20PM +0100, Krzysztof Kozlowski wrote:
> On 27/11/2026 09:49, Vishnu Saini wrote:
> > Enable HDMI output on Qualcomm Eliza EVK through the LT9611UXD
> > DSI-to-HDMI bridge connected to the DSI0 B2B connector. The bridge is on
> > I2C8, with reset and interrupt lines wired to TLMM GPIO16 and GPIO13.
> > 
> > Add the HDMI connector, fixed 3.3 V display regulator, bridge node and
> > DSI0 endpoint wiring needed for the HDMI DSI0 B2B connector path.
> > 
> > The HDMI DSI0 B2B connector path expects SW3.5 to be off.
> > 
> > Signed-off-by: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
> > ---
> >  arch/arm64/boot/dts/qcom/eliza-evk.dtsi | 90 +++++++++++++++++++++++++++++++++
> >  1 file changed, 90 insertions(+)
> 
> Why are you sending work which was already done by me in HWE branch for
> long time?
I was not aware of HWE branch, but now i checked it is not same, some peacies like mdss nodes are matching.
I received this request from PEs to enable for the ES release, they should have mentioned if some work is already done.
https://github.com/qualcomm-linux/kernel-topics/blob/early/hwe/eliza/arch/arm64/boot/dts/qcom/eliza-evk.dtsi
 
> Best regards,
> Krzysztof
