Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609865;
	b=ZOngwF2Hnk0H5jgzNEXHp7dZ7wrWHN2QZsz+DXT3+f5ewwJHoOclIfmIfxV5fJCwdcRm
	 rMrklNGh95/2gcJSGbggQ2TkWZXWdfR+DUhX7P0dAbldXERU3SSFxtXscVt3yKpNWZCt6
	 6sLdoaeT6junzm1VXMsH6icIrjT+WYmcI7MANDiy+l5FivLd7WyORNHV/juZ43xQuAaE/
	 IlQ72Jea3yOR8+Lx4FIWdfEwWmsCM4ERwspGMqzFxjG6DVRx+hSgwxqJSKqgR5aZHKHgm
	 y2Mh0I1BX2xK2I+oGMhwC617k0pzHIUFsDTpj/dCg31+yry0qCKDZsFhYHXUzmXpvHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609865;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OS3RaUChrOUs/v5hdmNPmaPCamWJjcVqzaDE0SfgK2A=;
	b=Wz/Qq7o0tdLO74TrcDqmUQDRv+CFqx/9O/7TCfDy/XnZw6QFlmsO3nxeEYNAR8+AO11C
	 tgMzq2EcYEMvOw5zgT0TOuVOrYD3nQ9LBfO60UOc2tDiSMsJQomFkvwTXQz1PE/QO6Vj+
	 WB0z1BHJOmaAdgWBBCZNpmyFReOjJIfYl0fvzQda/xZFF6x5soaG57mEyqO/3YWaEQpp6
	 tjut5MVcm01dyAFtlMLNR6ig5Ukdg0kOkn62EAhzHm7+hWfLapVzLdppqYFBZb1lxBagd
	 aYI9JY/o7yO+WyXrPR/957UKnFncKEwxnH/U9XOCeUgpnjtH+WWfxJGcFDk0wFltaSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="laikPO/C";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DcEQxR5V;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 782EF606A685
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:04:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 782EF606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=laikPO/C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DcEQxR5V
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFu6A53035175
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:04:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=OS3RaUChrOUs/v5hdmNPmaPC
	amWJjcVqzaDE0SfgK2A=; b=laikPO/CYr939XTt931PzGfwzGBKmRzF8j0qcxIY
	/6zJ7x0S3bi0G4il4FxTi1IzdsX8B9Vej56CzcIcSvvKbq62Q31scLZQoWVIghbS
	KSl/NkxhDAIUobWSMxgB28Ah5DN+bZjSmMv/Atcqw5dDZ5i6Bnl5YU2d7ncRjSIi
	DNBEbCGibpgIutKZQxOz++PYGfbM5Q+UBr26BDP4qfOaxBkpwH8zdEMUDm43SY4a
	QJet0yeepttN8Xtaw0o8h+nGOgMXOeEYxYhCJdhT9QGSSw/D4/fBt/pL/qtqJc2U
	8B/Ikk06S5suaRM36pWRnbU2nMWOfJ8hV9YNR4iTPdmljg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp2byg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:04:23 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f20fbb4420so10872265ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:04:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797609862; x=1798214662; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OS3RaUChrOUs/v5hdmNPmaPCamWJjcVqzaDE0SfgK2A=;
        b=DcEQxR5VPlLSxiUzLcA5n62v5CrCkY2rf7aC4UH3UoG12sgT8YS0/dCEftnk6YHPeN
         fJt4Nu5UDbWWpadV+vbHOvMGH2tGG4ebvIwpb1UpmTagVoCE31qoQPeuLrnM1QWqHmz0
         CPA8W1UFNcgGfuCouTTURGXVGSvuqYObYeej2J5n3bMs4VG8SAUHsxURFfcwSZzZnLCj
         WLym36DZG5m3Y9LOpqyMhbFrfjuIMA85lpC5VRy+KmK9GM7Vv/3825aMmPl5Cvm3GZBe
         NsBeI2R151pZJ8TBHeHvBiIP6Z5Zb76Y1QcuomH6eXjp1Cxt+cvUP6eMEMbBa8IFihIb
         GPPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609862; x=1798214662;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OS3RaUChrOUs/v5hdmNPmaPCamWJjcVqzaDE0SfgK2A=;
        b=rYZleEa0utyX6C7Bq8PJAVh+Dp+eqH8mIJSV8yL6FGtJJNKEieWmAZbolgFV6kgVYH
         fRBwxHZD+grWNBvakNP4bmb+i/9Vqqki0JwTlzcS5yyjUGwMdYLi7x+TZBqpQqTI+2HS
         i9DI9CjvjVUimmD/crbl1rU0/1OJqAF31QWz5+91XY2q2A3h248GJT8Y+KH8XMtT5r0T
         nqbnuFru6wnGVDUBmZsvuiPtsl3JSZ4CB1Mb/4kXpr74/mEslrinbyVhbeAxbix7rIPm
         Hk+0V464lu5iqh7v8IU9ug/v/AbHJkJaC1d17flxaEt62PXHLDoX0fzZrmSGiyz/ROTX
         aGgw==
