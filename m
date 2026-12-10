Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.156.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918868;
	b=wyUBAvQ4tn44Am8R8GtF/pEovA9JyJJwFke7PXv2YclF+cATf8Ymg9O5ghegZKcmysHZ
	 SR0QYLHmO8pdVbgfFHUjh1DU+Zyrji3muOxOojNLNk/GG6kGjdHlo1nBCXqfxfQmEQJw6
	 Wa2IKsKuzT7jkFpGUlXyEbomoUVYKuvECe6qUCaeiAbjUuvWUlRG1o8KPU/yj/FUdvDsT
	 /29AdOjT+n2rWf14c1ltH/uTKsFO1gVxHgQAs2XWY+6jNG7VK3M7oIkusBbvhrfVaNpAB
	 aRGNVqfSba7ZMCl3vLUSoyZwnGBwN1LAcGZzsPCdtSO4OJPvR6s+TiZaLvQvTseHTbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918868;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=JNrPSZJS4o2bsnklDnCd6UwkIpKKRpqo/6+mvSuoWbU=;
	b=IbGNFcfqBZA/GMwdA8qCsrwbGiTHoWlwxbYjPbUgf/u2azgrHQx+luGFzfIEduVM2h1C
	 FurNkP2biN9iIdfqgXLAqW8QLicIT7B9wNUinWazaX+TuE5DQobwCono0/Ttf7gjRVG0V
	 Djw+uyxT9NEhDVcD+6LmLnS/uLyO/6Jek1t92AKliZzUBHAtojpDl0Zm8vkZcAw5rI+Vy
	 Hz/PJk0+TmBM3BOC1H8bfGszpm4R2bZRbFriqE4Dv9xFSpe2SK9c2L8Ejo2itkDSCyjoW
	 M72xkIryaos58Jv84BIHbQA6WiIOkMsdl1PTnV1oaCPzFqjxk6Pq5bh1phVrY+zzCwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=M8Xestlf;
	arc=none smtp.remote-ip=67.231.156.173
