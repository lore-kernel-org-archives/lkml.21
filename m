Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.156.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797501936;
	b=k1H3r/6bmhShSlRaLDSHNTaCdMNixtrqqUj/RnkXT6EKX8GfH4coOsEkSkcS0DgSzdFO
	 xKxjjGwxMHVSaKKoETUR/r/EUKcgRM2fr0v81YlL0qSjKfoeULu50DbXKHAe7+bKBgjbb
	 TajRI1E/Brfi3YwwRkd/z1TwhESVzX90wvFeBkP9hlzFmQoDh11vPx+L8pCFMVKIij6eP
	 IidV1/cMC5abxr/s+3Bqixa7f/Cc+3XQws+EtFGeUFsry6SKYe/wp13hxX4LaojkvNS3t
	 Q4KUTF6fb9QBkQLDmEgnKaCG3hY6Zau3A7Fqv7Q/K05Gf5F2MxoAp8SUI/WhXAmxZFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501936;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:Received:DKIM-Signature:Received:Received:
	 X-SNPS-Relay:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=g3iYHc/cGw68Rf8EXw4n0VrOiJgfRXkvmY9aIAH0ek8=;
	b=2VPGzgXAJjIxxAWKikiryXYy36iaTd+nCphThn2u5fdgIfY1XmOuPuDUK+y9ghs8nhZ0
	 zVCkJPw9xH7RxKSKNiqnPtYwiBEojHUNnDeDpBYhGT3G3o5Y2/ZAlQsQmvQBzNNBhLrby
	 lBR9VsVDwZLG2dH3IDA33jfJZaLtfWHR0bZhdkE9BZ6Hopa18OILb6JfaQYH+X2hX7ngN
	 mkmhEtI0HoNTj2AAV8tesbv94wYPiAR84jPlV90gwXWU7DC3nrAf8UvjgFucIBdYwccKz
	 fpjCSGkjb6mWcSwOSYHy04itzQK8vHlgv5cl6I4H04DZv9JTrvuSZlnYvu2yzhHnukw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=OtFS8Bba;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=O3tmiUsZ;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=qlm1iQL4;
	arc=fail smtp.remote-ip=148.163.156.19
