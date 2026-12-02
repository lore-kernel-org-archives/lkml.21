Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796231949;
	b=Z3bWlhNJji5QAF2oBaC1BzaxXKxzZNa+hduDz0czpZcPWnVcYvctOqRUvSUZDBMHA7u2
	 Ag+3gtnrMAPWWbigoPhShllfACzKzCBkjbga0pjuWnsudcP3wEKdxhZV+FLMPo/XVpjAR
	 sxenRpNlL1DiUfeSPo806Lp5/tFkfh/ZNMNW2L3KJbAlKjTigd/9Uil3KYzEB6v0LAJ1d
	 fb7TqrsSIwSDvVpxw+9NyGcFYGu0F/6rHkCya1k+pDULbv9Pzs8VtTSwltfDzNUlgN1Ja
	 tZehF2yMQzWxNnCme/oyz/H8cKRPX+nbs0Lqy4VhohSjySgN5paSuxRmMqg+n339vog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231949;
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
	bh=T4l+0TZNbvFcjngmr8Z8kFf/JUS/A9WziA19lLEGfkY=;
	b=HkJJkneRXFZqqn92ln3mfWOmBROs30lbGA/jcEoUK1KEvu+hhuv6D1FqKK/hdh4m0XKj
	 BlL/DeHDbt+ObtyeVjebQ0MIpVC/C5/Uv370Qvwe3x4hzKr3569LpX5swm51MQAOJTQsv
	 Ge4scgtNnaQwOY/8sA4tyu3QqWcZOw2o0vl6SOsxUtXamxoqJnv70Wfskuz+JwiSLYbJH
	 WfRX1LGuzF1LLE0hmoEBTOVae0pFasuGvfnEa4MuwVvG7xXyUFVxAvrMJJjw3AByf0g+2
	 IsaiRtahw0dNn1GNuvlCWok4awzhmTmqXwvt/Ir7R9QJIgn3SdHRSdsELCQ6R13z4iQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=DAMaX+FS;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=HjIM7apd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
