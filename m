Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032654;
	b=lykPlLTyYksX3zariEFyTdUOZY3/XB3rDz1kCKbV4zoadXy1GDdQraCxFVaJ5Em4Bqz6
	 iaKWY0NC3flRknObI23hBmOx+qyM16bhVstZjq+b1V48RXZWRIlceeR0+x+t2Kc2OoQFS
	 kONUwXeSTvAMzfSLYQrJFlCqLwNdgWfuh3PQVXRw6Oi5Np3ev/1cnv479VFf1UySyB5lj
	 td40Imo3TsnZ3nI/5w7qK84w26ye1RTNuD0uUpFPwhEC9MG737U+myZHTMokNUZdMgqgB
	 Jn/+7VkaTQCWHVNxezcclxWEvyHUC1S4ae7MRCYouNoIbFNGaakoziA+UScNzHcmVBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032654;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iwdK30TshvHtw8ByYd5fURbU/tKyDgTWcaZG8mjsaSY=;
	b=eWKbSDYbeYb+EAlGD4YJc4uAgr30aNM0Wm+aIqFQDjcsR3PKetikqenwwVy5FT9TI1cu
	 L2srwAQ+Q07vINVwh53dbkCJW5R8B2a+/0QmxVXWj0ahkJ2gYVh8SzOOHK4X9Bzx/WQtv
	 0BTjT+/z2vMA946GRQQ4MGv8H1TnGUwL7cYTWR5nZQ49DuWAFqbcXuNU8+JxEQscjE2MT
	 +uM1VD/W5U1J+LEUwKlobRU3n/cZYX+fr3Y14eAFjJHM9htkjkDSOG/PtFwDdseMgSM2y
	 Bba5c2ThfP+I4AqsOPHuwqpKpaCROne6MJNplZhog41dvJdtnvhjG7c4PY5b64K8qQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PavPgwJY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="W/dBP2u/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42D67606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:30:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42D67606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PavPgwJY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W/dBP2u/
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNCaInt1458450
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:30:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=iwdK30TshvHtw8ByYd5fURbU
	/tKyDgTWcaZG8mjsaSY=; b=PavPgwJYX2X70w1G2pix5r+If7xPfyRC7gJFr0ix
	kGsy0QchFywrAjwnwDKNAU5KOQurzS1FvE3E3AtOOqTVAUxXCzK08KS08I62gAvF
	M06wqdvLHZDxdeFAqRjH3tvq1jQrZWPjoUuepxXSC97D69Qu5Vr7WBl0U3Yskouo
	RDEugy/SL5GZWmi9J1FBmwidjGbEzZaFt0rEm+8iTXS71/ygJaK95HYJ3f6G1C4r
	cVay61kBp/VoTQF4wVBXUNHX9Fy3ZkxDZCSSA97lRT2MUySbs7Uk1LVsANt3gV/W
	hEQHSjbHWMUBDbtgTxmOS9AHVOg5YbKxdRdYpWrO1liapg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbcegw3p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:30:53 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38aa9241cf0so1207641eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 05:30:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798032653; x=1798637453; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iwdK30TshvHtw8ByYd5fURbU/tKyDgTWcaZG8mjsaSY=;
        b=W/dBP2u/8ZXrDPAuzv/UisCUuYInad29W3xtS0Y+D3upaRxVjmIdFKDIr+0h8WDI5v
         c/rc5euBb99qMV3CLfsrHrVukarsRLUs0Qh7SBKRV3CuX+wxApvPwGh7ssEEd2Yt+nN1
         vjm5RlohMwozyw8VgBFSWV2mjOj/DSRyrRzUACjKu0H5Ej/Jkev870HqlRn/yapf1sgd
         gl9+cNqi8E8KvDZPfdj9shMDefrF/9Qrkct67QBlakvnyzommIK0UlSCZbXcNLM936sh
         WkUyjCjat2EDw9pCHE/EPeBAfPDRPZ03Z22/snh2HPmxgXBNoZbw5KP08cOWoryi5Oun
         IEDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032653; x=1798637453;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iwdK30TshvHtw8ByYd5fURbU/tKyDgTWcaZG8mjsaSY=;
        b=l0VGjb3cZqyee2hfYey90u4ww/8BTrVeSfMglzjF1TgsMG2+ReT5E30hHmZzbmBi3G
         eiBkloA70Mbo5yhJmmHxUsTqbAEUAoKDvl3Im60LmIYkZDB4xc0zwIjQ3HRS0YYdMNnd
         0a2stn0kf6E7nPoaDRQ3ZEdg9qqrynTjzKRfDM9CehT/oGoj84OaxwiNU413YMyYRxeM
         6U2SN1jHfrGWsUcS5+dkehi6lVRbPzoFS1Ro/vK33VBUue7Wvo32dNjOb0LgG7U0+oHL
         pTW7/HWiS2hUzeid3AKUB8VBOIKy0RP/rpzBLVkeuTD7bRuGLKSHwaFKVHZnn5Pj2/gr
         gBGw==
