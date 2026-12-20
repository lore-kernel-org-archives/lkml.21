Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797738257;
	b=rkpT5oy9TEnYzYzY4c9iijVRlRKxFg7kWCO34KQIPMoZqmE1xi2fmbudwHI9o6ZSiEak
	 6VnOCsuh+sIZd47Lb2zI4ySuTH8toxbC19+eSnrypjLr3U7TpwTcki/CxvcbUTaPDRigd
	 v758impfqG8xsmZJDyHbutmExztxrgt/fx2HxKqcTL5YkFJCJXq3faYZJiwreeJy+uNaN
	 LZdJeZR2z+0seDsvUTD0GWThHi+sJ3SzWPoUWBr9JuM6j4j2brJ39Gj5Un32UchJdQT+K
	 1DvIdElLik5PHcy0XKHbQjYORa5Ff4JFr1jZh2Pc+lPEUhJj7xCsi7DvjbwK0pkwJBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797738257;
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
	bh=zh0o71Q5j980IvFNmv61Q0JUdKNxIlgCqOY3sNN9xic=;
	b=q7MbnS32d9qjjl3AflQ/dnwP+SE3Bm1fuVSSo5hw168YbobXhkNQnBxziGOYoRHuVy0L
	 KCyxgTnkaNebe1saLSodrxCxSfHgJUcprjcwdZyMANL7bM4Yt2QFd63ZVUFAMffsOu2+7
	 HLJdOAnzdLG4AMw6tyEgX3cdNNzvVKRLoH3f0pzslyeTT/oTBLUFejniw/gq3y9umIby7
	 euu1qgNyx+RmrjazytQ1ut+Zs3u+jdpDzInwGyBq2jWeCFnC7F3CwjyltbHPuI2wUXOuj
	 xAt3CESMsd9FtX3+8wDXTDs7UPaVfxEyS6wx3VMeDDowrC/H9DqSIYof0v7JOQlk5AA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=fA6rafBW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.24
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazolkn19011024.outbound.protection.outlook.com [52.103.66.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3F7F606A31A;
	Sun, 20 Dec 2026 03:44:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3F7F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=fA6rafBW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=izO5ZM6TSVp5dJAMWEe3IoeyWuKmmOQCvUIm1/7e2ORhgdFKtzC1WIpHKiCYoPxiGTiZvNCfK1sajvoCoLKi1aMgcJGyaTVOgLxMG8+PQ9eQPZR0RgPHAf5MtejQABnjbjVq+/OVA/c5je/mRcpG2vGC7ex035xmy7C/NjPzh29lFXZkRxHtiHl43XUiqH8yGlMsp874JHLtuxLd7gLAVA35uonBcP8WV23t0QBCuGnBh6Od9qQrbEKTURjNJqvxYFiEVw67JBCwbxR2Zsulf4jKopbCtv/FTkqiBHSsq8T8yJXmsjTeaol5ibeuc5E/ACLEO9gYbMd2xAFlmSzvcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zh0o71Q5j980IvFNmv61Q0JUdKNxIlgCqOY3sNN9xic=;
 b=EUENvXQ1ZU/jGzsujMF7yHZb5WcQzouShOHad24XKQHVPR9HVca+l5gOLiSMNThJaQoZcn0FTdyvr136VtqnY1T2efyISHKLF3w9FbDnlyby12oZxhjf5FqPcSJ7zVAN6mGawWNEYSDwkDDD5eFrgsckUq7uc3oC3albSsktBFeN9HTpmeRKNB+3dFC+JA08XyGUdISadWDgF7teoOI6vUH9mTEoLihBmw9eMmzPz5JG2hKR4CL6TysLJoV7vz3SGfA5S242sD6PelOv5TwwcYxf3Jq0On4pw9ABp61OnkhWCj0UAEY5OkeKfkkufTRR0Tx6UFs6s4DH6qnBG2uzgQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zh0o71Q5j980IvFNmv61Q0JUdKNxIlgCqOY3sNN9xic=;
 b=fA6rafBWmVQVNrz0AQlNhS4E5GQCLG2Tcw7mg3laocLxXUxxjcXL7maVO4k0/5Flv5tOJz1iGgrsJrQkR9Pcp08EmMKqwt2rKPZb+NJFncWXB7w+u4RWmWd1XpYFP+RzwyyTAghKf1fZrTTgYXy6gTEP2bhm2SbVr0I0K5lGezc8FdAC+GilkXWtkduvWta19e9qdbtpLPMXHD9lJ6WslEZtmUdSL6KjqEaY1egZr/7OBNbJ6ctCIjWUZ61yDPknld+AmQgAEgPZCZVb+sZuR9EXNIeu+iGms80lEURbQT49SvPnkMnYWQZU5XWmENEAUDzA1Z3mQNCftTDzPU4AuQ==
Received: from TYCPR01MB11607.jpnprd01.prod.outlook.com
 (2603:1096:400:37f::12) by TYCPR01MB18497.jpnprd01.prod.outlook.com
 (2603:1096:405:3f2::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Sun, 20 Dec
 2026 03:44:11 +0000
Received: from TYCPR01MB11607.jpnprd01.prod.outlook.com
 ([fe80::def3:5bc0:3bf5:6e64]) by TYCPR01MB11607.jpnprd01.prod.outlook.com
 ([fe80::def3:5bc0:3bf5:6e64%4]) with mapi id 15.21.0731.011; Sun, 20 Dec 2026
 03:44:11 +0000
From: Jianqiang Zou <jq.zou@outlook.com>
To: Richard Cochran <richardcochran@gmail.com>,
	Vadim Fedorenko <vadim.fedorenko@linux.dev>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Bin Yu <byu@xidian.edu.cn>,
	Mingyu Wang <25181214217@stu.xidian.edu.cn>,
	Xuan Tang <26031212449@stu.xidian.edu.cn>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ptp: ocp: handle missing signal output resources
Date: Sun, 20 Dec 2026 11:43:49 +0800
Message-ID:
 <TYCPR01MB11607AB43FC9D08A395E6F586895A2@TYCPR01MB11607.jpnprd01.prod.outlook.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SEWP216CA0092.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2bf::18) To TYCPR01MB11607.jpnprd01.prod.outlook.com
 (2603:1096:400:37f::12)
X-Microsoft-Original-Message-ID: <20261220034355.671-1-jq.zou@outlook.com>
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
X-MS-TrafficTypeDiagnostic: TYCPR01MB11607:EE_|TYCPR01MB18497:EE_
X-MS-Office365-Filtering-Correlation-Id: 17b8dbb2-d9e1-4f6d-e49c-08df5e4b823b
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|19110799012|8060799015|41001999006|21061999006|25010399006|51005399006|260925184616899003|15080799012|24021099003|23021999003|5072599009|5062599005|40105399003|440099028|26104999009|3412199025;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?KnpdLIAXYqyvEr0gOGFMWBD4s0bImm1psWs6gF0Irtni0IfhSME0n0xBiIom?=
 =?us-ascii?Q?kq5TCtBwq+3rkerEdipcR5WlcaHeIx07jjHAVi9jRcSpr+lWb21rte4wShIV?=
 =?us-ascii?Q?DLgMhVn04w9Xu+YI76SNmW+qeXlvHQJQPA4XERX1zp1ESIWmm7nL0x7Sjv4o?=
 =?us-ascii?Q?OzxOUTt1YyZloktJc5EhDtG7xWcLFNy8vvHQGJi+y/91UX2kQa/kkxtoE39l?=
 =?us-ascii?Q?cNEBQf9YVem/MFAlWtb+OWyAMFuiqDgtL86RdbRhOVctcLOh6jrX+TANyEhb?=
 =?us-ascii?Q?JPmwqy5SVnh79o7M9HCF/OWdBmu+nVCUuPytff+3eZ+Ip17sARU9FoBxlZvR?=
 =?us-ascii?Q?02YJyaRcYE/y3gYjsJ2A3bS/VjlgeTu1QX/86HRsW+dAOXitlSTsZmFsNtKS?=
 =?us-ascii?Q?i520FeqCGZibE/esKJsRRuAbTolSf1H4mjkB/dEee29ADqn20E+6+BUzLmTl?=
 =?us-ascii?Q?ogvjGuG6WdlQuQdno3fwhAsoxecm+lGhp1yGHnHWC3FMoFOtHmaoANxzlCN3?=
 =?us-ascii?Q?3gYnjJ7beJg9nmcU08XBH4osabIh10UWZWApxvzQ4bUIzp7b0G7YMWbI4XiH?=
 =?us-ascii?Q?K/Guz+aFcdSiWQoaUfrP19KMDL4MdyHki3tUnS3A9vBcXAyC4MRj9t/yESxl?=
 =?us-ascii?Q?ZVpL6BJ4pGO6XvSJdaFWXjMhJbB+RbaRq8iQ+fTFYuaybhO6QY6o3fWTNcH7?=
 =?us-ascii?Q?geWXR7h0MEV6MAGthzUzV/G0mZFuCkcfbbuuw8AoCkVjm3hXRkfP7SLEINzV?=
 =?us-ascii?Q?rdRqHsWJXRvHiNqBDFeQ4ZoREHZmbiZR98L+/yCmLIWVYmo3jlq5SoFtBGyT?=
 =?us-ascii?Q?lz6O0e8HidE/ThF8EutbOJndoobN/CLe1BavUlLVUqwVVL3HkldOWgzbjM3I?=
 =?us-ascii?Q?5lT2RjzuNjggS9sxC7+8EVxo0xQWy2KDShxP3k2pzEub8+Tiw+lmc8hMgfxY?=
 =?us-ascii?Q?ZWgai984G7cBWAWRIfy65wSOAAHYodK2dBpUNFLlzBdJn78lS7S+/4EJYtMm?=
 =?us-ascii?Q?BW+6TXM4Q+/cV84vzbxJBBpmHA=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?dgko7xTyMVCYafcjJplXsX71Cr7N1lWCIoNfkIsDdoVItHToD18bdTRp1E9N?=
 =?us-ascii?Q?nlAqtHUvT3EjFFxDSr17saqXNJt9tHlPXmTc0vaZh/rlb6dhsMQhQchDlLfJ?=
 =?us-ascii?Q?XVRKZrXHsX+JDHJWajBD3ASBE1OJsAwmDGEt27Ky/w1dDkdyVt3fTdKO7jgM?=
 =?us-ascii?Q?RuXxr+DZX7F+lUiEy0zbV8KYAZCBlPoFSQDh/9Gd+h+AghiS91vLqokUULWY?=
 =?us-ascii?Q?k+OgSbQTb97ZMXs9VfwJMspY0wbcVsOB55ZdjtohpYfHFKL1BUU4VMGNUT6i?=
 =?us-ascii?Q?QtgiRaRQi+LemGK597Pqi2BgJJG9v16Rr9ryxZZZvz6lHunk05aL48SO+Opy?=
 =?us-ascii?Q?NSoozZjimcNJ3VG/t1HKzBOxbiYKU5SalQH5NjHc63HGQpKX1voJLWrQ6RzN?=
 =?us-ascii?Q?4JJ4Xa9q3MiM6Y6OJHg9nW4phEqFnqYzDiIMij5I/4oXzbjXod5D/fBRVy3E?=
 =?us-ascii?Q?wok9mBBDHl+V2h+1REuwKwCdMldnRuS5WiEh5l6ewDT/8KyH/O6RxMr2vhpx?=
 =?us-ascii?Q?ozuni3PnomH0DdtOAeZDAZ1u3UKGmPWqEYLVgIeuVzi+ayBJ3pT16dukt3n1?=
 =?us-ascii?Q?HAYhl/RmJK/1GanmPgfTh77PBrofNU5H6qL2VauvG5xPhu81pluDQfBiLEPc?=
 =?us-ascii?Q?WCcDGU2FQrmAgFIOQBrCZUZ22qshL0nXBRzeBpmfMu39wAyGALt47TIjzqTz?=
 =?us-ascii?Q?+XJWUyDToTWu9s5Ikk+4FtFqrKFIlz66vmYOSTCFtNqej6uxMmtsR7SDMOJh?=
 =?us-ascii?Q?tTdObVepXgG0lecSuSG/NrMxOhgJ+DmcEG2y2h9lPdaUsV2H1J91je4S8Zx2?=
 =?us-ascii?Q?Qs9BvAyCKKCo28NSEzMSnoyOtEmCWSFSNxcMFKtYIJq8cxucnpXaNX+hwUaf?=
 =?us-ascii?Q?SYcAwFd1nY7DADwaAmjdivgHy7sp034HX3XpIzHOhAOrRsLt6bDucfaayg6N?=
 =?us-ascii?Q?KAAXsEbCtByGz1HKeLLLcDDxxs6jTK1kMV6RzrC3y2FhKplPP307YnOl1Sxo?=
 =?us-ascii?Q?JpR1UKQakhFuuM4zMwwzCw5UMG11y4e2/m89lO42uvMmpalo/dhmzni1AeUm?=
 =?us-ascii?Q?dKX+0zIXJ5Mn7/MgpAm6CnaoNtHeMOsMk/9AEejaE7nefXmJg1o/Cgkfb4Z1?=
 =?us-ascii?Q?ClXxMiltbdxhiUp6eoq5i0vbT8YqaPBx+Q5nUr4vnhIb/rEezOZ3Fat9npe2?=
 =?us-ascii?Q?p1Ovr8WvR1f5d4CrpWv7+0NGQYiNYusL2LqnkcnSjHHfDXlvheY7ug4FixLh?=
 =?us-ascii?Q?jzPJQIZXoNQXZx2RTLlC6ZHiyF3sDKBE1p0r1DYr93HLM1Wwu4mRZ/c0U0Nb?=
 =?us-ascii?Q?r9M0DsOpKwbbH8aDnAQ86wLbZ+vDnylkbKXIl47iX73F3SXPsPRfG0X70v5U?=
 =?us-ascii?Q?aivH0tLJ3o+ZbSXJpzYL0h5S/FuN?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 17b8dbb2-d9e1-4f6d-e49c-08df5e4b823b
X-MS-Exchange-CrossTenant-AuthSource: TYCPR01MB11607.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Dec 2026 03:44:11.4766
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB18497

From: Jianqiang Zou <jq.zou@outlook.com>

ptp_ocp_summary_show() can visit a signal output whose interrupt resource
was not registered. Skip that summary entry when signal_out[nr] is NULL.
The corresponding genN signal attribute is still exposed by the firmware
capability, so reject writes before changing cached state and guard the
enable helper against a NULL resource as well.

Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Mingyu Wang <25181214217@stu.xidian.edu.cn>
Signed-off-by: Mingyu Wang <25181214217@stu.xidian.edu.cn>
Co-developed-by: Xuan Tang <26031212449@stu.xidian.edu.cn>
Signed-off-by: Xuan Tang <26031212449@stu.xidian.edu.cn>
Signed-off-by: Jianqiang Zou <jq.zou@outlook.com>
---
 drivers/ptp/ptp_ocp.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/drivers/ptp/ptp_ocp.c b/drivers/ptp/ptp_ocp.c
index a8cba2f64..bad661011 100644
--- a/drivers/ptp/ptp_ocp.c
+++ b/drivers/ptp/ptp_ocp.c
@@ -2382,11 +2382,16 @@ static int
 ptp_ocp_signal_enable(void *priv, u32 req, bool enable)
 {
 	struct ptp_ocp_ext_src *ext = priv;
-	struct signal_reg __iomem *reg = ext->mem;
-	struct ptp_ocp *bp = ext->bp;
+	struct signal_reg __iomem *reg;
+	struct ptp_ocp *bp;
 	struct timespec64 ts;
 	int gen;
 
+	if (!ext)
+		return -ENODEV;
+
+	reg = ext->mem;
+	bp = ext->bp;
 	gen = ext->info->index - 1;
 
 	iowrite32(0, &reg->intr_mask);
@@ -3473,6 +3478,9 @@ signal_store(struct device *dev, struct device_attribute *attr,
 	int argc, err;
 	char **argv;
 
+	if (!bp->signal_out[gen])
+		return -ENODEV;
+
 	argv = argv_split(GFP_KERNEL, buf, &argc);
 	if (!argv)
 		return -ENOMEM;
@@ -4332,12 +4340,16 @@ gpio_output_map(char *buf, struct ptp_ocp *bp, u16 map[][2], u16 bit)
 static void
 _signal_summary_show(struct seq_file *s, struct ptp_ocp *bp, int nr)
 {
-	struct signal_reg __iomem *reg = bp->signal_out[nr]->mem;
+	struct signal_reg __iomem *reg;
 	struct ptp_ocp_signal *signal = &bp->signal[nr];
 	char label[16];
 	bool on;
 	u32 val;
 
+	if (!bp->signal_out[nr])
+		return;
+
+	reg = bp->signal_out[nr]->mem;
 	on = signal->running;
 	sprintf(label, "GEN%d", nr + 1);
 	seq_printf(s, "%7s: %s, period:%llu duty:%d%% phase:%llu pol:%d",
-- 
2.43.0

