Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796837266;
	b=a+2h6uiyv4+/xtF7PkkQIaCH+7CTDvupRdN14PBM7JF/iaIm4kgIu7knVVXHVwD2MUMi
	 Igbk+4z04PulzK47yaKw7ewKJO92DKNqqwZ8T7aF7hx/1ukUsK18i7/iDbsnOov9W7szo
	 +9cZ95Nb+IcsEgW75Wvq714x9bl+HqItG4KV92kKoZgaGcKCIxh7pWctbeAKRhIJVZSgZ
	 TQMqA6+a1/YkMFXM5HZEA29637dZwWhwWduS0LmoHHDByHU4juc6IuEAlqj3P7KyNb/+D
	 R/SitQEO5hs8K496eEBX1/5dIBxE33eNboIp3Fysiy5Y4xKxma1tRh1gubR+uDCxFZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837266;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=M5BstIo98mSoc/RC7wMWhLKjg8Hbl3yn+3YMnuXE7ww=;
	b=f6BOUxK/WFNQc3XLBAG91OZIyw5g4yBy/khjvUrPu0d4zuy/ufJsyRrQvkNt9W02h8wC
	 U/s2tqpfZCHEmbXdT06wKPuVLESmBDhez/FHOjS9lJqIz8SDaBgotIIBel0lQUIWQYW0y
	 gU0ewzKvSoMMZa54voWQHXx2o5InofZoDVDKhhVbY6vH2XMHEKW4qqL1Go/ehh8QDPQo+
	 96/BXb3+YZLGH4xKhfArbk4q2jUBVG+o3KNKY60AuQ24U/B6b+r7hi1xTIKpQgVCFNcvb
	 yqPr050Nt0+9FocGxmp9z6Kvmk7PTX4PsTA+nW6k1oojwMMIky4nTyNnvNtE3w+HNXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=YwXYkoxy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.46
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010046.outbound.protection.outlook.com [52.101.84.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B010606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:27:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B010606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=YwXYkoxy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qjgpsmk3ks2Adzh9yZiEddF+tXMnv9uZuTyvFL5l6vNlYL6hSz997SrcdPdX8/aZJiLQK5sxI5OpYOunqBKoL/EiNv6HlKASLz6P4E9sUhXf6BUcMlqHWSQbAIR07wmUR+f4NdvwJEbA41i+0Sg7V6yVUJnJA859I3ol8D2z5NpW4/q68gWM2qSWqpf2i94WmtxhJgwp4+3toH6zpxkovCYLrr24Gve8cR5zPu1SnDxhIAek9q7ASeprQqSlX0jer2G380kFfIRZIVir0iVvIOBIYnBJZW50byHu5jQGV9orPxnwHpmGnyMrak8k4De2e3eLXu7PZc6wt6o/TCV/Aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=M5BstIo98mSoc/RC7wMWhLKjg8Hbl3yn+3YMnuXE7ww=;
 b=A4TZ4QbuZ/W+m9BQlSjFDRFTALTBqNuptZtF6qlHbj99p4/XkI3PfcRyXwgh9rSJGLEAmMkeTa9G4Ag5iUioaWVxgdb8nuCwJ9badwkpfDShRvs9fOpOjHXfQO9iqOxAbnas6yuDi/mTLbkxy+9F4kRVGnOjveuRso1esmFuVwrso1nI52NyLk55jPhfkB1mOtj63WiajLuTxBImfZhVxvUtx2o6Cj9MsPlOtavzmUiKo+r+W/588qxj9JcKAhFqn1Z3TR6XpQeNypkYgYmFI3NTxujw0y9YGJmGnqkkMGvl833B0Ol8tnS3v6eUL0EJSBFzPt/z8XF2vgFxPhwkBQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=M5BstIo98mSoc/RC7wMWhLKjg8Hbl3yn+3YMnuXE7ww=;
 b=YwXYkoxyPKlmsyxMl68sX0pEZuItCOssRzeniHwDMXFYXYyXqdxDgNRl45ZGdn7IG0IjDGpJTnzC9ZggYVYnr6NlT3UUeevKrk37B0Vsn2UGrDee4sFKyyJ2Y29bgYuNUCmwipv+ODVWml72qbywTGQZQtj3+0UjrNw7s4w7Z+Wu53gbntGIVXs8ke+Ayt5OicV9Z310x9bnXo8n1WZlHvb7sybelBga2OqPMcijeLWWZ+jhzDCo/C03IBuC9kvLLvtCYp2HNsGyb5jiwTYMILGz7lfiL3so0sUiuXjmTcOnyapLipwyWIBy3euFviEfZ8rj2x6tQJteKajNYd1cFQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PAWPR04MB9910.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 17:27:40 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 17:27:40 +0000
Date: Wed, 9 Dec 2026 12:27:35 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Dineshkumar Parameswaran <Dineshkumar.Parameswaran@synopsys.com>
Cc: "alexandre.belloni@bootlin.com" <alexandre.belloni@bootlin.com>,
	Frank Li <frank.li@nxp.com>,
	"linux-i3c@lists.infradead.org" <linux-i3c@lists.infradead.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	Jose Abreu <Jose.Abreu@synopsys.com>,
	Nelson Costa <Nelson.Costa@synopsys.com>
Subject: Re: [PATCH v4] i3c: master: dw-i3c-master: Add HDR-DDR support to
 Designware Controller.
Message-ID: <axmPhxRT4jpOkvC5@lizhi-Precision-Tower-5810>
References: <20261126061502.4771-1-parame@synopsys.com>
 <DM6PR12MB4074EF42DA3C0755AC47E594BD562@DM6PR12MB4074.namprd12.prod.outlook.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DM6PR12MB4074EF42DA3C0755AC47E594BD562@DM6PR12MB4074.namprd12.prod.outlook.com>
X-ClientProxiedBy: CPH2EPF00000133.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::612) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PAWPR04MB9910:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0a6d3e12-469d-41c9-8dab-ce400e715a3f
request-id: ecf5a65a-8285-4c5a-5fcc-08df5619b9ea
X-MS-Office365-Filtering-Correlation-Id: ecf5a65a-8285-4c5a-5fcc-08df5619b9ea
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|19092799006|376014|22082099003|18002099003|261026121527099003|10067099003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	vN/srtxvzzJ+xIRUJShqgdrdBISLcPbEWBM9UOKx+7oZdlQxjw1egieTHbB3TnVLWrShdyXcu8I5YcLPZo3eDswTsaEuKn4gWgHFcHs1Os+AeCfLpJL9a6ky4P/JEMIMvAm3qI6vTeVty7A6TlVfY/3vU5xt2nbjx9vxAKJXpCopreRIyVQCNa3wl04TMxmr7AeH/698Taq5tsB2vlm+46LDzlQ31tgYtFhXRhk8OqA1zWlVW3Yy/vnM0WT9ii7pSDyx0M3QfjcsEaFlqjw3Fm/e6rIw23HBBTpJMEJ3iiP+z6wocNhHT4MglKTSz4alwqGJi9DFzkSRjPEKQTjIWVC1uiPx2ukdq9JOOLpj/XPy4RxRp5NBjNdUwEkm6n9fTvF1oZ5nagwavxx84LXyWjGHQ+Q+hxno/TI0fct5WvOW34+vAimLsnNO9CV+6pLdBvCDV0Gjcr7sgjrD6ckz9NnDmY5gkBBZUvdNmjzS/DAz3F6PxDMEyoU59ul2FVsBTRzJavHEnqeIO3BRHbzlLJ9p401FtD/+UcIK3krdiWjFroFnNRD6VyXy5+YWvrceXHIFCyBKS3dupdyKP3j6F7jauKmd1HVhRla9x2Gt/t5vClWyrnOx7QOsj2JjKLu1ycVT71rBkqkuUxrhBmczeUYvMTYX4xCAGqrzE3KCJIw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(19092799006)(376014)(22082099003)(18002099003)(261026121527099003)(10067099003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?wrLxnTdMWluMdmc2pR841OnShKQQYzasq5hLF9JF54WTcGvU4s3SDZ+sSknn?=
 =?us-ascii?Q?VCp00+ro9xKDawMZukJKDvURpEo08kEcH2V4yZut/OMejymUWHkYbXkmc6z5?=
 =?us-ascii?Q?kqga2TIDZZfcWXZTWGYRw9BABrCpCwl561yCk1LK8amnGMy1rE3+VT8DazsJ?=
 =?us-ascii?Q?lCDU11jBBjL2wrEwdGDFzsPjvT4yZVagKg61G+jqKoWsndcq3+EPzzYyPw9j?=
 =?us-ascii?Q?PyoGlgVbQWwJXxs9P7slFU/kIy36q+WdfPh7Pi98VXq+F/DVvjHAT+zmdoco?=
 =?us-ascii?Q?33i/ggHVRK+5ASJFljbkXJ6z3vzaRjCLbAa8uwBR8qVx1RMF83tLXfBTiB0i?=
 =?us-ascii?Q?sUWwlL89ui42HKb2eq4P7R2GwGz6xW8ohgQOiiUCIOT8q0hFZY8E37OQSa7A?=
 =?us-ascii?Q?VQu6u1chnDdHMIwZa6tOeFgoVwDCp7jfNymvoC5SY20puWQfwtkOqb5lwFdY?=
 =?us-ascii?Q?XJrlZnWDqLqKhsFx3w8H4Q2nEsL6/F6z9D2PkLlvCnZdK6gvtvKj29opmcJN?=
 =?us-ascii?Q?6nKZQJfRD3AL4kFlGaow8+cMBvpGmCShEIzbI+wuHqPxAboLsMy/gF4P8qw6?=
 =?us-ascii?Q?jAXdhKu6xNA0VHyucCF6yxSqzQZNEdvHeglHwHSIqkC8Rxf6Vsn/GVpQbiuV?=
 =?us-ascii?Q?ToJKjK5wTj19aa/61TsZuS/No57Nu6S66bH1qE/fNTj2O5JMdvwp9fR3w61h?=
 =?us-ascii?Q?L2X1elp64wzG82LTxJbcLdzDibJV2HUz0jKpOE52o8w4u2r/vlnz1nMnip/j?=
 =?us-ascii?Q?Qp8QSyalhxiMz/MHKX9VMCr10NAWJB9uR/WLx0l02hWn7m4pIs2/K1xE0n2h?=
 =?us-ascii?Q?k0IjzliALhgkdEicZtYraLl5aoo5y8Z8otzCy4pkqqKz1z7OAblzzNzn4ek6?=
 =?us-ascii?Q?0SCfHSYC2sw3CZNthDhJDiE5c2zEf/2mMFRwG1adUBbfP2dexif2/rYryLgF?=
 =?us-ascii?Q?XUOuXysbAvrFSgDraseGZVHcSFY5OAy2H8WzSg8JVPd6gBbj+dabgIGo21nV?=
 =?us-ascii?Q?8Yz9fxQM9qYhHvbLNbwiHJIjoQBzK6ZE+cCmvMfrX1SMmQ4Sd9pGUjhQAGhu?=
 =?us-ascii?Q?mXISewqV7AeG9A9hiiMDCr5DMQZmIorGBX5ipJm8KD1CbeQFlnqK19J84RQA?=
 =?us-ascii?Q?p1U2mH5fkPidcSbznOJ/VveWkiBk25S03gfIEv3E5vmgBfTVWRvpYAZ9KJAm?=
 =?us-ascii?Q?jNIGTWX5uI+DSIpCZJpcHY7cenkQ/EpMokuC/218mVMq9/hX1b8YoUuAmhBv?=
 =?us-ascii?Q?1rFVlZSFrS4svYd2IP++GXrBfhXnVxl6uqA3oXeYum124uTMRuHxvpDQ9cjd?=
 =?us-ascii?Q?RM1sKOqk3QQvj/aaSYVZW3mE/mt1eYcQ1H7KMMxIHFMUat2MV8lchu2GpyOV?=
 =?us-ascii?Q?Z3vfkpc81hfa7MRz3E7EmpS0jbIi6MwurLFore/GEc1xGAZ9K3Jj/DBO/NcM?=
 =?us-ascii?Q?BoGPWCtWYD9asSp3ZPAyaYLKlhAuTDho3fzsqgLgoORM97SPy//7usr12BCJ?=
 =?us-ascii?Q?JzG4WnDrRV+zGprDptajLKoKQxgn0u2n9tYSPC4DDNE18+tPDZ9RBW78vifK?=
 =?us-ascii?Q?7ztWZsKf/vd8pndjrM+zs5ca2jB7Gq0QZA5PglJ1iGEPcQ3TIyJGhXQw3X/8?=
 =?us-ascii?Q?KTQfGwPgkDRnBS9Nztkxecu3j1UEIyKBdt5QMZGbQLVnNZX2dURzVPntLFIM?=
 =?us-ascii?Q?eshor2o8SNhEzthXzV5u9uYHMfAA4yVxRww2uUEmLhsfEh98gN/dJ2IT30y0?=
 =?us-ascii?Q?H71zijwF3V0W+Lybogn5756DNt5kqs+I7NLHucsUwj7GSNrq1Iv/?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ecf5a65a-8285-4c5a-5fcc-08df5619b9ea
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 17:27:40.4426
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: synaoaZMV58AGqBL1GwmsCIzLQkl/8DBrmNzbqBe2eaY3yd4PDIXjfvRgS51VZfUTrxJGRWy5d5uipLEI0+6Hu3EjDFujvl2EA98ju50bOm8VkkfAOfXiNPEx9A4ffnB
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR04MB9910

On Tue, Dec 08, 2026 at 10:07:31AM +0000, Dineshkumar Parameswaran wrote:
> Hi Frank Li,
>
> Do you expect any other changes on this patch ?.

You can post new version according to my feedback. I may/(may not) find new
problem at new version.

Frank
