Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798527451;
	b=CqzdcrHRjcXbeQhvjIYriX1dyxSeSD3fBxsry1n6lwE5uiKrXOdv9nPpvx4TGLkKSj/M
	 Sl8ZeJWmJ4jFyE6aHpWinvOdBWVtUvfbHMNUwXEfOALprXpHbp1yBm0tvs6euNEtHDnGq
	 c/8qd0Q9cAnS0UstijjDMW8oLmLZrTYhPusblt2xQA0G7mKigNXVQjszcKWm5Ls7VIK8l
	 r9Njs3fnLl+9mqI8f09doRcXImvZnMTmckPeHh9VDPqtezND8l3WJUs5ptn/QuXRQDMDF
	 /fnQ1Tp5hUjyyvoN5JJT2zh1Tmh2KwwlySNt71kW3LEHhYRVG0tstkYSnSnu/hVwzMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798527451;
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
	bh=4AWv2SOefqE0F/gTYF21vyKgHoWAjux557i4rxpFuzQ=;
	b=MegZIzrSQHM/f+tuRJpnGwfEDPiF3U0aOjYdkrTRfU0iGQNOzQFP/b724g8vj9Az9JZb
	 hc4SfDliBN1RlJlMcOwE9nZ1B93jpisSUq0fEdLtxxn7iEWzbNFc0QKmiUXrOcv8XSZab
	 BW9MPVnS7SQqm5BCFR633a2uY38xO3T/tbN/dr/XtRdiJAhhCAH+b3Ugrzj9Z5RdgtCM6
	 0oNKkU8uPn4NZyK7wRV1A1OAoqPcHjsMzLWFbMYL53kKOCXU5GjD8+8bLtqWW9LYB+dp1
	 731hQ72bBfXUKa8dzr4C5lllWy6Ba2dLCWlu6XLuYjDNty2nF8183lwlGHXLjsHwvyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=M8IO2lgW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.24
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010024.outbound.protection.outlook.com [52.101.201.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8522C606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:57:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8522C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=M8IO2lgW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fBcpUx4uR1tf3ciNv01wBJ64Fo0twh98HJXcjytpjkC38aYCftA6vvrlpTmlBVhYr5L73yETbLNgsHZPQKk/1h8Rp/kvFUxGabOhQXAbfGZL4cCti/iVZ13J0x2PxS/UycHzMAkjerUhfsPHOVc9GZdGAFLJ6WrszPIbapzjy9/HM68HP1l2G82PMv3t2ftDUBv1OsVNHUgz1Hk1fkuxVhKFlqwIKyxanAxsYPz6MrSdq6kWXLU+/YWG5SNyl/SeHG0kcW/QkBLq12RO5Z4U1CDW6k/cPA4S71xYboXcZ3cbIxOUVwV2Zl40S+FFYFmrHILkSh4IoQ1MA+1i6NoSaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4AWv2SOefqE0F/gTYF21vyKgHoWAjux557i4rxpFuzQ=;
 b=zB2c6mkjOpXIJqWyGx6QOy3nu5lKjs1QOqgbWAjYbOYQ2OpRqM/tQpfVm1lFs5nxiQYIR99E6sU8485GF+0tYp+nWDxSSk89D2YzCQDyJIu3dVaXcVkg9IDswe4piL9qIju3Qp1Pds28/8K+C5Q70SrGjECUtjw9AMy/+qnF/ynORwhgNR4gN+nJkLqAdG1sOD1hOT4YZrZ0NNKyANA3EBs2pY0CcpM/uYci6Uw6I4j/ZjM7zPANIumrucsmWlgH3+VfVSRzb18sYaun/JJ3FEactx1xQF+IIQK2Sc0FqJK/DSOrraSJmrwQV385Wz8c2SPxdnjFbN3nGQ5ESALlrw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4AWv2SOefqE0F/gTYF21vyKgHoWAjux557i4rxpFuzQ=;
 b=M8IO2lgW9Z3QNybLxeY7luWa6Dj3uZzmvRiXSgFPGSvltfImnZKtaUWydeWhNs+sh5QpC68lwXt1cdmJ49h7MMm4ZBbNqx1XRE5tqQ0z2a4UFZ1w4Mij8QeeP1meck9Jv6+qW5JCvzZQXyijnXmNvzQGcgPCwS8G9SqCq7JPXLgVF/5PHnMb/cJSv32gRaGeVe84M44VSZMP5zfc8X4iU1BkgImrtBva+VRBPCsKh7w/23ee3An9mOQp61vowfPQ4RXv4pIyhzNemAQSXQkgbqDNLgXrn2FHWPRdL+1gt9rUrsiEdS/Z0xxXxbv5KuvZC/Kx7gBfmgcYxxtF4vQ8Dw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHAPR12MB999224.namprd12.prod.outlook.com
 (2603:10b6:610:302::6) by PH7PR12MB7186.namprd12.prod.outlook.com
 (2603:10b6:510:202::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 06:57:26 +0000
Received: from CHAPR12MB999224.namprd12.prod.outlook.com
 ([fe80::e6c2:bda3:91c7:9d17]) by CHAPR12MB999224.namprd12.prod.outlook.com
 ([fe80::e6c2:bda3:91c7:9d17%6]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 06:57:26 +0000
From: Kai-Heng Feng <kaihengf@nvidia.com>
To: Tony Luck <tony.luck@intel.com>
Cc: Kai-Heng Feng <kaihengf@nvidia.com>,
	Shuai Xue <xueshuai@linux.alibaba.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH ras-tools 0/3] Test NVIDIA Grace and Vera CMET reporting
Date: Tue, 29 Dec 2026 14:57:19 +0800
Message-ID: <20261229065722.21073-1-kaihengf@nvidia.com>
X-Mailer: git-send-email 2.54.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TPYP295CA0054.TWNP295.PROD.OUTLOOK.COM (2603:1096:7d0:8::6)
 To CHAPR12MB999224.namprd12.prod.outlook.com (2603:10b6:610:302::6)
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
X-MS-TrafficTypeDiagnostic: CHAPR12MB999224:EE_|PH7PR12MB7186:EE_
X-MS-Office365-Filtering-Correlation-Id: fb573dc0-9327-4528-c634-08df6578ff6b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|261223233116899003|18002099003|10067099003|261022105027099003|261021123027099003|261021121427099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	nkut3UTxlhtp8oVkX1F2qEDWs5mz9CIFVwIJ7yZnTrEDr5UVlpJKeClyOyfRwxw2awwo4suhz42Hloug/uGAP5wSvVCkZKnRD+JnWCY4ea0X9SOeFk7kv1Kg30BoYptn7xJcj1Be4B+EoW1IW8/O+oFaRVWARTDENNzR15vZjn9qJIQRwERUZEcpGILkZQ1+wbZH/lPwiqbT3jsUvP+zFnXmMAV3cM2z9sxu++PtBAqQTFvcwo+jdTMIEKuxZbUHEUzZEWEgDjaJUG77vDbVTyECHbM0wgZ9gYjEO5qLH8TGtRKfn37lcRqRZyuhIDBrL7wX8uYwJsX1ySKORDyEXWESjKX3eStjppG9ntBajV2tUE8BUg6xsAvltvLO+Fw85WcKT2V/2KOd0HAaShjyWvjWY2aO8pjFM6+AYzGRh2MY8eXN4Fz+hnk/2qnOmyV/i9fjlOtXdc4L0HWE+XiSg9bP63n2X3zjQSG5XWo9PQ49kb+rZ8VznvcpUstWCjd7Nwul/dE8VpG9SrzHV/4dc6hZv2I/8BPuU7WNbD3YZcJ7Z/ghs1tV8w990nUO9p8fGIbRM84fHTPHNsHFTfYrWZPg50nLbBSxdHPKps8c9jRQxY1LjmxT72yg/VHsPG1Efh2VnT//o6VHTzmI9znAUfFLC46WDrJlhOH51CkqrFs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHAPR12MB999224.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261223233116899003)(18002099003)(10067099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?RKaZ0sDZYBmuB/nkuD4J2vIVf7odAtqEkZgzaA1fB/v45MUh+TVtKvBx6Ut6?=
 =?us-ascii?Q?hw0T8GZH42n4+Jv+2pFsELCy+x50MOQsVVK12hF4MpeXjwoLxvvDDdUV7vNg?=
 =?us-ascii?Q?qzWm9PRvszgG68koQ5TrtRJy3uMuuGmJoPFfZwHtJe3+A//pIDp8r1LKknvA?=
 =?us-ascii?Q?RKdwUgsCGFV4HNqlGLD9EV8WI4D2FSOiqiJhjvYpOmj4r28NZPrIH7nisQbc?=
 =?us-ascii?Q?3Letbd7qtnjNHve7cW8dvhBQqF7oc2P9JHKDgtBMXMYyG1W2BmUwjzHZd1TI?=
 =?us-ascii?Q?YVaFS73AOIOCnAFBLIcEpHwzfvkT6/p3nbDXtuj8ooQXY8OwCcjBW5wWRuPP?=
 =?us-ascii?Q?XrfQFvlsE7s6GIkiA9S2F4IIWAxhi20kBb58gY35EchEQv9oEM+1loNv2W0C?=
 =?us-ascii?Q?Pi8/swLSNv9h8HxvCfGh3dSp2CMBgAeNSYEeUwEIByR6Lb492QQnHgL9Rgsh?=
 =?us-ascii?Q?ziye7XYiOPdSBgTslNInt8UqCXZsvS7QvvSwuu2/vhitl55eWdI9v1yYZ5ey?=
 =?us-ascii?Q?6zeuErS86VHOz9CVaRFj1M5nx+9aTIgpor72wLkipgCvoXjnNJVO46LjbGv/?=
 =?us-ascii?Q?fgTGSh4+DzHRXPSJFiX/Ux/kb9KoupYZts2I2nNdMjoDv5RXVZaI/m/H1NbE?=
 =?us-ascii?Q?gBbUzTi4bfrU1GlRu4lo8r+scasWF2N6OezKi4YjO2WUAaqF1EjfzPd77eav?=
 =?us-ascii?Q?CkCvAKS8CX192afRJ1wof26+mCJzZYigTPufRFfkbIO+raaM+Pj944BNpGYF?=
 =?us-ascii?Q?FlssfG5QGL4pXo0zS5EnAFrgFXUoLNy4g656R1VK1VOrAwgdBfw5VKFLDAep?=
 =?us-ascii?Q?X98L6MKpqSTT3mC/Awx9h3z2TeHeFaZY4iV6FRCBKzuXlqaG+KUJEd6JMSab?=
 =?us-ascii?Q?e/73/dWhSs4L+PIKNQ/ypnOdEnLERs5YmKGMv6lkWGr2biluyBqthz3Hf+oh?=
 =?us-ascii?Q?TXf2TP1/+EoDAPpO0WRVgu5JDPTunLw5LBAetd0TjO+oEH472vNekLF6nN4S?=
 =?us-ascii?Q?ANEaxkxoSai+beGEfZpCv0MKLC5Ya44mf6gMW053cAicY7WTWHYmUAvig982?=
 =?us-ascii?Q?XrZ4v3/x6Ithz4h8MXwCjOrRR29uhaHk77QCPKjoIRQYnj8sYcxmh9cCDnpg?=
 =?us-ascii?Q?fjzeB7AL860EzHTtmZZaIgIpHZpjPKTK20yl9l/0HFVy1ziN0TxYJPUB6DdZ?=
 =?us-ascii?Q?x0fVufCMgj6fqtFDNAbuBu1yG+eVVXegWPPfrrEG9kWOr7R3KgN8WnzdHQU1?=
 =?us-ascii?Q?N13XmiKbdQdXJCq9spga08yCjqXnbtbhfndSOvXBm/ZXpEz3NEmKx5hU+B8b?=
 =?us-ascii?Q?X1/JK//wRRYxvOAcHxEq0Fyxvx4SCBiMQ9h/zEe2dx9V8293WMg2yGw4P4XW?=
 =?us-ascii?Q?rsI2aB00ALS10PNG83HjQc9Vxnk+6P3U8jFqXbpW/DSne6yrG5SRTrEu/fl8?=
 =?us-ascii?Q?d5MGLqCE5+SZYHyUmLzojs4ZOAUFScczobNaERPG/z37l0iwHmympN6q5lsH?=
 =?us-ascii?Q?dzS9kglxDeRky6IycPYmbd2+/Iu7RhhKSZfhWh3fRqHt8ZpQ0RxDzC05Gai+?=
 =?us-ascii?Q?Z/8dzECRWpqj/8UWSfg3eEGQ4FrNQuXz8X2dJSwmzsj1PLDKw7jsyKsFTPui?=
 =?us-ascii?Q?0otOoLCHzjbHudWEofUZOEsNGc2j/odczuIwn44BJJBjYrhE/qu/QydwDjgv?=
 =?us-ascii?Q?79B+lKBMJqtSbKzhXBHmRsKzHOuhQ4y9Jch9ZewwuPKiCO/Ka8RVDACLpV1s?=
 =?us-ascii?Q?T2knx384CA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fb573dc0-9327-4528-c634-08df6578ff6b
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999224.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 06:57:26.8112
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 324v15TmGmLfL7oFHUVdiOhUf5G42wrPRi6dcdLRWQhaAzdCAH3ATLNAzQqdkPaoFjNoyDgsU3v2Rxr7oYFn1g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7186

Hi Tony,

Shuai suggested moving the NVIDIA GHES injection test from the Linux
firmware selftests to ras-tools. This series adds einj_nvidia_ghes to
inject a CMET record through EINJ and check the driver's report in
the kernel log.

The tool selects the command by SoC ID. It expects CMET-INFO with 32
registers on Grace and CMET-NULL with one empty context on Vera.
Grace works with the existing driver. Vera needs the decoder in the
companion Linux series.

The first two patches let test builds redirect the EINJ paths and
let callers restore controls after a write failure. The third adds
the tool and a usage example.

I built each patch on arm64 and ran eight cases in QEMU with simulated
EINJ controls and the Linux GHES driver. For each SoC, the tool
accepted synthetic and captured records, rejected stale and missing
reports, and restored the controls. All eight cases passed.

Thanks,
Kai-Heng

Kai-Heng Feng (3):
  einj: allow overriding the sysfs root at build time
  einj: let callers check error types and handle write failures
  einj_nvidia_ghes: add CMET injection for NVIDIA Grace and Vera

 .gitignore         |   1 +
 Makefile           |   8 +-
 README             |   3 +
 einj.c             |  72 +++--
 einj.h             |  32 ++-
 einj_nvidia_ghes.c | 664 +++++++++++++++++++++++++++++++++++++++++++++
 6 files changed, 743 insertions(+), 37 deletions(-)
 create mode 100644 einj_nvidia_ghes.c


base-commit: d3e1dcae4173f02f902ce00e37a6c6972e9f117e
-- 
2.54.0 (Apple Git-157)

