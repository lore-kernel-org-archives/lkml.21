Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798173446;
	b=MIugI0xrqn8sIZ3jsSFGJcs5FWD1mkq5LJVdhAiMeY42Hn+09zQlvaaMN801zET5RDH6
	 AWWDwZltftOB5ydipIzdqPEDu8S8aqgsFNjG0N1jtB1LHhm+YEeGrgdEnZ9AGi2pcW8Sx
	 B95zjDQ4PZjKNqQK33zirDPTEjxg0l5qalv35zIRmozFEpNi5H1iOHTCHZm6DQntwYuKr
	 Te5Lo18GUJzC2/L5y3t77B3aQUUjdqpzr8KMKg9506ewPN29WQg+t3SGYGk+GR+DqnzUF
	 0H5LZf8AjgUu87b9p5w/fL/snXK+LOOriaSZTFbBCzR1y1TVUmO4JzvoTd/Fhlay6+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798173446;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ko47XU9o6cTJ9SrddcVCysKJk45692biR6eYA/k7le8=;
	b=HO6dOcdKulUxbm5BhB93H+RIe2XqObBeu6vEYlE6v9/GH+Zib7ibApzetFTaCiirDUNQ
	 6FmzEohwN/9arSRkim6TpSNI2smf+MfhH6hCHXjTvKBiuFCyhrEjucvEwum7YAzi/J0Jf
	 pUUuM1YaKdc19oWWtHM0CaCIv1R4w+8hFWbxtxu37HjZXodoSkVi/YlgApz8WpJc4KYHk
	 la7K9n6uQeBanN+PX6e2PGULApV+9LMVViKB170J0OU83NgqqV4YGlX7x0kj2aJAsXp2A
	 g81GLbNAC7WA3TaRUJU9imDTiMcSFsyEmTRxkqNTKlmFY8rMiX92zDMQ/fQp3clzO4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hYsKRyAF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VHBkaglQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36CEE606A334
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 04:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36CEE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hYsKRyAF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VHBkaglQ
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP41vpf419336
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 04:37:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ko47XU9o6cTJ9SrddcVCysKJk45692biR6eYA/k7le8=; b=hYsKRyAFhiA2pDNl
	+CA/nL4Qb61P8j4YntlpQMYbBrRVitwnVV2GD+tHo14Dhbp5jn7huO0uC4gtfPe4
	oOXtFnB1VBf555zk3RUkNiH416YXifkIbevxZpNlCs7pCowZULup+PxlK83Nig4p
	fA4WdqbMvdbnwz5Okiie4ZloxiAKmhomdgGF99qBVShgOGYrFgWZLvrdOg0BGtc3
	RtG8kMBuFb43hQxoj9q8Gy2eW6L3KXvFHIejTcyz/PE6AfIbyoo6I+YRtW/dwcZD
	Ytv6goQdMUIVUh4qpx2tgNAHb+9MUlYEE0HZSdbEx7hGGf115cWHlYZD/7Opu+69
	OSoG7g==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js1ndjdcd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 04:37:25 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b7ed723a6eso48871207b3.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 20:37:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798173444; cv=none;
        d=google.com; s=arc-20260327;
        b=F6dScQnMzWRy6NfpCXmgXlNuyJk1Sj0IbVD5KXkRkkwZLwy5Idu1vFasWabUNMRTzL
         RXehcJ6oMxN/vi9eZO80ypUn5E0HY8lV9x5mNlL5L1qfiEuSp2PVcWbn4fjp6zdFwk8x
         WSBkIIM02m9uvV0FJ1sPu359lRj29ih8rKWwSp4qdYTTITMedCmvYNoy67oyTSvBMsR6
         lmzen0U+VYyN1nHQNrib2DamvmvZCuz2vmPyNDQx0SfX0iTDHz5uGMoR1Mhs+CuSfk+H
         mP9CVYCAUBNSZXSeULLao4MFXZJCOLml7XNenqaENnhobAaqEPOnVQSvvgVoGmMX/bKO
         Q3Gg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ko47XU9o6cTJ9SrddcVCysKJk45692biR6eYA/k7le8=;
        fh=Y/M+h6JCAtLsmWQGn7fnwylNkIrVDkWIEUMQC9rI07E=;
        b=JoDJEHI2yYrLqwsyohhaPut9n8lbPkR4fig3tD9DR5HBLtmSO/K62sg89GwYdOP5Yj
         rW0HPK0Z5+zsZ4q1wzH/IqtV+sM0RXpb+lR7UG2FZ0/EBzSeluZhiVSPoNoHTaWiMaJE
         +6Y3Hsk9csLmyC9r3QavLSAPefJhepSyTX8k6MmBYzvDBpFYb4r1D5dgfC7abKCfxWk1
         6wT+h6GhU+BAuDVS8/ZBm7B2BrYgNl4O3ElOCDjL2rn032fxqkcknlkHCvuFwzKGbTr4
         Hl9Xrwlk6vKhvDbhEUQS9ctF7xlOivBzlfgKA7LGiBGwRlg/F9K69A2SK1j6AOe2kM9T
         6ViQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798173444; x=1798778244; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ko47XU9o6cTJ9SrddcVCysKJk45692biR6eYA/k7le8=;
        b=VHBkaglQqHHR/MKXJ+DkHg6CxUWT1l1Yi77ZBgYhFCMXO8og/nCJm2+ctk1CdPUUzY
         e0hcKEzQs+a66JiYLJkV26K0XoYq9VOHma0L2JbQM3dc4LoA61hSVHqTUUz0E5lqopK8
         vwq01R9pc0RB9WTsE9JlgEDhSpdTHAqbthcOj6kEToCTX2vez4eLvT3L02S59h0AJ3RY
         C9ceb2zmuWocZVGlzZPDaxXw39ddxdCp0f1lpUfLAXIfJ3YQkvYziWGycEhosDHi0PVC
         KKy8XXYGL3tefR3c4BZkvlgI/voNnR7YwQ2cWFCjYI8MreS1O/dm3BkyHVKpFzg0Pfe+
         xEjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798173444; x=1798778244;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ko47XU9o6cTJ9SrddcVCysKJk45692biR6eYA/k7le8=;
        b=vOyioYIVg396zMN2DNi3ONiJAEsQDTvcmk3WByFdXol7bk5u4ChNsDaKw6EeK06yRb
         U2A9rPP7jNSial+IQisdjlsyFOiJS8r0P+AfETBBe8mDsYpkB3j3ahbpyzqJ8AeWjd7Y
         gu0x83omvB1saXYHL927ruZ4fR3bVHl8CDuZ4vwyi78BS05X8vgoaqCiVnRrkb/ZrlKD
         F4kHFUQMOYtCixwcmiLYHqkPQYuy8qn/R6NOu/Bs7ntDjlKxBp8ATz5LpkshoSdzIyMP
         a9zc3TAOPFTapJi76iXBNntNyFKmKwRvUcosImx6659/aaLEHwDgJYTCjgnJQ78E7WuG
         026w==
