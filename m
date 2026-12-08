Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=66.159.254.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796749774;
	b=i84P1I7I+bj0/VfsAo048zvsD4dBLJ4GZyqYzaXBJD9+a1Rxb7ky2PXZSAFHtBXPuIEr
	 Ipqpml5VjCOeLXjfgCRdUtyD2lp4g4QG1GeNd1CHPbbLREH8YyOaFU2JfZz16KZdVUoFc
	 NHt3dXzpk9yRCTiSUVokucEwAfZ4EF6j+olCIRc3OmgAONwXgWCxf4tQXsMoQK7PDhS6D
	 GANuT0cFo83gipoL+wZoa2af+6XpOUUDFnYYBFzSDsWJehStKTX7SalnoatN2fJLMh8Mr
	 kz5+AYWsAMxpVlRJx/X58ds6ChRCxD4cS+VoSypqYu7nTwFAnC780LDrJV1svWibtAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749774;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Reason;
	bh=GfJybwLDiCBr01UP6mCEKfrvF0MORq6SzgIjUq+r0Sg=;
	b=sZ9SAqbahbR8fYcmJ3feJtP4qT9lkd14o9NE+fmn+g3tHZGLzjJm2RW3TwaM3snF+9qH
	 e5Sjl+Hdp7FCm8kGqMmV+LEbYfTixFcwiyjwWiUjR7Op6lNIOmtOVoDVlm7bFoj7N8ySj
	 p6RWpVfBCr8zAYcJ8wtVmGlSMKbOSjtHa1a/YdybfFlCT+EuB7FhvfBb61kj/nZKjD7gQ
	 sZ+nVTv+tED2hAxpmTfVaUf/SpyeuRUIsCbISoyWjZz+Bft90HTSWdW5BnzA6TMQQdd52
	 SBNPFXZAOscHwviVm1c8FG0MqKMKZc6LH4J4ZvuWq8Af1x57J700LcKvfOevW5iGq6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mbzuai.ac.ae;
	spf=pass smtp.mailfrom=mbzuai.ac.ae;
	dkim=pass header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=sel1 header.b=VqAGoN7U;
	dkim=pass header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=selector1 header.b=JoZPVEdM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=66.159.254.51