Received: from mx0b-001ae601.pphosted.com (mx0a-001ae601.pphosted.com [67.231.149.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4479B606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 17:19:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4479B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=DAMaX+FS;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=HjIM7apd
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2GoA1g1753394;
	Wed, 2 Dec 2026 11:19:03 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=T4l+0TZNbvFcjngmr8
	Z8kFf/JUS/A9WziA19lLEGfkY=; b=DAMaX+FSM82zQY6zit5iCL7Xqx0MbrVCgD
	IoAz44rdUmK1+GsWZi/GkWTLbZDnbRqjzjv/EfmNDfzTCZb6m2Ka844KPf9j+lKJ
	e9IOOkBBJU/iFOgk1lYTivKFAh++IVIEdG810Qje0/F44Dg3umo0MES3Svs8Se2G
	axAnCjWX3vSZPSgnk8SFWEDgFtBb3NMCLZCpPhZKoIyew+ZjT01hj/7AQhHEkaSt
	JwhiwvU98Z3gWFGQa0pNcWBsSX+z5RzYrLnrQ5EnoOUVmz4jL6OeS8XSJ7OdvDlQ
	gedd/tqJI+/+uu302aoajq0eBIH79HHIz5hyFKL98CM2Be+UDSPQ==
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11020143.outbound.protection.outlook.com [52.101.201.143])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4ja81vh80e-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 11:18:55 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tHGHHnItQHs3WBOHJrxhdsH82VvLFw27xIh4BbguTXJ5/P/2VTkeM8ZF066VniVx8r0Lctu3FQYNYD8GKSw8D+t9Jwj3jyR0schDHXnghyRrB3B709hWRzCOJpgGGt0GfXARoS6P+ctJHpNEDPPABOOep2q87bRaFOzjCzim724wJha+9WdWtkM9sIakrC1SCPum9JDftpY+LfaqzACl6WCgcw1gKHAbhiSxPFXuCLkEqX/k050NDkAyEkmJ3LlJBktIyeGuGnzwrzrK7RwedkItGs9u0bNV6Vo8yr9uegoQcaqcRq9mD/QM6P3H3mjXZ4jwuwVUUWbDQ1UgPkVMfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=T4l+0TZNbvFcjngmr8Z8kFf/JUS/A9WziA19lLEGfkY=;
 b=hCM5oeKVq0vWDJAzpv6idh3RMCKBip911vpq1yOJzya4OkYHu+4pgH6cp3yRzh6IUwv/Rm7LpxQIGcdAzMlzVMxxdsmHwi1jQOWW8FgeQIQdCTHjUl0/RcBw5wAFwmyIPmH1TL/lNpCLcj7hsEI3TBh5M4BZ/8p9N/BVPIc1e/bvZvKr8fL2hAmlUS59DdDyxnOgdr14hbGzipPev9oFEf3DIEfIlXgwfh4HT2QcDnvHTSPPUw83PrVOwD1G6xopyvJUwpRDSPROQxXn1qTR/Oz7lhCeNJdE0/CNBUQ6OmErDMjai3hp+QzDtjmcERJ4CGrlzqx/kD4U7UyaCvpI6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=T4l+0TZNbvFcjngmr8Z8kFf/JUS/A9WziA19lLEGfkY=;
 b=HjIM7apdGy7DYdo4L75z3mnNf5g39mGNHvL+MZmd0WYMnBSREbYkqgatN4GqFGbfy2nFEQiFkbNK7TZb5o9So/BxHa6Pz7xle7H+6gYuvqaKlu93HnWglZ4j8Os5Y9RfVeNCtZ9mAx5gzC1tWQMi1oKEta41XQ369B1hUhhPfzE=
Received: from DS7P221CA0036.NAMP221.PROD.OUTLOOK.COM (2603:10b6:8:25e::8) by
 DM4PR19MB7972.namprd19.prod.outlook.com (2603:10b6:8:186::18) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Wed, 2 Dec 2026 17:18:16 +0000
Received: from DM3PEPF000265C6.namprd03.prod.outlook.com
 (2603:10b6:8:25e:cafe::17) by DS7P221CA0036.outlook.office365.com
 (2603:10b6:8:25e::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 17:18:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 DM3PEPF000265C6.mail.protection.outlook.com (10.167.23.187) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Wed, 2 Dec 2026 17:18:14 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id EB452406540;
	Wed,  2 Dec 2026 17:18:12 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id DBF82822552;
	Wed,  2 Dec 2026 17:18:12 +0000 (UTC)
Date: Wed, 2 Dec 2026 17:18:11 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        patches@opensource.cirrus.com, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 5/5] regulator: arizona-ldo1: clean up coding style
Message-ID: <axBS08hYoE0RaH+c@opensource.cirrus.com>
References: <20261130-arizona-regulator-v1-0-727bc83b897c@gmail.com>
 <20261130-arizona-regulator-v1-5-727bc83b897c@gmail.com>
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
In-Reply-To: <20261130-arizona-regulator-v1-5-727bc83b897c@gmail.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265C6:EE_|DM4PR19MB7972:EE_
X-MS-Office365-Filtering-Correlation-Id: c17d0915-9573-4b2f-a433-08df50983fac
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|61400799027|36860700016|23010399003|82310400026|56012099006|10067099003|261022105027099003|261026140227099003|261028144727099003|11063799006|22082099003|16102099003|18002099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	BVJqPmre6Zoou8DdRKM8VoCn6IgRVqtB+YLcgEA84AO49OhapHV8DfGkHJMVCsRSxaPdxaxuJE92h6ieqbudMubZElf5xLiJqVHc93OYDOhdXqIXkt/doRaPw+rS8eZ5dtPhLi5IyLymEIdP7b5ZOMtiXK37l+YTZbyyI6lYh7FdQguHWVPA4wI1vLgWCqQROMm7zz/RrygC1YcHv5XDM060ie4SWLCJZjTGzJqVEP/SkDasHP5HX1otolMefABjLPXYd3tjlfGfWl0Ah7crrviPudfEZWHYRuRzL2tGdDDggFAzeDm+SGr6PcGN6QzsD3j8mekT3omhDzeMKW4kHTGOG2FUe5U+xCtCYEeF+JJd96TawRyHrUC5ZLZRDyTMgRociEbcj7nKwnLhrjEGeoR8OV1X6ctQAuqkTMFIqczUX3Lg9l433eJfd6jcwQnC8bZnkTjORqh2clog2JBJuYBk5llIOZd4QQDp1n2PUdwugfwywFfZkqpUVUbEJH4EZyCDplgkCXudsh2+6ApfePr/DmIWBS9+l+Oli6RZ2adIvhkEt7yY4ZKmglInnN3RrlKaTsVFX6PPO0Qw1S4iPpooT98OcH21dysB9aoWNdpTA/NmLC/hU4AC7ILQ7CzUIc7tBUKHjztunvq9s78kyFuw+7px07+NbYUsRh/JDhOLTdvPFbWG13FE9zHIqnr4HxrnvQdvZnSGnVjFzKQIQg==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(61400799027)(36860700016)(23010399003)(82310400026)(56012099006)(10067099003)(261022105027099003)(261026140227099003)(261028144727099003)(11063799006)(22082099003)(16102099003)(18002099003)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	DZ6ZBjGrzwpAdz6H+q8CWmA215NX+ZUSkJOXPG6/+8qJO0XKgb7r47Hd7mBEjHYaH9UHpv9IiZLHgmNgabclWdv7/3c/p8FPWT8rTMmUe21dVMLLt0lgwyHnUSKpcfTuzMVV+wngyEGNihmS57Z03zfuQ7uemRMMoUC4Jtw/Jnlo+uMLmGhdf85QTguBpLBmAbWEd5uL/c2lZjopINVFSSBrRs+nThDJetcWBpA/0ma5Xhba+xfmAYdEAk6C8VPndLG93kNZGyuW3N32SP9+O+RcI61tzZnHZny/tPXW2hrX4cYRG7Awaz0p4L47+fcKKbzbJaenZgiKv+3lb+W7/wMeRQu8aBpeHP/IKPdPitsyF8oxoKho94bfL+TA3gCm23p64TMl1uMGk1DfNbRnRWgftqe9FBKs5q49pe+bO/KuH2FxUskC84dVx1i8Kr5i
X-Exchange-RoutingPolicyChecked:
	PrMNFbHmmwQQdDsEbdoiS1M2Q5LDuZzWUJoMIQjocl5ZgDe5xXe5ZBG4GiDmPvAnMPH/z0OtW/zxv4GkD8aPbHj+tmiFy72q79unyC8oZd0+vhiurL7MQFMjPHO7IYfxovVpBqQQy5uz6WSVmndYKzUqLTWRx6TAsuJ2wQzPKbIzlLuwGlIyCbwx3ZGM8cKKoMQWKNNffYLO+UN44Lx3+Loq2M7+K5nmqH4HGVzjvWL0H/ZqNqsJ+zWlF1/B1b8S9Ud6hSUclVVf2GiKz8qqsXL0t0P5sEXAqPiM+ri9Em6K6qzrSh3R0FVTvlRILq2pM22G6ViN83727JhnT1d12w==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 17:18:14.0641
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c17d0915-9573-4b2f-a433-08df50983fac
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-DM3PEPF000265C6.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR19MB7972
X-Proofpoint-GUID: IGYqqEIEEYuGMdI40dYNo-BR5w2YK981
X-Proofpoint-ORIG-GUID: IGYqqEIEEYuGMdI40dYNo-BR5w2YK981
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2OCBTYWx0ZWRfX6RwNG04zbjqa
 6L88QC7wPwMiJQthL3kPPAjmcuteiSYYEqwWyvQH9aF1mPmnrjkx+cAI+qP0mDONTbDQNMQ5U+v
 GWU1hrL0iMOhLkTJaC62x+CllpCmj7M=
X-Authority-Analysis: v=2.4 cv=L7+I0OT8 c=1 sm=1 tr=0 ts=6b105305 cx=c_pps
 a=BHs4Y4KwHPdQvdroJDo5uQ==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22
 a=pGLkceISAAAA:8 a=w1d2syhTAAAA:8 a=TuUsF5iQnoiVHBSQUq4A:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2OCBTYWx0ZWRfX5yhX4z+6PUmZ
 RKYe1+/3b5+OVj59/FdCWiYUDfN8bIwshkwMMqBf7d7HFR9jgCQFAs4A7YdIaWjpNdT+ia8IJKq
 HjzpX3FaVm2gRzRB+7nVVKWnnNfN9gcLcv/u/MbID6NGtZn2z/HLgpsJeSkzpwtT5JVZ6icPNNw
 YsbgVYNSj9V4BuJDBtt/UlTvaCiidEe8SmXPnbOn/+Efu7tN2qTJe/8EcMYYOTciLOC4NlpLI/t
 6IZP3rkN9niIHkiNBuQNMf6sY0enV0gTVuvDYTiGcQwZj2VqFmRGY4jHr6rhZWszO1skTh4nWBH
 QXFX4MaIQFh42GlHvDb1GobrJd5RAC0DY5lbzHqE7hcxecEtujfbi6CmQLnTWM6NGd5V/v0V6lK
 kUsAlwtf48Y/hfYaX4QiUsO4VwbFi48N85ixi8qDw8M/c6mmGVHe1301olwtRF6NcyI3v/PQlCr
 sYvHx3FST5LczbBTAtQ==
X-Proofpoint-Spam-Reason: safe

On Mon, Nov 30, 2026 at 09:58:39PM -0800, Dmitry Torokhov wrote:
> Use standard unsigned int instead of bare unsigned, align continuation
> arguments with opening parentheses, and unwrap a short error log call.
> 
> Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
> ---

Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>

Thanks,
Charles
