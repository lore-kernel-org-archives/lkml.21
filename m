Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797878162;
	b=fYR5L1FlhhPXzCz7cY+unxKCTNaFm996gL8lP7At+eLxm9uzofmDhhqfsIS4mYgS5HPj
	 uWcS/hG4rQN9K94+P+jXalcxBG50UHGaEtJA+gh4N6PEbn+Q3ZqgTFrWiGjiBrdCBR0P3
	 zLm0Q7VNhfBDAlFdbGZh9X6Hz7fgNHP5LWjYvBGJXrgkI63cwJP8gQaZp+VmB2Es8zevK
	 ndqE5lHsIL0cT9RfEe6CzkrcnXAt55ksvh7VziaFDV6q3KSwLyJ+MFak2XD1ZoEoUEhQz
	 g+zYH//P6qfsyYS6yJ8bvggeyzutQr3RQw46AdN5MYnUh2K6owKJ2ukIo4/2C5U8hCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878162;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SLBlob-MailProps:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=FG9sjUJs+MI4fi8ZBsVbFy+GsjK9f5mC4NNnEe05GTA=;
	b=UzscvFklhmeMx2RedfhQsimblEWmjD1dGRO8MMOSm1G27x14T5zU6Zz3DMr9c4O18yms
	 Jt5ZZuxXMK88RcoAlizgeo3XYAib9Zu+3AKUIllksos/OPM7GTRvdm6rjyZNVGAUMk2N1
	 R8kh++nNpffv2TbIiw64oNJ0MK6RR+nqHIHWf5UQ7yZdL8DiTwgUSBBEaVlrUfJ47Y4f8
	 ZN/z8lk48UI4AFTbMWiRhZ0wnbAsogteN661xb/6aO5ddE5dpmux+MaBbdimQDnuIbsEG
	 t+5R5zZ3wlP+ZkDDIYokAVreb5otwYbL0xkpO7XylobIeBCBYMgEspv4bp1coLVXxdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=CIosGjOs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.10
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazolkn19012010.outbound.protection.outlook.com [52.103.14.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDC1F606A337
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:36:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDC1F606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=CIosGjOs
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TRP0s3CUActSQ51DTgDYF+TSfeBwxy/T2T0dZdh0txrili8WnMPg3V46LJou1uobrrlf3FdGpooStuMWvkz6t67gZ/aEj7A0324yKBWOoaPb6OhVjRSG2D2g0rDsmndm2zZuY8bZKigXJa2AnnjyIxzpVj8FjskXYBkij/c6s2b5bAVi/yObkIl/HefWovhMIDEVW8jV7BzPnTDcC3a59ozlk0ZOyZcsJrQ9NqEDpCsJIQYKSvX70NgTjorskL5U2f/CB3iNoSM0wH4craS+aJYge1KO4KaOMOKAztddZYz2mbtHbo8oxe24SR9BwNRyA/0vNJ7OFD0uf2x2ildA2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FG9sjUJs+MI4fi8ZBsVbFy+GsjK9f5mC4NNnEe05GTA=;
 b=ckBJdca8p/ViBMP2AAlGCCUlLmn++SygI+NAeXsyk9Lcb8eSKXFasrXO/FqG8by6tyvbDuBgIf24nwnw8u75QOl1T6fCmL9Rondeb2UPPzkvaJhvYYBNpqzODQpGWIFPfsfvqyx/zVwmVF1bbqYGqTRgnm0HrAnfWmmVUYwIUyt3oKqOF4x+GQqaB8ihmkvch5hlRuwIZ0LDmnxK2xVwcpRaiM16gjJ3nE8EJmW+E/VtCN5DxCWETwkWRhw8H0I0qFWNq7vIZ4Z3IY3+zfl8hhEXFUNiH7GO3vbx+RSG5UUizSLd/KTCbF+TJLMtW5Mp4ySMl4JAMvJ+lIWdgEwhRg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FG9sjUJs+MI4fi8ZBsVbFy+GsjK9f5mC4NNnEe05GTA=;
 b=CIosGjOsd0BJ5OFioPG2qv7Bc8VH1C27UKl4hSfp+lKDDsZY9gmvPCSTu/zuj6S3acPPkyO6twjxn1dXAS96T16HlgCv3oWwex3CQ22o3OaHn0D7XAOXAimlnAaMQjUMg/P+sILRZD19+9dAvvBaE+k2ZzWZsAXCocIAIK1O6Fq43pEzA1/ROWkKwzc4om9JRybtt/49TeVnwgB2YZWIkYsNX9wkcrsJEjTcB5qyHK5gLKdIycuNIRgrOTSPHHsQQLMAvc9M8tpe0742lTHju5Mm5MG36IoGIf+V2Vl5qSr8cXgKNchxFF7/AE4GxvErI/N6ltSqb927Qsxu1k94Fw==
Received: from SN1PR12MB2528.namprd12.prod.outlook.com (2603:10b6:802:28::33)
 by SA1PR12MB7412.namprd12.prod.outlook.com (2603:10b6:806:2b2::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 18:35:59 +0000
Received: from SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a]) by SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 18:35:59 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: chernyakin.victor.j@outlook.com
Cc: boqun@kernel.org,
	linux-kernel@vger.kernel.org,
	longman@redhat.com,
	mingo@redhat.com,
	peterz@infradead.org,
	will@kernel.org
