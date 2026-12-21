Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797842070;
	b=FllKEW3hiwUJKuuNaHiIzqzsMDZ3OXxQT7VlFs4xuZIHHysDG0v61JI5q5GKITxLpydV
	 72y85xC8hrFfiE1OjiUL8k0cyb/5E1YD96VAH+JSbfn/vo0rWClaHL+5Cq/dm2GsDuDmS
	 ngoh1CdF20nR2URCnQ6/WbQxrXkgJD36cruc8cSh3BZ3zfinh+4UONkas6MYPxK0aj+HD
	 iYNHopUPriloIcM6ovhO9yrSjXYCUl5rwfwDfkEmTQaJ6gTKAw0Kt+dVAdAZUYDdhBKZg
	 lH32oqV/hZFzcPWL81VWiMARTKlOwfr5VXbskXQimojKviDAZbKA/p9dZWmlTxgxyiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842070;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fTl+kQ8hslcblOvni7pT9DnxOQY3KsW9CovyePzPWHE=;
	b=n3o7KXkaAgxrxwFcqvQ9TgSdDaRZ2hElExjCw65rK4O2ao0bQAT1OkHTpGKLkE2Oe2xn
	 9v5EijOxPu6m8I90qpHxsyp0ztp+bpNU7Fal1jO1wDBthjabh6/aSXJ+zNSqyUhgemLNF
	 wquNtIf7nru/yF2CIoEMGJZTb9FBNHA8p1GHa9EiUuuFMnaI8aNQQsoJAFzlM4M9o0hRc
	 Jd4U8QRZlbMc0YXjZ6H9sswnnTavK8l9ax4eSGYdH8M957RE1BkaEzbVWikJMksJOjJwS
	 4+DH2tiGSECBL3+8gweTRvgGMqS2blmecTPSbsRKZ2lKCLmHUdbavSHKVFRxQ6H9XKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mn+FcWZp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T6hE13X6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3F63606A33D
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:34:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3F63606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mn+FcWZp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T6hE13X6
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pYn92421519
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:34:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fTl+kQ8hslcblOvni7pT9DnxOQY3KsW9CovyePzPWHE=; b=mn+FcWZpKGG89Wne
	rLXfPRM+FiQDRlH/oQOdsi725kZ6c9UPv2neMDuZCqMfwiQ21IcwSxYKZQ8NiLi8
	av5BBlwZkXiVwOguX/uQh9yBpNGiN31yQiNklmDVCG8jBP3cSwwBhZVMfh1CJZYt
	G20xt6k7Ec6fx58q1s8CtY6olgKzGYOjiYXByF2DZD7lRPsQHQ/qlIeKZwRWVEpM
	M/14kKtPpo7cuhHJxTInNo67yaWYL7/6irh1NhzhaNp+ItBKBRr4COj4UDKWBrBI
	k1lrI6tUtrLNq9sI3rw+wip9yFIcVyseQaKDouXKaeCPcCiVXGxT6Ryfy9X0a8AJ
	gBlyDA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jrcqm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:34:27 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9531089004bso249903785a.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 00:34:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797842066; cv=none;
        d=google.com; s=arc-20260327;
        b=ZmK/ocl8j6zBEygU1A0UtnPTSgmrR+rRjU2X/vyemdSd+6hh7QW5p2Q/NKpftqq+P6
         WMJsMnoNcEoKRSHWBOh9NbI6GxwqjTujp4hj44Jv52wjEgAnbrL4C4/CwZnuw2WAnKXy
         8tD9XIagjyuaWm9QxAACe1xtEmislz5f1ITvRHSzCm6nOjP4TOKzIxkimBfkVVK/Mmdh
         Hz6C+qv6w+G4ba0t5avpGN70I0GT0hmZYJ2lg/uxl2TlofyC8FdNv1BszlAbq6ksiJMw
         j+puVDN2pE5cOHmSITXDqg2D6zog3x22nSNa/eflT90mx652KuSAo9PdtduWrgB6F+Cx
         lumg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fTl+kQ8hslcblOvni7pT9DnxOQY3KsW9CovyePzPWHE=;
        fh=A+OOr251P8vJg+AunegBoxOhftTwnw0/wvZBS6YwTpY=;
        b=DLgB6rwHFXxP/hF28yX4t+gWR2IqUZnM7abol49dWTxqd7n9VEicWnKKOUI7dK8SwC
         k2e24tXxjk+H78WdeSwFyEQdiSBMmND9eSzSVGP7+dmEz3WsnNXQ7k/23Jw46KJnIkSE
         34jx7DIVeShjAAbcdDw3o+PBTjwrdBXxt709QGrgDnZWblwkF7VmlTILJTu/YTId+BOw
         vTB3IuAzcAroXNhTPPjrXaaZFgokrXySVUdqj6bY/Gt3lRMK0Yq26IzO6ok9xSafWEfK
         pxpGgxf2exNe2MIQdp/q57JfGMca5UnEKAeJuKC0Nxx7/fnb9efbnwmTBc+866GLSpP8
         n8Kw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797842066; x=1798446866; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fTl+kQ8hslcblOvni7pT9DnxOQY3KsW9CovyePzPWHE=;
        b=T6hE13X6DfrIPJJ4yra4ROhG6T0Sds6MxWtY3lEc0roo/ZDtysyycYWlIksVB9s5es
         kMpfElvb3oIgEIz5NVApR/oEv5K91peLp4c+ZPjEIzboujJYtwQPKT4QK/bPneAbSOUV
         ZgMNyF8D1IcyUlBhq8cGoI9BrkNE5I+X2hLn5l9gIBHV/T/ZfAMtRxJF6U5y6SaTOK1v
         6zw0IbHJEOL8Jgz/CdDQS/ZV93Vv03jRtbJ+tpvPwyJceBqkbq9LSHaummbSuGqeg1Qk
         sOYqZic7X4mui/5T27vAITPlOnXZcHz7v/ejBPI0reNxJpNm1V1hZUtNTS+Trn7TbiOG
         tNEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797842066; x=1798446866;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fTl+kQ8hslcblOvni7pT9DnxOQY3KsW9CovyePzPWHE=;
        b=SSa7/AHR8DzPHPo0OlYqoionqEp9Aa561Z76U0VyIJyKcLI2lB84pxlmHpLnKHhzSg
         m2SJy6dnMOpxKmZkGFQTvAO818KugpD2FKuVVbeq4aLngFWyXB2innU44DGCPXULoR24
         cSfX4DGqRjAcOCxRKuz20n9vFmVeQIa2SshCTYgBtkxkgBuriylRdODaO34UiU3aB6Bv
         0zJpScvWnK8uDpmiqmiEOgCwoPwx6G4JODDXAAI0AFdbr8xvtIKX+i3YqgtTTknJHXML
         D68GlzRtWKPGaXGU5l9AEaHhkLt3/s4brUBVNsUN5bjiR/T90Yku+NWlqpSc6JZBAAqj
         kcwA==
