Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796263951;
	b=ELwNSp/pLVLF1j70LbO+CIiVqfZ7JP3bci0sYgu1f323wyI7Lo6OgoZLLw+3oMC9/lBr
	 x+7ooURejcyF/LkTYrqrZVTwuFMZlAvjhEnnwj2XnWc3Ipx+0G7Ct421KaUvEbdokjiln
	 NVxXAZrLM76f3zfyEpReCXbW0r58lPZYvYp/1cFPIyTuY3kMSZkKIN+3IzwVq+D0vjM+w
	 LNehIhmuYLCopS4+OD6xobclI1hvH/XH6npamacZf7+rm2HUVX7lKJVLbvaLs5VRvbrlY
	 sssocRvKrFoa5ojKQgGT47rTdgDuvmClXsSqkG2pE1dVRPQxxinmwKuvn9RX9A2ROSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263951;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GH7m8mP0yVD6yfIxvuRSfTDzlZRm1JEdrjfNJerWFVY=;
	b=n2XIq9r5MuCklSLmmCS/HInc6tPOIooMb2fC+I0jX7sjJBNGUiL/a80k7ZHPzmOIb3+g
	 l5W82eJWua869VyVp7005EoULjUEhmx3CTaTepLvsYptZjaY/Cs4QOQY1sRDjjiheeJTU
	 89Gz0n3K1IXVdBaP5q3x6XzhAd+lk72veI4yXJ2FxVqY7aYnv/DJdkdjVnosNqx4wIJ9B
	 78RV2h3rFsrZGyFqtiuLXvfApqrjoU+K1cnYKrVaesQ0z7tt7eUQ2/vzBT6laJkjEOTUd
	 p6JsoenZCIIx+P6wl/Ch7n7YM852acpzp7xxfV+zWBtopQJiuER2C3i3LCRJW+PwW7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QyHUIb1H;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JpB7JnM9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9314A606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 02:12:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9314A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QyHUIb1H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JpB7JnM9
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B305xdv3160915
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 02:12:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GH7m8mP0yVD6yfIxvuRSfTDzlZRm1JEdrjfNJerWFVY=; b=QyHUIb1HtNAfJRlj
	k08T6rdbq8crwkh3DtBKe/7m0Yr9K0gPz3y+mPcwkUVMMUPc/MM0B8B1H9n4lSEg
	tPRQ5Z7OY8lWnAyVwusHhbjhn9wAspsO+pZ6FLCMNGxqoFKEWFOSHFiamSHB0cUP
	UYwx/jZFA4EC7SuoAZZpQW8RsiCCHYgs6Km1XW20/F7knYRamQT2XcyT9fWZXOyb
	Q5K2TVwgQGPES9eAuwBXVSjlFWkxfxcwvQ4bC4hmme8dQVzHDwjcb8bZcgmPxHca
	4AWv0qr3o8+6RfkDakmmhqR/UjmeaGNNev6ZI7h/suTe122gFau3BRsrmkX26oh0
	yESlLQ==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jajuq37as-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:12:29 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b50256700cso205060717b3.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 18:12:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796263949; cv=none;
        d=google.com; s=arc-20260327;
        b=afxtdNxgL2pkYhJBoSKMi8UAy77/FQK9IORAh3Hsb3BsN/hksYn0d73gTJdiK+CCtU
         b/FLn/S3U2w/QBA6Yhs35NK3HChiAVwIUi7U0eoWBsjG9l0jKeoL2HhLHSSHOfEhTEV+
         G4EVMFZISLubJNbFZ4pr5eIhpLWWvoNlUXAK0pPC+csOYr2sELoqk1fivX+TIjNJIPUg
         LPlnLWvMx4fiHNm/hUf5Qr0KSSvLwZIraCVtrPx4crjvVzQmiWgJIy0N34f0QThWyvlA
         pB/8vyGquAyY3D6try0fvhbWQoj3hVv3pLnBiZCoxa6t4LRZ+0B96IPbqEne40aOGTT6
         lplQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GH7m8mP0yVD6yfIxvuRSfTDzlZRm1JEdrjfNJerWFVY=;
        fh=mG555vHIHBmDJd/eqI6O7m9pjD6sSh+4UNRS7lUKY7w=;
        b=Fn/fTJjOLTGbuE0F2IlrmEsaGiltgEH+JNsCLEVfmKfHDhnVNWKm+2XbWoOAxadLKv
         uNMDmbBnx1SjrXau4PINXB4sf2P3HXOLBTORRXZiV3l2xJ556DGmJipgDkAiqsphIhk0
         UFIx3lZC85jj2vM9/OyW3X2/J+uPATsO8IaXn49i4CPpZUDA6b+z5z5b1p4bqjqtvAOg
         SXB1XMxQk3+ALjIFrdcNbSAyiHmsK0jloP6fNoEW+yXG++przUz9hNAXTVqBOcuRDTdm
         SPmtG9xnfeB+WmhwQOGbIh7cqfsj2N5AQ0kVo9Rjyuw2aPrs8nXmy5y5eJc8tyFeYnIm
         CHjg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796263949; x=1796868749; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GH7m8mP0yVD6yfIxvuRSfTDzlZRm1JEdrjfNJerWFVY=;
        b=JpB7JnM9WsIa4zJh0QS7KqeSEDdXpT9pBHUVLlAXZEF1WkXTAvPdsa6/NiO0/qF3ZY
         fDIkz1iODFhQo7PwJkO1u04Izem4VzrRZIZEGP67jrj5tVRbkLynB6RXjtGY3z3vUktt
         5zI433Ws/wLiFvHNO6a92TOzez8YbstMkCFLD53c2Dv+jRjvSAOYz7WTslczHYkFS9v8
         SY+I4m2afsdKAlN7JwvjqO1B4kyFaxVOg8NVdyk4utapA/ODMMkrUgep6UQZ0gRJ0ICd
         jSDwc4UCIGXQukpoyv7pMgEWQ59p3aIi7Q0PPD1t2oMWK+1oMEFGxmFoa/i6pIdZ467L
         ekww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796263949; x=1796868749;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GH7m8mP0yVD6yfIxvuRSfTDzlZRm1JEdrjfNJerWFVY=;
        b=nbIVCkVKYMpAoJU/Rk1AZi/CiZ2PGmbSRkDXxUiAdcLy4V2oxWsoCnMHNKOU0OHTQ7
         k6nyzBV1Z1CjSKwud6y9Wv24Pe/KcOXeT2Oj5w2Q8oN+qZQOEtMSeO+ov0TwoMX2y5CU
         hT3jjeyw0iKllBCnHyyWVvjRgi7YP6PvVtRfKjAbHYEIuCxyh41PxiwaaKhZgZRG0Wd8
         ga0vwTtS1heGmWm2aeWdeMIsuQO1gIVxmVIcdcJHa/Dm5n0PvWa4Y3zZU7XlXzNWpalt
         Bc6it7hAL/Q42WRs9snR5oaF31a6v6FYQTu0YDaHVx5rTAlsXq76Jq1FL5SWEa8Oz4AL
         U7eA==
