Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.156.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918868;
	b=0J1gaWqPSGmQOSdl53MKGuM0xAo4AB2EQVJSOF5PlQ8/bjUfPl3jyow5suR3N5j75Dry
	 BjzCS9YJYvhwZlFoPDoOKS2pTejeFnAv3sOtLq+KnPH95X+reqWWxl6kEi/yBfyO/vE/C
	 O431WNFujK52rVZ/AEljAEzXxtmzYO41dl1PvhtHAjES4GyITEIRcaBAJbTmbtue9V85/
	 UYeI+Fb7cSeFMoQRjB2PE1F5btf7/kFhD/RGW/ROhzfuvlmdnTOeLTKKDAbCp/io9BqFT
	 whIUWncfstzEWZlZmlEC2mYZl3W3gG4tHoquIydSTQ8rgfIkOAUhAcALbp/Haq9ZmbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918868;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=lnL3Vc2yr0h60pIJZtyTc1ACSsUQK72DlHduQkyvycE=;
	b=Vmb1XSQ/9A7scGgF+l/POtmIJBh3j5Z2WfTplwSYoZOHsAW2p7nnKbrnGHCj72Vofqdd
	 tcJcYYB7RMb53TD5WxV22/9wh9DpTGn44cvaZ61S4Z2/BPiw9YkdH+l0GxUpbAvrnQB4K
	 2o8kYrS2a5XBAsOHpZtO9mqxJlc5lP4m8AQXQNDvPGLx0ksWcQAy8SEq7oC3OsQ+ItWV5
	 HiyPt6gKua+yad3Gw6e+B0yNkeqslxkykyWgFvO8zbEu3GeGI8AJ8iJsVSdRnVCW6591Y
	 Vcw4F1ZVdyk5+VHWSY8DWX2emMmRwaI6LlFe3wBbKI9HRoIlRPuND1vd/7a76cMsbng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=heDA79uL;
	arc=none smtp.remote-ip=67.231.156.173
