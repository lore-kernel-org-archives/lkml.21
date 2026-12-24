Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075339;
	b=iknO0E6QOIrJgTpjWvW6gB0kBc2OCj2RHu/D1wofcXzocWd5vArWu1tlNOaVrpqnHRgn
	 TYT8AapvsO5+SU5XhcgKlyURd1jwBg4RJqGb/14NguSVRPnULeo44S4vFEwGpOrGuRfZU
	 /jVv2zItDlaqnerSLF4FVc0EAIQ1ZyoMfDtVWkEDSt/4L91bY70/0oAgZJC9MULRC1AWI
	 xqQPMFeGAr5NRxxlYbdFt5IV6pdv9H72BTJBPrTHLQKt2u58iTgl88i8rQ/pX5CUw/oM+
	 KeepWxLWPKhu4XaPDrTb2+Hdyl9nmj6B5fbowvGfEd+PdeZTdR4Rv0C9VO6NISIdPZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075339;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=q1A5Y3HzDZDjH1D/LvxwJFrELJdnMndnVcI+qCZDi2M=;
	b=ko23wwVA9XDf3xrxPh8QdXejsj0DYEkkrxAOM4YHILfTkAv2dDVy17maO4IYPls/o8Iy
	 S85ruBAI+GqT5iEbjIK4YWq2M95y3Q2AOpUhFGb8uQjuvZrbb4/lKYLlxe8jaezeCp6LI
	 B8oI0ooNNOWevyHIqc3YkEBi5If5TqT8aBhGstNBa1cwx/XvSi7Ir1Ic6TYDgDM5aubHm
	 8ii7oxmjtepIXGqKajCaI0/hIMPCfqz+m5ev//bkpqzhUfT6h+WA051T1ZVy9lBcKHEUd
	 0CW3A32zK0x0YesholYVZhl4tHPnK0/yOTjcASPBrcBwjCWjBEtO/OVwNCYp7wH0q4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ctgF6QDT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G1Qq+u2k;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88C84606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:22:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88C84606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ctgF6QDT;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G1Qq+u2k
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNJLnwd3697161
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:22:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=q1A5Y3HzDZDjH1D/LvxwJFrE
	LJdnMndnVcI+qCZDi2M=; b=ctgF6QDTnZyFvO21ASrS0y4ZAkKo+SFZz6mKMS6p
	QmwaOrQCdChTG62LMqXkDiJklU8avdluUWvnR6ZISXa7BIsZaFXujmd+9OJlSWAj
	XHHCHZOxDMxfDSFA6/ZuYZmDb/PKxutB0HLaVwgYxHlpEJvvmEoexAZbRFt6pnf7
	PSNrJmCQG6Kji4kClSSnbq8V78UFUB1zYgLa51QpFTfcElo3ZPsG6m/XA3aFc/OT
	HxXs2Mp6YWE6rcEC55Y8XiP/ZK9eqKff8RAuA33rqJfYXi9bTtVS3wxyYpsjZIGb
	l219hVWLQC8RhzQRpzc+LO8TwloQMyWPuIAe065Hst6Xfg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr9stb1y9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:22:17 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33713e5e6daso3276107eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:22:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798075336; x=1798680136; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q1A5Y3HzDZDjH1D/LvxwJFrELJdnMndnVcI+qCZDi2M=;
        b=G1Qq+u2kx7WceFX2GjcCkk/IFk8R/YbbCfFrJlkH86CKBpJsuz/KXz1hvA4Mar8bY/
         X6obxs0Iw88C+bu4u6yADXLhE924pjWBvH4SBVheXRqXk++qOnOp4b83kVStv5rty62i
         ROdPGNIBt9W/Q5AQ0Av+mjtO/qGIgDNcuz/sRnaEZUqMs1QOygg33VluWpaApHHMsMPG
         xNbrrcb0ePA7sl34180+DinaqThK+AOTUDx1K1rdoLVrMBWWr3RUUVT0RJ+KGAEfsyAd
         S7z/8C77rUo5jAjc2LdZMuyYXCvOoOUHOKRhFUMHmznENhiIEIIMLddyqw/MLXPQqhGn
         UzWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075336; x=1798680136;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q1A5Y3HzDZDjH1D/LvxwJFrELJdnMndnVcI+qCZDi2M=;
        b=Jz7vcSoAh7mFnLV+P8xSLYWCeZe9sduklevU6f3kQThE9xl04zyGdNKtLcho8i00fF
         gPI7K3h/ROYZL3vso/ROUvCIeM/riNXkjDs+sdEHlADvjzXFU4xrCgqtZpipJWjMJmQm
         iHWus/d1Cxt/4slTcGftoJ5RI9PjkB+V5rO2Z9VNYuec5szTtd62dTaUQkkAO9kNBVbE
         UZU4hgsDLaLcfQXOstduxP9r5cfwL1NTFDOvOo6MwuJF7Yc1cxZ4WQXWcAfZaqHlkjwD
         sh56IIMuFzifziHQhNcAV3BJp7qFGigpE1v6kFqKuCaNCYMejtGmzLANWkbxaCW/my8b
         Tecw==
