Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796895949;
	b=N/D+neIygIQII/5qBjNZxaTnqTqfRR9pZySS7irpysa7h1bCcU4lDEoSBagZqZNJrGXd
	 88ObhlSR0tt+T1PlATVn0sttsfSR2hfXKuMdE7RncfE0MshsJqHOVWA1uSAkh5xUh7n5A
	 2ajCKjEjqhtaGA2Y3I5jKT1WkQpyrldiDDdHkrmt3m6yL7j+Gjw+bse0Iu5SLw4zOo6zp
	 HNH2jay3TXILx0SIEjoatvA0Yfk66hvokhmCKuq1R+dsDT/jSOTIKaC0S0yrhX7OCKI23
	 edlBVs2NMnApU+fPRaUzhNVQjM22lqTYgB1ro2PKeR/e2XODpRWca4kSOATK9JnT1ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895949;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Fum/BJfned2i1GaW80v8Ko5TQmS/nt1yYwn0sc/8huY=;
	b=Jv1zW84gNL3QZ8TWIx/brHJODejNf3zZqGn6BCB6nj9t5pK/TYxbl+/spONlLeFdm/Rw
	 aOhbQBoPyEM+3bh9b2PNn2n5gB4N4mANKbIsauHuwT2OHkswUqMWEz9ifl58ogbOBEYxK
	 dvpQmC7uGtpQWjkg4cd48Qj/ezfJDJ6GG9N77XN3/RA+ObNEeswiFz6PSuUpMvoovs59B
	 s3Aot4Zo7Zlqjcie7epMq0/GLaeZzdamBwEaadz/YJGwmDQolOvtFZCqxEGZIyTY55K1L
	 prSYSdtA5Dm5Sn2o9IdqUulPkW0FjNxiCNztmcgfElm1HQxZwykEirKII1zBX5Q+IPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=aU7BwOOZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.47
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013047.outbound.protection.outlook.com [40.93.201.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2A8F606A31A;
	Thu, 10 Dec 2026 09:45:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2A8F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=aU7BwOOZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y8RbcJtudENWwVIc5lTIFvdijtqCPlALfc2t4xgRdpfdaovpPaSzljb3zHR5jv+Q/YYNECbir7pT5Uh954t8QRaneVfVcAFE/BGt7PQaJGdE62Nv+SpLprwaJKJASULWBBtInnUmKoRlFRbdn8xXq2vye0QOhdrmqIPlDmGl6kAYIpN3oGj19AWyrQN8mqDxNR4bYHTn47Sfcw5f+KS6B+KP85mnTB4nmxyY4dR1Xdk1+FZ0AqoustjDi8v4gbUuAAHQIEVelTq/i034NOP5HWQJ0eHEGNJ8z2oX+N3oZSZIxkb334nO33TXwkIoGgYZESA5WlCoJXbnkhBPoy3Krg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Fum/BJfned2i1GaW80v8Ko5TQmS/nt1yYwn0sc/8huY=;
 b=rLmrdK+xCfiN9VQ9uqNKibPwGdDFv7XRSupx+I6/JSFNvhcx9PXBpV1xIBHsQQr4UAQsAKL9hFvit+aSzY9BVw6wbAl20Ir0VLewGex56JfumMB7KRIrn6lK8hXHwFLeD9LtuzbsguP/VUcQqBw/kmbfc4mXaoLIUIoUlsrl5WWU6p3WXy7RY4WBwWtrzNpjHK4VrlhnANmOvmBy9z4Btsb2MtSr0USvr8mQDYH45qWZ6doPkvtq7Ezf+5aZpBsknCSJoTblcmBEpbiLMHju6UG/OV5FfTsne7vCzmMEY5wcm1VlMvGfpi6VULJt7WycLGOwZjpxyZQZkOlvXPVHOQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=codeconstruct.com.au
 smtp.mailfrom=nvidia.com; dmarc=pass (p=reject sp=reject pct=100) action=none
 header.from=nvidia.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Fum/BJfned2i1GaW80v8Ko5TQmS/nt1yYwn0sc/8huY=;
 b=aU7BwOOZmndSyesVSRMkAat9RypOe0QsVp5ymky0nDal1XbN15r897pM7U1v+XlVBUD+VD5DLDY+mEnkenOkJ+DY7l5KKL9/8utByM4tulPJK3T47hR5coZ4MSgVSJz0V9C1ymSNtE7aHImaaZ/mqWyIytlCIZow1vHQGBoXB1AxuSHw6p3iSc9ubxAMCWMmqa1L+/D1RxHEqxG81atAoovy5AjoHT9Kjy3orI9tjC/8TGclxa0n+ylsSGJHBKRhK2tAEaa4orOjXn0io8fDgOlBZi93cUCBPOHzlm/Ijhlghuj5QPDsT9dwqqoTNBM+IM2/YmzepQyILnJiq1OZJg==
Received: from BYAPR21CA0024.namprd21.prod.outlook.com (2603:10b6:a03:114::34)
 by DS3PR12MB281821.namprd12.prod.outlook.com (2603:10b6:8:43e::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 09:45:44 +0000
Received: from MW1PEPF00018891.namprd03.prod.outlook.com
 (2603:10b6:a03:114:cafe::47) by BYAPR21CA0024.outlook.office365.com
 (2603:10b6:a03:114::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.2 via Frontend Transport; Thu, 10
 Dec 2026 09:45:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 MW1PEPF00018891.mail.protection.outlook.com (10.167.249.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 09:45:43 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 01:45:20 -0800
Received: from nvidia.com (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 01:45:18 -0800
From: Ender Hsieh <andhsieh@nvidia.com>
To: <andrew@codeconstruct.com.au>
CC: <billy_tsai@aspeedtech.com>, <conor+dt@kernel.org>,
	<devicetree@vger.kernel.org>, <joel@jms.id.au>, <krzk+dt@kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-aspeed@lists.ozlabs.org>,
	<linux-kernel@vger.kernel.org>, <molberding@nvidia.com>, <robh@kernel.org>,
	<ryan_chen@aspeedtech.com>
Subject: Re: [PATCH v2] ARM: dts: aspeed: msx4: describe the I2C5 mux tree
Date: Thu, 10 Dec 2026 18:44:57 +0900
Message-ID: <20261210094457.2072429-1-andhsieh@nvidia.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <ca14fd8f6d98f609f61e155aaf4b9fb944bdf3db.camel@codeconstruct.com.au>
References: <ca14fd8f6d98f609f61e155aaf4b9fb944bdf3db.camel@codeconstruct.com.au>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail201.nvidia.com (10.129.68.8) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW1PEPF00018891:EE_|DS3PR12MB281821:EE_
X-MS-Office365-Filtering-Correlation-Id: f86b48b5-43fe-47f0-ab79-08df56a25be7
X-LD-Processed: 43083d15-7273-40c1-b7db-39efd9ccc17a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|376014|82310400026|36860700016|30052699003|1800799024|7416014|23010399003|11063799006|5023799004|6133799003|22082099003|18002099003|13003099007|10067099003|261022105027099003|56012099006|261026140227099003|261026121527099003|261009223027099003|261021121427099003|261022075727099003|261028144727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
 pCSkRHHSxZ3bKui3w1y2qR6KAzqqOSEI7hXBXEUMAzHIaiSuze0LVILuUkeOQtHiO2altUbs8r08/huo7zGoWH6ZcE7ecz1PxQBhlEB7Wkjo1NI8YXcK5fhq4e/NEUVOOYWZCMAV92ZlqWeLOMrYPOZtPfIdjmivLfTJcntB0d1//LxIajGlRBzmbtNnpArkTe+KnEOunKuUuLcx/3r9rT6p9YuSwp1kyD3IZ5hPdcARXP146LajcbH/6D2KQ4RMHBnRRdlgHyK61jAjeGQ7a7LnCood7HgnKuMyASsfF82CLl3STub3gHn1KJGeP21zhnrPUxSegE8zRJrTZF3JVZ9sejMarPqJcIuOdng3vq5iyzHfKhC2DRk4c2FDCdrjvkhFQ+E5InTPnYWg7S1eRd5vVl5N234jdNLyMdhPbcz877nfnPXrseNqwFVkRO4A5FPg3Bl/Iv8SNY2uhAQaRSZS0gNBhqto5MlN3FSR2YVU9bE7X2lbkDcIfo7K5Fca5WN6eMEZSsJZERT8+UZCo0qYDs0Ym+F82rIKBo7NYJGmuqjE+u3EgHbXQA1gswaq/sfVDM/uMWFi2+OZPGcPldmGL/DEyInod5oYt9Qu9AC7Y9s0zVNrQqCDcBajI+ISGIhXzPkr6Q99RsnpcpMs0vBhu6l3N+HKK30r3nb9F2snjBNAKKoRTUyQR3oLh+peWKPyi/4GuOJ4s7snVLzJtA==
X-Forefront-Antispam-Report:
 CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(30052699003)(1800799024)(7416014)(23010399003)(11063799006)(5023799004)(6133799003)(22082099003)(18002099003)(13003099007)(10067099003)(261022105027099003)(56012099006)(261026140227099003)(261026121527099003)(261009223027099003)(261021121427099003)(261022075727099003)(261028144727099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 hF86rMyNzN91fzs7hgoPSX5sF9ldyCB5gUh2FTyfdypCP8RbkoBllNt5gX5SKPPYlhKhFfMQTCVTwRYg4aARaAUZz+Vwj9NTiM16TodaR2czRJlTrIAN8jYAiYl5LrPjKuGcQ9F255hN95Epco5SRv/hEOWOa70tMuGkhr5DUIUpOuOXmsyWqjJkBBXs/8XTPp7psF27Qo0oEWRwlFmV/CEBnFRCVS9lHeLWQ4LSRkHoUPQmyQKAvT2t+0Ug3fpS3vxPAQrHqDyCXVxjHa6aewmulJ/07gkNkL63XvTbTHzOYf8M9gPFSP7hPnA4y7t/VxUCFBNDVaqKemTSKVofnFZ2qIFtuBtWzgQP21D7DKC5jFf+kfdoFx8ANU/YYPbGYYXhZYMUJStzyZZQlkRMIno2pG4O9WuqT/O7Hx6SNZ/xu/ShMfUNb/S1uETnQIud
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 09:45:43.5513
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f86b48b5-43fe-47f0-ab79-08df56a25be7
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: MW1PEPF00018891.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS3PR12MB281821

On Wed, 2026-12-09 at 23:53 +0000, Andrew Jeffery wrote:
> On Fri, 2026-09-04 at 18:34 +0900, Ender Hsieh wrote:
> > Describe the tree and give every channel an alias so the numbering comes
> > from the description instead. The aliases reproduce the numbers the
> > current userspace instantiation produces, so existing configuration
> > keeps working.
>
> What happened to that being unstable?

Fair point, the wording overstated it. In practice the numbers come out
the same on every boot because platform init creates the muxes in a
fixed order, but nothing in the kernel guarantees that, which is what I
was trying to address.

> > I2C5 is shared with the host, which configures the voltage regulators
> > on it during POST, and a mux inside the CPLD decides which side reaches
> > the segment. The BMC is handed the bus once POST completes, so the muxes
> > described here do not necessarily answer when the kernel first probes
> > them, and the platform binds them once the CPLD reports the buses ready.
>
> This should rather be done with new_device. See the related concerns
> around drier binding:

Understood, thanks for the pointers. With nothing the kernel could wait
on before probing, describing these muxes means relying on a forced
bind, so I'll drop this patch and keep instantiating them with
new_device. Location identity seems better served by the sysfs topology
approach in your design proposal [1] than by pinning bus numbers.

[1]: https://gerrit.openbmc.org/c/openbmc/docs/+/94137

Thanks,
Ender
