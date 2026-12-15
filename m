Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347705;
	b=x2SH78EYB9Dbu4aDv+NUnpZWRV6V/l8/AdI8aXDacTcaXOr1+sdVz11430RMOBTmNW1Q
	 2DS2zaeAgIL88/DDoq8PAsu/NbvibZWYN8zfT3IDYqj2JjTaSiYaGR80Ix8Bwz1h9iWLh
	 feHoTqGpDqpNqFXMYuEH3UPjSR3M8FoYF9q01qv1OrratkuL3iK5HZVJZ+EjNVJTG2qQ2
	 PGm0+LNHTsS7MWN3S2YyjbYHRTZYY70RQDxcXAOjAyL4qvcmLySVa1DI/Dt/cIPxvjQzx
	 zbu64sco7WmYqdKHCRPM/0Pw79hfmH6VEXNLOfyYJHBpHnB174+hXr3B/GqDvNKb2nw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347705;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-NV-OnPremToCloud:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=EOVFkm/D1VwVFjPtreHnqnhvDF1B70EUvly7DrSVhi4=;
	b=BV5FTLdW5P/SDZRYZb0iOwi6ojTX7X8ebLfKeEqldM5ytKclHKKGIS9z2Jtrp1+C7ja8
	 XLC8cWVLTx3M03965trh5wzUIFzGUDHGl3A3EgphkVeGXxqs1LRNaQMk7VvwGS10/Rdse
	 H1CMB9UOJqx4zixrVE2p8UgSNEobjpQ/U6Er2xrN4bqiqO6K+cJOttfu9j9ShpuPCQHfZ
	 AYYNx4LdnRSrKMhujWNw9yaBp56aLeJn4jsnp+GJiH7nhXAXH7G3fDC4Ql2oHcGz3j9VO
	 80xo87SbLSAXgYqxm1kObi3++K4g/kR4MBCtJmKsCWDeT+YsS2KRH3mq195oNQJJo3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=VRwpC86C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.64
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012064.outbound.protection.outlook.com [40.107.209.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63598606A324;
	Tue, 15 Dec 2026 15:15:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63598606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=VRwpC86C
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ax3KxxlJO6HwWh6V5gcIBsCdz06qIbOWZ9bKdwjk0QBiY3yKg6NOqN47dRSQJUdXSwQDeLUtqWeAz4R2HDrSLWPSUTUrDQCi28b3n63i8aU6+gm8L+7vEhm6B2dvhUgwRWCpIK54DqGtvnSjtc6FvF0vglHRnd/NhF85kDlXP5AzdWlJQ3fqaI0jfZubjt8YRplZtPkDQuETMV5NUV57iFrIktGH0GqL+OmUTnO6dpyTThdeX9JW042ZGgRMWwhiSiyyVUrzr2JFwgd6AyPov51jaWUk2EBQYHfsTMbUn2otKPmB0AhEdepLGLq68TF4cjnZx9oAwEY27wrPXShq2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EOVFkm/D1VwVFjPtreHnqnhvDF1B70EUvly7DrSVhi4=;
 b=le2yTtvX3vTcyBA7w9491iTPkyajYv5Ml6ui9RLnPXqRmHONHcsIn7gkVHseuLIOFL5pVUdla2Ui2x32XDiCLsh0z41qlhRn4N4RJqF9xam4qBiLuQuM2UOSDCqrQTmayNK7uUJWJT24nwE7YoA2501NBiRHKJ+PHA3ggZ/56tZxPKmsVaNGLvRHnCDf0KJs4F4LMkrw54exhWLcOEq2++9U92IjNO4oBBYLbSt3N6rBkZFy6ue8PIc9vBr70PXs87mcQmiICY7btTsusNAYhbOsloucTFaz1aIK1RmtEoNG1irSGKEr+VlB5y04W4jETxRfr7WaUBFzLw12RaeTpg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.232) smtp.rcpttodomain=secunet.com smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EOVFkm/D1VwVFjPtreHnqnhvDF1B70EUvly7DrSVhi4=;
 b=VRwpC86CTtPh8eqBu/wgryH2fuq2+pBEzPco9ZfGZyBRmiT/0snG3i2AlyO+nnEfPgEjKCzoBaTdB+Xptp1kapDyXxlmiLRB1My25tAQrj+AU3mSHf3xl89yts70xhdcPqaigRYMR+L+5Q2gWoMnIFFEk8jFJkYw4ZasWx0h0fwxph+CkBu2feBUTZ+r4IwhkCJyvZ69WbAPMVlWvKcXrRFUjH0b3AZ/HlLGATw8m3S4nCkiaa9Z/Li3oaQz0+of2cjNM/p2WM96um75imC/JjnQxVgdvk7/jUxUtJwJ5mYv51gf3/hV8jzxH0dK+P0laKJ8387bMJO85nbHTwHwyQ==
