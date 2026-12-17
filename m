Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797481045;
	b=LLsm0l86nit3JAqWa6AtRvxmCzOuUoBHHsOnojWN6SCDpaviYb4bf+bS83VfuCy4NryB
	 gEV4qWFAdsDvxc/pNz64DZ8/SyuK6lGaiCpsLTfoe/kQwN/M+GA8BB15AmJvUZgrpDnCm
	 8XEBmoxKcOsZ0e+RG/oJ6d0aO263EniKU8yj3ui4yyfhP4l9LkMEUw9CLXhJbW7qNXtTa
	 ivPbSb4YyEon5rLXjnnGhlje+qZFehHXLfXKRDWLmPsYUWcnqzeGlTbQKKskTkOzgZ1YX
	 rCf+303M97I3PUhHVufeYYZ6vs5QlLlmEMAvVvUu4D1/Qn7dhgrrsn4TkW5DtHLI0+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797481045;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=KuEYAh943PyuniSGMtrFT+0Vbf/XfyYRgDtaoQBunXg=;
	b=gfK4mAvMoO9KZLRrURRepuQPjEE6CoD0JtzsNS4UTR4qDijteX7QZonOJCnqYvF+M0f/
	 x0v7RTtDzBhbfExFT/UBszM2Y59bY6sm1QGn21OtHDdXz1WQ+QwYplzU9xOy/pGvvTN3r
	 dRwGckSiJvoYEg/vpEd5JANnvCquSemFhBEHLF/DJR33+zPSeHZBPtdq5GVaK/2uk2bJu
	 POiSSoJiOe3TBc1HznND/oArRFz/eL6ajVhtLErGmwQFyQQYckrrencT+BOoUbp5pZEaC
	 tGoh5hh7eCQ4/SSSZddv6fWA8/T4hxi0pC/339S04fikPXjPA2QxN++H0US7uCApdxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=processmission.com;
	spf=pass smtp.mailfrom=processmission.com;
	dkim=pass header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=KyLTTrCs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.112
