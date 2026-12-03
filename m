Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796297217;
	b=5ntwZJtJA3lAOVfmBo71g4rCHWUEHGxi4wI+rro/lWJ7sqbfFwPR5bXmpTQTzs+Sp6kp
	 pLCjeju0QHt52Hp8fEFzyJ6fc2mFjCl2UcDnK7rbEDqZh9LLt9heArebrT58LuchgGkjP
	 2rvuWiLqfOppwPhAuWJ2yurQPVyjg+dRthDedeNyL+3QSyfeiHv+Y96P8tI5JHEyaIhvb
	 6sZ/Wmn2zciO1em86bLkYamd9JAfpxq74tQGlmM29NiBS79EbSVYg+vgJBry2EGf7LuxH
	 2l24S2npkFAH4SLzblf5+Opat7rfJXSRrC67lTiWnrnuKvAodxiVKbM1sJjmUBjLG4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297217;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=phKBnLwihzZ06rSEPc2uHkejijKQr8QZnZhPqKDfGfc=;
	b=PKYNxeL7CmqOONFL2wc666WbhZqxGV0ScxAgfisqSbPfbS45iqBetpML9WDYa2yTQ0Vl
	 BOde2SO7trTu6eDlrN8eRTpSqbA4bZdwjEJzEvgEcvQP6+56FrTKwciTE18443gz+U/oV
	 hPGaXhRwDhYkrxNpJTunGNqO32jSFE8f8pYGdL3RlZFaKjMfCWo+SsCg66drt9wNiPOM2
	 ick9J3+LUsUoJi7bmT/eQu+QtjfwcaDxbbz5p0o5UvATF1pyWV0r1vKqXA8xP/kzMr2IQ
	 rJ2/lXDmwSlr09DvVa+ZLfhQv56G/qL6WBtx3dyNVZxjddwCNEmBOxjK80C2apDN87Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UOmww9tI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Dn/eZwUR";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4503606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 11:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4503606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UOmww9tI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dn/eZwUR
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGRXh3073050
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 11:26:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	phKBnLwihzZ06rSEPc2uHkejijKQr8QZnZhPqKDfGfc=; b=UOmww9tIDVItK+kn
	ZtelSM+reJqXBnxyF0UELA6CvkNGjW2dPqJ8CKlkOtd/v15nNXq/m8o1VIdvL+jN
	aK/lO1EETvElSWclxevaZ0MjECgs3FTqSVnP6kBGRv3rjy5LHHi+WP7Is8MNW6Af
	OpwIxq6mdTfXvNA1EgTMIowAt1IqDFZKIAZhWgmyxPWFkyGxYpfIKmttZRDrCUgL
	GNsFdJ1eenuq4EIbz5YPBtd6BgCJop3BK7kQn754WVSjecIThGHI4lkza5nJGcgV
	6qJTXu3NpQFMc0Ojj5jKND1h9Sol8+1H3g4+3aVxFwyzBDlYfjeeaHJLDGSitAWH
	aJXKEw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g416yf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:26:55 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-944138ed63fso1610225785a.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 03:26:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796297215; cv=none;
        d=google.com; s=arc-20260327;
        b=AbJVbhpIAofxM9PfOID3X5oAZXZRQb070z/+ec9y9LheqPRD8W+ggKvOpaagkJEeIU
         skf8xtnT3hvhRnP10GzNarDJaMUj27ZZtFtZGdiGbTqV3wW/DicvhFS91TrgWKNct1f1
         Ej3o5w5nWKwWJ04x1ciE8qC/ZD3nxOPvDnRtg2SPpG+wDLOWcovqAG5TmiEw4QYkhYTQ
         +drJ5VWbFwK25I/c8z3EVWHkQK1ILWMKuXFUt/aocTgoaXmrR5r6EMVE4d1AMFKmZ7mP
         DlJMDdcCIpPmDDqA4DkynkvEp+V2doqX/sVJ1CyqJgX4cj0EQ8UrPS+6NeGjbgdIkaPH
         7f4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=phKBnLwihzZ06rSEPc2uHkejijKQr8QZnZhPqKDfGfc=;
        fh=5pUg+KurAb7b67uLO7XCXoRZShuX0wjaDJhhmwm36Nk=;
        b=Fu163ocffYvF+pC3hPAy+PJ9LGevR3ny16C+4Qb7HedQIf5eopFLt+OMyUMPxWhYX9
         TJdco/UX4jwEf+/ths/M5XNo92f01YtaZLtCuVGsw+QxDyqwZ7y9HKkYppsDgdF8KZ2g
         wBCh+XASNmW9p7P0FW4fS31EFdHVG4G39ClA/mt87MnTFCllQMzTuihcOfb/rS5mkcEX
         MsRyVHbWGxqfFLPNQeqq76sCRTaQleK1vsCotqz7c7l+hqlib56QPrwE9jjTZUEA47uX
         OqiKY2Rs9gGhOe/wXYESu09/V8uKgXdZd/StiMvSyPc8ys+Ze6JNjYiXlU5T5lr9fl2P
         LjLg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796297215; x=1796902015; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=phKBnLwihzZ06rSEPc2uHkejijKQr8QZnZhPqKDfGfc=;
        b=Dn/eZwURoexRr306+Bj/LwnW5kMIJgNIhhZlOGB9p4WBi9PS84Eyk7LohB7iIZCeP/
         lWBUwf2bfZoRGLRkl2AAsda345GO8ZkdqL5iEbjmQeBUOgmdtgxyh+bIfGf47ABl1wzB
         VQA8039MVGPZt+coHbXz3LXkOlh81lW67hNzREja3NPmBLOHpu+wW5sVoJV0cY5Y1WKI
         ltp76RgP3S7bkce/2nydFVc3TIFJe94Bpgsfwng0aDePd0daoh3giAPa93UF5EhLLEnE
         KYvzbMThgQ11wLjiWPYF6lz8ldhdGHroLc/RXVlRcTRi+itkTOsfT9+mQ3nGB/K+glLj
         M/lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796297215; x=1796902015;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=phKBnLwihzZ06rSEPc2uHkejijKQr8QZnZhPqKDfGfc=;
        b=CL78KCOk3DKT2dI9ijTc/SgVCrJEtlQEZV4nN7chCcKgGA9O4aqqh+VYkZjxwAWrfk
         192GJgfA4BQGcnmwdyGRfebdpT5vvvl+/vYKskJzS9Kc8zjoQ6sDmxF9mF2loJHOkxdu
         wB8PMQgQGSqfkvZSuFvotPy6lHeZruNFNIfNsKTyL9s9Eg3D80asnlRSHBlv2P9IuEal
         5kW77d8j8+J+zswlYgdhlDkzipJVpgxQ/M4gF7zAZaBt/dbPpXlSinivK+VApZdDfxi/
         LnGgrsvZRtRQv42VIaTwbjj9xYxe/4+/H0dhn+M4V0GbJDy6SAG6zx9idrk9rHzfjIFD
         fOSg==