X-Forwarded-Encrypted: i=1; AL+hErHtAxpx2qzbqcVP6E6PLsnfNfAMCGTdltwuJ/cijSpWgxd6nrYdCPpShSwArf6CGHy9hnQVDGdpyzzt1i0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHq6iom3PHzCPBXw4YlZW2s5DjUM585SeieAycYmhH2WZBgBBEq
	ilgPsckVBP82akUEnKonhXh6BvVZZPgs7AW3E65IY5HcuFqm8tfNzhd1Xg6qrbK8aGTBf+x9KpO
	aBZReBi3/cQetpXuG9F8nuY1eHfZ5+CsvonKxbIkIfq6B78ITRlbl9YMRfompTJ0A1y8=
X-Gm-Gg: AZFdTZftSlnqaJ9TKVX4pEDD2VHGm5mxk/c+j0unzTaVleoibaslBpxjN9G9M8Y9Wyx
	+5sRMR6hZmiw3HP5bgr2j2JWQBhZQ9zxKG/RUEkNna2jB1H5NeWmb6N/XaulH1TYzG8/CxZ414S
	77gPcHbq/edRohSdx8svMkFkRiy9oYvDnHOYm4kNSBz1cnbDsSDT6V+fWOs2Hmtd2n/g14AAzmV
	5xDJlNHI6vQhv+QQIP0IZCh8g31yDeoAfUIUFoFDWVc3v1QBdyYyHvCjv3uMRSRQcNaRDNV4GZ9
	v749ZktfM4vEeI3E2s/Nt2var9UJDbSwdDdLkmev/7mDAha8Qq8xLiNfy0VN/SEiTby74AoRqdy
	OOEUYckfYvq/GvoNQG9Nz7uwpg6CeAC9LuxJyMyGZX8DvNnY0QxqlxbESeHlQU1T3GbgFkrDopK
	JDd2orwr6b1EbpUlvaPTJRsAW27A==
X-Received: by 2002:a05:7300:115f:20b0:36c:a3ae:936e with SMTP id 5a478bee46e88-38ad4a4aeedmr6640085eec.5.1798032652483;
        Wed, 23 Dec 2026 05:30:52 -0800 (PST)
X-Received: by 2002:a05:7300:115f:20b0:36c:a3ae:936e with SMTP id 5a478bee46e88-38ad4a4aeedmr6640061eec.5.1798032651878;
        Wed, 23 Dec 2026 05:30:51 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm40720333c88.13.2026.12.23.05.30.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:30:51 -0800 (PST)
Date: Wed, 23 Dec 2026 21:30:46 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v6] net: phy: aquantia: add get_features() for
 AQR113C
