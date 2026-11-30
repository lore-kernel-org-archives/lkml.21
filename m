Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.101
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796006954;
	b=hVND8CbA2D2gtnvtqAnPhJs96o2vnWcRpn4Dz03v0qjIwU5D85YsxooqEVgl72uyWdEb
	 c5+TLUbh/gTqTfKRPAsbTEryup0dOgvHzGjiwW4WKITG1SSWaqsFoATQjln/h6+/CFkKg
	 vzH4ZG/0jtJEwTO3OCFq+m6tamnPwWysNGy1OHnBCH+BVH3NIkaszgGrkWVtF9kzwtt0R
	 MNyL1JxpjbaSvpJ9mkk4FN+4j8qyFdy6GMAmuXyPzit4+rpwUEbxXlL6mN2HypEyrryWh
	 lDgT4oOf8KLWNi5hBaOe1LObBA0Vw6UXfDj+vfmua1VWOnru0RQPHylRH98x1RLtsSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796006954;
	h=DMARC-Filter:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:Content-Type:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=IN7Vnc7U5EaZ3iE7u3yWtTvWekPo1s8n/NuWsf+IJzs=;
	b=tSVbQPsyVUQrmD939iSyWF0rhn5BC+/u3oqsFgIX1M/CrFhSpEdCB6ijLPy58dpbOccD
	 g+SGnXYO0OPfv8nCQZYw2Py51leNQo664dZhVZn3y2gSNjuqWOhbescO1DP5bUy4zmepf
	 SkqcdwkOZJnAgK7PV7ngjrcF02J/y0Zxu9EmRREML4gjQ+9nWMI2e9urATtxPyyTBBhho
	 Uln/PydaNE8aZUoM6o0K2AZHYCutAN+hDQtk50cQ/5e4ZsMXOvM9pDGNQ+smyFiwFp0iz
	 cbp8bXl2ywW2soi37/ZqXlsMZ/7pRN1EFXETQiJKGAkpb6ESMnKIMc5YTp4TxcmO9Uw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.101
