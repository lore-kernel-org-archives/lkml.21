Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796945791;
	b=Dy6QPiaHiUvutLbNcrAMvsh/tTL00DFNYFcBVvwN4QRyXxz2mGE197Rt4pTK7jqH4f3a
	 XAxnH297o7WyN03q1x0bb4drb6HzbUI4RqdxaX/Hbly+9av13mSt5A5OJxZhNXb60Lwm9
	 7foEdTaJdfxDwsEyw4qNR+sdbpstkb5yZqDSVr7kVS+koWITyQgEoUUUz4btRMid7wEMh
	 eWrpjEJGnxzgrcS+wAxETAoyXZiMXERLy7airHug76aX4HLaxMjcvwZlO5dq6F2mlRYtU
	 c6CTLeTtX5ncHIeY8ojN3bpvRiyCVdAHfWSMBWY0xifwf2DTf/W+kKSnvEh2B2gezzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796945791;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=cqFQ8hIkjIOJCZ3AViiv3rE3ybrrBSMi+Xv2xIZbG/Y=;
	b=5fU2EAgwwO1XeWC7l0Lq4gl7HCtFxMWRena+7B9soUfqddGacQoL6L5D1MZ5VRD8tzIV
	 hUDdlnTUhyU8VX8i+C5hST0/CRHnOZpT5AmYIX19itkcWUxKJwEK4baOt1J/4thTCyTYB
	 EM+NicK0Lc2g6Hhq3rsWLCCh+QQnqol3152ID4/xRIliwj8qpalGVx4eCnX8CZmQYUBPy
	 hjjCtzEZ4amHxNFa4o8TsAS2Uj2/btTWxq8sZXvQeyILFcwIEdj4yfF7NINNfBk6Uaij8
	 VYdF9Iy2daGj1mpYRo4TNbPXs8F6+SqiRce43P4ux7UVNeXyaH1OdI+3Pe8n50jG+Mg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kiMBvLpN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.19
Received: from CH5PR02CU005.outbound.protection.outlook.com (unknown [40.107.200.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E2FD606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:36:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E2FD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kiMBvLpN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hW8ROof9g3JWWik7/Z4zdrOAC4Jz/Ri8ZkPl1LqOtuD1lsoLpIrJ9Z28XTikj04s3p/rohutxDNrq+hh1VPbGpk7TDqUcD4NVJr4JPZEh/BjCs9evQxkj4ynkLcjogO07JWmZ70/Jxmb0uxmkK2+WI6SMIKZs3/N3nUf4YUnBWPTm8S+gn6JY73blzpnyx5+RhbhJi/9XXgIZTxlOehzfACcXsrwpHWmx3aCgZymaP/vLWSnkCLOwPD4jviEqcOeWfZB6IMo9Ue7WwEcKUK/WK61Gxp7DWFnP6ORPcRUAgYDHT2zSSHd1+sMvu6YZpM6ffqWZomWqQ3cZNtIh26ydg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cqFQ8hIkjIOJCZ3AViiv3rE3ybrrBSMi+Xv2xIZbG/Y=;
 b=Y/nssJi5t5ehFS/QnlmyD9G6E2RdMM1nwAx0TJ9LSBGX7S9bmZS2pRAXzRWHwGQXRP6C2CqNLzIalSNXMw2CbHmHUT4YiYcaRWe7EaVOEH52WWZkiqgTKJX7kM633vY7/JSXyk2r4r+ZzSYPmMkuMilTdTgn9axuKbjLdnch+J8nsRDaCut0QTNg25mUjzhrCuLWvBtcZUlqrknP6Y45krYHlSzPVHeEyOawRtesFaPaXc5BN5B1fiSs65vl8ghrAUzBioMZcbTUK+wNpE18zVv0cMbNVaVUl42kf5FzTKmi7tSE1l4H/ycz+FSLBAZMK+kS5vUvRCiYErmXmdj5Fw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cqFQ8hIkjIOJCZ3AViiv3rE3ybrrBSMi+Xv2xIZbG/Y=;
 b=kiMBvLpNP+flnX9hhFGdyL00HQqcE8S/EAkk4BjjJ/bV/KwlOJq8PgQQ9PTavUF+hyeE2Sa/MWM/gbdDwfWwxzJT4hc5cmfB6/m09gRtz0TFA8X0x73u0wB9qKRu0be+1d3vLFbwoOcDaB8+EmIQHTLQhD7dMDEo0YndEU/WG9gSBvZkYm/PXBjWViWSY6h2k9PFlSxtmvrNth5JZEcORyVpW0PCCNrfPHKEI54gwOkt9aYDjUw5WA7MtPPAsRyHCK5DmNwXKqZNi2SmCx+q8R28/EtweX8D6j5R/LuS57xSPn1N2ckso/GDA8EG0kSP2CrBL9PPPtEdtZYjSMpfbw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
 by IA0PR12MB7698.namprd12.prod.outlook.com (2603:10b6:208:432::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 23:36:28 +0000
Received: from PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0]) by PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0%3]) with mapi id 15.21.0688.011; Thu, 10 Dec 2026
 23:36:27 +0000
