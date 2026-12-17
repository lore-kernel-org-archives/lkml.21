Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527237;
	b=Y4R8KBy9++0gmD4VozNmjAosW7kBdnrWYAnWK/S2byDYIzFJSZjgNyWqWK6S5A8GLI4F
	 qN8qeQfEUhqbVqkMRDxllgXCsAblW4HTvnM2hjB+/lbGIIjJ1Ipl54axFueOLJBsI+8qa
	 eVxrBslLeJe9+jAf11QC3t4OK6VKDaXs93sMbg4t+ihzQHudNbY3PaSfuT5kVNftnFkMy
	 XmtbGrMt5ge8Od/FwJrCDiTY0PkOCgMh0dRDrftcnsr70OiqgSVdUtxMFgsE530zcI9S9
	 oD3tWoeH5i5bcEeDPEyUpM6qXnHfmkTu2v9lfs3dSMCPy2nw8f3P+Pyg5xjJ6uMsvOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527237;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6sEvWu3fjbKjFpJTJg1OoahusM0NSkuDOqIAqc8dw3g=;
	b=o5pOQzSM5//BoykPZIt5uneBzzdNmHSB0FHFnCi4tonyH1pNF0s24/yHUH6xP2PW6pdO
	 8M07ofsAYsXuhWqwyJzQtH0o39biIz+oYPnrOnUOOgLLBpV5YZEOnY9Ek61Ke//qYFviy
	 pVyCai9vJ3A8r58VjaBnM3Ou7pg2AXPdCfmXs8dvcLgTkoQ3dt9EKuDZ+qeHAbVjHdwnn
	 eUA+KuK4RPA30B5pUh4wY1qRhXNkogE+orK7YRXGk25ohQQ3qwlKIbbtg3s1pXadM2vR6
	 Nu5w5m9+CTFxqxYngdSEJ2dGwcM8DC1p9Y8keKTo4NXFrlYVLdw8S6dtkHi1Tu5IQlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="V3/wDSjU";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=js+VLM9O;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0967606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:07:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0967606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V3/wDSjU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=js+VLM9O
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFciP0463754
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:07:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=6sEvWu3fjbKjFpJTJg1Ooahu
	sM0NSkuDOqIAqc8dw3g=; b=V3/wDSjUDktaUe2B1zAgzKjnaYa+hjhks6Q4a8So
	+YqCfCAhQobWtgnyZrExKT6SboGA3j9RZKvrnII/TQUuxLV2/SuYBidUXJ83oR47
	RifJ/YYnlz6xzlIRoVOVyIECJf3OQbuA1nBxwCHTc22L4OB93evmgPo86x6OY+NL
	bTEZhvucMzepqCbftC5tocLUU4rhUbv2UNZXb7rWFZem6VhRed7HWZJYzUEZ3Gd9
	MwW5BtYQot92HCEWvmHTXYX7566DQozsFEKRrLl5UdOcJVa4aIFy8RisHJnGj8Ge
	yIbNiem9guzMAek5bU61vZS6OFsoYYl9BIPHHqIBZl7Sjg==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce9rdk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:07:15 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7cc4149b885so607786137.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:07:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797527234; x=1798132034; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6sEvWu3fjbKjFpJTJg1OoahusM0NSkuDOqIAqc8dw3g=;
        b=js+VLM9O9p0ghXYU1vil3jjvfyy+3tDXBXwKBEaL3/IGBeR3AQ4r4rBzPXJbRi7Onl
         5mj0PEKHmmCRA5XMMsM5FV4JD+2q+nBgWW2srTIalD831ho7QVFWKMHO2FizxhC7JXl4
         b44zYYBjHJgVQenUniFgvGQER+wUp/qc007QIBxDmi7S1ZZWKJZ6StVnxcbuBVkSENof
         Gc1XhO+lFBpcQLZty9YALnvIh+mFWzd6yLCS5YZWfupZsxrAKTmPtJFpArWkxx9ADaHI
         gIZKB0SJHdv8A44baR7zkSNrw19YdTZJa9wCKaEOCK0E4dL1cxXDgJtDn+MKTxgO1JGc
         fSXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527234; x=1798132034;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6sEvWu3fjbKjFpJTJg1OoahusM0NSkuDOqIAqc8dw3g=;
        b=fhGA4sz3cnt5ktvsJpDQtsNxE1SYrEUyCqykWC5OgsToXjVq+PXcpjNC6gX1quyiu9
         hjY5vPXbUnhjOOaFKqYP8noxRT5OwLp7z87fnSOmm87yifDXNQ2OZ3s94pl20OwX288q
         VXw6M/2Xa7D0jbgTZjjq3vFRRxbU8nzczql+FvIe5FoGI7SqVHnraXn36NGYK3nkLG7N
         6dptfT6IWOx/an+0F4y6hktg8udEjyI9QfC2UJX0IFUW0Kl4wF6aphPTFH6O12WEsVsj
         2JxRapQEmGB2gb8DKv9xBUUfodG8IcMsI9z2BxboRn38dN0qSU/FlCsU60U55loQFbg8
         r8aQ==
