Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796629516;
	b=FtrZuL0CLUvdYXt1V6runaEz/iF1sVViNs8dM9LHiqmxL/hG0BirfHFXMxxxfnYmERUy
	 UzxQYlzkZlfRzt03y2zF5vAGvIyq/8CqSug05CkUMUIFItMUUpRoi+mxfRR0et2Qub66W
	 65FcvDv+gx7sSfOaR+tgvm+nBWPeNZRrMUFYvgDOFpDWlWWhwtb6zryb/ZVwRBiJ99jFD
	 I+K4aZp1p4NYg6jRqnpBFACy66vcpHBKZLNWf0MmdtCmoZM5fwfhPKqWNpe01Hku84vRy
	 tjbuhI3KfO79hXLv+/MGs2pdEbZLU+rwFKifBDhWWPHWY+ID7YlraE6XJiTE34e8EaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629516;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=m8kmI5hwl9kln9w1trdftDWl2fVdXH7wLrM0DgCmnAE=;
	b=k0bf2TIGz89Jp880QgrRma3tXy5ASbnaejgMbaHcs8B+3W6tskVk2BD/Qb4Hix+uZJa0
	 UXask7HCur+E2YWkOK3ZmIgEopIAbt/jrpcknSQIVy1d0s2fHdCzIVOj04/9dn9/g0+Cs
	 kLkGp8DN/seqZqnK9ZNul2I74SoyzMyfxEXhKBeRmRvyj6VfPZTk7uhuq1d32AZBvLCzn
	 kRBKCLeItliOHQUr1vLdFrVwgTtG6en3X6CGigHyAOD6me8Bx+ZnRGvBf9AoL0mIdvttO
	 50v0HLHDMe4XbpE/+lqeLVv0AyjntwgC/RGxgXFxUF+5+xyUAcTrCeJsJTQOyXKdo+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q7NB7W2D;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CRFhdniL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52CED606A322
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 07:45:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52CED606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q7NB7W2D;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CRFhdniL
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jtoO2933026
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 07:45:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	m8kmI5hwl9kln9w1trdftDWl2fVdXH7wLrM0DgCmnAE=; b=Q7NB7W2Dy5mMFMdo
	83gi+R8YN3ewXNwwkznJSi1qHa0dk95p1mk6szcK8o/m+/rcnRCjuRoehoRW7G8X
	8/Hsmd7aq7Qo3TAcIA9N5vbGZ9NeFuQZW+/aBed2MesqGkeStjF8Gtng5aVPn5gy
	eX1jN28ZQ6KspISILZ2WbvDQsuEw4lQVTCd+BRITPINLt1brIxhrkgisTZ5hYehx
	eVL2bcMQuJSPMrOXERjH62kwLCgbucW08KVOjgMXq5txzC16aC4PJ0jeW4ErxWAw
	VW6BU4E6DbBa8vncYzo7LPzWH+GQO6Wo6gGT9qSaJh/kaIEOayHB1UZFRsxkv9/N
	5veuag==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com [74.125.224.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc6dtp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 07:45:14 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-67906c453b8so5602690d50.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 23:45:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796629514; cv=none;
        d=google.com; s=arc-20260327;
        b=USa3ZaOHNTvFTgMIEfU3mRP1kioHmfyVE8sSKd8i76yXmASQYoPUFtuC4B5j9kPTxV
         mlCNhxPSRZhnwM8aMyGNKBZ4zOSOijCpEM+anY9jZmQlRyirUDp7vAS4TDSSDWaIE2uq
         Em/SMBavVoMeG6Ix0FslFydmVIAYcPYsikQU230X9UIa60lxo/Rcq54P3h9gWWzkpVOB
         PLnuS6nM7Iur9JsmrSvmRr+H3+UdHcuuL/PIRVVlQIBjiYAmPOZkmNS2Y7w4smOw33LH
         yhc4uiX13BFZrK6nvImlqtFwFf9ijZmTEB+/tg+DL2hBJP4dVBlFGEfTp3+tKQ0Drv6L
         8eBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=m8kmI5hwl9kln9w1trdftDWl2fVdXH7wLrM0DgCmnAE=;
        fh=LPNFmNqJcz20LFwhxl85OUbLPxm0tDpWHcMaKD+Mjgs=;
        b=BmQz5WYZxSr8oSrTVl2d2DmP9GyRK7F/emj2TNihrBaJdimGp7GnIYOnnHG2LYo3ov
         K/fNT9z3PX0A2C9VM0kBzFGl+1eKPxy7QJXvXKGCBNorWvyboI1pCt0gmEK11OOH3b0U
         y73jcmb5nVIg5hyMDxOxsCQXusrob6fRRHTZpWScK8EG0MNbXxt10T+Ct0kdIZIYBttn
         VUGRQxAsUSNW04lv+d9bMaYQPb7OIAdkPNUnKuR0h3Yaliz/rcNgBSz9UooGTCoHHySL
         ZGqJi2kPikh15IqRSWBegJNh1Oj7KZmzGxThX8FALyZ4poFKhEtXN/Fz3Fc3P+O4tA6Q
         2Dag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796629514; x=1797234314; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=m8kmI5hwl9kln9w1trdftDWl2fVdXH7wLrM0DgCmnAE=;
        b=CRFhdniLZfznwEia8pywzJ0Fd25GdY7aCpjkT68Pifj7RIP0NCIrkP8dzM7X4w7oBI
         6XZKYY2O9uVLa1R5af9yDPy5hdYUKJHGLZcQBxm2tWVyj92kScB2gD8mn9zdk6w8knSV
         Isy5S49lQkpKJ4v6HM09BqbKj7yeTbuWGvN7nBzxeGUBrAf9ogPBx14bbEvIdMXEdiHV
         +MgaMYbewTITZVviq778L6dmShdVKg3NtKnnA5oNibVtWbd900aNDvo/CnsPVWeR2v9p
         UGiyH3GTzYSptluiPAQL8Mg+8/FEJ1ZG7l5y+h6zCFwVWlBmp2q/efBzVHxjokuTnSfX
         P0Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796629514; x=1797234314;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m8kmI5hwl9kln9w1trdftDWl2fVdXH7wLrM0DgCmnAE=;
        b=aTh/H5wJ1S+EtFe0sCSE1RLzpJr6zxOm82AHAGlPsIvyubcu79x+fD3Mh782h8B5O7
         7RM5o00JplJzjfeYY09nQeQVy8+u3Z8mICh1sXXAcE4SOfrk3fmHrltRqQNu5zkUTcXz
         DNJAO/JIdRXQTwEwPF61ElfFY3TlM7R4y96jwVFtH/r/pmzb8xSfp/4JJDdIcl7pwKbs
         E3pWK2ti4GZkiAOV8XN2nPnMCuhjewa09LDxgAqjqzNN7u2dfRCaSwdVCaNN3HPYBj1u
         ka2zO51nA+iyMlq27VCfWN9hxxPSDS7QRmsEaIAXShUbdSav/XxFcz9cjLUd2QqJRJZ6
         Z4GA==
X-Forwarded-Encrypted: i=1; AL+hErG4bBGjNSD/ONCd3kEXKw9KPhdkIVeDsJmdPueurzNYhadxjuEbV9xL5FsBWVEYjw4vKNbgh+8qRKHVo98=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnYLFS6RGy472Pw4hgoIgaYQ4jOjWbKsGKnfTsO+HBjGe/AzrS
	//D4msaqimQAni7Yp677PsyZALnC6UtsVRbl5z5W7dz3wndlWPnKPR7L8F824fpTf3ii7JOJX6o
	VAYENMk2gz3OYK4GcOyhEuSt8cjXftUYL1wKdlAP6i7a5KWK8zuE1UOnPe5fKbuRm1fk9W5z/XE
	ELHWyBiq8VAsoiPKQOuOeqjVJZW1tGySorptpEW1h7tg==
X-Gm-Gg: AZFdTZdORReWq85FUFKcrcEBt1vMw+KXTno5UAGigWFfaV8DOqDLEuVor9VtdWDfJc/
	KnZUXfmZHKEEj5kBgD++QJA4GRdoY6qvp7kNQhcpQLM2BkJzngEuG8rFwajtSZ6JyfFbmvIaG4x
	Nz3BsnfwEQDEF4I1ZztHdrkyagkiOP/QjzRrllp3+Wa/NIq8I7mFTdQHR8lg==
X-Received: by 2002:a05:690e:138a:b0:67d:c5bc:c2a4 with SMTP id 956f58d0204a3-67ece0288famr5666786d50.39.1796629514393;
        Sun, 06 Dec 2026 23:45:14 -0800 (PST)
X-Received: by 2002:a05:690e:138a:b0:67d:c5bc:c2a4 with SMTP id
 956f58d0204a3-67ece0288famr5666771d50.39.1796629513818; Sun, 06 Dec 2026
 23:45:13 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-nvmem-byte-mask-for-split-macaddr-v5-0-13c12a99383f@oss.qualcomm.com>
 <20261204-nvmem-byte-mask-for-split-macaddr-v5-1-13c12a99383f@oss.qualcomm.com>
 <ff0c4b91-9f49-4531-96e3-f032c9ea850f@kernel.org>
In-Reply-To: <ff0c4b91-9f49-4531-96e3-f032c9ea850f@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 15:45:01 +0800
X-Gm-Features: Aa3M54p_CLy-6ShjYsqei0LV95tOrnNEKdO8dVc4oIsC7g3zZAfMIWYJSJIKWb8
Message-ID: <CAPTcHHQ41PZfM2J=zegZc6yDNqRX1KPhLKVzWHDncw6LxWhZvA@mail.gmail.com>
Subject: Re: [PATCH v5 1/5] dt-bindings: nvmem: layouts: add Qualcomm eFuse
 Ethernet MAC layout
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMCBTYWx0ZWRfXyJJZ3qNSsyYd
 5U2HnZYaFsDxEVLzc2RvZ8vXKrIhrBrS16qjg6NK48dCi3F3Yu1pWeLVDSC5loV4vvENZiFoLrI
 H3/wmqzdycd/fDoA0lzDBnb4SX5OBJ8=
X-Proofpoint-ORIG-GUID: ctW-vmGaVibM_V5zPFs6UYN4XRjvLvhM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMCBTYWx0ZWRfX/idxaFwSSoSc
 /skGoI0Wh7Un2Xja+dJmzcuOaDcUBk/JJ5DJdARKgbxRh/ukrVny4OsbY0nhlOt8IFasK3FLDf/
 JRC5qryfYepjX0igwERtv+R5OROH4cEuZBjQi0/k3+GaMwi/ays3I/dHvg9MEBeaxmZ7zSdLEoX
 wjHBwYMa1l96/klammd/hXJU5Oe0UHovA++u9MwCXmH1GI9q61Lm+vz9d736fbGE+R+pA2ZKREB
 +dlTIyqVGiyuIYqCPNRUIArjsGbmr7JFjzuuiq6KNCf5WEyrkjCm5NVwAfDzjATprnZLL+HO5La
 IQBlHfkz9gQokXyvTdTwpVNP0Rapxj/qF7Q0ImZmKeGnLAuB8VP9NBsTTwGmSjWhmgw6yN/fhYl
 XzYRJQuML1aXqywadhZuT3fFQIEDMIOOsiAqHv6VnrCIcy+WU4LHKKgU6PQ8eo7dm72D2I+ZF+y
 N4qKjhh5IGNpZUh83bg==
X-Proofpoint-GUID: ctW-vmGaVibM_V5zPFs6UYN4XRjvLvhM
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b16640b cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=gEfo2CItAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=n7KsIxUFW1OTOCI5_GUA:9 a=QEXdDO2ut3YA:10 a=Epx66wHExT0cjJnnR-oj:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070020

On Sat, Dec 5, 2026 at 11:21=E2=80=AFAM Krzysztof Kozlowski <krzk@kernel.or=
g> wrote:
>
> On 04/12/2026 07:22, Hongmei Xu wrote:
> > Add a device tree binding for the Qualcomm eFuse Ethernet MAC address
> > NVMEM layout driver. The layout handles cells whose bytes in the QFPROM
> > may not be contiguous.
> >
> > Each cell node specifies the physical eFuse offset and size via reg.
> > An optional byte-mask property selects which physical bytes contribute
> > to the 6-byte output MAC address; selected bytes are compacted in
> > ascending bit-index order. Without byte-mask the cell is read as a
> > plain contiguous 6-byte block.
> >
> > Also add qcom,nord-qfprom to the QFPROM compatible list; this SoC uses
> > the layout and its compatible is referenced in the binding example.
> >
> > Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
> > ---
> >  .../bindings/nvmem/layouts/qcom,efuse-eth-mac.yaml | 87 ++++++++++++++=
++++++++
> >  .../devicetree/bindings/nvmem/qcom,qfprom.yaml     |  1 +
> >  2 files changed, 88 insertions(+)
> >
> > diff --git a/Documentation/devicetree/bindings/nvmem/layouts/qcom,efuse=
-eth-mac.yaml b/Documentation/devicetree/bindings/nvmem/layouts/qcom,efuse-=
eth-mac.yaml
> > new file mode 100644
> > index 000000000000..545aeb1741ce
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/nvmem/layouts/qcom,efuse-eth-ma=
c.yaml
> > @@ -0,0 +1,87 @@
> > +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> > +%YAML 1.2
> > +---
> > +$id: http://devicetree.org/schemas/nvmem/layouts/qcom,efuse-eth-mac.ya=
ml#
> > +$schema: http://devicetree.org/meta-schemas/core.yaml#
> > +
> > +title: Qualcomm Ethernet MAC address NVMEM layout
> > +
> > +maintainers:
> > +  - Hongmei Xu <hongmei.xu@oss.qualcomm.com>
> > +
> > +description:
> > +  Layout for reading Ethernet MAC addresses from Qualcomm eFuse (QFPRO=
M).
> > +  Each cell node declares the physical eFuse offset via reg. An option=
al
> > +  byte-mask property selects which physical bytes contribute to the 6-=
byte
> > +  output MAC; selected bytes are compacted in ascending bit-index orde=
r and
> > +  unset positions are zero-filled. Without byte-mask the cell is read =
as a
> > +  plain contiguous 6-byte block.
> > +
> > +select: false
> > +
>
>
> Heh? So how did you validate the schema?
>
> > +properties:
> > +  compatible:
> > +    const: qcom,efuse-eth-mac
>
> Best regards,
> Krzysztof

You are right. In v5, nvmem-layout.yaml was missing
  - $ref: qcom,efuse-eth-mac.yaml
in its oneOf list. With select: false and no explicit $ref from
nvmem-layout.yaml, the schema was never selected by dt-validate and
the example was not actually exercised.

This these will be fixed in the revised series: nvmem-layout.yaml now
includes - $ref: qcom,efuse-eth-mac.yaml in its oneOf, following the
same pattern as fixed-layout.yaml and the other layout schemas. With
that in place, dt_binding_check now passes cleanly.

Best Regards,
Hongmei Xu
