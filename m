Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796649278;
	b=j57HOAUhWumA7hD4ZBFIlf6qA1HbnCAz06s16Wn3jUUYD3xJpF/hPh+B2Vd4tbnt9maP
	 p+wYM+r21+evtydlUZGfoTV45nsGvSj1rfHahV1uJMKoBgSy/WcizEYm0I3dGSyQI9btY
	 rbg6n0m36uWXnupia2H3hDE3paEYZfPkPpVNF8lhPAWg/qf60hdIPTZmZFaDPnnpS8uEh
	 CJrWzVPEH11MqF9aFN49c1NMbfUeyLPo86o3+gmcTxuQ60oWL1ozG1kDlaIaoAbEF9Sd0
	 6YHai1FuvdcvITkLs4x82/ApPkOZgFZk3iDiNIfqI74gtUmN3IAJbBSA0WV2+GJiUoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649278;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8Hhp8WYe3XLDsM7qk6j0KbNAKCZ3oAz8fIT0Ii6Fr4E=;
	b=s5RIWyuPGK3DjAB4IyFv6VYEJtvoj9lf7Rjv6s0fo1HiIEGVahtrFJ/ZLBN8bnl0v3Fj
	 VsDIBKHO3mwYQeTPInL+uhPMIg3BAKvUeLEx/8MQEuV7xw3VChKpz4+bIOZ8wqED/AVR2
	 BdOg5VcGOrl4Rtbqwq7mxE2XEW3gHP5RPMEi44bVSQ/SZ+8jq5hUn5Yr6WHaMOTKknxOD
	 RYuDMPUditURmAjyVnP8UGEZfSj7kaALzpc3m0Ze0XbdiQvlY1EtPWV2vEDiVDkXM5CBF
	 iBLWYqjYUmqboPMThlf/82eipyIvyCrsD/Ye6nFoU6YRiWtAn51TAryRPcmosfbyaYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="CrUhoV/7";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="I9md/9hE";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6498606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:14:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6498606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CrUhoV/7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I9md/9hE
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQAQ94162329
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 13:14:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=8Hhp8WYe3XLDsM7qk6j0KbNAKCZ3oAz8fIT0Ii6Fr4E=; b=Cr
	UhoV/7BT5y40jv+lpkD6P03SuwlDW7X0hye6rEQL+OPBmA8n8A+qL3Tzi/GWKWQS
	tjTVSUIG/5FLxfX85+1ewRCmsJXMyXpbEk8q5ZLqYFUPgu7tFSQYfGb41vVH4BQD
	SgLQAtheLFIGYPVlh3wOLsE2VMnmfL4gdjyJkbhqoUpDTjta9+qjiiwQKNjpYSfY
	NiVD1nhEmT1asgAgug0FO4+CXZPr6VSYyy9A/qeg9yqRWgADLGVqLWtsDDvMsetX
	rMHoe1LgXCMqfWtuAxWt5ya49Kj04tmOVAPYDCzrf8cCu+86bH7EPUQDnDovR5Wk
	gIo2LrulFwhBYVzU3RtA==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqt0s8p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:14:36 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b4ca583164so50190247b3.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:14:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796649276; cv=none;
        d=google.com; s=arc-20260327;
        b=kjLwzB0c+x9dcrd09NyCHswZs/3TtoRBBqOB8q0SmAIdMNVxlKmm+eupTI1OzXb7it
         lUaKbSvEj+e1C/FRveFBek+XzQ7HaOPSlvGs+jrCUIVURk6zkk295oke35KsKSCRgUZv
         RcUjea+ojnZGolZPfFBgZMwbscCZOLKlNX2y1lcaX9NtZwZRz7MpSvvknGMdwqspDJu6
         BMYw2pjbFRs7CMq0HyOBX+ZIM9/2dGvoH8YrEOCy0lpK4PfxX32T0URPCaJTKEVxNX2q
         6JnBpCp2FQ/IVnaDf1lUNVdKOzaSmeX4O0KOtsM0t6+T0W+DNKB7aqdhUwCGiwp8Q7MS
         X9NQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=8Hhp8WYe3XLDsM7qk6j0KbNAKCZ3oAz8fIT0Ii6Fr4E=;
        fh=ers/9cp6UmnGhsQw2SjKr5u3mvDh22ko/1UfNTGFaI0=;
        b=NH/xbF4dXL38pRQpYdsWDltvjNZHGZ8vEPSbXxeBNsCykRPhVo+wlocM7LuxFtaV1r
         TnaaO0AkWJidFMdrhf0lipX6Y24j74wUc3Dkhwib61Rq48upAhrFNfO0HIcpc7EkXes3
         HdFXir+a54iGi7B8Kgp10y0GihfXb7b2XN6e2KyZU1O91ZPAlN1sgWf2NvETM+Qpfr0Q
         zeVgKWwuDwMIoYxi3paLy7wPFEclgkhyqvIesSXkiJu+/AbSow2LB2Xj0dXy5XSIuCrh
         kV9iRo4myztaQsrUgcTRnw4Rc4kO+Bem7QY3lc7Y2R//3o/LQpzrYgq7DmzFdmB34WGv
         QfdA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796649276; x=1797254076; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8Hhp8WYe3XLDsM7qk6j0KbNAKCZ3oAz8fIT0Ii6Fr4E=;
        b=I9md/9hEIA+Vz6tzJ7RKgq68cXzl7ql3zD4iW+djjDPNjRxkmsInCdAQ92hfzsisKG
         3Il3JzXrMTqQlbmSaFBUEri/MEvrtMNl+85wJzjz82fqI7tdLGi2xarQLCs8+ONoMeSo
         ruBdWUIQ2fE/Z7+Vnw6KHTvJLGfwwrKdABe8bOWCvSRB2TAr4/yKX0SNBmiyCEtMymN9
         17Gtja5ZfkBeD9yvr+SSHx1tqLkUU8WIY+MOBBogjL0EYBtUmw/F85O0Wy4ZcVo0//Mj
         FUU6GyViZN7ZpywF1epg9EcJYU62+ullp99h/dRz3j8CKvcVhEDjOFAY36zUKAC5/eZh
         CyxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796649276; x=1797254076;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8Hhp8WYe3XLDsM7qk6j0KbNAKCZ3oAz8fIT0Ii6Fr4E=;
        b=Je8o7e79F7i7whQoUb/uWnm1Xs1EELODvXazuCg93L7Dr97vNMrRolEEYMzSsq9z5A
         I7hf6lAayW1o0WxanUpM+FCO7lSvxYv03t1TcOq1DyKEHMdhBtD01leS1wX0pWe/9ia8
         z4dmdspXpKptMmTwfdSI+mAl6JDhOledF/VLtKFMqiEtpYFBPCs+xWQ54jZTZRvv5f5o
         0NbO0Od7zs1Dw8VWLZzqET01krYaYh+lxARKPpUUnOWAz0TYeZS4agfNTnCZ4FRNnDcY
         prvGAoipfRYw/Sc9w2/BPa+vBESfQpeGP6iTeXFZs7DEK69hKkNNiTFt8gW6Ic6N5ohp
         /Tng==
