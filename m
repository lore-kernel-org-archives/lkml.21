Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798098671;
	b=U2dZ0/hxfbvfkG3M13ooUESOZDGB5+cromWpnJd/v+nv0/3GUVhS1BvYVBbHElhku2cQ
	 dBJoHnMQzgf+NLD3uEsqQq169YC2icr8DujsPiz9LFlW3fErOCtrTBq4U1Nqnv8jB7Bzg
	 eARx4epKpzORLUtq3ueHKMIPEDeTdUj+gvLRuOYyzwnNenac8Mz7XxqD/dgJk9rVTjnWI
	 O6q1ozQQwMNTid//PmYSGt77T/C8XiIyj7UXFHKPtgIq5djEVbaiLJ+9dh7J6gmUgK5Sc
	 gWGEqNw4uK8tYi2TVeoYNOGknmDRhO2ENDz+X+j76l3vlgJkbVOnCU+lx/6JXq94VaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098671;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2B1amAlXP6uGtCgnzj5bupnz0qw2n9GveXOk6Vw5C6c=;
	b=NBo5X8NSciriOb7IhwkYFEzx9CRFL0D5P5y4nfFeSoTWkdU1uDsTYjafeosAwavhIx7w
	 bzUqRTFjKiSwEDzx+l1fqkJrWOnyNUPBFUD02gnOov7zTX7Ne4MNphciOJ6+5hgMI3uow
	 MbIyP1O9uo+84JO+VAGtkVJqppQKB6ajSy4XS3H20qR0269GWvHhwSaquu3VrouUouHKw
	 62zMZOPG84pfIZvAlqjdTJPYCGudX8rf47xlbiD40EJPIKrhro+9df3IUsJiUYpb3elzu
	 OuGYqhOpzvTpDIBYRB1RQltTIi/C+mgLwzulI1nz2uQEg/F8KChXRgs6Yl4lEO5Pgeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UgV6gZD3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A6JsoFvF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DCD8606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:51:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DCD8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UgV6gZD3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A6JsoFvF
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5STo41470585
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:51:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2B1amAlXP6uGtCgnzj5bupnz0qw2n9GveXOk6Vw5C6c=; b=UgV6gZD3SfD7VdF3
	MDrJY9YkDWJttdgef3DuIX+3OF+L0MrYfoF5NC8k2oVUNoUhNhrOVgsZ4ZQmVEwn
	MOci8jGEuAq4w8t5iDhGd6j86e27VUD2ZFSOaoE2nVDf6//YkOQvzCrVMmK1QTiF
	VRwTpjJBwowkdFwY6k8OwSEKSQFwW5QW9nrQ81MYJ/lbwJRn/JRBXBkqfcwhhuYj
	o52uRREGpptQtw20htyoeDCZ/DFCVtKwWjPyNcc0ckkgRqLrWbyJ52juIUtZvudG
	8Y7YZ9D0kxdHfxCfa+u0Ej0P3H/qCWK3NLvXpBTasKSBSSlmAugi2xpMry2UPjYw
	EtRpGw==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrrpd96g6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:51:09 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b7c13ed6a6so34306567b3.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:51:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798098669; cv=none;
        d=google.com; s=arc-20260327;
        b=Wx8T0zji41xCQ9y0DUtnFzZdQ9sqAQRZNaJhSBeX9O/gjs93XPpXULlj0+PRA/Q6Va
         PP7XaUGjlcjzXMBsYI9tibi9M8Zd5Y8mq0hPDt8AMQMlET3VdhCFIpV5oKSuSVM1+2/M
         YWgjSEMel1pO2PucUu8LYIxXFAMz6qrJlCEpyqALUeG+oXpFc4xLd1dLaaVFLxqgE+YU
         WD/lNF++6tkrM0WIY9iuO0XJemDo9MGcaxYvOyjBgMDKcMvz7iIVHKpABkgJaB1N8/eN
         /N8bsd9AAhca71h1vdNibJ0hWh5VDLejPc3XzaB9NgW21uYtsMjm3B/kRfBJARMJ6iHZ
         /6Ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2B1amAlXP6uGtCgnzj5bupnz0qw2n9GveXOk6Vw5C6c=;
        fh=1mVdpPj+u9fXYjZVnYgUO6C52ndG1zXu8q1ukEsFYJY=;
        b=qe5FkEQmG3YpIMnWcrCbNkQxRVYiKNoYNrRkzQMIKOl/sLY54RJKY3ZXOiB96MIi6R
         5LAM6elPVvNBM9RGdiNjjVVPi1Y4N1Uj4FQQfBxMzFi7LdE8KyHRsie2Tid9RIIjmjiw
         YtWWpDlCn0APTHJukUlNsT4PpeeT7YL6VlS5zvoukIu5ZcUyujD6ar1LpAAxOmAcxOMI
         6eUm/8UeqU7UwvoqrcQX/jm9jgL9sI3weleK/pWZwwG/NeHbY/6J6qC87NV1VVXmyhkj
         IqVdI+xO3uGO+qYt8/QHWdV2qvEumBRCv2lA3FOKhewsBGQWYOA6Nxj+y3lfhZFOxOoW
         XHtA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798098669; x=1798703469; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2B1amAlXP6uGtCgnzj5bupnz0qw2n9GveXOk6Vw5C6c=;
        b=A6JsoFvFHlndyiouZ6pIDYxTlivS5uWtL+KArM9ZeXALUNyo1ejTAgwigvlGPuUikZ
         VRGpVIvqOCeNQUwRE3f0Ep+uPPavg4E8gGuV5N88tbW5nNGMMiD4tKr8p/0mQe5Ylj2T
         6fePsvjdCMaSh66ELj18vM51OdTO/eZE3b9ANGdb3nVb7s7nNrImMYlySPLhe19Y8GPS
         zD4dQ+tnmQnFR1QxegE8rM74BzkrOD+sNUm5g8lsT9cvJWP5HszjwABnQmEgSlEgr+AA
         eaSV596SrHt4AF+N16ri1tkWCNNFClBQlHot2FTLmkQt6het5E2NkCFtyYWj87ftZ5Yl
         K/KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798098669; x=1798703469;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2B1amAlXP6uGtCgnzj5bupnz0qw2n9GveXOk6Vw5C6c=;
        b=gru4HlsQr9969j1KipUOHSS5xyciIsg/IGyWsWqMvfTMfafOGzwQma/Pvz9r+n4WOD
         dprJkxfUkH3OtcgvJF4W/9QkhqsV+/54Oi64t7ry2c2No48LSydyLHNNehpkzJQRytYy
         DhIu20DnN1tTU81DhV0I8cn6MohY525mthz3B60SOAHr1x7xAXZa7JZucRP2lTdIbseQ
         MNXNfxd81Z7+nn9XkPEYWxq63NHEU8EoMaQqeZ5ojjw1+OxEyoiQvjWbQLJCm1mIyg8V
         7/nAvjbcjcLZ6ubx2AcxXiVZuv/Yasa3LU1h5WG+NNTmeh7AJPKQn6DIFMt31b6dRx+g
         jLbQ==
