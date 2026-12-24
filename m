Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798086281;
	b=m/mCTIjObxR69V5y0qkXpVbzh1xnkcwkMk4sP7bVORYp/HlCrGwM/adWIFCq8nyu4Q3t
	 a3nb/dGzBghwZI8Vys4Kcn4QEYQy2MjD+rAMjcxC3eOxlE/TxfprDOqMFLwcw8pCX1LCr
	 doLZDckMK9WSI7paiuPDolZ8DTIkZz6p27PT3gdnx4foa1dDq9Wp62IwmRF21Tw+EvCCG
	 Lh0CMe9ZZYpqVTr8ns90D3kD6etMV3ZUMECW3euxwCHqWiDEUO5Z99FDv49gH9zsfRaqK
	 3svMwwKbd+AOOlAs2DrZ/af9jB+5Y+CxR+3WXjoOIYrYDw03kBmGUVaE5gKLgdi9qAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798086281;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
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
	bh=94zvgymJnKdv0Mg5P5qVn86ppdPGq2WGMruyHbt6cA0=;
	b=q2Vd3Ev2BEGrZv7NN3zYlIrqDuTDRk01USMOZZj8UuLTLKkRSm0U+YroGEdqBmOHipWT
	 guW+6ci9tV9jzwB7rn3jXNhcE2LrVrBc6q4eoBuncO+ucIVrgNaFTPYZH07JR/cRlDRtr
	 LFaJYxo0+JTMpCWhQV9RabrMheX8o6cVYycRj8u38ryLeVIUuZsrhlUGlYz9pE2HWgA4A
	 2dBww5hy1zAc+CPumJ3IYdWcJWQb7cpYEvdru82/HlwhXb74BAs0q6ou122SOm9RqQFfR
	 7n4wESO7/ZNMkX7J8wxTRo3vVcuHC8f2Zui7hdu0y7DLXaHHKN28s1bFHhlmMYWNbug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=citrix.com;
	spf=pass smtp.mailfrom=citrix.com;
	dkim=pass header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=EG1HDNCq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.24
