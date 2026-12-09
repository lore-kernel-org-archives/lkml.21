Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794883;
	b=S0DZgLKpB+p34h39EevLfdIGC40Hx1QFM7ebIYILPmUsrmlTKM9IPqepAMBsbSqBIF4b
	 HLeBXvxcgz/TyZk5Jam4ROe1qVFGF2IQvHdsvOcVug+K910wE6u2ev0AaeX1FIJOPal0e
	 01Drykp0bXLI2byspiOSwhtsuXjFUhA4DzAVq4ZejNr6V99YO16+/CVOCABEorJJS7xFO
	 P5D5EnjrLrQmGr+4Asah8h/bZnqlhaeaGo2x/khgIWHngVa7ieYYBEigGlM3R9jSt26Rn
	 hTAhy2HBlr4boKX1Mp/5BouivkXykj3YjLTEdhvmsnL0TcPUsL/Y/Uqf3g3gc51PtvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794883;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YBLGndzo57qYJscORFjKwZ5glXDtVsLtGKe+D348diI=;
	b=1QKLtBoX2gjO8PvoTEE5d2w5zriJKRKL6U9uKEwGPKljycJL1au8dUgWhYwfK/dOdu5Z
	 Jlll3HVYbqCy6wQC6WupL0D8J4TDN3KieJuoQ75sa3yjXPyGY/E0emRnN8zIS+9AbDrVZ
	 IVtby6Gah+sBtnGFd4gc69xhnJ98KzLJPEYhKNYtAOUvuaSi1oNLYKB9bVz8MUh9rab/J
	 sydINHC/YClrmlR9k4fDIg6ZDF0drg/i9F3X/6PxFrV/wDXQeU/7cfAVxexJGAXqmjTnw
	 dxNslak6IdRp/mMBx7+0A5mqLxkgsu6dBPKUUyC5nE2UUG4qtRSQ7QNZwvdnthzZmbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HAOsiRmB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cTz3DIMc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5EF9606A320
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 05:41:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5EF9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HAOsiRmB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cTz3DIMc
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B94lYRk495566
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 05:41:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=YBLGndzo57qYJscORFjKwZ5g
	lXDtVsLtGKe+D348diI=; b=HAOsiRmBCynMT7DgfPj2QuP1UOV4St4Nt0i6fnYo
	HVM/IYsYat0FWEa57gLbXZ9hE9m16+SnKFWfUkRsI1wlFDtrcak6siY10Fh35CEJ
	6G6LD/LeZrBEF8qZNw/a6Bw1gkiQHWMnDBnDg/VfoFJ6zHg+AF9soOi/HrU5B6Z0
	C+q4fPqgjrRJ5LLyjUWDFRNNEanwDwXRoFWiy4bYZmFdcbTOtIOGs3C9i5bAFp11
	R0BO62QYTIXrsuSj9UR7VMrMuY/UNR9AA3UIPR55mTaazcyAcBHdGcPgfoT/zpnv
	U4yIKvCwvnt1VKYigoz/z9u058oKGOE7ait+HjrkuZ9wSg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jej2j3mxf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:41:21 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4748e93b0so102557a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 21:41:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796794881; x=1797399681; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YBLGndzo57qYJscORFjKwZ5glXDtVsLtGKe+D348diI=;
        b=cTz3DIMcCMLhU1gngE6mmjhGo/kuzVvMTOYFXabGZ7+8zOuFrgdH9kh67ZFDymxmCU
         fY5TZQLYLfxrKf76JLGDOSC1Y/gyZbPEcvP5XPEcVkQtZuUYMbH2i5HxFUvze4y9MDpF
         Id4bnUjC4AYH2NroE1hbvs9UUD0RtyywFebfpKM9drwv4MB5tmzPDcs6Xne7WibIsq+8
         yr8nhO6CuAua6/vBufXjMI+t6VU1mIJqK5DDt4A11wrDo1x6DKnTs7Vk5KnjUnVvbQkD
         zqtZS+42+uJVtYT0os4PTy0hf/ISVrUwzwMEqTr6cZuKmxe7wRF2tkdSq5T+v7r0rQH2
         tXCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796794881; x=1797399681;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YBLGndzo57qYJscORFjKwZ5glXDtVsLtGKe+D348diI=;
        b=ovPd6b+BLJFZF/5gTZ9KGHTiyM0qeUb3WTrrQZG5VqjVFDcid60RrnP/45h0AIjT0Z
         LwMbkkhgRjZqoPpGhV3LBap0h07Flz1EY1lYWxivzYKh5qj+CStJ7xEgXBroWiRd3Hwe
         a6y9P02bajShnqJysO04xeVEKv+ZGLJWvBTogBLl9DNkN+EX4aL5eSAsSYqXBBa5P7Av
         7h0lMCiRWF7KE311XrN3Rr+dZ9IdIU345cVxxPr8j+aHayc2g2joDWojdga7hxk9SHMe
         2zby2BHAzZ+U8G/iDSHj6eP/9X7dpQ/UhSvzlHeybXYmWZunZpP0EDL9QhsPFhQynpq/
         RxtA==
