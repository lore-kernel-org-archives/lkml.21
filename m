Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796507383;
	b=r6xTtHnVK2FrP3nMAuSLPBDI721VMSplkmj/yITUjGL111npwRzwl2nDlrw+nkZAkREL
	 y6fm7GRYDSs/ahwFDQkvn+49UPx/xyd9i+RE8otXybLPeg6TE2PcK2RAXHu+JTaADlce3
	 p/XSg4YZoLhUqh8JHtkQllLO2IuA+SdqNX6Yt+Spw2kHTohEo9sWlDxnDqbQkUBdvxay6
	 itY+fEsrkTolrFP5KgKe8+G/QRjz5vieL+wsClqR4PfLI4cs/ZUZl5bLXwddsz36Gp3CV
	 dvNv3glDBqkLMMwWdihyuTFXSda6+FuKwEJcsxRDF7L1fXEPriOHEW0KdLUAPnVPafQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796507383;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4XNgsrSAOpb8egY9me+oIq5fNCZJeIqD+91vwaVCoRQ=;
	b=vkz5RYj/ejgjpRjo9/ETFUZTcdhvqRD0bSS8GW9eYTKpN/WKr0JkCcfDUam+IVjxwe8x
	 X3C8tR5iJl7RLVYfxq3Y8cDpbEsCN0H70PQT95Unw8UrM14iosTetrdeJY06dR/pgGYvZ
	 WYg3slnMHYKmIOI0/GelYsrzZFZCOF35mHTLMAjA55AqxFVFnH074nI5tPD24di7jYAqv
	 fqz75rkJ5mXutZnT/0BAfUletRbTn5TcbF7t6NGkkRf60VwtoDqSR3CP7KNf7ctFhlUSm
	 2WR26RS8HdesrCeABWMAU5ElzfnSJs0Qn+EWtEys7t7N5kaQKO/Ybn3D52jJ+DkbnoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D19PDfvI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AxKGL2o2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36C79606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 21:49:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36C79606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D19PDfvI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AxKGL2o2
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5K65VM2238874
	for <linux-kernel@vger.kernel.org>; Sat, 5 Dec 2026 21:49:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=4XNgsrSAOpb8egY9me+oIq
	5fNCZJeIqD+91vwaVCoRQ=; b=D19PDfvIIv2kO76GP28/CQOq8YM/8HdUMAh9G2
	c/ajKIIRdpkQzJ2sxjUwaj0Notd4oeLqB2yAI0OfGrvVHQnNq2wxxV/5HPLiYGh1
	Rvp1uuEySspOUHz5nZlbvcOWiBqlnVMvhGaXe3jeTe9kgSKgXqySHbAiGloNZaK4
	G8CEZTKmuvSyuMlEs3NNHCM7AR2siqDpbnHfMFY9xsxU2eOlfTJjFrnn2DcCyyMk
	eRfmGlld1xMYwBuz1pyOgTMLdIptKN/yrBiUc6Z+nDGjqKvXmrx24MpjtRUKTYFo
	mqgtvJ5BplbHh70nmXbPQBHXFlpUFYK7f0GcC8LA5T2lC1CQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnj251k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 21:49:41 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38751f8cc15so6008297eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 13:49:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796507381; x=1797112181; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4XNgsrSAOpb8egY9me+oIq5fNCZJeIqD+91vwaVCoRQ=;
        b=AxKGL2o2ENKwWRPqyPge0FHAdeqveaRPNQtbFlH0/D0xkX+9xITTrZqJ1588jpG2oK
         EKzA/IjCIwaTLqUJyI7i1nZCAbooZ5WupW2HskSHixMIsaoU/8Ri2sSYl+f6M3IMbGr0
         qUVxWv876BFCNFCkyf34/JeHWixMde+BPLCLZJGZNbJ2V91TZpuqJEHVfK9dPvn63ShG
         kSz9TarY/XNIWXTjHrJ7WE8aA606/xH5+ySkMhR4UGl2nPQWtagAAdMbFeWr6qE2/dRi
         Quvt5RYpLF+7PBMJ8i1TBdarPZYzC4/kdXyzM4mn/L2xTOyXGamd7M20KblkhlQRDgpH
         lWzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796507381; x=1797112181;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4XNgsrSAOpb8egY9me+oIq5fNCZJeIqD+91vwaVCoRQ=;
        b=PlYDFaeI3R8ageGuomAfYVt+ddMbiVnzCzahkUlnwtbLIIjZrMRdEqDeqeSva4Psqo
         ME/yMG6PpYiIApnCKVGEh7J3LFJAZtQ9K547fyQ0ExpNJTsOO+4fIsy0XLdP5T3C4S1F
         agcbSHgCICitZDsPjMImzieio50+U++7R/tpxHu3K/80WkmhgSh3RP5+dD0lqwRPn0ay
         LRWd65DHj4yIE38kkJKhcb7QU866vuTqRzADEj0H7BbKVPx4Q9Z+fH6ap5A+x/4rw2xs
         4ZFh0tgSqF7873t6c+IZEujzjKFdEwgyLVLWWiJSjW0BfKUYlTZg+4FkIDqLYyPKl+/U
         i6dw==