X-Forwarded-Encrypted: i=1; AL+hErHLLPf8K7kNFbHF31XxS9t5Eezp7ymyL68d0Fn9Bm8SWwl89b44nUGBiukTNZa9izAGtgZnwuapLu6VjCk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Ded9J2otrXcdRzCbpW29Hl09t2oPDplUdtpJ7Kkkc4J4vkCIO
	G9cZBAelZQYJg8t96cq4dTZzxoMV7V0sJWS/7ZLVVr9TUuND6ztqpR9wx4VQn4r5OEN3kYtGUsQ
	PXFcNUAs2w7+9b0qHwYHQeAW/8bjjYRpXqBcI9Oe6ut5tyufoLhwR2lHfwCkgefrGe0xqdKl+uq
	TKKp5RPr9dWPqBXN1AvWoDOzsHLx+fnHJ/9MGWjlIhkg==
X-Gm-Gg: AZFdTZfs3ShFXTBnUGtFPCzWSfcvGClYY+UWkNr3HbZhlA9bPmWdHhfT8S0ICxjjkFE
	bDgjvncyoIe7mAvSyhI+eKUwPHj3BPljbTrltfyjJByV6Z31LkOdA1cK9TMuknDNyulWI4AtvCD
	k3f6yfqeJ0eCZy2R5BZzWJxDIc3e/5+hNzWMCoWURi1EPpCqLPeAs2I87X+g==