X-Forwarded-Encrypted: i=1; AL+hErF5bnn5x9h2tPrI94c26arO6oS+rktfQSag4szreMX8OzA4//SWp0WUlI7dzSPlR/6cXw4tdoMR6MaWFVw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCzKCKwzrC9z/rUv1VB9Et3Zi4vPA19kq7fSA8HCI4XfeSRs9+
	87KBZycQFDSpIqwJCfcLO4BkpEux1BT88RdqZhVluqcHwDVENZM+IIcuhvetjsXUu75cbmsTA6l
	71AcQS3b9bKuh3MSBcSdafmvMsruXYGyiCaZNREYAXvNqVoHedamWElFx/+cTOJzj7bE0N36kvp
	0=
X-Gm-Gg: AZFdTZe7g4aZRC7wF85K5Yu4uKJeyTQdtMBqzFt/XzvC1Kuoi+Mm9BbB7RY2AUU1Zc/
	lgyxOfmMzKDIbTsy4yIJTN+MUKJgk51GU2sngY3EJN8ltSlhBZsuyGZ8By8/PjCaEhYIRKmLVEk
	Aa3harZ9yzHNTXLfE0OsFYSLImaDsPaIgDwFU/xO1vED5CUFa6CIYayDdW0ghsrl5fzQ7f3za/j
	+G/OqG5QOBr7u9yiZnGOu8jmO3QyqjxnMaKwhdCWbGPCTyeE+f89a0iINyTPTGpjbcgP0jROlK8
	ZUv/KxEVbn1JALh2SGBOb4srhNEN5yXLQeEV5bBvIzAHBsa/9PC95tFPbClBZcqEYREiisl+TPR
	h2JXNB+IoDBPlh9/DvsbDpdRHzHnOyLQpZlViApG3g2k4wrl3laFQGe6Z6MTmCt7m7YkTB/CWse
	6jnoVPOd2z1i7AayMrF2oBXvZRsfJii7ateyaBUkkTmp+b5CAzWLMIYYGpdVml9P9vlwJp4isFT
	+bw0Y8cQ5gyijhxM5T/vyITOE8=
X-Received: by 2002:a17:90b:3bcc:b0:3b0:9984:18c6 with SMTP id 98e67ed59e1d1-3b8708bf19emr3128289a91.3.1796794881105;
        Tue, 08 Dec 2026 21:41:21 -0800 (PST)
X-Received: by 2002:a17:90b:3bcc:b0:3b0:9984:18c6 with SMTP id 98e67ed59e1d1-3b8708bf19emr3128262a91.3.1796794880684;
        Tue, 08 Dec 2026 21:41:20 -0800 (PST)
