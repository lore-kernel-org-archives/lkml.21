Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797504277;
	b=nDiYvUn+M/aZS/Ti/87S9gwAw1dJYIjZ/yHSWI/l+PQRA217p9O97c9TJboGLCptmDY6
	 3xJ+CL81eahp9nlioTeIKePf4phURLuBXNir3Ow5CD8WDdTAZ1EZ9XmlJX4F3WxdKP5Yd
	 KbcL4S5LdZ17kHb+Z34S6BTl1omlAQWGubQh+wPHtwP9Z9k5OT8gXYsTzHMd/L7Hl4Cs6
	 LTFNYo32YPkN9f5PHjMpMG0iAoMnkZmyqV+piIiBfbjxjaAeoZg7PkasHWdeAOa92SHUy
	 GT1D6ko0uRXKgu4P/vEM1Jnpp42b68aeRS5F8WCWpPBMP/KnVEC+y5s4fQGHi2axjdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504277;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=dYve+ptiRg6cUs66olOxwRtaoo+UhLY1YX+jjd6bcl4=;
	b=pZ3ZLF4ySAseTXDhCSxoodfYkVF8nGlWqgf5tEPJGH9nouoNw7+cwRdH/HxzS/uAo7lH
	 mqiLd4lrN9NxiJTeLrvB2dRXRKPkEC8qHczRLicFjLT1FFIKOX0EVRyN3AOSgQNPoEFrW
	 nMzJOKYUbH8T2lbIINWic/7Pi1L+vVv2KUy71zOUhcTJGpOaeXvF6KB9QgYBDKDxJ6MPA
	 BePpNAHltYil2roLtEN5PqxOtCn4rC2SbfVIBLNba1IsIcqB4o6WMmWPO/1AAYFE8ptHy
	 qzT1wDYnr/PvW/roDcBpKmwrTQP21wxpT2Kv3iHFyuhB9EVYS54mTt4+pCTUoPV+RCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=BIPgbP9A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.1
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazolkn19010001.outbound.protection.outlook.com [52.103.43.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D50A960A2617;
	Thu, 17 Dec 2026 10:44:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D50A960A2617
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=BIPgbP9A
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=betjoMyYrVZdrJfViq43cXYQc3KrMxTBAx/xqLkLBSCZQIeWD+yDoH3QLXhKO/hGTO30ogX4pXfJNNeQHxyop2sL7yUO94C1doynQ6VpfDpvY2htBoN2Se0Rby+5IQ/u66FGgtOhJmA2ipbstnq02VgdFuT/0UwQGNb9V0o/3bakLHvKSZAH/GJFEAQyZUi2OUy5/hyBPju5Hxt+lM58pxiJedAFKSJICQWfP1R4nWNHXxvt97C6rTghzVRpMHBdk+xyGXaPSboZKm4Rael40R/frGA8g192WhEKjbFRTQNnoTdQ5wVezgCNGo/2Fmmg599pkeN6ocZKo6yxYuFFTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dYve+ptiRg6cUs66olOxwRtaoo+UhLY1YX+jjd6bcl4=;
 b=M7CwmCWE16bJWoMP9XfYHhqcBm82+5KPytGMSeqCPrfHOuWwY+tncs3k1sma5rI551f6YvqqYXi110O1saeCPtzv4uZ5ovdvCgtKb60GKhQhKTC0F1yn+B/TtmrCsv27BckSVRoM2ktHwBQ6mhKCJBsVZK8t5lA1mQNszNKg2z+hCiOqUf/pc2t+pcNoBKfw7FxtKg7iIB8sgvqXTgigoPMo/Cov+KqNYgHu/XA51mgbMbOnbbU9VFCE76K9XIzjbiyR2YJF9eTlciFmrdZx3TD9saCV1SzJb0PnuP4C21pk7/hJqTechc/o6blHoZ8l5dG5C291dEJFThFZC5c3Cw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dYve+ptiRg6cUs66olOxwRtaoo+UhLY1YX+jjd6bcl4=;
 b=BIPgbP9AauMZ1rqACIaa64gyl1b5zkQiBby5QJ/tyzMzoQuvOLLCFex6iC1s6ZjilqJTVVO45bbUgzNEb8NqYWqjC4XFyMJQHlro01nU3UHfzGpphJCni5i0KQmDgNxa6/fUKMO4UhBCillLo5a6dirBwIGS2dMfDj9Hwlw4PYKPwXFepsrM3GH+opI7mZJaXP2wS+Ovgaw9xTTLUZvWdyrXvA4bBt7iOufpZX4kzmbiGgD+NK1hW5PLLHuF9ULeAOAZDCzYxP7KestSMDEU4O8Yncy1rc3km/jhxdo097D8an5IqdabglakI8RtCoxzWI906DzreYXU+yb9aWnKbg==
Received: from TYCPR01MB11607.jpnprd01.prod.outlook.com
 (2603:1096:400:37f::12) by OS9PR01MB952558.jpnprd01.prod.outlook.com
 (2603:1096:604:50e::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Thu, 17 Dec
 2026 10:44:32 +0000
Received: from TYCPR01MB11607.jpnprd01.prod.outlook.com
 ([fe80::def3:5bc0:3bf5:6e64]) by TYCPR01MB11607.jpnprd01.prod.outlook.com
 ([fe80::def3:5bc0:3bf5:6e64%4]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 10:44:32 +0000
From: Jianqiang Zou <jq.zou@outlook.com>
To: nbd@nbd.name,
	lorenzo@kernel.org,
	ryder.lee@mediatek.com
Cc: shayne.chen@mediatek.com,
	sean.wang@mediatek.com,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	byu@xidian.edu.cn,
	25181214217@stu.xidian.edu.cn,
	26031212449@stu.xidian.edu.cn,
	jq.zou@outlook.com
Subject: [PATCH] wifi: mt76: mt76x2e: Free dummy netdevs on probe failure
Date: Thu, 17 Dec 2026 18:44:19 +0800
Message-ID:
 <TYCPR01MB116077B5865BD5502832EA842895D2@TYCPR01MB11607.jpnprd01.prod.outlook.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SEZPR01CA0008.apcprd01.prod.exchangelabs.com
 (2603:1096:101:10a::13) To TYCPR01MB11607.jpnprd01.prod.outlook.com
 (2603:1096:400:37f::12)
X-Microsoft-Original-Message-ID: <20261217104419.1876-1-jq.zou@outlook.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TYCPR01MB11607:EE_|OS9PR01MB952558:EE_
X-MS-Office365-Filtering-Correlation-Id: 70298283-951a-445d-be45-08df5c2abba6
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|12121999013|41001999006|260925184616899003|5062599005|23021999003|15080799012|5072599009|4140399003|25010399006|24021099003|8060799015|19110799012|3412199025|440099028|26104999009|11031999003|12091999003|53005399003|40105399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?yPrHOk8WDvV77PTWXqtm+Iso+qK03W4lZi+7cnc9LbpLmPJk/iQZADolDJ7/?=
 =?us-ascii?Q?STfoqjStTzokdJgiTOJDqsGCUGibpdVEXV78ZH5MsskArbiXWFh7lgpQqMxn?=
 =?us-ascii?Q?oimGx/7VNZboTCcHA+K6lKnFCCvB2adNMPX0mE9dKmq2yi0hXHlqwHrs3ej1?=
 =?us-ascii?Q?UdQ8iqdzjGjc8aDwdnZ9DDG4TBHZjJWeC6Embmt3qH0ZtAYMpnzK2dItVZhx?=
 =?us-ascii?Q?5jSRqutHCkS+Au5dHIKsUfcCbMQlrD5NF+N6YamMeuARpxdPt2JUEYl9EKEN?=
 =?us-ascii?Q?iP3kjJ8L8WYpt16MxnTnUadvQA7zgU5YKKP+YWxkSKeuSd0Gh4eCDVU+j9+N?=
 =?us-ascii?Q?gqB1TYZM+c6FgMfpz3YRHXT6SE22HRUwdtegxZG10UHIUlT0IxKuOAojbTdV?=
 =?us-ascii?Q?aa/1FmBKgJnbQGf6gtmZxifveJXyQ5R6JZ9EKPrA++YCu4GMlNPnCxis72+u?=
 =?us-ascii?Q?2CnYKAJ0f0fQroHqYnbYbS0LJmujLiQi4umQnt2p2HjynOWtDZVx6tyoOb9X?=
 =?us-ascii?Q?mcnPe468kwuUVtIybw5sLVe6fCEFbUcTyvMKktrI/JbHQKV8H7hX6N5G9P7d?=
 =?us-ascii?Q?07CTJ4woS5by8aGwOo7luXEbSDjcTRzsPJ+9ZRbgI/5g+l9037t91p+1eQlF?=
 =?us-ascii?Q?Y5hv2AUandXXPPYYI/scaDckmx/it1YITPfRgLdEOks2ZR4VHTx/LLxtTtzx?=
 =?us-ascii?Q?nYgY6SCntFOJ/+wms2nwZfx8OTZ0DQj4L9/pScwcvBgIEuV/QdYYSYMP/SSt?=
 =?us-ascii?Q?9CkI5UTB0dpj/Ya78W5okfyMf7TnSRdC4C3MBp8HX/NOinzWSIH3QfmEJQRB?=
 =?us-ascii?Q?+XpFKFcU20pDQtrql2atNMxfPEm4marbn9xLBN0+xr/pgvsXpKN6yOgPaBTO?=
 =?us-ascii?Q?irTfroAW+aLZ5nY2vvO4sCtLfKi/UGdySoFuFbuMu14/WEdgeACnp1RefjAe?=
 =?us-ascii?Q?k7QlQ0iGUf7BF+PK6NzMb1lqhB2ckuQ7lLqA/O2vjdVR/Yg62oylX7KtPDhH?=
 =?us-ascii?Q?h7x8hp5qKEN+j8o3c8GoNQ8AJUIZHph5WsBPBEPg+U1ziBXRclw8R6wH8Q0r?=
 =?us-ascii?Q?en12waWmzc4P6ion3u835h/Tt9HLGoWktVh2RxhW8432paIiUWqSzv7438A5?=
 =?us-ascii?Q?U7b6CVbKX2sj?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?5hGsT/Q6z3axriK7BWfig2TwiDJOkJIy3ys1oIphjQyI/aSzJ8kt3twjiLhV?=
 =?us-ascii?Q?u1JjxYawjpdN7xte907/B2MBtG5sM2oUBgo/7fLBlfzVHN7rTO3QmKaF6ID+?=
 =?us-ascii?Q?49tcXnVu6+rpynDIk7JzMzjB/Uy/OK0sEUOQT0pL/VTfcpqgsMjov1/9vPhq?=
 =?us-ascii?Q?iwrHLZzZiNQnPAojTOZDMwWOnLAofPGcEecGHMqnS53LUc2putHMCnYnKcHA?=
 =?us-ascii?Q?yACfd0Qr3AcZ/z2VnVUZpXbiF0K0tLFQhxj0MKskMnZOEcxPQh2LXHx9oeY6?=
 =?us-ascii?Q?PC7xrf7jLhscvLXIXdSc/nLBv8ytfBFwMqzodzAVmwcBRxNy2qarNVgNUzZR?=
 =?us-ascii?Q?MEsg7oqShslUUQikdy312fBQLPSyS+1BVxmzCMbdY+E83SMbpW9nuuZa1ZGi?=
 =?us-ascii?Q?pTdvxNq+nEnQki6Ac4t7IZICWgqj9VICMPzky3GQKze+bq9z/4FbJXK1ojmT?=
 =?us-ascii?Q?/2hj2gVUs9imT7j/ItiF6EMm37yBsdfk3bbUbiQN8ug6Nbz7C/tgGlZ7/qXU?=
 =?us-ascii?Q?Ayo0PvUH/v/zHrUYXfV1g2bJXTPqeVFRUN5RO5vpY+M2FyvoMJdbVg8n4/uF?=
 =?us-ascii?Q?CKXDIyNbgTSGLQL12ACrw+vyKwy4HWUD5xf+P/nz/OFB2p9rEOrf7ctwgJEg?=
 =?us-ascii?Q?6+N40f7rmQvf4X6yd3IwHX69PJ4Q8eMi8gLA7EheGLDm0FrAUu6LBSXk9yES?=
 =?us-ascii?Q?RYcJl4x8j+bkFNMbE/CAIthDomShiyx14XwMZcYxJ+d+0+m+pVgQw13iyaGi?=
 =?us-ascii?Q?ND0lHePnslvkKfpFAvLJayyflgkOStvIHVJu31CU6C2ZAhSvC+743I5SG77H?=
 =?us-ascii?Q?Y+6ZL3rVpdWBRSiFnv+IJNMT9jUfreVp12L8bxwl8vK9dMHC0ZfquWyxOyCU?=
 =?us-ascii?Q?TFJbJgzhRIsq+qpXXUzSnEwPeCx4GpyAN8jSVRiDgcQFn8aF/DpuvMH/tDrM?=
 =?us-ascii?Q?DKVoWwTsB0ABV2QZ/gts+F9hzvhKqrGomV9OZfbcrtmyoe0g9KEomP0tzlxe?=
 =?us-ascii?Q?AoTqAIrZwsPDgSLZoR4lrztpbdBozrW9UP5JWTd0AjnXqAe4loqoLDpY/evv?=
 =?us-ascii?Q?DncEwKD/r7ya1D2WvXWe1DddQrRIxGASmEaq7wW///CU6Hwjru+Gf7eRfJXc?=
 =?us-ascii?Q?n4L+hIiM98H7HXionPGJT+e67iYPrUWp1rt2XQDTFtuysHof7mrW6/6HbZNi?=
 =?us-ascii?Q?g1VpXQgqliNeZoEVJxQRefWeSFcwT47gaqSbcXx1eTot0QWS+A2Ar1cVzTdT?=
 =?us-ascii?Q?3jYyNZuOTSdjd6rzsFxo8adCsC2DMpGWJBSyd5FMzibUMThuatauLIM4UmhV?=
 =?us-ascii?Q?ixu8c0C/mKX8uJrRl+4tArXE6cG0oHqz7JmdpLgbTzeAT+aU2C/nR3u97BQt?=
 =?us-ascii?Q?WKWufzgL/XTduwJa4XwLXpynzBH3?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 70298283-951a-445d-be45-08df5c2abba6
X-MS-Exchange-CrossTenant-AuthSource: TYCPR01MB11607.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 10:44:32.2624
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB952558

From: Jianqiang Zou <jq.zou@outlook.com>

mt76_dma_init() allocates two dummy netdevs for RX and TX NAPI.
If firmware loading or device registration fails after DMA setup,
mt76x2e_probe() frees the parent device without deleting the NAPI
instances or freeing the dummy netdevs.

Clear MT76_STATE_INITIALIZED to prevent the interrupt handler from
scheduling more work. Mask the device interrupts and synchronize the
shared IRQ before draining tasklets and NAPI. A poll callback can
re-enable interrupts as it finishes, so mask them again and flush
the write with a register read before freeing the IRQ.

Only reclaim queue buffers after checking that WPDMA is disabled
and idle, disabling PCI bus mastering and checking for pending
transactions. If these checks fail, detach NAPI and free the dummy
netdevs without forcing a queue flush.

Keep the firmware loading and queue selection order unchanged.

Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Mingyu Wang <25181214217@stu.xidian.edu.cn>
Signed-off-by: Mingyu Wang <25181214217@stu.xidian.edu.cn>
Co-developed-by: Xuan Tang <26031212449@stu.xidian.edu.cn>
Signed-off-by: Xuan Tang <26031212449@stu.xidian.edu.cn>
Signed-off-by: Jianqiang Zou <jq.zou@outlook.com>
---

Notes:
    kmemleak reported leaks in mt76_dma_init() twice during QEMU/KVM
    testing with a custom PCI device. The exact kernel build used for
    those reports could not be verified.
    
    The module built successfully. The cleanup paths were tested with
    mocked hardware and kernel callbacks. The patched driver has not
    been tested on hardware or rerun against the original workload.
    
    If DMA cannot be stopped, mappings and page pools may still leak.
    The driver core still releases managed descriptor rings on probe
    failure.

 .../net/wireless/mediatek/mt76/mt76x2/pci.c   | 71 ++++++++++++++++++-
 1 file changed, 70 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x2/pci.c b/drivers/net/wireless/mediatek/mt76/mt76x2/pci.c
index 491a32921..3a4aa2d77 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x2/pci.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x2/pci.c
@@ -16,6 +16,73 @@ static const struct pci_device_id mt76x2e_device_table[] = {
 	{ },
 };
 
+static bool mt76x2e_stop_dma(struct mt76x02_dev *dev, struct pci_dev *pdev)
+{
+	const u32 mask = MT_WPDMA_GLO_CFG_TX_DMA_EN |
+			 MT_WPDMA_GLO_CFG_RX_DMA_EN |
+			 MT_WPDMA_GLO_CFG_TX_DMA_BUSY |
+			 MT_WPDMA_GLO_CFG_RX_DMA_BUSY;
+	u16 cmd;
+	bool idle;
+
+	mt76x2_mac_stop(dev, false);
+	mt76x02_dma_disable(dev);
+	idle = mt76_poll_msec(dev, MT_WPDMA_GLO_CFG, mask, 0, 100);
+
+	pci_clear_master(pdev);
+	if (pci_read_config_word(pdev, PCI_COMMAND, &cmd) ||
+	    (cmd & PCI_COMMAND_MASTER) || !pci_wait_for_pending_transaction(pdev))
+		return false;
+
+	return idle && !(mt76_rr(dev, MT_WPDMA_GLO_CFG) & mask);
+}
+
+static void mt76x2e_mask_irqs(struct mt76x02_dev *dev)
+{
+	mt76x02_irq_disable(dev, ~0);
+	mt76_rr(dev, MT_INT_MASK_CSR);
+}
+
+static void mt76x2e_probe_cleanup(struct mt76x02_dev *dev, struct pci_dev *pdev)
+{
+	struct mt76_dev *mdev = &dev->mt76;
+	int i;
+
+	if (!test_and_clear_bit(MT76_STATE_INITIALIZED, &dev->mphy.state))
+		goto free_irq;
+
+	/* Drain handlers that could still schedule NAPI or tasklets. */
+	mt76x2e_mask_irqs(dev);
+	synchronize_irq(pdev->irq);
+
+	tasklet_kill(&dev->dfs_pd.dfs_tasklet);
+	tasklet_kill(&mdev->pre_tbtt_tasklet);
+	mt76_for_each_q_rx(mdev, i)
+		napi_disable(&mdev->napi[i]);
+
+	if (mt76x2e_stop_dma(dev, pdev)) {
+		mt76_dma_cleanup(mdev);
+	} else {
+		/* Detach NAPI without reclaiming buffers still owned by DMA. */
+		dev_warn(mdev->dev, "DMA stop unconfirmed, retaining queue buffers\n");
+		napi_disable(&mdev->tx_napi);
+		netif_napi_del(&mdev->tx_napi);
+		mt76_for_each_q_rx(mdev, i) {
+			page_pool_disable_direct_recycling(mdev->q_rx[i].page_pool);
+			netif_napi_del(&mdev->napi[i]);
+		}
+		free_netdev(mdev->napi_dev);
+		free_netdev(mdev->tx_napi_dev);
+	}
+
+	skb_queue_purge(&mdev->mcu.res_q);
+
+free_irq:
+	/* A completing poll may have re-enabled interrupts. */
+	mt76x2e_mask_irqs(dev);
+	devm_free_irq(mdev->dev, pdev->irq, dev);
+}
+
 static int
 mt76x2e_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 {
@@ -73,8 +140,10 @@ mt76x2e_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 		goto error;
 
 	ret = mt76x2_register_device(dev);
-	if (ret)
+	if (ret) {
+		mt76x2e_probe_cleanup(dev, pdev);
 		goto error;
+	}
 
 	/* Fix up ASPM configuration */
 
-- 
2.43.0

