Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797475454;
	b=AAt9TWXNqk2fWF3yEmh3BicmwsJfkeljZtiJeEezhkCb581yTKyrAYtrd1tZblOMxMNF
	 tJXWTiPkxO9LZvKO3LqieWDWMRFE3+4zrhIx94yK8wCCVO+MMGsvmmmwkSX1c/87bg4Io
	 M9ZYGDKVs+ATd9qhw3VaBq9SckTiWHr+SUA9Kk5WU29ACFxFtsqzUhyyhyDOhKCbmgmoN
	 La9uQ2agO8DF4tGm/wB3t06JjC150b3X8bFtT0QDzwtPWLUAlb2zV+DoQvXOaBEz8TJJ+
	 jb9S561BkS+Xm5S1qnT1iAl7FgIxaCosSNjG7J33EwgxyPsaZKdYSQe5N2TsT0084AA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797475454;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Subject:Date:
	 Message-Id:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Uj3vF1/3cS2R2MQABM3WaWdTs01FrwDwrhxKkdNfpOQ=;
	b=QhQ0DZtazZ1fC8n1caTFpWXdhmiNdPK9Bz2If/4cXbeUXHuIzqQ1dzxitPIaI2WK8Fx9
	 NSdteqWWi3dYpSunyhkxSPgq6qkR/k/cqK3VBWb5HJRAGq+ltnHvmtUz03NuDBVSU4e36
	 iXR+CxWfm1GEMCnP+geOt1u6LliewPu2V0qeR7ZRLC1MiobzO42s7YeDwlL0Z0wMnJPmL
	 d4pNhJ8bwVuIm0cTP7HTu6lck/312NQh1ICGG0LR7qvx80LghTV1xJZVGrWfE/XRfnzqL
	 RFcc+hIuL6ii8DgMUBHTPQcGH4+cjBPyAQUV7ZkjJaA0xmaJX4X5wHat9A+tiRKw/jw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=rZVVXSch;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.54
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011054.outbound.protection.outlook.com [40.93.194.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B1CF606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:44:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B1CF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=rZVVXSch
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mdDuWHb14aaKX5Eu0WmneWXlN1SaRiowPv6exr565fsheoG0KtslllByuqdWwimQyOT1FdTagYMZYHsDwS/FAOiFZ218uxJWc5we7nIJ3GuZxNsepqyV13PJEQkxqIKjnssQLeIBt8lbm8sWEk7Jyy3b3PuoEglqAG5fsqiL38VzUZK0pxOjIwpmnqwNemO8a6UsZL+f1VfbHMCb4nIIeceX/hAv9nbAqCR98T8oGiabpmfWTOXM3Cy0qYg6gd2ytJAIgaI44nAgZlMKjS6Yn25rElF0VTFKKMS+IzNG4jwt+15FwAnhB4kPRZqtVn4wSqkJ4a/mNA85VhyljZZ4/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Uj3vF1/3cS2R2MQABM3WaWdTs01FrwDwrhxKkdNfpOQ=;
 b=ZcqEPWF4mVnF4bCm4CeZZQfeBPaxhrfF/JhpfNLoja+v3Rzn/ixaDRf7IJw4sPorgSA/vmMaBlndZ/GWfWyWWebo2L8MKuzLS6LojEi44j9KopXCTxD71iEC7XvR01VW6W5GxUHWKoBOQVZ2sgrw4qoVJcT8BIWXvDobxbfx5i8oJ9t0f6XJ4B3up6TvJ53FQZijie/87mjiTTFYBezkEpY7mqygMV5fpCFWDq45/mqxOGLlws6gWKkiLDF9H7abzyBMXOL5gDfDw3ZmFUJIHe8uvXfh/OkDaH9+nFEyoLyNKkANfzy6Jkf71Q9XJonZplfmGg3c8tkKLctmJSmVXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Uj3vF1/3cS2R2MQABM3WaWdTs01FrwDwrhxKkdNfpOQ=;
 b=rZVVXSchRfDty+pvqI6uxn//oPVWnWXJ/LBxW8grM43TQGA55rj8Bp6FT3VyOuoMQUpJPplOHckoqpq0sKReenvzzZvrn6t1KtiuE1UwjYxkpkHNPpJHop7oxff7o4RZVlfe3PLZ3oH2N+I64Y2moiE1bL5IYV7RLXBUmgisQPyUczbPYlrmTwE5GWB7GZD7pGqO60RWGpAPdTNJ3N/KNlwFw7uuH1ra5nTj4XtQSdTqJQmvoUSMyv8IzxQNNGAlm8CSYeeYUdMzA/wRpPtgBuA/RYNHwWd70gX2NfDC2Bc/ZEX4jrlNaPe/eUu1NlgEj+fDZSXbYnqCnpYwzPHcaQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com (2603:10b6:a03:2d3::20)
 by LV9PR03MB8392.namprd03.prod.outlook.com (2603:10b6:408:366::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 02:44:10 +0000
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01]) by SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01%3]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 02:44:10 +0000
From: tze.yee.ng@altera.com
To: Alexander Usyskin <alexander.usyskin@intel.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] mtd: core: drop the module reference after ->_put_device()
Date: Thu, 17 Dec 2026 10:44:06 +0800
Message-Id: <c37837dbe706e510e51193aacc47a0643b838162.1797474953.git.tze.yee.ng@altera.com>
X-Mailer: git-send-email 2.19.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MW4PR04CA0045.namprd04.prod.outlook.com
 (2603:10b6:303:6a::20) To SJ0PR03MB5950.namprd03.prod.outlook.com
 (2603:10b6:a03:2d3::20)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5950:EE_|LV9PR03MB8392:EE_