X-Forwarded-Encrypted: i=1; AL+hErGx2rBOEX4Ex1buJIEqemHlFOLnqn86dOAFPnE9Gg+B1AzR3vz/aIsLFgPW2THo65Ow0bUSqJiw8NY92xI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQaSWcQG/DyOgaD/hoInQhQgUH3ec3y6Ocp1rATS/L45HoYGzI
	uGy62hjtzxGStaRu4InURO01/lrJ6WBAiEFhyfpsf7dtoCuXygy8/BdGlLBTbt4+Tj/SzsRJwvd
	iSABcGkRY9nP0Vh7Oo5ltgGQvtiH/7ILhi8RPyeS+y2DfXVW7Os0FgC5OB9S7rG85XaLJdlqRcA
	IJBYtkYzu/WcukXaMRcFzr16+py2KD/5+Vk7QAVAbbkA==
X-Gm-Gg: AZFdTZe5fGkH6aAzFOKNh3yhqW12kjzffNJ2Jrn5pB8i3l2iit7GMMjDYd32PcS/oPc
	bLDRtZz9P6rvCR43V+yIxq/ysnj5p9+eSQXvv7khfgs9niT+hP+5KPZWox5uBaanapL4bpBjCIe
	ZQx3eiryOTrHTKJq748Ht3EbHBqETtYD0R0ZWswIjVBIDAa3ZIihpJS0SzcqCnSWdIQwA1eHKtZ
	jbGdJxUkunh6kqMnrgZ9TcVYWho04qaaqwBXY+O3mv4+BeClU8jbLsGmuraOf61NUmQWukNU//L
	5EkJmEjrmQ+nqCdvUrdauv2gBguDRnupSyuNxPo=
X-Received: by 2002:a05:620a:2989:b0:94a:9a16:e3e6 with SMTP id af79cd13be357-951def4f788mr1188935185a.26.1797842066378;
        Mon, 21 Dec 2026 00:34:26 -0800 (PST)
X-Received: by 2002:a05:620a:2989:b0:94a:9a16:e3e6 with SMTP id
 af79cd13be357-951def4f788mr1188931985a.26.1797842065909; Mon, 21 Dec 2026
 00:34:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-t9xx_driver_v1-v15-0-14d1ca382e75@compal.com>
 <20261209-t9xx_driver_v1-v15-5-14d1ca382e75@compal.com> <CAFEp6-0n2EZFjyZEqiZgXGNARJYdyNHKto0-y5aPRDPFsawG7A@mail.gmail.com>
 <4e54025ee70546f39babd5004ef03f1c@compal.com> <3c149736a33c4167a79f7075c0fdbac1@compal.com>
