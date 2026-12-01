Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796114197;
	b=HomY1pZiGOkxDGxBNMdld6JeB04+h/XoNfQBMa2sigZ5inMK4bxb2XjOyur7SKzwfLXm
	 jr5ZKoArcez+g9mL/JYk1j8GN2DyDzS0LfEb3EtJxLFy9k6Kor+YNaPOk+Ny8N+Fgcdnh
	 hMZYHjbF2xpsEESBL9DTiCNexRpguwfKdWipgNaR/fZVfhfySXqeHbrzOaS9eKuziRKyO
	 Q25jPK0KvHTnZiywvG93gv0uDZQei3LW6tqYy6T929tLSPRvrTJvRlE0GEoNYo1SP7bdm
	 M2HsbPRnZXMPtrtTVhpSvFvDtX3tpy38HTWyQ1WYfCX+8RXurNb0wfRC3Wqkq/nFvsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114197;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EbJbtdkE9HvCSHrE6hxBXNy7cXxXFZusxD5vDAq0zEQ=;
	b=L5PaVGxsuex9c5nvJzzoRIPFg2DOZl7Wi1d106PSNLd0egzioBsSeObOssUYnLGtIjw1
	 GO4RDoEBJLpfzQ/XLLvXhIcsNJGjT7r3jpc6SsWV/xi1hJ4EoWdYVMiS8Q+Ok83/egWEG
	 rciYwRrfvOrlxUXiLtlt0PpK6AVrJFqHtwX/njHhly14/tE5u2NkIrRZybqQVmlAorm0B
	 wc59WCYVe+L8rUyvwoGZA5J7jpxvlhQEKz5E1dW8EIqTmbYWaOvFKLd+12Dnorg6gLuDS
	 7bcGLG8RFtKb6ZNJ291ZfryMu+dvlt4rLrpV2mOjdVftPjHS4Etkx3NWGftLIkMb50A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JkLpUUv+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iWXAJMcQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B19A606A332
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:36:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B19A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JkLpUUv+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iWXAJMcQ
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B157hJu3936333
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 08:36:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EbJbtdkE9HvCSHrE6hxBXNy7cXxXFZusxD5vDAq0zEQ=; b=JkLpUUv+XzI7zVkt
	tF+av1CsD1nlkRV+SJmnxOXMTLgbdctveOK0HgQx/im32/0qbE6utiA++l6AGoOO
	VPrDO5kJU/vUSfztvK/v4zSFXYodXEEXI8dGYIGrd9MNV3WREKnUNpAj3jPLmJQS
	kYHx63PqU8mo8/dOlK5y0iGtdR2OtA6lA0iXmNxyNHIUdAaGvl9n4eiVCfID2s1v
	PzdeuJDC4z2ZVwP1XGoGrYiyDQJcw20p/AGH/yh/kDviOqtpb0EPpH0BTZkpMdUT
	9Jv1sfh+CBx4cTabIJhxfbrB/hlgT3Trpj/nXgT4ZH/8Jy/KZjCqBxRzo0gWSfnH
	CSPHDQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth0tbg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:36:36 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so7030843a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 00:36:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796114196; cv=none;
        d=google.com; s=arc-20260327;
        b=e8hPLfSUEwqwgki0KNZIqqWFj0d1wyFpJ+BbUS62MgU7JOt0TrKlYQYPlmETscsPEl
         X9dPs7RqQ62OePF9WLt/OoPSbgxx3eNcHUvdXvRVxfxnIsZMwJQGvzA6bWiafbk//KG9
         fiQRPJTMhDdgeDOLGl+wWZXTMopVGJ9FVgaXILfa3tf+uLcZmvKjSq4D2kA1dlJvPSZ/
         3GOq3wQcaTroIASfHnDD0+wqREJRHeFNOZW+ZtQeCsSQBGWegQcrNVBHzRttvCXMm5mE
         Ts4pO/sCMIlKIbobNLgw6ehuUsGiGk4jdpbRhMW0dZJkmWk9g6khDp7tXmh9gD4sX3RX
         07zw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EbJbtdkE9HvCSHrE6hxBXNy7cXxXFZusxD5vDAq0zEQ=;
        fh=6rlS2VtTDFqpj+Gx+UN7x5Qdq7bY32GNyrGfn/REBm4=;
        b=p4Pd3jUdJKZi2ZUisc939d48UbIe7ETsbDWxlME3bqk2/wxYshNz55Z9AqXMQOIn+5
         VuRZH4VPSjtx//nDOqVDtHS22m4ygLphcWi0IJvY7h/MIO8IOVItXJrX0hWE2VJizYas
         5XN7CHRMCKOSDTounOsS474eQOEA9l4Ed0PKk115HMFfV3/7+KQNUfgXvHEa4U2Vq5RG
         jZ8yZyMXYBDFPPf2JaQlsEgoQB6ZtzKehzJUz/L6CjqM/lA6C/FbJzfl9pSvYJOcXKpD
         Ll+uCNc8RJzYu69qmulcrpzq1MUY12fU6CKlbLkMkv9wVZy9uIrHDrtOZIjJRBuNmIUk
         4V9Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796114196; x=1796718996; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EbJbtdkE9HvCSHrE6hxBXNy7cXxXFZusxD5vDAq0zEQ=;
        b=iWXAJMcQ5HLyfrLnK1jYErTJc+CB59QTSDfTJcpgvgF+sRGUxb7POgztfRKmPMuNzp
         HcpHgKmVvSOXEe9IXDAL4Y9nigia0h7e+vk4IaWMkH0ZwDaR+cvZG6LO/CDr4q//vaL7
         0hgLZ5Z8+PnpXGP5jETaaYrTOfHvBT+7ZvgT0tWtz5jfB43l6TguqTekHIj9MMNJCDQV
         UVvRmj22lobRLDCV+xlZorKD3U3Yi2VvfFSzeO0fH9zXfdjPKXm1H2f7iP+Rk/hiPUtO
         0paIVBffp2yGkeb/812bK/v5Izfu5oXhYijtZsnhAhXcAidqeKD+SWrFmOT7jIuoGHZ7
         TVRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114196; x=1796718996;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EbJbtdkE9HvCSHrE6hxBXNy7cXxXFZusxD5vDAq0zEQ=;
        b=OyfAKYYhEOikTYWJHVrWjUMSKl4ms2Tizh9UEkT2h2ucaxn9ti9CHBzLwdOnLlELKe
         fGazIlrbMVEWcpK5ph1cRG3L+YVFmTPviP1L86k4L9PTGAj4ABevpPDrXOaODXZoJWuN
         RS5H4Pg46j+K2YMlMd07LFn3NFtDSLH9e99YlMSaPPcJpVep35bSvHyy/2wPdgCquIhR
         mcn7Yklv9OkoJGztR/XHiZJlkv8KOXEpRv7dpYBjrymOYd3CIdiE9Lfqpw9XQgO/1ekS
         uJ3z8l8oIFWHX4iqzal2isn9QgEDC0wxQ1UIUQlWtVWc6uFs63EY/vxIXs7TpY+rraIt
         9wqg==
