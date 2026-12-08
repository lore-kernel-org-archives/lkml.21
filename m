Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.156.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796724483;
	b=UYxrS9LAV+AT+HxldVK2mmjNzg3p24k4TT0Tczc+M1gXYhA3E6uhYF8zLhi2Sxpkz+nR
	 sqmyIzhsI33z9L0ZJ1vPNkXMEr6M2+onioilrM1z5usLrLaSK7+Ek+nUWIK3twBkWLx4t
	 cUAHxj3KmCE6lmoWeom7TqOqNxQqUUBu36KJB2P7Z6KZn4rRsjIIwqelPjk0+uIli7LTN
	 C4A+j03nIMFPVLB9I18SZYopO/TjYpVzCnDHBA8NK+P59NIcCHfSgGffxNovBdxRhyuPw
	 RRATWXB6JSkawGprE2ZvqJ6AlnHecd7eXqcw9VO2Pz2fEdkJePB78jb5G+xkjv2qobQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724483;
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hj2ToCNC3EkhcoKMSOuf7ucqEF2QKUXPN0bFb8QZnWc=;
	b=gmwAiqe+n2X3qro9G1RxNNjkksvE8jPFP6KpOlBJNMASqaCmjIcBz/BYDPllVavrOmYG
	 w9IHO8idvpWmI5k8+I8uw4+InGC5pI0ZlcaQAB+zWpxb8rgtLBzSnbmmhPxPKXE25A1Fz
	 YZZBqDUJD/vTqsQDeOZ5B6F6ZSS259j0SDLaJuzY6rgbyStQNvRugZQ0DFQK+OkH1zqHB
	 dPrivCvu65lPXxh1WwnFNJ5r8a9UwBf4eoj/FdOoMjzsq88YiL7NpJAcuVSmOJ4BWjFBp
	 758sde6i1j0IIR84YacL+H97erQnDpp+U1p7yPaUwMsQCaV8iHxEHRSXrYG3kTZEgTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=pQ45Asnt;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=SJuskyPQ;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=uF3Qg7qP;
	arc=fail smtp.remote-ip=148.163.156.19
