Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796227138;
	b=DNZkGj0rQg7j+2ophzd8yX/bMwwdy8SX34ZDTbI86gchcPt/Rrk0CTfpCHEHgk0SAy/t
	 3YuKP47J8ceQ3LYvDI+X6W4/e0BpH3FaWy9Xn7v8+O1mDL0p5M2iVA9GxNCr29tt4c0Yu
	 F3dyH4o49FEqDj3FJSIOpFAoiy1iqyIjWM3Sf/V5w+A7uVNCx4Krb3fOrWozwXrVZILVz
	 WRtQuWaH802WxCZ4Pk9HVi70ERhYd7czv7q+oOtyW+NsGLHgNGD84FNVQYUTqybFlz9lw
	 mXix4R4rfjs5E+P9fRzxsM1GteiPs7b5shPOzT6XupptiPoZYjJWstzEsigl6R2qyAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227138;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Reason;
	bh=SzPzq7dovkl1N0GUtnR4WWfLMXbrfhJQceFMofSaxJM=;
	b=5TLnZ5xpgLdq94y153EtNCX+H2CznLbDQec+Vb+1JGOz9JhTumGkNvH5eJ7XkHGPMsS0
	 IwY6q5J2LKK2ZTe4miJ25NQVvhoCCS0iit54NwxlnAlKG0nttk6CXwujvtoCxq2PpxuEq
	 /5LwyvKbMN6grk1AfHc7zG2ssbLa5jkLh+lNA7tgZyLOgwVJnnBPSBdLs6FkO8hwYQD/W
	 9ALbcBQaR57C7NepKI0hungq6fzXFA0y2x4MdPumzkAszdgVy6bhODyO9GyvkrZVGuIU+
	 Ljw09XkLXJiKmGjbssbQkHjs1+G7z8ue7i7+sOuu7dsmnV3XS6g8mRdMcoYYa7biwxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=RjDR2ibG;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=phirTLgW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