Subject: Re: [PATCH] locking/mutex: remove unused 'pos' parameter in __mutex_add_waiter
Date: Mon, 21 Dec 2026 12:35:50 -0600
Message-ID:
 <SN1PR12MB2528D114195943C818690497A5592@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <SN1PR12MB2528A7B7804A845EE763183CA5592@SN1PR12MB2528.namprd12.prod.outlook.com>
References: <SN1PR12MB2528A7B7804A845EE763183CA5592@SN1PR12MB2528.namprd12.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH0PR08CA0013.namprd08.prod.outlook.com
 (2603:10b6:610:33::18) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261221183550.297582-1-chernyakin.victor.j@outlook.com>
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
X-MS-TrafficTypeDiagnostic: SN1PR12MB2528:EE_|SA1PR12MB7412:EE_
X-MS-Office365-Filtering-Correlation-Id: bc4ad746-e04d-431b-19cf-08df5f9141a1
X-MS-Exchange-SLBlob-MailProps:
	9IecXKUgicApcBHgIkF1u3SRiU/lhwt014P5ljY0OBJZcQyNwAm/vpKQZ9dbruJ211K0EmEVt339uPPUGLhDaSdft7fDxFUOBlVU35XFJWEYwqutvl8v+Ljoih+TRdYlSAV0LbQYsKPM3Zeh1FoP/kuRNkWpKiqrSj58kisVfiETVsEb9UjtSfE6IZqctpsIQjsx+GVQtUVUjj3nH4dogT2QWOwHuUkxVQU2SBbUEGTGlV/fBSZ/UjgKwx2DiTBiNsAg13qGy0nBLnoe0kcPZuKFLPz/q4w5EIltzSjRv7EMXL7Ihyf2wBdQyQO9v2rLIDm47CzH/Y1UM3hJ1bCxEqGLFSemoyOBvHTa1LLGh1rod5BEr2HcMhxkSrTkD85+2Vug3szbK0QoQehGE9/TjVbaMIw0jN0lvXqB5oTpOevfzXfBzNQXHqSr9x6AE6WZFLqPkJH3i4tNx3TLQQNGv0ed9ow7Rhhsim9K1snp0aARI7fE8I9Gb+q7Vq5xMIdhsSeqqSdWWZcyayp3OiK+X/xB1UVQJfVGxgR6SvevBGxS0iZg8CKCyLmRX7VjWz1RGDxMk0yNKulMPxxty/QGJFLnfHnM0RQ4ygdYmi+lwgpwFf5sc+e6p2KDsVwGmR2PhR1iTam0BxLLbuvTNeIXnkYQzlKKzQf3DyR+34rVIUamOn+s2ti++pHhHKMJp7N/Ta+BTIoOev2GaU9lVE/w6mUUnWYmXfTJb9y1iTopJDK1CLXC7SHYbg==
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|51005399006|25010399006|8060799015|19110799012|4140399003|5072599009|260925184616899003|41001999006|15080799012|24121999003|23021999003|22091999003|24021099003|40105399003|26121999007|3412199025|440099028|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?xHx5atktYnEXJ4H09OdIGPOhTNtzM8vtmn5TYo7pcLiDISn/0akm/gu5atCA?=
 =?us-ascii?Q?2T01UFPRoFVrXtWf0moL1U8eEs8H06WruuHR3tHif+yPaQLc035n42fJWT9Q?=
 =?us-ascii?Q?njHT0YHDDX2Q7R3H1eXBO0F+XW8K2wAlcUYkokD5azykuysmq9yuAVZzHY76?=
 =?us-ascii?Q?0jd/tP05CgeJ0jiimfEGPdEydhEGbHNK0r0UZ4EyHeewFfsqyIfvFtXZaW5Q?=
 =?us-ascii?Q?AgTXK0IqWcvJ9uNakX+GoEI8AlboF4eiZTEiiDliuf9FWtwppCodvdfK78D4?=
 =?us-ascii?Q?Oav6hTuFPfIdOqKTuXL3X6Ech2w5MZFanlfR+c8wp/jH5jCLGEq1UbrreggD?=
 =?us-ascii?Q?Xqkysq5d93lYOsXNNgMQbQgR9NLwrkKNsGvEENk4CixyuypwqUpdrOnzw6Bi?=
 =?us-ascii?Q?1XCn183EZPJNg0NDH8g+vn12+rXOrMZ5SogIutkEWjRiN5jPWKi3V7asbRpm?=
 =?us-ascii?Q?Wkvrhhqe5ojXETM6Rhfc2eIDJSsr1y9mlPy7gJ8xHeNlpy0bE+yVQnuPSLQz?=
 =?us-ascii?Q?V7BsTaxf7TMpFO02YGPYmYaSDFbm2cLAcJvrBNq5l9FsiO+FPli0CKcClBfG?=
 =?us-ascii?Q?KwjBg8WPNca+w4az+LL9xHm9p97LVJJgOcl0S6hwygoEyExExnu5PZlW879g?=
 =?us-ascii?Q?3brGumfmQEj9voaX2CJhPH8tabjweBqpGL8TpglSmunixigj9n3WlUWMAU2y?=
 =?us-ascii?Q?4R3QwEM5gG3w89JdtkAbiKXIahYsk8gRErdFZCIYDJ9o1ob2fIVUQZgJ7Hsv?=
 =?us-ascii?Q?B1fZJBZBxPGo89tchSgR6OWkFnGv5LEK2p95pvoM3A5LW91c7tp/sSGmwz2d?=
 =?us-ascii?Q?iOjQaMmxxcILP6qotViKluBejydioWhMSpvjOSumsCRwC1ZOW/fyQdsX2DY7?=
 =?us-ascii?Q?+xDbpFV1Eh3/LxYdq7PVmywVTxZioYfq09dh/p6XFlXlHx8oMdbXoXo0xIlE?=
 =?us-ascii?Q?XK+ToMA5j7vm5JuNCBQBO0zaee6EvR9EhNq2FenlkEuNWoOpJOic6kBZhvRQ?=
 =?us-ascii?Q?ITofO0B2Vo0eaiTAlHJsplWdzVANwL5kSTtj8CH/JOn54DuSOCeN+j+WwRC9?=
 =?us-ascii?Q?uyCOldAHYNLj37nEau6M5y2521FGNAV0hvrK3ZFuxWJamTRGe5w=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?yosoBaowHibMVkMaV9fLEtgqAgYWJJ9Zq9SKHOkBbRytKAcg9maJPMYn9KgO?=
 =?us-ascii?Q?678JjoLp1boUpNpXHsCxZQxg9inmsqctx08Ee2HYYkoxDicRyc/cOU4NlAC0?=
 =?us-ascii?Q?y8/KgVysyqn+h0dbcN0gX20c52Ir+liOhSHoGmA2zW0kVqicj9/YWpcXtVni?=
 =?us-ascii?Q?8TIGbsV7Gjn/sOxkeGKQ6vHuwLGqJsR2cKey04+B9fldaWMuRS+0N4wKG9kJ?=
 =?us-ascii?Q?ztMKBz6gwpKPuLXLbxs0LgzIECCcQyA4d1beflB5h2L/obvhSnv3I8stzRwo?=
 =?us-ascii?Q?5pXr2hzJTYc309vSOzhAxMjNS9g2I3ATrH5ruZxCfe2R6v5r6eR5uGDLghZH?=
 =?us-ascii?Q?l0wgoc0DCNMtvRHxGspq9t6CtPXV4+rbxWdXzR7nzv7s5yVpbnRArZqaVVG3?=
 =?us-ascii?Q?fbcCH+r9jzSYO2FXkK1i1mLOG8Cpapo+eShyxqGCCCs/TDkYOdv6QZ3LJeHK?=
 =?us-ascii?Q?NCkaMTWbzimhzD54eG8AZtAK8qsUj3NUCwGnr+84ZwSD4OevbxkAiM8Y4Fa2?=
 =?us-ascii?Q?xeid7IXXdNd/C+n+FzhHgVgOd7BQaWxH+RhvU0A7PVYch5fim/HsJa6jKhYa?=
 =?us-ascii?Q?i5RmEiIPwI486BXx0HaUD+o3ahq+xW3Jx/S+1OAU8HoyvSLdfphJoVF9o9FL?=
 =?us-ascii?Q?Y80TswwnojQxlC81NZFdOxgC6AGuNtqRD/M1djQidp/aBjE82DDiDJg5N5jA?=
 =?us-ascii?Q?PhVs9WChKLlJSqOrPI8n6th3kJKHPHnHBbnf+qgWaVIKivelq1QvR849nkQh?=
 =?us-ascii?Q?egs810+L9S6fN71l5YH0S5jbeUA6yEW5fLwABdk1yJcYz64ZK0VC0Hv4yMlg?=
 =?us-ascii?Q?LOLiHzaZXvJ6WPK5fnAoqWG/IOblv4wMoRvE++0bugFfzuQLIaD1lzNKTiOj?=
 =?us-ascii?Q?4zlblf6jDl/djcP1gzvbBazIYq6BvfjZOvQFiqJiCGB3rZ57vr7G1k2XWwhl?=
 =?us-ascii?Q?xRN3Rb2Bo3F1sHj/6/F8FQJ6ta4+eiIoRGiEE/C8vZqbp0I5GQ6ZfNPHnEey?=
 =?us-ascii?Q?JIdzu9v6qweay4UWqs4uxuV8MFc6nHejoe7+TNqsFD7gNbT3Lz49XOuqTfoB?=
 =?us-ascii?Q?rViIHCsKEl8slkSyBrE2lYhL1FO41V/68tLJNw/6FFEWtHTpMV0dcijqRx7/?=
 =?us-ascii?Q?wOx8LgaEPcuPpZuBWRlpjYb8gGXahYARoyGawvqa1+aDo4VoVh/PxqcYUpF3?=
 =?us-ascii?Q?T/8RX6x6rFeaISm78PFpljlXg+oQxbf0mLFPaGAa/HTpOL/t15ewae0GalMV?=
 =?us-ascii?Q?OW9hLbVTekyFBD6AgfRpgz36XrbY/FFpUk3bDQ9EyppoIgS4K5cAfbjlSWL4?=
 =?us-ascii?Q?k+D4FjbJD/B6EMPMjbdHbFdSz/L6nq16Lx1bOOiCb0uMZo15odYKa8jNPx1A?=
 =?us-ascii?Q?FTWe2+KFtvA2+rWa0bbL5ncx0YCXiLlK6xJNQJ1j31P4jRmyIA=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bc4ad746-e04d-431b-19cf-08df5f9141a1
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 18:35:58.8519
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7412