X-Forwarded-Encrypted: i=1; AL+hErEC2voxvUJu1Dwwn29thhB1L848GO2oeO9Y5O724kwshQsVg1wchEI2ybKxFp5VsxQcsou5Qjd1MV2INWc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPLnIIGPZmY2pkLRc8fLe8/1qeDN+knGQXCAWYYJ7keLeM5pPi
	fKrVsiStPDhX6MOj3zvDU+iXU++LQQykRuHNcMvPQuu9sPMawV1op2iuAS5yocw6HbFH3DB/UGF
	UXz8SYCkirE67WfDUNkvVC1wNyPNJKS6AStKN7895cJ8yAEr8NRWw/5SqQNCS9c2GSWZ/t4Vyaj
	WA3X4cLQro/81dazc1l7xCXua0t7vPVjTSAm6P/qpQHg==
X-Gm-Gg: AZFdTZdShdJHylKpl63zx3l0HnTDcrDIW8+4/eB52PQrKSfkLs/rrXB2UJyPbfeDjCt
	j7FIMQYZBNiEsACJQT5/OdxlR41aZYOdp0p28uvqTk+rutXMY/YpS+Onu5/2YNw2H81XNnjW+3U
	/2ccGXMEkDDJQc3c3mysuKzEjsQz3i2bVQ2AJIoix0vSct4By0R7PXUN6F+93P/zW+3Zma
X-Received: by 2002:a05:690c:d91:b0:8b9:45d8:e09a with SMTP id 00721157ae682-8b945d8ec61mr5656017b3.7.1798173444556;
        Thu, 24 Dec 2026 20:37:24 -0800 (PST)
X-Received: by 2002:a05:690c:d91:b0:8b9:45d8:e09a with SMTP id
 00721157ae682-8b945d8ec61mr5655917b3.7.1798173444128; Thu, 24 Dec 2026
 20:37:24 -0800 (PST)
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
 <CAPTcHHR0ui0sPZ36uiuCZSi4kGDPsP2tjM1kAqwMByMGLXO3hg@mail.gmail.com> <ce631568-7a0b-4a40-a847-2b679b498495@lunn.ch>