X-Forwarded-Encrypted: i=1; AL+hErGhbhJGMBAnmsRsX/HRPOZ1uomZA8s+INFJmB8muekUEvYCRqtmtVDHq4iwTAgYbN7FI1J8t6L0PPWgOeY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgXyvAumD1AUBTrsPsTzOgOsSM9LqZbthFYsvLHqZjlmFJhTeg
	+O+T7jbc515TFHO+umiKnT8qtgkVfNwiLGxuj6d7c2VyUkfie2RhJOPBbbPO4bqLNnic2ZWPIf/
	EynEjVyB2HzAzJlmPeztrRUYZ7Aw8YLYdcR8L7lV3Ur9g2M1USeRqtCU1lg79Ib6cNZI=
X-Gm-Gg: AZFdTZeBGjk2eH5zempw13V5DBNkahu1wvE5U1yKW/RI8MRazDrawuvJMfBbidZmyEA
	6OAOHk9Jjj2uRaSH3rWrHcGm+1oEdLkjrMcoEyQ/K2+5qrwtJCBKfyUkeiWFmg3QfCk6kWAkT+k
	toeii1RrV2Uh1cayEBE8+x3QS58o+E3zWEkmov59y6mXQvw4tQSOFToyK5HJ6E6xMc/7MEbvTVv
	RgfdwCFeaTDRWNh8ShgrowUSS6S22vrpfMLZlbN9OH+bXhT4jTu/x31+OxcCt5wEikRfu+HU/q3
	l499ID7dLE1/QR9r8SJii7F5fbvIXa6IbgS292xRx9/i/PuDMInTcsE6rucDHsUNCOhl/cXv9n2
	AmPS1niZRJaIc1uUxkSpnjjPC2kQ4XQwF4QK9BN8rTL0EpuGLta1KbPbuNNUFo0hAFzv3IhEk+D
	c=
X-Received: by 2002:a05:6102:3f41:b0:7db:27ad:6ce4 with SMTP id ada2fe7eead31-7dd6c3567f1mr1572156137.34.1797527234499;
        Thu, 17 Dec 2026 09:07:14 -0800 (PST)
X-Received: by 2002:a05:6102:3f41:b0:7db:27ad:6ce4 with SMTP id ada2fe7eead31-7dd6c3567f1mr1572047137.34.1797527233850;
        Thu, 17 Dec 2026 09:07:13 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda36fd65bsm2414185e9.3.2026.12.17.09.07.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:07:12 -0800 (PST)
Date: Thu, 17 Dec 2026 18:07:11 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Davis <afd@ti.com>,
        Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>, netdev@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next v5 01/10] dt-bindings: net: ti,dp83867: add
 supply properties
Message-ID: <ayQWvxBXgjn6LDxS@lore-qca>
References: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
 <20261214-shikra_ethernet-v5-1-ea0221089a80@oss.qualcomm.com>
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
	protocol="application/pgp-signature"; boundary="aZcw7aU1xG8LAPLd"