X-Forwarded-Encrypted: i=1; AL+hErGxZaI1WW452WHbC0zTmrcu3poKPlRAoK0p7BoRKxdYD5DnSRJ2PUheu4ljhcfHwhDoV9ai6jw2zgKmDTM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBCcNjWdCz4a/HSLKNEsWdbb93oihhFgLJNpicaSKQ7+NB9/N4
	dxa37/u3b7tOOzUbEYOOV79wTHMZWK94yCZnKfSHFJ121Jg0UTukhQxbEW2cS4RFu0K+njQGhAc
	j+m8/UVjj4rSdDokVC+4oNoN/Y26z5kWb0OTKD3KW269ZTPLOoeVq6KrkxYH+ESLpQrFQJ4+YMB
	CIxEwUWBGMvIeveOVOO4yw9UCQFMGvXXBlW0Nhfqj5sw==
X-Gm-Gg: AZFdTZc7zYBhbw7JZXzolSPGaDrSe6LwdwoE/Gw37At1J87LAunkEZoRkfEa7kJiF2X
	4j7pxF+iczue65bQeuGkA+9hjKORh+1zYGzvbUYn9VDvQ0yK5M2HXkT1DevvwaNH3VRI62BuEEu
	R7935XzyWFRmXejvbM7NApWNirslpYBntCsioWJyGa5LOHhrWbaxLQJ/8LZ6k=