Received: from DM5PR21CU001.outbound.protection.outlook.com (mail-centralusazon11011024.outbound.protection.outlook.com [52.101.62.24])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C2B606A31A;
	Thu, 24 Dec 2026 04:24:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32C2B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=citrix.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=citrix.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=EG1HDNCq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Rgxohr5O+cr1LLKkt4FP1kgM5ocxGlp02C+FpHhovYGyFXqaWwqmPa4gYfL4+j2nWYK03s1eM2Pkj4cb05WajJejpid76eGPZ/7SQUX/CF9UdCVIqpa6w5XQpUhOW2FpvzHk9R8/KGXaaKg/aYsRB8CEGcA4YnqdPvZnVmCXH+3Rtnx+kg8Vy3H4rxVN+YPTvcBWxWwYcsSTBb+r+LdlwqD0LXIBx471rbfaG8XqxjanVmKrvnB91tVh7o55tUSvtTTCEf3xR47MH7BFY/9o53gugSQ5aTqf0w+y9k3KIvhku5AIjO/bbLp/K8DhMzeLeCXBuYZ8oIl9Z4dhTVsilw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=94zvgymJnKdv0Mg5P5qVn86ppdPGq2WGMruyHbt6cA0=;
 b=jpD42c6hZUKXvMPht6PHFaGkju/JPiopnK0r/D3XnwizvfmOoFRH5B2EN5+epmlj0bE4JP5LtFlkKBP4HKrDwO5WYsG7QXOmTCfFe9kvqRYqHYgfBmv7RCD7yN+Z6XZQSbGpgFZuw48OM0k1fy5CJlAKzwk6Gw/PgEyQfAKskPL1S/xSivH6fjj6bI4LkYedO8wfu7O5k9+tlktkuF2klC2v6/czbDdoIxmxWfMGL3Y5S4xL0U6GNcpxND3ofxojTZ0ZrtIuPTa/Lz/ja4VMpUDFfsnaod5yaPHb91rJKXwHGmHuye4iq0V2k4SfLNjATaBl7Ao03WEc3tyLrlnfZg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=94zvgymJnKdv0Mg5P5qVn86ppdPGq2WGMruyHbt6cA0=;
 b=EG1HDNCq+S6MA4J5XvBCRmhqJRxJ7/ZiOd6Nxk/Gg2qW4Kcn0oA+l8eBSRzCncNgfDQT9ECcyP3AP4U+OGbxzbWjSyq8WqRnOqpoiizksoii3C12vBX2h9qQv+0eMJBrIFO2f/zbdFfjHHR1xQBDL54ZbGx9lrxhg4f1mC0Xj64=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Received: from LVXPR03MB989161.namprd03.prod.outlook.com
 (2603:10b6:408:37e::6) by BL1PR03MB6166.namprd03.prod.outlook.com
 (2603:10b6:208:31e::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 04:24:32 +0000
Received: from LVXPR03MB989161.namprd03.prod.outlook.com
 ([fe80::f728:f8a9:4e0c:d902]) by LVXPR03MB989161.namprd03.prod.outlook.com
 ([fe80::f728:f8a9:4e0c:d902%6]) with mapi id 15.21.0731.011; Thu, 24 Dec 2026
 04:24:32 +0000
From: chunjie.zhu@citrix.com
To: jgross@suse.com
Cc: andrew+netdev@lunn.ch,
	chunjie.zhu@citrix.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	jbeulich@aol.com,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	paul@xen.org,
	sstabellini@kernel.org,
	wei.liu@kernel.org,
	xen-devel@lists.xenproject.org
Subject: Re: [RESEND] Re: [PATCH net] MAINTAINERS: xen-netback: move Wei Liu and Paul Durrant to CREDITS
Date: Thu, 24 Dec 2026 12:24:22 +0800
Message-Id: <20261224042422.143180-1-chunjie.zhu@citrix.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <73655b31-46ef-4492-aad0-11302e3c30d8@suse.com>
References: <20261223020640.119272-1-chunjie.zhu@citrix.com> <f6a93d88-59f9-4cc1-b188-9a209a1bcc92@aol.com> <73655b31-46ef-4492-aad0-11302e3c30d8@suse.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MI2P293CA0010.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:290:45::20) To LVXPR03MB989161.namprd03.prod.outlook.com
 (2603:10b6:408:37e::6)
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
X-MS-TrafficTypeDiagnostic: LVXPR03MB989161:EE_|BL1PR03MB6166:EE_
X-MS-Office365-Filtering-Correlation-Id: 0ae0a2c5-e7fe-4480-01f7-08df6175cebd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|366016|23010399003|376014|22082099003|18002099003|261026121527099003|261022075727099003|10067099003|261022105027099003|261026140227099003|261028144727099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	Atu3m9A8Q0c4Ldldn3sNmN715dt/+94LdsvjxoEDdrhURWMMX0U7+ySbyIzN/jexxUrvv4y3SFDJN89kv49vr6IMcscCetQyN/1bYHN/TTpgFWdfov/uqcZet2aHlH6BXZr52OMCW18GdiB+I5OcbjFFq9tFzHH2SUf5BMBPtRfKtPMBLxVAHBKwZoXtGlrIrVaR57ycRcqMTRaY1qyrrThjcTx1qCJOWl9YUQ/DmWXxF2/EH8Hk6LxwpwwOHanPYasNfXXQe6KuiQdwOjvzSXj4FbJX91J/vDheKne/GS60FDX7Xequ5J0nigm55AVUSmF/YLQ7t3nwWsRrJVXExPHaINdYIERwNRRxnjbIGdLtxOaCOX+GE2VMc/x/bQUB+pQtrvQP+5SuYY2QfsHOBrCXPemWLXgJ1yoktaac0ZOHXIkEg5mhyk3E3ryHy9U+OqkjC3QnwHAmgrAu06nb6CHFzR7bBxRsGwfSNfVb1c4FleZlHexFLrxvPIRreCGOBFiO8JdDjsGIsT+zUeq4+8xuuV52iZedNXIWmIQGqE847zhh8vxvEh94PPtipFiLQ0Kw9vS6RC6keYyrxRC32FO88xI8PrXDHSpGjg5Qhleqq8G/dJ3ciTfLOjYRKbaE0OhamPQpAdiCajWIRjeXaT3QJI6McGCjNL6BZBOTh9M=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVXPR03MB989161.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(366016)(23010399003)(376014)(22082099003)(18002099003)(261026121527099003)(261022075727099003)(10067099003)(261022105027099003)(261026140227099003)(261028144727099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?f+73XOUxYBPyjnX61o3baLFGwQaDbL3y7ssabLoC/VIy0gOnkTqhanOT1iPx?=
 =?us-ascii?Q?91SvvkbsNSOus4ErSF3ahMK8u44YHAFQ+/mJcqpJ0KslvAMKwBrudu/77nIK?=
 =?us-ascii?Q?uaCRmtCXEUTC/qsSp5Oem2Ip9Ca05LdkSunImgrbZxCjojpr9dPTYgyWe0GH?=
 =?us-ascii?Q?EKeMmdVcqEfXKG/I89PDHEEGgurWu5GSKA4jCaDs3DkABqXK4gcYKgER67ep?=
 =?us-ascii?Q?M/MltLMxPfpbqoBrKuov/eJD1fkt2hxEVk498FtepQeUQoeLokr9JNzQZT89?=
 =?us-ascii?Q?pJ+/Kx+1irMjyqu7xAouPtu3gunYH2e88Cu6LU8CS6VXMzrGqjX43LR2W52f?=
 =?us-ascii?Q?1WQyWY3hPVCW46FHYei8xAVYpUgCwMcw0OVMj6kdEQcXX1gpbmifl30GJo9p?=
 =?us-ascii?Q?C+0oAUnH2vuIEU+D5X/+0Uwc2epyjkGIKUR5IdWVWUuCG+b9KIwHTjHT6ZVX?=
 =?us-ascii?Q?LESpDtPWOS0lSr8JijMigwGUztkYGuHCzHLMtDpSXUmSMmVGszghHK5xLe6P?=
 =?us-ascii?Q?cVH6i4K44z2f0gwJw3ZIfnNNLjqOFBAFRB/3BnmwK1lB+UgdRyyoyarvNt3O?=
 =?us-ascii?Q?5wDDdxzjkYBKMGW5qNaaJQDjDpr0X4kZw6s99bYsYpjZxLb7aJP+AtmjgeNv?=
 =?us-ascii?Q?U6556PW+d8Y00hIZsSRs3YZ2ocxR0E9b8o3VoN+xOSN7fFPsovXQBv/TpQcQ?=
 =?us-ascii?Q?ZCF3yFQ/mG45FI7/vFQm3ocqMtw5KWS4x0TYL5AFyU6hpxLHQTekiXO+/aWi?=
 =?us-ascii?Q?2xqMTZTMhjDAVTWJoyo7vXKq8bUhNm5wtn36LjQLfhpvrXnx6fuUTDTnnIXy?=
 =?us-ascii?Q?Njja3fCjsZScOzAIu6x/Pg3iCw4LWTdxThYYCNGvCNR07i3P4YevPMsRjoq5?=
 =?us-ascii?Q?k23zpHTfIsyCrXbTkkdaU9/STAXCwbVuMRqme4jvjasI8ptXw/ao2r/lx7FF?=
 =?us-ascii?Q?aNT15/H6T7BXFlICTZ1dbYoIomyNfkcF40scLnck7IFXjV0eVVJxjn1zQ0DQ?=
 =?us-ascii?Q?kQV0x4yweSCAKfP1VbHQoaAqWoUcH5o6pW+Kl0jiERrRe4UAX4nfeWK4eObv?=
 =?us-ascii?Q?gcfA0l63DhJyZV572aAwjW9bQ+95eMYV6wRvQiqhbbRTCA2cqnCGDpyVDmP6?=
 =?us-ascii?Q?QTMQ6HYtnc3pdvcZ4Dx7MaUDxEuCs0mN1lUIIfcKzG/R+KGaLoyRlaqr07Uu?=
 =?us-ascii?Q?/9cjnxokl84AFGWQTDkXE96EdLx4GafwAdvcBidC7UiHaYO0FptZxQtdVsLu?=
 =?us-ascii?Q?+Nj+vsnBUIJnME2HiNTrKdU0YwrM1QFUfFMFOiVe1ww+wQPfcEgN3h+eT7rx?=
 =?us-ascii?Q?Sa1SKnht38TPiI542g3oAV1DAxn6A23y0A8+wkT6DuPj01uZFTrBSLCIosqF?=
 =?us-ascii?Q?9h3IMRcfxtfCRECS7UQ82XFxO/tzrdR31vc/TkRwNOjpNgy+SZzXTwAfE5WX?=
 =?us-ascii?Q?CS2TgT7glBJnFMvAXVBigdPRqN1cBq65cDlSI/YGrPoHNFdJDrkfisSN9sFP?=
 =?us-ascii?Q?S7zv2AUROLr3GHYcypRYdO2LmjOjlj0D5Cp187MIryP8oHcI7WbX2K43u5iq?=
 =?us-ascii?Q?D7kc0C4NojPW3QPPot87KAlAVH4PNCtOKN94Bx/jKQIqewztAYIfOqyIcYMd?=
 =?us-ascii?Q?i48vQuWwqL7z0qUUnUUb03TKnvExLG2w7/UdlynjatFmn2PKL6LQBdQ4Tcz+?=
 =?us-ascii?Q?1xFpnvEAlxsW09N5lpK82bJ3f32ijhU2ZT1dA26+Wo445dMeCjpi1+GQKj6D?=
 =?us-ascii?Q?JjY2Dx53sQ=3D=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0ae0a2c5-e7fe-4480-01f7-08df6175cebd
X-MS-Exchange-CrossTenant-AuthSource: LVXPR03MB989161.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 04:24:32.0754
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: x9eIfxtwlHe76pddZGpj19jKT5f/zCZCHK+mzxbuo1KI8nkk0FPTrk1fec5nm+U00E62dgQTf7rfR9FfKbs4Kw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR03MB6166

From: Chunjie Zhu <chunjie.zhu@citrix.com>

On 23.12.26 19:57, Juergen Gross wrote:
> On 23.12.26 17:57, Jan Beulich wrote:
>> ... marking the driver orphan is imo a no-go. It's a crucial component
>> for Xen. A new maintainer needs to be found if the two present ones
>> can't fill that role anymore.
> I agree.
>
> As I have reviewed quite some patches for xen-netback and done several
> fixes, I'd be fine to act as a maintainer.

Thanks Jan, fair point, and thanks Juergen for stepping up.

I would also like to help as a co-maintainer. I work on Xen full time
at XenServer, where xen-netback carries all guest network traffic, so
I deal with netback issues from production and test regularly. I have
also been reviewing the recent netback patches on the list and will
keep doing so.

If this is fine with everyone, I will send a v2 that lists Juergen and
me as maintainers, keeps S: Supported, and still moves Wei and Paul to
CREDITS. If you would rather start with me as R: first, that works for
me too.

Thanks,
Chunjie
