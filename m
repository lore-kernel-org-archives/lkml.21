Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.107
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796002340;
	b=sQ3FMTzuaFAkaA+Y2lqImyQ/j2G6XblYdvUgDKZ+qLTMjS4sFw50HrD1dFBxO+7G/6wp
	 YNuSfe+rO/6YijzvWeO4Ob/ralw7ZoMgoJZo0EpSiHe+fWQeqwxcQogjg5jzM5ar4U2Xc
	 V+VS8teUk/GCDNr9Ab02MjF6odsUJVg58xU+2IpuqHjuN6/A1veG0p2AJ9wT3m3vNM0B/
	 BAcxuKwS/+Ho8a1EUqaqmLn8IPKYYHLn768Y9iOtcy41HoJT2vricILk5IvXdIEjfyxev
	 oash4juc9T5F35p/8pplUM80BE0qnZzRmA8tGhmjyN4q3k2MvzqjyD77WIU/eV4VNWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796002340;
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
	bh=1/TMMja1PQz3N0PhlySv0lJax6h9Xz3+AdmqlAJMICY=;
	b=e0sL+vh344MKjSl6dTfaYdjUDxqjJHpMR/0Jk1n4sVAVAtGV8N6WnvuVt0qJ9G08zWeE
	 +n6g9/nK8ZNgqb05A3OecVRcHgXX1Ptqg2AmXT/2meaJ7vbzyxNm16hHXTQsZ73UdH1rH
	 06VxmQk1oSLVT1knrH3JzW/Zk1TJGo5t3+hDsqpGXchdgE+Giaq2iK51sBBdyQINQnf0H
	 fUT1MO9f79S1XdI4k2NQ3+x1gGbMWU0zf+1/yOGa8kOChHDssDiovdk/FRMfyMtwUQhzK
	 qou82j23nRvZ8CSDVjBqA+wgLKe/Z0AC4lMMtph/DJ3EWNNPjsicJ9UoL7o6QxGZogw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.107
Received: from TYDPR03CU002.outbound.protection.outlook.com (mail-japaneastazon11023107.outbound.protection.outlook.com [52.101.127.107])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3131F606A32A;
	Mon, 30 Nov 2026 01:32:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3131F606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wHH4ZwzrptgpgIq0KN3wV8tbprWe3jbKaFlA/T66gFldzaxTcPMeDoIcq4k18rO7kNMDtsDhoemEz9fgDG+jVlam6/f6t/IgFszBz/xlW91oooDAxUeOEQH2itC7iVx63in906x0cXqja/NNQmlELzFlXpG4tM15w6XpJpg0JlJXeZEibqPfukB/S580wEjuoXxiFrprALkhHUyyNkixwKKtKcIU6OJryGoA5circhZpS0/vw9/RsNrwedKhI+BuiZ966wMLWOqpCyqxJ/3tPXGWcMGaUI/QdXVJdlkcR7Cd8A6LEzEE1Q/fSnFy0vYJpGrXBlkwDUYu9MmY6zsrVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1/TMMja1PQz3N0PhlySv0lJax6h9Xz3+AdmqlAJMICY=;
 b=kksnqeVL5o7jNWyq6BlhQyCdIqVd7pXGoW5iMEyx8yN8Z5v6OsIS1L1tAuvOApea9MNTjkDirWSaXdsllw3gnP+TGJGxOyqbj6fkYZV8Y+4q4SCxXsg1e8h0whLIrxBzf8R9zYf+UsFTJ4Wl2AOxtIwft4njQsRz+Vpes5rLDvm9bHOMjwQFK4m/ENvLF2Wla93LUq9Wjokm8RTNA9y+vYldQO8dIe1MrqiRh7qVObKQauC8A8oP5/HUU0ZRNYgF9tI/hyGOh/zHXBuxSNWpIlGLqwNci+MDukw6vvmTz8taTD6YrV6K/K9JJa2kKzxEpgvq5NiTxblpx6GUBu2/DA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 222.71.101.198) smtp.rcpttodomain=cixtech.com smtp.mailfrom=cixtech.com;
 dmarc=bestguesspass action=none header.from=cixtech.com; dkim=none (message
 not signed); arc=none (0)