In-Reply-To: <ce631568-7a0b-4a40-a847-2b679b498495@lunn.ch>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 12:37:12 +0800
X-Gm-Features: Aa3M54rt7qG41LBl20WI8LNnfQ62Em3Id8rcFtnUHewOF8r_sszO_JXWCgKbjMY
Message-ID: <CAPTcHHTj9TJ8XTLai1iNi5RH4VwzTn4mQgBsfSwnY3veMYDbBg@mail.gmail.com>
Subject: Re: [PATCH net] net: phy: aquantia: read AQR113C abilities from the PMA
To: Andrew Lunn <andrew@lunn.ch>
Cc: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Jakub Kicinski <kuba@kernel.org>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAxOCBTYWx0ZWRfX6vheZfOpc6n8
 8aoQJW6xL8TgK7nQp90nIJm84o1LKjGIlqnA4/OuC+Xl2vk2BYwdaG/mC58ElxOWIRhHOEEVRG1
 IWQ2+WJlcDUxNmfhAwZqtnoHDJBmXlM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAxOCBTYWx0ZWRfX4EDWFnkJOxP4
 rbfI663dLvLbW3baIeJL+dC8QN6bTduJN5bz92kr8wnmilxaUsOqz/9ncVMiohqyYN9PczZXgkq
 3MFuCQzBohJVv0xKfhfsJmXqLwYAeuKx7XInhvayCzpwlf3GHd6qSp61Q1iiJzaLYGe6E1laypt
 T3uOD41nYA79E6D4gOZC3z3SpCyH+psMhxZxWBGyLEaYs2h0PnbPorNMZcYN/U5bE5e3T/GI7yc
 Y99iriraz63TJYru5isyPi7ibkhME3fqu/sFHfD+W3XEDrRUvx/b8gReHfaHVAwPRf4e2aUaNMi
 iUf68tjLI5q9EnxsXB+fhKL6+/qdCn5ovq+Y/W6pHRXhK7o0VMm2h9qOu6PyA72DeBk1SezGoFd
 zi3y2mkuDEgV03VmIr1DJCLoKKC5sGoujchpEmb3dtfjNLIEoY38Q0LB5qE7PS+fHPjG7WWBzAq
 SFv0fMZZdcAjvLVtK/A==
X-Proofpoint-GUID: Ha_TNDwRKrgbHudyq8xmqLbbPn3xCNO_
X-Authority-Analysis: v=2.4 cv=ePqGH3p1 c=1 sm=1 tr=0 ts=6b2df305 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=Y9o8NqZQWh3uEnKIINkA:9 a=QEXdDO2ut3YA:10
 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-ORIG-GUID: Ha_TNDwRKrgbHudyq8xmqLbbPn3xCNO_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250018

On Thu, Dec 24, 2026 at 6:37=E2=80=AFPM Andrew Lunn <andrew@lunn.ch> wrote:
>
> > >  static int aqr113c_get_features(struct phy_device *phydev)
> > >  {
> > > -       /* AQR113C does not correctly report 10G in PMA extended abil=
ities.
> > > -        * Build on aqr111_get_features() for 5G/2.5G and add 10G exp=
licitly.
> > > +       /* The PHY can be found via Clause 22, in which case MDIO_DEV=
S1/2
> > > +        * haven't been read. Set the MMDs needed to read the abiliti=
es.
> > >          */
> > > -       int ret;
> > > +       phydev->c45_ids.mmds_present |=3D MDIO_DEVS_PMAPMD | MDIO_DEV=
S_AN;
> > >
> > > -       ret =3D aqr111_get_features(phydev);
> > > -       if (ret)
> > > -               return ret;
> > > +       linkmode_set_bit(ETHTOOL_LINK_MODE_TP_BIT, phydev->supported)=
;
> > >
> > > -       linkmode_set_bit(ETHTOOL_LINK_MODE_10000baseT_Full_BIT,
> > > -                        phydev->supported);
> > > -
> > > -       genphy_c45_read_eee_abilities(phydev);
> > > -       return 0;
> > > +       return genphy_c45_pma_read_abilities(phydev);
> > >  }
> >
> > Original patch manually set the 2.5G/5G/10G abilites for CL22 mode,
> > now it totally relies on the PMA registers reporting 2.5G/5G/10G
> > correctly in case of C22 access for a C45 PHY.
>
> Looking at the driver, the aquantia devices do often seem to get this
> wrong. I suspect this might be down to provisioning in the firmware
> blob, and provisioning tends to be per board. So there is some risk
> here. I really wish this provisioning would go away, so we have
> consistent brokenness, but Marvell says it is necessary.
>
> > It does not bring any benefit instead it raises risk if PMA registers
> > can't report correctly in some corner cases possibly.
>
> What happens on the platforms you have? Is your provisioning broken in
> different ways?
>
"PMA registers can't report correctly in some corner cases possibly" -
This is the risk that I can think of towards this patch, but I don't
have a different board with AQR113C phy (only rrd board is tested till
now) to validate diferent platforms in different scnarios.
But as Shawn mentioned "If an AQR113C that misreports turns up, it can
be handled the same way (e.g. by adding the missing modes after the
PMA read as for the AQR105)", then it's fine to switch to this way.

Regards,
Hongmei Xu
