Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797001716;
	b=lvpDoNS5NicfHTvaUMtW1aR6ccrnpJDdJA+P/ZlW/VaKx0K8+YPlkA1W7hBxBoQzhCnX
	 IRvhLS90mNVTVft1caYDuNCBP+eIOcuwA6KL5wgU+9NvlGqzbqhzwtrLzfqo1Gpd+3tnI
	 qqIB5sTunmQmKOexeH+ZjCeSgXc4ZVH0j8Tgl5Pzy+pSTOSoV74NvL87LqAKOCPm/Gf7r
	 wugZrU4r4X0FDehZKjMsf4SRurZFWpaeVeLK0nU3cfRmBU3de4TcP+ae01OGZBQF2y6EO
	 EfwMAH3dCKlb0a3me+lrioKdLZRiaIVawpfQbtpPvSIBTmUps1z1DMfvGg6/9rQiDkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001716;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=R1gnkHB9z40I/mMLSv2APDo3a6OkYWMqu8HtBs7f0AE=;
	b=Y4l+som4VsIZCyosSd+V7iXl2DkcaUKYBWeBBCAMSTKgKabLt6qfLrATamwXCyrW3FU1
	 r9EDWQ7BBYz11eG5P12d2xWCNsMnhmYTessxiWn4ftfjsvFAWD8DhDhNmZYMTpUZ7XQeV
	 mOGAQbRRye+4GzHh6l9oMQRQ4elQR+BEZ7cgMXoeCFnlen+aACjjaT9n3GhpRN6Mpjrpy
	 xmZ5n87hk+7iwHJRNF7+ccIoJXFuHSWgXHvVRiSmyDaNBPqmDXfPtUDO+6yGqEfCxF+rA
	 mhnuTxB9Dhh6otqTw6x1+mf/08KHhSjxC/OnnZ4PsHyVafs04HZtjCLE+OiCyJkesxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mZujek9o;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E7xnnBby;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 069A4606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:08:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 069A4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mZujek9o;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E7xnnBby
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvM6S026553
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:08:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	R1gnkHB9z40I/mMLSv2APDo3a6OkYWMqu8HtBs7f0AE=; b=mZujek9o+s5dyZuP
	7VeOpbNod64W6TdqLLd9hOZbe2l9TQpVeJzJRQfReAQ3i3T7BBuK7hZsfZoc/f+r
	NsnkG4SiO33+cvgbnMpy3mapRIGVOXlfUGUZwJEW8GNleiVSQLb7ZMGLAm0bBFzZ
	dR7EMVjeMbuHOKRXdEbPjsJaLZo8zn3Btuv51cU2mWvm6kN2gdJyO5psUvmRf/eS
	cp+Z0XT82T6gV7ocjJ9jsa+gFFsHgGdlwGfgudmcJi+UBQJuVRho2PhOdMnqBxUa
	wGyMI8/kOKWE5SOUoB06Ke7QONURMzmDUxy2i1Jvup0f7cdlH2XyAizhAg1tB3EF
	d0lccA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xbb0pm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:08:35 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-934963b2bc0so163869485a.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:08:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797001714; cv=none;
        d=google.com; s=arc-20260327;
        b=quog1GV6i8mp76qJ4Ss63Eq5CNm4fIGucY55lYAhQWFlvUPzYPHXLo9m56nLG5Lpvt
         ltQX4hdpOTZeWjQBEiPGP10alrssXx6l3RuJqd8MMxbI9EACTVOywhkngsYihjl5gd30
         96Qx34Eve08BwfppHr/qmCEniNY+60DVGs18OzDutEF7JTSNLf482Dl78c+pUleFoWPb
         4JR+uzaNjOgk7E9uWJuA83+ux8wlBGHQszJAbGhJX2he/tA603Tq1GV+J0lRW5P48vhC
         z0mQPypBZYmGG0aTkAF2hFm14Y9rrvtyAYUXHBliRtis/aAb+0YeLEkyYYrDOeHPw716
         iC5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=R1gnkHB9z40I/mMLSv2APDo3a6OkYWMqu8HtBs7f0AE=;
        fh=F6sQHBZm1hnugywuWdpbjcWS7Twyp/e0C9kwHSBez/I=;
        b=nKobRUtprDxCNEqVNQVW0Ugn7JoeuWWQ1mrd2ewtMBCK0ixulip9hMqIfE7LQV8YpF
         do3O1ZLBkJoaO4shTKmkUc/ykQLflMnCMzuDseYecB08Z6iZ29sDdwzMrXxz74yvLa5u
         iWGvksQSM+Ivhzc4lkko+2NwggHw2oJATSJVd8/BHnh29+NZyL7j1CGFPopUq+z2pFdE
         lPOk8bM5jkJYN296aWEG488SG7R7r8lT0C1EdVvczIj1FG3OoxL1drX8tw6bYX4CLa5w
         uqoqIQviF4HaH9Q/heag5EmqgHBPNMpE5+V3/ppZCC5or4lzJrYbnhm//aCSFRo9XBx3
         XMrA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797001714; x=1797606514; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R1gnkHB9z40I/mMLSv2APDo3a6OkYWMqu8HtBs7f0AE=;
        b=E7xnnBbyKC4UXBLUFH0kLkmIsGBnHVEFuQjAWHMtLlpV6YYbiScxebz9K1LM40+Wiz
         dEXMHDDzhTMOyQ4DYunIsCxW78XvFzC0eE/ccDplAOFhvhgM/x1jJ2Zh+7PfQLr9s4c+
         l5+Hpv8u2Hfzaytq2kVu96n5wsotBxjsPC6HZsfp2ZlG6/ZISyqq0RJX74wGEo4LRGOa
         i0Wub2CGcdUbSxdn3byjxBhxZLH16uRNwAqjmIfkkf408bzwfIM5lOt83u1Jsra/PxZu
         v4X8ZA0/1fGSzPhedwkkX3DFDwgGIgKcrHxMmb7EXHa2lxwaFaYI1QqXNTpE3HIWEQmO
         wD0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001714; x=1797606514;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R1gnkHB9z40I/mMLSv2APDo3a6OkYWMqu8HtBs7f0AE=;
        b=21KYbJPJ+g6KSsRHORk2wmK1bWCET0l0OShhi2HLDUV8oeYWiIfJLPvwXGVKj67rPm
         mdsl60UpObulKCvD15ec4NkuxQt+oAbpFkU2Ox4dblj0lmGfgL5il5g6KqxlgBh3nBXj
         B4vO6xyASdrgOgY4kAreanOHTm/ri630LToLtqhZJamQwTf8orp3i1gjGGTszi1eQXr1
         uYIPu1aSGQyqghKOJejVWntdcnWv3miBzZph7jc0N9iEgx9eaJV+d9S83Y5RopopGQ1O
         MZJNKT/yBE95keIjIDdmWUdP2tTqzbcnjfk/FOzAlnl60lbGd/MLu9GuyNAHTQL+gcmR
         CWLw==