X-Forwarded-Encrypted: i=1; AL+hErGB3QBrhH+gdytK4PuSanYnLbWP1LtQOV/+5dVrwbLMTeVCwDXCQ5A0QaPUdX9zJu0wAiN2B0BR5gN2VhQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/4tm5kiNQo564n/ODhTreWB6qdqqOnq3TsV9sBQo4PAee/PimH
	/DC/4yPajDSwy1wpWIlu1HSu3hNtzbZ9yRZJ9QykQizpps1NLgPM+9FvjbJCEbZNqIZnosjSMzY
	7jcVDcI4CgrkyoS9OiCrgu8gpPLuI8qOiVf+I2ufNZ23yqICxmgP0Rjn+VbG+o4koqlZU17tgjs
	9ofRxbF5Emi1C6QoH7zAz4MNK399lyCSkKoHUez2Nxy6auKAd7GaQJ6qsPwg==
X-Gm-Gg: AZFdTZeQAFdL6TSDGYzhvlLI12iiRUNRzLwq3NiunkHK4slo7ou2k+V1MpIISRRKxyU
	NDyk9f07RVFZwJiUONYINbQrpbDMEX+Lc+5g+Vtd1yav/bOm3UfAZWSfeOZVFGPfJbHvkUMt05x
	xNx9GqIaPIL4+KVIMyhCIYM37KFsq278itRoPcsY4xuWn0gVe9DcGzSiNFfamGbNCimygozUGjz
	EARlgUfLhvAqZnDXqyCZDBQeJ0j0dZyI3gEgdCGEjlES2kBNH1K9R/241tXyLNv2EUXESuMGC4=
X-Received: by 2002:a05:620a:1a0e:b0:93f:5754:4eb6 with SMTP id af79cd13be357-949bab0dc04mr8077485585a.49.1796297214632;
        Thu, 03 Dec 2026 03:26:54 -0800 (PST)
X-Received: by 2002:a05:620a:1a0e:b0:93f:5754:4eb6 with SMTP id
 af79cd13be357-949bab0dc04mr8077482185a.49.1796297214023; Thu, 03 Dec 2026
 03:26:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-nvmem-byte-mask-for-split-macaddr-v4-0-039f1b0afeca@oss.qualcomm.com>
 <7c3d76ef-3f87-478b-889a-cdc6e321d83c@kernel.org>