Received: from mx0b-0016f401.pphosted.com (mx0b-0016f401.pphosted.com [67.231.156.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF5D5606A334;
	Thu, 10 Dec 2026 16:07:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF5D5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=heDA79uL
Received: from pps.filterd (m0431383.ppops.net [127.0.0.1])
	by mx0b-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAFcZE009336;
	Thu, 10 Dec 2026 08:07:40 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfpt0220; bh=l
	nL3Vc2yr0h60pIJZtyTc1ACSsUQK72DlHduQkyvycE=; b=heDA79uL2yGMCDC63
	ubfJFm+qoipd9Oa2oIHXWfuDaMIw7jdC/yZwjEHC1158V+BXuZkDT0EkaPdUPBKC
	zfJ88gGehepWBoBlii1WBOj/ItiZQ4QyTtLzo7zIP3mqpaLZlnabKTcbwk8J4S1s
	LvhWK6BoFBWaznBREwuc/OW3ZqP6JS4LXOTXTKGHmSbkyWEkt8eG68vaT4G71Mnv
	ynRXeo+kJtroVA2BD+Srf2kzCCeLqrimCFrjK7Yp+badnwdwNOc+gignhLEblExl
	PWmEVr+PlGaS8zLqHELRLgOskPI9RPKtyvN/f6lE6cpNW6rgOD16S73WOsAhCnYI
	9PKxQ==
Received: from dc5-exch05.marvell.com ([199.233.59.128])
	by mx0b-0016f401.pphosted.com (PPS) with ESMTPS id 4jft5usd0v-3
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 08:07:39 -0800 (PST)
Received: from DC5-EXCH05.marvell.com (10.69.176.209) by
 DC5-EXCH05.marvell.com (10.69.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Thu, 10 Dec 2026 08:07:21 -0800
Received: from maili.marvell.com (10.69.176.80) by DC5-EXCH05.marvell.com
 (10.69.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Thu, 10 Dec 2026 08:07:21 -0800
Received: from nitinsj-apex-workbox.marvell.com (unknown [10.28.40.177])
	by maili.marvell.com (Postfix) with ESMTP id 60D123F70BB;
	Thu, 10 Dec 2026 08:07:17 -0800 (PST)
From: <nshettyj@marvell.com>
To: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>
CC: Rakesh Kudurumalla <rkudurumalla@marvell.com>,
        Nitin Shetty J
	<nshettyj@marvell.com>,
        Sunil Goutham <sgoutham@marvell.com>,
        "Ratheesh
 Kannoth" <rkannoth@marvell.com>,
        Geetha sowjanya <gakula@marvell.com>,
        Subbaraya Sundeep <sbhatta@marvell.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net v6 1/4] octeontx2-af: Check NIX block lookup in nix_bp_enable()
Date: Thu, 10 Dec 2026 21:37:08 +0530
Message-ID: <20261210160712.2112829-2-nshettyj@marvell.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210160712.2112829-1-nshettyj@marvell.com>
References: <20261210160712.2112829-1-nshettyj@marvell.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NCBTYWx0ZWRfX1p0GpRWiOgSG
 vjRCCxMZAgPy1RCVRCpwJHp/4zc4nKe2fc5gZVdqb3atL/JTvYsnxH5UPdymjHium+MgdFNV/YO
 c9AH+eAsdLGv9PIlzTa0fm90FegrDbGMBbaLzqwz8CcEguD8v0UraHc1cDyaLLqudYTP4fvJ1Ee
 M2Z1wDraPu/xGBvT734WWuZ/QKDF2b71IpI7flaf2Nja2ccQRzvp+ZHWlopJ6n2v/k1HrrhERfi
 0F4/5EDysWGIFuJ7RXi5OdlhoST0B7yC+mBppIpUGABcCTU9MC+7yVmM33A9Fs67KM7r4hM3r4U
 QTdSBoO3MTG5A1rWExU0EEYnJi75PuQ+hwZHkPoP6fxpXR1hHYmrF89Mm1mNoA5Q9GEGsnRDn11
 twkEj7n0uMX5MMHBheFqs+o/rQbafKGtLUc+84PxG5nipGNIpgvy776vddtms/GWtDWLJtIos2u
 1ttfuo75MYv6pgXMHdA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NCBTYWx0ZWRfX0bCbzBaiEvfc
 P0auDm8wOXmAzebh/QF5nsspLPuj9VKK0qzTrG4MejGKUBH6rmeW3qa08OERng/S/ztrKyPGLUv
 11TGLlYXRB6FLXt+lJ4/OxOwCseHFyM=
X-Proofpoint-GUID: c4xmODuzZzywiqiu_nHIton2_TiO5vo6
X-Proofpoint-ORIG-GUID: c4xmODuzZzywiqiu_nHIton2_TiO5vo6
X-Authority-Analysis: v=2.4 cv=RpdQvymK c=1 sm=1 tr=0 ts=6b1ace4b cx=c_pps
 a=rEv8fa4AjpPjGxpoe8rlIQ==:117 a=rEv8fa4AjpPjGxpoe8rlIQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=qit2iCtTFQkLgVSMPQTB:22 a=M5GUcnROAAAA:8 a=QmzDOgb7odQfaEXxvMkA:9
 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

From: Rakesh Kudurumalla <rkudurumalla@marvell.com>

nix_bp_enable() uses the result of rvu_get_blkaddr() without checking
it. If the function has no NIX LF attached, the negative error value
ends up being used as a block address for the NIX_AF_RX_CHANX_CFG
register accesses.

Look up the NIX block with nix_get_struct_ptrs(), as nix_bp_disable()
already does, and fail the request if the lookup fails. Besides the
block address, this also checks that the function has a NIX LF
attached and that the NIX block structure exists.

Fixes: 27150bc4286c ("octeontx2-af: Interface backpressure configuration")
Signed-off-by: Rakesh Kudurumalla <rkudurumalla@marvell.com>
Signed-off-by: Nitin Shetty J <nshettyj@marvell.com>
---
 drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c b/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c
index 199723d5ec94..95adc50124bc 100644
--- a/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c
+++ b/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c
@@ -753,10 +753,12 @@ static int nix_bp_enable(struct rvu *rvu,
 	int blkaddr, pf, type, chan_id = 0;
 	u16 pcifunc = req->hdr.pcifunc;
 	struct rvu_pfvf *pfvf;
+	struct nix_hw *nix_hw;
 	u16 chan_base, chan;
 	s16 bpid, bpid_base;
 	u16 chan_v;
 	u64 cfg;
+	int err;
 
 	pf = rvu_get_pf(rvu->pdev, pcifunc);
 	type = is_lbk_vf(rvu, pcifunc) ? NIX_INTF_TYPE_LBK : NIX_INTF_TYPE_CGX;
@@ -772,7 +774,9 @@ static int nix_bp_enable(struct rvu *rvu,
 		return 0;
 
 	pfvf = rvu_get_pfvf(rvu, pcifunc);
-	blkaddr = rvu_get_blkaddr(rvu, BLKTYPE_NIX, pcifunc);
+	err = nix_get_struct_ptrs(rvu, pcifunc, &nix_hw, &blkaddr);
+	if (err)
+		return err;
 
 	bpid_base = rvu_nix_get_bpid(rvu, req, type, chan_id);
 	chan_base = pfvf->rx_chan_base + req->chan_base;
-- 
2.53.0