X-Forwarded-Encrypted: i=1; AL+hErFnxxme0BioIebL0ojbbcN88Oiw7mcu6QL8nExy/bH18llYQdVGsMct9W4SV8ioxsAIYq7VdGuAGHQeF50=@vger.kernel.org
X-Gm-Message-State: APuU4Z8FcoQwj3Xeq6GldA5YR1f+oCpvFOAZW52RL+wQs+L1gUAztj0Q
	Tgjom3yWqtMbivga5l9OMwO0kYzR+J3RzzA4c6kirfMsnyTR46xwJYqgOk9V3LkLba2dRWkkUWN
	j/Eqj2eFmsPriZ/WG74YauUO8gYTxhY/+SqmpvJVV/e7x7/sLUYfBgC4oIN5D3TfdGhtKofBnZG
	fm62LknrCzXc8iSSzYL2lkuVjGN21qAptSBEO/E6UNOQ==
X-Gm-Gg: AZFdTZeYkyK+8nvG67wAE0FdT9chn+BApPJ/yHE4FMqjibdkMIJMIe5LVNeKDIGXwvM
	cjXEOOzAGcVZSqXqoOyhhtxFvf1/UfI6jtzsml3aby/EIzr4dgIKu/z3CUJ5xvYfNGRmu4DhSX2
	2f7Zp75UCucHZRijlvMuUrp1H3KwIacSK6TqjiXfztNEF5bCclB/bcM4DaCgksM6I1bgL+EDKVZ
	76AfiktIdOluQVvRT13bBuYiFaZ/3k3FrXyg0L14+tFb297Z8eDjWmvkM6bku1D0q2F+2Gjcv7Y
	TdmSYdqq9w==
X-Received: by 2002:a05:620a:410b:b0:93f:2e72:8389 with SMTP id af79cd13be357-94ae6db2673mr385945085a.54.1797001714053;
        Fri, 11 Dec 2026 07:08:34 -0800 (PST)
X-Received: by 2002:a05:620a:410b:b0:93f:2e72:8389 with SMTP id
 af79cd13be357-94ae6db2673mr385939385a.54.1797001713617; Fri, 11 Dec 2026
 07:08:33 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261105-ccu-v1-0-3accc4b901de@oss.qualcomm.com>
 <20261105-ccu-v1-2-3accc4b901de@oss.qualcomm.com> <ca83b1d4-1f2f-41eb-bbd1-32bff95e002a@oss.qualcomm.com>