Content-Disposition: inline
In-Reply-To: <20261214-shikra_ethernet-v5-1-ea0221089a80@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b2416c3 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=kBgcdTnnRznAZsmHZvIA:9 a=CjuIK1q_8ugA:10
 a=kbBBzulqT5t3MiJsfN0A:9 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-ORIG-GUID: gNcnCF4zLygiuNRw5y8ElVYib2JCgDNT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2OCBTYWx0ZWRfX/Sw84yJcuq0A
 BYUtKLnHQcsYSxfdX/0Lh/sY0qojXue58F+5VJ3nzh9DAUmZrYc2YE0XLAiV8VJA3yucwP4iXXM
 bmq8TGuGn7JJoFf+Ob6h+LKfuj2v6BE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2OCBTYWx0ZWRfX8nL8GbvLPvC+
 uwm7SlasOqxJE70cr5XS5X7D9dHm17lPhymnrFAC/Ye65LEUF/IRNBTqzYwV/PS3HpDM2H7Kugy
 whjGhWFVaoxarmUnIaJJD38eRjuSPmu6l7zJAvLqy06hmEXd+E2ZvKDj4oxsL6iG+VkZNqOXwqa
 d+8qNl2LjgiUPSLmFoo5rEPBOBdvXQgWDZhS844Mq/EFdw1cKBx5GDc11DUp1i/oykDLE5phIxr
 pt8h90M7GoH3/xJBUxE4JcQwoKApI2A3C0pgZoR5cR8jOKFV9HJ2R2sNEdHf06oHs2WBBm6pJgb
 2t/XYULQCN0QywDl6DY+n7c1zGZ7fP41g3iYHt5JIP0t8MDT5tH54ZxWEqjLhPor2uFEYCaNDu6
 P8ij8vUhucIh8FYJ56E4TMeViZcOm9GPoiCsZBjCBqs7gnJqhZvZHSn3EfhTS4QtVE7YaWh0kwq
 XjqZhqheYokwKFSW1Qw==
X-Proofpoint-GUID: gNcnCF4zLygiuNRw5y8ElVYib2JCgDNT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170068

--aZcw7aU1xG8LAPLd
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> The DP83867 PHY has four distinct power supplies:
>=20
>   VDDA2P5 -- 2.5V analog supply
>   VDD1P0  -- 1.0V digital supply
>   VDDA1P8 -- 1.8V analog supply
>   VDDIO   -- I/O supply, which can be 3.3V or 2.5V or 1.8V
>=20
> The DP83867E/IS/CS datasheet (section 8.3) describes two power supply
> configurations - "two-supply" and "three-supply".
>=20
>   1. Two-Supply Configuration: VDDA2P5 and VDD1P0 connected, and the
>      VDDA1P8 pins are left unconnected.
>   2. Three-Supply Configuration: VDDA2P5, VDD1P0 and VDDA1P8 are all
>      connected.
>=20
> VDDIO is a separate fourth supply present in both configurations. The
> datasheet specifies that it can either be 1.8V or 2.5V or 3.3V.
>=20
> Some embedded board design expose a GPIO-controlled regulator to control
> any one or more of these supplies. Therefore, document all four of the
> available supply properties.
>=20
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

> ---
>  Documentation/devicetree/bindings/net/ti,dp83867.yaml | 14 ++++++++++++++
>  1 file changed, 14 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/net/ti,dp83867.yaml b/Docu=
mentation/devicetree/bindings/net/ti,dp83867.yaml
> index 4bc1f98fd9fe..e78f08ded3d0 100644
> --- a/Documentation/devicetree/bindings/net/ti,dp83867.yaml
> +++ b/Documentation/devicetree/bindings/net/ti,dp83867.yaml
> @@ -118,6 +118,20 @@ properties:
>        Transmitt FIFO depth- see dt-bindings/net/ti-dp83867.h for applica=
ble
>        values.
> =20
> +  vdda-2p5-supply:
> +    description: 2.5V analog supply (connected to the VDDA2P5 pins).
> +
> +  vdd-1p0-supply:
> +    description: 1.0V digital core supply (connected to the VDD1P0 pins).
> +
> +  vdda-1p8-supply:
> +    description: 1.8V analog supply (connected to the VDDA1P8 pins).
> +
> +  vddio-supply:
> +    description: |
> +      I/O supply (connected to the VDDIO pins). The supply can be 1.8V,
> +      2.5V or 3.3V.
> +
>  required:
>    - reg
> =20
>=20
> --=20
> 2.34.1
>=20

--aZcw7aU1xG8LAPLd
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayQWvwAKCRA6cBh0uS2t
rHBMAQD96NRFshYZKcKwnBlPdDdYodRdgpPOpFzCzV+ozOOzwAD6Aw/1EQs4UFYk
HsFIAU8SI2rq+bwo8EbU43VaTYiWyQY=
=ZHFr
-----END PGP SIGNATURE-----

--aZcw7aU1xG8LAPLd--
