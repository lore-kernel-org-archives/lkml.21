Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797301918;
	b=f3gNwRTqU04Ut25xnuvbf0PNnYi4ovkkIFUoTAZJaitenyIVdILLGfUbt/JDOIWWqx89
	 ThCu8CLdM8dBhr0LVws1PS/XDNXk1bJZseqrIOOjVffQN+yj7Pxd+u4ljVvhUW9+DJ4tc
	 pN+E8UoubaZrvgDDMgV2rhR+vh3tRLd3ajkS9vw1Xhl4ESSg5T4rkjuM5T2bzCAg4MMSq
	 XW55y0eIac0ij83gsEBLSYyfyHu9odGctxcNmhBDbNM0W5frWwXItOckAvWJ+lzJoCV2m
	 k0WiULS+4MfFkeLfHTW6PCKY3HAURE9lEqRLaGnfQD/XOiE7CiGc2/IINXrlDRV0ymg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301918;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1UcEuAVQ+iRPgv2n0klEM8BYwD/NIxRTvi7VCv0silc=;
	b=ujVoSAj+MuPsrN+9MBjr0bl0CCymUyYyLxxFrP6+JME0vXdVmxTfJfBUP6DYPPBdYEvZ
	 jWlKkRogXGRKCNa3UBovrHl+8lYGU5jS9JQZLiYiqpLzOGh13SMZZe7TM3fPuhQHSyr9Q
	 TyEVkZs0mqe5aW5wtaMHr4DMwA1n8KBj5XYGyL6bmXCmN1wgJOj0Tw2mSI1tBHE//sLVt
	 FoS1gUO8MRxOEhoGwpUb4q73P1so0YnAW+Dp65s61X18HNlwiMX/Lws/i8Tsku4MmleLI
	 nsdkAndu5Uwmml3MtFOxI6C3m2M4cU1dX9lKg2i3FNx8BTecckLWCoAb+sTZ/2RE/7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RPv2Bnto;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WuM0SNeB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B2C4606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B2C4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RPv2Bnto;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WuM0SNeB
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEN6QOP732651
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:31:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1UcEuAVQ+iRPgv2n0klEM8BYwD/NIxRTvi7VCv0silc=; b=RPv2Bnto/Hf4qVLa
	pKKstI+0L6QZZ+l+eCnR0zJVofU/szCAQH3H7lXF434Z9+ZdUk9aj6UJmCtTK6mg
	gaLnXoRUNOAiEKG8atzs8OlbWc5QaXi77HL/kDEEx1j9kHY45QcwRlq6WveJIOI3
	XOFO6+FV2QGQ3xd2LQ+oJQ3I2Qyz2tiNsz2qmLsBZdN5tMZXTrpL2aC8S1pjsnAo
	48qWsDUf1gU9ke+eNf++4tPFl5jpleBw9gsRYfGNcWPmUUf8tJGo/v26dvTgcA0H
	fm0G1cyjzRE0/OI+avpyrWOIxueTuRtQYoQ1wbbaYsdY10zE+/MZu89HytT1RAex
	60hzvQ==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1kue3w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:31:56 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b587df8d13so56536c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:31:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797301915; x=1797906715; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1UcEuAVQ+iRPgv2n0klEM8BYwD/NIxRTvi7VCv0silc=;
        b=WuM0SNeBWoVOf1G0o7yXgnn9m/+Hd6BHjLwqubazKl/1Y2cEqWkwG41yzikZTuwNdn
         iyfZXnlZAlT84GG0ICbepYVU5sDpVFPc/yfSotMw4nt66joBsLLUCmSLwTpE2qd3P9XN
         wF5P+pdMfYNKOFaLvF8Dmd3Ekj8zmWRcapg9Z8xe/y7Ms52v95u0NauzM1cBMjqn3nOf
         z9/N2ptUyrfMaf7WT8NkNWNpeUxP5NOycSOLNaSh+DZq8OuB5UlAAnsgMH+pgvGIii2V
         7N3KyNvwXA2CyqCae/iu2bMrvXi8S914vDm2gmj/NvEwokp/0NfcAm8m3x8cmHdLI66q
         h2mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797301915; x=1797906715;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1UcEuAVQ+iRPgv2n0klEM8BYwD/NIxRTvi7VCv0silc=;
        b=jJxZFpv70tKjW8nePBKbo7P5OnNusKtR+49pqY9MRaPzDICWNmnITBEAH6Qi9MoCCY
         WP32NJ366T+7vhpGFb6dHQLzaK0+ozxiC0aeI7r0wa4ZtRb2Cfb7tDOsxosGbCw1TuyS
         IgkofdIH0O1Uc2skOtcJAEOb2FoqdIi4kRjRpiMSOMof5TU7FT7oCAD54kwaxIoA5Isz
         FgLI/3mJ0/LccfOLrY38mS+eoDZwHnfcZeTdrKmlLk6PyesK4snwnU0scLxyE76ejV2P
         FJxow4huagHbYlmSg5xvbUYyf3Q6joOi68q8RqY/ufqiSrJoDrKQ44holVRspl+TQz4a
         AIEA==
