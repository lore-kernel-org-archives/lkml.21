Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495805;
	b=EOxNQZXDObuA7GLWrUjljZv9gBMbdqqaNyETF/QM30i+1Vfq9VLKPR59PELuqMWOgWov
	 Ees11mvMoBCI+r+JFDUEwlnazUG+cRb0Mu+PKklKbCna2XTwiMxRFxLeowf53C4I5PSuB
	 3PioYtVlX6eN6eOxZZbXWPUJcQUFjMHTD2yPvsBEGihNhUg5dZQ/2V9HiJhz+opfOKlO/
	 BoUwY/GCDIztcRyKpQLnjQv6OKCGgUDzwZVPaTzvXTfEWnRBVwjYQG6Dz/74rwGO5/ArV
	 ewVGKd1EIO1VTN2G+6zWTwfwbvgNM47k5gxb+rQuVn3mScVfidEOOBHSfZnaZgG2SUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495805;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PXfwPDMlWIgN3dhKH+YsnNi2S8k2aHJfrDSrfkAxgSk=;
	b=M2fejtsWUqlEpmsYsUPmOjOKyReK8D7EYzu0s2hPQR7gBUL8hNZafqkLvMmOqwz6/VaA
	 dgQojpkWhd2OOpkFgqK473AbubWE2ROhdLwTrPmkmvnwLHkz2lJjSEYmQCYDxgU6QdRL9
	 7Wh7bQ2AYnZzgEkKmWYoICh7moTzqH+YnsmvixWp4Q09Z2gZ/B5fG6HVxcyRMyVnnmsUf
	 FltNe2aeST06m7tEsR7Jr202epgwKXbO6IlrOHTEhajooaARWsoK3SZsfmWhTgi+gfNjE
	 NkFx0v026ZcnOlY3bvBxn7BxWv2yBDVYEvrEqe+lLa5iDDedX7YywYWpgreovsr3wbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aORS17LW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="TbDG/eZi";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E9BA606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:23:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E9BA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aORS17LW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TbDG/eZi
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cTsZ508762
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:23:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=PXfwPDMlWIgN3dhKH+YsnNi2
	S8k2aHJfrDSrfkAxgSk=; b=aORS17LWG4VoLmuIwuNUI3DDFwGjERVn8AwRR10V
	z/vUs+vhpfvPMcc8QlitgTbf4dOdcCtRljNB590z4HlPszTX6Q/63/pQHUrSemAI
	k4vQVQ0dF9VQc1ymPvVgn3AK0cHwUjnvJvrfWikoje5i8HANjxr8Joqy8sQYJDFo
	3kp2v82Xjiz2oPo9IcRrXB/BIEj9mjtXbY5XyF2vXvxu/5HiDorHMBU+73UzQTJh
	s2VBV1HPH3COXF8AJfbyGSV11OVLiTUms4Kq70cJTRjxs6upXD5Rr7zFtDKoxFV5
	TbW9pORZCAAMtCD+Xa1vn4uQdJOUcgfATD2lw8m0tUrD6A==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn2p98-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:23:23 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-934963b2bc0so111554685a.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:23:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797495803; x=1798100603; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PXfwPDMlWIgN3dhKH+YsnNi2S8k2aHJfrDSrfkAxgSk=;
        b=TbDG/eZi8m3TK/gO5kHzMG0ziRLXARnkTjA2ApCGpcof4pVb+wKVT2EBaj9m+1HtFy
         jghvciEwRYfBOQknjatN3C9ci/xJemcE4LwkwJS8alsSUYttpP4NpSUyYE97VDe6vagR
         xVf+Dup7ZnWxryCvM9GasJs+EVWLMnBWAo/Zym3ZdLnowww14FYAd3i/FvYB1nT9zt8r
         JRLfD5mQfm20ijMzYGJyzKFBReXq2Wt5hr/5AbI7H4ILTvDAxJLRJUvBuZcNP0g65+Oo
         0d42yG2xBVyKAI6bEk01LqV0pk7cBGMPNTa01UHUJPFZ4DnoHpXIqwRjIlJoJmnc3C+g
         TKxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495803; x=1798100603;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PXfwPDMlWIgN3dhKH+YsnNi2S8k2aHJfrDSrfkAxgSk=;
        b=nz8NPgm72WqR/DIMKtpJ6eKVV4aF5TkpjgAeYLeRBG0QMiavqrkoorLOrBR/1Vb0qE
         D/i67aE2FzBbnvX/fbQhehE6/CuyrR7ok81EME10rgOjyNpOlCg9m+cmxdtjlJb+HYVc
         ZIitVViEwxjeUmqn/MScCNb/E9SWlde1eoIgLnXbw4QvtBVsD+wuuiI4ibP11HoDYlF0
         qcASfmBnUVccGP/M5mtTM66QuJ49K/l7+90feJx63xYDleRllZjXKd0YDa1S8jVIOCpQ
         GheMR+AhWvuFz3GE9iWmQl5z49rnSqOdqBPdE0cQAKJOxu+zKln7BsaDc58oeX276QK3
         2sLQ==