X-Received: by 2002:a05:690e:b83:b0:67d:b193:78c with SMTP id 956f58d0204a3-67ece01964bmr6493580d50.36.1796649275723;
        Mon, 07 Dec 2026 05:14:35 -0800 (PST)
X-Received: by 2002:a05:690e:b83:b0:67d:b193:78c with SMTP id
 956f58d0204a3-67ece01964bmr6493568d50.36.1796649275274; Mon, 07 Dec 2026
 05:14:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260813154600.58861-1-pengpeng@iscas.ac.cn> <20260813154857.62247-1-pengpeng@iscas.ac.cn>
In-Reply-To: <20260813154857.62247-1-pengpeng@iscas.ac.cn>
Reply-To: sunilvl@oss.qualcomm.com
From: Sunil V L <sunilvl@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 18:44:24 +0530
X-Gm-Features: Aa3M54pjg0gPwHdklypbu1XRyOo3huc9HndB2b8_AKSPrZH3ZtSoYh9iYPNcGcE
Message-ID: <CAB19ukGxmggfH3EKqX7_GxfAOY+m49uST4BZN0T9skzLcAxkXw@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] ACPI: RHCT: validate table and node extents before traversal
To: Pengpeng Hou <pengpeng@iscas.ac.cn>
Cc: Sunil V L <sunilvl@ventanamicro.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
        Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
        Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
        linux-acpi@vger.kernel.org, linux-riscv@lists.infradead.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MiBTYWx0ZWRfX75KUfV4+EDJ9
 iLUTchZ1BGxn+19l8h7uEKuC2K2IO6+QxdxGSyk50U5GHHNhlQy1wDlzU76VIFfV3hmqdfqZZoy
 hKAnboI2cXn/aPEDqemVXZt/npBPf/Q=
X-Proofpoint-GUID: 6WHnApnQIiYDxfAmLYA0gMpNWhNmAdvv
X-Proofpoint-ORIG-GUID: 6WHnApnQIiYDxfAmLYA0gMpNWhNmAdvv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MiBTYWx0ZWRfX+ifyOsgPgV81
 TuYUaUlXUDu7WHLbCNoVdM2WH4K27iUbtqENVuIOCDEZvMEqxApsNSXLR69L8GKUT4A1KrKqg37
 NNDze8LRIBlokRBu+YdcPIEwvhB+o94w0uVOs92Zpj+7SE7yJu58I43AQboGi615vJeGCfgnSEV
 guu7ZeJNjssm0jvjSG6tOIgkt8wSWBOMLne1HZKu6o3XVGQ6xtaNfoB/NbDzxai68652/QrOK37
 Fj6pK55YUytdUP5sdcxp2+RCqb1HQfwcnry3v+Gz18CEWLp5zLG3m5kdAbZKmewsi61Wuoj+teN
 aAlo4YEAcwhTMgUYgNXjsaifQhHUbWJvmj1y0NvheLWdP1tNoYNCHjVV/QEux5il47zrNxVOfpM
 B9EBPJA4B+PuIFk+OcCaQQR2TWuMYS/H79ChC/S/LUyB69nNSkqL9OIuMFVmvcMN/gxeQcrr3JO
 yzRN8pQfE6vNCqjZkpw==
X-Authority-Analysis: v=2.4 cv=OdoNnRTY c=1 sm=1 tr=0 ts=6b16b13c cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8 a=vsbytlSsZFwIdTNJ2t0A:9
 a=QEXdDO2ut3YA:10 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015
 spamscore=0 priorityscore=1501 bulkscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070042

On Thu, Aug 13, 2026 at 9:42=E2=80=AFPM Pengpeng Hou <pengpeng@iscas.ac.cn>=
 wrote:
>
> RHCT consumers construct the first node from firmware node_offset and
> advance using each node length.  A bad offset, truncated header, or zero =
or
> oversized length can make traversal leave the table or fail to progress.
>
> Validate the root node area before constructing a pointer.  Iterate at mo=
st
> node_count entries and require every complete node to remain within the
> table.
>
> Fixes: e6b9d8eddb17 ("drivers/acpi: RISC-V: Add RHCT related code")
> Fixes: 9ca87564190c ("RISC-V: ACPI: RHCT: Add function to get CBO block s=
izes")
> Assisted-by: Codex:gpt-5
> Signed-off-by: Pengpeng Hou <pengpeng@iscas.ac.cn>
> ---
>  drivers/acpi/riscv/rhct.c | 100 ++++++++++++++++++++++++++++++--------
>  1 file changed, 81 insertions(+), 19 deletions(-)
>
> diff --git a/drivers/acpi/riscv/rhct.c b/drivers/acpi/riscv/rhct.c
> index 8f3f38c64a88..01d6e39c0c5a 100644
> --- a/drivers/acpi/riscv/rhct.c
> +++ b/drivers/acpi/riscv/rhct.c
> @@ -10,6 +10,44 @@
>  #include <linux/acpi.h>
>  #include <linux/bits.h>
>
> +static bool rhct_table_valid(struct acpi_table_rhct *rhct)
> +{
> +       size_t node_bytes;
> +
> +       if (!rhct || rhct->header.length < sizeof(*rhct))
> +               return false;
> +
> +       if (!rhct->node_count)
> +               return true;
> +
> +       if (rhct->node_offset < sizeof(*rhct) ||
> +           rhct->node_offset > rhct->header.length -
> +                                sizeof(struct acpi_rhct_node_header))
> +               return false;
> +
> +       node_bytes =3D rhct->header.length - rhct->node_offset;
> +       return rhct->node_count <=3D
> +               node_bytes / sizeof(struct acpi_rhct_node_header);
> +}
> +
> +static bool rhct_node_valid(struct acpi_rhct_node_header *node,
> +                           struct acpi_rhct_node_header *end)
> +{
> +       size_t remaining;
> +
> +       if ((u8 *)node >=3D (u8 *)end)
> +               return false;
> +
> +       remaining =3D (u8 *)end - (u8 *)node;
> +       if (remaining < sizeof(*node) || node->length < sizeof(*node) ||
> +           node->length > remaining) {
> +               pr_err(FW_BUG "Invalid RHCT node length\n");
> +               return false;
> +       }
> +
> +       return true;
> +}
> +
>  static struct acpi_table_rhct *acpi_get_rhct(void)
>  {
>         static struct acpi_table_header *rhct;
> @@ -45,6 +83,7 @@ int acpi_get_riscv_isa(struct acpi_table_header *table,=
 unsigned int cpu, const
>         struct acpi_table_rhct *rhct;
>         u32 *hart_info_node_offset;
>         u32 acpi_cpu_id;
> +       unsigned int i;
>         int ret;
>
>         BUG_ON(acpi_disabled);
> @@ -61,28 +100,39 @@ int acpi_get_riscv_isa(struct acpi_table_header *tab=
le, unsigned int cpu, const
>                 rhct =3D (struct acpi_table_rhct *)table;
>         }
>
> -       end =3D ACPI_ADD_PTR(struct acpi_rhct_node_header, rhct, rhct->he=
ader.length);
> +       if (!rhct_table_valid(rhct))
> +               return -EINVAL;
> +       if (!rhct->node_count)
> +               return -ENOENT;
> +
> +       node =3D ACPI_ADD_PTR(struct acpi_rhct_node_header, rhct,
> +                           rhct->node_offset);
> +       end =3D ACPI_ADD_PTR(struct acpi_rhct_node_header, rhct,
> +                          rhct->header.length);
> +
>
NIT: These can be folded in a single line. Same comment in other
similar place as well.

Otherwise, LGTM.

Reviewed-by: Sunil V L <sunilvl@oss.qualcomm.com>