X-Forwarded-Encrypted: i=1; AL+hErGVQWH+8IwYn366KoDGijJZG9Wo2n/Aw3bj8sxa4YzZ+R49zawgNr5SGv5kpexVzjskW9VWn4w1HN1Twjk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGI9Qx/bt+g/UkotclDqvPUhSmSZkLxT87pY2bMMczBWCjf80jx
	Hxu7zd0kB6Em0MzJ+WTy0lDJhq/ovW0avtCJfrEFvu2wi5W/YKCqluoc/5Y32XtLcKXDRMo/5oG
	jRCjxXoKMKa077ozbro6zdOekyjbC8NhS6V/PquoAPPyp5gZ7vehqk9Ex3be11XlFM48=
X-Gm-Gg: AZFdTZejttsRf89yBMCEGamIiMKbWbkM+pfei9gn2loCugOU8YvmBeqkfX7KFXcIpTb
	GrTN1W2mnTFENbjvXo8PpUXpQhWE6RZKyV8MuFZzPSajwKJcck2hFLEv0UWwnI6b47qO/WX9ESx
	UdgS1bCSDlGAlzmnMWcxqV0hu8kFQ73GxYszLSDcNyihvW9Ws14E/RP2kniUpBFmLCxswnlGE8V
	DnGzfiH+lAKh5H1vQh7yErwrRffoZSNArFHohpm8IW/1JEPUV4NnBgVlMQ2R+MHjwpXQHTuWm+A
	hVruWfnuocresC77VPcmd6nRNUSTx/bw3tI1hVM7x9e5OSbSULa16KTUTRhT23D297TgL0XnidK
	zGfdXbv949zX1000KGjGo3NjAd0tgAD6NFRCk1oDsJ/mDUDMbAQqLC58vV8pybNRfjN1Zc5coU3
	QREYi5FrMc1SRZhPPXQsA7rGwQpmK5eEM7KljrnRyZPA==
X-Received: by 2002:a05:7301:4005:b0:386:ebc5:3dfe with SMTP id 5a478bee46e88-387521b78e4mr8631492eec.22.1796507380749;
        Sat, 05 Dec 2026 13:49:40 -0800 (PST)
X-Received: by 2002:a05:7301:4005:b0:386:ebc5:3dfe with SMTP id 5a478bee46e88-387521b78e4mr8631462eec.22.1796507380173;
        Sat, 05 Dec 2026 13:49:40 -0800 (PST)
Received: from hu-kriskura-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875220c35asm24196457eec.22.2026.12.05.13.49.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 13:49:39 -0800 (PST)
From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Date: Sun, 06 Dec 2026 03:18:00 +0530
Subject: [PATCH] phy: marvell: comphy: use PHY_MODE_USB_HOST/DEVICE instead
 of _SS variants
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-marvell-comphy-phy-modify-v1-1-b9390fbbe838@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAI+GFGsC/yXMyw6DIBCF4Vcxs+4kSL2kfZXGBeBQpxExYI3G+
 O6iLs7iW5x/g0iBKcI72yDQzJH9kJA/MjCdGr6E3CaDFLLKpajQqTBT36PxbuxWPOd8y3bF+mk
 Lq8XL1KWG9B8DWV6u9qe5Hf/6R2Y6g7DvB151URJ9AAAA
X-Change-ID: 20261206-marvell-comphy-phy-modify-73f4fb09c75b
To: Miquel Raynal <miquel.raynal@bootlin.com>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796507377; l=7411;
 i=krishna.kurapati@oss.qualcomm.com; s=20260707; h=from:subject:message-id;
 bh=mGka1Zeper7VX2//D8q/WgW0JcIaEQ3Rv6SLDIvlHAQ=;
 b=fdTxZZLfgoS1IUBDk0b5WUHSIJD6KR+tI28DTJas9WDiYMkkv/f1vRLSOhzc+2uxAjiWTP0O4
 Q1GA8ksJUcDAgjWZx4qBsePGGNwD/U6TnZm6C5Kdil9DXY42yiHwuXQ
