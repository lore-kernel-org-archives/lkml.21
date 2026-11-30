Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796067826;
	b=KLmNBKSJx0XBvNNGcwwDicBV0koF/FFt8j3s/R73jm7fVngx+OarVxkUPo3K891Yoefu
	 2SZPD7Oh6aa6u2cr1JBCnLwY1qmO+BYaEiY0tgWVnHNF08Z3Kf+NunP9bAF8hPxTzbGlX
	 z8FwScQKuzlOyQ4L8LJBz8bZgMLZ+nqxljbZdm2BoJF4+4ZFQDXrm8XX9j64CnfRFwFLc
	 SMGatt0hyhzjET8Ph/Hs48y1Uq/7aygu430IdHz44ihOsUzrsQA5TkQoTi3fPWDEgrksY
	 Z6uJ1/Ou22moiB3w2ZLyTaQo3NhuZh6B0HjV8ov0XA4n+VfSQbD1PugD9rRAVa2CiUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067826;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=g8IH/lyDT+2PMJxWlsFVk3DZiFq6MNBnVQ7D2GOFIig=;
	b=GQ/xp4WgiPby0spPYnIsVpt3uPYcdYlw5Bee5Ch7duuG72NMa7bqo64yNwDvjeQ377Gb
	 GzDLAKWMW9CyvWjk4L8iCwIB8H3XPPlYhZ6wglrzk/L+VqdpqZhBec+3yNjktlHL60HO2
	 rWcbdYWG+iDmVQ5e/HC+ign/RlmcdL4Z1qBhb9SDiLiWfoUxCYlCERIDhkgMqfFEL6PMH
	 5MOild4pzKi4dbPX9hwj0AqqMUuf6iLv7Skolbt8j6qSuiJ9T6SHe9tgZthJXQ/bs1mjz
	 8Z0GarlYF2WYSsoGFbw3H/nSDgYINxfi/+aW1jRK9Z2G43OJmpg55kHpGQANpqcRXLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=EyuDWKF1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.52
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010052.outbound.protection.outlook.com [52.101.201.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DD64606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 19:43:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DD64606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=EyuDWKF1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XOPfbUmSwNatgNEOYzEl+MLS7Sc3Z7hIcNGKUtj9GlvBF0GaEZ5qbJrgQTyJ3mTAz765a9QrC0r8oG3nqK39BCS/ABYrmKu38DEl0oMk7jNFEnx5tKMcdiUK0C5dLgLJ0QGP/bsU8sBN1M9hG8GJKJPvhbfHZgXw53ZRS0t4lwC9AxPjFSeeM4W16bXOwUetTTfoN6EM6nztYNr4Kh7OgBX6m2qnVDK3mTWzX1gfMo+zjCPWKCEVNNf8OqUCYhsw1FcwLQO/teCeNhuoxdjGkjF2z0qhxCU3shqb3Zd00uzaEx04jeqktDNKOWBMaAwLsEGbNlagerG79LDGeq28vA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=g8IH/lyDT+2PMJxWlsFVk3DZiFq6MNBnVQ7D2GOFIig=;
 b=GKR4JzoT3xuluuVlCcRlyX54thbpwEfTXr/+pU88utXhiOGEcUtND5UPTSXFSkYLdXIJqZpUTombjrSZ6jSrMcSDJzn+mb/Ayl5dWzoCUYd4GN6TtyP6nEKEkQwhOPt1vFX03KSAzpISlEHVgkYMsOKkOv4pOB+VZwNInEoLITbTOzjYriv5AnG4Xyi8TVkC1555lnfI0NJ+YVyaVnakHVrQ9pXgb6JFB0R6GLF44pfvpIff/okwrnSGy+PJTltCxGo3zQhW2sjEkpG5UygS6tMlktZnw2PXDWDyw+GNABgWooMpxETU2O43vMKsx7TPmBT0fiyRpGvUKr+c0lkKQQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=g8IH/lyDT+2PMJxWlsFVk3DZiFq6MNBnVQ7D2GOFIig=;
 b=EyuDWKF1OgGx+fMruiex8xqTV2Pb/psd89LAV7OyLKW1/hnCbAHsVtJ/w07xjw4SgpHmaYbrqbjIGSdS9Zg/wuLHWs8THMtrgKO0otbVffocRmoYsCTsZLkogbBJh/HhM0WDMTF62GLYaKPlaFjUUqPtO22MeusJMNJTrJe/wqs1w/8++zyzroEF8EZ3ATqlhS9ypmj19o9oMUSrgjyt3hYGETE3IKHQDgyEJlF0GEETFsGMvlWJpPkT+ZSOoSUSbvqUF3vAkK5sFz4yLJVUrKSPvKz75/wbWPoNtwxoh/5H5sK0IjV6zf55GV3kJm8juy+oCMgn4tsZmadzxjSOUA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by DS7PR12MB6237.namprd12.prod.outlook.com
 (2603:10b6:8:97::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 19:43:35 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 19:43:34 +0000
Date: Mon, 30 Nov 2026 15:43:33 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Zhenzhong Duan <zhenzhong.duan@intel.com>
Cc: Nicolin Chen <nicolinc@nvidia.com>, joro@8bytes.org,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>, rafael@kernel.org,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Pranjal Shrivastava <praan@google.com>,
	Mostafa Saleh <smostafa@google.com>, linux-kernel@vger.kernel.org,
	iommu@lists.linux.dev, driver-core@lists.linux.dev,
	Sonang Patel <sonangp@nvidia.com>,
	Ankit Agrawal <ankita@nvidia.com>,
	shameerali.kolothum.thodi@huawei.com
Subject: Re: [PATCH v3 0/7] iommu/arm-smmu-v3: Support guest-level Realm
 VSMMU (Part-1)
Message-ID: <20261130194333.GT114472@nvidia.com>
References: <cover.1794343501.git.nicolinc@nvidia.com>
 <awziF_D2giEfokE-@gnr-sp-2s-612>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <awziF_D2giEfokE-@gnr-sp-2s-612>
X-ClientProxiedBy: YT3PR01CA0141.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:83::34) To CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12)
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|DS7PR12MB6237:EE_
X-MS-Office365-Filtering-Correlation-Id: 97b0f42d-2068-417e-d48e-08df4f1a387b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|7416014|376014|23010399003|20052099010|10067099003|56012099006|11063799006|261022075727099003|261021121427099003|261026121527099003|261022105027099003|261026140227099003|261028144727099003|261102123227099003|18002099003|22082099003|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	oFWL9gkJpvLdVx8o3OXQYkmCjA9L523npRln2yFpgbwei2liS8dP3ShM//h6Z9Wkg+35LQEcaW66tzp4qcnuYE0bbo/Bkt42UaPfxMNoX3HySYgKEVevEt6b0LWTqSEMDaoA1JsvMRURjpsXCs5Rli7t/m8hhvHxoKLKhQ13SH1f4PmbjPdeSow6YdiUZoYQ48DWSX3l3FZhjlUO6FcoBa45umdCWdK895ytWzlXZYdm/gSRo8uGc9+IBIieYozlNTlKHQxL4Ie0JJ4ul8oSwRhHgfw1/WbyasQd+x+P66ObUrX08j5I0gVZHOKJwMryLVUA6tTn4loZ5f5/tABaB7WY2vgPURs/R4TuDDU8INJ44BD9JtJVTRWd5NNtnILpWpSp5zGPAZjEXlhkgQo/TzrSIEJDML7pojhUKM+g0cVNXn8R8pUrzBW+aZ/P5KxAWzoF73CofPicHGaR1z9izyAr+JX+GkE6XqTevkPzDiSaaquzDoidKEZuF2eNifWEUE/1VSOSkFOeePdYJF6AwqVUm6AtNxJVCV+MpMDuGdUp3Gb+TlMEbKfo3NvkdvLhyigQQLBOspT3r8OSjVrgWbpNnAG2uqhZDZbDKB5PMQDj1/vhcV6F4IUzTKDH5LofqXXKqYgOclYoUAbM0iCrOPljAKYP/YTHnUCYzVCQ7PM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(7416014)(376014)(23010399003)(20052099010)(10067099003)(56012099006)(11063799006)(261022075727099003)(261021121427099003)(261026121527099003)(261022105027099003)(261026140227099003)(261028144727099003)(261102123227099003)(18002099003)(22082099003)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?6HXYkNDgP8F6ncX1N/iaidpNkV5uv8GqPTQ/YIHS4G8fwYdn4Gy1UZYm9uof?=
 =?us-ascii?Q?KUe+o5TWrDYUQ1wTRjxtgpDLX+MekXDMVyzYkFIA/cJGMRVNBwZOR5L7QsLX?=
 =?us-ascii?Q?1C7C+DiVV7uDvW8gicx9zjDiCVJKzyFLah+vylBB+/ad1Mt/pxHttw3DP/Xt?=
 =?us-ascii?Q?6ljzF7sL5WU/46CHbCa8oaiJ/tQHt7NAvmQ+zs6dMO87IUM1gCTbHwt9Yucy?=
 =?us-ascii?Q?sEh7sikMB3k+fcBaMGtr5WXAgOCppsta97GBBzzYxjancGrND38L0X5A+EIS?=
 =?us-ascii?Q?1lbqV125rSmg5G+zmY2asoD3BJcpCubDYFroiXAqXVOWxHrxJkOUfp+0J6dV?=
 =?us-ascii?Q?DgOVLSve/vQgTA5tgVshyTuHXZjBEK177EbWHaPDK+bb+mg0K3M2J4e5OeCz?=
 =?us-ascii?Q?4oXQ/dYnRUnwJPpKhReiqdaEVrhK7WvA0CbT1/mJJzdhBfnb3PkDVI+ORVrD?=
 =?us-ascii?Q?hqyQSI4j8sJlZaaWcmEhBuOZDrQ9AlS3xfHu2muqSW1xv4R4rmypuuEFA/5w?=
 =?us-ascii?Q?VUUHrFNgcISIlkmcb4iom+WheirWt4GvMdga6TO97mj5WuYbE4nY9cVvHQYt?=
 =?us-ascii?Q?I7SU2/r++9rokNCvWtoAEnbuexV7BLQ2AtFGg1u5DacBKF4OIs4vVZjPBNOv?=
 =?us-ascii?Q?8fBunW+zHWmk6TDSJfUPVfQ7m9+Qm/MZ62zGXFd6kHXdtkANEaLPhUHYNFPP?=
 =?us-ascii?Q?1rIXtSSSMPaZSHSIBgY78C+msx0DiF/qZ2it2n4lnTYzTWfv2Dz7orIUZeXB?=
 =?us-ascii?Q?G8MHtOgkymkooUNgV6ZC1fy8mI+//QeRhh0DVtZ31s6fQzQMQuKCZFb4cmvN?=
 =?us-ascii?Q?kQjBB63Nz3lWQcVmvkSN1dvUHybXTCpsqizlYfk+vsioK2bix1wCQLW2baAS?=
 =?us-ascii?Q?rpoprRRdAZwTC83a/jnb3NGNejuQYvO7BnQH6iFtjfvFeVQSW0oGK6ClVf5A?=
 =?us-ascii?Q?iK+4gqd441dePON9OJ2hN3dV5gAZc7jP2e4I7HNma9FIpcs1csWxnGgbg21n?=
 =?us-ascii?Q?ebeMzhM4Md1+Zu1gVX5KMXbRXTA97jabN7yxmZ+kYv9WZaLWNkTblhgC5VCN?=
 =?us-ascii?Q?eYAX4JSQCtwICnGHjYGeIRGwkzYKAieS5D3vY3VvOEWFaPOgXBJ8MQ1zYb1O?=
 =?us-ascii?Q?PmRTHSLaB7F3j025nbKVMWTwWoL3UcCkdPnjPpMrLd9+QmFipZu94Qr3bD0T?=
 =?us-ascii?Q?N7tXtfpETDgJFjpauZEhVVEqxmY+MEoUV2prsCNwef7XCmULXj3vByn41ikz?=
 =?us-ascii?Q?kGBNrL6eS00ZMe5Vv3N5TqhO1Di/djqh91IkVC9XB6MIPKtQG/euNroovXxw?=
 =?us-ascii?Q?9N0A8pwnnAEdyNjbQZd2bFWvKPrqUoaJBdXf1zK4yiyqAZXQzrcDqprMSKSm?=
 =?us-ascii?Q?9GiWj/9EpoIdHqE5uVjysswxUL0fflvj7GHZMVBGHFKUK+ozDalzgfOu5gWI?=
 =?us-ascii?Q?8/rDJjMIW1qMLpY2v8ZNHYab1WltguvL6Mch80J8XbmnejfvpwxKrH82NPz3?=
 =?us-ascii?Q?cAFjiwJxkSctxLq/IO5McTHKp361v3d59g6SeSHojmxaczUTuUfhshlpwyck?=
 =?us-ascii?Q?wgANULNiCVhJESBhOAzCgtJPNu6e8tuKtGH17K1Ijb4L8bj6WDZS0Btx8XiD?=
 =?us-ascii?Q?dXKfyscXGHkhWaJYem7T2Pv7YG/fNeJ3ubaPmtXqQ7PpiZPZWglDBQyMV+bE?=
 =?us-ascii?Q?ZYH1XkZxQ6hSYOZVbF5khUmkcAPESaNeOxJSqnncISb6+JN/nTzTmNp3dTQx?=
 =?us-ascii?Q?gadJZCzz5A=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 97b0f42d-2068-417e-d48e-08df4f1a387b
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 19:43:34.6342
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +SE0hFMK/KzG+IzQdxwgyG01QWwFOoLwHi5b7+X/QBH9Jmp/o4cbbNBWhujZ7ADx
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6237

On Mon, Nov 30, 2026 at 10:40:23AM +0800, Zhenzhong Duan wrote:

> > After reaching T=1, the device is inside the Realm trust boundary. Its DMA
> > may use the guest VSMMU after RMM binds the device to its virtual stream:
> > 
> >     [device] ===> [VSMMU: S1] ===> [RMM/PSMMU: S2 + DPT] ===> [memory]
> 
> Just curious, do we support other domains for a T=1 device, e.g., bypassing
> S1, I mean attaching it to an identity domain in guest, or VSMMU is forecly
> enabled for this device if T=1?

vSMMU will accept a "bypass STE" which causes the HW to only walk the
S2.

The vSMMU is forcibly enabled, in that whatever is programmed into its
STE defines the translation the T=1 traffic will get.

Intel should work the same, the scalable context table in the guest
should be authoritative for T=1 mode if a vIOMMU was presented, with
some option for the guest to ask to use identity

Jason