Received: from SEYPR02CU001.outbound.protection.outlook.com (mail-koreacentralazon11023101.outbound.protection.outlook.com [40.107.44.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA1D4606A31C;
	Mon, 30 Nov 2026 02:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA1D4606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BOBmqKRdStpd2R7a3pVLkcESGxSWJsZPodwlJQOuR8Zh9zsoe87//wzkhbCKlGJyJUbaX8d75JUlCEAuWiPh4XfeD47uKTFvRzJsSHYKthrQuZx+ozObYar3ILNm7VOBls2wGqQP9s7nUjS+C9MiSM3l4dtX7O9S21fCrwlVTb5kibEm75bPfVfCnQsW5/ungzFnXMHgQQGOM7Bdn2CLsxiS5yrikaBC0nuTpwNYtNhaXEu5ZrBRCu+yuiwzT67HdVMdDAUPRerm17uj4E3VXDQ5TrjhIXZo95m4QeLsmehGeA18pBhepC7VH8e9EACHyJa1P/pK/9laobuhiv64GA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IN7Vnc7U5EaZ3iE7u3yWtTvWekPo1s8n/NuWsf+IJzs=;
 b=Dzajr7VE7JkQHwNXNH+ELzA+3cb3ZFIiMArcvPqcymlxSHdKr3UpWP4qLou6LJaRBK7FY7Yd3c1AlnLBJWW278Fa39IVZDC30XgriLAm4UCxOfgN82XQRQa52NInaA8Hunfv12f1kWigAAOvCV54VSdVGEm59Clj97xJvzTO6XwyOCCnlISjIp/vMeRoXBtndYv1wJfHMLIGgNqjHqjhRpGCXpWXHI3e74Xsky2qfcoNHiARW4C7lUegr7iUtyV40ZPIsPoM2giiZMJ9elbfP5p1MjEd9Jkr9AcXs67p59pyhC4s5kBhV4QAQWHgtVw/eCmP+A4mUdzlMpsHThxJBg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 222.71.101.198) smtp.rcpttodomain=cixtech.com smtp.mailfrom=cixtech.com;
 dmarc=bestguesspass action=none header.from=cixtech.com; dkim=none (message
 not signed); arc=none (0)
Received: from PUVP216CA0044.KORP216.PROD.OUTLOOK.COM (2603:1096:301:210::17)
 by TYSPR06MB7008.apcprd06.prod.outlook.com (2603:1096:400:469::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Mon, 30 Nov
 2026 02:49:09 +0000
Received: from TY2PEPF0000AB88.apcprd03.prod.outlook.com
 (2603:1096:301:210:cafe::d) by PUVP216CA0044.outlook.office365.com
 (2603:1096:301:210::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Mon,
 30 Nov 2026 02:49:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 222.71.101.198) smtp.mailfrom=cixtech.com; dkim=none (message not signed)
 header.d=none;dmarc=bestguesspass action=none header.from=cixtech.com;
Received-SPF: Pass (protection.outlook.com: domain of cixtech.com designates
 222.71.101.198 as permitted sender) receiver=protection.outlook.com;
 client-ip=222.71.101.198; helo=smtprelay.cixcomputing.com; pr=C
Received: from smtprelay.cixcomputing.com (222.71.101.198) by
 TY2PEPF0000AB88.mail.protection.outlook.com (10.167.253.11) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 02:49:08 +0000
Received: from hongliang-System-Product-Name (unknown [172.20.64.180])
	by smtprelay.cixcomputing.com (Postfix) with ESMTPSA id 73F5A427EFC7;
	Mon, 30 Nov 2026 10:49:07 +0800 (CST)
From: Hongliang Yang <hongliang.yang@cixtech.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Gary Yang <Gary.Yang@cixtech.com>,
	Fugang Duan <fugang.duan@cixtech.com>,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	cix-kernel-upstream@cixtech.com,
	Hongliang Yang <hongliang.yang@cixtech.com>
Subject: Re: [PATCH v8 1/2] dt-bindings: phy: Add CIX Sky1 USB3 PHY
Date: Mon, 30 Nov 2026 10:49:06 +0800
Message-ID: <20261130024907.2984611-1-hongliang.yang@cixtech.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <49581990-7e96-4026-8215-5b3e3e608b60@kernel.org>
References: <20261117022858.2210212-1-hongliang.yang@cixtech.com> <20261117022858.2210212-2-hongliang.yang@cixtech.com> <20261121-friendly-slim-jackal-fecccb@quoll> <20261122033600.25806-1-hongliang.yang@cixtech.com> <20261122034004.27137-1-hongliang.yang@cixtech.com> <20261130013215.2967912-1-hongliang.yang@cixtech.com> <49581990-7e96-4026-8215-5b3e3e608b60@kernel.org>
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
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY2PEPF0000AB88:EE_|TYSPR06MB7008:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: af99cdea-a39a-4cac-3a53-08df4e8c81c2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|7416014|376014|23010399003|82310400026|10067099003|56012099006|261021121427099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261102123227099003|22082099003|18002099003|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	29k/YsKOv7e53PNL+nAlcfowZs6blZpleabTCN7i+U0H+0Vff57TtPA48uBalIcUAoL3WBg0VXChEPnXu7EKnL5FE42DrXawSUaZZZzJn7k2c0oA4t44N3DGpyP6WDnoMtWh+HM5RAVzLWhtUg77052YE7eyFRRUhO8UaYxwl92cTwxLQotfKjzEzayKqxsRtJRtfnYAj8AihBc/jZkwyY8D/7mQwSszycT1gzQkM2NlKDS4pGg/3OFza1/f0e/bPuqoQz8NASB6nx6YfUxwznb4b5RPVSV7CRjz9RCtcKklbPkf23DMSQu8CNbFlg4bgg9PT8CNewaNyfy5GOIEOdY/LSRokynSpiv/Uwcm4L2QCu6Du7R+OCMXzQOi5vqzuwCwRaVhu6+bIAxgjpBkVrnRqJnQVNjcQO/oYj12FoO6jF4FPj3uyeVNXj627pKl4EaN+bHAIZ04QAlWcskV0uayPB4FS1wq45MwwaMc5ZB7sTNPf+2hL+4uP1pkWTE4uXTfEEfnDeywQncyU3Q2nf2EeHSadF6IaSDhAmq+dBoOhMcIW/9iyUXRvVKsxRfBFyzN6+t3i1aPFsYI5yseulxeGwGPWM2YONe06WkwqRCRBgJsU0KzeKhuy5Mft2qeZcppaWyqIdj8lcRexl0VgGVmdAamUpumlt+MLEHCRg7BsY6D2luK6bBQdVQz17ChQXEmq9z4W478ydNKSLxAmg==
X-Forefront-Antispam-Report:
	CIP:222.71.101.198;CTRY:CN;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:smtprelay.cixcomputing.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(7416014)(376014)(23010399003)(82310400026)(10067099003)(56012099006)(261021121427099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261102123227099003)(22082099003)(18002099003)(4143699003)(6133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Zg1/fB3n+mN57ja/5qiDb9VVGjyy6sbbh7z59RMWlMxegkfxDnYtkxis2Qo1JukDYw8xxyvx5DcMq6bBwBu7TfagCPw0HJKGdqCQHaw7Rwj5mkwyYYqGU8XdLUlnr5Uu6HcBInV/loMvqM9oG5U69QwxRDddkYkRxT9Dvy5dGx57N+H+81ZFMCkdEK0E6hAapX8dwk20HVNeD8vSfNj5i2rjL21CRiaVK8AD08NUc5/w28KjNoh02EZg+vO7eeeO+qlQd3xrl3IcDCTmyisuqjdsXYsLPp+Pzu0ngbI/RVwm/wLxPgWS633aMvyL9uhtTfS50ooegN65W+Vc09n4gW+yyf8zs4QawW1ENFIARGDdYpu97zNxBd3/DLfzVFem2Mu2ZFsljWLak+UZYBpno1MrmFYRGvvy2G3BLGu+WYR4vw1dCRn7P/jFDxiwTt76
X-OriginatorOrg: cixtech.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 02:49:08.6826
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: af99cdea-a39a-4cac-3a53-08df4e8c81c2
X-MS-Exchange-CrossTenant-Id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0409f77a-e53d-4d23-943e-ccade7cb4811;Ip=[222.71.101.198];Helo=[smtprelay.cixcomputing.com]
X-MS-Exchange-CrossTenant-AuthSource:
	TY2PEPF0000AB88.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYSPR06MB7008

Hi Krzysztof,

You asked what the point of my last message was. It was not a good one: I
announced v9 while your question was still open, and the argument I
repeated was the clocks and resets, which you had already told me are not
the point. Sorry.

What is common between the two lanes, concretely:

  0x0000 - 0x01ff   bias, background/IB/TX/RX calibration, PLL0/PLL1,
                    signal detect calibration
  0xc000            PLL and PIPE configuration
  0x4000 - 0x41ff   lane 0 TX/control PMA
  0x8000 - 0x81ff   lane 0 RX PMA
  0x4200 - 0x43ff   lane 1 TX/control PMA
  0x8200 - 0x83ff   lane 1 RX PMA

The PLLs and the calibration engines live in the common block and there is
one set of them: the driver programs one set of CMN_PLL* and CMN_*CAL
registers for the whole PHY, not one set per lane. The calibration is
started from the common block (CMN_SD_CAL_PLLCNT_START); the per-lane RX
windows only hold the timing values for it. The SoC exposes one APB clock,
one reference clock and one reset pair for the whole block, and the
initialization sequence the vendor supplies writes the common block and
both lane PMAs in one pass - it cannot be split so that one lane comes up
on its own.

So the per-lane windows are the analog slices of the two lanes, the TX and
RX PMA, which is why they have registers at all; they do not give a lane
its own PLL, calibration, clock, reset or power. Both lanes are either up
or down together, and there is one instance to power, reset and calibrate.

That is why the binding keeps one provider. If you would still want the
devicetree to show the two lanes separately, I will do it the way
phy-cadence-sierra does - parent node plus phy@0/phy@1 - but it would be
two handles to a block that cannot be brought up lane by lane. Tell me
which one you want and I will follow it; I will not send another version
until this is settled.

Thanks,
Hongliang
