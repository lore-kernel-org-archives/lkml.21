Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895758;
	b=26xVV7zw5h3dsg27A62/oAhjCetCSxNS60HR/EwAklKTYleVdGfydH5TsI/R2tgqKiZ6
	 oAltUbBFMhbqGFFrMJ7qhnXxjx4x1XO9zHhE6fx+othjldVswG0etDYdjKXK7HNlKWgSb
	 E5IS8yO5BGNoYiTVa24MAZJsmkBxET485+03MJ5JWWhIU4dn7TxFHi4VETbDVY3JGpfQs
	 d1Kxz5EQ2sWyGT8RLsf75S2Sdkit0YJJo3+fMjVelrhd68e3LPclrYAvCCA9zhrJW1eVZ
	 qEB/yDK3DhxurHTXQhnDVT4WaK/fZBH5Bkwwh1F4anFPSwL7fDD0GcY4b6cRMvbeLpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895758;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+qHbirnKy5xDBU24rE6OOipzRjvbUL9VmL4ehOi0mtc=;
	b=EmpkT9jt37uo51BRR1X/fSzZsyUX38yHH4ZUy5JBMyrJPv8H9DwxBfm/t3e3ie8sbW5f
	 2yCH+G0N7A3os9ez5aJeic34RQPxLpIqm8QR/6+Kg1WVBvf5/YkSC+6i83qs1Ve+Czk45
	 F7jI0oyh760njJs7BQ7XVePW8oaEzizZ8shjPFou/c/Utn3eChhow5H1gVqALAHTFuas1
	 xibUFBAk6uOnjrwX7by7n7uRhdV1XuyzY+LIADVkEeKhvEsjduLfUYGvfgwdNGHCEk5hh
	 An2AyEG+RKWP4GJd+/04cY00HDerxkUBi2lw3nkpo9xvk5R+Y3fjsza2yzimREORcxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TD4N5iHB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BrNagShk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAAC6606A323
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:42:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAAC6606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TD4N5iHB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BrNagShk
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA9RdO03562454
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:42:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=+qHbirnKy5xDBU24rE6OOipz
	RjvbUL9VmL4ehOi0mtc=; b=TD4N5iHBESi8Uy3f4VCzfwaQT5Q6lFh73qotGjOM
	ussvQdhEjIlIPXI2GICq4sqm7ugNNiK7bAo4i/P9nyuxTX41vk1ATL4zHjf66Iow
	9hRYJi9PO4honfypHrA6oDSKkCokL9IBaeuV7crCCn+JXQdpVN66pr76rY5Y7nFP
	LoVDv/RaXFVmO1dswxDPAyT2Yd8rSybcKSzy07K4bG38nmHbi4x0U2f8TQXhW3z+
	sJqh9+wmQYIgiNmKNNg6L90IsOQzoCv/5PUsisMTEJnMLFSf/1rpD9RGM9MAejva
	GCR9Sxz+ubISg1nikODRsuDu0AaRP1kkbWs2XN88E81gGQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfdbptr5v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:42:36 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f5844e383so367985185a.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:42:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796895755; x=1797500555; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+qHbirnKy5xDBU24rE6OOipzRjvbUL9VmL4ehOi0mtc=;
        b=BrNagShkLOYz/jVOUGp3z0pl+aJAPaqQLNBdoQzgQ2hnF1t2FR6DKqPsLUUKj89WDM
         bQ1p+E4KI5A3e2lM+dBEnwekl4pj0HKUPEiTo2L7L6/nHCeSNk3ATKiMDZUPz/WM0Za/
         cLJnc9qWsdfcfO1OTUplJm0FEQ+jgQLBQHc6iINBCIUSNcjdGdouBTuoA5cRnotaEV0L
         whAPbHEAJ7izeshXceoRpH43P/dceuuSVE5thSSVIlzAZoB05KtjQzstDbr69AkE3ODo
         ylF1xmdbdx3Z6fnpUcix9m3FGe/UzcfIf8szb1b1EfTf3mmc0NY1I9+rP41KvSCESt4n
         aegw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796895755; x=1797500555;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+qHbirnKy5xDBU24rE6OOipzRjvbUL9VmL4ehOi0mtc=;
        b=eZWQsT1YHxk4Smlt3kH4EeU/EhOGW9sn7TquKHpQfurlDP7rjCN9YP06YJ1fuSim+o
         fuWzyERDcZZJXpJ3gxGbDCdG5IeRX7JIak+uRZUNdolVji351kOQ0gJOHxYcJfJ5qAic
         X9a6d+Z2TqlY5m4Qyd9DIukn5OW6wY+wxAgo2skLZDN8HUBnkBPgu0t0graejqFabm/B
         NZ35jcZ7t5eZAFm8IDQQ8WjQSuLXibRzVnFC2tmt4HjZJYVudlD1Ez2txyBrOaCvXoF0
         53Qdonw5zDyEamHKtCwWqUthhMB7qajtpFwUS+0JhU+oXwi4RFmyb6KwUbP8Kb3UcK2m
         1WAw==