X-Forwarded-Encrypted: i=1; AL+hErHo26e/Y1kHXx6TAXeZwHnVd+MRhqNAIpGYifNhizKDjyXM/7osS+Xz2fHWkNODhUAaMvoBJJ6TIizhUro=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqhFhK0YIAVRlR+1uQ08F7DUX4jXmClsQ0A3HYm8oW1GCySFmt
	ZQHZmjnV4gHMjdwehum/+gAkvljRtSKF8J8R67/hJnQAsjzd/W+wTEJu6B6DUPvmfpoQQnSAN0i
	EqedLKDUUUbFOKObqz32iB+jsWFwlPWDhCCI21QEQuS1mgos7l8pu0XI6HErMhBHBL7w=
X-Gm-Gg: AZFdTZcr3U7Gb5/aRWSoD6ZAJuEc6y2Ss3jvgRTlktTmkrvYoZXpYYwQ5ZZmn561YbC
	PmxgbE+8U9q5fwm57xNTBFbNYSZj9cDuwxrq9gWvkDgZKo9OgEPABd1pLCTZz5pRBmrFqoq+Hh7
	ISpYHghV10bjIJDu6hYHpBLR6Psal86nDcpDlZZNk1aDwjX3c0zOOLsBI0PLlIjKQADVdiQpmRm
	8nIvF1285r7jPh01w2LYQaSnKNqzjuT1jRBJgtnBBR/xGthNVnn/knH6piUEl6prB5SYX6gXqYS
	9SMKaTfwfHXjqV492OIg8wGqjrUpHF8HVxmFC1xMp1w25W143dLlO9YwDicfA0RKsYy/oEbTvjc
	0tfhsQD+0fVKxDdimp5zRU+7KVnfNk1pFPpoddFunTQ7epP3qhpJcYScIM//c9k1ux1eaJ8Zo+O
	I=
X-Received: by 2002:a05:620a:c4b:b0:942:a42a:78a2 with SMTP id af79cd13be357-94f121edba7mr159334885a.31.1797495802404;
        Thu, 17 Dec 2026 00:23:22 -0800 (PST)
X-Received: by 2002:a05:620a:c4b:b0:942:a42a:78a2 with SMTP id af79cd13be357-94f121edba7mr159329585a.31.1797495801766;
        Thu, 17 Dec 2026 00:23:21 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327e5fsm11652620f8f.38.2026.12.17.00.23.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:23:20 -0800 (PST)
Date: Thu, 17 Dec 2026 09:23:19 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Alex Elder <elder@riscstar.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
        kuba@kernel.org, pabeni@redhat.com, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, hkallweit1@gmail.com,
        linux@armlinux.org.uk, Daniel Thompson <daniel@riscstar.com>,
        ansuelsmth@gmail.com, donggeunyoo.kernel@gmail.com,
        mohd.anwar@oss.qualcomm.com, devicetree@vger.kernel.org,
        netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH net-next v3 1/2] dt-bindings: net: qca,qca808x: Add
 regulator properties
Message-ID: <ayOb9842BFjd3eIx@lore-desk>
References: <20261217001248.2558159-1-elder@riscstar.com>
 <20261217001248.2558159-2-elder@riscstar.com>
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
	protocol="application/pgp-signature"; boundary="VVQxqOeFT3p/nTbH"
