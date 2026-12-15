Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337163;
	b=kJqyv2Hj5d1PvJH8WuEYzYncztTkFg84aoqzFAg/bfrlXyRXzM5evebXZuClT2F64O1R
	 qmp5fIVU5NISTPQICRBOVKHqhhk2qRlkEM3/ERSLqYOQSkQFDznp3cXC5BvSCfapMAnr3
	 ssxpNCPGljACIJS8tx5E7YSImOGfOXtmLTWLDcoWXAC8J0Fgn7K9IhxKsA2EqZHiiawUc
	 MWM4HGZ9DO4R2TiNic94A6o5YKSnXjTKiaA4iRPuDOwCB9rzGORcSKQqw8WhtrqSsSv76
	 ln9EbtnVS2azVCgF8WZV6dqCzyYGy5pTSJcx8s+nr3FlPNxUtHn51sG8XjaeMGUEEwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337163;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bICCRMHVkUfyle6Ck8JMF+WFLyc9xkDqwfETelTOcqw=;
	b=U9NnZPJXv6YWT2zwkl5wRj+wFn7yc0ugYtZxqokiXIvt4clwupTG5/gVgQqrfQqsKr2y
	 6KOsTKU4FZCCE8piBP75D8i3W6E+xmS747S+tLT82/JcbH/+jrX72xi5EpOwSpG+6BvOf
	 vsoPFTl2IUp75b864yZ8oj2h+7+OK7k7TKB4bcSYfeO4PZjNJ4yYIb1edAWEnwK6E6IVy
	 5ahiLaRiZjGckUIbyyXgSn076rXE9hhX/Sdfz1vK7OWpibRWlSlbD9VGayJpDMlZD/u2K
	 V4aQsotieOnZQHz+9s9kUieWW92/D4eDW93jKdHFl4yFozHdgaO6wv8LLUR7qVraK0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="TXY/dtrH";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iNC5DACS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F11DB606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:19:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F11DB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TXY/dtrH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iNC5DACS
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFBrfJe1749232
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:19:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=bICCRMHVkUfyle6Ck8JMF+WF
	Lyc9xkDqwfETelTOcqw=; b=TXY/dtrH9b2KU3vPTGTFUcu1btr8ffyKiP3cRnKo
	fTx6IUwJac4NTWDtvqGgSUXx/Pq7/U+7NN9goU4zQTvGcLRJuvGoM6OTmPSPLFg2
	E0b5hWRXiMejudfqR2+/Wke+YpH1TxFcuprLy7S9kwu6JMe3D/DtnMqaSfpVTpn8
	cTYKKjZI0tLYKva3jX1my7rdz5E5syl4CmE5Bum28zkQu17snxSXYYFTLEkl80Ev
	8Z2fkiHRgogOMhSQoLI5AJfgWa13uurs3nSWrULhJ69z+37mBqLNNKY3dqlJhcxq
	fmQFuFDMukpz87H7JnL/Cig/kMK/zrTB+W9xEbarC3t4hQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma1gra-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:19:21 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a0f79047so828354eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:19:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797337161; x=1797941961; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bICCRMHVkUfyle6Ck8JMF+WFLyc9xkDqwfETelTOcqw=;
        b=iNC5DACSAjeKIqY7wkqn1Yi6pdUaPVHn162MYmOMCqNmHy3IeHpFrGImIW483DTsvU
         fj53RNlmceobvXZZsA3fiWPnJ1x4cCcOFcHkKxBOqJtZx/nH+ZuLAoitaMezXKLGoSg0
         wc4L8a6gC8FNTEZc/oMJ2btEk+Pcy/b+mxlL7viUCt9DxHiEl+YFeihZ3M+UHVqcv9n3
         R1a1dWD8dkBPwH6rejGGLDpDal5LF786SSV+jqfskBi88SQOUvCpmnNrJeTsilqyjSKA
         hcmCGrRF8eaESqS47/XKf7iGIzGGwkANSsG6BBEuCPVDkS6Fj/mLuAP1UxhL8iC2p0FE
         C/RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337161; x=1797941961;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bICCRMHVkUfyle6Ck8JMF+WFLyc9xkDqwfETelTOcqw=;
        b=XOyNz10v5ytv6j+4HUtXBKZGm/fft+Ov2Eapt2XaUa+Ud0HAPIzoNCJxw0labARy3/
         IMBG90lqesnwU/mV/IEXobxSpG8TwCHixhLVejDGZlBgVoa5crqrKxr1ctXoxKkjMhiT
         B0RPEbhi6GWdyjQT+D9KEzCgRTMV3+zR4KnGGorwRmXzB7MwdP7mVDaXhrct1t93sJXT
         aXD72MoBFyPWM3SIdJmIXEa+H86u1DcoFMcRNaotKj4J9LC+7fIK8oKWAidU34knQZcI
         OCtZtdnTpIzqD0jfeapRRXhN1/qiNK2OW30wg1UYQ8ZLwT8jdb+i91CB9KFGE5YdIENT
         Ooxw==