X-Forwarded-Encrypted: i=1; AL+hErHs5hxMhRi7GIzkfzFH5Brk1YY42r0blgufQKVmC7FDgakgNN53P2KdSmKuo/El6q0RJYWOAyn/hl0gUec=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbo85kLST1W0P20XE9CB6snobXh17PrTpt+nI35QUoCtlsVDei
	ZRNP3tASa9qpxD2p4QL8OKtX5eRtZtuGV6swvnyo9TiAnlkoFQGsrcL3BrZimprtL807CXSWPvh
	1/2m192je3GTCGMwu0naMWaiYBoRtJkAgadp91i6XDF1JH3d8LH98PNVAIP5Ra8izaG4=
X-Gm-Gg: AZFdTZc6o8S1uzlOQKg31AvFThQOlk3EnmiMSgGVU9RKjDrr4uJaigj5y0eCO/HryL0
	pN70e1ey2lp4BF12qyj+D87qiq6HHSycbtWfhmPQ/ea8kixPJkLosnDV8NVAu86mKbSOMmVX8Nv
	8fQw5qG52drEBf53LHHq/+tzVIJBWPSptPRSw1/rf8vSBjvteYChLm6QfH9Dvc6FideLOCGUqNp
	w2qBDbZCvQ3Nciq8BpvXaECnvuVQ54ovLwFklHWNHHN2W+Mrys+uvvkdgyg8QDEqslGg+3xw+bR
	Nc3+T1ouMyqom8yPzJST2jfJArxnOo4/4m2qPxXCPEia8mgtzf+44iSFFsWxqTt8u6F2sz2THIe
	GIVxYeyVCl0g+dkZMz/cfNxCh45KO9G5ItmHXVpTf3esdcCkgI1f5UGmx/+ZrHedoZe4DDCEOQi
	L+Dq1fCDBOKsU70zYNx16tN99fcw==
X-Received: by 2002:a05:7300:d0c:b0:36c:a154:db1d with SMTP id 5a478bee46e88-38b181e7639mr9711100eec.4.1798075336212;
        Wed, 23 Dec 2026 17:22:16 -0800 (PST)
X-Received: by 2002:a05:7300:d0c:b0:36c:a154:db1d with SMTP id 5a478bee46e88-38b181e7639mr9711072eec.4.1798075335691;
        Wed, 23 Dec 2026 17:22:15 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30030bsm49393405eec.9.2026.12.23.17.22.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:22:15 -0800 (PST)
Date: Thu, 24 Dec 2026 09:22:10 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: Hongmei Xu <hongmei.xu@oss.qualcomm.com>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v6] net: phy: aquantia: add get_features() for
 AQR113C