X-Forwarded-Encrypted: i=1; AL+hErGQ7us6Q5x0a/qqOxoJQmvvrWLJCoUN8Z9YXHH8U0SHGkJW1nYAxj+/UqzgHyu0WO6G5CYTostKsnwU8lk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+RO25nZrYN3o+thxKUBe8R4neeIgmhZRO0zAm0zHnzKn82z9Zw
	feUGOEevrHGOrlqo6BYP1tEcLbQ30OTh2KltmzSsz4BzENfNM6Wky1002vcGUxcj5mEI1W1Dz5E
	w8l/1OY/PdeD3bH/OpuIVRUa3ghlR0RSlCNHBytVl580EposZ+EbuEp/fYx+oolrOGRA=
X-Gm-Gg: AZFdTZc0/azUssUyxW5bFMlthd4OhTxj09+3by+ioplS6REZD21oi73Bfymbj8y6ltp
	YP0rLu2T6deArcBhalhXQf4ZE9BRSrsv7ptUyt1hSKLrMqlXpwF+YObo/nl1/zuMZ6IVvqXVZM7
	89xI5lwKwfbg9WIH0wWsTZTkvusdU0398AeiS4m6BT7c2J3AV7gUO1XvyF41AdC4fwfOMYPd5+s
	DBb1KCsxc7IRWlFwufLIb2vA6Y5+9ppeKz6o1aUHN3ACGeD/jRkxO9qVceH2WRYOirTSgCRchIB
	YW+ZJFew3tvqRpsAkFP5Ef4G56US7cOk4M588xHlq1QGlmw7tT+UfEKRqPoC7nhOmb8E3Q7zsBc
	oRQRhDstGJ9bp1bofmCcait71+MIy2il2qG9V8Ga3i0M5BjJIA2Wrc3xnz11Kp2I=
X-Received: by 2002:a05:622a:4207:b0:55c:66f0:5bf0 with SMTP id d75a77b69052e-55e7da5f593mr78089031cf.39.1796895755131;
        Thu, 10 Dec 2026 01:42:35 -0800 (PST)
X-Received: by 2002:a05:622a:4207:b0:55c:66f0:5bf0 with SMTP id d75a77b69052e-55e7da5f593mr78088861cf.39.1796895754332;
        Thu, 10 Dec 2026 01:42:34 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4d6e31sm41962565e9.14.2026.12.10.01.42.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:42:33 -0800 (PST)
Date: Thu, 10 Dec 2026 10:42:32 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Alex Elder <elder@riscstar.com>
Cc: tglx@kernel.org, radu@rendec.net, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, p.zabel@pengutronix.de,
        mohd.anwar@oss.qualcomm.com, danielt@kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Daniel Thompson <daniel@riscstar.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: interrupt-controller: introduce
 toshiba,tc9564-msigen.yaml
Message-ID: <axp0CMM2LySyWsO_@lore-desk>
References: <20261209202354.2239914-1-elder@riscstar.com>
 <20261209202354.2239914-2-elder@riscstar.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="Q3OjxRQ7virXqZ+d"
Content-Disposition: inline
In-Reply-To: <20261209202354.2239914-2-elder@riscstar.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzOCBTYWx0ZWRfXxoDxmCoUNjYJ
 dI5KqCdBkyx6UO4veOMg/NBen/diaYtujMWBqMqLoR/FFjxpPN+26IBKzEQ7qfAbx3na3sGm/L6
 7nwSK788cfNkGOmISRKv26DOmLxUvMk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzOCBTYWx0ZWRfX/Z/y4ykh/YdZ
 OW7CR6XFTqyjHtucwStGuGHXjNDBsPUpFdPJQnfPkwZZG21CzXNU9KTQZ+eMt+UOy7A7EyS9xSu
 PgS+E+md0R6W8mwHLmFykJZLvOqZvVmWQmPQPYh0ga8QfwyYK1CepyQ8dWJaIPpPb28XV/cpruZ
 o2OhpKH8i0mPz5ZqP1BK8xS7IO/o1K/+7k9nOSgDrRzkkT6E3MuDRrr0fQ/YIC8hYznyE4TP5Py
 lGf4qZ9hgkT8bh4XZQLUCZDrzSdbAV5CmkOONnubCJnlYHrSeTQiQEplXA9x/Aa0paXMWr9jMKj
 T97ZJVJ9yp9kUlecV1tUqsiDTL0CLIOy9gPKyCgIkfupuzPaXmVh0WyclSOGv3aapvuL8InBqqN
 44YCLK3M+M8yp1hrOvClHPpNb0HjEvNvYViN8gxOTXHgsvcPJJMTRahHNkRX3I116no+VWyapRU
 oOW+0IZhZF5RIJjOlag==
