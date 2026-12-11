Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796986483;
	b=Enp4apALo09r8Duc0HBWooLNBR+57aElMMbz1br3L22ih6nTPGma0ubrqwe/b7qdkft2
	 0nbpopZWEN8kpuqK4qhepKqZw96Yf9J2Bf+uZikqGcDDGXk0ijTCVL+mmrPaUuPd7TvJ2
	 6rZaCglly9YB2Xzkr22TLTl3LF5sdESibgzuicy6wCPPcisv9sbC8RgPtalVlasaQlL70
	 yUNv5nzYcNw+zx4JEFcH7NpFB/n5kIHOlXO4F1DPPWs5uWzF3LzfoAmxCbt7kRFBxYqho
	 h47V1GWIRxfFSLOYRMUCbdfI9uw3Cf57zLaerLzp3mvPciDOq9qF7LyuYDJk5II1vgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986483;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DMHQM0U8roMqdsZSK4GL/um9KyESEbTm3LikTox1kMA=;
	b=DMioFIoifjXe2RXmNQ+4oRnw0OfJdArDkY3eN/qtrMsS91HzKLO6tnzNSRXM4YP9+ZTZ
	 TqeHmhbHc+FkCwmOuu9tZP6qEWdSRYnQUKQZ9U26dlk6wiffv8yNi/kYGpBGCTIvvKc3h
	 UabbPhzp/bjkgc1RLlmZYRusoX97SQ/ppwDgWXn3rnNP4Rx0dssEmROCzn/8rOkEEjdjp
	 hLRjPOXxPmQcCTxOHhd1ml1hrK2ulx2e68V/JzOx9VxAo/ldusBRrMoDhV5i3L+9xtNNv
	 k5nTzMZIJQ9q7SDIW5PYVNbRdqqA8GxrdamPZjDkhg/oHeTWfK4imtUDWOpehOkb7NA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FFSma6mX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VmP3e51E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15B9C606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:54:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15B9C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FFSma6mX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VmP3e51E
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pCIL074233
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:54:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DMHQM0U8roMqdsZSK4GL/um9KyESEbTm3LikTox1kMA=; b=FFSma6mXTQPoB1Qq
	JIfVdeU9WYKGd/S3SgY5x02ZRYF5Zvn+7N9ZJZXAvMrqyLMa7/KeKXo4nv26VecU
	cCRyis2+gCE3GC70J419vtL/xdh0YVlPViZEwaD6908rcjJKDUm+B1c6csxfklDB
	LTfWZo1Eg7AHKC5ojcZQmZFDtEQWY0nNrJlH6CZcs7uiBoWHr5L0RdXEPceFKvR+
	Amj7/ji/yBb1wQuHrE4wcEMsfh9VRSjTjaYYcYLIshytJ6WXeCliXv3tMD/EuOlT
	Rqc7KiirN86Ta5EuQeCG74YqdtnNQbB/fCtOScRoMR+WTzPyR5jdjldyIAa5jxS2
	E9ZRgw==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt9103v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:54:41 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-920fb8b9859so19567296d6.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:54:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796986481; cv=none;
        d=google.com; s=arc-20260327;
        b=hbG/u2ye51n86QWTMY3F1RIxRaJRirpMhm0q5A6F8xcOxg9Gm9IX4IewRhof2ywilk
         ehYhnUeB4KdzxMhmtZxwb2wxdtjfWcBdPrj+h6Y5CmrEhH1itXHqKENnA59xWkoftBdp
         0+5RJI2V/JfrVdbCJX48IlsqLjknDKtpEwOfsUgWSvETUICeu4QjNLz5cTlJErGa2/Ee
         8MY4ubjvv4PXfaN/VfNm0y5zN/y65SpTsVHbe9qGFWZu4Y/3Xuf1gHV5LaYaPCB4SCex
         hEz+4r913zt9cW5duWSaKcQUZ97klk3JOcduikgM7LTokLjP+t1+FVuOX7x5ZtEPntQD
         ZulA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DMHQM0U8roMqdsZSK4GL/um9KyESEbTm3LikTox1kMA=;
        fh=EzdNEKiO2oXei8rp/Jo1Cq2xQtDMXBDDsrZf1bxuMzs=;
        b=Sc7Dv4J0xrLyDD3UfLhQkgDFaMCxQucuoJpT2a0DvTjjr3ER2M2DDZris5ZbsE0PEU
         CZw3jvZfEc5Ry0cM+weqMjoasvlCG6+K01oNOci/AzxbobNW/C5Qb+l/KM8ZR1S6AmVX
         s5a3fXxoDHLhZ5/WrLE5A11DLM+1/p0gi/LbOIeb9oshb7mtq3MKLUhyxGaOkfMbMUcv
         7qnKq70S4YevgbYhc1pf8LteH5BKVM55MXsKf3GiO9HSzHR2EsuARLlB05u4NIC9LnPB
         8ab4YNH3Qovaso0EFmZLnyrJaL+QsrXyvKnfJ5NXjkAqC1601yo6CzG63lebWtNkqeKl
         e+UA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986481; x=1797591281; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DMHQM0U8roMqdsZSK4GL/um9KyESEbTm3LikTox1kMA=;
        b=VmP3e51E1xbDEPZG4Q64uAEBlGB+CCovUyzEhuwNUIlLo72Bt+iJW0IpHN/vPb7ZkQ
         BowoS8ZBS7yVWlIfzKa6bwY9MG5H851wSQ9WeJtD3nAYsQRH2iBmPFSeZRNctThbiTnu
         R3nPlXt/qMGu5Km/t8rR/YjyY3d0/yNoK2W9KQd79gLQ3t7gzHLdVelwAi/1aAh3pgs1
         GvzG2H/Tojr3wpLe1DRHKSr58wE041vzvsAuwBHZ0b916I2FHirsuD3bXV3rnE7/tBqV
         cNW5QdquMUkZQ4OP8isCO4FR1j7Lh87UqCuu1AcRi5LGkk8TzjO6/wciicsUJzuPpOry
         MveA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986481; x=1797591281;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DMHQM0U8roMqdsZSK4GL/um9KyESEbTm3LikTox1kMA=;
        b=ey2hdMPB7+tIAQZ5JPQJdsqTDBHgpZfCNNvwOgM9WawLQmI4DHsmW9fi792PuICMLy
         fuUGuwdhK/ITdEy2Tb96bwBuT/kZ9pwPoeHT3WcD3eMSn6bAoj+nd+eKLVVYgRCKIOsA
         RytgTIuvIpnl4VoW1xFPDP8VhTrz4xp3isOglhiCNawCfCNtUVohbRw5SoqRqbd8YZOE
         68zPk8eb/KGqiRqu7UqELYC/u9RuT3CJYZ7D+MR9Yswfw7vuHz0QeB9/PfzzR4NVF4ZA
         FuMUthjpBgP6tV/iTvA1SMwjOfy+g088QOxPAjkmzq34+y/Em+oTMPoktro3M4/k+ke+
         hgjg==