X-Developer-Key: i=krishna.kurapati@oss.qualcomm.com; a=ed25519;
 pk=6PmiuwGCdov3wRO+bdmRlRxRtmJyDKz3ED57LLPVgds=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA4NiBTYWx0ZWRfX0bjJqvJLO0jT
 X5sKcBIpMitSfsJfzT2ax6CMMFD0EaBO5YJigmqUJs12fOkzy7b3Xh+rs8GqXaGOXoQtCdy/PGD
 kMr5RT6/AvlteVK3gY9CNIBx9Z8lheM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA4NiBTYWx0ZWRfX6BJzyQpOUPek
 Gxbgsakt32H5O1T1LqLYGxf7X1S3d/BoktfuKkQJOjP9JPd8SNjTsxIhu57uwA4es7hhm0CqNe3
 ZN0iP3bY656gPtfxZkddPz4J2QYFxH2n98I/j+wZ4WS2UTGiEwjfndIsFj4F/8YWGxmaCvsHh3u
 BMiuDB7YzkcIdA3t2ok1ttjb2mMnjJrAwAUfpNeviONpi9wNWwzAI6KFN6OMp0kqvYfVn32OpyG
 8q/IDWUrmBcymVHCcuuq9l7jJRJnUIw9pTECz31aa6ne5FWhodi8Ejq2mtXIa4Svc+Lx/NfOR/c
 FGdlkNSJiq0xymnVhWjgG5MkfxRxg72KXSmXWXGg8sq/Vi9sqbcpZGxbcstJ/SwzMbSGMoGbVup
 i9Da1I3FW4IzcnOs7iyIPbzErTSonu+aCDCbLy4wpkwm8EGd6YWa/he+whS/7dEFg0rao/Abxze
 HmGorsX8Zbyl4EXIvGw==
X-Proofpoint-ORIG-GUID: ym9c0-7xnRqfZ7TFkP2MZmdPHxcMYrmm
X-Authority-Analysis: v=2.4 cv=LJbz05W9 c=1 sm=1 tr=0 ts=6b1486f5 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=wIjXM40HToEjM8NqIHIA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: ym9c0-7xnRqfZ7TFkP2MZmdPHxcMYrmm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_06,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 phishscore=0 spamscore=0 suspectscore=0
 impostorscore=0 bulkscore=0 clxscore=1015 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050086

Both the A3700 and CP110 comphy drivers used PHY_MODE_USB_HOST_SS and
PHY_MODE_USB_DEVICE_SS in their lane configuration tables and dispatch
switches. These _SS (SuperSpeed) variants were used purely as structural
markers meaning 'this comphy lane carries USB3', but the USB3-vs-USB2
distinction is already conveyed through a separate mechanism in each
driver:

  - CP110: the firmware mode field (COMPHY_FW_MODE_USB3H /
    COMPHY_FW_MODE_USB3D) in the same configuration table row tells
    firmware the lane is USB3.
  - A3700: the lane hardware is inherently USB3; USB2 is handled by a
    separate UTMI PHY driver.

The USB controllers on these platforms are XHCI-based (marvell,armada-
3700-xhci / marvell,armada-8k-xhci / generic-xhci). The generic HCD layer
in usb_add_hcd() (drivers/usb/core/hcd.c) first attempts phy_set_mode
(PHY_MODE_USB_HOST_SS), and if that fails it falls back to phy_set_mode
(PHY_MODE_USB_HOST).  After this change the _SS call returns -EINVAL and
the fallback to PHY_MODE_USB_HOST succeeds, so there is no functional
regression.

PHY_MODE_USB_DEVICE_SS was never called by any upstream consumer for
these PHYs: the XHCI host controller only sets host-mode, and there is
no gadget/device-mode caller that uses the comphy _SS variant.

As a prerequisite to removing the eight speed-suffixed enum phy modes:
PHY_MODE_USB_{HOST,DEVICE}_{LS,FS,HS,SS} in favour of communicating link
speed through phy_configure(), remove the dead _SS arms here.

Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
---
I don't have a device to test this change. Hence compile testing with
W=1 now. This is a pre-requisite patch to remove the dead suffix enums.
The effort being put now is to remove the speed suffixed enums and replace
them with phy_configure API to let consumer drivers set usb phy opts along
with phy_set_mode call being done here. If the maintainers decide that
this change is not dead code removal and _SS enum is intended in the code,
although no one sets in the tree currently, then phy_configure can be done
from consumer drivers.
---
 drivers/phy/marvell/phy-mvebu-a3700-comphy.c |  8 ++++----
 drivers/phy/marvell/phy-mvebu-cp110-comphy.c | 16 ++++++++--------
 2 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/drivers/phy/marvell/phy-mvebu-a3700-comphy.c b/drivers/phy/marvell/phy-mvebu-a3700-comphy.c