X-Forwarded-Encrypted: i=1; AL+hErGdqNME8uzLbUPFkQ4cvmM0JUSgc4FQUYRwLl6TmIDPgGPzzvOHohLePWfS4yhjs5MIk50sXIg0L72U8t0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeqtH6W8oCl29vfpRodAXUZOXu3lr18wOLgHeTiT/XVfIzpVc1
	9eQVt08LMj/fe171qO160pRXD5i9pnEk8DLcpMaidQOVkqBgz3zEyiwhQQcPgol0G1fYfX2IS0T
	Ah80mqNX9HdpCS2fcgrSm4mKEBdjaw7LF3sOjIf4Oywvz+w229/HHF9osxCOj6hWOEOnCiizB53
	FdfT2+GpGvDh8wD+o+RysvkkdAYyS7Dh/ISdi/k/QUKg==
X-Gm-Gg: AZFdTZdnteSRfqZwmmv6mC/ukV0aDjGxVa3Yor3CrNJSrmElTPaJtnlAX0vLKg6bmVt
	7KE/gQQc4J0hWKtsdOMGDd/PQ9566fIqzsGVO0vk8IYT53qs9trWU+zqBWnXHFyFWv0xOGGPvwb
	BOq/H1UjFLPmm2D2u2jGQHz03IjuKRFJkdqLjHOHsO8T2D3jsrWCV6s+jDojB2S9Fm0hNz
X-Received: by 2002:a05:690c:6602:b0:8b9:95d:396b with SMTP id 00721157ae682-8b9192f03f4mr26825897b3.13.1798098668559;
        Wed, 23 Dec 2026 23:51:08 -0800 (PST)
X-Received: by 2002:a05:690c:6602:b0:8b9:95d:396b with SMTP id
 00721157ae682-8b9192f03f4mr26825797b3.13.1798098668124; Wed, 23 Dec 2026
 23:51:08 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224051715.1129100-1-shengchao.guo@oss.qualcomm.com>
In-Reply-To: <20261224051715.1129100-1-shengchao.guo@oss.qualcomm.com>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 15:50:55 +0800
X-Gm-Features: Aa3M54pQ4kcJhjTUVagA69M_7GtKWnPH5zVygB19c5z7CJ5zZ2gNNYRC3X_qy30
Message-ID: <CAPTcHHR0ui0sPZ36uiuCZSi4kGDPsP2tjM1kAqwMByMGLXO3hg@mail.gmail.com>
Subject: Re: [PATCH net] net: phy: aquantia: read AQR113C abilities from the PMA
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Jakub Kicinski <kuba@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: WxGQXymqRjlsx7cV-9XL0-kvbtfKH_MZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzMSBTYWx0ZWRfX/thwGHEZDKwi
 2F56CKjbwomUkHjb41bosSUmIxGCQayJ3zdk27RENMNGIngBucnlmeWQcGJz8hXKrYGhHoNc2rP
 52SV2N8JZ6pz3tbWYme4MSwfZ/qIwMNYW1tB3Lvd5N/s9JG8hK5UQhF9ElLn/OnHOTM93nKyF2q
 M7JjIJrZRPY/3EDwrK/BHfMq7Rr8zmCkWVQXxPh09Jq2FMKR0dcmfivp39zrRDLFRFUs/pkQxDW
 +w8KpbtoJWGQT20xJpy12Q4zJqZGDRKUlvBT63y6j/gcuy72YJAUdmaQuTgyrXLhjbVnCiENlgD
 dZeReSB6RZ6HvB1ETSOL6W5nf3DUfMokGpS7KfJ6pWol0ylNB/o9GkAw2FhdSyTj8s6ZgHl66xD
 mDHQX/88/RXVJim09y3fOE7MV/DlPZDEvHR0bjoWS4Lw8xLSIpRjXdiLFjnhYukeQmkqkftl9eC
 Xg2NXhECQLhvj6c+utg==