> The one and only call site of this function passes NULL for
> this parameter, so the branch where it is non-null is dead code.
> Remove that branch and the parameter.
> 
> Signed-off-by: Victor Chernyakin <chernyakin.victor.j@outlook.com>
> ---
>  kernel/locking/mutex.c | 25 ++++---------------------
>  1 file changed, 4 insertions(+), 21 deletions(-)
> 
> diff --git a/kernel/locking/mutex.c b/kernel/locking/mutex.c
> index 942a939cee95..6ab235a825bf 100644
> --- a/kernel/locking/mutex.c
> +++ b/kernel/locking/mutex.c
> @@ -198,15 +198,11 @@ static inline void __mutex_clear_flag(struct mutex *lock, unsigned long flag)
>  }
>  
>  /*
> - * Add @waiter to the @lock wait_list and set the FLAG_WAITERS flag if it's
> - * the first waiter.
> - *
> - * When @pos, @waiter is added before the waiter indicated by @pos. Otherwise
> - * @waiter will be added to the tail of the list.
> + * Add @waiter to the tail of the @lock wait_list and set the FLAG_WAITERS
> + * flag if it's the first waiter.
>   */
>  static void
> -__mutex_add_waiter(struct mutex *lock, struct mutex_waiter *waiter,
> -		   struct mutex_waiter *pos)
> +__mutex_add_waiter(struct mutex *lock, struct mutex_waiter *waiter)
>  	__must_hold(&lock->wait_lock)
>  {
>  	struct mutex_waiter *first = lock->first_waiter;
> @@ -214,19 +210,6 @@ __mutex_add_waiter(struct mutex *lock, struct mutex_waiter *waiter,
>  	hung_task_set_blocker(lock, BLOCKER_TYPE_MUTEX);
>  	debug_mutex_add_waiter(lock, waiter, current);
>  
> -	if (pos) {
> -		/*
> -		 * Insert @waiter before @pos.
> -		 */
> -		list_add_tail(&waiter->list, &pos->list);
> -		/*
> -		 * If @pos == @first, then @waiter will be the new first.
> -		 */
> -		if (pos == first)
> -			lock->first_waiter = waiter;
> -		return;
> -	}
> -
>  	if (first) {
>  		list_add_tail(&waiter->list, &first->list);
>  		return;
> @@ -677,7 +660,7 @@ __mutex_lock_common(struct mutex *lock, unsigned int state, unsigned int subclas
>  
>  	if (!use_ww_ctx) {
>  		/* add waiting tasks to the end of the waitqueue (FIFO): */
> -		__mutex_add_waiter(lock, &waiter, NULL);
> +		__mutex_add_waiter(lock, &waiter);
>  	} else {
>  		/*
>  		 * Add in stamp order, waking up waiters that must kill

Okay I was way too hasty, I saw that it was static, so assumed it was
only used in this file, did a Ctrl+F, saw only this one use...
and missed that it's also used by ww_mutex.h which is #include'd in
the middle of this file. Sorry for the noise, disregard :(