X-Forwarded-Encrypted: i=1; AL+hErFZVcoPcsVjUEJKI999QPYzvEkknjEzMUKrKsBWBeheXsIf7n7qNJLDoWB5Bwk5wqgWq5AKLrA3W6jnD1A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkS0PGKm/DclqKkU1VBQ9hKxgmnfT2d277U+yTInVO+UCcxGUz
	xxgHuRdWGp+rZT9eDDkuIDsN4pkk8PWYFWZxhOPUUUO9ZsbQnYp6lweKv9Ayc7a40/et1Du8LK5
	GNM1alJuCurnLrHCXPFZ3Bp/XnhyuS+9k0D56aq7Tify+0LSWmIM9ymsr6WtQ98oQtg85jGR7sM
	c=
X-Gm-Gg: AZFdTZe4W96NIqE+0gnlrB3C1h/L2r79FlgSKkR/KeF63Fb4yLbTJQbWgh1lqwsSx+O
	e+OFV5O0unLSm33Lvfgj4lDCHxUSK88dHYbeDfmY1gQJJavRJ36gsfE1HyjiNPdTmIK9EEoTNWm
	ZygDs4R+2bMFaAJPswPQuHlzfdvv0n73VwNlWIUXHNfRMw4POM/DlJNLaC4xVLGdI6yyknD6R1H
	1nn6tAM/N+cpUpEKZEtOiH5jXmxbG4wgNAoXnTUooum9t6YLZkxYk29xEfLbS+XXelEjtLB2qCS
	pRfoIxMlYgRFSB0Ajyz0MG7ZlcpTVVTTllfj2cMowdqEt8ODSnL6KXY526EiIh95jo7NICzXRPT
	ud5lE6S97NLVge6UQcXAEwIW3cx50oQZQj0EY3uh7f3Cotyk3/occG7KGIwjcvWNucSxh4UD/uH
	8kppxCRBSA5xWtGiGDCJd60z2zTg==
X-Received: by 2002:a05:7300:8c14:b0:38a:654:a30d with SMTP id 5a478bee46e88-38a40a8cd38mr2378177eec.6.1797337160688;
        Tue, 15 Dec 2026 04:19:20 -0800 (PST)
X-Received: by 2002:a05:7300:8c14:b0:38a:654:a30d with SMTP id 5a478bee46e88-38a40a8cd38mr2378131eec.6.1797337160001;
        Tue, 15 Dec 2026 04:19:20 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm4811818eec.13.2026.12.15.04.19.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:19:19 -0800 (PST)
