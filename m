Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337870;
	b=gziGumtcOfKhieZoNZH4XytX5sVzxm6LrheBaF2inmiSXVgMRcni6rutBg/5kMccT79Y
	 9ktykOEqcONza1EaVy2IXpgJys0vOnUNoMo2oT9aPcg6myy7qT5CoNnSkPJBExknXyQaF
	 sslFaxrWpzYOsYkcrgKQavfwHYGs4VZnObgLBVP4rvQ4aAVfF+J1Hnb7s7gdIb/bYsmSc
	 gMNf954FF3XnBOvvSpxYq5ZkUllBdR6IHNBLFCJtiIVe18Pr1YamB4KOQL6t5+O36sVqC
	 2yqecPZIqa5/ShMQGcgFzqaON0cDicwrtBHM0IWu3/IYus7auOLKS4KSCpBpdwY46bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337870;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+sUKG9D+iZgPAgAql0HGGWlo5yMKzQsDlme4/pHvl48=;
	b=XZ/acpzcy57K75fBtoM7sxJR8Nt8G+qNjF6JWvqD8g2J1hWzKIu/KK0FHDiAMxf67whJ
	 bhlFXFHiiOSlQuS2YKY8A49ejHVE6GmiXrkwL0PEC8PWLILKWzgJygfwvBhCNUfhv0nVo
	 Xn8qIxH06BuG9LG8XjoeMYIjEScx76y81Opf19tmHKoghyW1g+r7oFLZ1QEpSOKk8QbEs
	 hMPY/++DS4zWz8+g2+v9PsTzppLDGm0TTFCpQeU+TvbuimsYUtsSEqsrUhkgTVm7AWn/X
	 8wohbwHQ35WEjZP0s5kQ1ToI/PF5Bvi7+NfrOcw41cz1Emyk5DoqrYp96e6VjNU7nZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mo8z0OXe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SRW3bO1n;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13CD2606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:31:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13CD2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mo8z0OXe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SRW3bO1n
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFCJUeG2475887
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:31:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=+sUKG9D+iZgPAgAql0HGGWlo
	5yMKzQsDlme4/pHvl48=; b=mo8z0OXeNSSxtvHkRYA6aZ64nu2LFxa138AjhJGp
	i5TZL2H3BIckzCIYeOklVuP8/BISl+KLk/J6U2gs1BjtIFziJPlFCbKahSsB/fQh
	U+RvuTulT8UYqyOZnCFWzpdjfayBR7zTjPyO7LoFkA31GyfyIq1FYwMkKzLpGT4G
	yQCUi2de58Z1vY1yfaCzIamm2DnrraUtumjjxjgXO+320bPgRe4AJ160jp0GpeRt
	w8Jmv6nvAzla3VDg53T8WYa8Xji1U3+8/K+XmjYTnSuGeVJmccU7zR9aHBf8xmSm
	Hfv2LYO2ngpl5KbnOx/Y8vK0x2w1on0KjUmTIqB/Tlw3SA==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy41x2n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:31:09 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b77be1cc6dso655488c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:31:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797337869; x=1797942669; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+sUKG9D+iZgPAgAql0HGGWlo5yMKzQsDlme4/pHvl48=;
        b=SRW3bO1ns8Hj3mB00dP9WffELa4KCaFdWpD3km6UmLdZJzZ0lTEcLCzLGtXGjvRf0U
         z/oqZ2ehItJ+jq7s8NGd1ILnU4o8XCKp2yzxzFo0O8x3SdGXMEj9EZGVePbb41kHzBk3
         RH86FAI0wEeUFg9pG0VOIAP5htbXiactovA9yz39gfWjYW7tqJIbRI5ErWxshYQ+JD3B
         t5dF/iX9BM5kWe29S0k7Ns/LCKGGwgXaNqPxP2NXoFiEuEeN02zPPaxXruHO82WwAXdZ
         CaWzwoTyK+OwqvaCR9XeCTypFnZXa1v+mIZVxsmeWXQx7K2xZ4hDAMuUE3x5DTSvyjHz
         f84g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337869; x=1797942669;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+sUKG9D+iZgPAgAql0HGGWlo5yMKzQsDlme4/pHvl48=;
        b=If2grLBC7sayLCHMi3OG94PzNPEjfN3Cozm0EekK/labwHMNqzMc1skX5D3AJO2oPn
         ZrnNedvzTobNvbEN0/PCY3uyuWVARhOXYkHhun1QVuQ6gwnjO/ov+ulc1r1AnVYbsUai
         TM3QpS6TNVdB22yBFz77ivwIGUCjD0Shlb4nRMxE0myM+TpjKCf7o30ub2fYg+fBt+4x
         G8j6aZLaCK3N4KMyCrPNH29J/ntAlV2mrf7mN/bwOaeu+pledrXSp99wzrN75YcDzWsN
         Gg1yUiRCjADMJ/A9l2aBeZk/UbLzPcIPqZntVhi0ZuhzVpNbubBhLiO8dEdyFo/YabmQ
         tt4w==
