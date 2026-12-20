Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797738229;
	b=Rr6jSqY85GhQeSwLCykaLcRO3pxWN77psfBUlzUgqQpn5TctKGWXTmm6Cfwo4d5P3se/
	 4CvCTpZNCaUjtU48ZFfooECnFYM2eClXS/HryfUS/oJhqBYIGYc9/xBwOQCoaRpRor23K
	 70CUuamH7wCQYTCObktb6nn+pYMx8gebx5XDHnsmSesgB1Fw2EappuCokF1JpL51ZKS47
	 6UK0iUFUzIk8QbPL+r/0nLvmIfc/dOpm+4WkNQrSJDIFAvKN27uQIC5wC3zof7PA67Gem
	 Eg5RByGMhgC/v8n/8/lBFmOMDnOpIIqspqwp+mWypXjcHf/sWpdIvyaKOGwynoPwHsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797738229;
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
	bh=C7Q2MyqSDpqRpxBJ69ZZnkHWxARHmWekwBBBDiSW7hc=;
	b=lWqh5oW7ylh0UcpenUDGgBcTyNLCXRIPNkVvOoKP7BD6nZvfmuApkHa7Qu/fEu/ingEd
	 ha+HY2EDKjjGziC1JMb9s8Z+2fQIN+XxVcn+XZRB5840FND2zkwTnpaOBTOHGuB6rsw1+
	 639ZBIUD59x3w1Rk+osxtNsJ59B6FSry3bYU6RrX7XKKVjygM3rS7JLYEcNS4YQjTRREm
	 xacY1bxdl/jsQoqpFG0QQuJyCe5jc61n0SoIOogtoRHM4Ye1+VE0Gd4/S1UY5al8IpoVA
	 p15wF5u0FeUVXgC+dNXqnA0eHu0NExWZWfI9cT/P0rs/CbUq/7XKHN+5Udb69U44rFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Ty6LF6B2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.10
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazolkn19011010.outbound.protection.outlook.com [52.103.66.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 060B8606A31A;
	Sun, 20 Dec 2026 03:43:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 060B8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Ty6LF6B2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hIdlc0Y+DDt6kTzD+0qZmBaNyCIb8YhAB6OhM05nO5PDEmMPNZWd0ln/SiCLfFhpd93h4U3528AgJ0poCUjjRAmyrf3u5/FcNoH9wyvf1X5w1hciiUSjxKY1vE/KtsGrhUvqoyoxTaSP/aGXGcyeryk/e4rJoHpMeTmfoJFcf1xow15rxdlclqNrKdTUrsmm8D6mGDVNINj2ktBuJNJtFfDHJN6k0i2K8QAjvUbUumQfeNUUe0O9rDq6OW4KJ5UyUgZZRHSmItakTkqQP4owbJVXJNFu54RPplM3QknuMyGjYCSf8DHRmALakQUIuFdLdbgqYkfgZrHhd/4wAFb0ug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C7Q2MyqSDpqRpxBJ69ZZnkHWxARHmWekwBBBDiSW7hc=;
 b=f/xMfwW1sMguz+8rn3L5JmoXgi0d7Tw7OwdbgzmKBsahva2KsNrlEqbkKltScLCTsvejlkrheaEKy7jrQQOvzYUT3rOdO9q9qc4FyCLB+f1owrGoSZIlTaSUAP2VcZOKdikEWWWTHTtM0UO+XHVum08N1frYrfW4O5lySR4hHT8S70wOtapNo1JlWK+4wGrrkSYdceqorNt96EpoklpxohNmC3wgUSLJTuh3dhUCAgAekuH2w8KPa9rqALgf8QzsoN+5IngSLw4CxkKDA9Q8140DygabEbIToLsjxkeBEZ8O829P2/RPG47UlkEy6oOwtn3S3aL0K1fC51brtAsq5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C7Q2MyqSDpqRpxBJ69ZZnkHWxARHmWekwBBBDiSW7hc=;
 b=Ty6LF6B2g5HLb+Y/gwHrk7aF7bQ5KPnSMNPDWTDEMQMMDPRMTxMsjW/P4AsRB5v4VHAiOY4amlys80aspqzZsjy4sB8z3EQBE2qPAyd4ebm87mQA7lJxXydOszdhmuZs3Ud7pFH4vIU7EF7I8y02Su4iCRDTvrRCuqlm9WPa+9Yr52RBwk7KbF83SaSFSj3RWDu1GnyDYn8NmZxMWfyaiWIBwKlFBTGdAw7byklUqc4iqzGSzAO42MDJgpG0FoLqWw4oOdCANrTy0xj/cOB87eE/8QVWLgDC4zHAqNkBAV8L6hHnBHbikzdnzGKomCOn+QCDiQ8MHutKLI1LJiLUZw==
Received: from TYCPR01MB11607.jpnprd01.prod.outlook.com
 (2603:1096:400:37f::12) by TYCPR01MB18497.jpnprd01.prod.outlook.com
 (2603:1096:405:3f2::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Sun, 20 Dec
 2026 03:43:43 +0000
Received: from TYCPR01MB11607.jpnprd01.prod.outlook.com
 ([fe80::def3:5bc0:3bf5:6e64]) by TYCPR01MB11607.jpnprd01.prod.outlook.com
 ([fe80::def3:5bc0:3bf5:6e64%4]) with mapi id 15.21.0731.011; Sun, 20 Dec 2026
 03:43:43 +0000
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
Subject: [PATCH] ptp: ocp: initialize system timestamp clock ID
Date: Sun, 20 Dec 2026 11:43:11 +0800
Message-ID:
 <TYCPR01MB116074E6255BBF4068168903D895A2@TYCPR01MB11607.jpnprd01.prod.outlook.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SEWP216CA0008.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2b4::15) To TYCPR01MB11607.jpnprd01.prod.outlook.com
 (2603:1096:400:37f::12)
X-Microsoft-Original-Message-ID: <20261220034321.574-1-jq.zou@outlook.com>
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
X-MS-Office365-Filtering-Correlation-Id: 138cec58-1689-41ac-9e18-08df5e4b7175
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|16041099003|19110799012|8060799015|41001999006|4140399003|25010399006|260925184616899003|15080799012|24021099003|23021999003|5072599009|5062599005|53005399003|40105399003|440099028|26104999009|3412199025;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?p6NLdmqguwzI3A9s1jsI811I2BPKaA+hd8G+7AknF7a3NDeWWoxTGk7mb+Iv?=
 =?us-ascii?Q?fnHnNVwIk/EgEXstfHM3t/uzhxqzIwvibDInuoSmtsMQT0KLSetz9Xoh1ZLK?=
 =?us-ascii?Q?NFCJXiPt3ZPw+ylK12tO9U/SaVKhEsVeuX7mUu43Wh7SbPa7kfJAYx9MMw1p?=
 =?us-ascii?Q?pzSXTqqXgra+pPAEnqv4kFGGN8ia3EA0PtsFatD8jU8M4JlumeQCkqf5YP1X?=
 =?us-ascii?Q?plZrpmKBIiinAUrPrDvgQuajryZj0VNEOsvZnrc7+wgLYEiHqdos3tVoJZjh?=
 =?us-ascii?Q?tqI/5u94DLiKAmTm56h2/0+tiialBOEDKqPvfhCqVuOBS2TH7wUZJNSfFd3S?=
 =?us-ascii?Q?2nt/AVmrbFEcQfkt+ou+d160PjAzRzt+gaf6tZ3RhPX6qqh4kUdECrcFfY3E?=
 =?us-ascii?Q?WeCclCqg6h4TTIuWzBxBQ7TSZ/PuALwl7kTfJgI9SFBYrMuu586MImlZUcyN?=
 =?us-ascii?Q?+9jZpLoUCNIninkhyvp+q1LhRNKc/goVYtIPnpy3lLt6PL/9e3yTsa7sTswJ?=
 =?us-ascii?Q?T6gnw5z9PE8DLjZjRFq32gUhsJert8gKCogmIQB1NkwmqPBBIQleS+I5HheG?=
 =?us-ascii?Q?bAOIySfaUvF1FNRQLqELVIDMN17mfo1DxEI8a4GOnWWlMcN4FxAYmhHGpR3Q?=
 =?us-ascii?Q?3S4xTYoX8hFP8ylS6ZZDu5lYKHDjUU0XsmZ3Kkty8I6cKLjRJCOxKKXSKkXk?=
 =?us-ascii?Q?CnJw0zXGw2qbj1s5pGQyHHYWiNx4qaQ/N801ZHRNA4RGkwp7hZYuIsZI+al2?=
 =?us-ascii?Q?zz4HpnWZ5CXpkn5+8bBikULsli7yd+XpzOmh602jcEutZvaHx2FM89qNYnQp?=
 =?us-ascii?Q?XguWYDpkiBMjCPnPFkSWZHhd0gUlaAAdBb1cTg5VJbLkWT58nL0rpxMyMu7H?=
 =?us-ascii?Q?DdOVpgmSKJv8YYfEhYi6U57IbKpNRaLLxmc86dn4yOVUgWGE1reBjs+sc4MS?=
 =?us-ascii?Q?6fxI3n+EzzyMoRwiO/Y9yH2a92KRWdNLyIAS5iFYXV53USyq0CcUdfgJ5z3+?=
 =?us-ascii?Q?8sBCwufAUHjNMeqi8Xxs+6dOGuK3VRjQEBOdRAkAq9/DvV4=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?kZAY2ezjdrPVXKBRb6hIna1I8xDRXe4Rl/vLtKMOCup7k4rcCEsv/zLJcHfU?=
 =?us-ascii?Q?eXGj1ePgz6q/yPPltn+xREAp+Mr0TxQHMlkHY9qsHMhOCQGJo1w9K6NYgSK5?=
 =?us-ascii?Q?qbRgcePIDM3y9dNHU3mba9BmsyUf7WGVdNcm/o3ALoyFCs/fbz8ZEGeNyRWT?=
 =?us-ascii?Q?3AWaNhRRROjUwhSk/sVu36uzFjAvFhaDudWtgfwD9g9GBj/A0QeVxXwG8TGV?=
 =?us-ascii?Q?BgPiVDZnqUtW+Io2txy3CSdpbo1YITjnLSx+EsF9fGfCG9EJJlxaC/Z2fhkE?=
 =?us-ascii?Q?5kg5ZR1oWIOmt12yOa2zl0EeV53l6YT2DTO6hovsgbKeWH4uMscmNwRqNFs+?=
 =?us-ascii?Q?JWGxMcPQEcAnKnZwlgiWcfYTUltGqJimxp8Yeb9ohgr3RgxC79ucBuWdg7SR?=
 =?us-ascii?Q?62BCDQNKuqODfHRKYHt8kroKh7BQyMzPp4Fzs4ohjIg6wdN/ahLh9ejEs/8t?=
 =?us-ascii?Q?uS+bju5mtfsyVn3iawF4s6WHjzbMEMpWEXHGzdMBz5oM8xXOPXWMWveGpJfx?=
 =?us-ascii?Q?UGtBXzNrzQUiFOufwAYW93L1UtMIRTg3fCuAm9YjEW4KeWcKw38avwaOaR1o?=
 =?us-ascii?Q?wpqiHYBc4CrtTe8co/YkRBTh903UfLbeIJ9gyIeAMqOiE5d6QFtgBRDxb7ZA?=
 =?us-ascii?Q?2YQ7Tv8hv9pfqJAkrE5oNL7sVbfeFE7gQM4VfbIYWfKa4LtJH/GZoj7xGHSI?=
 =?us-ascii?Q?eDHaejrf2mH3+jzQMKkq7AMDVeHBZvlnWaO4/Fb/BcGvW6YQb546KcLZgOa7?=
 =?us-ascii?Q?+2L8YXitFNwN5PkxrRcXL92tZyr10pS68/oJLnuacUM2VYBsrjVDAXVbbWg0?=
 =?us-ascii?Q?vU3TmesirbEsUdU04oqx5Bgc1GSTzluWsQd2xIF0OtlkBMBrPfYeh7ZzxnvL?=
 =?us-ascii?Q?h6aNB+UOVAMC/0tI/OvgFsivWbugsBfK2aNLJGAWPVM7AD2nZQx2QcWrajif?=
 =?us-ascii?Q?IDSvx6lGgXj+gOZA+2cAaM8FdTUASjs6LE/O2Vw4IJJXIry9M54emw0O6K26?=
 =?us-ascii?Q?/KjO+JovTuVnJbEDV6kd6QmH8IZuLs+ZUHTjZYb+EHRe5r+w9xvxq7X2aMGi?=
 =?us-ascii?Q?9cHLp3cTZsvvUFQzTfaZR/pi2Phyl1fgGsT1e59oagWOVDQH5CVeYm35NkoM?=
 =?us-ascii?Q?vuo9e1HlZfeL6Hbt+4v1bwMLZx2B0ntwQsW4c2CVQupyusqBJkac0nK063yK?=
 =?us-ascii?Q?DPWewBRZ5bv4PLciNyiuX4+9OTeBQXUEOpgN7pr3trPPeCgo7sZLwLsjxPAp?=
 =?us-ascii?Q?4Wr38VTglriGEnu+M+ULyy22Iy+lRoDc9yIGF4BPmurxKMm1jNL4skCFj4T1?=
 =?us-ascii?Q?LUYsAiFRE/yj5G0htBUO98G1yFC4FGrHHhL1twruM0BnbiXrhyiLvseH4b95?=
 =?us-ascii?Q?tutaXpwyHu/HFaFeld6a5LtIKpqh?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 138cec58-1689-41ac-9e18-08df5e4b7175
X-MS-Exchange-CrossTenant-AuthSource: TYCPR01MB11607.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Dec 2026 03:43:43.4953
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB18497

From: Jianqiang Zou <jq.zou@outlook.com>

ptp_ocp_signal_set() uses only the PHC timestamp and should not collect
system timestamps. ptp_ocp_summary_show(), however, reads the pre/post
system timestamps and therefore needs an initialized clockid.

Pass NULL in signal setup and select CLOCK_REALTIME for the summary
snapshots. This prevents either path from sending an uninitialized
clockid to ktime_get_snapshot_id().

Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Mingyu Wang <25181214217@stu.xidian.edu.cn>
Signed-off-by: Mingyu Wang <25181214217@stu.xidian.edu.cn>
Co-developed-by: Xuan Tang <26031212449@stu.xidian.edu.cn>
Signed-off-by: Xuan Tang <26031212449@stu.xidian.edu.cn>
Signed-off-by: Jianqiang Zou <jq.zou@outlook.com>
---
 drivers/ptp/ptp_ocp.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/ptp/ptp_ocp.c b/drivers/ptp/ptp_ocp.c
index a8cba2f64..c13910a47 100644
--- a/drivers/ptp/ptp_ocp.c
+++ b/drivers/ptp/ptp_ocp.c
@@ -2317,7 +2317,6 @@ ptp_ocp_signal_irq(int irq, void *priv)
 static int
 ptp_ocp_signal_set(struct ptp_ocp *bp, int gen, struct ptp_ocp_signal *s)
 {
-	struct ptp_system_timestamp sts;
 	struct timespec64 ts;
 	ktime_t start_ns;
 	int err;
@@ -2328,7 +2327,7 @@ ptp_ocp_signal_set(struct ptp_ocp *bp, int gen, struct ptp_ocp_signal *s)
 	if (!s->pulse)
 		s->pulse = ktime_divns(s->period * s->duty, 100);
 
-	err = ptp_ocp_gettimex(&bp->ptp_info, &ts, &sts);
+	err = ptp_ocp_gettimex(&bp->ptp_info, &ts, NULL);
 	if (err)
 		return err;
 
@@ -4387,7 +4386,9 @@ static int
 ptp_ocp_summary_show(struct seq_file *s, void *data)
 {
 	struct device *dev = s->private;
-	struct ptp_system_timestamp sts;
+	struct ptp_system_timestamp sts = {
+		.clockid = CLOCK_REALTIME,
+	};
 	struct ts_reg __iomem *ts_reg;
 	char *buf, *src, *mac_src;
 	struct timespec64 ts;
-- 
2.43.0