In-Reply-To: <7c3d76ef-3f87-478b-889a-cdc6e321d83c@kernel.org>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 12:26:43 +0100
X-Gm-Features: Aa3M54rVM1mNU0CzAQNOZanzJGHyzUepqwVSUGMMK-ujt-7VnJM3cwmeglGo9ZY
Message-ID: <CAFEp6-3oXoGqQi1KxLVz_oByT++JP=JvVSyKGNBfLo+Rw4w2+A@mail.gmail.com>
Subject: Re: [PATCH v4 0/3] nvmem: Add byte-mask support for non-contiguous
 byte selection
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Hongmei Xu <hongmei.xu@oss.qualcomm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b1151ff cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=feXOWEw-oXZrkIL1SysA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0NSBTYWx0ZWRfX0ToLsJmmikvJ
 crZfY0wURIFujSU8Z0xYRMgifY6vScsBV8MiEElcNPcfMqmIVS43oYx5Z8YzZjKGnHVvwG3qgfp
 NB17wnWRJxD05/YMsGkQ0N8wZfmB5iH/hFmK3k/0VVtuIj6qjUVUEUexqi73cDdu8H5J91o3YRL
 6kqSvPopCZrjM/A44U6OeLOJH/NgGE2nw51/4WgXCnFdS8xu6O2PsjKgZsqN9eWhAb4JuL4RK58
 n1fhLCQ4JFsHmo6UsVzFKsqV3zXDF7ojeal9yE+tV1R6wojQB9amUNCvTiWCM6/Kbuyf0npWWML
 Y+o0QLqlwLyGwDy+dfOSv6ILFl+8NGeC78kYJpMajgZHcQgNTnfprtAIW9mnhpXbJipO6YBSzya
 Cl3ckCTflLoRlKcHLsWVRubqyVfLARkKxDdHzRYvXLC8b0O1ykEIGgMYP1BtAyY6r+L9p5SyQaT
 hJ2UTHQ9B63+8ELTbGg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0NSBTYWx0ZWRfX3VEG52+QwvbL
 WvpHbj3fbEY1OuvsZr6lRdDLLOzoO6Tq3G29lVpglhGztIiy7sUkmshf1PWYURKPXVWW5EHktNJ
 jYEykGastO3PD4TX8xz9UnPGfD8v/Iw=
X-Proofpoint-GUID: 12X5PJsQ-IZWa3UHIApht-6ZabLazyuz
X-Proofpoint-ORIG-GUID: 12X5PJsQ-IZWa3UHIApht-6ZabLazyuz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030045

Hi Srini,

On Wed, Dec 2, 2026 at 5:30=E2=80=AFPM Srinivas Kandagatla <srini@kernel.or=
g> wrote:
>
>
>
> On 12/2/26 11:36 AM, Hongmei Xu wrote:
> > Some hardware stores NVMEM cell data in non-contiguous bytes. For
> > example, a MAC address cell may span 7 physical bytes with one byte
> > unused, requiring the driver to skip that byte during readout.
> >
> > The existing 'bits' property can only selects a contiguous range of
> > bits within a cell's declared region. This series adds a 'byte-mask'
> > property to the fixed-cell binding and implements it in the nvmem
> > core, allowing consumers to describe and read cells whose bytes are
> > non-contiguous within the NVMEM device.
>
> This belongs to a custom nvmem layout driver not in the core.
>
> For that reason NAK in the current form.

I think the commit message makes it sound very specific, but this is
not really a new layout format. The underlying storage is still a
fixed-layout NVMEM region, with no header, format parsing, or
variable-sized records involved. What we have here is simply a cell
value that requires some translation before being exposed to
consumers, similar to the transformations we already support through
offsets, bit offsets, etc. As such, introducing a dedicated layout
driver would effectively reimplement fixed-layout with a
post-processing hook on top, is it really the right abstraction layer
for that?

The requirement itself also seems fairly generic. Rather than creating
a dedicated layout driver for each such use case, wouldn't it make
more sense to support a generic transformation mechanism, through a
byte map/remap property. Could we reconsider this approach, possibly
with a different implementation shape?

Alternatively, if NVMEM core is not the right place for this, we could
still keep using fixed-layout and introduce a dedicated cell
compatible (e.g. different from mac-base) handled by the generic
layout code, rather than defining an entirely new layout type.

Cheers,
Loic