Received: from hu-vishsain-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884b0c9fesm435792a91.4.2026.12.08.21.41.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 21:41:20 -0800 (PST)
Date: Wed, 9 Dec 2026 11:11:12 +0530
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
Subject: Re: [PATCH 0/7] arm64: dts: qcom: eliza-evk: Add display support
Message-ID: <axjp+ISCgtXipvKk@hu-vishsain-blr.qualcomm.com>
References: <20261127-eliza_disp_all-v1-0-a18be7f65fd4@oss.qualcomm.com>
 <aa5d1ce8-9078-4a71-9cc5-e73a2d81d15b@kernel.org>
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
In-Reply-To: <aa5d1ce8-9078-4a71-9cc5-e73a2d81d15b@kernel.org>
X-Proofpoint-ORIG-GUID: Go4Z26WnnNqPgXS12TiXEnK4olrveW_3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAxOSBTYWx0ZWRfX6YAwQIZeLH2e
 fHELU7m+7pjXzPIg52HAUq2jiM5koL4rj2u8T5JjoEo0XkqXfQ7LRBEwQKmnQZUdqSNO6VsqEvm
 pITPx+9ZHxuMJesUjngrR8d3zJG/1w2xt33xyDd3ZM7I0kmIqOwmSU2crZkL54HInkg+kbZgEO+
 yCMHk59K/MrC8+8zhPTYXH6jFyhPvrikiuz4Yks6WDYQYrBtIUzbFPye5PYFLGN4ufxaLTULNun
 YKfD+p77eVsv1Nzbz6AYMUYNziwb9j2bjpst9W6esA718HFGZo8KkL+W21fh9z5GgZnn06fZa/o
 t+IaVeIYqChCWyt3bgOZ2tk/bRlSYue1XBO3pP9pFbTAEfNiOFaGerTcb2r94r5+pUgMJb7oBIN
 qhvG+cCbzwyGUWOujeiqjuR013jI0KdHeKM8MZfBvq8VkQsOAewEJRGDLoPbSUn91O80wEtRLyv
 nxmbKNe9QhheuODL5iQ==
X-Authority-Analysis: v=2.4 cv=XI+l2ghE c=1 sm=1 tr=0 ts=6b18ea02 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=NEAV23lmAAAA:8 a=cSziVDP4AAAA:20 a=iE-JTsYvWRF6eiq5fEkA:9 a=CjuIK1q_8ugA:10
 a=iS9zxrgQBfv6-_F4QbHw:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-GUID: Go4Z26WnnNqPgXS12TiXEnK4olrveW_3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAxOSBTYWx0ZWRfX3BVIlAWaDdjv
 q7EHR8JuP28dS2ki4OnjDUI2PK0k+vs71KkRCj7EixUOueeQgxt0IpOoj40jdYlWJGhGCrV+UGy
 j9pSvgJPDmaWtyCDIol8vwXWrZwcdq8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090019

On Sat, Dec 05, 2026 at 04:16:56PM +0100, Krzysztof Kozlowski wrote:
> On 27/11/2026 09:49, Vishnu Saini wrote:
> > Qualcomm Eliza EVK is using Lyra carrier card which supports multiple
> > display configurations through the DSI0 interface. The DSI0 signals can
> > be routed either to the DSI0 B2B connector or to the DSI0 22-pin
> > connector, selected by the SW3.5 hardware switch.
> > 
> > This series enables HDMI output on the base Eliza EVK DT using the
> > LT9611UXD DSI-to-HDMI bridge on the DSI0 B2B connector. It also adds
> > overlays for the DLC0697 DSI panel and AUO G133HAN01 LVDS daughter cards
> > on the DSI0 B2B connector, and for Raspberry Pi 7-inch and Waveshare
> > 8-inch DSI touch panels on the DSI0 22-pin connector.
> > 
> > The HDMI, DLC0697 and LVDS DSI0 B2B connector paths expect SW3.5 to be
> > off. The Raspberry Pi and Waveshare DSI0 22-pin connector paths expect
> > SW3.5 to be on.
> 
> For more ~three  months this is in HWE branch, yet you just took pieces
> of it without any coordination.
> 
> https://github.com/qualcomm-linux/kernel-topics/tree/early/hwe/eliza

early/hwe/eliza branch was not showing to me until i see this link.
But now i checked, the implementation is not same as what i did
https://github.com/qualcomm-linux/kernel-topics/blob/early/hwe/eliza/arch/arm64/boot/dts/qcom/eliza-evk.dtsi
it is LT9611UXC, what i enabled is LT9611UXD.
 
> Best regards,
> Krzysztof