X-Forwarded-Encrypted: i=1; AL+hErGMX4GvrlPEUv8ZMjgZpX+iYGWMEqoOhPHu03MHTk/UsdK4XwLC4rEHQLbZcmB02xx0zBQh8OuIBqkUhDg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+5Pzlil8GocMJpQSuGroQyrPabScIwWzGXKwMYFxuJYVW5E18
	OzDdT2ZrJNJeo+jMHK30n+fM0PAjJgUaMGL0r5DH64ucq9hxZYZgSVg8Mmv3UYrNbpq8yrauv4z
	XgHpsVGldI0frZyjty56iRQx7wCZ7rQ+7St9Bl26hvPlMPkMBbcGY95bRBNo/K1UHhjY=
X-Gm-Gg: AZFdTZfzqdAmGuEOX746IN9WHv8bcXj7aAhcY8Iuir/QIQLnuBwEX3eXzPNbhqOjFCC
	aPDflgbsEkjwq/9KdsQLDMk1l3NpbHnmRXNOtHvG/P7yOnsceqcQ5JpH0JGPfUsgFVwg7Os+sfF
	4cDZ8dXkLFtsvnq4iF9ucXTnWX7vK3H6r/rEsIm/cB5YrvKFWFdk1Lcp47umCf0yfeVb3tNHMIV
	d4+zQ3f7aA5PD+iu486E7NyxwzCYmsMh4ThdK31p1WgEUlzfZvZyM7zJfh9E8dQXGu4L6eF+f2I
	lMIik+DxFfJWjLkpAC25gQuDg0vIyecMQ9y9y3RTe8JOsIoFMMr5tlSGjuCPhK8awWGvBivAGnI
	BsfYGAA5DHNC5C2qynYorI7koTg44JXtP6rdo3aFCj1huQWrsVMLfIVuWb7+rNqm7/4s8vSdz
X-Received: by 2002:a17:902:e014:b0:2f5:3937:e5b1 with SMTP id d9443c01a7336-2f58079f21fmr2048975ad.24.1797609862215;
        Fri, 18 Dec 2026 08:04:22 -0800 (PST)
X-Received: by 2002:a17:902:e014:b0:2f5:3937:e5b1 with SMTP id d9443c01a7336-2f58079f21fmr2048545ad.24.1797609861646;
        Fri, 18 Dec 2026 08:04:21 -0800 (PST)
Received: from oss.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e389csm103835045ad.6.2026.12.18.08.04.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:04:21 -0800 (PST)
Date: Fri, 18 Dec 2026 21:34:14 +0530
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Yijie Yang <yijie.yang@oss.qualcomm.com>,
        Yijie Yang <quic_yijiyang@quicinc.com>
Subject: Re: [PATCH v5 2/3] arm64: dts: qcom: qcs615-ride: enable ethernet
 node
Message-ID: <ayVZfgkJGkwC8Cg+@oss.qualcomm.com>
References: <20261215-qcs615_eth-v5-0-9866182bb24d@oss.qualcomm.com>
 <20261215-qcs615_eth-v5-2-9866182bb24d@oss.qualcomm.com>
 <a1894d6f-d310-42cf-9860-703ddbd60133@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a1894d6f-d310-42cf-9860-703ddbd60133@oss.qualcomm.com>