Received: from DS1PR02CA0016.namprd02.prod.outlook.com (2603:10b6:8:44a::15)
 by LV5PR12MB9804.namprd12.prod.outlook.com (2603:10b6:408:303::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 15:14:58 +0000
Received: from CY6PEPF0000004B.namprd03.prod.outlook.com
 (2603:10b6:8:44a:cafe::ae) by DS1PR02CA0016.outlook.office365.com
 (2603:10b6:8:44a::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 15:14:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.232) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.232 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.232; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.232) by
 CY6PEPF0000004B.mail.protection.outlook.com (10.167.247.136) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 15:14:57 +0000
Received: from drhqmail201.nvidia.com (10.126.190.180) by mail.nvidia.com
 (10.127.129.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 07:14:23 -0800
Received: from drhqmail202.nvidia.com (10.126.190.181) by
 drhqmail201.nvidia.com (10.126.190.180) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 07:14:22 -0800
Received: from mtl-vdi-603.wap.labs.mlnx (10.127.8.12) by mail.nvidia.com
 (10.126.190.181) with Microsoft SMTP Server id 15.2.2562.58 via Frontend
 Transport; Tue, 15 Dec 2026 07:14:19 -0800
From: Jianbo Liu <jianbol@nvidia.com>
To: Steffen Klassert <steffen.klassert@secunet.com>
CC: Jianbo Liu <jianbol@nvidia.com>, <herbert@gondor.apana.org.au>,
	<davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <willemb@google.com>, <horms@kernel.org>,
	<netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<antony.antony@secunet.com>, <baijiaju1990@gmail.com>, <jjzuming@gmail.com>,
	<zzzccc427@gmail.com>, <ipsec@lists.linux.dev>
Subject: [PATCH ipsec v3] xfrm: use cached offload ifindex when migrating an SA
Date: Tue, 15 Dec 2026 17:14:13 +0200
Message-ID: <20261215151413.1253082-1-jianbol@nvidia.com>
X-Mailer: git-send-email 2.39.3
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
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY6PEPF0000004B:EE_|LV5PR12MB9804:EE_
X-MS-Office365-Filtering-Correlation-Id: 8eb716c8-603f-428a-4436-08df5abe2e36
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|36860700016|82310400026|23010399003|1800799024|7416014|18002099003|261022113327099003|10067099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|261022075727099003|261022105027099003|261026121527099003|261021135927099003|261028144727099003|261026140227099003|6133799003|11063799006|56012099006|4133799003;
X-Microsoft-Antispam-Message-Info:
	kNggL3PNmkvLyXRoxw80puyL/lJq4YYCH1CvIBDFpxysBdI9kda07El2p+ZOvcP4b6O8GlJhZ8RPiTKfgxx/IxdpJEWdb+e5qaUSOiJXqGPQQ9C7g6YgkiQ+dpuvwRbrqyNUHd6J1XncLCcTKqGbZodPES247Trli630ohMwdv6KOEX8ALL8N2wtCg6Mu9CwzFb25k44X9k6XNiGEojaCw2DMV2MaqDPsK91lEf+BOHvwdCw8ZHFkKZ/Ld2e49RolybnMW66pDDut01uqXopgXBGDBMqyfJl9V/HUHxZVeeVsL7DwZ+KlRawoEFdoCHnAJiPWlQkK2SPnTm2R+4ZeVIwOm8ZTXYewaKJpznK0mivs7r++ZikRzwWA+Q2KUQpK2WXmxPdKz80FVjBQnqPFkiKCUwyf5GD3juwGq30lGYhXeUIXAamXLxCyAeYQNCrHyaCm5H2nuvV7e21ymUDayGRia/ASIdfqqvlbGsyHdvWGz/3RPTSPiFff/MgUEBYiZw5Cb+Iu0meYIv52B3Ult0xljMkXODQqLs8hdwjM4xn9jPmjxEeh7aVKsxkWou1g47YYtR/BDdfV6KIFkB/mU80aONiEzbvYGpRjTqdIP+bfIpuTgsfHV9egnotgC8TEQmxhYoiboAL8SbodU6qoRl6jzO3YDGCkRmqvNAJ8WNQ/DOtFV1YPjYb+XMXIU28+YRPCzcDMc+gYb/63uoiAg==
X-Forefront-Antispam-Report:
	CIP:216.228.118.232;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge1.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(36860700016)(82310400026)(23010399003)(1800799024)(7416014)(18002099003)(261022113327099003)(10067099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(261022075727099003)(261022105027099003)(261026121527099003)(261021135927099003)(261028144727099003)(261026140227099003)(6133799003)(11063799006)(56012099006)(4133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	fkVfHtECt/24/WyiTnQ9zlANL9k46SGMwFq+lhKTpsqky5saPhwCVBxRCkJM1Z8bWcoI5wRuM0Xo3zzC1o/xY2z6n0MF6ffPojjXQhvLYS9I6F8aw360J6a64Du4n1h3OvCWManIe1BSbpi2f8dp8KxjeXgoRfNlow1CnP/zPtgGNiVSmeBNgkYinO6uVTHdtt9ZQrgpBLN1vX86jnLmmEs6JsNKu70Xboh/dddvuR0qeCamTfzRHLElwRy6um+RoRWoohDdTDAe97Y5/39G/Qs1MNrC1dRn/HYHXHogZ0S6dKXDdSrZYQb3yObFpU8g6EXLn/3SxQIXRYPCx6BhbvOFzJLxZ2PN3/Zf8CYO4k0zVVJwKVds4l+eS+amrsUoaJ0J7nb1K+KOp52kdleRQtk7/NUmXCIhrw3GHuNpgtp8twl6PQPucLJKJoxKO2hG
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 15:14:57.4187
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8eb716c8-603f-428a-4436-08df5abe2e36
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.232];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY6PEPF0000004B.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV5PR12MB9804

From: Cen Zhang <zzzccc427@gmail.com>

An xfrm_state reference keeps its offload record alive, but does not
prevent xfrm_dev_state_free() from clearing xso.dev and dropping the
device reference. xfrm_do_migrate_state() checks xso.dev before
xso_to_xuo() dereferences it to obtain the offload ifindex.

With XFRM offload and migration enabled, XFRM_MSG_MIGRATE_STATE inherits
the old SA's offload configuration if the request omits
XFRMA_OFFLOAD_DEV and does not set XFRM_MIGRATE_STATE_CLEAR_OFFLOAD.
Device unregister can flush that SA between the check and the read.
This was reproduced by delaying migration with a scheduling probe
while unregistering a netdevsim device through sysfs.

    Migration (xfrm_cfg_mutex)      Device unregister (RTNL)
    xfrm_state_lookup_exact()
    test x->xso.dev != NULL
                                    xfrm_dev_state_flush()
                                      xfrm_state_delete(x)
                                      xfrm_dev_state_free(x)
                                        xso->dev = NULL
                                        netdev_put(dev)
    xso_to_xuo(&x->xso, &xuo)
      xso->dev->ifindex: NULL deref

The netlink configuration mutex does not serialize with the notifier,
and migration takes the state lock only after this read. The result is
a NULL pointer dereference even though migration still holds the SA.

    Oops: general protection fault, probably for non-canonical address
    0xdffffc000000001c: 0000 [#1] SMP KASAN NOPTI
    KASAN: null-ptr-deref in range [0x00000000000000e0-0x00000000000000e7]
    RIP: 0010:xfrm_do_migrate_state+0x1f06/0x2c50
    Call Trace:
     <TASK>
     xfrm_user_rcv_msg+0x3b3/0xc20
     netlink_rcv_skb+0x133/0x390
     xfrm_netlink_rcv+0x76/0x90
     netlink_unicast+0x504/0x840
     netlink_sendmsg+0x7f7/0xcf0
     __sys_sendto+0x425/0x470
     __x64_sys_sendto+0xe5/0x1c0
     do_syscall_64+0x115/0x6a0
     entry_SYSCALL_64_after_hwframe+0x77/0x7f
     </TASK>

Use the ifindex cached in the offload record at attachment, as state
dumps already do. The SA reference protects this snapshot throughout
the read. Pass the cached ifindex directly to xso_to_xuo_ifindex()
and remove the now unused xso_to_xuo() wrapper.

Annotate the binding check with READ_ONCE() to match the concurrent
WRITE_ONCE() in xfrm_dev_state_free().

Fixes: a9d155ea9b44 ("xfrm: add XFRM_MSG_MIGRATE_STATE for single SA migration")
Signed-off-by: Cen Zhang <zzzccc427@gmail.com>
Reviewed-by: Antony Antony <antony.antony@secunet.com>
Signed-off-by: Jianbo Liu <jianbol@nvidia.com>
---
I'm sending this standalone patch at Cen Zhang's request [1].

Changes in v3:
- Send only patch 2/2 from v2. Commit bb65a0da99bf ("xfrm: Serialize
  offload stats updates with x->lock") covers patch 1/2.
- Call xso_to_xuo_ifindex() directly and drop xso_to_xuo(), as
  suggested by Antony Antony.
- Update the lookup helper name in the race description.
- Carry Antony's Reviewed-by.

v2: https://lore.kernel.org/netdev/pm-xfrm-core-objects-candidate-0050-v4-3c6b8c5369a802e9be0e-2@gmail.com/
[1] https://lore.kernel.org/netdev/CAFRLqsX9Zxkt_hAAU1vJ-dTicb9YdjAkFk0HCB6VaRsOX77oYA@mail.gmail.com/

 net/xfrm/xfrm_user.c | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/net/xfrm/xfrm_user.c b/net/xfrm/xfrm_user.c
index 784b2e42a0ed..54e651f692c5 100644
--- a/net/xfrm/xfrm_user.c
+++ b/net/xfrm/xfrm_user.c
@@ -1240,14 +1240,6 @@ static void xso_to_xuo_ifindex(const struct xfrm_dev_offload *xso, int ifindex,
 		xuo->flags |= XFRM_OFFLOAD_PACKET;
 }
 
-#ifdef CONFIG_XFRM_MIGRATE
-static void xso_to_xuo(const struct xfrm_dev_offload *xso,
-		       struct xfrm_user_offload *xuo)
-{
-	xso_to_xuo_ifindex(xso, xso->dev->ifindex, xuo);
-}
-#endif
-
 static int copy_user_offload_ifindex(const struct xfrm_dev_offload *xso,
 				     int ifindex, struct sk_buff *skb)
 {
@@ -3498,8 +3490,9 @@ static int xfrm_do_migrate_state(struct sk_buff *skb, struct nlmsghdr *nlh,
 	} else {
 		bool inherit_offload = !(um->flags & XFRM_MIGRATE_STATE_CLEAR_OFFLOAD);
 
-		if (inherit_offload && x->xso.dev) {
-			xso_to_xuo(&x->xso, &xuo);
+		if (inherit_offload && READ_ONCE(x->xso.dev)) {
+			xso_to_xuo_ifindex(&x->xso,
+					   READ_ONCE(x->xso.ifindex), &xuo);
 			m.xuo = &xuo;
 		}
 	}

base-commit: bc86677763374a47d1722270f7bc5d37d586708a
-- 
2.39.3