X-Authority-Analysis: v=2.4 cv=ALtcAUhV c=1 sm=1 tr=0 ts=6b2cceed cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8 a=Zlj7IFNMTLvZWLEetCQA:9
 a=QEXdDO2ut3YA:10 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzMSBTYWx0ZWRfX2WcuAHIcdWlN
 PhPt60cQmyaBlBGgQbIAS1VkD4UARytGNtTIu/XUIUy6+dEm9ycxGv0yJ2OK6XSunp8lBnTpaD6
 3KlYW993SM1h+8FRlRburliHDQgqXM8=
X-Proofpoint-GUID: WxGQXymqRjlsx7cV-9XL0-kvbtfKH_MZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 malwarescore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240031

On Thu, Dec 24, 2026 at 1:17=E2=80=AFPM Shawn Guo
<shengchao.guo@oss.qualcomm.com> wrote:
>
> Commit 184ee52965c3 ("net: phy: aquantia: add get_features() for
> AQR113C") gave AQR113C a fixed list of link modes, saying that the PHY
> misreports its speeds in the PMA extended abilities registers. It
> doesn't. The PHY in question was described in DT without
> "ethernet-phy-ieee802.3-c45", so it was created as a Clause 22 PHY and
> phy_probe() read its abilities from BMSR/ESTATUS, which only show 100M.
> Read through the PMA, the AQR113C on Qualcomm Nord RRD reports
> 1.11 =3D 0x40fc and 1.21 =3D 0x0003, i.e. 100M, 1G, 2.5G, 5G and 10G.
>
> The fixed list also includes modes the PHY doesn't report, such as
> 1000baseT_Half.
>
> Read the abilities with genphy_c45_pma_read_abilities() instead, which
> also reads the EEE abilities. Set the PMA/PMD and AN MMDs in
> mmds_present so that this works when the PHY was found via Clause 22,
> where MDIO_DEVS1/2 aren't read; otherwise Autoneg isn't reported and
> phy_probe() disables autonegotiation. Keep TP, which the fixed list
> provided and the PMA read doesn't set.
>
> Fixes: 184ee52965c3 ("net: phy: aquantia: add get_features() for AQR113C"=
)
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---
>  drivers/net/phy/aquantia/aquantia_main.c | 16 +++++-----------
>  1 file changed, 5 insertions(+), 11 deletions(-)
>
> diff --git a/drivers/net/phy/aquantia/aquantia_main.c b/drivers/net/phy/a=
quantia/aquantia_main.c
> index 312bae4927a8..a3c57350d0d7 100644
> --- a/drivers/net/phy/aquantia/aquantia_main.c
> +++ b/drivers/net/phy/aquantia/aquantia_main.c
> @@ -1136,20 +1136,14 @@ static int aqr111_get_features(struct phy_device =
*phydev)
>
>  static int aqr113c_get_features(struct phy_device *phydev)
>  {
> -       /* AQR113C does not correctly report 10G in PMA extended abilitie=
s.
> -        * Build on aqr111_get_features() for 5G/2.5G and add 10G explici=
tly.
> +       /* The PHY can be found via Clause 22, in which case MDIO_DEVS1/2
> +        * haven't been read. Set the MMDs needed to read the abilities.
>          */
> -       int ret;
> +       phydev->c45_ids.mmds_present |=3D MDIO_DEVS_PMAPMD | MDIO_DEVS_AN=
;
>
> -       ret =3D aqr111_get_features(phydev);
> -       if (ret)
> -               return ret;
> +       linkmode_set_bit(ETHTOOL_LINK_MODE_TP_BIT, phydev->supported);
>
> -       linkmode_set_bit(ETHTOOL_LINK_MODE_10000baseT_Full_BIT,
> -                        phydev->supported);
> -
> -       genphy_c45_read_eee_abilities(phydev);
> -       return 0;
> +       return genphy_c45_pma_read_abilities(phydev);
>  }

Original patch manually set the 2.5G/5G/10G abilites for CL22 mode,
now it totally relies on the PMA registers reporting 2.5G/5G/10G
correctly in case of C22 access for a C45 PHY.
It does not bring any benefit instead it raises risk if PMA registers
can't report correctly in some corner cases possibly.

Regards,
Hongmei Xu
>
>  static int aqr_gen4_config_init(struct phy_device *phydev)
> --
> 2.43.0
>