X-Proofpoint-GUID: BnGLtvE398wbbwv_9ZHWGr6BFrOy1d1R
X-Proofpoint-ORIG-GUID: BnGLtvE398wbbwv_9ZHWGr6BFrOy1d1R
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MyBTYWx0ZWRfX/qUvIIS7/0oc
 LN01/DiM0qVsLLimEuNlq4j6ww2QJl4DMpwra0ztYXt93ayvhvD0XcTb1VZ4qxVKqF5H8orQB3T
 b+kFcWJdsTNkxueab/i/4qBxero/bQ954bpfgizQc830mFgO5sI+Krb0EvXqp3zOqH5MuqE9Rpz
 r9AsVPZRyULuvPq6xQPGgb5gKBU6cCN80AAYR7w4TDqnQlHDgcF5cevfiRabuV/5dO5S6MeY340
 gfdOin1fzj0Iy3dWtWUmxYt825MAQdg8KGX611mdYeSl8wazb/uf/uL0irFsTLwIckTMjZIuu1z
 grAEopQ0q8En8pAydiHv7K0GscmmMfdf+wZ+hU6dlpkubRpWw2M0F6k+YqI6bYqsVdzN/6YrTFs
 BY8Byax0n618lhwSR/amqYGM6A5PDYkP0ihJi/3ShLzq0fnfVcbG7hnU9mPGkQqrCoXQHGaS3Vp
 nAQLzrLkpabnpXAnbCg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MyBTYWx0ZWRfX2imF/nDr7g4H
 h1LYfn1HKW5nCaJwDqumKP0pitKdbBBNsafnYQmn/cVEvlrtr0okOUXhTGEBNqGRhP4UI1Paxpa
 AH6hAF7CEoK6Vay0bDO4zhQBAT6103U=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b255987 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=fivwWKC0vpiR4hN2evgA:9 a=CjuIK1q_8ugA:10
 a=uG9DUKGECoFWVXl0Dc02:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180063

On Tue, Dec 15, 2026 at 11:57:34AM +0100, Konrad Dybcio wrote:
> On 12/15/26 7:23 AM, Mohd Ayaan Anwar wrote:
> > From: Yijie Yang <quic_yijiyang@quicinc.com>
> > 
> > Enable the Ethernet node on the QCS615 Ride board.
> > Configure the RGMII PHY and the board-specific interrupt, reset and PPS
> > pins.
> > 
> > Signed-off-by: Yijie Yang <quic_yijiyang@quicinc.com>
> > Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> > ---
> > Changes since v4:
> >  - Use level-low PHY interrupt rather than edge-falling.
> >  - Removed MTL config and pinctrl states already defined by talos.dtsi.
> > ---
> >  arch/arm64/boot/dts/qcom/qcs615-ride.dts | 48 ++++++++++++++++++++++++++++++++
> >  1 file changed, 48 insertions(+)
> > 
> > diff --git a/arch/arm64/boot/dts/qcom/qcs615-ride.dts b/arch/arm64/boot/dts/qcom/qcs615-ride.dts
> > index 142dafb04324..56a226906b6d 100644
> > --- a/arch/arm64/boot/dts/qcom/qcs615-ride.dts
> > +++ b/arch/arm64/boot/dts/qcom/qcs615-ride.dts
> > @@ -346,6 +346,33 @@ vreg_l17a: ldo17 {
> >  	};
> >  };
> >  
> > +&ethernet {
> > +	pinctrl-0 = <&ethernet_default>, <&ethernet_phy_intr>,
> > +		    <&ethernet_phy_reset>, <&ethernet_pps>;
> 
> Wouldn't it make more sense to bind the PHY pin states to the
> PHY node below?

I agree. For v6, I will move these to the PHY node, and also use the
ethernet-phy-id compatible in it (Sashiko suggested and its something we
already do on other QCOM boards).

	Ayaan