X-Forwarded-Encrypted: i=1; AL+hErHv/J7QYUD9emsXgfRNI556HDAzEUf9Zicm17wuAUb5LsUPFOgeEi7lbqHc0GCNcsHHlcUAeyi33g/QWHE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGr6DkNfCY4dAkVkzB1MQiUonelYrI/95qQNK/gncM4S+6niUFE
	/vXznpL/VEgB/b+OetnWzQG68M3o5WfM8PSpyTwk5MCKynU68kEUBUomVQ2jP2/5WwwiDhRpedJ
	TLZajjlHl0lkkeMNHU2MF6zUB4bVF1dwBXZ81f9+/8Xr8/GzmLPUPE3TI6pFlT+uZxewZEieVjG
	62J92smBvhPDTxrtl2bOSLIG6foc4ehlS/mQ0bB8n3BQ==
X-Gm-Gg: AZFdTZdwcJ/B7hrfhsLoD0uc30FMkb8gJwabVsG1L3A21NbQOaF1F8SKITCzs0xyW6e
	W+Qv3VD5WfPRcQIhovICO18GjtvPTJOESQAXLV4GII41mCSg9VHAmrN7tpdFNrrZRxXeBaeBx4b
	AvjJSOnJai0hbZvhekK5KFo3pdUibYv2iap0ZfqV4z+41yyZ5QyldKjZXCLmuaqKbuKeZnQvz8f
	JgIylFH6xJZUggU46pKAeAcwYWv5mjptAldcoOUvhZSGNM8aDiYIMggXPrrnoDjkEd6EUzhsYpu
	4TkUzcrBcQ==
X-Received: by 2002:a05:6214:5bca:b0:921:8138:409f with SMTP id 6a1803df08f44-923e573c1a2mr28187736d6.29.1796986481327;
        Fri, 11 Dec 2026 02:54:41 -0800 (PST)
X-Received: by 2002:a05:6214:5bca:b0:921:8138:409f with SMTP id
 6a1803df08f44-923e573c1a2mr28187496d6.29.1796986480770; Fri, 11 Dec 2026
 02:54:40 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-qcom-bam-dmux-qmap-v1-0-abc2e80a03af@oss.qualcomm.com>
 <20261203-qcom-bam-dmux-qmap-v1-3-abc2e80a03af@oss.qualcomm.com>
 <CAFEp6-0y_p6uERq-RG0ivxijGyF3ROYs-R-PeRFh0Ry38ifLZA@mail.gmail.com> <8acb1731-4ab5-4a4d-a275-ba0099eb917c@oss.qualcomm.com>
