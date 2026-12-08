Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796739213;
	b=XYhoYrKVDoQ+NfaxsuPHQI7yS1OcRzoKgLoMvWKtdDsxGw9WmTg2woL/Vpenx0/0vc3I
	 22OK6cmr2jJleODcaVZz9tU+1VoNRTL09EDMfAN6rDjTPtg5Ix/K8r4xtRrMB43pC6As2
	 GOLD12slLISr/Xe3uXY6AZDR9wSVymjorpzSu1OwSFbTuWNlxw/FMwLPvvN1OsE8rMTiY
	 Jq1xu5NaQ8h8RdjIiD5UeIfed1jyVoVlaXf0QMUySNVetEGl00EGgCZYVMYcxdb0r6TeY
	 1WuS6o7/1vCFpSDu9Dw4CpK6lmdh8AL9JOUOYdQ1vhix9iqIQgTKpwrCZSdWbHk9osw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739213;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=yPZT5uF5PhIHfo802ddOJT3UwZWcfq5iYUsy17rwNpE=;
	b=vye2H9u/vyTl95nacDHv78fJTfLVNZG7ysx5JraT9rj96HOeOhbF+ViSDFUiBCJDu15a
	 fe3exSFQ/nfolBt7YPLdylVavVLawJV9xhVCrI1QAlXxn63kmDQYBECehGhdHr5+vNm2W
	 A+bHEOvYxnEQ559vakyvO4lEpmWJZ7BmNUsyb9U/uQ1SQsFw4qeDpsNASUxAHqpJ5tLbh
	 xcqwAwZFZ1Q5KbTe/2Ok15jt9M/HPXbf+ed4StIq+AvQiSvJ7PB9K/nKI8hdYrj+hV3Bz
	 Gb6KJiwn5TJJonFR5230lJc1QCmHGwWG2EkFZ7Tj4RENXkmrNY5Fwf6/Gn/Kqn6RGOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=RiYr2SbX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.5
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012005.outbound.protection.outlook.com [52.101.66.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3ACB606A33E;
	Tue,  8 Dec 2026 14:13:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3ACB606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=RiYr2SbX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Nm2+tNH1W4PzhOOTV0sn1LDMZ3rWurXMn0pLbSrfz3SBQgkswzRQTgyfMPuQRpeXVvzGDMsBySIw7lzP0VgtxIOfbE1UfFCUKabodmvgq++cm5e3WDuAb99doFl0hIDQZyL81k7B2/z0fg3hC3Fd7t0KB0hVms7UgFJHxMvuT232gBkuo9LgjT5BiqfXEq53U2mOoAJ0AeV/8ijyUf9TPc/LnI+sp3DgDnoKVHR/0oxAd8jhAoBXAeHEjtW6UvkzegU3B0cxFmx30okNFq96ETlK5PfXBwoV6fKtqXNG1ihYlkI/MFjEIPm6u4m7WvYgQ5aqH4hv4d1dOsOFsbCrlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yPZT5uF5PhIHfo802ddOJT3UwZWcfq5iYUsy17rwNpE=;
 b=A0iMrX/dEUgddeqDSSYA9sR6wWOxpjKz+tCkGstxcLBq9QNgYCyK3GI+1YpT2f0K/s5otGMKwgkcZuUxldG3hsHSuKzvf8mhXAf5YuvcEvEmTLNM3UHLeQFUM2HhEaToKRZTPAnlZcT732YjPQ0fNbb47MYBymyA9yrgDrLdA0+zmUe8Y/RRg4MbJczvROpXSi+bqnrQZ8I2e7g+O2Me/uVQt245qVdugGJvMDPJ+VXyPz6CJyZfPs8o1ckKHqtiYJE0KfJmyQmJoSVpjCTxAw4HWDlIDnuSSxoXh2xrP8iXU+b6ZvcbqCxwwoyDCTxX4+f/bTo5AYXaLQlZye828w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yPZT5uF5PhIHfo802ddOJT3UwZWcfq5iYUsy17rwNpE=;
 b=RiYr2SbX3tjrdUQaNHrfEJhtkbvwmegJ+4Gni2wB9mfK847D7vPoCA3Ua38Ycl7rAVjPIFx06ofFECXPP45IdwJA38yhssrh9lmenjcZk+IUpYb97JAeZWdmADupzrA0xONzXqH6d3YmSdN3xpYAUG7CsYzh2YbQO3l6KM25dc/1eFNiiVKuZoBojYJe08Gfqz/gO6wRGxANaXGkqE/y/62DoXobXRMqn5ORVdu9/rrcwF78cXk9d8uTzjQO6jDhoOJMagqp6+MXAuUDMmYOyZydZdbxVyoApUuKmB3VN4AWaAEYXWEvR7vjwh/jmNHfy0nvH052u+zWRl1WudPsGg==
Received: from PA7P264CA0522.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:3db::21)
 by AS8PR10MB7708.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:628::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 14:13:28 +0000