>
> --srini
> >
> > An example: assume a MAC address is assembled from efuse registers
> > 0xFFFF4320[31:0] (bytes 0-3), 0xFFFF4324[7:0] (byte 4), and
> > 0xFFFF4324[23:16] (byte 6), with 0xFFFF4324[15:8] unused (byte 5).
> > Map the efuse region as an 8-byte nvmem device and define the cell
> > skipping byte 5:
> >
> >   efuse: efuse@ffff4320 {
> >     compatible =3D "...";
> >     reg =3D <0x0 0xffff4320 0x0 0x8>;
> >     #address-cells =3D <1>;
> >     #size-cells =3D <1>;
> >
> >     nvmem-layout {
> >       compatible =3D "fixed-layout";
> >       #address-cells =3D <1>;
> >       #size-cells =3D <1>;
> >
> >       mac_addr: mac-addr@0 {
> >         reg =3D <0x0 0x6>;
> >         byte-mask =3D <0x5f>;
> >       };
> >     };
> >   };
> >
> >   With byte-mask =3D 0x5f (0101_1111), bytes 0-4 and 6 are selected
> >   (byte 5 is skipped), forming the 6-byte MAC address output.
> >
> > Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
> > ---
> > Changes in v4:
> > - Add nvmem-layout eFuse node in Nord dtsi to expose EMAC0/EMAC1
> >   MAC address cells using the new byte-mask property
> > - Update cover letter usage example to use nvmem-layout style
> > - Link to v3: https://patch.msgid.link/20261117-nvmem-byte-mask-for-spl=
it-macaddr-v3-0-c02177658f66@oss.qualcomm.com
> >
> > Changes in v3:
> > - Align cell->raw_len to word_size in byte-mask branch to avoid false
> >   unaligned error log
> > - Remove redundant nvmem_validate_byte_mask() call from
> >   nvmem_add_cells_from_dt(); validation already happens inside
> >   nvmem_cell_info_to_nvmem_cell_entry_nodup()
> > - Fix DT binding commit message: remove misleading "multiple reg
> >   entries" comparison
> > - Update cover letter description for bits property limitation
> > - Link to v2: https://patch.msgid.link/20261116-nvmem-byte-mask-for-spl=
it-macaddr-v2-0-96f4a0c08264@oss.qualcomm.com
> >
> > Changes in v2:
> > - Move nvmem_validate_byte_mask() before the nbits block so byte_mask+n=
bits
> >    is rejected even when nbits is set (mutual exclusion bypass fix).
> >  - Run nvmem_validate_byte_mask() after fixup_dt_cell_info() in the DT =
path
> >    so the provider callback can adjust cell info before validation.
> >  - Set cell->raw_len =3D fls(byte_mask) instead of nvmem->size - cell->=
offset,
> >    limiting the physical read to only the bytes needed; avoids large
> >    allocations and read failures on providers with protected trailing r=
egions
> >    (e.g. sec-qfprom).
> >  - Tighten the device-size check to ALIGN(fls(byte_mask), word_size) so
> >    word-alignment cannot push the read past the device end.
> >  - Zero-fill output bytes beyond the last selected byte with memset.
> >  - Simplify compaction loop guard from i < raw_len && i < 32 to i < raw=
_len
> >    since raw_len is now bounded by fls(byte_mask) <=3D 32.
> > - Link to v1: https://patch.msgid.link/20261113-nvmem-byte-mask-for-spl=
it-macaddr-v1-0-138f715f18c1@oss.qualcomm.com
> >
> > ---
> > Hongmei Xu (3):
> >       dt-bindings: nvmem: add byte-mask property for non-contiguous byt=
e selection
> >       nvmem: core: add byte-mask support for non-contiguous cell bytes
> >       arm64: dts: qcom: Add eFuse nvmem cells for Ethernet MAC addresse=
s
> >
> >  .../bindings/nvmem/layouts/fixed-cell.yaml         | 21 +++++
> >  .../devicetree/bindings/nvmem/qcom,qfprom.yaml     |  1 +
> >  arch/arm64/boot/dts/qcom/nord.dtsi                 | 22 +++++
> >  drivers/nvmem/core.c                               | 95 ++++++++++++++=
++++++--
> >  include/linux/nvmem-provider.h                     |  8 ++
> >  5 files changed, 141 insertions(+), 6 deletions(-)
> > ---
> > base-commit: d26955e57475434b59d43ba372b2a50d33d5e0ed
> > change-id: 20261110-nvmem-byte-mask-for-split-macaddr-a4698a128057
> >
> > Best regards,
> > --
> > Hongmei Xu <hongmei.xu@oss.qualcomm.com>
> >
>
>