X-Received: by 2002:a05:690e:4393:b0:67b:fd46:ef9b with SMTP id 956f58d0204a3-67df4425b01mr12434818d50.47.1796263948815;
        Wed, 02 Dec 2026 18:12:28 -0800 (PST)
X-Received: by 2002:a05:690e:4393:b0:67b:fd46:ef9b with SMTP id
 956f58d0204a3-67df4425b01mr12434807d50.47.1796263948276; Wed, 02 Dec 2026
 18:12:28 -0800 (PST)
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
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 10:12:17 +0800
X-Gm-Features: Aa3M54qbITj107NxBJClvDbZlARYdydHrhdjT6wFh8F-LsWMNwz7zDkYltfq-Ew
Message-ID: <CAPTcHHTbG+x9eJ4Eq53yDTEr8Ks4vChTDpcL5wdHT39qhkaXrQ@mail.gmail.com>
Subject: Re: [PATCH v4 0/3] nvmem: Add byte-mask support for non-contiguous
 byte selection
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=B8QsQ+tM c=1 sm=1 tr=0 ts=6b10d00d cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=8W43DKQahw_fqAUFH6gA:9 a=QEXdDO2ut3YA:10 a=MFSWADHSvvjO3QEy5MdX:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAwOCBTYWx0ZWRfX6OwA4NzQhwqd
 /HXQF9BctyFGvN5L/XX7R/vBMeYE/TRVcLnvvQlt8LmDgh7kydJ7On9u/LICLlvWDrZ7HrdXBAD
 glJZc8qPTzCcEvZi5jP1vdpjJxG+cfE=
X-Proofpoint-ORIG-GUID: eu0-Nk_wdhY3D08sEynW4FRsw3Gdk8Gb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAwOCBTYWx0ZWRfX4Z6hjnfMeMCO
 gJOcg2K0R0CopNcD5UyBonHn/QeYPwKMTMk63h1nj6JrXDfNc5Mw6JhX1U4+l2QXBQ5/q++Eauz
 yc46O4kB8lYBw4f0EJkzyFvORLyVafj1M4o43947lwr195ad0bOta1d5HuMOaGmbMJUPve8SKwT
 ejUypMaZWJefW3ikAHO6Os1zsytskMQDWzEGeauDNgEKAH+3Dt7Nt4GZYYxYI/PBNmD7f+Qk7Al
 uhANWsKv7aNjOsGovYQ3YZNxt8REj8ImEOAxf4zBKHDk90kFCRezRETF1tBg9Nhkw+tfc6zGBi/
 Mx85e1nYoqWzeUUav9ehkUl8Y4PuNPb5WzQlxJyObY3h4GBaK4ROuXfKpx2ZvT6d7Ggp5Pss+fJ
 Gl35F5UY0LrMCk3XneyAoQEteyyRu+9NHm+ZEJjdCRIETD/9HshWgAME3y9YUPGVCMUfubeKoTZ
 eRcQTvEsneoniOs0P7g==
X-Proofpoint-GUID: eu0-Nk_wdhY3D08sEynW4FRsw3Gdk8Gb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_07,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 malwarescore=0 suspectscore=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030008

On Thu, Dec 3, 2026 at 12:28=E2=80=AFAM Srinivas Kandagatla <srini@kernel.o=
rg> wrote:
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
>
> --srini

OK, will move it out of nvmem/core, implement it as a qualcomm
specific nvmem layout driver.

Regards,
Hongmei Xu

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