Received: from mx18-00a35602.pphosted.com (mx18-00a35602.pphosted.com [66.159.254.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C118B606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:09:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C118B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mbzuai.ac.ae
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mbzuai.ac.ae
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=sel1 header.b=VqAGoN7U;
	dkim=pass (1024-bit key, unprotected) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=selector1 header.b=JoZPVEdM
Received: from pps.filterd (m0510868.ppops.net [127.0.0.1])
	by mx18-00a35602.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CALb61283357;
	Tue, 8 Dec 2026 21:09:04 +0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mbzuai.ac.ae; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=sel1; bh=GfJyb
	wLDiCBr01UP6mCEKfrvF0MORq6SzgIjUq+r0Sg=; b=VqAGoN7U44b0cpHuzfvcb
	COcz1BIvEg4y762xxyL2dgmTSM0yp+kl4YmK0pdgUKdJb0KLhcJHxww7UoNqU7nq
	jcl+f/me8zeDj+Lss8pxgzezq1Jt4tSZqtfy5bJj1eVyaYLhWTGkC4Ve9GcFm5Ct
	aZhcgqz3bCrb7nxzG+3w0+RCBrJLWfqvQgWvJTiq6+2HFE7PrbQ7hmeiIDkFISLH
	p8srEmA/w11PfZMWCF8RomrE9aNkBDQ+9vbdFNW0wrx1uar390RdjrrNIOyTSlhI
	GG82nalGD2qc/be0B9V932PFML6FdMU5/UILDdMEzkX9/xsnLJz3rfIkBRhe9iMD
	Q==
Received: from au1p273cu002.outbound.protection.outlook.com (mail-uaecentralazon11020134.outbound.protection.outlook.com [52.101.159.134])
	by mx18-00a35602.pphosted.com (PPS) with ESMTPS id 4jcsb6j3jb-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 21:09:03 +0400 (ZP4)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nrcrF1eXrG+CfYPy3CoxhXWuy8BT+P5Q344wxdOQNIkjQr0AjMaOVtb6n9cqIA1wS6gky+ez4oVnLV8J9x8GPCyK2wwvH6Dw2erFG87GorP2eC368dZQeSRGSk3FJMWO3Q4FS0yXbECJSUD4UxmYSL9/ksklAaMZcAijoOHZndg36NtDiX9sdBdaJEqnqHRXczCZ1mNbthD6EaxwmORo+2ujmmZlggP8ehkWhzDbzCV7vMCfoKk4UBn/bn/MacGKG3xgn/2xRVlQKgee161J4x5RNj3etRLE6V2xqcghRIKZonxsqQGK8HSbOfvVwR+cAmn3tQ9xXDXFMCuNSHTIQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GfJybwLDiCBr01UP6mCEKfrvF0MORq6SzgIjUq+r0Sg=;
 b=Iv9H7VXI4M3N09xdQKObgA6jhLHKpv+s82F+kjzn1RscFn+5sGTReGx0BouuzpbCRuGcgxBdwb3j3fm1UpJo3ko2jzy5eJxrFSKGSMhuB806A0lP9oR2N0U3mu/XCyC6VCzgs6XsYOFZR7/N2H2ZyDxeEhjYfMA8BZlAWq0G7VqELBehunGLPDYfU9/0yLCcJS7XBBN82F5/8k42PQrTDSqGJF7UcuQ7kz+9HdpL5FTI1OQyUz7bAe3U8IX5OkucH3TsKim6PelgsF+kCaV9ZXijy0PfDNm4vQ0nzocg92lr5IayCQMUvYrj3+5IpFuq2UDHS4oGgypuA8J6hH0r2A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mbzuai.ac.ae; dmarc=pass action=none header.from=mbzuai.ac.ae;
 dkim=pass header.d=mbzuai.ac.ae; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mbzuai.ac.ae;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GfJybwLDiCBr01UP6mCEKfrvF0MORq6SzgIjUq+r0Sg=;
 b=JoZPVEdMSPzNKCVBP/rMX7DXawSmBUep7JdQreiJahWOZtyZ0mT/c4DR2OzPx6BssIResEpoehGOGKFa9kTOIfa2g7p1pRNevBJm7fCoDVJu143cJantlzNXL7kVVYd/ZBptQf5OGHDLqW+Uq1pgM6RMFndMQn54L4Lc/Mex4bk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mbzuai.ac.ae;
Received: from DX6P273MB2314.AREP273.PROD.OUTLOOK.COM (2603:1086:300:c1::5) by
 DX5P273MB2251.AREP273.PROD.OUTLOOK.COM (2603:1086:300:b7::13) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.9; Tue, 8 Dec 2026 17:09:00 +0000
Received: from DX6P273MB2314.AREP273.PROD.OUTLOOK.COM
 ([fe80::fe49:7015:de37:9815]) by DX6P273MB2314.AREP273.PROD.OUTLOOK.COM
 ([fe80::fe49:7015:de37:9815%7]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 17:09:00 +0000
From: Cody Wu <cody.wu@mbzuai.ac.ae>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Gao Xiang <xiang@kernel.org>,
        linux-erofs@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] lib/zlib_inflate: sync inflate_fast() with zlib's faster loops
Date: Tue,  8 Dec 2026 09:08:04 -0800
Message-ID: <20261208170804.1276-1-cody.wu@mbzuai.ac.ae>
X-Mailer: git-send-email 2.52.0.windows.1
In-Reply-To: <2026120841-chaste-camper-a446@gregkh>
References: <2026120841-chaste-camper-a446@gregkh>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SN7PR04CA0059.namprd04.prod.outlook.com
 (2603:10b6:806:120::34) To DX6P273MB2314.AREP273.PROD.OUTLOOK.COM
 (2603:1086:300:c1::5)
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
X-MS-TrafficTypeDiagnostic: DX6P273MB2314:EE_|DX5P273MB2251:EE_
X-MS-Office365-Filtering-Correlation-Id: 92884491-fd1c-4d68-85b8-08df554df38f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|786006|1800799024|376014|52116014|23010399003|38350700014|10067099003|261026121527099003|261022105027099003|261028144727099003|261022115727099003|261022075727099003|261026140227099003|56012099006|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	I4dYoPCCofTq0A2UIyh9W3mJO4k9+fA9NlRkMeEWexUlJ+52zRVjeW21BQWIjHJVS5xAxFDWwb8xI/2Dkegp4oBXz9Ovf5IKchxKJ7uhdkS9U8xvWEc8GezgDvU14FCBJPEMzHw2Hmols8m0EXOsmzutpxNCtjHSBv2QDF7fK8DnqxA21mvLktK3QQ1kUzzjr9hQPgUuUvXguj6ml7VYCMeRUJMHTklqICyge/O7lYSgvGgJd1I+ZFbKrxi9h0rfQS8h1PJth011YYoCD0RX9oYJ3ET46ENKt+AOIum55rcXLhCFXhvpbg0JXHhUEZOQ0cDFT6++fx/vJ/42gR23169rIcAua9nay6anTLAwaEeHJmKZd5yzyJA7QWba8N2fY/DpnU9A1q/rTwaRkrtmRWhbHDs2WVw91BuxIZ8o21YnAAYgiMkQKpUWqNCbGq29rQOJdeSCVxNatkoMVy1SUDNcr++ShSJ6nvaOGz2VIcPRj7i3Il8qSimK4WfTsoCHd4JR7ZEa8GtvVFf7mJI97DzsZZQBsY+IaCstEoJp5G6DD6fP7Edcjn84nCzi6nA4E5Pp1KvMcv8//Bw3/nmhQJ5jYr5VRE4phjuJ0AJaaShnBJ3KgGHEEuesUvHHMRKu423paXoTUwbxCKuaDlQYH+F0WlaNGAOITbTDD40IdS7YwN2wURUb1Wmq8rlXUBfDeSsQ5zmsAepxk7dvTYOAcw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DX6P273MB2314.AREP273.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(786006)(1800799024)(376014)(52116014)(23010399003)(38350700014)(10067099003)(261026121527099003)(261022105027099003)(261028144727099003)(261022115727099003)(261022075727099003)(261026140227099003)(56012099006)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?gPIAX1HZP4/IJ2tBIxOTFnys2io7FxL34Ibe5n5C9PcdCwDrHcJ+LvkMNrA9?=
 =?us-ascii?Q?7cC4YmWqFlRMUh8EEwagCFLvvPjQ+WXNiK3n0k3BToCYUNc4zdLGPNSrxOPP?=
 =?us-ascii?Q?H8LR98annc6qU/BSFvNR83BpdHfuPQM5g+qCQ0DmN3S9MQ1QJtLyFdBuDsHY?=
 =?us-ascii?Q?2MH2pYgBauhzV305iZ1C9zjKoCJauDi29YZD6qAO5+CipcCZKkCqL7jxz5c4?=
 =?us-ascii?Q?m+6xiudBGWKZ7rMsty9NiL8v0fDodz1TneotL4DPYhBgqkJz7y1D1gEnmvDd?=
 =?us-ascii?Q?JIB6BGOU2tAvUPPzbGR8D+urVUUaROVi+clIZLk5dsT5Z/vlCPvVlHUP0kEQ?=
 =?us-ascii?Q?v4iBd7VnzLWxa/pJV9u3OMXBpqJqRuIQOYFqhy9y6KhXg4Z2P+MadYsgRoV7?=
 =?us-ascii?Q?ekOydaaXQvTxGyNX+6n7N9vhrq/6i0u/NSKCyADWdm2o/EFWgjDmV5I8sEZk?=
 =?us-ascii?Q?HgODxCP1jAj56cc/sJDPFY84G+hMQBWKZmNBMrTCNaWZBM9S9MLDOCr9vhdG?=
 =?us-ascii?Q?PQt0LSvoEvZ4qASw+5gJLNDUyv2BjbayzuHJLmQmQVxC1c2J7jZJuCw66Az2?=
 =?us-ascii?Q?I95j/o7RGDKHcZ3wcks7m0ktBKpx+fJ6GQxcbMPffmRS9DA5ZJOpJEVDXp2f?=
 =?us-ascii?Q?AoTInbxeCbckp+6sUAQDOZ6d4dAhlRFuQp9Y6a5oGtuGYNaW/8uTtqGzzsGQ?=
 =?us-ascii?Q?jybBaZmRMrzEU1ZvKcGtFRHKgz+LYZBuKJn1BsY8eu08ZQvoEkqyPsk6KCeK?=
 =?us-ascii?Q?EIslLB8/d6WsfEuGF9NOcA2HOc+NH8Zfv452h5Jm4My4OfAzQ3JDu9pFe1dp?=
 =?us-ascii?Q?WRrCPPg1YI5+u5YHdSXBZHHFpZMwTJvn5075B+rLsIAtTY9cceDef57+p6rE?=
 =?us-ascii?Q?9InI80BDQCJXWb8gcuJ3wpQxD5xtcTr5nL3u3rM+ZqWSb49RvztAnz/km/ot?=
 =?us-ascii?Q?//AWacT9+IpVDEIH3ENlzI+uHehb0kpC/dRl87nR4JLbEXoOzJ2wkQyQgQxJ?=
 =?us-ascii?Q?8HkBPCx+R5wPsDfQrBHg1HQq4u5KbecWUrKEmZzS8CZgUWLbzhG4t7I3YHSs?=
 =?us-ascii?Q?v6J7JqZF2R6l/G4mt/8UL7j3TSGWPcKTUvfhqeGCAQ7qrGpopHvb4OMMZ0NG?=
 =?us-ascii?Q?693UuMneuM4bek9StUZFH9fideKQRgKLtV1JhGBMbPTVCR8prR1VcRRHoipX?=
 =?us-ascii?Q?RH1nvy67quILzcucgTdCy/u6BMpzYlNj++o5kIg1tzy4D+OR8AXPoi4xhL2C?=
 =?us-ascii?Q?iZo6zBL8viK42IC37Q14rckLznOfdAtpnjkYeBDEFWdcIeo85XJWakmdD9/8?=
 =?us-ascii?Q?IHGdZahAPpWkXcnVuWpZLBJdMAKK0WDfb1XmSWalM0rAde2PuSk+tdtMFomv?=
 =?us-ascii?Q?k8lDtMf0+GyQD/+GWS/lFievCSoSpJ5A0sungMlsyBCJbBz3DBcEtcNzk4M5?=
 =?us-ascii?Q?Ly+Y5GJ5X/X6qmr5xKYf0qz9NRHtTGZ4g5eabz+JRxaNZS5fGkjiYYzwoUt0?=
 =?us-ascii?Q?KxxxM/uCAgxVT8fbjj+44IQJvbsQoP3UkO7F7XinPopIzDExxEhP0RNRCMO3?=
 =?us-ascii?Q?HsW6+R3jr+atPV5KPxIcW065rZgs2OHpTHPDxbKUTUU5MIhs7N/WHXmcNJC/?=
 =?us-ascii?Q?QhLwjoUCawA+3XTViLfygBqYyOZeVBsyq7zaivIhFkttStaA2tXbRWsxMNPC?=
 =?us-ascii?Q?jw1gp5qbftkVzXBDJeVXgcrtaPuyPRm01IqbQ+O2MH1FdZYJDVonirJUHC6P?=
 =?us-ascii?Q?5EPMYssR8A=3D=3D?=
X-Exchange-RoutingPolicyChecked:
	AnYpYf8lB+2t9xRij6jthIg+Ev/j8/9DDYRDiNf2sylPXGffDDdHYMn3EQ8PcRO2gQ4WJkcwbQGrSUc53rE26Q98UmJUv1kInhHaakpleLxYdgUywnRg9btUgGhWAL2umWBvlZD3hEGy78JHoAGlIseCOtkxaUN3V8Ex+QT9o1403wQeupN8Ll5A23n1epDhjYzF2I4lEJhqaY6hcnkmyN+Rodv505ITjyPb76J1Oa+dpqep+sJKvCrxP90Zh/ZJBQHOjbvdSwC63d64ZDdy9yyvbUSq5LozVGwI4mS6k5FxQxrPgvaw9WGtkGty1ij7LLvNY/rw455sssI3N8CsqA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	Yf3Th4WNP8/GeZj2tlokAJdYgEiVggtudOK5Y5USlyhZHCZ7R1bER6zk2nHGLg0SvLBdiAWhgLOEgLqz6Ll3dkbZRDVOEgtILCqrJOn6Dv08coCWxQBRC9RaNvm8AShDpxWNkvVHRSw4MvAr1s1S5tX1DCenvt+leEJO3GDEg1tOfpTo1z9FWJoRx0SqjCB7fKdQRXGTNOTaxB30eOc/R5H5+P8hZVOZcASvk/vdJigrnFb76yUIl0RwPaJGhTc8kgY67WrUVB40qpz6KJJ5toE5mmFY1OVvVbrpG5YSuHDbnuHnMohvCsG5bvjJwlMIAqNifZSHFUnwXuRabEIXv2hiWqFbO5ikln+hAQkW7ZI7HI2hJyPJK9OpTRMGodeTFr4i0yvwIKgbuQUWR+uU3Z6ymzpNY7xM761dmgFQiaME2ObXif/UFWEHvtcuhpObDykE6IK+VYXw1ANwlpbfHCutdl/akyEYZBGR0xVPCwr0m7DqVbYWVd84tPKr8YAj+ncDrnriWiHRj/ya1rvLXnzEj+1w/9xSQ0J53/JoxUOBom6nkjp6C2r9Istz/sf/S/O6BsS8tYm+yaw45Adxtb6wHqi29+vVObO3k+mvdIVpBUOp4JPwtci6ZYN6TZbf
X-OriginatorOrg: mbzuai.ac.ae
X-MS-Exchange-CrossTenant-Network-Message-Id: 92884491-fd1c-4d68-85b8-08df554df38f
X-MS-Exchange-CrossTenant-AuthSource: DX6P273MB2314.AREP273.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:09:00.0926
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: c93272d3-1b07-4b3d-a3b6-19b34a973915
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TGmy/oxhOoX/cvUWvl6ejz0wTv24driA1/h4uTUwkwPL4hJbn2L2tm5yWl6xpYwuJ3XDn7xTmS1dMbS/AfAZTA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DX5P273MB2251
X-Authority-Analysis: v=2.4 cv=D8HSufRj c=1 sm=1 tr=0 ts=6b1839af cx=c_pps
 a=LePrbDrbvz8vouhQNfZFaw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10 a=aQvQCa7QHqIA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=QdMwLR48cosC4d8wL4pC:22 a=G-a_EjH2cWVWi2pVNK97:22
 a=UI70JrWruv_aNzgH1sEA:9 a=ZXulRonScM0A:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MSBTYWx0ZWRfXyzxNoS5B3/TH
 woepsRXV3BKMVz1QHj76dYNmVJR9Pzqwhk2ED0jly8l5hRMuZAS+ilsdC2un4Bbhic74KpAotQ/
 OLGExvPw8vP3nbn3JFFYj4uhRJirE/3KsWjIrmDcur1pb+swb3f0WKepU4xy/sjYg24cfoqYDXz
 oQYX7Sgy+ePMc0ozP+P14+deqEyMskfz06dOtX9PngiWZQHc3d+9xH0wxGFDya6OvPkJqaMnJnx
 weyntu2/Kqz5J6aKTIv35T4VPZ05ZHpVaxUkP8EG2nuyoHmiVoEW3BxmNEGTdlFMmsigqRwSED9
 N/AA7ruaA0VhyOVASFB9uwYcEn/ZCqubIdLqiWXZxwSuyCRFRnlTY2HVejNHIpPd2BQh0tLtuke
 2LQ0RLb3PX0CftqEh58UhTfeKKNEaWXkXFWia95Y+yEf1sQGiKxfbPx0hgC6XUJNfmNhs4vEb0N
 Z34E5dduepAlo7oEl5w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MSBTYWx0ZWRfXwGdY2ssEamiK
 +Hf3ODmGpbXtRRdYCIFPKaunk4f5bKYH8czNPJks9yj+g1m0CG4n9YYzGthC+OTFwdCT21mdhuU
 4QP3WT/rgT0XcSrd5R+uqJcbQLHTJA4=
X-Proofpoint-ORIG-GUID: rD9wPUJEgZltPPWIYCv9F83r8cuTYmt8
X-Proofpoint-GUID: rD9wPUJEgZltPPWIYCv9F83r8cuTYmt8
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11990
 signatures=596817
X-Proofpoint-Spam-Reason: orgsafe

On Mon, Dec 07, 2026 at 07:52:24PM -0500, Greg Kroah-Hartman wrote:
> For "speedups", let's hold off until we can get all of these changes
> merged please, as there are lots of other fixes that need to get in
> first before we worry about speed.  So after we catch up to the released
> versions, we can then worry about the zlib development patches to show
> up in newer releases, ok?
>
> So can you hold off for now?

Sure, I'll hold off.  Andrew, please disregard this series; I'll send it
again once Greg's sync has caught up and these changes are in a zlib
release.

If it helps, I can run the tests I used here on your inflate patches as
you post them: the kernel code built in user space under ASan and UBSan
and compared with upstream zlib on random and damaged streams, plus
32-bit and big-endian builds under qemu.

Cody