Received: from mx0b-0016f401.pphosted.com (mx0b-0016f401.pphosted.com [67.231.156.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DA18606A330;
	Thu, 10 Dec 2026 16:07:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DA18606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=M8Xestlf
Received: from pps.filterd (m0431383.ppops.net [127.0.0.1])
	by mx0b-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAFcZG009336;
	Thu, 10 Dec 2026 08:07:41 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfpt0220; bh=J
	NrPSZJS4o2bsnklDnCd6UwkIpKKRpqo/6+mvSuoWbU=; b=M8XestlfZugZTYZJi
	p9xXQpbeJgFb8N1KaER3Ka5JJt9W8bMO1w4EWT5kDhZ9NxC4TeRTrB/ggWmj94fK
	vrYYVcdZ2v05un//VKqwqlT4Ibouaz9NZgjwqI0grKm9q/jM9ZwNAlUqbDCF2y4e
	YpYbWZF5h53dgiSxDFRKPTMrffoQg8WwdVJXBs5PpKCUl4D75xAPhi4ih3zhpdKU
	f1APzGahSSAxK2WeIgdAjBh6m9NFx0BJML97FcUSag2kIJwIHzdYsfs1rcM075w9
	rP1SI8wc3lLcFXLCSqFrJM7PH1/hXHRBjUMYWJV4L3Ez1T8lbfmI3KjTU8qulzk4
	4osZw==
Received: from dc5-exch05.marvell.com ([199.233.59.128])
	by mx0b-0016f401.pphosted.com (PPS) with ESMTPS id 4jft5usd0v-5
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 08:07:41 -0800 (PST)
Received: from DC5-EXCH05.marvell.com (10.69.176.209) by
 DC5-EXCH05.marvell.com (10.69.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Thu, 10 Dec 2026 08:07:29 -0800
Received: from maili.marvell.com (10.69.176.80) by DC5-EXCH05.marvell.com
 (10.69.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Thu, 10 Dec 2026 08:07:29 -0800
Received: from nitinsj-apex-workbox.marvell.com (unknown [10.28.40.177])
	by maili.marvell.com (Postfix) with ESMTP id 35F163F70BB;
	Thu, 10 Dec 2026 08:07:24 -0800 (PST)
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
Subject: [PATCH net v6 2/4] octeontx2-af: Fix channel loop wrap in NIX backpressure handlers
Date: Thu, 10 Dec 2026 21:37:09 +0530
Message-ID: <20261210160712.2112829-3-nshettyj@marvell.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NCBTYWx0ZWRfX2P7Z4s9WdMYZ
 gV1zaboBAx9wDHyZ0nilFqyVCf0B3oNoCwn4Jp2U7CKr2hljKtVVqC+r0ebpImLRRzGjyKjyVV4
 eFp3rRYXhgdyEX62JXcAXCHC9AVxfugQkPlQkF/rSsPA6ixD+4F6SRZlcwGmOFShV65EkF7zi2f
 8/C2mXF5Ri9HFfj5gxPqDVPcQX6cCKEyAswT1BZ+NQyUyc8O8SMHrIvfR3rErxMRkqkz9wZh2j4
 ci+mWh/r66CdwGiJHsZn6movX8m+AJBh1HYVuUiJyXPljXQb/URnLr3Tt2Zh4RzuHE9ksUs161y
 DWBygnOzBqLO7rxGtg+9fsVGDWXr0YSnmLSa35Kzf349qKsRIqk9W3yFVeCm8DjPSY1Xii+3l6R
 Ehfo+UdiK8s+qNXSB0TFbtSMf5HPEwzSQSEb99UdvS89pra/DkCGXqx8hBVO5OV38O2ZRiVzVGy
 1yskH4dts19QRYivrWQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NCBTYWx0ZWRfXyDAwF6pJ903Z
 bJdRrFMHsgki1qED9L7EkjZzZ0A89lfBcgIFkQyVDJ+7uF7M4AKkHk7jAKBAMnQAOzD+Eo6Vgz0
 laiNGYf33IiYo/1HG18dhhAL3iRBF5k=
X-Proofpoint-GUID: z4Wq88FQ-EDwxOZAUdfX-Air_q2mvEVG
X-Proofpoint-ORIG-GUID: z4Wq88FQ-EDwxOZAUdfX-Air_q2mvEVG
X-Authority-Analysis: v=2.4 cv=RpdQvymK c=1 sm=1 tr=0 ts=6b1ace4d cx=c_pps
 a=rEv8fa4AjpPjGxpoe8rlIQ==:117 a=rEv8fa4AjpPjGxpoe8rlIQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=qit2iCtTFQkLgVSMPQTB:22 a=M5GUcnROAAAA:8 a=QNM_bcEOYEE_ldsdcOcA:9
 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

From: Rakesh Kudurumalla <rkudurumalla@marvell.com>

nix_bp_enable() and nix_bp_disable() iterate with a u16 channel number
up to chan_base + chan_cnt, where the bound is evaluated as an int.
When the channel range crosses 0xFFFF, the u16 loop variable wraps and
never reaches the bound, so the mailbox handler loops forever.

Iterate over chan_cnt with a counter and derive the channel number from
it instead.

Fixes: 27150bc4286c ("octeontx2-af: Interface backpressure configuration")
Signed-off-by: Rakesh Kudurumalla <rkudurumalla@marvell.com>
Signed-off-by: Nitin Shetty J <nshettyj@marvell.com>
---
 drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c b/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c
index 95adc50124bc..7d5d090df80a 100644
--- a/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c
+++ b/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c
@@ -611,6 +611,7 @@ static int nix_bp_disable(struct rvu *rvu,
 	struct nix_bp *bp;
 	u16 chan_v;
 	u64 cfg;
+	int i;
 
 	pf = rvu_get_pf(rvu->pdev, pcifunc);
 	type = is_lbk_vf(rvu, pcifunc) ? NIX_INTF_TYPE_LBK : NIX_INTF_TYPE_CGX;
@@ -630,7 +631,8 @@ static int nix_bp_disable(struct rvu *rvu,
 
 	bp = &nix_hw->bp;
 	chan_base = pfvf->rx_chan_base + req->chan_base;
-	for (chan = chan_base; chan < (chan_base + req->chan_cnt); chan++) {
+	for (i = 0; i < req->chan_cnt; i++) {
+		chan = chan_base + i;
 		chan_v = nix_get_channel(chan, cpt_link);
 		cfg = rvu_read64(rvu, blkaddr, NIX_AF_RX_CHANX_CFG(chan_v));
 		rvu_write64(rvu, blkaddr, NIX_AF_RX_CHANX_CFG(chan_v),
@@ -759,6 +761,7 @@ static int nix_bp_enable(struct rvu *rvu,
 	u16 chan_v;
 	u64 cfg;
 	int err;
+	int i;
 
 	pf = rvu_get_pf(rvu->pdev, pcifunc);
 	type = is_lbk_vf(rvu, pcifunc) ? NIX_INTF_TYPE_LBK : NIX_INTF_TYPE_CGX;
@@ -782,7 +785,8 @@ static int nix_bp_enable(struct rvu *rvu,
 	chan_base = pfvf->rx_chan_base + req->chan_base;
 	bpid = bpid_base;
 
-	for (chan = chan_base; chan < (chan_base + req->chan_cnt); chan++) {
+	for (i = 0; i < req->chan_cnt; i++) {
+		chan = chan_base + i;
 		if (bpid < 0) {
 			dev_warn(rvu->dev, "Fail to enable backpressure\n");
 			return -EINVAL;
-- 
2.53.0