X-Forwarded-Encrypted: i=1; AL+hErE9n6X/XHrwO7MXZg13Q1614mNybEyC3vj4J+Ko9DdOrm5GANFrZHrP1eY5rFKF2Nfn+faScDa9Fst8Tzg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4vhX0Evb+IGuSMmJdH41pvSDw8xLfU7D6iWvRdJiZgtmMkTKz
	z3mW6gQQjZUjPwDEdZn3vlkgjdOkzfLqzWKTFqnu1xjTSeh1bIASLQ8YWbpfjn2xhst0sFfB7xk
	R75E8Pqe0HyoSCYBffgs7lRiU/7kRlUVZ3lHTt1sE9TPNIBoNVCfspLfnE1EQeFawFjk=
X-Gm-Gg: AZFdTZetS26Zf+C9HYdtYRbdP2OVn/lHDiFfY2Jyiw+30BN21RyFm6dJn783v/QCJBC
	Jvzy5I3yp6EqI6t5Fy/eCiHwbw0bGa56ck0QXB7xxDPYNb38UoKViM1kSSPTi4KeIftrmKiDJKj
	OWTsc/1wCi3kMj5/e1eOQlODez7jjJslYf8eB9xR4kF1fEPu/dQDeIJjyJe2//a6AnHoUcXvPjO
	HmpO+pq6XCBPdFkL9H8498+gZuXYB3MQeF1C55y5UZI/a4ihZElejoESzI5eVRwHM8PhhzRmxTm
	m8H12mKqONhKUJ/Wd/19etSi/mTvuLXNrbEDHyPEZJ3C+g11F5NJr8d9TykOEmintUIHBa8a4hJ
	Pvfxco58XcDqdmB3Momi31ZwcWhxa9hwhDfiA4RPW/qigXgNx6DvOJzdB+0APuWHfMe3Aajh+Cb
	k0zMgCW6elehZldiDlH0xZPrCTtQ==
X-Received: by 2002:a05:701a:698e:20b0:1b5:3878:a9d2 with SMTP id a92af1059eb24-1b783c0345dmr1736766c88.20.1797337868520;
        Tue, 15 Dec 2026 04:31:08 -0800 (PST)
X-Received: by 2002:a05:701a:698e:20b0:1b5:3878:a9d2 with SMTP id a92af1059eb24-1b783c0345dmr1736731c88.20.1797337867916;
        Tue, 15 Dec 2026 04:31:07 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a59c5sm3943671c88.7.2026.12.15.04.31.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:31:07 -0800 (PST)