Message-ID: <ayxzwjDX3_o5HUJD@QCOM-aGQu4IUr3Y>
References: <20261104-net-phy-aqr113c-fix-pma-capability-v6-1-d6d4718e45e3@oss.qualcomm.com>
 <ayvNBqAKpXgtSYtk@QCOM-aGQu4IUr3Y>
 <1a074978-c969-4c32-bc1d-f003a60d4cab@lunn.ch>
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
In-Reply-To: <1a074978-c969-4c32-bc1d-f003a60d4cab@lunn.ch>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAwNSBTYWx0ZWRfX+uPJK8kcC4Bj
 0MQlr3RUuy1sTJUXfOQ/QEbiGDBqphQmRBBhFUElf9VcqyPxXg7v8U8i1h9ZzeZi1UtgNTSIJzy
 T2jIS8xs88ESG7GIb2VplVFtd0ZoqbA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAwNSBTYWx0ZWRfX658DN9lZBgOn
 IAClnLBFMgyBKyhLo6X1I9K+5txGzR0hUSPTTHKhs+N12t3w+xnfpvfalJF/9pTGHt9MDZ071S5
 AOX9+Sx+BjQUZAkxks1ijY96ZkbCb783veGCf7InV3xankRtc2tHl2Cn5ACpzFSKFSwkZXyki8m
 hvm7eYmAprmAF+4xHx5ViSv5xwmNcG3OGrO5G839if0ycT5Vn9GVCSLNvzmQQEAwl1UBiUsvqDy
 dwrXixat0k6zmVyM/DZzRos4E1htQaelUypcgupkirweF9qIxArvbQ+butpg1xc7wqr0PnUOxmn
 hsvDkMywR1VMZ7EPelRkd+PBmNy5OVvDTFkGBWU+wTa+qxtVkP3jexoU4h1R53/8QHKGv2NT7se
 CXkBahPbkofXhbV2De82xqqy3rYGy3TT72WnC+lnXGoDqkYMq2qKAQUEA0uLyyTkwTlTCQ7FrFa
 g8PXn1IruUa3Cs4qcyQ==
X-Authority-Analysis: v=2.4 cv=Tv1zFzXh c=1 sm=1 tr=0 ts=6b2c73c9 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=-_yWzujpupmUxWy8zYkA:9 a=CjuIK1q_8ugA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: 9l_p_8PgA4YRtjkrAZTEboqUqZ6uOBra
X-Proofpoint-GUID: 9l_p_8PgA4YRtjkrAZTEboqUqZ6uOBra
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 impostorscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240005

On Wed, Dec 23, 2026 at 11:33:20PM +0100, Andrew Lunn wrote:
> On Wed, Dec 23, 2026 at 09:30:46PM +0800, Shawn Guo wrote:
> > On Wed, Nov 04, 2026 at 05:59:13PM +0800, Hongmei Xu wrote:
> > > AQR113C does not correctly report its supported speeds in the PMA
> > > extended abilities registers. Without a get_features callback,
> > > phy_probe() uses genphy_c45_pma_read_abilities() directly, which
> > > produces an incorrect supported mask.
> > > 
> > > Add aqr113c_get_features() that calls aqr111_get_features() as a base
> > > (which uses phy_gbit_features as base and forces 2.5G/5G that the PHY
> > > misreports) and sets 10000baseT_Full explicitly since the PHY also
> > > misreports 10G.
> > > 
> > > The AQR113 likely has the same issue since it is a closely related
> > > variant, but this fix is limited to AQR113C as that is the only
> > > hardware available for testing.
> > > 
> > > Fixes: 12cf1b89a668 ("net: phy: Add support for AQR113C EPHY")
> > > 
> > > Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
> > 
> > This patch is now in linux-next as commit 184ee52965c3 ("net: phy:
> > aquantia: add get_features() for AQR113C"). While bringing up Ethernet
> > on Qualcomm Nord RRD, which has two AQR113C PHYs, I found that the PMA
> > abilities registers are fine. The missing speeds came from how the PHY
> > was described in DT.
> > 
> > With a PHY node that has only "ethernet-phy-id31c3.1c12" and no
> > "ethernet-phy-ieee802.3-c45", the PHY is created with is_c45 = false,
> > and without a get_features callback phy_probe() calls
> > genphy_read_abilities(), not genphy_c45_pma_read_abilities(). The
> > Clause 22 BMSR/ESTATUS registers on this PHY only show 100M.
> 
> Many PHYs which can be discovered via C22 but are actually C45 call
> genphy_c45_pma_read_abilities() in there .features call. This is more
> robust than assuming the DT author added the
> ethernet-phy-ieee802.3-c45.

Fair point. I'll send a patch to make aqr113c_get_features() read the PMA
abilities instead of using a fixed list.

Out of curiosity, has a generic fallback in phylib ever been considered,
e.g. a driver flag that says "this PHY has C45 MMDs, use the C45 abilities
read even if found via C22"? Or is per-driver get_features() the preferred
way?

Shawn