Received: from SEYPR02CU001.outbound.protection.outlook.com (mail-koreacentralazon11023112.outbound.protection.outlook.com [40.107.44.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0B7A606A31D;
	Thu, 17 Dec 2026 04:17:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0B7A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=processmission.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=processmission.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=KyLTTrCs
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BMLZBu+h05Oo/nzHYFPE78LmynyD5wQruHI9RHOJ1ocQ55YMHyLWUkxvI9z8pYzDq/eRags0/Y/22rFvEh4Ah07lr4gOrdT2oyfqwaAjLkmjFf9Skm79NMnEqY65ziEWAMkmlnztG/eQjUawr9KZ3RO5hc7KhrTKNrL863G3jxVr2MRk4TU5O/nI8nrNvGkW8984PxvAB1a+FaPdCw5AoMEkOngXzcRDIfTlcsC4KHMaIx5x1E0MFy8qc2FdYgsAxUX0bdMeVq11QY8FqQOP8nXbAVd685a4XoejdTb4G8kmRbrXj83zyExSRdqSYAWhGjGoA01jT3DXv88dr5Q8Jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KuEYAh943PyuniSGMtrFT+0Vbf/XfyYRgDtaoQBunXg=;
 b=wF7oCFV/sOIYOA92x/jrEVv7UoFDlGLhjOw92r5DEcqT66/mrKmiIl+EkY3UXfydVaevmfi3LTrga8V+EiNepLx9f6sKIAJQO11wCzZj6LhHHqRfzT9DMfmZ+j4AzqNxKHgRZAzHs063sFTd8jiRYCQiRDEMma0gov89ML14R0shEduYAasvCnXBzFP3YZRqad7sBv41GU86x1b3duZcV8kPo6gvIATgkQ7iFuS9K2M0IcNtXpt8IBtOjUFpp2EtjeUszmM0AP+1tpKsNE4x35+BVJWDQNNPcpxcmIEKmG/KY5DcLRhOYFYvERK7XV95uGgVvksuSYE5fQajYhXf5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KuEYAh943PyuniSGMtrFT+0Vbf/XfyYRgDtaoQBunXg=;
 b=KyLTTrCsms2WHBKWVbYKhsrZPlXver5PpDvKwdWnZ6t70GrLtIwfor5w8ImULqUREoMfYRA18H/fIDpX/tKeS5gWPSGXFj7qBjBBpfZphoLc8CIsVZZClZtAgYh0qN8/IaGWGZ2dSaOMyorDPiTLE73jush48xmWN2l/PYTdffTuw9+5PecNEqWC10WNIA+GxFhIME7mQcGaa7vKKkSx/tiwCZxz4QehJgmT1/7rGKJrKJW0ESqHCLyb4R9GENz+FdEHOB4tyHUhuorto7kC8mtPj/F+7RNe92aqMXFIW9wBTXufz2S91nUXUluvvqqlhAKwLvnTFw6w8+IeNp64dQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYNPR02MB9351.apcprd02.prod.outlook.com (2603:1096:405:3d0::15)
 by KUXPR02MB9432.apcprd02.prod.outlook.com with HTTP via P2P; Thu, 17 Dec
 2026 04:17:20 +0000
Received: from TYNPR02MB9351.apcprd02.prod.outlook.com
 ([fe80::e5f3:5fb7:3d29:5934]) by TYNPR02MB9351.apcprd02.prod.outlook.com
 ([fe80::e5f3:5fb7:3d29:5934%3]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 04:17:19 +0000
From: Chao Liu <chao.liu@processmission.com>
To: Weijie Yuan <wy@wyuan.org>
Cc: Chao Liu <chao.liu@processmission.com>,
	Ronghan Yu <dDostalker@foxmail.com>,
	alexs@kernel.org,
	si.yanteng@linux.dev,
	dzm91@hust.edu.cn,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] docs/zh_CN: translate admin-guide/perf-security.rst
Date: Thu, 17 Dec 2026 12:17:02 +0800
Message-ID: <20261217041703.45779-1-chao.liu@processmission.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <ayNXK8uSBeNvIb0_@wyuan.org>
References:
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PH7P222CA0030.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:510:33a::13) To TYNPR02MB9351.apcprd02.prod.outlook.com
 (2603:1096:405:3d0::15)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYNPR02MB9351:EE_|KUXPR02MB9432:EE_
X-MS-PublicTrafficType: Email
client-request-id: 6eaf6480-3c05-4a04-8f3c-a3d37f7015b1
request-id: fa715928-08c0-45a1-2fc1-08df5bf4a411
X-MS-Office365-Filtering-Correlation-Id: fa715928-08c0-45a1-2fc1-08df5bf4a411
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|366016|1800799024|56012099006|261009223027099003|18002099003|22082099003|260925022911599003|260925021311599003|260925021911599003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	sy8lTHdlI76C/vs4oF9dcMPFM6XyxU4jyhPooM26gSWKidoLOoegp8sPa4fwtRLqGNSscCP/fxRkPHE6oKEz0VLQ3a2+1rnRw/hgJOyxua8HDXwh+mLOtJxZram6ZznPm7zurgsaVQDFUy0LgAvQ0nP5YWpNP0OTOcCKbAi9k34O7xSF31slg2HUBqQLGanqkT65GYmxal/kHo+q8pF4GdTWVin4whdwjpVTEabnPlL4KO7Z085GwsURPkHkolA+17XAw0dCdDMfPffRQ0mHq2T51FQS/idjxQOEttOyKj/pvLc9ghdWgegkhGOUbhtUs8/bhmV/MSLVe4DQB9P/9vlB4xCY/Eo193tEJFTzJo3hKP0jWPMeQIRATgSulvdT2I42qcomw+YY2AAoen4zVCLFMIwyQIKbtelRt/cthxqM+JVQog+ff+NL9qwKxfhC+RLPxg3fTjunVCR2gAAHL+A16IrfaXNz4fPAsvwPS2svxMMSjMdC+Mz0/arFXsJJtOHCI6F8AJl6wK0HYQyJcV3gLP43LXeOhPlPvR2g+lAehBMzIyHHvB9Nev+oR1qEyiemB2SDJu/3pFoMuFFiBHFB4j4cNe2hDosXruL4t3QeKrXJ0mTSfvD2jUT0842j
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(56012099006)(261009223027099003)(18002099003)(22082099003)(260925022911599003)(260925021311599003)(260925021911599003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cU1mR2xta0JWMVl5WnJtWldwbGZkZXo3UWt3TlpnQ0d5L0VseVZRMDRxV1Vs?=
 =?utf-8?B?Nng3R3labldxOGhRZHA1WEpiS1pvd2w1WlB0d21XU0txT0tXaXhHMEk2U005?=
 =?utf-8?B?NFhUYzhKVnhBWEN1anZYWVJKRHBlVENRNkFDbHpkc1BZM01XQjhkU3Y1OFZY?=
 =?utf-8?B?NUlFMWM1WDhiUUpFdzM5KytHdTdveWx2VnZheVM2ZjJkOXNMNDNjdWFQeUVu?=
 =?utf-8?B?MVUyUXBnaDRtVGZ5SE90Vmhtd0UzaGNtSkttajZqYjFpaUpORmxzOHkvQUE4?=
 =?utf-8?B?V0M2Sy94aGpya0xYdUFmZWI3bFhuVDJjejM2SVNxOFh1eWtVV0xoanlZUC9p?=
 =?utf-8?B?Q3dDVGw4eHpybzNpTklaZisvMzZoTWpRdEhvZ0ZnWmoyOU1MMU1ILzdMUHZ6?=
 =?utf-8?B?M2cyeTkyKzA5QW1sZWk1ejBxNGVFVkFxOVR4R0IvblFtd1hPeU9pUjkxdEQx?=
 =?utf-8?B?STFoeElxd3BqUkYxQWY0N1cxS21jU3lTeldzd0ZMbXk2UWpJSmlmQ2wzR2l5?=
 =?utf-8?B?TWIzd2lQb3BZRzRFSTZ4d3ZWL09YS1RGTE56bDY4Tis1YUhZUHl1aFNEOHB1?=
 =?utf-8?B?UEorbGR0Ym84Smh4dm0zeVZZcFJjSEhjSkpyZlNPTWFmczJvTUpsRDE2UTBh?=
 =?utf-8?B?Q0RHL29jTTZGTHhzNjZqWEgzY3JFUTEzNUVsYnUvSHpEc053ZEFCOHBRWUFw?=
 =?utf-8?B?Y2xqNXVXdHJpbzlCY1F5UDRObWY1MzliU1lVSVNSRk9QQVV0TWM5cGxaRm41?=
 =?utf-8?B?ZWUvbjMvc0pkZlZQa0JDSVBnOWdJWXp6MVFHMjFHU2pHOXF0TzJFd1VXakE1?=
 =?utf-8?B?KzVMK3c2NjQ4REVXMWI1b0ZmRHpsWERmd1NKL1dleHFmNFJUWEZTbERXanV4?=
 =?utf-8?B?WUlIcDcySTczVTJMU25TZ0Z2Y2xma211QUtvMlN2R2FIeUdnSXZPWU5vRVY4?=
 =?utf-8?B?V0l6K3dJcXVHNmVPMU5kNjAzeHZSMVRsVEk4ZUNmMVgrY2I0WnRLbDlyR1dO?=
 =?utf-8?B?ZXdlMWxyWFVEdzBpWXZBQ0lINjE0TSsxMnVUMEJ5MDZhUS85djJtbzhQTk5n?=
 =?utf-8?B?bzdEZ0hRTDh6V3pFTkhaZko4aGN4SmMyOFJUakRQbjYvbXN0QmJPV1VxN1dn?=
 =?utf-8?B?c0t0SXRSMStJRkU3N29Xc0Q5RXF0a3V3T0RkeDFGQWRteHFuUWE4M2xXS2Iy?=
 =?utf-8?B?aVZ5YmVXUEZ5Q3lVTUdQY2RHYURLaXI3TExYUkhYdkpLRi9EQjVpcjl4Tlpy?=
 =?utf-8?B?dGhYcEYrWFRTR1BiT2J5ZGN6ZDB6N2NTdlZSNVdUdnlITkR3Wm4zclNnR1Zn?=
 =?utf-8?B?K0RyWWdRaHNEc1lkOHNQVUphb3l1aC9kRnhjVy82c0IwelgraUx3bEh6Z1lo?=
 =?utf-8?B?N2JKQVhHdlM3UVR6R21LaGdEdlp0M0VUNjh4MUgzZUp6akpYVFVodkw5MWg1?=
 =?utf-8?B?SFBNbkU5aEZCeXZvQUhpOUFTdXNweElreXdoQjZCNmwvWDFhWkFXZWFzTlZO?=
 =?utf-8?B?ZHE1M1JQeHJaanVneml4aFRFZkhwODA5eTB3ZG5PYmppeGIwUy9JMGgvbllF?=
 =?utf-8?B?dGkwUnE2V0FmUTdZVkJoNWxjZWpOQUhnUzM5bC9XVEJRaStQSHl0NVNZRGN6?=
 =?utf-8?B?SUhkUWRqODFLb1VGaDJhNkZ3cVpEdW5Lc1hGYnBlZ2xhVS9ONGwzaG5NVHdL?=
 =?utf-8?B?UjdNTXRnZmQ3M1RhaVIzKzMwTlliR0Zsdzk4VlJVMnJwOG81TnhuZnFCcnFG?=
 =?utf-8?B?blBFeGdITjJSRk9mSWh2WEFNRFZTUEpoV3VXRXJKbS9BTzRPL3NRL0Fsam02?=
 =?utf-8?B?TTdFb05xeXZSTE1OVEk1OTFkWUV6YnY2ajhhL3owZ21kbDdERnk2K1R5RHNK?=
 =?utf-8?B?cUg4YVNYQ1JNYmdsQmkxT3VPM2Ftdk4wTWtmVHpZeUFGNDFYa1Y3dStIaWxF?=
 =?utf-8?B?QVdIa3E4WmlHZWM3S2tCcEJvY2ZQazZSWmxQNkJ5aC9zSjVKcTBnWnBYRHlh?=
 =?utf-8?B?ZzNIYldHQ1BaQTkybGRxZHNQelBnc1hSV3BwQ2lPMFdsRk01OWJWMGxDYjh5?=
 =?utf-8?B?a1NSOGdhQStmUXY2SGdDclgzTzFoc290ckZMbHVEM3NoQ3RMY09vUWg1T0ha?=
 =?utf-8?B?clBtRzIvLzhLWmFQSHBIZnhFNm5PMTRwVWFaN0JCeThDRnZHWVBZK2p0bkxy?=
 =?utf-8?B?YjBubG55K2xleFhzOXRiZ01aUUErQ1I5TkVydWw4Q3JoT2NFeG81b2s0c2Vj?=
 =?utf-8?B?SXJGQnFTRmo3WmY2SGFCTHVROU1IZ1c4K3pGV0NTamZvSitDR3NOdlBwSEtS?=
 =?utf-8?B?YlNEcWN5K0hnUWdUaytDampna0JUbERTQUJjSG9IcUg0d2dJQnpkdDNpS3M4?=
 =?utf-8?Q?1P+qnAxPACtCIJ30=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fa715928-08c0-45a1-2fc1-08df5bf4a411
X-MS-Exchange-CrossTenant-AuthSource: TYNPR02MB9351.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 04:17:19.5190
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Sj3g1Qo30DJrYa03HHG885imwc1gfpKdWlPWRr2AbktZsXTtN1Q0zEGysM9+Y4ODvzIH+Hakf9gMmsOenFVgXqKbDEQPrr5EPV5GRQsAkjc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUXPR02MB9432

On Thu, 17 Dec 2026 11:29:47 +0800 Weijie Yuan <wy@wyuan.org> wrote:

> On Thu, Dec 17, 2026 at 10:59:11AM +0800, Chao Liu wrote:
> > > --- /dev/null
> > > +++ b/Documentation/translations/zh_CN/admin-guide/perf-security.rst
> > > @@ -0,0 +1,299 @@
> > > +.. SPDX-License-Identifier: GPL-2.0
> > > +.. include:: ../disclaimer-zh_CN.rst
> > > +
> > > +:Original: Documentation/admin-guide/perf-security.rst
> > > +
> > Miss '翻译' filed, please add it.
> > 
> >    :翻译:
> > 
> >        Ronghan Yu <dDostalker@foxmail.com>
> 
> Hi,
> 
> This requirement has been removed, see commit 644fa4ac4115 (docs/zh_CN:
> remove Translator field in header template, 2026-11-30), but hasn't been
> upstreamed yet :).
ohh, understood. Thanks for the heads-up! :)
> 
> https://git.kernel.org/pub/scm/linux/kernel/git/alexs/linux.git/commit/?h=docs-next&id=644fa4ac41156cd9724363974bd96f8040dbdd67
> 
> Thanks.
> 

Sent using hkml (https://github.com/sjp38/hackermail)