From: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>,
	WeiXiong Liao <gmpy.liaowx@gmail.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] mtd: mtdpstore: Fix attaching to and detaching from MTD devices
Date: Fri, 11 Dec 2026 00:36:20 +0100
Message-ID: <20261210233619.1830090-5-aambrozewicz@nvidia.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TL0P290CA0006.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:5::9)
 To PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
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
X-MS-TrafficTypeDiagnostic: PH7PR12MB5974:EE_|IA0PR12MB7698:EE_
X-MS-Office365-Filtering-Correlation-Id: 4a38600d-e685-4a0f-379b-08df5716690e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|18002099003|10067099003|261102123227099003|56012099006|261022105027099003|261026121527099003|261026140227099003|261022075727099003|261028144727099003|261021123027099003|261021121427099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	ywQchsCW4KY7NiS3JKqKWSdBgXfGizXAfSVjQG64i5Q/SJgO8axB4gbZODAXHe5K5xqAOY0VQTo0217ggWATnU+teBM2TTYzW4VHTT2cF/1P09+K8YxzKZVGa4fiNmg1Qt1ju6zACyZwRhxI+wzxzeZ3wbhBzdTXevfhYi/3KOgw/IDy+rOb2+A2Vrqz4mWd1jLTUPljmdNYfkD8bYiW8SCzwFS2EhBwV9pS3zDKCpBnnAhv6NaZXcrmZN56iyglPIBCR6+BJPBnJpduMDBjVJHN20xegmEftPbzIJvo2zQzSVVebbPTHbtsm7sGS/3ItgSF672BBEEgeIW6QzdTTCZcle1l1adHUA9kR1LrcdlgzL06bwVDCwkhbwWv7742x7kEukcAW8KXU5zJVo4mI+ihqgHiOEJjIZHUdggRsq+jJsZsghq1xHds57aJHpgDBhbs0b+mFCsEf92SMLznxtxBoOZj51J8LbnEfRdK7T7jsDcryRP/ttDkeY4MJYeaTtmIYlGR4oTSFkdz6ootR6uPLS1vHHxkN/1q2C3nlR7q3Z/b5vD5aBHN1ZSgyoVHZky7err+Dhh5YGnHoCnNfXKWLDdrgOj09iQxf+blq38I80tmc8B9pnKOG7Jg4q2MWLDUnHcXrtg9rW8rXVLgAtd88w3uMEudaksFESYEJ8E=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB5974.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(18002099003)(10067099003)(261102123227099003)(56012099006)(261022105027099003)(261026121527099003)(261026140227099003)(261022075727099003)(261028144727099003)(261021123027099003)(261021121427099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?4qSXol/iuOOkdhjd+82QsJpsROcRGivysMnRNnTId1ufFpe6jK9+01r1yQuE?=
 =?us-ascii?Q?Zn1EzQpHAAMVnXrfHN+mlFtEvYxidbmMZf02swyBWD0772QNiq9vLdGObd7n?=
 =?us-ascii?Q?Y/6EIQ5ZFzIxx8squQD6Od8c54EHuaK4MjzGAl7Xtbk/X/IwUKyy3OAVaq8t?=
 =?us-ascii?Q?loXQWCldbXuqVjmAQgGEcFubQae4oKZ9/SokZh5Km2bSR8T9LMibyMEDTeA1?=
 =?us-ascii?Q?q6zf2dFFQAjiV8iLQ6KvLBHt7hVdiXk1opt9ZlRzolEca85aPH6ZkOxy7odi?=
 =?us-ascii?Q?LgNKY5Pl+AjcJJJixi6NSlWJiryJeszqYxaJNSo/KDN2o08lYMHjy0OHp73p?=
 =?us-ascii?Q?jKoA38doLOrzautuAtPqZqMa/TjLEBmObXu/obCZHLFHlItSkb1G9beKIAy6?=
 =?us-ascii?Q?SXs1OB/CPsseMgSAThCWVIFrBrBj0hYU6jKv33mFbSUL7nO7YDsLLN2ZEt6J?=
 =?us-ascii?Q?xAsIiROZC7YioJELD1Ih5SiyM4k+cAL0iCmzVBDDNdLmO7bmd3bJM9SU3AK3?=
 =?us-ascii?Q?lWW+x8VWeNkCGpc8URGz347j3VaSroGiPSWFownTmm4T8Srp9Y/47AgCfL3/?=
 =?us-ascii?Q?6SuFfCFQG2Xg2jFC1WS8xywRbhUjT+/DnC4JIEeXbi0EFnHfLQQ6vfv95air?=
 =?us-ascii?Q?ubjMYSp67Mz1omLNC3PXNat5dq7dPFGH9hJewNHWPVHZAyFQZPPNJfqiL/jd?=
 =?us-ascii?Q?xRIsmO+vhI1cD+cZyLKzV3P6C3t2/oH04yik1oU2Ris4CxI8ke7QhzeUYFoS?=
 =?us-ascii?Q?ro4tknrkxzAG2Pr2V9pMqoZ2Fpg3P0v/p4BRzUmqMyDAO9Kf+FbwEyHF4/qk?=
 =?us-ascii?Q?KDOmjHXj3wcruDFpOMpJKtqbw4X/jdctTC8MatePEvmOti1//vQwcmVkkjzD?=
 =?us-ascii?Q?PcSVS+miezXA9BShWUgR3X2eARzGQ4YxO6CybIR/GVmxNJlkAA/tv2uWm+IV?=
 =?us-ascii?Q?UDxxuYXM/417rJSsYt4S569jJOyYjHI0LhXxxUxy2UDo+dEPGsIgV8OAfg6o?=
 =?us-ascii?Q?5X0LZRgrE1u/Os4H10c0r7XckiBin9fByxJ8pd1HY8SfgLHVi9RcwzClCJDr?=
 =?us-ascii?Q?/jgYTXqrUC/8/ZmDU3gqddSHMzJVF45B49HvQ/KE9WU32/SQMSol/s65782S?=
 =?us-ascii?Q?aPHBjSKcoPmltNoeyRYq2rrg9niRp2XNuTii1dS4xozi65JyKS772w0cMOxk?=
 =?us-ascii?Q?ijgFt5/SReYZK2wKjVPKX3cQ2vtahMNRs+qTHRZmMyq4eVR33ZkUcneAcFj0?=
 =?us-ascii?Q?2PqhvFhLRJKEB5PRw8TRJBNhma7++ws23g33V7eP1PvBRv8O9yb1Tpoxr2lv?=
 =?us-ascii?Q?F5p1DJslOjU2Sdtejug8L71utIneHSIR8rkZjDhlQz/+u9IaMfVSljf9JdrN?=
 =?us-ascii?Q?SCUD+mUMmTfl45wvqesJLDF+P2L+/rByckN3YIYc7LHIro+vABAAIFqmhRNn?=
 =?us-ascii?Q?3tTNbOT3R5qprg9JDjUje7I29BLeqbx7pJYC5EG/9OMLEuCjbmBzdAL5787N?=
 =?us-ascii?Q?NiO5LO7hpGgEnS75QrEcFgLryjXp1sG1p1LrmBEfFCtT6pmAhoU/l56QLj/9?=
 =?us-ascii?Q?+VGLgV0T/WhR+fgNXls5X4sCWbjjTOWm7Wd3aHMm+ltNehr+90a5bwErJLpt?=
 =?us-ascii?Q?PHTd5yJOSF52z+smglbVNNKzz7DNC4CmvxdRLK0Bl5qY3t7nBtJ0sT/r1+0I?=
 =?us-ascii?Q?dnWkE3Ysq8mSjrRtg8zwIdJslFV22m1cKV75BPXV5fxQwqu2Pb4bxcC7WkZU?=
 =?us-ascii?Q?gSQsIa7FLw=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4a38600d-e685-4a0f-379b-08df5716690e
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5974.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 23:36:27.8087
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IeVEgl/Z7hlAaXYjyHThzbKoGlQ6z5sd6sMqxwUqZLijaFFuuzluRzgn373cXklkbcLgA8YbJOBLk/Gq5AUwbQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB7698

While a device is attached, a second device that matches
pstore_blk.blkdev, such as a second partition of the same name, takes
the index matched on removal and can replace the attached device's maps
before pstore/blk refuses it. Removing the second device first detaches
pstore from the first; removing the first device first leaves pstore on
the freed device. Patch 1 ignores such a device.

Removing an MTD device that matches pstore_blk.blkdev but was rejected
by mtdpstore (for its size, erase size or write size, or after a failed
allocation or pstore/blk registration), or unloading mtdpstore while
such a device is present, dereferences a NULL cxt->mtd. Patch 2 fixes
that.

Attaching a device while pstore is mounted dereferences a NULL cxt->mtd:
pstore reads the device before register_pstore_device() returns. Patch 3
sets cxt->mtd before the registration.

All three go back to the commit that added mtdpstore (v5.8). Please take
them for stable together and in this order. Patch 2 is written on top of
patch 1 and needs it, or removing the second device first leaves the
attached one on freed maps. Patch 3 applies alone but needs patch 1,
or a second matching device clears cxt->mtd while the first device stays
registered.

Tested on an x86_64 QEMU guest with mtdram and KASAN: a v7.3 kernel with
each patch level's mtdpstore.c built as a module (mtdpstore.c is the
same in v7.3 and v7.4-rc6). Without patch 1, removing two partitions of
the same name, the attached one first, gives a KASAN use-after-free
report; with it, in either order the first stays attached until it is
removed, with no report. Without patch 2, removing a device rejected for
its size, its erase size, a failed allocation (failslab) or a failed
pstore/blk registration (ramoops loaded first) oopses. Without patch 3,
loading mtdpstore with pstore mounted oopses. With all three, none of
these oopses, and a device that passes the checks still attaches and
stores an oops dump; after mtdpstore is reloaded with pstore already
mounted, that dump is read back.

With pstore_blk.blkdev=3 and a partition named "3", the tested layouts
that attach a partition attach the same one with and without the
series: the named partition, or the one at index 3 if the notifier
reports it first and it passes the checks. When the partition named "3"
was rejected (too small, failed allocation or registration), the
differently named partition at index 3 did not attach. Removing the
rejected one oopsed only without the series. With it, in the
size-rejection test, a new layout then added, with mtdpstore still
loaded, attached neither the partition given the rejected one's index
nor the one at index 3. With the series, each run that attached read or
wrote only the attached partition before teardown, and only that
partition held the oops dump.

The series applies to v7.3.8, v6.18.67, v6.12.121, v6.6.164 and
v6.1.194.

Prepared with Claude Code, which helped find the bugs, write the
reproducers and draft the patches; I reviewed and tested every change
(mtdram under QEMU, KASAN).

Adrian Ambrozewicz (3):
  mtd: mtdpstore: Ignore other matching MTD devices while one is
    attached
  mtd: mtdpstore: Do not detach from an MTD device that was never
    attached
  mtd: mtdpstore: Set the MTD device before registering with pstore/blk

 drivers/mtd/mtdpstore.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.43.0