Content-Disposition: inline
In-Reply-To: <20261217001248.2558159-2-elder@riscstar.com>
X-Proofpoint-ORIG-GUID: ZUkN3LUG_nVa46rKEFkIPJsw1Im8-d7s
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzMyBTYWx0ZWRfXwioGabIOAlQd
 qQTUhcf0q5LMcY2TNrRrGBjvWZmyF7mJZzhOYakphVscjb1bkeC8D4u7YJGemiF8vesdTDGvM0e
 QRBofxxxiikvdqORQQQNjdkCJFdKv3rqKgVIwJGd4BbWjpEdM5BYDpXq7n2cSqG3ObpqGbZCSlW
 HZxqcHpqgtkHEARKHz1jvw/tIaoAMvZCypac5vmAFavUpa6CGnT56DOgd9eQ8OLAGsQPqrp+02W
 HHfb134IbtiqZ7upUQ75lSDUTf/ldaYc1+hEbslH0t6JjUbgY4iLcx7xv+tDEa5+vNhwxbElo4I
 FgIScrMVrPgOgw1in8TwucoPwgPbVcYVXyS76Jmnqgkcvs4TXNmdHYj2u4mMnn/PeVNkFtOo/AX
 kswfObf5+nJ0OQZWu6YXmeN38dyvAPYn5ZaKtvrW84Mwt/3pjaP/L8w9FyBlbnN/6OnR0HlQlo0
 aNJydwo+7oaqUSdG9QA==
X-Proofpoint-GUID: ZUkN3LUG_nVa46rKEFkIPJsw1Im8-d7s
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzMyBTYWx0ZWRfX41hgg+4lbcU8
 W2j1j+A2t/Ioi5ke5mqK/Bd38a96bx52j44quEU5abnTy5gG3uLTRYPv59vMVKs158wtJUvVYRg
 EqpBSGOmcKULk0U4+pROIUWxOCU+s4I=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b239bfb cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=ee_2aqc6AAAA:8
 a=EUspDBNiAAAA:8 a=dDdhFc70yUFm-WreQmQA:9 a=CjuIK1q_8ugA:10
 a=7MT71KSCGyBFVDzxNAkA:9 a=PEH46H7Ffwr30OY-TuGO:22 a=VOpmJXOdbJOWo2YY3GeN:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170033

--VVQxqOeFT3p/nTbH
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> From: Daniel Thompson <daniel@riscstar.com>
>=20
> QCA808x has four different power rails (although in many board designs
> the different rails share a regulator). Add each of these to the
> corresponding DT binding as optional supplies.
>=20
> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
> Co-developed-by: Alex Elder <elder@riscstar.com>
> Signed-off-by: Alex Elder <elder@riscstar.com>

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

> ---
> v3: - Added Krzysztof's Acked-by tag
>=20
>  .../devicetree/bindings/net/qca,qca808x.yaml     | 16 ++++++++++++++++
>  1 file changed, 16 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/net/qca,qca808x.yaml b/Doc=
umentation/devicetree/bindings/net/qca,qca808x.yaml
> index e2552655902a3..03daef1c7a4e6 100644
> --- a/Documentation/devicetree/bindings/net/qca,qca808x.yaml
> +++ b/Documentation/devicetree/bindings/net/qca,qca808x.yaml
> @@ -17,6 +17,8 @@ description:
> =20
>    By default this special PIN is set to LED function.
> =20
> +  Additionally, up to four power supplies may be separately specified.
> +
>  allOf:
>    - $ref: ethernet-phy.yaml#
> =20
> @@ -25,6 +27,18 @@ properties:
>      enum:
>        - ethernet-phy-id004d.d101
> =20
> +  avdd18-supply:
> +    description: 1.8v analog power supply.
> +
> +  vdd-supply:
> +    description: 1.05v power supply.
> +
> +  vdd18-supply:
> +    description: 1.8v power supply.
> +
> +  vdd125-supply:
> +    description: (1.25v to 1.98v) LDO regulator power supply.
> +
>  unevaluatedProperties: false
> =20
>  examples:
> @@ -39,6 +53,8 @@ examples:
>              compatible =3D "ethernet-phy-id004d.d101";
>              reg =3D <0>;
> =20
> +            vdd18-supply =3D <&phy_vreg_1v8>;
> +
>              leds {
>                  #address-cells =3D <1>;
>                  #size-cells =3D <0>;
> --=20
> 2.53.0
>=20

--VVQxqOeFT3p/nTbH
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayOb9wAKCRA6cBh0uS2t
rOYHAQCASpGvQ3crK+bKWFNtZXpby9Ve1W0iupXJ1Wy2SoGkWQEA2WKKP/fEA/w8
kHqqtH0pIklMhTNXgA8V1CqX8zA9eQ0=
=9xaB
-----END PGP SIGNATURE-----

--VVQxqOeFT3p/nTbH--