In-Reply-To: <8acb1731-4ab5-4a4d-a275-ba0099eb917c@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:54:28 +0100
X-Gm-Features: Aa3M54qk00t5_oVTBiikIi_NbcesU6QbGiKOz643RPy7-CFIrcIea1s0dsoIPXI
Message-ID: <CAFEp6-0foqcPHsqqrpfsh8ZFSZNY7Scb8q_R_qd2sGfJjj9ycw@mail.gmail.com>
Subject: Re: [PATCH net-next 3/3] net: wwan: qcom_bam_dmux: enable QMAP if
 supported by the modem
To: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Stephan Gerhold <stephan@gerhold.net>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, linux-arm-msm@vger.kernel.org,
        dmaengine@vger.kernel.org, netdev@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX9mv4XHIR3Tqv
 b3K6earOf1auAlOK/WZaAYz7ymEkqfScfxUAnoJ6ZSWr5dozrrBUcvA0Y0IIFI82sbe4SBzAoab
 1Od+GQClQ85zhWNL0R44nEQI9MTYIYA=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1bd671 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=e5mUnYsNAAAA:8 a=EUspDBNiAAAA:8
 a=P8EOnnYCTJC1Y5i0SQcA:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-GUID: nrvErbZzkAzf6q-yMnAhgsTFCFul93YA
X-Proofpoint-ORIG-GUID: nrvErbZzkAzf6q-yMnAhgsTFCFul93YA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX65UoQ5Bzu67o
 t1qUuzKDkgEUtE86qjYeAoAZ41kzaP7ge2yM1sHKY5F7P5Zr3FIJbLL9J6Zis4Kjm5FQ/PGyeLw
 pbMA3A/CJFxjEOp01Oa/SDK3bbCUf/Crt6bSt+1AhCoCJdk+oAnhX++/+JqMewM0e9Syr+02pZX
 kf/AhvI4OeOvT9+9J+uqKvk5s9D3IIvYDofSEWNk1LzXrX04LG9WuF5wDtm0sOXinFn8i+ro8sa
 AO5pmRfu2g3SBwrpfu7or65YVfc6JQGBgeHUgABwWMiMMoKzcqVscx3BB9qKj3ARsMOPirHt9N2
 +MOSCKYk/OmiZn0/hbayuxFr8iVnW17kTOOn2KjUG7LTsX2W38OnMImk2ThCsJUeKlkEUJU4dok
 GQ7ELucpqhG+dqiY7qbmukefgUG0bn8UXKL4bOIbDFYCTBwsEqwDfDujP1D4Q6SFl7s/WKGtvTB
 OC8Q+RP7yoEj7gHfKzQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043

On Fri, Dec 11, 2026 at 11:36=E2=80=AFAM Vishnu Santhosh
<vishnu.santhosh@oss.qualcomm.com> wrote:
>
>
> On 04-12-2026 12:52 am, Loic Poulain wrote:
> > Hi Vishnu,
> >
> > On Thu, Dec 3, 2026 at 5:11=E2=80=AFPM Vishnu Santhosh
> > <vishnu.santhosh@oss.qualcomm.com> wrote:
> >> Newer modem firmware can use QMAP to carry several data connections ov=
er
> >> one BAM-DMUX channel, with the rmnet driver handling QMAP on top of th=
e
> >> BAM-DMUX network interfaces. The modem only enables QMAP on a channel =
if
> >> bit 1 is set in the signal byte of the OPEN command it receives. The
> >> driver always sends 0, so QMAP stays disabled.
> >>
> >> The modem sets the same bit in its own OPEN command if it supports QMA=
P.
> >> Remember the bit for each channel and set it in the OPEN command sent =
to
> >> the modem. The modem always opens a channel before its network interfa=
ce
> >> is created, so the bit is known by the time ndo_open() sends the OPEN
> >> command. Firmware that does not set the bit is not affected.
> > How the user side knows it has to use QMAP/RMNET vs using the
> > interface as raw IP.
>
> Checked with our ModemManager team on how this is handled in userspace:
> ModemManager selects between QMAP and Raw-IP based on the multiplex
> property in MMSimpleConnectProperties [1] (for example,
> mmcli -m any --simple-connect=3D"apn=3D<apn>,multiplex=3Drequired", or vi=
a the
> driver default in ModemManager).
>
> When multiplexing is enabled, ModemManager configures QMAP on the modem
> via QMI WDA / DPM and creates rmnet interfaces on top of wwanX;
> otherwise it uses wwanX directly as Raw-IP. Echoing the signal bit in
> the BAM-DMUX OPEN command is a prerequisite for the modem to use QMAP,
> but does not switch the channel away from Raw-IP on its own.

