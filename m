Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796030932;
	b=FQn74Md1+t61qfUGFOGhEzLHUlx273r3Oi9SKHem9vhDcOOef02gk4YTLF+t9aKhOAor
	 kbSIxdOJbwR41nHEWlHJVqYrD4WWOLSVzIgLFreweSjSfErheG+BltkXb15g94WDd69EA
	 OpYDcpM/aECKajV0sZzIAa0F8KPytOajyxFa0N3cle/ZHtFT/MPmPshKeeQ2bQC86786r
	 tEbYrOO6giJwVbdSlpruuT6lxTqXRg3ZmjItGRkT3eTzC7pwb0qC8NLGWVd6PykJImssZ
	 PDM1nVtzE13rlPDiO7Q9sZK310SBz1izz6R1WaZz1ITa2GhVYmus2M7KbYxhzlXU0aw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030932;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=BKix/BcsszOnqvIrtCn2x8reNZ9royJVpn4oFjAKg4s=;
	b=CJPDwlAn9a3y8cLzFyTP+3beI3KXJFBk4nR8DPV4aqll+968DUeETvh/PqkoxrmZW7Es
	 kF8ePgsVJtzNlXEfUqBygpdwD2c3YIGGIlEEQpKzpNO10Q4BRWfCcImSeFJpHYqhtpNgw
	 T3EAaDcg+h9Wh5PZqAyr88Jb04xeipsE67RUbKtwcvYIObxySVec0YI8j49E+jx9OqshX
	 +tJK4UkzszFnx6GHPsc0jOqUWTtF0i7d4zGtuBpWEz4zbTMq3wrE3e1MTyovE0bB2mRTT
	 JYZ647+Jd7hZZ2aWoAbgCP/ruQGYIwr7a8mndInsw00rnXAC51raSDSeKvqSyEYngcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mEbE9ReC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.5
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013005.outbound.protection.outlook.com [40.93.196.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B00EB606A68C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:28:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B00EB606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mEbE9ReC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jdN38V837/5HXd7zVGDb4xmf68hf/+nTKO1Kr8rk3+Az3XMo376MoQJD71ko9UJC+Zl8+6Vf8dEu4ZyBw5OWYRFR1Msx8zPhiib0ZRr5LCAlrURHFBjpbZhDnOGdkejALQvR537TFeNNhzs2TNE7M0HJh4nCjjxOFGkHzGpFTYk4NSzaGkEvwH1KTqfar/+zYwjMg2pCDwJpYGVweF6YakrYUFnF5d8sWWIq/ystf8FHVa8hTzzM7iuh6y4Et3pEHXyGucOKbmvoRdq7SXHG/z1XsRN2fZ2QZHXtRkZtkEtArQ0OiaWobU/Aci5ECqzGkf33/1yB6u7sFp+trh/qvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BKix/BcsszOnqvIrtCn2x8reNZ9royJVpn4oFjAKg4s=;
 b=CbcpV+wTaZB7yj1/BUb6A11wLYJmbtYTSmE3YFTDINfEHc0NWX2/0YO85T/9DMzLeUafeSDeFZLcuA3Jox0AEfw3qKrY+vIS3YAis92KCEbu2/DkinEg/Q635Pe/MXB21cbsmtheSmn7TO5c+0Q2TxolHvImF4FhzTC9RYyXEUrdZPlGAo7jesX2XQMtrYIUslxRGoYrGje+IoccAVOEh5ofnE37PAZ6C91C78S0axsAYI89dt6dTdmYeYYUZ/jCQnyYtNEGVcmNLaPJtWIMZxcT01X1sV7TBeujR+JhxeznbGzZb4hrqOg04PQzrTnZgy6252ns7ODj5ue1ClkA7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BKix/BcsszOnqvIrtCn2x8reNZ9royJVpn4oFjAKg4s=;
 b=mEbE9ReCsqsnO/6Ek++CLEy/frcTZq/QOpwK4uZ6Hr1zabaQOt2kJpML7b2yBhLoWQH4H15f/U2fT4H/PbQ9CzcgBdtc5sLF0JkBy7fBxxV51GM5CNf6PFKAk7huNeeaCSckBjiL9pTOwca33G74YM+g2u9rMXfWDkOmAIGv5NAj3SnJOTAVmy4KHbhZkLj33NsBRHV2cN/HCzYT3reGyY5kwqsx9FW1bjL4hb+CK2x1lqrqq+Q27VORlFo/Z54+afXh+y7NyxYpVMpjqecR260Wd0Qa5WCrZu0lxKIwwy5irFBVkSKJQsu4IJOUJ7zaYJMZ+B/aJyi4MwlJ3cgvag==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 PH0PR12MB999113.namprd12.prod.outlook.com (2603:10b6:510:38f::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 09:28:44 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 09:28:44 +0000
From: Eliot Courtney <ecourtney@nvidia.com>
Date: Mon, 30 Nov 2026 18:28:25 +0900
Subject: [PATCH 01/14] gpu: nova-core: falcon: program BROM and BOOTVEC in
 `boot`
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-falcon-v1-1-cb94f87b5674@nvidia.com>
References: <20261130-falcon-v1-0-cb94f87b5674@nvidia.com>
In-Reply-To: <20261130-falcon-v1-0-cb94f87b5674@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Alexandre Courbot <acourbot@nvidia.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Zhi Wang <zhiw@nvidia.com>, nova-gpu@lists.linux.dev, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Eliot Courtney <ecourtney@nvidia.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: TYCP301CA0038.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:400:380::13) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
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
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|PH0PR12MB999113:EE_
X-MS-Office365-Filtering-Correlation-Id: 88850c4f-32a0-45f9-c5a0-08df4ec45436
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|10070799003|376014|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|261102123227099003|261022105027099003|261009223027099003|18002099003|22082099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	FDkEmBvdp3gP4qv4zScgLgSqw28j22OiTVXEs3vExGLgyiG9Aaw3kXrGplWy5buMBETRTCo8LsNXluTeM465oLejZs7yBsfTa6mOlQsS5hfwLGp4AGDxqrnNtdTit0DojeDo/B3bwaXRlFCiRD6BRO60RDl7VjLPOGgU0qoKSk+PZZ3+7RTBcXN2qEbcJocMeSycBaRTzlijC7vTj1F5iAYfYgaqldcoDM7BNqpPC7wduNO5zMVjejhYpF5OIDZX4KCpDcbUi2W87p7WWEFeV9ukw2ZHX6i9x2KiLXrHBY78bhm/SX1D3pfAvuwtEQRjoaR6NFW1juUWqoQNL1LmAMG/HhdaKfAcfxboEIzmGvWf793apFyBKjs6EoIB8peDUX1oK9Mp4GC96EeayUWDOswO0cW6sycLbVQS5GHOVBqgPCRBzJaRlWVminWLCle6JCTlusQoJN7yPRN3WgYq+K5sQaCiN41DL5VPPfghcR3ujf3zcBhvPTMl8g0XI/vAHHlrQaPKZ4Y53e77iFMzJ8KaMKX+EDFVsp5+8/Ug8MKs9tnPvCZHKaMi0bS7kium260gk0AkqSeU+U+RSdC5gj15QPUseYwV8iOxyPyY7BT/qMy/ebZbgt7vTN3r8r9pQZJCzyFRO32x2TKKuqF22kvgSKXckgVPzUODcAWswl8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR12MB6413.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022105027099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Sk40T0x3VFJjMXc3bGw0Tk1sQkJLdlY5T09rOUV5NG56WGpad25IM21XY1Yz?=
 =?utf-8?B?eGF1dTUzTmJqdnJEblZZUjN3dmtqdFhpc3hWRmpaeHIxc1NiNXI1cUtYanE2?=
 =?utf-8?B?c09nS3RYYnhUejN3MklNS21ndmJBUlRpSnhDMm1kQS9qMGo2U0hsaUtvdFY4?=
 =?utf-8?B?ZUg1ZEtBWnIyTGdUc1VZNjdtWUlFNmJxM0c2ODVNMXM3SGVvcGU1NXRORmFS?=
 =?utf-8?B?S2dWZkd6NmExeHFhR1VpbTUwQkROZHNtcUZLaU4ydkpLNXZ2QUZ1YmRmejFx?=
 =?utf-8?B?cUllRjMvWVlRT2h6dkUrcFk2TkVpdk5TSzBiRmRpK3JQc3RnaWo1RndLOVVT?=
 =?utf-8?B?MGZ0VVJWNnJwc0FDUmVRNVFoVTduQTkzbHZYUHgyQVZubWFZYkVIekZmVkRE?=
 =?utf-8?B?QmRyaVRTN2FQOEdlWTFveWhXWjlPMERWdEVoaUNHR2t1VldNMTRLSS9Kd3p2?=
 =?utf-8?B?UzBXU29qZ3BQTDVUY0NJeFdmY0MrWHFGQWJhTmljK3pkNmM3dnBRUUVhRlJ0?=
 =?utf-8?B?cE1pc3JLbVJEa0YzaHlyMnNrVTBvWk82MEFsUDRrQ1BJbXh5cnd6aEpUSmU3?=
 =?utf-8?B?cE5JVHJzU2Fndk5XM05nV3c5TlJySW5mYytmZFRBRkU5YS8wSlliN3oxYnhI?=
 =?utf-8?B?N1dzTFo3SmdzTUM2aWRlYi9leTBQYmRYZ2RtTTh4dzR5MHZsdWVzTUJpUFds?=
 =?utf-8?B?OG8ySGlWTjY2dVJxU0c3TndXZE0rZ0U5RHlBTzhIR3lnbDg5K0Q1SXZFb2Vt?=
 =?utf-8?B?cUx0UllPQ21iVkVyTlZvcVJ4RTd5eWFGNE42b0pMdGE5cEJSRlYzN0FQcDZa?=
 =?utf-8?B?VGNTMmR4N3B6emR2UzN4RThEc1BWZWtkU0lTVlNFQ1ZXZElSdTBFKzFLbEpM?=
 =?utf-8?B?VU5EYUxkUGF0TU41TTJDK0QvMys0SUhiK1puVzhGL1B6eDF4QzNjMk5kSUNU?=
 =?utf-8?B?TUJteDNkU2JZM04zK0hhWnZ3amxucVFUckdLdE9CV0JnQTFMb3RmaUxsOU1B?=
 =?utf-8?B?d0lmRkRqN3lLMkZ1VHIvRFc5RUNiVk03NTJYMTAwMWRBWlhpdmsvbFFZeEg5?=
 =?utf-8?B?NVZ4cFZWRWpEZXo4TFRWdWFqdFJwYk5OTDFEa2JsUjJJTHFRa3NTcmFUb3lj?=
 =?utf-8?B?WU5zNy9Ed2pDSXBVY1ZWTkoxampZUXVMaE9zd25ZbUtvb21LdU12cDFmcGpp?=
 =?utf-8?B?QTRQaWxEM1ZpT0xhTVZ5N0x3TGNkL0FKTEd0MEp2VUx2RjRjaUYvbmVzVldl?=
 =?utf-8?B?bDZGcG5iZ3Z5YnN2QjhPMm1Xb3R6a0xBR05RV3NqQmprNksweVdCZkp0cC95?=
 =?utf-8?B?RmhxWW1ycFcrZHI5USsxdGtucDhmR0g0Wk5OK0ttY1c0TE5NOTNBRnk5UXpk?=
 =?utf-8?B?bXM3OHJYcGh1c05sQlcyQVIrN0hOOThRbjE3SkpiQUZXb3lrSEVwUXVCbERH?=
 =?utf-8?B?V1pQTERVbTh6dGFRR3YzTmV4TUpsd2dRV24wQ1Bmd3B6b3JtNXpJWXQzOXZG?=
 =?utf-8?B?WlhzYmxOZlhVM1JFY0JCbG1hQXU2Z2JScitSSVplbXRESUdTNFlsc29DdXFJ?=
 =?utf-8?B?b3Zsa0hUUThvTVNWMkVGUzV3SHcrVnJmemdLMWFMcTBWQ1ZBaUxScFJlckk4?=
 =?utf-8?B?STNna1psb0IwNk81Y0JqdjNoWHZJOG9FNHYvQ0pDRGFHMU1JQ2JYYUVQNkNB?=
 =?utf-8?B?MDZLdHJEVEJWUGw0Tk9pMUxXYzVFZlVZWjcvSE9pcVlPUmVsSjgxMDZUVUNH?=
 =?utf-8?B?Wmd2MDFrcGJjd1dFS2VWOHNQalA5VW1mQU1QNTBJUVNFRU5qdnZocnZNVW55?=
 =?utf-8?B?Y05MamVXY1BEWm1NdjFGRWsxb3hqOUU5cE1pdHJ5dHZROTA3Y01jUnJ6VkE5?=
 =?utf-8?B?cU05ekpXQ0NNNDFPb2tQSVAyUEpjM0dYZzUwNzdvcHdXdlJMZlUwbVQ4aStQ?=
 =?utf-8?B?S0J6aEdJN0dOVjR4ejhySmdWWllGYjRyWVJPWHl3L2J0M0tUNTlpc2x2amJM?=
 =?utf-8?B?MmtQSEY3R2tYZWRmdGJ0NTQ3ZmVxZ2pRcHdKajVTR1RoZWlyVzl5emtncENY?=
 =?utf-8?B?RnY3YVdWMnV5ZnIxTU5ERXV5c3ZvYmtreHppcXVDSUlRTDgwMk5aMVNRVkFX?=
 =?utf-8?B?WlZyZjF4Y24rUm9yaHRKMjJRNE5UT2plNENBRE1zcVI2RWpOMm1sdFBuL3p1?=
 =?utf-8?B?clB0SjFrbTZJN2ZzTEVuL0xPUU93cTE2ZGZFNmt3UHNFTjRobGVXV21WRGJo?=
 =?utf-8?B?OVI1M2hTY2FaV21GNXl5Vk0zTDBQUjNETkhwUHN4Z1MyazEyNEsxdUkzMm5H?=
 =?utf-8?B?ckEwU0tkQ1hUQUViV2xWRzFYeFdRbnlhL09JTFZETDh2WitjSUNKVTYrU3k2?=
 =?utf-8?Q?RJnvuArFL919Ta9dK5PIbDpAFvW1qU6QDeadVwIiarNsN?=
X-MS-Exchange-AntiSpam-MessageData-1: 5iq52CmnVd2qSw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 88850c4f-32a0-45f9-c5a0-08df4ec45436
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:28:44.6568
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0iBUla4lr6W4JEAfK9lcrWmhmbnmf4LaP+KZr0KWtHLpHkbYtt5+crNpGN8g7JYTLoBNJKYr5HkOzWFbgtPFnA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB999113

Move the programming of BROM and BOOTVEC into `boot`. This is in
preparation to merge the `load` and `boot` calls in `Falcon`. To do this
requires passing the firmware to program to `boot`. A later change will
make the `load` related functions private and have `boot` call them.

Reviewed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/falcon.rs                  | 35 ++++++++++--------------
 drivers/gpu/nova-core/firmware/booter.rs         |  1 +
 drivers/gpu/nova-core/firmware/fwsec.rs          |  2 +-
 drivers/gpu/nova-core/firmware/gen_bootloader.rs |  7 +++--
 drivers/gpu/nova-core/gsp/hal/tu102.rs           |  8 ++++--
 5 files changed, 25 insertions(+), 28 deletions(-)

diff --git a/drivers/gpu/nova-core/falcon.rs b/drivers/gpu/nova-core/falcon.rs
index 8bcc9240d1bd..7dfe71e4cd49 100644
--- a/drivers/gpu/nova-core/falcon.rs
+++ b/drivers/gpu/nova-core/falcon.rs
@@ -494,7 +494,7 @@ fn pio_wr_dmem_slice(&self, load_offsets: FalconPioDmemLoadTarget<'_>) -> Result
         Ok(())
     }
 
-    /// Perform a PIO copy into `IMEM` and `DMEM` of `fw`, and prepare the falcon to run it.
+    /// Perform a PIO copy into `IMEM` and `DMEM` of `fw`.
     pub(crate) fn pio_load<F: FalconFirmware<Target = E> + FalconPioLoadable>(
         &self,
         fw: &F,
@@ -512,14 +512,7 @@ pub(crate) fn pio_load<F: FalconFirmware<Target = E> + FalconPioLoadable>(
         if let Some(imem_sec) = fw.imem_sec_load_params() {
             self.pio_wr_imem_slice(imem_sec)?;
         }
-        self.pio_wr_dmem_slice(fw.dmem_load_params())?;
-
-        self.hal.program_brom(self, &fw.brom_params());
-
-        self.pfalcon
-            .write_reg(regs::NV_PFALCON_FALCON_BOOTVEC::zeroed().with_value(fw.boot_addr()));
-
-        Ok(())
+        self.pio_wr_dmem_slice(fw.dmem_load_params())
     }
 
     /// Programs FBIF context DMA slot `ctx_dma` with the value that `configure` returns, runs `f`,
@@ -641,7 +634,7 @@ fn dma_wr(
         Ok(())
     }
 
-    /// Perform a DMA load into `IMEM` and `DMEM` of `fw`, and prepare the falcon to run it.
+    /// Perform a DMA load into `IMEM` and `DMEM` of `fw`.
     fn dma_load<F: FalconFirmware<Target = E> + FalconDmaLoadable>(&self, fw: &F) -> Result {
         // DMA object with firmware content as the source of the DMA engine.
         let dma_obj = {
@@ -673,15 +666,7 @@ fn dma_load<F: FalconFirmware<Target = E> + FalconDmaLoadable>(&self, fw: &F) ->
             FalconDmaSource::Sysmem(&dma_obj),
             FalconMem::Dmem { tag: false },
             fw.dmem_load_params(),
-        )?;
-
-        self.hal.program_brom(self, &fw.brom_params());
-
-        // Set `BootVec` to start of non-secure code.
-        self.pfalcon
-            .write_reg(regs::NV_PFALCON_FALCON_BOOTVEC::zeroed().with_value(fw.boot_addr()));
-
-        Ok(())
+        )
     }
 
     /// Wait until the falcon CPU is halted.
@@ -742,14 +727,22 @@ pub(crate) fn read_mailboxes(&self) -> (u32, u32) {
         (mbox0, mbox1)
     }
 
-    /// Start running the loaded firmware.
+    /// Start running `fw`, which must already be loaded into the falcon.
     ///
     /// `mbox0` and `mbox1` are optional parameters to write into the `MBOX0` and `MBOX1` registers
     /// prior to running.
     ///
     /// Wait up to two seconds for the firmware to complete, and return its exit status read from
     /// the `MBOX0` and `MBOX1` registers.
-    pub(crate) fn boot(&self, mbox0: Option<u32>, mbox1: Option<u32>) -> Result<(u32, u32)> {
+    pub(crate) fn boot<F: FalconFirmware<Target = E>>(
+        &self,
+        fw: &F,
+        mbox0: Option<u32>,
+        mbox1: Option<u32>,
+    ) -> Result<(u32, u32)> {
+        self.hal.program_brom(self, &fw.brom_params());
+        self.pfalcon
+            .write_reg(regs::NV_PFALCON_FALCON_BOOTVEC::zeroed().with_value(fw.boot_addr()));
         self.write_mailboxes(mbox0, mbox1);
         self.start()?;
         self.wait_till_halted()?;
diff --git a/drivers/gpu/nova-core/firmware/booter.rs b/drivers/gpu/nova-core/firmware/booter.rs
index aa4458bb3312..a52c965093c9 100644
--- a/drivers/gpu/nova-core/firmware/booter.rs
+++ b/drivers/gpu/nova-core/firmware/booter.rs
@@ -192,6 +192,7 @@ pub(crate) fn run<T>(
         sec2_falcon.load(self)?;
         let wpr_dma_address = wpr_meta.dma_address();
         let (mbox0, mbox1) = sec2_falcon.boot(
+            self,
             Some(wpr_dma_address as u32),
             Some((wpr_dma_address >> 32) as u32),
         )?;
diff --git a/drivers/gpu/nova-core/firmware/fwsec.rs b/drivers/gpu/nova-core/firmware/fwsec.rs
index 7a931f22f629..45b088f30b76 100644
--- a/drivers/gpu/nova-core/firmware/fwsec.rs
+++ b/drivers/gpu/nova-core/firmware/fwsec.rs
@@ -396,7 +396,7 @@ pub(crate) fn run(&self, dev: &Device<device::Bound>, falcon: &Falcon<'_, Gsp>)
             .load(self)
             .inspect_err(|e| dev_err!(dev, "Failed to load FWSEC firmware: {:?}\n", e))?;
         let (mbox0, _) = falcon
-            .boot(Some(0), None)
+            .boot(self, Some(0), None)
             .inspect_err(|e| dev_err!(dev, "Failed to boot FWSEC firmware: {:?}\n", e))?;
         if mbox0 != 0 {
             dev_err!(dev, "FWSEC firmware returned error {}\n", mbox0);
diff --git a/drivers/gpu/nova-core/firmware/gen_bootloader.rs b/drivers/gpu/nova-core/firmware/gen_bootloader.rs
index 751335c97e35..cfc1b99c015c 100644
--- a/drivers/gpu/nova-core/firmware/gen_bootloader.rs
+++ b/drivers/gpu/nova-core/firmware/gen_bootloader.rs
@@ -223,13 +223,14 @@ pub(crate) fn run(
                     .with_mem_type(FalconFbifMemType::Physical)
             },
             || {
-                falcon.pio_load(&GenericBootloaderLoad {
+                let fw = GenericBootloaderLoad {
                     bootloader: self,
                     imem_dst_start,
                     dmem_desc,
-                })?;
+                };
 
-                falcon.boot(Some(mbox0), None)
+                falcon.pio_load(&fw)?;
+                falcon.boot(&fw, Some(mbox0), None)
             },
         )
     }
diff --git a/drivers/gpu/nova-core/gsp/hal/tu102.rs b/drivers/gpu/nova-core/gsp/hal/tu102.rs
index 2139279d40c4..80936194806a 100644
--- a/drivers/gpu/nova-core/gsp/hal/tu102.rs
+++ b/drivers/gpu/nova-core/gsp/hal/tu102.rs
@@ -101,9 +101,11 @@ fn run(&self, ctx: &mut GspBootContext<'_, '_>) -> Result {
 
             // Sentinel value to confirm that Booter Unloader has run.
             const MAILBOX_SENTINEL: u32 = 0xff;
-            let (mbox0, _) = ctx
-                .sec2_falcon
-                .boot(Some(MAILBOX_SENTINEL), Some(MAILBOX_SENTINEL))?;
+            let (mbox0, _) = ctx.sec2_falcon.boot(
+                &self.booter_unloader,
+                Some(MAILBOX_SENTINEL),
+                Some(MAILBOX_SENTINEL),
+            )?;
             if mbox0 != 0 {
                 dev_err!(dev, "Booter Unloader returned error 0x{:x}\n", mbox0);
                 return Err(EINVAL);

-- 
2.56.1