Received: from mx0a-00230701.pphosted.com (mx0a-00230701.pphosted.com [148.163.156.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68774606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 10:08:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68774606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=pQ45Asnt;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=SJuskyPQ;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=uF3Qg7qP
Received: from pps.filterd (m0098571.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88iZGS3745412;
	Tue, 8 Dec 2026 02:07:41 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfptdkimsnps;
	 bh=hj2ToCNC3EkhcoKMSOuf7ucqEF2QKUXPN0bFb8QZnWc=; b=pQ45AsntjN/r
	ExyPqp1lxmRH2FwAvnLFLTD2HyWdR+V95AhBGr29Cf8DldTY25xJ6zDWRzdT4DpX
	2+gAfKclrx/dINASiSELJnlO6Rb3QaiRCFrQgFcpRebkylcsI6xtrkdtZ01NG0zH
	U8gX/f+jcfV6aRO2y+s5XLhUd7bX0n/rtzjGoCpUYx8ZgAlhcTCNchfwFkuCxbm4
	QWPV5k0diMErUkkrOzc5iAkhr6fQKVTTECiGAR5eE0qwAGD4ERXuhEc71+FHZTX4
	Gvm05wxN4qVYnjAf73Mu6dN8qQb9P+cMSbKy+99T3HUAlnDzE3/ARM2oEne8Rrf0
	saOlnyOpvw==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.87.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4je195d0uk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 02:07:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1796724461; bh=sC4xnfqDBJbJzk4yYnrb7NI4opTzc6j/LKM2X7S5usw=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=SJuskyPQ+uqDatUrzoXq6oSjJ5ZEL62Aqhm7UBs4HGEJDqL+SpROGx40AxgzSmFLN
	 8i3krs6E7K9ORDydZyDlcv3XEZ/+LBtXq+5g1gc9zGpdzFCrKuDLR1qn091RZJdygd
	 eJ49fglwv0tNkzA4YqUnpsn6MLhQPMhea09sgKsq7J+rDLyKIXck9KmyJfTSOT6pAW
	 PDVRnxVs2mK38ehpxwCEEukhh0QyTukPlQXcqVyDMTcL7TaJ9Gyy2g+KzAeVi6quiV
	 vTU9oMB9HitwzQQFADD4UoAwEyEyF0Z1T/kXaTprBxFh7mbIKpzXVc71B5VhlSusbB
	 Upn9Q0x2REfIQ==
Received: from mailhost.synopsys.com (sv2-mailhost2.synopsys.com [10.205.2.134])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 70EAE401A0;
	Tue,  8 Dec 2026 10:07:40 +0000 (UTC)
Received: from o365relay-in.synopsys.com (us03-o365relay1.synopsys.com [10.4.161.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id EF6DEA07AA;
	Tue,  8 Dec 2026 10:07:39 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=uF3Qg7qP;
	dkim-atps=neutral
Received: from CH4PR07CU001.outbound.protection.outlook.com (mail-ch4pr07cu00102.outbound.protection.outlook.com [40.93.20.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id 60B2940183;
	Tue,  8 Dec 2026 10:07:38 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nGyZOVWqcF9g9eQgf5b+CcWgyIw20K1IB7L1Jyxe8kjPejofwF1Su1DTiYhjcGhzRAqUckdwB0/6MUdYtYdfDpUN3EF6RZePaj25bUWPBIIbmvxxyp2iv9MQORnMUS8j9rxKGzJJTcm0QACWaPHkT+Xx3HtyTo6/uMcUrM2/l6KJcX8lEBeHxy2LAoFy4D3IWvZv7PGCxVbrnMUT2GNelLKHQ3XXi9HjV4qaCGvmrrY6lrJVse9o6qRwsl3vkIb7WR8K1oBJKhdG7Vh4fybj0QGf7Rsuo15m5dEqKTo7LdoERClzPrXvkqDEy7Z54k5i0gxL7n/1pXvuwclcCy/vIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hj2ToCNC3EkhcoKMSOuf7ucqEF2QKUXPN0bFb8QZnWc=;
 b=bj5CYTojCqokz6b6EBAiBqhqRF3CyGi0Az+FKlVGG0zpr6WyYOTCN7lhFQRO0pOx7Fv4ZI+poCGSnoIzExY9Bgh+DtDwvyGtX8SUFArSvTz/WZ8FmD6XYAUgpi3kg2GvFdeYVM7GRsGERh0c31PmTp/xjRUx9qLC/CDm937/pwfUUpDhowgbKniDxWCxxusitpM23dJX3WZFwhZdc/tGZw2faa+/u8amyvcGipCX/FNwyXWqQIUA0wNiIuNj6q7kMJy1f2b4fgLkE2WEzg5fq7FuPRywjLK2uaXKDMYhNxkUgVEgrW0+OOVDngFCS/HpBplKZpj9ZQTDylQsd0Ea1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hj2ToCNC3EkhcoKMSOuf7ucqEF2QKUXPN0bFb8QZnWc=;
 b=uF3Qg7qPVdk+0MzLLsZuItyiMOuh8H/UnhdoYpJUCGh6RFnRkx9sWdMxXe71acfx0SB5CaXElW0OLNRAjpdUFOQju39GTHa3iUmrtezsihWMYUtYLyAQfO0foPHIQFG1eEjTR+GdKQk0/mqZ1fXCn+LZdd9Z1vzVfWwAlAQlZys=
Received: from DM6PR12MB4074.namprd12.prod.outlook.com (2603:10b6:5:218::11)
 by DSVPR12MB077799.namprd12.prod.outlook.com (2603:10b6:8:4fd::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 10:07:32 +0000
Received: from DM6PR12MB4074.namprd12.prod.outlook.com
 ([fe80::78e1:d71c:6c9e:382c]) by DM6PR12MB4074.namprd12.prod.outlook.com
 ([fe80::78e1:d71c:6c9e:382c%3]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 10:07:31 +0000
X-SNPS-Relay: synopsys.com
From: Dineshkumar Parameswaran <Dineshkumar.Parameswaran@synopsys.com>
To: "alexandre.belloni@bootlin.com" <alexandre.belloni@bootlin.com>,
        Frank Li
	<frank.li@nxp.com>
CC: "linux-i3c@lists.infradead.org" <linux-i3c@lists.infradead.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        Jose Abreu <Jose.Abreu@synopsys.com>,
        Nelson Costa <Nelson.Costa@synopsys.com>
Subject: RE: [PATCH v4] i3c: master: dw-i3c-master: Add HDR-DDR support to
 Designware Controller.
Thread-Topic: [PATCH v4] i3c: master: dw-i3c-master: Add HDR-DDR support to
 Designware Controller.
Thread-Index: AQHdfW2ONPlDr4UNRkWe8FmNfEoMZLdS/HxA
Date: Tue, 8 Dec 2026 10:07:31 +0000
Message-ID:
 <DM6PR12MB4074EF42DA3C0755AC47E594BD562@DM6PR12MB4074.namprd12.prod.outlook.com>
References: <20261126061502.4771-1-parame@synopsys.com>
In-Reply-To: <20261126061502.4771-1-parame@synopsys.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM6PR12MB4074:EE_|DSVPR12MB077799:EE_
x-ms-office365-filtering-correlation-id: 425dfa8d-16ad-44f0-48ef-08df55131282
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|11063799006|261009223327099003|261009221227099003|261009221727099003|261009220027099003|261009223027099003|3023799007|22082099003|18002099003|56012099006|261021123027099003|261102123227099003|261026121527099003|261021121427099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 q9Z1d3TE+kWJuOkoL/ZzDHecO8jOuMbIHssLkH3JxR8dNl0ysmsd7u2lxu1vXp7o0c2fDIByjgaIRsCG67mZJZOPiWq5UW3txgEXoIbac5C1H7xC9fPMe3wjz54KchpIIoLnSQiJA6FGp2VlQtvvxx4dNpm3biwEDU7z7GcKdOFwODKjt8S8dXYSrOLSlKIpqisndy7vgCHNse2nTNIX1cfa8DmSYB0jhRlhcGXWJVMc4eQF7lB4EvS/svxKNfHk58pgQ0w2XKEm3bICh15VKoDAjljoL5ZTuzbY3n4LLjahi49fXXsAqgC9sCSX1aBmDEE+8sUfCcc23xnfsjD+0RAf8Wja4T/1i7FjzdiRKplAT+3ilKViLXvUqmbSfpOsWnl94vMazVGZKSLf2G/PxQgf6ROzjgMhl76S9LsjTIc7tVMd+Wc5oj5y6GmMY5M1d5/Thm5g9uK9DMyXnopsS4Gf6A+kjdfo8J+v8xTuHUFIIFHzPwXm8I9M5zxyZYzmYSZpImqqmxk/+0sg9K8IDGbhiwwS7zqpq5JKYVea8HLTX/8Tk4jnbnd5mqYAyvIWYJUmBi33N+DqBFiu+kO0vwKBHfrAVXeBy00eUzIIrHSChnGIPKrgadvT1qDVsivoGLQPWTbNzIwQiOmvERQciu9aGLHwvBRM1B8V4CVfqIo731fxUXbWeRWV2A4YtZfSGOAJZJM9l4H/2Qi9hvQeay9kRSK8jviNVYhvqg/zNzU=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM6PR12MB4074.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(261009223327099003)(261009221227099003)(261009221727099003)(261009220027099003)(261009223027099003)(3023799007)(22082099003)(18002099003)(56012099006)(261021123027099003)(261102123227099003)(261026121527099003)(261021121427099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?5fLbKcfOYV/SVyHHCkOYJedvc9KpndD+jgpgZOV8cT64baqJmobSScrl/enx?=
 =?us-ascii?Q?m9B42wptEnQ96bPc1sFnVs+uDDyHQlOCkS2vZahi6gnXQL655YPjtxMXW1Mw?=
 =?us-ascii?Q?cpttlDPiCpMd7i68dO9t3rqckAhmp7JbRTxbfTlvyr8vvW3g3UtpiHs87KwL?=
 =?us-ascii?Q?TjkK3QN0exoCoL5OpwTeIEkYg5RfjrPQZb6Jlj1sqtCBq9Wj/Xd+rBD3F6HO?=
 =?us-ascii?Q?v6Hav595URoTNi6hxnzssWdtvy8uh8lbC/ev6yPwdL0+JeYahDWp1Amw3lNq?=
 =?us-ascii?Q?BmTcYW8etqTDUJdpfkOODTx5VuyOYsUnsDEDjVX2JJVPPr5AAvph8WVkoMEM?=
 =?us-ascii?Q?JioBgmIG+JRN4CM8/xcUvPyRJycKBajUMPiiWDS2wNvN64xWajL0dQMuXeVQ?=
 =?us-ascii?Q?P3HgNKhj4Pk7n+JQHoyyDYs9EmBnbmgX8DQMlErWm28B+xW6jO0eImXZGGAD?=
 =?us-ascii?Q?5Dcuk2rUcgGl8rK8HC+CQ7WCkdoVkJ3PuzEIMq5uxc+/N2zU8K/+hmjMgCiX?=
 =?us-ascii?Q?6fZaouXvH7Ff/GFFh5yzqEgLvHwwT/sQQ4f8gB5+fOASqI+xzg9gMvonbuAv?=
 =?us-ascii?Q?Wqkdk/QR4jdnTL07/OhfaYTYQJotTA5GZh1nRY7uwp0qHljal0MNZQbhgOfk?=
 =?us-ascii?Q?Q74/yUYgPa8/MIj/TOzEpen7ePHV//w8jjBO1J/f7Q1M3A8rrYwlnNxTXo6F?=
 =?us-ascii?Q?Sw7SvvhD85XuigyYnXSm8GBMOFd3sYLTK3/o4rN6jboKaEvEOrTTqJFZ2i7F?=
 =?us-ascii?Q?G2PVLxfWQ29gLmq1R3OjJlM9rqcmhrsnQYKXKYtyOt+JI83padBMva6TPDXv?=
 =?us-ascii?Q?egsQH+0Jw3XWxD9x79DbjYrKQfAtn86scaNPCc13U12Eh1C6DRcPIxIEKv00?=
 =?us-ascii?Q?nHOiT105Fgy4XMiVTqHwlZXUdbHpR8S2gExgtJHLyCuyJTHRKDHWkCG0rx25?=
 =?us-ascii?Q?ZavNpH8ywkzHHVoGtxzP0tqEEHtaHkej5uqEFcBkjsUDloPRFd6GIm7zezWE?=
 =?us-ascii?Q?wHlIqB9A11oOVtWDUNiRcmZi7vOoFXeSC5OSQ7iRXVqZWfFOGtO/NGj/GcSe?=
 =?us-ascii?Q?AFSrjkzWUODkfzEYTSDpominbMvof9DCIK9tnp6olF+i6I/gSP/n+6C+k8VP?=
 =?us-ascii?Q?8ZKcl0fbG/SPBHoGQPRU9gsm+726EbXByLE7mGD5jpKHH2yHDp9B44CUmiAR?=
 =?us-ascii?Q?CfsjWYht7hmkwjKSw273A6v+IfrYQrcM1Zx1ZgVL+lWHxdT9eWZ4Ziq9Ldz2?=
 =?us-ascii?Q?5KyBTqIpCl0MNs0yRSZ7qb60BhNZ3yB29zpM8vWjH9/3wDIFCM9fbL3I0O7x?=
 =?us-ascii?Q?6S4rnsih+zlnaHHi7QoTfssfb9KTzQPKwNaqHN/cJpOuBdtizZT7//bAI0n4?=
 =?us-ascii?Q?C6wTYOchhrwFIlrujcDw7L/8VsHEe+K66MGHJpOOuTyOhznaotsoLPnoXAVP?=
 =?us-ascii?Q?yxTDfZakhuQlhrGd0A6zgUwN5KVEaTHVFVfY9I3NSaubKcJLKim0Qc6ZX51d?=
 =?us-ascii?Q?WO2RpLKtJFzZ67Aak0qNJJ6nktlNzK1PowcXXY9B3pagr2uCGpCqx50lYgfs?=
 =?us-ascii?Q?hJbbuWXFZu0OcsLMreS3B5nN1sUVBJdHMAM1RvRL95iIq6QGGgy/wXj7Hmhn?=
 =?us-ascii?Q?coaM209twSEhoO6cA7FiPl/NbDGZrRabdOidYbZ7wVKzBpY3D02Lreeaicy7?=
 =?us-ascii?Q?HEL1XFesRHpzVSPka/8IjcioJhKVMS663jzrOZqVdIDM2JXV?=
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
	SsM0EmDnJcrLUFY7xV3nMaMW2h1lc/fq5yaQAE9KjgmMPwjlTmD1Pl95Jf8nMStn8uqgwaE4DJUKpRtQ/CpWFSxe58ZVcoTA1ZlspPu/L+dUG+NknBoKmj+urHAOBRDPZWsOkSSJDIq+ByPKztAHTW0P0i3QiQB6tu97iwk2sFztoSW80nKqikQrKmSxsLf8+dDyUf46heo7+QN9G4VcwMzhbSp6s6jcXDUhXl5whZSyqTjadGlRJyQfszKZwkCiPltf30vSF66r/0NJxm+4+jhBadMtumV/TWiHfDrz41LjPo6L6ed/TLdj8dd7HTUJ23UAbqtpJqAwkCmFKnYrRA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	WVRmczjIK3mdMxgIXc3MkH0cHuvggKf2VvCJzCE88cBeAi8h3X7d8v8fiGH1cksBqaQo5xydr7TqzppIF4B1cR38nCWC4x8Yy5j/jDCGfzgQeVY/6oS9b8qi0EeP+jkkouiQE0pCDug6BDtPDQeXF6mrvi8/iA+B58go00X8EXDzAiuCAB1LHM8tNev41zrcJObIr6yuQ9A1Ncgp75keP5K81oiX86SUUD53lGhzrj6BaIpidDUGFKprXwi26rV76hAexP5oYeZY4vWB+PoqgfNQXsJXAUHfn/bvgyJVXix6esMtVkIynJ6ojA7EJDtaRUD5usaSVYSRvEMhMk6Wq3WyAfVOkREtxJBRt9r3vnUQRJSZpf0iJhk8bR1ITuIN5ss5NzbBZG/qBnbWm5fulKnj84v56UVLE3PfMKCVFYQ11CqFs988uYDvkX+XvLtQ6TBasQZoJhX8l6bx5Hm0H1PVao6RfW5yMjGXNb6N1zkBtZTBd8BVTSppz3phNMy2YOB1/z6XsJYTNn+sJawJc2wRKsCql06hAaefe38jJE8k7joyjMG3s9MH4EI5fIX1is0e2ji5T/qTApfue5obLqos4FZtWrtBqcxKa5Z86Basnyd6utxnz5+ic1TdyyhBd89QHD9GuLR4ahFy/z9imw==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM6PR12MB4074.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 425dfa8d-16ad-44f0-48ef-08df55131282
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 10:07:31.2611
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: zPGpfjGvSrF+3l6spEJNzmt5GSpWqdG67D6YzXakxbdDb5nfuLlHLJ1IEmaBi+w+IxLzZUpyw+cjkMQArxSu/g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR12MB077799
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMiBTYWx0ZWRfX+vlhGSTOOKlA
 iKtrsK5D0bqyhAi7JvAZxk+VQXRvewVk1LgoNGABCf66nBaxS3bkJacOlKIHcYPLcX+CHxg9UaD
 QLY0b7PDnHIGio8AVspEjO0EwARUhd4=
X-Proofpoint-ORIG-GUID: h41RpaQ63Gr4Fp5SivawWK3c5aRjdo2-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMiBTYWx0ZWRfXwJsZXqFLcIit
 OtcOuO0P6z8C2RWnf61Bq5dJp7+eV9aRSwio85zCiaOGPZJCUR8qqPvKm04B1GpCOwbSxLIQj4p
 8wH+6FZY61hHXrZfNQgz1sa0Q2zE/Fe9yLj3T8nx0G0HBLmH0JQOdtQe8M865fvwOtAOQaSB0zN
 BA+Olv1iv4+iBTNJkldumM2EntAQdzItJloy/TPjtQOmQjT7M2lzHRANrgECflteHtC83MaW1uJ
 ssrpTZ6eee5tZQANbZRcvnXnnNjIPBsbTD6EwS5WjygoAHhzYxdc/wSkqeL7UZylmLWMT9dZahu
 tf5nsK3JauU5WqiO5Swy9Loylnondcpce53PM35h1VglTHqotLo2elOh4bjHqaFtyNm8ZoQRTUM
 fk8Uy8G0/kH0Cfz3x0xiiR4btFiwOcrsAPnrPTaPEpktf1g7xaLBSMdu/I2XcFgJOtJz9TbrNZL
 T6ykUC8zinwzkKurTHw==
X-Proofpoint-GUID: h41RpaQ63Gr4Fp5SivawWK3c5aRjdo2-
X-Authority-Analysis: v=2.4 cv=H4hOUOYi c=1 sm=1 tr=0 ts=6b17d6ed cx=c_pps
 a=t4gDRyhI9k+KZ5gXRQysFQ==:117 a=t4gDRyhI9k+KZ5gXRQysFQ==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=xKlp24NoqlmsZ8y70KjX:22
 a=jIQo8A4GAAAA:8 a=P-IC7800AAAA:8 a=8AirrxEcAAAA:8 a=JfrnYn6hAAAA:8
 a=VwQbUJbxAAAA:8 a=oUGAWhLbUePU24xsME4A:9 a=CjuIK1q_8ugA:10
 a=d3PnA9EDa4IxuAV0gXij:22 a=ST-jHhOKWsTCqRlWije3:22 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 spamscore=0 clxscore=1015
 priorityscore=1501 impostorscore=0 malwarescore=0 phishscore=0 suspectscore=0
 adultscore=0 bulkscore=0 lowpriorityscore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612080032

Hi Frank Li,

Do you expect any other changes on this patch ?.=20

Regards,
Dineshkumar.=20

-----Original Message-----
From: Dineshkumar Parameswaran <parame@synopsys.com>=20
Sent: 26 November 2026 11:45
To: Dineshkumar Parameswaran <parame@synopsys.com>; alexandre.belloni@bootl=
in.com
Cc: Frank.Li@nxp.com; linux-i3c@lists.infradead.org; linux-kernel@vger.kern=
el.org; Jose Abreu <joabreu@synopsys.com>; Nelson Costa <nelsonc@synopsys.c=
om>; Dineshkumar Parameswaran <parame@synopsys.com>
Subject: [PATCH v4] i3c: master: dw-i3c-master: Add HDR-DDR support to Desi=
gnware Controller.

Implement HDR-DDR transfer support for the DesignWare Controller.
Only support for private transfers and does not support sending CCC command=
s in HDR mode.

Key differences:
- Sets the speed to HDR_DDR_SPEED(6) and COMMAND_PORT_CP to do data transfe=
r in HDR-DDR mode. Hardware will generate the ENTHDR0 based on this.
- HDR exit pattern will generated from the hardware when it sees the TOC on=
 HDR-DDR mode.

Signed-off-by: Dineshkumar Parameswaran <parame@synopsys.com>
---
changes in v4:
- Fixed using HDR-DDR cmd direction instead of using rnw directly.

 drivers/i3c/master/dw-i3c-master.c | 41 ++++++++++++++++++++++++------
 1 file changed, 33 insertions(+), 8 deletions(-)

diff --git a/drivers/i3c/master/dw-i3c-master.c b/drivers/i3c/master/dw-i3c=
-master.c
index 05584ddaf104..d94e7a6d28f9 100644
--- a/drivers/i3c/master/dw-i3c-master.c
+++ b/drivers/i3c/master/dw-i3c-master.c
@@ -65,6 +65,8 @@
 #define COMMAND_PORT_DEV_COUNT(x)	(((x) << 21) & GENMASK(25, 21))
 #define COMMAND_PORT_ADDR_ASSGN_CMD	0x03
=20
+#define HDR_DDR_CMD_READ		0x80
+
 #define RESPONSE_QUEUE_PORT		0x10
 #define RESPONSE_PORT_ERR_STATUS(x)	(((x) & GENMASK(31, 28)) >> 28)
 #define RESPONSE_NO_ERROR		0
@@ -232,6 +234,8 @@
 #define I3C_BUS_I2C_FMP_TLOW_MIN_NS	500
 #define I3C_BUS_THIGH_MAX_NS		41
=20
+#define DW_I3C_HDR_DDR_SPEED	6
+
 #define XFER_TIMEOUT (msecs_to_jiffies(1000))  #define RPM_AUTOSUSPEND_TIM=
EOUT 1000 /* ms */
=20
@@ -381,6 +385,11 @@ static void dw_i3c_master_read_ibi_fifo(struct dw_i3c_=
master *master,
 	i3c_readl_fifo(master->regs + IBI_QUEUE_STATUS, bytes, nbytes);  }
=20
+static bool dw_cmd_is_read(u32 rnw_cmd, enum i3c_xfer_mode mode) {
+	return (mode =3D=3D I3C_HDR_DDR) ? (rnw_cmd & HDR_DDR_CMD_READ) : rnw_cmd=
;=20
+}
+
 static struct dw_i3c_xfer *
 dw_i3c_master_alloc_xfer(struct dw_i3c_master *master, unsigned int ncmds)=
  { @@ -726,6 +735,8 @@ static int dw_i3c_master_bus_init(struct i3c_master=
_controller *m)
 	memset(&info, 0, sizeof(info));
 	info.dyn_addr =3D ret;
=20
+	info.hdr_cap =3D I3C_CCC_HDR_MODE(I3C_HDR_DDR);
+
 	ret =3D i3c_master_set_info(&master->base, &info);
 	if (ret)
 		goto rpm_out;
@@ -962,7 +973,8 @@ static int dw_i3c_master_i3c_xfers(struct i3c_dev_desc =
*dev,
 	struct dw_i3c_i2c_dev_data *data =3D i3c_dev_get_master_data(dev);
 	struct i3c_master_controller *m =3D i3c_dev_get_master(dev);
 	struct dw_i3c_master *master =3D to_dw_i3c_master(m);
-	unsigned int nrxwords =3D 0, ntxwords =3D 0;
+	unsigned int nrxwords =3D 0, ntxwords =3D 0, rnw_cmd;
+	bool rnw;
 	int i, ret =3D 0;
=20
 	if (!i3c_nxfers)
@@ -972,7 +984,10 @@ static int dw_i3c_master_i3c_xfers(struct i3c_dev_desc=
 *dev,
 		return -EOPNOTSUPP;
=20
 	for (i =3D 0; i < i3c_nxfers; i++) {
-		if (i3c_xfers[i].rnw)
+		rnw_cmd =3D (mode =3D=3D I3C_SDR) ? i3c_xfers[i].rnw : i3c_xfers[i].cmd;
+		rnw =3D dw_cmd_is_read(rnw_cmd, mode);
+
+		if (rnw)
 			nrxwords +=3D DIV_ROUND_UP(i3c_xfers[i].len, 4);
 		else
 			ntxwords +=3D DIV_ROUND_UP(i3c_xfers[i].len, 4); @@ -995,28 +1010,36 @@=
 static int dw_i3c_master_i3c_xfers(struct i3c_dev_desc *dev,
 	}
=20
 	for (i =3D 0; i < i3c_nxfers; i++) {
+		rnw_cmd =3D (mode =3D=3D I3C_SDR) ? i3c_xfers[i].rnw : i3c_xfers[i].cmd;
+		rnw =3D dw_cmd_is_read(rnw_cmd, mode);
 		struct dw_i3c_cmd *cmd =3D &xfer->cmds[i];
=20
 		cmd->cmd_hi =3D COMMAND_PORT_ARG_DATA_LEN(i3c_xfers[i].len) |
 			COMMAND_PORT_TRANSFER_ARG;
=20
-		if (i3c_xfers[i].rnw) {
+		if (rnw) {
 			cmd->rx_buf =3D i3c_xfers[i].data.in;
 			cmd->rx_len =3D i3c_xfers[i].len;
-			cmd->cmd_lo =3D COMMAND_PORT_READ_TRANSFER |
-				      COMMAND_PORT_SPEED(dev->info.max_read_ds);
+			cmd->cmd_lo =3D COMMAND_PORT_READ_TRANSFER;
=20
 		} else {
 			cmd->tx_buf =3D i3c_xfers[i].data.out;
 			cmd->tx_len =3D i3c_xfers[i].len;
-			cmd->cmd_lo =3D
-				COMMAND_PORT_SPEED(dev->info.max_write_ds);
 		}
=20
 		cmd->cmd_lo |=3D COMMAND_PORT_TID(i) |
 			       COMMAND_PORT_DEV_INDEX(data->index) |
 			       COMMAND_PORT_ROC;
=20
+		if (mode =3D=3D I3C_HDR_DDR) {
+			cmd->cmd_lo |=3D COMMAND_PORT_CMD(rnw_cmd) | COMMAND_PORT_CP |
+				COMMAND_PORT_SPEED(DW_I3C_HDR_DDR_SPEED);
+		} else {
+			cmd->cmd_lo |=3D (i3c_xfers[i].rnw) ?
+				COMMAND_PORT_SPEED(dev->info.max_read_ds) :
+				COMMAND_PORT_SPEED(dev->info.max_write_ds);
+		}
+
 		if (i =3D=3D (i3c_nxfers - 1))
 			cmd->cmd_lo |=3D COMMAND_PORT_TOC;
 	}
@@ -1027,8 +1050,10 @@ static int dw_i3c_master_i3c_xfers(struct i3c_dev_de=
sc *dev,
=20
 	for (i =3D 0; i < i3c_nxfers; i++) {
 		struct dw_i3c_cmd *cmd =3D &xfer->cmds[i];
+		rnw_cmd =3D (mode =3D=3D I3C_SDR) ? i3c_xfers[i].rnw : i3c_xfers[i].cmd;
+		rnw =3D dw_cmd_is_read(rnw_cmd, mode);
=20
-		if (i3c_xfers[i].rnw)
+		if (rnw)
 			i3c_xfers[i].len =3D cmd->rx_len;
 	}
=20
--
2.34.1