Received: from SI2P153CA0003.APCP153.PROD.OUTLOOK.COM (2603:1096:4:140::20) by
 OSNPR06MB8953.apcprd06.prod.outlook.com (2603:1096:604:49c::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.9; Mon, 30 Nov 2026 01:32:18 +0000
Received: from OSA0EPF000000CD.apcprd02.prod.outlook.com
 (2603:1096:4:140:cafe::49) by SI2P153CA0003.outlook.office365.com
 (2603:1096:4:140::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.3 via Frontend Transport; Mon, 30
 Nov 2026 01:32:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 222.71.101.198) smtp.mailfrom=cixtech.com; dkim=none (message not signed)
 header.d=none;dmarc=bestguesspass action=none header.from=cixtech.com;
Received-SPF: Pass (protection.outlook.com: domain of cixtech.com designates
 222.71.101.198 as permitted sender) receiver=protection.outlook.com;
 client-ip=222.71.101.198; helo=smtprelay.cixcomputing.com; pr=C
Received: from smtprelay.cixcomputing.com (222.71.101.198) by
 OSA0EPF000000CD.mail.protection.outlook.com (10.167.240.59) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 01:32:16 +0000
Received: from hongliang-System-Product-Name (unknown [172.20.64.180])
	by smtprelay.cixcomputing.com (Postfix) with ESMTPSA id AD2DE427EFC7;
	Mon, 30 Nov 2026 09:32:15 +0800 (CST)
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
Date: Mon, 30 Nov 2026 09:32:15 +0800
Message-ID: <20261130013215.2967912-1-hongliang.yang@cixtech.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261121-friendly-slim-jackal-fecccb@quoll>
References: <20261117022858.2210212-1-hongliang.yang@cixtech.com> <20261117022858.2210212-2-hongliang.yang@cixtech.com> <20261121-friendly-slim-jackal-fecccb@quoll> <20261122033600.25806-1-hongliang.yang@cixtech.com> <20261122034004.27137-1-hongliang.yang@cixtech.com>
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
X-MS-TrafficTypeDiagnostic: OSA0EPF000000CD:EE_|OSNPR06MB8953:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 6a1b8291-f781-4ad5-de52-08df4e81c4e2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|82310400026|36860700016|1800799024|23010399003|4143699003|18002099003|22082099003|56012099006|10067099003|261026140227099003|261028144727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	axzPi5o0oDpYdFDqomD4TTME6rOCUrwYT5ukbQa1FRS6DzuOeozgGnW6cWSZdu7900CJpsCmv1VZv13PZ5y99U/XqZ5HohVYwaIfzTpqngcHY1btOFsuWTjsJxuBUSF0yUjTB6UBVE61krip+nelPQo8OtEH5TFBx3eoxAQg0+GF2RwsndVaAQWXV3Lg2A/8kma7ZB3mY21Sbl+jq88/aLbS70GjsYba10LNgMJRKcJKOY1IXq/fOX94STA5hSTaFfU7pBt2h9md1NKLWznFqgmD3gWhMBCF/JU6iNtTo00aLmoi8AHMgioMlBvzeHHszx0KJfWbMypv0rqyXKHNkouVCCG7AfrqQJtQpqZpfZQjBvX/dvSZxZPMeD2sslAjp1C7oHhH4HUEcr/NeeBpjdF5tEr1LmgI1OlIzTgH4sxL5VI74oJUsO3ymqq75dLAz9509aXngWU5T+Y3jGoxw+/58MupUDn72Mv7IyxOSo6581Fv7j8Xot0qzHmO3p9kB8f6x1r5StsCfPeNxT3n1Z0GvKeW5E6d4GXclwK5NpNchynBpCyslpYNIfRzSAm2zyVfMvwsIjoGHAnwdmwNgEOmi0w1g7ZAq2RxTPa/6Zvm0yzoj1ZL9C30uhpeqUelAx0QUOPMgOPrdk+NTckK6A==
X-Forefront-Antispam-Report:
	CIP:222.71.101.198;CTRY:CN;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:smtprelay.cixcomputing.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(7416014)(82310400026)(36860700016)(1800799024)(23010399003)(4143699003)(18002099003)(22082099003)(56012099006)(10067099003)(261026140227099003)(261028144727099003)(261022105027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	EdCOFs1909HXN0p8eDeym/VVQts6BDSAk6FPfP5gktlkr4j8CHj+uPKeMX+wXYzqAAh3sFp7qfK0lg7LPXV31C59S3OWte5v6Jmg/XEFKYNVBk4OirF+AWxoJHPuhJxahbvm1z4TdjjiY2WtYL8L5eafqB8LwWyYBNAM53MmWGVcPYmpBcWIW7wEVMoJ+mmQXCpS5mMTdtJEaamIOstEvgDz3I+3DO7sEY9t31vzeo+NDWCqxSH/kzJDkw+vwPKGqkwDFULZlv2TUACuoluZiHtiBFqohjnSwaQCkmdMkfCMDhbdtF2sofx7DttIoOGsLzRjsw2HAA2W+5OhXAIrhYqIEcgeOAZ40mrQq8TR68cQlbptAKT2VyZSFdefaTj0jKHIYaJRK6v7TaObmUfp4p2+Jobhz5u0lOFoSpuIa821aRUPF9mljMDR7bNFS9EQ
X-OriginatorOrg: cixtech.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 01:32:16.8778
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6a1b8291-f781-4ad5-de52-08df4e81c4e2
X-MS-Exchange-CrossTenant-Id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0409f77a-e53d-4d23-943e-ccade7cb4811;Ip=[222.71.101.198];Helo=[smtprelay.cixcomputing.com]
X-MS-Exchange-CrossTenant-AuthSource:
	OSA0EPF000000CD.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSNPR06MB8953

The v9 series is out:

https://lore.kernel.org/all/20261130013200.2967788-1-hongliang.yang@cixtech.com/

The binding is unchanged. The reason it stays a single provider: it is one
instance of the PHY IP with two lanes. Both lanes share the register
block, the APB clock, the reference clock and the reset pair, and the
driver programs them in one sequence. The per-lane registers are the two
PMAs inside that instance; the SoC has no per-lane clock, reset or power
control.