So, does this mean that a channel opened with BAM_DMUX_OPEN_QMAP can
send and receive both raw IP and QMAP payloads?
If so, please clarify this in the commit message and/or an inline comment.

Regards,
Loic


>
> [1] https://www.freedesktop.org/software/ModemManager/doc/latest/libmm-gl=
ib/MMSimpleConnectProperties.html
>
> Thanks,
> Vishnu
>
> >
> >> Co-developed-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
> >> Signed-off-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
> >> Signed-off-by: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
> >> ---
> >>   drivers/net/wwan/qcom_bam_dmux.c | 12 +++++++++++-
> >>   1 file changed, 11 insertions(+), 1 deletion(-)
> >>
> >> diff --git a/drivers/net/wwan/qcom_bam_dmux.c b/drivers/net/wwan/qcom_=
bam_dmux.c
> >> index a7d05b1b8b1230d1d54e9a7abcbc16a16681797e..9e82a30b16a68d786cd752=
3a8d6a8bb52dd9fe89 100644
> >> --- a/drivers/net/wwan/qcom_bam_dmux.c
> >> +++ b/drivers/net/wwan/qcom_bam_dmux.c
> >> @@ -32,6 +32,9 @@
> >>   #define BAM_DMUX_HDR_MAGIC             0x33fc
> >>   #define BAM_DMUX_LEN_FROM_DMA          0xffff
> >>
> >> +/* Signal bits in OPEN commands */
> >> +#define BAM_DMUX_OPEN_QMAP             BIT(1)
> > It would be good to make the name reflect the field this bit belongs to=
.
> > Perhaps BAM_DMUX_OPEN_SIG_QMAP
>
> Agreed on including SIG in the name. As Stephan pointed out on this
> patch, bit 1 of the signal field is the dynamic MTU bit
> (DYNAMIC_MTU_MASK downstream), which the modem requires in OPEN before
> using QMAP and 0xffff-length packets. I will rename the macro to
> BAM_DMUX_SIG_DYNAMIC_MTU in v2, so the name stays valid if full dynamic
> MTU support is added in the future. Does that look fine to you?
>
> Thanks,
> Vishnu
>
> >
> >> +
> >>   #define BAM_DMUX_AUTOSUSPEND_DELAY     1000
> >>   #define BAM_DMUX_REMOTE_TIMEOUT                msecs_to_jiffies(2000=
)
> >>
> >> @@ -90,6 +93,7 @@ struct bam_dmux {
> >>          struct work_struct tx_wakeup_work;
> >>
> >>          DECLARE_BITMAP(remote_channels, BAM_DMUX_NUM_CH);
> >> +       DECLARE_BITMAP(remote_qmap, BAM_DMUX_NUM_CH);
> >>          struct work_struct register_netdev_work;
> >>          struct net_device *netdevs[BAM_DMUX_NUM_CH];
> >>   };
> >> @@ -247,6 +251,8 @@ static int bam_dmux_send_cmd(struct bam_dmux_netde=
v *bndev, u8 cmd)
> >>          hdr->magic =3D BAM_DMUX_HDR_MAGIC;
> >>          hdr->cmd =3D cmd;
> >>          hdr->ch =3D bndev->ch;
> >> +       if (cmd =3D=3D BAM_DMUX_CMD_OPEN && test_bit(bndev->ch, dmux->=
remote_qmap))
> >> +               hdr->signal =3D BAM_DMUX_OPEN_QMAP;
> >>
> >>          skb_dma =3D bam_dmux_tx_queue(dmux, skb);
> >>          if (!skb_dma) {
> >> @@ -548,13 +554,17 @@ static void bam_dmux_cmd_open(struct bam_dmux *d=
mux, struct bam_dmux_hdr *hdr)
> >>   {
> >>          struct net_device *netdev =3D dmux->netdevs[hdr->ch];
> >>
> >> -       dev_dbg(dmux->dev, "open channel: %u\n", hdr->ch);
> >> +       dev_dbg(dmux->dev, "open channel: %u (signal %#x)\n", hdr->ch,
> >> +               hdr->signal);
> >>
> >>          if (__test_and_set_bit(hdr->ch, dmux->remote_channels)) {
> >>                  dev_warn(dmux->dev, "Channel already open: %u\n", hdr=
->ch);
> >>                  return;
> >>          }
> >>
> >> +       /* Use QMAP on our side of the channel only if the remote supp=
orts it */
> >> +       assign_bit(hdr->ch, dmux->remote_qmap, hdr->signal & BAM_DMUX_=
OPEN_QMAP);
> >> +
> >>          if (netdev) {
> >>                  netif_device_attach(netdev);
> >>          } else {
> >>
> >> --
> >> 2.34.1
> >>