Received: from MI3PEPF0000848A.eurprd02.prod.outlook.com
 (2603:10a6:102:3db:cafe::1b) by PA7P264CA0522.outlook.office365.com
 (2603:10a6:102:3db::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 14:13:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MI3PEPF0000848A.mail.protection.outlook.com (10.167.240.137) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 14:13:27 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 15:14:50 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 15:13:26 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Subject: [PATCH v7 00/10] Add STM32 TAMP nvram driver support
Date: Tue, 8 Dec 2026 15:13:18 +0100
Message-ID: <20261208-upstream_nvram_reworked-v7-0-d525bdd0b66b@foss.st.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAH4QGGsC/33P0U7DIBQG4FdZuLbLgR6g7Mr3MMYAPTg0axfoq
 mbpu0un0Zna3ZzkTw7ffzizTClSZrvNmSUaY459V4K+2zC/t90zVbEtmQkQCgyY6nTMQyJ7eOr
 GVGaitz69UluFBi26Wjdce1ZeHxOF+H6RHx6/cj65F/LDzM0b+5iHPn1cqkc+7323cFhtGXkFl
 RTcc8W19BTuQ5/zNg9b3x/Y3DOKK6m+IYki+dBajYYInF5K9Y/Egat1qS5SUNJAgwZ8+EfCX4k
 DrktYJI4IAtEoi7iU5LUk1yVZpLYNunWBO2GapaSuJHHjJlUksuVf3nsBDv5K0zR9Al8mpLhEA
 gAA
X-Change-ID: 20260909-upstream_nvram_reworked-f84a4b37817c
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Maxime Coquelin
	<mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Christophe Roullier <christophe.roullier@foss.st.com>, Srinivas Kandagatla
	<srini@kernel.org>, Russell King <linux@armlinux.org.uk>
CC: Simeon Marijon <simeon.marijon@foss.st.com>,
	<linux-stm32@st-md-mailman.stormreply.com>, <devicetree@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	Patrice Chotard <patrice.chotard@foss.st.com>, Gatien Chevallier
	<gatien.chevallier@foss.st.com>, =?utf-8?q?Cl=C3=A9ment_Le_Goffic?=
	<clement.legoffic@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF0000848A:EE_|AS8PR10MB7708:EE_
X-MS-Office365-Filtering-Correlation-Id: 312b7b74-d46a-4360-168f-08df55356dea
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|7416014|82310400026|1800799024|376014|10067099003|261021133027099003|261021130227099003|261021121427099003|261021123027099003|56012099006|261026130827099003|261022113327099003|261022115727099003|261026121527099003|261022075727099003|261022105027099003|261009223027099003|261026135527099003|261102123227099003|261021135927099003|261028144727099003|261026140227099003|18002099003|11063799006|6133799003|13003099007;
X-Microsoft-Antispam-Message-Info:
	mnByKfRn/aVSm4jvOndszT3SNeTYNPjXthUW6YCBba0YszCMN80OpQmw1rUAUh/y1YI0LjB5v+wRGGvcFqNZFCXRjcVkEXQxz351CBMy+S5dwB/ui47XKIC5MzOdSJ1M86XAbzRtsVHX/k5AS9BbKNT+7hpMjwSpvM52svC16E9KSnwjPjp6gLwV6M9We04CoMax2a4TL0hFaF/8Zl5ukGksikI4v7kGYtRa2YMBOo2gg1LmAqlUhP6N0HoVPMKgdMYq0C0co/wiqUw/cxxZvyPEIrD4EgT4KcJRSD/9QmjNfoLANLKJ25nEIxwT3IzM75lddI7Q8X/Uu1ig44SAMeXXTFMEsSvGXlnq+WAxRUw8MsExGHz1ffC31y0QkjO1+HJpCaa41z5OxJnORDc32zqllVyJTq/pZURJ53g2+37QcCXGQrzd7uPIGrMGx6VWSN1xCyZzDn6DKvEhDiTDlLyM7ZB0FZxCo9eELoy6ZL37sdzFNe/L7T6YRT17votbTXmubo+P8gkKyhnO8/o9bsrE5vFmRfY+D4lAS2i/Z4mp5wEWJ4J3DnHlX+yWxvCMCa6T6r1y8SwugHgPsBk1Sv2F0OFXAiQCjuJydT+i07O0ubpWJF1Zqiz9LXVgH/X2c1LyEojD0dsXI/AFx6nEpQ==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(7416014)(82310400026)(1800799024)(376014)(10067099003)(261021133027099003)(261021130227099003)(261021121427099003)(261021123027099003)(56012099006)(261026130827099003)(261022113327099003)(261022115727099003)(261026121527099003)(261022075727099003)(261022105027099003)(261009223027099003)(261026135527099003)(261102123227099003)(261021135927099003)(261028144727099003)(261026140227099003)(18002099003)(11063799006)(6133799003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	4aNzvhhT9b9XaJ/2ZBFX/tHiQbfCj1y+dlR+UVAtxPGyfBAg/juU8iMWjRU+hDCoh/iiRfhJuaIUFpg54nCFdQxqWVU6q52kD2IR1xxjuDPkDp8jHRqGkBaEaxzk+YbETLaaiTh5Rad9j2Yb7Q/9nwaUxZCdhFHyesTLnQtZC7RzWLYvk+Q3iSiXhOsvCKVRwjdVkltZ+4T/H7LuxMVDAnWMUCkTruwfRqHJjQ7E6TutlSD0RSEaXCsZmfuCrZgCZyfKlIMl8zZ4XyjmzKqciB0+7epRFhWDw611joePklLc7An7BTH1He3B7/mPn4Pknqa82UyeicAOHqzFssPmlUTdJh+kHSSdrlb2JNL9U3Y+Olg8oDIa5KGk0kfQhKZL+BCJFn2Pec7S3QI+D6cOIE/iitD8wonzNeX+fyDZKVP8f1Lqgrm4QrxC0T1enQEu
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 14:13:27.5232
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 312b7b74-d46a-4360-168f-08df55356dea
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF0000848A.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR10MB7708

Propose bindings and driver to enable TAMP nvram driver
support for STM32MP SoC's family.
It allows to expose TAMP backup registers as nvmem cells.

Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
Changes in v7:
- Fix Sashiko remarks for st,stm32-syscon.yaml.
- Fix Sashiko remarks for stm32-tamp-nvram.c:
    - update some return value.
    - update offset_aligned type to u32.
    - add backup register range check in probe().
- Link to v6: https://patch.msgid.link/20261124-upstream_nvram_reworked-v6-0-ea0cfccc20b0@foss.st.com

Changes in v6:
- Enable NVMEM_STM32_TAMP in both multi_v7_defconfig and arm64 defconfig
- Remove "Co-authored-by: Copilot..." from patch 2.
- Update conditionnal block in st,stm32-syscon.yaml.
- Fix indentation in nvmem/st,stm32-tamp-nvram.yaml.
- Link to v5: https://patch.msgid.link/20261105-upstream_nvram_reworked-v5-0-ddf7dbf1b298@foss.st.com

Changes in v5:
- include DTS patches previously submitted separately in https://patchwork.kernel.org/series/1176665/
- Link to v4: https://patch.msgid.link/20261104-upstream_nvram_reworked-v4-0-144024496a44@foss.st.com

Changes in v4:
- Make usage of of_device_get_match_data() wrapper.
- Rework ioremap of syscon's memory region to avoid overlapping
  between parent and child node. This allows to remove
  bkpregs_regmap_cfg declaration for both STM32MP1 and STM32MP2.
_ Add select MFD_SYSCON in Kconfig.
- Link to v3: https://patch.msgid.link/20261016-upstream_nvram_reworked-v3-0-f65908490cf7@foss.st.com

Changes in v3:
- Fix issue found by sashiko-bot:
  - rely on the already resolved priv->data->nb_zones instead of
    of_device_is_compatible() to set priv->bkpreg_access
  - Fix max_register of stm32mp1_tamp_nvram_regmap_cfg and
    stm32mp2_tamp_nvram_regmap_cfg
  - Update zones_end type to int*
  - Replace both memcpy by put_unaligned_le32 and get_unaligned_le32
  - Link to v2: https://patch.msgid.link/20260930-upstream_nvram_reworked-v2-0-cfda749ee0b7@foss.st.com

Changes in v2:
- Update commit title of nvmem dt-bindings's patch.
- Add required compatible for patternProperties in stm32/st,stm32-syscon.yaml.
- Fix issue found by sashiko-bot:
  - Add freeing compartment_owner.
  - Replace regmap_read/regmap_write by regmap_update_bits in stm32_tamp_nvram_write_byte().
  - Update error return in stm32_tamp_nvram_read_byte(), stm32_tamp_nvram_write_byte(),
    stm32_tamp_nvram_read() and stm32_tamp_nvram_write() to return the actual regmap_read() /
    regmap_write() error instead of -EIO.
 - Add freeing field and update error return values for stm32_tamp_nvram_get_backup_zones().
 - Update error return for stm32_tamp_nvram_probe().
- Link to v1: https://patch.msgid.link/20260910-upstream_nvram_reworked-v1-0-521c16175cef@foss.st.com

To: Simeon Marijon <simeon.marijon@foss.st.com>
To: Patrice Chotard <patrice.chotard@foss.st.com>
To: Srinivas Kandagatla <srini@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Maxime Coquelin <mcoquelin.stm32@gmail.com>
To: Alexandre Torgue <alexandre.torgue@foss.st.com>
To: Christophe Roullier <christophe.roullier@foss.st.com>
To: Russell King <linux@armlinux.org.uk>
Cc: linux-stm32@st-md-mailman.stormreply.com
Cc: devicetree@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org

---
Patrice Chotard (5):
      dt-bindings: arm: stm32: allow TAMP nvram child node for syscon
      arm64: dts: st: add TAMP backup register in stm32mp211.dtsi
      arm64: dts: st: add TAMP backup register in stm32mp231.dtsi
      ARM: multi_v7_defconfig: Enable NVMEM_STM32_TAMP
      ARM: arm64: defconfig: Enable NVMEM_STM32_TAMP

Simeon Marijon (5):
      dt-bindings: nvmem: add STM32MPX TAMP backup registers
      nvmem: stm32: add TAMP nvmem driver
      ARM: dts: stm32: add TAMP backup register in stm32mp131.dtsi
      ARM: dts: stm32: add TAMP backup register in stm32mp151.dtsi
      arm64: dts: st: add TAMP backup register in stm32mp251.dtsi

 .../bindings/arm/stm32/st,stm32-syscon.yaml        |  37 +-
 .../bindings/nvmem/st,stm32-tamp-nvram.yaml        |  58 ++
 MAINTAINERS                                        |   8 +
 arch/arm/boot/dts/st/stm32mp131.dtsi               |  34 +
 arch/arm/boot/dts/st/stm32mp151.dtsi               |  83 +++
 arch/arm/configs/multi_v7_defconfig                |   1 +
 arch/arm64/boot/dts/st/stm32mp211.dtsi             |  31 +
 arch/arm64/boot/dts/st/stm32mp231.dtsi             |  31 +
 arch/arm64/boot/dts/st/stm32mp251.dtsi             |  31 +
 arch/arm64/configs/defconfig                       |   1 +
 drivers/nvmem/Kconfig                              |  12 +
 drivers/nvmem/Makefile                             |   2 +
 drivers/nvmem/stm32-tamp-nvram.c                   | 695 +++++++++++++++++++++
 13 files changed, 1021 insertions(+), 3 deletions(-)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20260909-upstream_nvram_reworked-f84a4b37817c

Best regards,
--  
Patrice Chotard <patrice.chotard@foss.st.com>