X-Forwarded-Encrypted: i=1; AL+hErFCaanNx8flc8wOoL8HLKLMQHeL1vBA0KQWvjqvsBItoSsd9oOTs0L8ch+iamd84pOYjclrMhFg80LGsvE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zFqk/hk602CE+kMg1Ufe9uWT4oBi0LLQkRl29fCa4yF45r+Jy
	xFP8VzbN1GFSCEvtPyAP6/QIv3hBGFu31ZuwwS4zgbs3TaIO0LeqiDofaR+u/iWbd2UjjaNucFU
	UlFIMapaMyLK2k2lOPgIdUzQl2zd9seekwJuv8yFw5IOvqYYKJX4yLOjh2OBvIVyRv8Y=
X-Gm-Gg: AZFdTZeFjV2P8bQhCBf8A1XZKdDZtEgzcJpPFrZYuCbZtVI2EsohGNd3xiBukZ7tUaQ
	3g0U77gxWjskXM/LG/GsFevBz6ZjwG0arMvxhPtNqEVnaGp+2S5Cffsd9LsNmQwKdDgc4s9Um58
	gHI0Qpmrf+lMg5lny30qTSSTWAPW02eCfR8FHpJN4SQl7wCZdXDzn0nlwtovjZURWzezm6yCffc
	tEHn/Ma+Cuau2kt44wqKGwad4EEysgDKcPTzODdGJblBEPdWluXpLCHj5e0wKEHsXHK/vcZT0uE
	peWlpGEGMxzScK5tGTKyOCYHwdGHLXkb4qYJAdVijHzDAvD3qDash3NCQxQrig8Bp0luffFEsRI
	f031IuxHqX4hgIutKTeOkDXnR7zkoaOHHKgKFAxRqI7O0RNJPlk3VSD4XxWS2X9YK1agP4wWV1+
	+MAQxDASb7lWwh7m4ayheA2Za8K5FQDsGd5koyHzu8
X-Received: by 2002:a05:7022:b048:10b0:14a:a6dc:9cbf with SMTP id a92af1059eb24-1b785eda756mr103559c88.4.1797301915106;
        Mon, 14 Dec 2026 18:31:55 -0800 (PST)
X-Received: by 2002:a05:7022:b048:10b0:14a:a6dc:9cbf with SMTP id a92af1059eb24-1b785eda756mr103519c88.4.1797301914454;
        Mon, 14 Dec 2026 18:31:54 -0800 (PST)
Received: from YUANJIEY2.ap.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78418aec6sm1018078c88.4.2026.12.14.18.31.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 18:31:54 -0800 (PST)
Date: Tue, 15 Dec 2026 10:31:45 +0800
From: yuanjiey <yuanjie.yang@oss.qualcomm.com>
To: Doug Anderson <dianders@chromium.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        robh@kernel.org, conor+dt@kernel.org,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        linux-arm-msm <linux-arm-msm@vger.kernel.org>,
        LKML <linux-kernel@vger.kernel.org>, tingwei.zhang@oss.qualcomm.com
Subject: Re: [PATCH 1/2] drm/panel-edp: Add Chrontel CH7513
Message-ID: <ayCmkRXcF4jux2Xw@YUANJIEY2.ap.qualcomm.com>
References: <20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com>
 <20261214-hamoa_come_edp-v1-1-a1e60279ce19@oss.qualcomm.com>
 <sashiko-outbox-267975@kernel.org>
 <CAD=FV=U3rhRMcOVwxNvCD+_3yUnjpvsyctx1idLTRgPitjDwBA@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAD=FV=U3rhRMcOVwxNvCD+_3yUnjpvsyctx1idLTRgPitjDwBA@mail.gmail.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAwOSBTYWx0ZWRfX8aSzggD+lgv5
 p6AHEQm/tXb68+20Yu5yEb3UtGvKU57SWsYdqwBm37YF9BH3UhRmIU8CACCQOU6fFm4q7T06a7y
 bn3OcLRRgJaPC6uGpNyBw3/KATXvpZwGVmkTfhGW6WDSFM8sPc8UAT+0VQ48I3O+qzpD66NHYwl
 UYYgxANsYFl0lKA+vBYmnkUzaxJM4XUPnTKJnMpmIEVIqb5fDDlqANqjvd3ej6JlXSd2MJJkLLe
 II7Jmi1dPaUa7C5HaB8nsn5qNEWoSOk3nUcKWCcvddRlgkVFO8kktmiBXo+RSrxcwEnspm3Zp0a
 nl+CD9wOMhoY+Dp92q7JWSMdFaSbq/fHwOwmxWg2X0ejpk57iMF7rSzyQSuGIXiblVqwSS1whZd
 1JtB9SM8IRosEYPXe57d7G1bKTCEkFN68Yxzv/VbxNvQOmNShJdMmZaBzgu5rVTBjAYz4zeOeYA
 fA/y/4w+hVOlbFrYKnw==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b20a69c cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=usIGo5EwvzM0Fc1mLfMA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=vBUdepa8ALXHeOFLBtFW:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: WLSk3F7wu2N88ukhnx0NtLAPrh4ILC8e