X-MS-Office365-Filtering-Correlation-Id: ad8d7b17-7f8d-4125-935e-08df5be7a087
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|55112099003|18002099003|10067099003|56012099006|261028144727099003|261102130727099003|261102123227099003|261021123027099003|261026121527099003|261026140227099003|261022075727099003|261009223027099003|11063799006|261021121427099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	MR+gZmuznrtMEJZAcDmg9WskAwHmocXkzvFzPlLPJSmz45bOWK40Pv87osSr03JaHIyR/4HMLX4jvTjZuMawpGDOJKy9mQmETTXdjBY68C6BYxDGWCqrJF3tw9Z09KDSEq9IygWXSst1tujspEy/3pxsymIxa6QlZgj5XSIgoqne5k6f2AJflPJkmHGWGnwtFnzBS5RVNGxBwC3HGGlU/orwLAiZOdFWrNMChwrHQMHsYjv9+Gb/4bUD2EaLhlCXGA2Z86R+EBEJDzyVhy59lRLTsNQcAR4c97y15Vti9ogEGxNsotEiYGDvsbBxvsPBFuJgaR4zgZ53mL4P6Qz+oFK+xPy9tGIZkfm3Iu+vh02mkZafUcuzrEx8aziYUHEoDVfdDCPQ17AnGu+E9mXyGyxiYrUNb2WSrDmlxbNm4XYTBYoh0uuIua88tjv8QEuHO/7Sh7uFGZme7AkMNCInVSoRrygGgRq+tClXlojo/e4gKaCBvjh9X3eSDAl0yx6Qj42SCj2Zi+sjRPj91jRvGJ/DHgRycU01R9mWtkhNQ9FFpGCr7eQymIZwRQhCSgbnZ0O9A3iaqptpoLpteo6OuE8tqhYxpXZ7htWopk9esa7o4/80UA5UaSm+kijfwjV9
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5950.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(55112099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102130727099003)(261102123227099003)(261021123027099003)(261026121527099003)(261026140227099003)(261022075727099003)(261009223027099003)(11063799006)(261021121427099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?hZdca1LkDJCEoRPbAYGP0fslwctb1cgKeaLsmpkiRd4qHXicHI/Y3RgAQuGr?=
 =?us-ascii?Q?MP8Ks5YCEp4/Suv9gc0hKoCrY9x7YDrOJoUpSCCdPPjurfpJohgMCrSE1pcV?=
 =?us-ascii?Q?al67aB4trJoqjFvQjd6Tm0zCQhLC6+W0E4Kk/7/04RiFX8ttfBAJ1AiyAcjm?=
 =?us-ascii?Q?0zMvrxQ5KRREOgvqfnb7DQZvEcOhNkxTOHBh3Of1WFANvJS0L20deH1KanUZ?=
 =?us-ascii?Q?vGmfFeLYM+KJrkX8t4AS/Ge5v8QLZLp1eYVaJh5zrxfCHoDLQJO/xM/DWiOm?=
 =?us-ascii?Q?WVydWpLpXvbvEHljVk81NyspNPzXPehU1+rsxoj3UxfjullCCBHUdzgR2obE?=
 =?us-ascii?Q?OvJeri5fk4iQZfQCnOkzwjvBUCAXwZlOIbbxYHClvRz01HdNa5LQO5Z/ffcl?=
 =?us-ascii?Q?LOmoyD5wBp0SHF83w5aaxUC7RnaH32Fuurl8wXL4uJjRjfyHU+nWua1ok5lk?=
 =?us-ascii?Q?vg5SU3HTvm9OkezVuXk6GUAGvdOeFlZztdiyLiuKWPX7aJIK/PcrYJ8c7Ij8?=
 =?us-ascii?Q?jXTCHbLGgMbz6elPxllkXkSPO2ahACIvMqPwRhetuQB/tLKRTYjl3YAI0Wu5?=
 =?us-ascii?Q?iBob8wO5TpLIxHLqpmUDkE8xW5G06I0emSBRAH/PoygYHpdqV53ldogOOrpp?=
 =?us-ascii?Q?z1ZeIXRG1IlEGT9M0pXrmy0y6kfN9SF9cHl5ANP/fquPuX/kAob3KZcH1qJg?=
 =?us-ascii?Q?kucXlqVnB2CzIE4hWQTiKwVX1q/1DMGRC8i86xfDD0yrlwiwu9AknOIEgUDv?=
 =?us-ascii?Q?E8nZKO3Xb1CfrdUpfdmNGvBLcVnjpc3dIRIQYnrHpELW1WFeTB/mxCJJ9UMA?=
 =?us-ascii?Q?yw8/DzyrpdCmN1GjmQre6JOfzxfrQ0Bs6NnOMsKEb/5KtlzOwikDkMpxCA6q?=
 =?us-ascii?Q?U/HEDb1yKjqHKgl0n1johUPR4S8F0PoxykuM+eEKZ0ag///pTocpk2LComAA?=
 =?us-ascii?Q?muajr33aerzuV2PeICbC+VXIlHPPGff1LwH00hCNlZC8Iby/eexYD1hR/W/0?=
 =?us-ascii?Q?9Tck8BLxQIcwryGSPD15XyvihbAdRahbj90irwMHzpb8OVfj68ZrQsbCerS1?=
 =?us-ascii?Q?GXwuZiXmLkSTUHcklph2zJRlJU1tUXN0Vehhuidvhu6cd6TwFiFG9TkgifQd?=
 =?us-ascii?Q?cQ4rd2TBLGWdbjw+tHaPCKavVqnd8+PK42E/wn32pF0eb/56dkmLjbpso3Xj?=
 =?us-ascii?Q?62cogYUTd+ru2REFveKzZssllJVusJCWBrA0rlKAhuCZn8hTQRuNU95al+2s?=
 =?us-ascii?Q?Al9d//WtRfwJer8/Us02gnIO/gxfzxGotM8sNM9YsjbkOpP1qMuHq8RzO1uX?=
 =?us-ascii?Q?w/kUf2i5Ovuukfpx+tW859ZyN34C0ch4wq+1HoFvoB2WFYwib+kcMC6ALRj7?=
 =?us-ascii?Q?hYIY1BcTNB9hk0MqqlDp0gfSCPxR7uJNgGzgyGLj8MBjDNAC5NB8pecp/uxU?=
 =?us-ascii?Q?rMmKB9q52dzZwUh1gqL2a1DFdhFNclPj1OpBh/7LPggcddfCn2aJWLbZCzgF?=
 =?us-ascii?Q?W08+6eCtw7BVvwcB5/+Xn2EBhYAUj1W3rqsfsZNxShhe7e/PJuOPFd27fVwX?=
 =?us-ascii?Q?ay2X3WufASqE0f7v9wI1fwcbAP+n+0QrlIts1TGHvtBxtwVW81SIkAFzoulG?=
 =?us-ascii?Q?oNdCUA0hPTXtoG/Jf6ygiXZVHla8q0FORoRKMixY56WtwiOYZhrZkMdnREG6?=
 =?us-ascii?Q?1ORStTYPgcWR4oQ7JjOCXa4X06Y43P7V45wlxL3+TD4NoOBG3ramRkIUmf3o?=
 =?us-ascii?Q?1JPnY54l4g=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ad8d7b17-7f8d-4125-935e-08df5be7a087
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5950.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 02:44:10.2125
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1OVlcpT789dtN7YqwD162ZZuWlBpznJMxDkAtBjwsQrloWUTKDr6JdF+c776G2QfgHC7gwtGS3gkyFT0Xdxekw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV9PR03MB8392

From: Tze Yee Ng <tze.yee.ng@altera.com>

__put_mtd_device() calls module_put() on the MTD owner and then calls
->_put_device(). ->_put_device() is code of the owner module, so the
module can be unloaded while it is still running.

This matters for drivers whose ->_put_device() frees the object that
embeds the mtd_info on the last put, such as mtd_intel_dg, where the
kref release ends in kfree().

Call ->_put_device() first and module_put() last. ->_put_device() may
free master, so read master->owner beforehand.

Fixes: 79c4a5625021 ("mtd: call external _get and _put in right order")
Signed-off-by: Tze Yee Ng <tze.yee.ng@altera.com>
---
This was patch 1/2 of "mtd: spi-nor: fix use-after-free on unbind with
open handles" (v3) [1]. Michael preferred not to take the spi-nor part,
and I asked [2] whether this patch could be sent separately. I have not
had a reply, and the fix does not depend on spi-nor, so I am sending it
on its own. It is also listed as a prerequisite in James Hilliard's raw
NAND series [3].
[1] https://lore.kernel.org/all/20261022035352.52129-1-tze.yee.ng@altera.com/
[2] https://lore.kernel.org/all/abe873c7-1cc8-460a-a964-e2ca0ab5dfa6@altera.com/
[3] https://lore.kernel.org/all/20261115-submit-rawnand-retained-handle-lifetime-v1-v5-0-cbc49c5c5e74@gmail.com/
---
 drivers/mtd/mtdcore.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/mtd/mtdcore.c b/drivers/mtd/mtdcore.c
index b170c3144ca8..bb51a57f29c7 100644
--- a/drivers/mtd/mtdcore.c
+++ b/drivers/mtd/mtdcore.c
@@ -1435,6 +1435,8 @@ EXPORT_SYMBOL_GPL(put_mtd_device);
 void __put_mtd_device(struct mtd_info *mtd)
 {
 	struct mtd_info *master = mtd_get_master(mtd);
+	/* master can be freed in _put_device */
+	struct module *owner = master->owner;
 
 	while (mtd) {
 		/* kref_put() can relese mtd, so keep a reference mtd->parent */
@@ -1448,11 +1450,12 @@ void __put_mtd_device(struct mtd_info *mtd)
 	if (IS_ENABLED(CONFIG_MTD_PARTITIONED_MASTER))
 		kref_put(&master->refcnt, mtd_device_release);
 
-	module_put(master->owner);
-
-	/* must be the last as master can be freed in the _put_device */
+	/* must be the last use of master */
 	if (master->_put_device)
 		master->_put_device(master);
+
+	/* _put_device() runs code from @owner, so drop the module last */
+	module_put(owner);
 }
 EXPORT_SYMBOL_GPL(__put_mtd_device);
 
-- 
2.47.3