X-Proofpoint-ORIG-GUID: v9GWWAa4-50_bNKbAXMjW5KwM1YO7UjM
X-Authority-Analysis: v=2.4 cv=ZYKIpcVA c=1 sm=1 tr=0 ts=6b1a740c cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=gEfo2CItAAAA:8
 a=ee_2aqc6AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=A20cEniohcL2LyGIub8A:9
 a=CjuIK1q_8ugA:10 a=nO58WG8w-XRYWEvZ5HoA:9 a=NFOGd7dJGGMPyQGDc5-O:22
 a=sptkURWiP4Gy88Gu7hUp:22 a=VOpmJXOdbJOWo2YY3GeN:22
X-Proofpoint-GUID: v9GWWAa4-50_bNKbAXMjW5KwM1YO7UjM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0
 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100038

--Q3OjxRQ7virXqZ+d
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Define the binding for the MSIGEN interrupt controller present in the
> Toshiba TC9564 SoC.
>=20
> Co-developed-by: Daniel Thompson <daniel@riscstar.com>
> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
> Signed-off-by: Alex Elder <elder@riscstar.com>

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

> ---
>  .../toshiba,tc9564-msigen.yaml                | 71 +++++++++++++++++++
>  MAINTAINERS                                   |  7 ++
>  2 files changed, 78 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/interrupt-controlle=
r/toshiba,tc9564-msigen.yaml
>=20
> diff --git a/Documentation/devicetree/bindings/interrupt-controller/toshi=
ba,tc9564-msigen.yaml b/Documentation/devicetree/bindings/interrupt-control=
ler/toshiba,tc9564-msigen.yaml
> new file mode 100644
> index 0000000000000..fa427a5b46709
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/interrupt-controller/toshiba,tc95=
64-msigen.yaml
> @@ -0,0 +1,71 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/interrupt-controller/toshiba,tc9564-m=
sigen.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Toshiba TC9564 MSIGEN Interrupt Controller
> +
> +maintainers:
> +  - Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> +  - Daniel Thompson < <danielt@kernel.org>
> +  - Alex Elder <elder@kernel.org>
> +
> +description: >
> +  The Toshiba TC9564 is an SoC accessed by a host system through the
> +  upstream PCIe port on the PCIe switch it implements.  The chip includes
> +  an embedded PCIe endpoint with two PCI functions that provide access
> +  to various peripherals within the SoC via their BARs.  The peripherals
> +  include an interrupt controller associated with each PCI function.
> +
> +  The TC9564 MSIGEN (MSI Generator) implements an interrupt controller
> +  with 23 hardware interrupt lines.  It aggregates these internal
> +  interrupt signals and delivers them as PCIe MSIs to the host.  Each
> +  PCIe function has an MSIGEN instance.
> +
> +  Each MSIGEN uses a gated clock and reset line.  These are provided
> +  by the clock and reset controllers internal to the TC9564.
> +
> +allOf:
> +  - $ref: /schemas/interrupt-controller.yaml#
> +
> +properties:
> +  compatible:
> +    const: toshiba,tc9564-msigen
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupt-controller: true
> +
> +  '#interrupt-cells':
> +    const: 1
> +
> +  clocks:
> +    maxItems: 1
> +    description: Gated clock from the TC9564 clock controller
> +
> +  resets:
> +    maxItems: 1
> +    description: Reset signal from the TC9564 reset controller
> +
> +required:
> +  - compatible
> +  - reg
> +  - interrupt-controller
> +  - '#interrupt-cells'
> +  - clocks
> +  - resets
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    interrupt-controller@f000 {
> +        compatible =3D "toshiba,tc9564-msigen";
> +        reg =3D <0xf000 0x100>;
> +        interrupt-controller;
> +        #interrupt-cells =3D <1>;
> +        clocks =3D <&tc9564_clock0 2>;
> +        resets =3D <&tc9564_clock0 0>;
> +    };
> diff --git a/MAINTAINERS b/MAINTAINERS
> index f6574caff6e43..9c0dc4d77bd46 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -28886,6 +28886,13 @@ F:	Documentation/devicetree/bindings/clock/toshi=
ba,tc9564-clock.yaml
>  F:	drivers/clk/clk-tc9564.c
>  F:	include/dt-bindings/clock/toshiba,tc9564.h
> =20
> +TOSHIBA TC9564 MSIGEN DRIVER
> +M:	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> +M:	Daniel Thompson <danielt@kernel.org>
> +M:	Alex Elder <elder@kernel.org>
> +S:	Maintained
> +F:	Documentation/devicetree/bindings/interrupt-controller/toshiba,tc9564=
-msigen.yaml
> +
>  TOSHIBA TC9564 PCI DRIVER
>  M:	Alex Elder <elder@kernel.org>
>  M:	Daniel Thompson <danielt@kernel.org>
> --=20
> 2.53.0
>=20

--Q3OjxRQ7virXqZ+d
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxp0CAAKCRA6cBh0uS2t
rJQ6AQDg+9l34AejbAdQS+CIwf6/QQisetHlQMXtQPUq3diCKAD+LgtwUNZBkq/s
LsSBgFykcC7MeoxB5nt05o3MRBftKgQ=
=mUqA
-----END PGP SIGNATURE-----

--Q3OjxRQ7virXqZ+d--