index d19f0fa9ba7c..96bbe6acf854 100644
--- a/drivers/phy/marvell/phy-mvebu-a3700-comphy.c
+++ b/drivers/phy/marvell/phy-mvebu-a3700-comphy.c
@@ -244,7 +244,7 @@ struct mvebu_a3700_comphy_conf {
 
 static const struct mvebu_a3700_comphy_conf mvebu_a3700_comphy_modes[] = {
 	/* lane 0 */
-	MVEBU_A3700_COMPHY_CONF_GEN(0, PHY_MODE_USB_HOST_SS),
+	MVEBU_A3700_COMPHY_CONF_GEN(0, PHY_MODE_USB_HOST),
 	MVEBU_A3700_COMPHY_CONF_ETH(0, PHY_INTERFACE_MODE_SGMII),
 	MVEBU_A3700_COMPHY_CONF_ETH(0, PHY_INTERFACE_MODE_1000BASEX),
 	MVEBU_A3700_COMPHY_CONF_ETH(0, PHY_INTERFACE_MODE_2500BASEX),
@@ -255,7 +255,7 @@ static const struct mvebu_a3700_comphy_conf mvebu_a3700_comphy_modes[] = {
 	MVEBU_A3700_COMPHY_CONF_ETH(1, PHY_INTERFACE_MODE_2500BASEX),
 	/* lane 2 */
 	MVEBU_A3700_COMPHY_CONF_GEN(2, PHY_MODE_SATA),
-	MVEBU_A3700_COMPHY_CONF_GEN(2, PHY_MODE_USB_HOST_SS),
+	MVEBU_A3700_COMPHY_CONF_GEN(2, PHY_MODE_USB_HOST),
 };
 
 struct mvebu_a3700_comphy_priv {
@@ -488,7 +488,7 @@ mvebu_a3700_comphy_set_phy_selector(struct mvebu_a3700_comphy_lane *lane)
 			goto error;
 		break;
 
-	case PHY_MODE_USB_HOST_SS:
+	case PHY_MODE_USB_HOST:
 		if (lane->id == 2)
 			set = COMPHY_SELECTOR_USB3_PHY_SEL_BIT;
 		else if (lane->id == 0)
@@ -1165,7 +1165,7 @@ static int mvebu_a3700_comphy_power_on(struct phy *phy)
 	}
 
 	switch (lane->mode) {
-	case PHY_MODE_USB_HOST_SS:
+	case PHY_MODE_USB_HOST:
 		dev_dbg(lane->dev, "set lane %d to USB3 host mode\n", lane->id);
 		return mvebu_a3700_comphy_usb3_power_on(lane);
 	case PHY_MODE_SATA:
diff --git a/drivers/phy/marvell/phy-mvebu-cp110-comphy.c b/drivers/phy/marvell/phy-mvebu-cp110-comphy.c
index 71f9c14fb50d..401644baeac3 100644
--- a/drivers/phy/marvell/phy-mvebu-cp110-comphy.c
+++ b/drivers/phy/marvell/phy-mvebu-cp110-comphy.c
@@ -212,8 +212,8 @@ static const struct mvebu_comphy_conf mvebu_comphy_cp110_modes[] = {
 	ETH_CONF(0, 1, PHY_INTERFACE_MODE_2500BASEX, 0x1, COMPHY_FW_MODE_2500BASEX),
 	GEN_CONF(0, 1, PHY_MODE_SATA, COMPHY_FW_MODE_SATA),
 	/* lane 1 */
-	GEN_CONF(1, 0, PHY_MODE_USB_HOST_SS, COMPHY_FW_MODE_USB3H),
-	GEN_CONF(1, 0, PHY_MODE_USB_DEVICE_SS, COMPHY_FW_MODE_USB3D),
+	GEN_CONF(1, 0, PHY_MODE_USB_HOST, COMPHY_FW_MODE_USB3H),
+	GEN_CONF(1, 0, PHY_MODE_USB_DEVICE, COMPHY_FW_MODE_USB3D),
 	GEN_CONF(1, 0, PHY_MODE_SATA, COMPHY_FW_MODE_SATA),
 	GEN_CONF(1, 0, PHY_MODE_PCIE, COMPHY_FW_MODE_PCIE),
 	ETH_CONF(1, 2, PHY_INTERFACE_MODE_SGMII, 0x1, COMPHY_FW_MODE_SGMII),
@@ -224,7 +224,7 @@ static const struct mvebu_comphy_conf mvebu_comphy_cp110_modes[] = {
 	ETH_CONF(2, 0, PHY_INTERFACE_MODE_RXAUI, 0x1, COMPHY_FW_MODE_RXAUI),
 	ETH_CONF(2, 0, PHY_INTERFACE_MODE_5GBASER, 0x1, COMPHY_FW_MODE_XFI),
 	ETH_CONF(2, 0, PHY_INTERFACE_MODE_10GBASER, 0x1, COMPHY_FW_MODE_XFI),
-	GEN_CONF(2, 0, PHY_MODE_USB_HOST_SS, COMPHY_FW_MODE_USB3H),
+	GEN_CONF(2, 0, PHY_MODE_USB_HOST, COMPHY_FW_MODE_USB3H),
 	GEN_CONF(2, 0, PHY_MODE_SATA, COMPHY_FW_MODE_SATA),
 	GEN_CONF(2, 0, PHY_MODE_PCIE, COMPHY_FW_MODE_PCIE),
 	/* lane 3 */
@@ -232,7 +232,7 @@ static const struct mvebu_comphy_conf mvebu_comphy_cp110_modes[] = {
 	ETH_CONF(3, 1, PHY_INTERFACE_MODE_SGMII, 0x2, COMPHY_FW_MODE_SGMII),
 	ETH_CONF(3, 1, PHY_INTERFACE_MODE_2500BASEX, 0x2, COMPHY_FW_MODE_2500BASEX),
 	ETH_CONF(3, 1, PHY_INTERFACE_MODE_RXAUI, 0x1, COMPHY_FW_MODE_RXAUI),
-	GEN_CONF(3, 1, PHY_MODE_USB_HOST_SS, COMPHY_FW_MODE_USB3H),
+	GEN_CONF(3, 1, PHY_MODE_USB_HOST, COMPHY_FW_MODE_USB3H),
 	GEN_CONF(3, 1, PHY_MODE_SATA, COMPHY_FW_MODE_SATA),
 	/* lane 4 */
 	ETH_CONF(4, 0, PHY_INTERFACE_MODE_SGMII, 0x2, COMPHY_FW_MODE_SGMII),
@@ -240,8 +240,8 @@ static const struct mvebu_comphy_conf mvebu_comphy_cp110_modes[] = {
 	ETH_CONF(4, 0, PHY_INTERFACE_MODE_5GBASER, 0x2, COMPHY_FW_MODE_XFI),
 	ETH_CONF(4, 0, PHY_INTERFACE_MODE_10GBASER, 0x2, COMPHY_FW_MODE_XFI),
 	ETH_CONF(4, 0, PHY_INTERFACE_MODE_RXAUI, 0x2, COMPHY_FW_MODE_RXAUI),
-	GEN_CONF(4, 0, PHY_MODE_USB_DEVICE_SS, COMPHY_FW_MODE_USB3D),
-	GEN_CONF(4, 1, PHY_MODE_USB_HOST_SS, COMPHY_FW_MODE_USB3H),
+	GEN_CONF(4, 0, PHY_MODE_USB_DEVICE, COMPHY_FW_MODE_USB3D),
+	GEN_CONF(4, 1, PHY_MODE_USB_HOST, COMPHY_FW_MODE_USB3H),
 	GEN_CONF(4, 1, PHY_MODE_PCIE, COMPHY_FW_MODE_PCIE),
 	ETH_CONF(4, 1, PHY_INTERFACE_MODE_SGMII, 0x1, COMPHY_FW_MODE_SGMII),
 	ETH_CONF(4, 1, PHY_INTERFACE_MODE_2500BASEX, 0x1, COMPHY_FW_MODE_2500BASEX),
@@ -812,8 +812,8 @@ static int mvebu_comphy_power_on(struct phy *phy)
 		}
 		fw_param = COMPHY_FW_PARAM_ETH(fw_mode, lane->port, fw_speed);
 		break;
-	case PHY_MODE_USB_HOST_SS:
-	case PHY_MODE_USB_DEVICE_SS:
+	case PHY_MODE_USB_HOST:
+	case PHY_MODE_USB_DEVICE:
 		dev_dbg(priv->dev, "set lane %d to USB3 mode\n", lane->id);
 		fw_param = COMPHY_FW_PARAM(fw_mode, lane->port);
 		break;

---
base-commit: 495f98f8dc61da7c5d9ad11ac7d07ee2cd2154cc
change-id: 20261206-marvell-comphy-phy-modify-73f4fb09c75b

Best regards,
--  
Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>