Received: from mx0a-00230701.pphosted.com (mx0a-00230701.pphosted.com [148.163.156.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1BA5606A32E
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:05:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1BA5606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=OtFS8Bba;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=O3tmiUsZ;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=qlm1iQL4
Received: from pps.filterd (m0297266.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7dNgl198726;
	Thu, 17 Dec 2026 02:04:56 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfptdkimsnps;
	 bh=g3iYHc/cGw68Rf8EXw4n0VrOiJgfRXkvmY9aIAH0ek8=; b=OtFS8Bba2D+k
	k/5nfhgRytpvWKGJ8YNxR11PN7V38Cur/5pcI5JJR/eMH25/ld/QRVDwOwLUg864
	B+aOLxks+GoPIvjcasUvkVoiR9kDp9mJu28Cq5O6vxepqoVzcEDAEVcAFS8kVXMT
	IiEV4SCH2Z1XJ23Wcs61CrI0HTkmecE8ivL1RGy1RlOdc8dA1Psz8+1cU/OPAxFr
	VtTQXvluBtjSK1eLp0N2ScRGqQWo8sNxNtcGWgVrB/Kz9QHYFT7BZabdIFHKpug7
	/NjC/uMxiORqG+GMfFTssNbwlaxQOr18IaLFfLit9MbVXQlwuUOjiYHDf6/dyUfU
	qCU/Ct9/Ew==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.73.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jkynjmur1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 02:04:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1797501895; bh=g3iYHc/cGw68Rf8EXw4n0VrOiJgfRXkvmY9aIAH0ek8=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=O3tmiUsZHyKxxotJctFJ5tZGZPAXXHI7x/VKibDXO3WLzg3CpkaYMoaTFnRWno1tu
	 gVuEn7tGiNHRReffhva1ZwaOU8tRin8MFwMhJr44tnj1gzPPsxhc8XJCqZ6DETFnLd
	 kRx/A4NF2Raf0ScVfrMjaHnISgpskV+Frhn7Lgd7QqmyPR1Zbsu7CyGbxeiH+qdm77
	 ZDd8z1autWvN7uaEtwIgUNEwhwQzkdcWQpur25XzBGnnJL0Tk1wfOFPTcQUqv9wTyp
	 wbsT1nKfTs1eSsIaTH4l4J+fRnlrBqwGPEjq/+/iXWtbjc3BE+Pm2UuD67JV4OwHpa
	 WRLpyguKME8VA==
Received: from mailhost.synopsys.com (us03-mailhost2.synopsys.com [10.4.17.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 9126A4045D;
	Thu, 17 Dec 2026 10:04:54 +0000 (UTC)
Received: from o365relay-in.synopsys.com (us03-o365relay1.synopsys.com [10.4.161.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id 1C38AA0077;
	Thu, 17 Dec 2026 10:04:54 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=qlm1iQL4;
	dkim-atps=neutral
Received: from DS2PR08CU001.outbound.protection.outlook.com (mail-ds2pr08cu00101.outbound.protection.outlook.com [40.93.13.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id 0DABC40117;
	Thu, 17 Dec 2026 10:04:53 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KO7tfc2KlhrdWC43OFsROZ3FZUFB9uXX6nXacWJPE6JpIJ4euolrfM6mZ9k77rBBbbEaCrlw9XZqZmxARDxC02N3KjAnUq2iJU2X9oQ3M9tD9Bho7tE6rWDO4h3bSeHDEcIUrIrjf2ohGQcaPohV/oWs2KNruFB4JZeuiyt9CAwVm004lnlTd7JhOVX/KD9SryN0ky1XyR1niZYVAnPyfMSdkIFgzbJVKfTaaTPdGZL7w+f+bE4qSspUp233S4m8+5rIVPHCWuvox3sZOY/kYnGiMYuFds86/wUAZ3AUccROrFhgX8typNiwwk2SOXDoMPKBUyiC5EGXDOwUSQqATA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=g3iYHc/cGw68Rf8EXw4n0VrOiJgfRXkvmY9aIAH0ek8=;
 b=NFcTZYKHiod5wKfVllM1ictjNC/DuQSBPJymdQnHfEk7n1egL8ZK83AtTKUeN65HDuegs2/DWDZL/AGv6ec9msLBxjAApIng1gFIiDGbT0nNwjyQWqjkWAKVLIs86g3FC8KTyhyv1PdPXW58r/5aDNNZn/4wglLS0v4l9ov/CLye5mG4HlpqFSaktL8D2Y7UU/+JMcKm4gGKuKQia5E36MD2Psx3sKpdGvI1BTy6+dgDdE0SNhSgoZBce+qkUYnG5o09P+3MHhiqUtcKR1sUXcJzgiFHwIPZZXk9Oq6DZv9ydN9LIjgi1/Izs9IWUn3g/99yhfX21wcE5RYeFssDPQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=g3iYHc/cGw68Rf8EXw4n0VrOiJgfRXkvmY9aIAH0ek8=;
 b=qlm1iQL48YaAtNo3PCp9EWK3JmK9gR0iF9RLBx9yb7qnXb/CY//60CekBFO6OU+61p9Ad1Tm0RYtsEy4jc8cgTf6KWt35Gf931CGdYMwvOHnjGF/2oCynJ50jElp4UUeN/ksjcfoKUBYyUTah+YDcVqu/r2t1zq3M2LaWDzAviI=
Received: from DM6PR12MB4074.namprd12.prod.outlook.com (2603:10b6:5:218::11)
 by PH7PR12MB6393.namprd12.prod.outlook.com (2603:10b6:510:1ff::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Thu, 17 Dec
 2026 10:04:47 +0000
Received: from DM6PR12MB4074.namprd12.prod.outlook.com
 ([fe80::78e1:d71c:6c9e:382c]) by DM6PR12MB4074.namprd12.prod.outlook.com
 ([fe80::78e1:d71c:6c9e:382c%5]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 10:04:47 +0000
X-SNPS-Relay: synopsys.com
From: Dineshkumar Parameswaran <Dineshkumar.Parameswaran@synopsys.com>
To: Frank Li <Frank.li@oss.nxp.com>
CC: "alexandre.belloni@bootlin.com" <alexandre.belloni@bootlin.com>,
        Frank Li <frank.li@nxp.com>,
        "linux-i3c@lists.infradead.org" <linux-i3c@lists.infradead.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        Jose Abreu <Jose.Abreu@synopsys.com>,
        Nelson Costa <Nelson.Costa@synopsys.com>
Subject: RE: [PATCH v4] i3c: master: dw-i3c-master: Add HDR-DDR support to
 Designware Controller.
Thread-Topic: [PATCH v4] i3c: master: dw-i3c-master: Add HDR-DDR support to
 Designware Controller.
Thread-Index: AQHdfW2ONPlDr4UNRkWe8FmNfEoMZLdS/HxAgAIN0YCADBUPMA==
Date: Thu, 17 Dec 2026 10:04:47 +0000
Message-ID:
 <DM6PR12MB4074FD7354D09B76454E1852BD5D2@DM6PR12MB4074.namprd12.prod.outlook.com>
References: <20261126061502.4771-1-parame@synopsys.com>
 <DM6PR12MB4074EF42DA3C0755AC47E594BD562@DM6PR12MB4074.namprd12.prod.outlook.com>
 <axmPhxRT4jpOkvC5@lizhi-Precision-Tower-5810>
In-Reply-To: <axmPhxRT4jpOkvC5@lizhi-Precision-Tower-5810>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM6PR12MB4074:EE_|PH7PR12MB6393:EE_
x-ms-office365-filtering-correlation-id: 5f364ee0-e3c0-44aa-cd1f-08df5c252e96
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|4143699003|56012099006|11063799006|38070700021|22082099003|18002099003|261026121527099003|10067099003;
x-microsoft-antispam-message-info:
 a/zFScoPXDOHrguyGU4ketxmyD8YaMI1/Fv+v1mPyIXnUFWMi73/j1gJK8wJdqmy43Fmw6VOKk/qA2D3htVHLj6CdJbSixBFknv5yMaxvVSUhH2FDMmKa2xxGq8F1QOKQoAhqC11AQbEpiJDVobarHeBvCS+5TejMI7vjrZriHRZmoFrJtwY/Lk0/QLf5iQDloDQTx0T/tF0WGDfZR30AZYAUmY56FAg8Hic6FVkY17L3vgF6LwqXxn52cOOY9tT+q9RgRBCV5oTMnx5xMy+jOA2/EkAscGVTs4DeAwkcVw9AqnVpRjULqJswkMXSwsAknsCyag8p8mAzv9pMmuf/FyUE/j6zzrc9KnRNBRmHeexWe2olJxafz5kxmqotUxikldUauqm9tFziQO09Ae+GwVK7KJXSumNsCIXAE7KG/7nVQt/H8AVLsEaX3vZjS62jw1qSTe9ti4xNMAmoC9Ac/tni9W8L4BnagUOOcYb7Os/X5vXLhsEj3sFD+8vibff0k8qGsocOdBjkLp76iokrsBLX84Hfqk9OadLDozFCMkVzdGjFKB6x+3QziXZKxtJWfODEcufZ+PTBGl3iqvjgewsyf+nt4+TtOqFiqBpdmu770bkavfJDDOC8blQHdgf8q1mpL6KZ3JDoXr4525pmTYzLktnxl1JOdJ/HzzwhDuaEB1aOCO9xLw8t5E9OuRvrPjuJSDSak5HSastUgeCQo8wQF2qfJI+TEHIreVM5Os=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM6PR12MB4074.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(4143699003)(56012099006)(11063799006)(38070700021)(22082099003)(18002099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?bmW/fX7RXZCJKqoZlb+VHGiFvrykGg2KqEOxG8kYdkaiarPZ3G3ZqPQQhKZy?=
 =?us-ascii?Q?IyId15wy4cq2Pl+vfACrZrpMhlnpZhyJkKP2bXxk0dKuZq3SwFYehdxoIVnY?=
 =?us-ascii?Q?lKbfPmp73dfp8w/yCv0rM1sy27AIS9AngVMYzgMbfuw+rJ1GxafUiYijrdb6?=
 =?us-ascii?Q?L30tfBAKQRyZa9TjzZGo/J2YgVN8zm7Qt/yNVsGW7jHMyHbnsZ99NKr9e4y3?=
 =?us-ascii?Q?6f9XP2a6nfg2EVgkKFTH/MXjMRPs7piKaVAapBo45DoeN6FjsKAs68Ctmue2?=
 =?us-ascii?Q?51MY9kqQo9QpiKECiSMP1swpP4V1ofOmyjyjZCpNVgoQkSU2WefvFfTMJlDT?=
 =?us-ascii?Q?WX+NTR5c93knx4H0qFgb5wsZ3uxUTTS+3+cXFHQMxoAPYXQRNW77sbv1nGwZ?=
 =?us-ascii?Q?XlyOxji/efQFgsFAkxsjaLs00RXIc4NxDqzXghOg0WeEkb8TtW7DX8bClVlY?=
 =?us-ascii?Q?F8YrpMmQHLGGvgFx1x+fz93ske+v9KYXnBpJVnFJwcNt9+BRlAXoHJLTVnPQ?=
 =?us-ascii?Q?hAEPQwY2MJsVIHLCFA20zeGFum7s9C0iG7COWbbRDXKi1oaE0h4W0ovIkD1v?=
 =?us-ascii?Q?Lqov5P9Y34B6NXp6sEuqAw/S8opcknS5+n2D0sSFDknC5RNqOLFo9QbwhvXb?=
 =?us-ascii?Q?WQeMSoE5qfON2s01bNhYp6HAKNTxKyzJo/Af1xy3OSW7Xm47/8ySc7DK85eD?=
 =?us-ascii?Q?JKgHuaGlbUzwAvhjRXkxTi2ukBBib8bhBJEp9B2ilCg7Wz2oCdScZVP/DfzM?=
 =?us-ascii?Q?7oGvCMN/X1MCUsNx8qnSmkMCAH+cDPwBITcVnv3j2ulQmlHzteucDP4tVDAg?=
 =?us-ascii?Q?GrdtBFFyOrdBIcxzpmj8WjyKEeed/wdxCesypu+kF/20YHr5H5D6f+GKCHmS?=
 =?us-ascii?Q?FBACNiSbgviLtrN0398Qabqr+TtaN8J8PANjJcYXzQyF8EkyhDdesxt81GmV?=
 =?us-ascii?Q?rueItDvWEiY1QdR11l/CpnNwQxUZhIKiLhI3bcHzuwcrbL/EzIKub6sP4vG5?=
 =?us-ascii?Q?0z7GGDZ1mVOoUwl9YJZrz2KhPxERMuvKmR+NrWTXSuQN4ZzHctOxT3J3uXco?=
 =?us-ascii?Q?8O8CUBDD9wItHP/naX7JQpgxswix7aKyzuYzXDdtOd03znfFztbJmYjGUlnI?=
 =?us-ascii?Q?+KktlibVPtqexa3ntmahuzRwTEz3lHZmf3IU6frtFhFtvC2v0eDD+SI2Wq7t?=
 =?us-ascii?Q?trZN93cw2ZdtwFi5SOsImtCertXLzymSstvTtikPalALllqLra8X5mHq0HnL?=
 =?us-ascii?Q?5iHPT4wd+/VDK0/K9CJw2PgfpqUQ/9WeLkX8oaOfjfxmcNuQATl1PdD+BkuH?=
 =?us-ascii?Q?2BvacUvWZWJXpAr1rf5qUisuJECCPH3Q7mA1ru/CSFACitzt/QWtWJYOg1P0?=
 =?us-ascii?Q?p/EgLSZS1bICF2QbYcmLRhplY74jhI+HqnWnchM9/yBCB39JEBBrJwZKvxjL?=
 =?us-ascii?Q?lVpgDiF99Cf/+XcpNsj7AgTE+r6WcjjCLblVE4+KxZyM36oXUy+7gzA8NFQ/?=
 =?us-ascii?Q?sJX77ZQrhYS1vloEl/v2Q/97zHOcir+oHdRb+4/TYCBW44HuOpXXDwBPwfAd?=
 =?us-ascii?Q?3TeUyngzmQc3u+OHQkimT8S5MVCCFWN3OOVUwd4ejEZjpjtr6FWQU+F2t+jf?=
 =?us-ascii?Q?eM/j3ttdUqucQE6zFcxDvjNqcJxbAc6Ke2oA+/l5RYSuA4LStP9rOeux/XdI?=
 =?us-ascii?Q?6IS/YgdcXAqzhf3JWvQtaCfy1UiWJmaCoopealagQfsS94Bh?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	Cx1Zcb5k8wNuDtVqWS8LSZ054KC/IVzdL54hbXHlplRLeQn1+Wq6nCrntsq9qGL6KUB2Ksbee+5/i4rgho+AIBFSGZHBlvoHqvPzuv6OVFIcqLZfBxs6PRI6txjl63VH98gljDMbCgM1NVwmpCmJqrQGjzcOa3oSJUW+LJxuHF8g9CAnQ0d01CEnv2QnYUmfT59qieau0qANf74kYgnAMWVbBUL6vP1GMucmDZjgAyNEuK/Ag+ESbVc4B57MGLqpR7fZAwNRGVG/BcGl2zxOacuhNJvMIQYFMsDptGgj6p4PwJojaMK/1jWY4u0jeosLLHKo4jMmARZMVYY1+o7m1g==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	UQkmZScmNNmgBYykUukJJ5OkjNeO5TgThhcR+U+u0WQEbTaA8KINIIE+IZ8HS7L80yLRXmQW8aO4n2RWcwOioytoXUo9HjnFqiqiFr28jG4tqIlDxNctg2vrJFUYTk0wAUxLCuxwN4MDOuzmPaMDnN3tSfLEQ9culzLlfqRG+P1KlxHgoSy+8LtyJHJnsDAFTjiFhH5Oq02pZ5CP036Wq7eVXndNp9Vw5sdfOUxa/oePH/hFkSKiMeQgNLKLJIRouWty7OVTGkpEQMGMgvFBQwcyj2yN/7frZoDoOH/p3gMuCrJgorUyIqG5InY+ppzTWsZjzwVMhdPGcFxdQ5jlL0XC56rRjLMZKdLha6NycBd8QsSyAyckILGu8Vi+6tB53AXZ3moPJ/bV6pNlpgdtIus59Q7AAOeT2JHxLD7KbPgGquElrQ6sMZ3J44adQgYWH5m8yrOYgM9sFCvrUGO6gDaQ2hf7cbUkXHANGKU8HnO2gdl1x+d8zq8wnoFYl+EuLTai0tAbI4xABsK+472w6+EhMLi4I8g/+Mjep3YXzTV+ltbDgLd7xk0hnO4cAJU/zwSawD42QyJ6/ndsEI2DhYinAXsw3dmautcmgolvFIPqNNEqV4ZFi9ATvgNludByCTOgbzoh8mrWDW12CFio+w==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM6PR12MB4074.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5f364ee0-e3c0-44aa-cd1f-08df5c252e96
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 10:04:47.4477
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: h/m0tSNoERiC/PSG5Ox3XjlplkKLEwJ+7dFtTZXR5wqRMoay3TdC/ykeUzM+C/k6PywFcOe25AFeClBdlTQ4xQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6393
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX+a1rdawQhZuD
 gjEAtAHqv6Rje7R3GctKkFxePTURgY4ocE7lvSIYFFx9ofVCDqdsWhcSs5kolsi1HgTv8u6xG9W
 uYZ9pUVjWfYI7MBNsnm6tgcIMiHXZS8=
X-Authority-Analysis: v=2.4 cv=LMfz05W9 c=1 sm=1 tr=0 ts=6b23b3c7 cx=c_pps
 a=8EbXvwLXkpGsT4ql/pYRAw==:117 a=8EbXvwLXkpGsT4ql/pYRAw==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=Wo6YDfOMAEstGd-0DxeT:22
 a=eK4X18IAsnGm37J4ddoA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: rzxduGibms8y2Gkf3UBoxPhu0ytyGvBV
X-Proofpoint-ORIG-GUID: rzxduGibms8y2Gkf3UBoxPhu0ytyGvBV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX8lqu8r5Ecd+e
 Lee7ScIQjIM13/ZwmFDPbo6VILXJG9PK8cncQIMJzcjS6HQfSM+ONVCPv9sn6xyGz1YzNqGLEo6
 J4HpOe/BILXnLawGXHVXOcY3xQQLpNf6rmbg5ByxFaKFR0HkXx0Zi7t9JLysPq7C0p1/2PO35G8
 Gegmfi8x5be9fWj9t3M6zulV7FPsIaKJTBbf0bcxI/bRdbXcebYmcycX+uYh+TLeXmG4xZqNFa7
 Tsa3eot995QRd189/3prWyFuj6/rJOt6GqMMMk63MH2z6+VPB/3NclLNca/Hw9sPGzC4NpGmaSy
 KRB6m9SlMWnF7vS3WtAefLNAXAX6kDtOlMLjUVEgwLB2ULJlnyL0cGF9rpBaOKBTfjcW3oluIXl
 C6dnvCn3ICCU1TrGMYiun5lqeNW8xXeL20+eYStfiFtho4ZiS8WCdd61C8L8DkyE530E1CJ2OIv
 Y62r20ynv3UQcDIu8ng==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 impostorscore=0 bulkscore=0
 priorityscore=1501 suspectscore=0 phishscore=0 spamscore=0 lowpriorityscore=0
 clxscore=1015 adultscore=0 malwarescore=0 classifier=typeunknown authscore=0
 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612170040

On Tue, Dec 08, 2026 at 10:07:31AM +0000, Dineshkumar Parameswaran wrote:
>> Hi Frank Li,
>>
>> Do you expect any other changes on this patch ?.

>You can post new version according to my feedback. I may/(may not) find ne=
w problem at new version.

>Frank

Hi Frank Li,

Thanks for your response. I created new thread with [PATCH v4] instead of r=
eplying to old thread. I don't see
Anything missed out from your comments. If you find out anything, Please le=
t me know.

Thanks,
Dineshkumar.