X-Forwarded-Encrypted: i=1; AL+hErH90SnZ87oJY8o8cEsJzTYj6Myd9WD6I5c/SVFEsI3EqB5OVnQvERQhYCWUfPLqdYu7YYDCWSZi3+pO0l0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9binZhLoglhaLt9ue4Kqh1aYowvMPjlpXF9mpmEUXOqabC8w/Q
	lrgda0woOHSZWumbV8A8UmjhihWkNjXGm0cudKJeDoKav1LNwQxWgN3uim5eMdO5c5t/yuvKOyQ
	1o00b5GjA3edOxxzLust3Sous9tAuXjILOJ/7AGSzuimld/o1f1PxaDqaCPTEVVzdaWbncfb5Ti
	wXdHvtV7kOyZanpPZ4dpmTiKvL3LqZtHgEU0N9QnF/Xw==
X-Gm-Gg: AZFdTZe1BJjAgF0SPt/xk1gOkcKxvv0Y8/AuBf6DZqcluUO8pdCgfNgBKpZlR2ayHUZ
	E8VHhev+gdcvoYagqN/dlZkR5s9pu9Ux+K38GvKNmy86co3JvfRCeZg3HarVWZrtJKPPBCPECTO
	zL47r/HtPEvIi+ck2eSDt+p09Qafu0iT01Z4hYYCG1XkVeq8MnXzxYz9mG3g==
X-Received: by 2002:a17:90b:5287:b0:3b0:d35d:bb86 with SMTP id 98e67ed59e1d1-3b41c8fe261mr36257141a91.15.1796114195822;
        Tue, 01 Dec 2026 00:36:35 -0800 (PST)
X-Received: by 2002:a17:90b:5287:b0:3b0:d35d:bb86 with SMTP id
 98e67ed59e1d1-3b41c8fe261mr36257112a91.15.1796114195334; Tue, 01 Dec 2026
 00:36:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120-zx29usb-v1-0-b0433258e51b@gmail.com> <20261120-zx29usb-v1-3-b0433258e51b@gmail.com>
 <CAPx+jO_zuvcNnBWqUKJHJ246xEDb=FbN6FYKcrN+p6ERmjg2tQ@mail.gmail.com> <qBBdBMwWSaK2Eq9RGMmPfg@gmail.com>