In-Reply-To: <3c149736a33c4167a79f7075c0fdbac1@compal.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 09:34:14 +0100
X-Gm-Features: Aa3M54rIL9AD0hHV-gAv5hg4-D-DSBgBPk92kY-eeR4Hq-eMvCiHq1lY71rzobE
Message-ID: <CAFEp6-2Qwc6VNKjCSDTVG6u4d3Fr6OWaC-w1VNgjiXNWgcrNsw@mail.gmail.com>
Subject: Re: [PATCH net-next v15 5/6] net: wwan: t9xx: Add FSM thread
To: "Wu. JackBB (GSM)" <JackBB_Wu@compal.com>
Cc: Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Wen-Zhi Huang <wen-zhi.huang@mediatek.com>,
        Shi-Wei Yeh <shi-wei.yeh@mediatek.com>,
        Minano Tseng <Minano.tseng@mediatek.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        "Yu. Robert (GSM)" <robert_yu@compal.com>,
        "Chang. Jeff (GSM)" <Jeff_Chang@compal.com>,
        Eric Dumazet <edumazet@kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
        "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
        "linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>,
        "linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: 1T_gdx8H5ZOKrV95bpvQ1rxSHm7I0Mo0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyMyBTYWx0ZWRfXwlGMy8KNRcqL
 B0FBHYsxYnXFSkv2kvplzo6WLZ18pUGHvI6oI9RiA8RqRtSvvRFzYb1LcPKN8eyp1fz0SfnKcE3
 tNwANyE2p2Gh8HEgrU9DGdKH9rPbFME=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b28e493 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=3D83DlupAAAA:8 a=ki05GnRKlmFDKk88b7kA:9
 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22 a=LLo2LcjZcqwTTUQ_I4Ao:22
X-Proofpoint-ORIG-GUID: 1T_gdx8H5ZOKrV95bpvQ1rxSHm7I0Mo0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyMyBTYWx0ZWRfX58WN4riWMeMU
 dFro4kdX0daGcoRVNiFyBrp2z8QAuhuwWkIpVR6B/Abrquan7ZuZezPBiGkDtcaHskmn58kpA9W
 Pc09D8/RUsC67KQIjnMXsc+mW6+Eshu3kX+qh35QawoM5c9wHQ3jh671YgqAlKhls8jB5tCYL1F
 g2ZmEqczpgTTz3nDgKOd4j0Ze6b23hJyiwjE/5cdyKrp7MpN5krXvxSpQmWKsrqt3hV7xn76ssI
 08jM9JtUQU4icD/0XvKlsOiSAx8QHmBUrvGtEPPPzYw/iR49zvQvmlD/V8y8RD0ic+peFbw9nLP
 CNw0ptEccQ1K3BoyT77/ZPj3VxIB/g80dMqMB96VsLJjgtp82BHB20m0/Xbpm3zNKETFJMny+C/
 sCK1HJO+Tm1YDIDArnjYhIs8or0nfIx0MosjAZt05FYUZZYMhWyI2loYal1dj44xmDCkZIrNDIS
 fJA8J+dLc+7PCwqq2zA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210023

On Mon, Dec 21, 2026 at 8:06=E2=80=AFAM Wu. JackBB (GSM) <JackBB_Wu@compal.=
com> wrote:
>
> On Sat, Dec 19, 2026 at 9:25 AM Wu. JackBB (GSM) <JackBB_Wu@compal.com> w=
rote:
> > I assume I should address this in V16 by moving all the information
> > intended for Sashiko into that section and keeping the commit message
> > concise. Is that correct?
>
> Hi Loic,
>
> To make this concrete, here is the shortened commit message for v16:
>
>   net: wwan: t9xx: Add FSM thread
>
>   The FSM (Finite-state Machine) thread synchronizes the actions of the
>   other modules. Events from the device or the OS are appended to an
>   event queue and handled one at a time; after each state transition the
>   FSM notifies the modules that registered for it. The states are OFF,
>   ON, BOOTUP and READY.
>
>   The FSM also runs the HS1/HS2/HS3 runtime feature handshake: when the
>   device reports that it is ready, the host opens the control port, sends
>   HS1 with the features it supports, parses the HS2 reply and confirms
>   with HS3. MD and SAP each run this sequence, and the FSM enters READY
>   once both are done (MD alone on an MD-only device).
>
>   The other modules follow the state transitions:
>    - the transport layer is initialized on ON;
>    - CLDMA is brought up on BOOTUP, which allocates its DMA pools and
>      workqueue and registers its MSI-X interrupt, and torn down on OFF;
>    - the port manager enables the control port of the side that is
>      handshaking on BOOTUP and disables every port on OFF.
>
>   Registering the CLDMA interrupt is what makes the TX and RX completion
>   paths of the earlier patches run, so this patch also adds the interrupt
>   handler, the recovery from a queue error and the quiesce step that
>   teardown needs before the queues are freed.
>
>   A modem that resets by itself while the driver is bound is not handled
>   by this series: the device has to be rebound.

This looks much more understandable and readable like this.

> The removed details are covered by code comments or move below the
> "---" line. If this is OK, I will do the same for the other patches.

Yes, that's fine.


Regards,
Loic