In-Reply-To: <ca83b1d4-1f2f-41eb-bbd1-32bff95e002a@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:08:22 +0100
X-Gm-Features: Aa3M54pWGmVnqPG-2RwRo57zvGF2S2bzesy6olmHYkfJSfwSqJ70a5t7K7K0OuQ
Message-ID: <CAFEp6-0V2iickyOVUXeD0N49mP5dvaF2EmqdBVbZD8JBKB=D2A@mail.gmail.com>
Subject: Re: [PATCH RFC 2/3] dt-bindings: i2c: qcom-cci: Document Nord compatible
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>, Lee Jones <lee@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Foss <rfoss@kernel.org>,
        Andi Shyti <andi.shyti@kernel.org>, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
        vikram.sharma@oss.qualcomm.com, nihal.gupta@oss.qualcomm.com,
        vtumati@quicinc.com, bryan.odonoghue@linaro.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: flWyCxq0nD5_AfjqJXtTEp2ADjBQJi4V
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MCBTYWx0ZWRfX0OMMbw7IuWHW
 IY3E/RHNN4p/WeH/dCRTXH/lYRPkmvqGwEE3Mh07rLeWFUONIlAezPFSqoqb9eKYWaXZ6pHN0UC
 9CtTUzUQuXoR9lHSew9c+z8IhU0tZEazaeE50gaxO+2JKNYbNUBgB9y41hFSNoUzFzjzsmV/t86
 xYqoo2+Dj11cPYP8L26emjDbEVWJcuFHHfT8R7kMnUVQ5AZPaAOryzB/iGSiuKA1cjetOm1aSsx
 GXJQo4weLNiarPHcempZX0uKQNJUQ+kzMGfb+GLb2AKti4epWNiT+GbXHl3KLl3X03sB1bV/hG5
 Gotn0bNObmvgmB2Lzr/WUkTy1Wy6Z9PaltEfvBGBDPI+nabWFo2Db+HLbzUs6/QF5zye98AGD1b
 eehmZGemlK3JAl5Kw2lI6SUW0aUzMjXfQaJMCPVlC6DAF4vqMy4WGJ1FiVjk7EzcHSjw2fDlKCQ
 1wBlig9dGO4uMbje3Mg==
X-Proofpoint-GUID: flWyCxq0nD5_AfjqJXtTEp2ADjBQJi4V
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1c11f3 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8 a=OMsEkRIW3ffy7jh4DesA:9
 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MCBTYWx0ZWRfX8RvW+7vfTPdp
 DsEjoFAJh6W7zIjrLlwW3hUnsyPcC7h+2x/a3qGNTKKz+TQjik/6lPpqkQejilqYOg0lQQ0b6G7
 hCd+ueJuiPu/VgVDdCQFCsFKpKCi0qk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110060

On Fri, Dec 11, 2026 at 3:34=E2=80=AFPM Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 11/5/26 12:11 PM, Wenmeng Liu wrote:
> > Add the Nord CCI compatible. The CCI is based on the CCI v2 core, but
> > is wrapped by a CCU. After reset, the I2C ports are routed to the CCU
> > and the CCU output mux must select the CCI before any transfer can
> > take place.
>
> [...]
>
> > +  - if:
> > +      properties:
> > +        compatible:
> > +          contains:
> > +            const: qcom,nord-cci
> > +    then:
> > +      properties:
> > +        clocks:
> > +          items:
> > +            - description: Camera subsystem top AHB clock, needed by t=
he CCI
> > +                register interface and to access the CCU output mux
> > +            - description: CCI core clock
> > +            - description: AHB clock of the CCU wrapper the CCI sits i=
n
>
> It's sort of my fault for not paying more attention to this discussion
> earlier, but I wasn't aware that skipping CCU impacts bindings.
>
> I see there's 5 CCI hosts and a CCU next to it, all wrapped into
> the "CCU wrapper".
>
> Unfortunately, the CCU wrapper's SWI seems to be CCU_TOP, which starts
> AFTER all the CCIs' address ranges..
>
> Then, CCU and CCI are mutually exclusive, but in my reading of the
> doc there is a usecase (gpio control) that the legacy CCI is still
> useful for.. do we know if that is consumed anywhere in the real
> world?

As far as I understand, CCU is a QUP-like controller with additional
features for specific automotive use cases. It's not intended to be a
successor of CCI, but rather as a temporary solution until those
hardware features eventually make their way into CCI hw/design. There
is no plan for an upstream CCU driver, so CCI is what should be used
in mainline, it's a bit unfortunate though that this is not the
default config/routing.

Regards,
Loic