Received: from mx0b-001ae601.pphosted.com (mx0a-001ae601.pphosted.com [67.231.149.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B092606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 15:58:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B092606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=RjDR2ibG;
	dkim=pass (1024-bit key, unprotected) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=phirTLgW
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2FdfA61637689;
	Wed, 2 Dec 2026 09:58:43 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=SzPzq7dovkl1N0GUtn
	R4WWfLMXbrfhJQceFMofSaxJM=; b=RjDR2ibGe2ZSwYcCP5ejsUcKmI4JW0de5a
	pjVOGskG3f4jk9oX5ZQUing6zH9cLjB8w/BhSmxYlkn2ZYov/3va85qi70buC+gu
	Ai4dHA/IBLYyps4iU+sN4svB0rs7mBqb6kFhazq7f32Cc/ZVSxrtMlrvd3q86FuV
	IfNnEd+y88XAGxusotE0gohmckHn9KoBoqvqEXRYMn8CoHJeWhMbwdJ61OjMvIfx
	njTNtzmV/3u1puulUwm7dr+0hTxVyCUJEcDcbsmPyh0ZyL3cuLAeaynoCkQxzILJ
	b31mWtN1ut9W2HOcrR7/vppCWRD3NdKUNe78N90h5wBpleRyGKCA==
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11023134.outbound.protection.outlook.com [40.107.201.134])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4ja81vh3u3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 09:58:42 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NhJJYdz6wuJd7DpFuzavisVm0CuQvJLMqTd6gHXJ09DeW/aH/eGl/aW4aDOAXWr5k43tjHCsNwOnImCyXjkMQauEkumIpadgFV18BEy0tilsmA5Fhr01vVQxIGjSorzJD+gcoI+qXmpYUhcY7CYCHKS7uAq34e7Ygyxer8TynRxPou2HymsZ8wzXAplLafyYKJNxxf5eKY/Y6/+9re7jLsoVbRvd94qz0ALP0uOq6Ad1SQ/BtX44+Eb5KqJZbbetWPgywzxalpnJe7zhjNBcY2t7vk+5jOAgOi3AAqpbGwGvHgPxJjdvReH0fd0+9zXbp003ZFRHYvwCLdNdyXvP9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SzPzq7dovkl1N0GUtnR4WWfLMXbrfhJQceFMofSaxJM=;
 b=NPpWTstV2iEt+47qfqTFM+mBpnVhgvHxqpB5PGXFpw0+T8m0IlLki4b8E5iW88jAZKupJT5RN0+05jl00qsBLcJzT+6vUu3hneH9QOSpvXxv67bFTy0N8MqY7qG/suq6CJ4wiG64EZv2U8ykrt11gjpHYVrwMCgj0wypBaFeSSU2OdXD53PWHdxNypMgrt885R2H1TpyWG6YbR43tp0L+TsOjGtxmqA1q/Dtv50jv6fsRKQFYZC9Q3sYPEph1mjVYry+++97WYhnp/7788v4UTqzy6W5ogfmflXQ49TlLYNNx5PMjNMTlR45fNaf29W2UI1wteaapY93yI7bHTEQaQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SzPzq7dovkl1N0GUtnR4WWfLMXbrfhJQceFMofSaxJM=;
 b=phirTLgWFQvY5RiVg7o92Gs+lsEW65V9N+aEhU4D9bG0wY+9Vcj94yfA2u5MPnvSxJDD4w8QyiVen/PBVaUiAqE19Uyncs3+YOsRXwHQwU26cfzCWvyr37DI8vuEeq0d2uYxr77MfJabaELi93l9MuOtB047pG84GTVkVJ8TEtE=
Received: from PH1PEPF00013302.namprd07.prod.outlook.com (2603:10b6:518:1::11)
 by SA3PR19MB9426.namprd19.prod.outlook.com (2603:10b6:806:494::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:58:31 +0000
Received: from CY4PEPF000392DA.namprd03.prod.outlook.com
 (2a01:111:f403:c936::2) by PH1PEPF00013302.outlook.office365.com
 (2603:1036:903:47::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 15:58:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 CY4PEPF000392DA.mail.protection.outlook.com (10.167.247.120) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Wed, 2 Dec 2026 15:58:30 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id CC40F406540;
	Wed,  2 Dec 2026 15:58:28 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id B540282024C;
	Wed,  2 Dec 2026 15:58:28 +0000 (UTC)
Date: Wed, 2 Dec 2026 15:58:27 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        patches@opensource.cirrus.com, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/5] regulator: arizona-ldo1: fix OF node leak on enable
 GPIO error
Message-ID: <axBAI6OwZf9LzTJO@opensource.cirrus.com>
References: <20261130-arizona-regulator-v1-0-727bc83b897c@gmail.com>
 <20261130-arizona-regulator-v1-1-727bc83b897c@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130-arizona-regulator-v1-1-727bc83b897c@gmail.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY4PEPF000392DA:EE_|SA3PR19MB9426:EE_
X-MS-Office365-Filtering-Correlation-Id: 4dafc92c-80ea-4596-6087-08df508d1c6b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|376014|36860700016|61400799027|4143699003|6133799003|18002099003|16102099003|22082099003|10067099003|56012099006|261102123227099003|261028144727099003|261009223027099003|261021121427099003|261026140227099003|261022075727099003|261026121527099003|261022105027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	heFG5uCzsJrPg11QBDBavZpalGb7wIEeEeMoBCntBlPQ5Vb9uPpj0/4cCSbKZa/NtM59E+H72XuvEX3g9d6QwITNKVpbr1L4aIMWDiDiRN1Yf855Kvd2oPoGFQ2UtFJnovX2rEQ4eXsgJOgu4KwrOIZ4wMNgd2L7u4v+OznY8zN7LNTIG+MSWbNEWy2m5bP9bz4feU6BUc9tt5REvWyiUp7th3waWuJgdFYh0TpQyPlccvbi5bbuCcHOxZweQxy40Tii9ZiWLrf/nhZ1GgqWf5DFwXXxBDFCZl8NgdG4yUsLV2Tu9UWDgU9baS+hx2j/P47CqbWS3T7OrfOmXsAdMwTwzEX9eItjUAkWkRxom18SwgNdjCGdDEPaDXKfhq3UppID3m+CqPSB6x7rzEmt2J7iOIobFsPN2TeK3FVp8EaLyqww3kk3OkurgVznMDV0wMxIgR4Zb0BkZLD+jCOvOxDeMga5lXyyvstQNtPnS+oPTcGLldXFr/uPSMpwpbkj6YjrqvKjGHPNnouN+pM69a9e0GmYODC1QQVAD3/jNUrB1zcdqAsVM2YYzS/KTHRqvPdXa0CtfgSExhl4wCx3Lfpqsd74RNuOSf4Fa0Oyc7MQgjgbqJV90ET/xwsQksbQqeeEjhkAMGjatstdPKxiJMYVFMv8rvm5r/D0oK4//c8kxZ7J033jKxUVcQvuMGSBZ3r/JXlL/s02yVWnQvnNiQ==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(376014)(36860700016)(61400799027)(4143699003)(6133799003)(18002099003)(16102099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261009223027099003)(261021121427099003)(261026140227099003)(261022075727099003)(261026121527099003)(261022105027099003)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ZksEJ1tbG81LKlFxYmPfei0zhaGO6b45mSS7WqZ5qEmC8v0ts9lIEqefAIi6qRvy00Xty7k6rhS+4NGceNWi6crcgti2NQj1xG72oEsYB4fGf0lHoJDJs5uO3sOJ2RTXP6RVR+h0ZZfwQevx2R2/Agvn1JV11shw8WnJ9jTT9IiPlUqosoQw1wXyUqsNGDs57eLa/OXQgkKEMu9UgZK91NeoBHLhcO7WsUclXIIaLUU7JwGI9OQnRUODEFztRNsqj4NiU11YCfB8XWBQYu5TFV+OSa4ggAZK3Jkuv638pVWDJlmbBuRQ+LKs+glfKXQNrMSLgh09v02QcVJJLXrLStlRgrS0QcfBSN/2XOD2Ev3rfQ8Q69EdeQVu4kLLgBBvlzQTWQxQuyaLcdaS5ZeoerLOd3LhVKboYnpKkjVWwM3Q8oklKHY9CEr0CPK3LPg/
X-Exchange-RoutingPolicyChecked:
	KJSaD4Wgxb4+ojeZvY0w5hdC6I4drdaV9xdjljFXHpdCZuuJ+ojErST9NggWJ8dlzXAmExLoqnH/hkoXpIVIGufOXFmexLQ0QyJjqNALIfkZn0nxKVrhLw+mfy/nJF1GDFdz9sZbS2mxSRSnefBpCrLuTrE089YrKZjEcW5mhSWU3KVdTfqRjlKB+4Cn+UvwF4+s3SXvNZ//o7LFDSvRfMWiFKL7tXjOCH76IGNzcSnr9NXY0F+MEclnKJvWf7WCjwB/o2Ky65xR87FZw+6/0Ed96+zRUqNtWWy4okNPRKG7+uhE+DssaCP4vQ3J/wuY2FC7c8ORnnxMS6VplAy0uw==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:58:30.4355
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4dafc92c-80ea-4596-6087-08df508d1c6b
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-CY4PEPF000392DA.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR19MB9426
X-Proofpoint-GUID: ksby81Z94ia4WiVKS_2ojcSCIhc_X4Zi
X-Proofpoint-ORIG-GUID: ksby81Z94ia4WiVKS_2ojcSCIhc_X4Zi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MyBTYWx0ZWRfX2lC9WOqtZLld
 rmJZKLANyhh6vv+59Zh9XpaRIQwG1O0xWCbEmzgGUFjhB+NgyHvxWkqlCf81dle3MjLryLyxUEg
 CKAkjJgH8jrKKA/ZWCz/1M8CtagwpX4=
X-Authority-Analysis: v=2.4 cv=L7+I0OT8 c=1 sm=1 tr=0 ts=6b104032 cx=c_pps
 a=1BOVGqFqTWJq7wXoTNd6ow==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22
 a=pGLkceISAAAA:8 a=w1d2syhTAAAA:8 a=RyXCC4UbGTDTw7ZXTfsA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MyBTYWx0ZWRfXxYN6rFjMGlpR
 U28yc3MMppcBlFZy3tdgPeWmXd8Ei69Bdvsd/bbdbioO+pJGItanXiFirCjLKmgfQ6xJxT5atqk
 r7Tht2lpazuy8pv30lPpyk4jBoNKAbEY1MA0s01+iaCGJ53q8zZQeyA0lN3yDuBo8+fIIWEfZnw
 n0Y5CoZD2Z4ESfKOv1xp44qyskDpJtJnZUpntvp+9feriya+mU1WiHhsAOYoUrZb+VJOl0lySpq
 hn7sEI05WvNC2qrJCfMFCwNfJH5og1CI9CIdFDM3NEN1ONUcfBh08hP1TrfuF/2lOIn0lxS8NRw
 NcLNbgyRQQ577ZxPXJaE3zx4QVYHoic7Zko0tmwjYc4aq/myBdFhNhWmarVbZAvusQQpyNaBH4f
 G4/U6jmmsvwau17QSdLTWbyN06pZuFMcXmMf33z4972ffI4h980f8uc8JZERb6EeO/fCsuScohY
 wQWzQCVZMu4cEty8xSQ==
X-Proofpoint-Spam-Reason: safe

On Mon, Nov 30, 2026 at 09:58:35PM -0800, Dmitry Torokhov wrote:
> arizona_ldo1_common_init() acquires a reference to the child ldo1
> Device Tree node via arizona_ldo1_of_get_pdata() and stores it in the
> regulator configuration, releasing it after devm_regulator_register(). If
> gpiod_get_optional() fails (for example, with -EPROBE_DEFER), the
> function returns early without dropping that reference.
> 
> Call of_node_put() on the regulator configuration node before returning
> when acquiring the enable GPIO fails.
> 
> Fixes: e1739e86f0cb ("regulator: arizona-ldo1: Look up a descriptor and pass to the core")
> Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
> ---

Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>

Thanks,
Charles