Date: Tue, 15 Dec 2026 20:19:12 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Sridhar Kovuri <skovuri@qti.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, brgl@kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v3 3/4] arm64: dts: qcom: nord-rrd: Enable USB ports
Message-ID: <ayEwQDyMEHBOSlkZ@QCOM-aGQu4IUr3Y>
References: <20261013-nord-usb-dwc-dts-v3-0-bcaaf3faae24@oss.qualcomm.com>
 <20261013-nord-usb-dwc-dts-v3-3-bcaaf3faae24@oss.qualcomm.com>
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
In-Reply-To: <20261013-nord-usb-dwc-dts-v3-3-bcaaf3faae24@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfXws6BvIr0GS65
 TwqsD8w9g6BQjkb2IldOf+ErDrP1PgyH/wR/Th9j2c0AarSDesimoC02n0BJIpk9kKJkbtP6n9r
 oPsRuUHY9ApTruH83zOU6IBDoHyXQRg=
X-Proofpoint-GUID: 3rtNWzCCiu2xrzcGvVu-gG1S-DQ_wQsF
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b213049 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=6X-XgZg_yL9J1kcPQ_wA:9 a=CjuIK1q_8ugA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfX1CiuOS6v7zIj
 jEeokQR0oqIGZeklsQH2jkoBjz2kPTiSfne4ka4A0SgGrd3Cd1lQSij3jUsesiINPRTZra6+mFL
 78zgLyDwQF2vUR/+TRirS3Y4Dh5UJyV00yaK7WYMMmcUvMivgeSRYu5kLirSzrACrICuWGDSsir
 loe+/g2qFF5XF/pCCMWJvLcyCBn01fnHozkQYFX4z4XvJdJ7LtkK4ZPqo2n3SSb37+i7vb/IdJx
 c1Ze6p6jl+yYA5MxdRQUZn/En2lRMZEbqnBPWvPKuNnojy28m0FV/LK5LPE7QC00PUG5T1UsLlH
 mDTSX2iCAGmXInTJKLtfffsxRK8NHOJ6XXKKKlXtK2j5+Z0WYT5Wlm4E09hVz2yFA4ZjZUD6uMv
 9DZZJzIzmUYAwcaSKQimSoYKhC3SyqoCE/h/E/OTCJh7+iRKNqLZ2v9FNMvbwm8WSbIoFJeCCct
 7Mk+viHz/Zdg4S1Wszw==
X-Proofpoint-ORIG-GUID: 3rtNWzCCiu2xrzcGvVu-gG1S-DQ_wQsF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150048

+ Sridhar

On Tue, Oct 13, 2026 at 01:34:48PM +0200, Bartosz Golaszewski wrote:
> From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> 
> Describe the RRD USB topology. Enable i2c9 and add the two NXP PTN3222
> eUSB2 repeaters for USB_0 and USB_1, supplied from vreg_l3l_1p8 and a new
> fixed 3.3 V pre-regulator, and reset through pmau0102_i GPIOs 9 and 10.
> 
> Add the onsemi FUSB15201 Type-C controller at 0x50 with its interrupt and
> pinctrl state on pmau0102_i gpio8. Unlike RIDE, only port A of
> the controller is wired on this board, to USB_0, so a single
> usb-c-connector is described and port B is left out. USB_0 is configured
> for OTG with usb-role-switch and its HS and SS endpoints are linked to
> the dwc3 HS endpoint and the QMP combo PHY SS output.
> 
> USB_1 is a fixed host port feeding an on-board Genesys Logic GL3590 USB
> 3.1 hub. Add the HS and SS hub pair as children of USB_1, linked with
> peer-hub, with the HS half reset via TLMM GPIO 170 and the SS half
> additionally supplied by a fixed 1.2 V rail.
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Co-developed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

Hi Bartosz,

We found that only USB-C port 0 works on the new RRD board (v1.1), and
all other 3 ports behind GL3590 Hub are broken. Sridhar identified a fix
that is to drive GL3590 VBUS detect pin (GPIO 169) high explicitly.

	usb1-hub-vbus-det-hog {
		gpio-hog;
		gpios = <169 GPIO_ACTIVE_HIGH>;
		output-high;
		line-name = "usb1-hub-vbus-det";
	};

Could you fold the fix into v4?

Shawn