Message-ID: <ayvNBqAKpXgtSYtk@QCOM-aGQu4IUr3Y>
References: <20261104-net-phy-aqr113c-fix-pma-capability-v6-1-d6d4718e45e3@oss.qualcomm.com>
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
In-Reply-To: <20261104-net-phy-aqr113c-fix-pma-capability-v6-1-d6d4718e45e3@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=Jb0pPkKV c=1 sm=1 tr=0 ts=6b2bcd0d cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=bDIzALO1IsuO5KxUeL0A:9 a=CjuIK1q_8ugA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: 9mPQiuNMFHT2nMFKiPMvm0MRpqoGYsRF
X-Proofpoint-GUID: 9mPQiuNMFHT2nMFKiPMvm0MRpqoGYsRF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA1MSBTYWx0ZWRfXyCGXhMsSc7M8
 7Xbh3AqSVzxGDAh4IdilTz5qtbF+dRRRiIKvSl2p5lLQ5te0nJJL4BYgquPSknrGp6nwurLHsZf
 35uwTd1ryvr8VDYSoi18muTSDyOg+/c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA1MSBTYWx0ZWRfXzGKZkF9xuN51
 MOQ8VLCdcvJbsODrNN+nXmXiFA+6zpn8LZcD4j+m4223ndj/cYbVZq+Cip/GzVkK5dWItQbz7Nj
 g0heK1ctZPr2+dW7n40ezRd8BNRvgiTRD8opvBJxu81Zxd+tBggMGnRD+v+J74BIe71pSCZ3W1l
 MGNZKKKZSLwBQixH8zgUDV9W8DUq/WC6ax6wn++zCF78650B7kGD901ndggDh0WkL17J7E5P4Nw
 jONSxjfD7QRFMTcg3HopeEAwmQxE0+BdC1d7u905BGKReeeAaX5UnUqqpAlPWBP7UqvFaiUUUV0
 a8kH37e+2g0WItOUyRTCDqf5CVcDyYXC6BZdQKF4cDBg59AWz26ktRxwBtoIagDuGdhfsHYKkhI
 5ujTetPYt/OMdraankFTD3eSUVuUX73RKiM4dLTiMo+uUAcNQ1R9+8oPQFqvLauHJk3+Xw2U/e9
 IQaLpVa8Ed82z8kxtGg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0 priorityscore=1501
 suspectscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230051

On Wed, Nov 04, 2026 at 05:59:13PM +0800, Hongmei Xu wrote:
> AQR113C does not correctly report its supported speeds in the PMA
> extended abilities registers. Without a get_features callback,
> phy_probe() uses genphy_c45_pma_read_abilities() directly, which
> produces an incorrect supported mask.
> 
> Add aqr113c_get_features() that calls aqr111_get_features() as a base
> (which uses phy_gbit_features as base and forces 2.5G/5G that the PHY
> misreports) and sets 10000baseT_Full explicitly since the PHY also
> misreports 10G.
> 
> The AQR113 likely has the same issue since it is a closely related
> variant, but this fix is limited to AQR113C as that is the only
> hardware available for testing.
> 
> Fixes: 12cf1b89a668 ("net: phy: Add support for AQR113C EPHY")
> 
> Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>

This patch is now in linux-next as commit 184ee52965c3 ("net: phy:
aquantia: add get_features() for AQR113C"). While bringing up Ethernet
on Qualcomm Nord RRD, which has two AQR113C PHYs, I found that the PMA
abilities registers are fine. The missing speeds came from how the PHY
was described in DT.

With a PHY node that has only "ethernet-phy-id31c3.1c12" and no
"ethernet-phy-ieee802.3-c45", the PHY is created with is_c45 = false,
and without a get_features callback phy_probe() calls
genphy_read_abilities(), not genphy_c45_pma_read_abilities(). The
Clause 22 BMSR/ESTATUS registers on this PHY only show 100M.

With the PHY described as Clause 45 and without this patch, the AQR113C
reads:

  1.8  = 0xb301
  1.11 = 0x40fc  (100BTX, 1000BT, KX, KX4, KR, 10GBT, NBT)
  1.21 = 0x0003  (2.5GBT, 5GBT)
  3.20 = 0x007c

and genphy_c45_pma_read_abilities() reports:

  supported:     100baseT, 1000baseT, 2500baseT, 5000baseT, 10000baseT
                 (plus 1000baseKX/10000baseKX4/10000baseKR)
  supported_eee: 1000baseT, 2500baseT, 5000baseT, 10000baseT

The link comes up at 1000Mb/s with EEE active. Everything works just
fine per my testing on Nord RRD board.

Hongmei,

Was the DT you tested with missing the Clause 45 compatible too?

If so, I think this patch should be reverted. The callback works
because it doesn't read the PMA at all: it uses a fixed speed list,
which also adds modes the PHY doesn't report, such as 1000baseT_Half.
Unlike the AQR111 and AQR115C callbacks, there is no PMA misreport here
to work around. All it does is make a DT without the Clause 45
compatible look right, so that DT never gets fixed. No in-tree DT
describes an AQR113C yet. That said, I propose to revert the change.

Shawn