X-Proofpoint-ORIG-GUID: WLSk3F7wu2N88ukhnx0NtLAPrh4ILC8e
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAwOSBTYWx0ZWRfX3kSW9qI96LZE
 Ol9Mb/HIY96CT6dVvFJidMeQJr1FxrAA/it+jKjUXgZMPFWFPfwckrfodtm11AIwZNSBZqb5juL
 tZZLmrGG6lfGp2yWtagtFJiEeSOxYCw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150009

On Mon, Dec 14, 2026 at 09:23:16AM -0800, Doug Anderson wrote:
> Hi,
> 
> On Sun, Dec 13, 2026 at 11:25 PM <sashiko-bot@kernel.org> wrote:
> >
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Medium] drm/panel-edp: CH7513 bridge added to edp_panels with
> >   hardcoded short delays
> > --
> >
> > commit bf94fb289dd351d9e94c40399230f806b7c71166
> > Author: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> >
> > drm/panel-edp: Add Chrontel CH7513
> >
> > This commit adds an entry for the Chrontel CH7513 eDP-to-LVDS bridge
> > (panel ID CHR 0x408c) to edp_panels[] in panel-edp.c using the
> > delay_200_500_e50 timing profile.
> >
> > > diff --git a/drivers/gpu/drm/panel/panel-edp.c b/drivers/gpu/drm/panel/panel-edp.c
> > > index 66bef06f2c5e3..26c288af9ee9b 100644
> > > --- a/drivers/gpu/drm/panel/panel-edp.c
> > > +++ b/drivers/gpu/drm/panel/panel-edp.c
> > > @@ -2081,6 +2081,7 @@ static const struct edp_panel_entry edp_panels[] = {
> > >       EDP_PANEL_ENTRY('B', 'O', 'E', 0x38ea, &delay_200_500_e50, "NV140FHM-T0A"),
> > >       EDP_PANEL_ENTRY('B', 'O', 'E', 0x3910, &delay_200_500_e50, "NV116WH2-M32"),
> > >
> > > +     EDP_PANEL_ENTRY('C', 'H', 'R', 0x408c, &delay_200_500_e50, "CH7513"),
> >
> > [Severity: Medium]
> > Should an eDP-to-LVDS bridge chip like CH7513 be added to edp_panels[]
> > with hardcoded short delays?
> >
> > find_edp_panel() falls back to matching panel_id alone, so every CH7513
> > reporting CHR 0x408c gets delay_200_500_e50 (enable 50 ms, disable 0 ms,
> > unprepare 500 ms).  generic_edp_panel_probe() then overwrites the whole
> > desc->delay struct, wiping out DT HPD delay properties as well.
> >
> > Because CH7513 can drive arbitrary downstream LVDS panels that routinely
> > require longer sequencing delays (for example 200 ms enable, 110 ms
> > disable, and 1000 ms unprepare), forcing these short timings can cause
> > visual glitches, power-off display flash, or failed power-cycle recovery.
> >
> > The commit message also calls delay_200_500_e50 "the generic delays",
> > but it is one of the shortest panel-specific presets rather than the
> > driver's generic fallback in panel_edp_set_conservative_timings().
> >
> > Modeling CH7513 as a drm_bridge chained to a downstream LVDS panel
> > driver (as done by parade-ps8622 or nxp-ptn3460) would let the bridge
> > and panel each enforce their own power-sequencing constraints.
> >
> > --
> > Sashiko AI review · https://sashiko.dev/#/patchset/20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com?part=1
> 
> While I haven't dug into all the details of your bridge chip,
> Sashiko's review here seems sensible. If you believe Sashiko is
> incorrect, please let us know.

Sashiko is right, and I'll drop this patch in v2.

I went back and checked the board schematics:

On this SoM, panel VDD and backlight enable are driven by SoC GPIOs,
not by the CH7513, so the panel-edp delays directly sequence the
LVDS panel.

The "CHR 0x408c" ID is not really tied to the chip. It is the EDID
from Chrontel's default Boot ROM image ("CH7513A000"), so it says
nothing about which panel is behind the bridge.

So v2 will just be the DT patch, using the default conservative
timings.

Thanks,
Yuanjie


> -Doug
