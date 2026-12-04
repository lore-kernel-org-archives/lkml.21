Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796421899;
	b=3vKNcJb06HvPolsKnX5phAcjD0hg8ooKyX3/E2J3rn8cIoWrPe09/ia6DWIMfSzD22yN
	 v6o6D4brAUPdTLPyAfGYVTtkuxYe5W9Yb2ck/8dZq/vRY7IUfBiJP364ufmnJiaB/3E27
	 +tspFYw4De27orshlFf0gdqs6tw5Sk3lmx43nUiGTk1SXRfK/IBXoqipLBpsDojMOVmNx
	 ReCT8M5g2d/PeiW0VSIomXVom5BVtu6zM6fQ+iS2G6OJl0lYarmUbjczPMtO61joPH1j5
	 lXjNoaS2tlc3V9Xf26xqmDsRMYORvyxQZ60Um/a2Hiwrd+KF3ssbppnXMHpZQMlG2xw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421899;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=xmJX3t8+CE8C8Db+hYeLx/oWp80cAAtzDST/6xYa+7g=;
	b=TRtJshlziW9ewW7qxiJtIX6cZO/5ZbV1g0qM8tKF4cJpPFbLMUeosFOuVGlSi2b6gPiI
	 gWGcn/EmjJqWTQx5O17aGmLzBApcfmYKJtdNQJvR6d4gCU5HoKFK2mQxUWi2GE3R8jnnk
	 z/tkSqbU5oI7qLNcUN8tCiE+8KSF9+39EZtuIySpfCgi5iDKjqluhTirFN10dclIF803r
	 R76UZSHVuj1bozvJSqU1/ZJ5IlzndAH39v9CpXTwR64YOdzadtHBU5OHy9qV69M1wcjdS
	 TOZEmqWguL2bHTTUvxZDYxksg7M59HHgss2H0x0VsXiHr0uJ9rd3zyhLkpWrhiy/pzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=cCYmLcz1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.54
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012054.outbound.protection.outlook.com [40.107.200.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEDBA606A689;
	Fri,  4 Dec 2026 22:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEDBA606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=cCYmLcz1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bSX/asXE4p2r8Zxcxolo4EOmTV9zdXJvSoPIxiMuO9DiLj5tyyxRQFDMriKx302zjJeS/HX8wSDxD2hKkeKAq1Jyl4HJn8HsZN/jkfV/h0LS1fbrQOw8P45qE4pWRtcsrRqQHjizvnT++LdEQm0xzeknWj9DbT0mbesBXuPERaHWO5XWZmKKS/eUd4/X6VOMvQhNRZjypGhEbaK4ZRR2WYMWZkvNLO73ZaMj1cIgTTUAyM12Turpe06FNxf8YrM8xMHE9tiv8hOMUYVh+LKfls7WkPcT9F1h4y3fK2SHmx8vcgecCiMhDuU8ta+k3lbtFE/KkvDYYQj2EKBmJ20HNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xmJX3t8+CE8C8Db+hYeLx/oWp80cAAtzDST/6xYa+7g=;
 b=Q0nUrBkMbCjOXzu8lPYQd9UUKgEUJhVHl149RVTgYPMQ2t9w1v348UQpS+ZJx2cqQ6LQ9pIG1Mfp80JoFsFMN+81SbyK2UG0Wivm1jAcWV+paYa8bYJTZxWIVyQlPww4sFSr3hBpSeALGCVbxFz0eMGnzIFUSfPkUa4314HLSMB2f1n2mKfqEzkjXndfFsN+Z0XEME0Gq7AR+Bbp7vbSm1I6Nw5VgW+BH82C1Ym0vFUrfgKiG8od/zr88d5WIYMg2ygZfDhMQMkXN4UsU/fB2uQmLHgWF0/nPdmybMoTuWB0UD66Hxjm0Z+52Ut2AOFPYCWXWnmUqIO9UVHIpDNvoA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xmJX3t8+CE8C8Db+hYeLx/oWp80cAAtzDST/6xYa+7g=;
 b=cCYmLcz1ijiDBl74t2ViW4ehlQe52Gf0gYwv4T/icqqmyjwbqI7TWd8XX1bla7v3/zw9ULQfh82ISojAau+IcBqm6txvPfJ9U3aaxrUGTBWoVtJmhBvgdUqGMbaXrz0CHZOQVV3ExbM3BUPmIGme594uyG+MP3VruPzeMbOU3ec=
Received: from BL3PEPF00000214.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:20f:fc04::626) by DS6PR12MB732632.namprd12.prod.outlook.com
 (2603:10b6:8:4d3::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 22:04:54 +0000
Received: from BL4PEPF000003F5.namprd04.prod.outlook.com
 (2603:10b6:20f:fc04::11b) by BL3PEPF00000214.outlook.office365.com
 (2603:10b6:20f:fc04::626) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 22:04:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BL4PEPF000003F5.mail.protection.outlook.com (10.167.249.9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 22:04:54 +0000
Received: from [10.11.96.223] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 16:04:53 -0600
From: "Nikhil P. Rao" <nikhil.rao@amd.com>
Date: Fri, 4 Dec 2026 22:04:24 +0000
Subject: [PATCH net v2 5/5] ionic: fix DIM work racing the queue teardown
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
Message-ID: <20261204-b4-pr60-v2-5-9e0b5408a68e@amd.com>
References: <20261204-b4-pr60-v2-0-9e0b5408a68e@amd.com>
In-Reply-To: <20261204-b4-pr60-v2-0-9e0b5408a68e@amd.com>
To: Brett Creeley <brett.creeley@amd.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Richard Cochran <richardcochran@gmail.com>
CC: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Eric Joyner
	<eric.joyner@amd.com>, Abhijit Gangurde <abhijit.gangurde@amd.com>, "Allen
 Hubbe" <allen.hubbe@amd.com>, "Nikhil P. Rao" <nikhil.rao@amd.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL4PEPF000003F5:EE_|DS6PR12MB732632:EE_
X-MS-Office365-Filtering-Correlation-Id: 782617d7-6cd5-40b2-dd2e-08df5252a080
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|82310400026|376014|1800799024|10067099003|56012099006|261022075727099003|261021135927099003|261022105027099003|261026140227099003|261021121427099003|261026121527099003|261021123027099003|261028144727099003|261102123227099003|261009223027099003|18002099003|22082099003|5023799004|11063799006|6133799003|13003099007;
X-Microsoft-Antispam-Message-Info:
	rp5hj02Fne8qlTvSqfKFN9Z7YgfvH7jIHJXtDpIiktIpLiSQch4rs7ouSNHCWY0MrZPvrv9jPpgPkidoUk1EEnDq8Dx1PAoZztkWbL81JmkFu2oiok9/5okTOVlwHvF3JH8y64ShnWwv1N8cuIGW3g6dx1XCnzI9mS+XRkYexn6yeRKrSqkSqpKdOZEYTO63yUZrXhigsn1AgsrRP6JSMlzD2OAYHFFXpv0V2r3drD4bgKH9O7sX8eOfbnWs2O/QuKMTftpN9HFcJkUqCjjS/g81k6ssyF06QSpN5lOswxBuX/BZ7Iwk/YOOhklVQ6hlRXCdZqEqTwk9f2hWs3TB6xVn1sO/Kju9FS6q0lnTKG37wO0cD3YdG6ViBliwF6ZbBUGkDRgUAwr+dSvlmeqoqsgPQuhRq/8pIbjGovr7A9bMidcFLkiNza0USnAUXXllwtoqE4uAwyUCJ8NxjR82iM43BOnhqg67/IkmuFrHXjSQDAfh6x3UiQWGr0FnD81EVm+Tn7WuBK1x9UDdR8q1uvs1ATI6ToI7FvuABg9Pu/W2ra7KxDEG+f15fyIn0m479TKOmm2ayqx0aB+HPsiaaH+JAl6XWwFlZp1NkE6ypjfrKsyet0L9io6PNtlnsKOQP3/htD6naIOaJBMxAjsRIarMu6wVl5eu9RApHJffnzw=
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(82310400026)(376014)(1800799024)(10067099003)(56012099006)(261022075727099003)(261021135927099003)(261022105027099003)(261026140227099003)(261021121427099003)(261026121527099003)(261021123027099003)(261028144727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(5023799004)(11063799006)(6133799003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	tqX92vkQZi9fKPauwFpgwh47l+E/bM7bPJO21f4cl/0YShBptahOw7as056KOWRckasGco5db/OklRZ1TuVuHRFaMzNbAgfXj1PZYkOgGtvOYZphmcj4kSUFB9esxkD4LShpjOSY8WiMxZn6LLLOIvF6ShcNQugE78yMnmtNAfF6c5DLE0zS0dT/1L2GLFsaOci9Li1ZlZFWtaod1IjgF1/XwVb84MO73IJb5Shxukc/BFCMCtRtiAedgB5BJVCs7KTGmIVvS7wenvIeuYCK/K/XacpWVlsHixGPFgoLPSD97UxXxJZa1IUTJ55aeG5gXYaAw46rGomnsu4w/0EzWslvsCkllW64G+Om8R0aQWU9nAVSckPaPSzDDovdAbOtVnLWi6MijwmHHlR5d1MDakD/aQJdtMagHZHC0dywJFvCX4jRhWpJ9ASjZLTPXov/
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 22:04:54.3209
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 782617d7-6cd5-40b2-dd2e-08df5252a080
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL4PEPF000003F5.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR12MB732632

ionic_qcq_disable() cancels a queue's DIM work before it masks the
interrupt and disables NAPI, so a poll that runs in between can queue
the work again. The queue is freed when the interface goes down or a
reset tears it down, and a PCI reset also unmaps BAR0, so the requeued
work then writes the interrupt control register through the freed
queue and can write the unmapped BAR.

Cancel the work once NAPI is disabled, when no poll can queue it again.
A work item the cancel drops is what would have returned DIM to
measuring, so reset its state there too; otherwise DIM stays stuck when
the queues restart on the same qcq after a link flap or reconfiguration.

Found by an AI code review of the previous version of this series and
confirmed by reading the code. Not reproduced, as nothing can hold a
NAPI poll between the cancel and napi_disable(). Tested on an AMD
Pensando NIC, on a kernel with KASAN and lockdep, with the PCI reset
tests.

Fixes: 04a834592bf5 ("ionic: dynamic interrupt moderation")
Reported-by: Sashiko AI review <netdev-bot+sashiko@kernel.org>
Closes: https://lore.kernel.org/netdev/179625854521.3146.11030796304497825514@kernel.org/
Signed-off-by: Nikhil P. Rao <nikhil.rao@amd.com>
---
 drivers/net/ethernet/pensando/ionic/ionic_lif.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/pensando/ionic/ionic_lif.c b/drivers/net/ethernet/pensando/ionic/ionic_lif.c
index 339a3c4c5b43..909781f06496 100644
--- a/drivers/net/ethernet/pensando/ionic/ionic_lif.c
+++ b/drivers/net/ethernet/pensando/ionic/ionic_lif.c
@@ -358,13 +358,14 @@ static int ionic_qcq_disable(struct ionic_lif *lif, struct ionic_qcq *qcq, int f
 
 		if (lif->doorbell_wa)
 			cancel_work_sync(&qcq->doorbell_napi_work);
-		cancel_work_sync(&qcq->dim.work);
 		ionic_intr_mask(idev->intr_ctrl, qcq->intr.index,
 				IONIC_INTR_MASK_SET);
 		synchronize_irq(qcq->intr.vector);
 		irq_set_affinity_notifier(qcq->intr.vector, NULL);
 		irq_set_affinity_hint(qcq->intr.vector, NULL);
 		napi_disable(&qcq->napi);
+		cancel_work_sync(&qcq->dim.work);
+		qcq->dim.state = DIM_START_MEASURE;
 	}
 
 	/* If there was a previous fw communcation error, don't bother with

-- 
2.43.0