Date: Tue, 15 Dec 2026 20:31:00 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Sridhar Kovuri <skovuri@qti.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, brgl@kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: Re: [PATCH v3 3/4] arm64: dts: qcom: nord-rrd: Enable USB ports
Message-ID: <ayEzBAA7oAjBbyXG@QCOM-aGQu4IUr3Y>
References: <20261013-nord-usb-dwc-dts-v3-0-bcaaf3faae24@oss.qualcomm.com>
 <20261013-nord-usb-dwc-dts-v3-3-bcaaf3faae24@oss.qualcomm.com>
 <ayEwQDyMEHBOSlkZ@QCOM-aGQu4IUr3Y>
 <4aa62555-cc45-4d64-a494-f8dd8053fc2f@oss.qualcomm.com>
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
In-Reply-To: <4aa62555-cc45-4d64-a494-f8dd8053fc2f@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX/qbU0AjllUI1
 Wo/rUZAyznNrF9COsyjCxEKaLbP+qhMlKiHRNot8tBpW+lDF9yxq3Tut8e1t/IwXewJh2Gwo7gn
 8fbj6BicHKnNXCj378WENVxRhIlj+U4=
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b21330d cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=E3cW9c3PFCIBueLjEPkA:9 a=CjuIK1q_8ugA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-ORIG-GUID: uVo2OXDw14alEhOd3bpLODTVFoO9Sn9f
X-Proofpoint-GUID: uVo2OXDw14alEhOd3bpLODTVFoO9Sn9f
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX/rTSBRkmtTxb
 zYl2IbWArnk0q84m2NcevjkpDbGqfbqZx83IZpesvH1ACAk7RVQ63PxaUQ/6Kr7ykGi0lqCi0EQ
 8/VVFXfNItu2XHCWycll1Tr77Cni4uRg+9qfG2PZJrXO46ZhBg7/yTH5YDC8QfGb0PXPCUHbp7I
 +FOe098E7JSNbtcs3GIV+prMYMSzAk26++au14wwasxVh7s0SakyfOKevQ74EvKABIA1zRKH5nM
 a29iKXZr1UCb4wfWI/Dt51NCMwdZ2+24WKh+Z0PV7/gBCEmVF5+pm1qzpmn808493+jOAqlGNCw
 /PbZVoBAgLhd5KaTbslrDjDOCFBqSD12N2X9N6vc9PAq+YwUWZBoukUfBcmWDijNCueJUkiJFHR
 CAdSzj0RKOVO/ZjY5wn5x82ux+fgvg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 suspectscore=0 malwarescore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150049

On Tue, Dec 15, 2026 at 01:22:52PM +0100, Konrad Dybcio wrote:
> On 12/15/26 1:19 PM, Shawn Guo wrote:
> > + Sridhar
> > 
> > On Tue, Oct 13, 2026 at 01:34:48PM +0200, Bartosz Golaszewski wrote:
> >> From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> >>
> >> Describe the RRD USB topology. Enable i2c9 and add the two NXP PTN3222
> >> eUSB2 repeaters for USB_0 and USB_1, supplied from vreg_l3l_1p8 and a new
> >> fixed 3.3 V pre-regulator, and reset through pmau0102_i GPIOs 9 and 10.
> >>
> >> Add the onsemi FUSB15201 Type-C controller at 0x50 with its interrupt and
> >> pinctrl state on pmau0102_i gpio8. Unlike RIDE, only port A of
> >> the controller is wired on this board, to USB_0, so a single
> >> usb-c-connector is described and port B is left out. USB_0 is configured
> >> for OTG with usb-role-switch and its HS and SS endpoints are linked to
> >> the dwc3 HS endpoint and the QMP combo PHY SS output.
> >>
> >> USB_1 is a fixed host port feeding an on-board Genesys Logic GL3590 USB
> >> 3.1 hub. Add the HS and SS hub pair as children of USB_1, linked with
> >> peer-hub, with the HS half reset via TLMM GPIO 170 and the SS half
> >> additionally supplied by a fixed 1.2 V rail.
> >>
> >> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> >> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> >> Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> >> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> >> Co-developed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> >> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> > 
> > Hi Bartosz,
> > 
> > We found that only USB-C port 0 works on the new RRD board (v1.1), and
> > all other 3 ports behind GL3590 Hub are broken. Sridhar identified a fix
> > that is to drive GL3590 VBUS detect pin (GPIO 169) high explicitly.
> > 
> > 	usb1-hub-vbus-det-hog {
> > 		gpio-hog;
> > 		gpios = <169 GPIO_ACTIVE_HIGH>;
> > 		output-high;
> > 		line-name = "usb1-hub-vbus-det";
> > 	};
> > 
> > Could you fold the fix into v4?
> 
> Make the driver request the GPIO instead, please

The level never changes. usb_1 is dr_mode = "host" and the hub is
soldered to the board, so the line only stands in for a host that
is always connected. No driver has a reason to toggle it. So hog should
be a good fit?

Shawn