In-Reply-To: <qBBdBMwWSaK2Eq9RGMmPfg@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 09:36:24 +0100
X-Gm-Features: Aa3M54qZCp23OmPo4t32xjWJdJKFa4uUaaXXh1cJPFf2BmV1k5GPCJlVqOBSdug
Message-ID: <CAPx+jO-TqJzaamp+d8mEyKKYKP3a_qyXimh=GTRzTPRyR9Ok6Q@mail.gmail.com>
Subject: Re: [PATCH 3/6] pmdomain: zte: Add a zx297520v3 power domain driver
To: =?UTF-8?Q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>, Lee Jones <lee@kernel.org>,
        Ulf Hansson <ulfh@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>,
        Navid Ghahremani <ghahramani.navid@gmail.com>,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, mfd@lists.linux.dev,
        linux-pm@vger.kernel.org, linux-phy@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: oS9uZkGWH6eMr6MrBQlencaOZagIIJWN
X-Proofpoint-GUID: oS9uZkGWH6eMr6MrBQlencaOZagIIJWN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfX0Wsz3CcbHvu4
 dU+t6Dpy4xDyPboyksM+VIMYWX1EMtX9TgjkBoshEYAjNGf3NSRBfyGFdGatl2ZJvVD5NgQbazE
 iL5mCkwWHEqakCpyzdUpnbbjMCuf3ZM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfX4zHfOBPbKRXN
 NVtXgE1ztYlGJXaSAnN3rY/xCK+z7ofVBQ1t5IbRUdIMC2os5iP23YvaO2PPyeyh99ApgJDdpYP
 8r2EfbnOFS4trFiD5/Ja0qjflaFlBs648g+Jupivf3I/pq5U0DrFL6ui9erm5AENkfRj0zqnaB3
 uNUCSgTStKcx+FNwaNdyOSlBywRle00poUOhl9f/2VsPN6IlSu7y3jSb2uXrH710KJuywn4afj8
 jZqg3csgxMNi13S9n6g+lR/rc/19cC0iW43keLGTPw/+y6NAps5JZIRmpDp9qmM8qhF4l3VWBxK
 9OzV+JmK31pwpQnAAaik1lao6QX8qo8364PIn8DdCHhFLzqfjE6ECpeVONPRtZKwzDS1p7Ei7Xq
 6pQg5/h5M9kr8dLtPbvgy2nxvRxwWAml+iv6nTk4UirGS7KtaePP4yLVpEK4NVnJczbhGPm6xrC
 70mz+WppM4w+qtMxeeg==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0e8714 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=BqzBqfVobp0Nmh0kSMIA:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010034

On Thu, Nov 26, 2026 at 7:09=E2=80=AFPM Stefan D=C3=B6singer
<stefandoesinger@gmail.com> wrote:
>
> Hi Ulf,
>
> Thanks for the review!
>
> Am Donnerstag, 26. November 2026, 15:26:20 Ostafrikanische Zeit schrieb U=
lf
> Hansson:
> > This doesn't belong in this particular driver, but rather in the genpd
> > core. In fact, we have a proposed patch [1] that is being discussed;
> > but the bigger question is if we need genpd provider drivers to be
> > removable at all.
> >
> > What is your use case for this?
>
> It's extrapolated from the clock system maintainer's request to keep clk
> drivers buildable as modules. The pmdomain is even less critical than clk=
 and
> can easily be unloaded and reloaded, even though I don't see much practic=
al
> application.
>
> I see the following options, in order of preference:
>
> 1) Simply remove the device_link_add() call from the driver and add a lin=
e to
> the patch description that this is deliberate to maybe shut up Sashiko.
>

I suggest to start with that and consider a fix/improvement on top.

> 2) Set .suppress_bind_attrs =3D true and make the option bool.
>
> Note that the MFD parent is tristate and unbindable, but that should be o=
k as
> the pmdomain consumers target its own node.
>
> .suppress_bind_attrs =3D true combined with tristate isn't going to help.=
 Unlike
> the phy subsystem, pmdomain doesn't hold a reference to the driver, so yo=
u can
> rmmod the pmdomain driver while there are active consumers.

Yeah, we need to manage module_init/exit as well, to prevent the
module from being unloaded.

On the other hand, if there really is a use case for this, perhaps we
should accept the patch that is for discussion [1]. If you think it
makes sense, please reply to that patch.

Kind regards
Uffe

[1]
https://lore.kernel.org/all/20261112-01-pm-device-link-v1-1-8932e0862378@ke=
rnel.org/
