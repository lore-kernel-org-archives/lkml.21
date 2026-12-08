Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796706308;
	b=Q85jN+NGGogDFSc6piB3+TncemQGi9KCLJgR4uWV5P6vOZxLY5cVWvHTlhbEl14pGs3t
	 Wpt79/zXAe/z1JEBlScuMwZ23wgUUpEMrqu+wKvgpOrmFG+pVaAdmbMjSborIqrhQHx7a
	 WhpDDGECCk5U41wafnlOwAscyfT6KaHj75XxXrwL8YO7b9b9L/rmWaEuNcobzmkfxqHYo
	 UkUPvoVs0l777/Zv+NdQUPVHvKU1WajrjWYmdXaEsa6VxwbuShNAASnvSn2+6F37Z48Qp
	 t5ODTtyVkcE8UHSSma9rvQfqh0vHfy7c+yOAWIJv0MPlsUWq0gh72QRwxLb7LUehUUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706308;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:To:CC:In-Reply-To:
	 References:Subject:Message-ID:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nVRdsQwiK/8mrHnLgS6qGvFmMiX9gHAPe7vD8T0Q6KA=;
	b=RdzxJyeTu7spWaa7V1izhGJtJSi2RsbT+OslSiyYy1Ucr81UIONm4wqmsPmzAUpMEzk/
	 gvnOkp1fbuDKtC2bTXBIFM3v3zGkxEJckXdOx7mQdR474p0WwUhPr6auwBmS8mmTM9/ky
	 SyHBu2260GP8noojqTIHSVmg0a9LXKJWuL0SJfivvPkF3ITiVBZox+kdXbf898RDdfiHL
	 NOYQbxXBoUhZip18aVd8FaSR4tMeNauXvh/9K8A6M3buO/WqlmEOh0Fbn1lwIXW02Gq25
	 Qzn2haplaCiYVlUnfJPDI82PKgBaKjS2Q/QBUHai4skXwMmd4TA7z+/EeIrxrja2iNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=WRQMsXds;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=PbM2IfFd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DD85606A31D;
	Tue,  8 Dec 2026 05:05:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DD85606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=WRQMsXds;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=PbM2IfFd
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B81b8OF605099;
	Mon, 7 Dec 2026 23:04:55 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=nVRdsQwiK/8mrHnLgS6qGvFmMiX9gHAPe7vD8T0Q6
	KA=; b=WRQMsXds55OaTXJSiFq80c//IzgZmBcAfpqQ0QkMJ1kUsMXy4xRkXDWXf
	bF446Lw12gSVHgOMQyKbfsp/gzh/X6XNctEn/4wtU7mXAQK4oxT2limyqfri6q8R
	GcFsimjbxSU8PQKKurlS+BGvEPEwA97Tvg2OOoBGTlPj1SGSutKXReJ5StpM2fTZ
	BWEFmTBs+UW1yNZe9XcUUlLA1B7mXTI0y4dYbv8/GSdW9fbCNo7WYk6Ew6Vc9HMx
	WsN7dKPBz/sZ9cpglzsWV7sJMX66pfG+ubKi2a1EPaqiNiyvjtS/R/DgtAaxX9sC
	4yDD76Sgj+WSG+D+TAal+rOvaJzyQ==
Received: from ch1pr05cu001.outbound.protection.outlook.com (mail-northcentralusazon11010068.outbound.protection.outlook.com [52.101.193.68])
	by m0384305.ppops.net (PPS) with ESMTPS id 4je8cw8t38-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 23:04:54 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EqjIW0nt5XOUtkt7V1HUv2EEGzQ1K5ZsWYyBnRQmzifn1T02fkcji6WyTagpT8aS9OvoSnTW0VEvxuT2OlfnPET3tGhFC7BbezMrDnCD3yC79JuBk3VE0Mf9HQdiWjyWOpsp9W32F5hVB4hw9uP26U5Samu4LvlEWkbMqKcnjvh4kNDPu7AfC4xfpRZqhgTX2HguTdba3yer/lBD7R3PZLzBmF71TtdaqnQqguraV7ELsVz1bVQmTI6WJVRT11Hznke2eeWLF/n7+RUbMraIXZjrIpnC2/Xq7YOdAaAHSRxRqMnnXUoiNjQedou4kWJf5ucrUk6c6bfZU6WjaJ7JtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nVRdsQwiK/8mrHnLgS6qGvFmMiX9gHAPe7vD8T0Q6KA=;
 b=lTPEIHuzCDF6pxvBUYZAO9PqN/C/H9MOLxVi80pH/zDsFbqtbs8ko50lUSvRB1rPj037nCxEhYo+9s/mV7yIaFHeHn+sK5wa4MmNrLELwj7k2qb530BOaGL5sGdbJmIyfV1UQIsoELGC6FxIfvpE1dXi1C/FFD/IH9VMDqXJiyzpkxswNjRmjLKW3u6c0OFKzpovx26cv+bs1pr4ppgxXZACPQbYn9vI5vxrCvNbsymyKueq+DN/1CY1MO64Lpu2hg3ez6QwJ7X8mNbpkXI10wZGNzu6oHPXZQYw4ES/pmHJXOwX4LjqK8724k+NeN/fdZZQ/Ti4hHN1BSj182IgPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=toradex.com smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nVRdsQwiK/8mrHnLgS6qGvFmMiX9gHAPe7vD8T0Q6KA=;
 b=PbM2IfFdJZ3kaNo6+B1e1vAvM/qXnvqfovwc3QrIAEQhJ8uMKK9/IoO/pHTKP2w7Ice/qdUQNuCjwbq+3NLv8a4BBNN5RUIJfwTAVdmbtF5GsiMOZhrR6lww8F+8bW8XF/BtfSARPBGLpkA2snTlVYgxLCfhbM71cIRTwf3YO5s=
Received: from SJ0PR03CA0240.namprd03.prod.outlook.com (2603:10b6:a03:39f::35)
 by LV3PR10MB7844.namprd10.prod.outlook.com (2603:10b6:408:1ae::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 05:04:51 +0000
Received: from CO1PEPF00018865.namprd03.prod.outlook.com
 (2603:10b6:a03:39f:cafe::39) by SJ0PR03CA0240.outlook.office365.com
 (2603:10b6:a03:39f::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Tue, 8
 Dec 2026 05:04:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 CO1PEPF00018865.mail.protection.outlook.com (10.167.249.149) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 05:04:49 +0000
Received: from DFLE207.ent.ti.com (10.64.6.65) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 7 Dec
 2026 23:03:59 -0600
Received: from DFLE203.ent.ti.com (10.64.6.61) by DFLE207.ent.ti.com
 (10.64.6.65) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 7 Dec
 2026 23:03:59 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE203.ent.ti.com
 (10.64.6.61) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 7 Dec 2026 23:03:59 -0600
Received: from [127.0.1.1] (uda0132425.dhcp.ti.com [10.24.50.130])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B853uw4420987;
	Mon, 7 Dec 2026 23:03:57 -0600
From: Vignesh Raghavendra <vigneshr@ti.com>
To: Nishanth Menon <nm@ti.com>, Tero Kristo <kristo@kernel.org>,
        Rob Herring
	<robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
	<conor+dt@kernel.org>,
        Francesco Dolcini <francesco@dolcini.it>
CC: Francesco Dolcini <francesco.dolcini@toradex.com>,
        <linux-arm-kernel@lists.infradead.org>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>
In-Reply-To: <20261107202157.163218-1-francesco@dolcini.it>
References: <20261107202157.163218-1-francesco@dolcini.it>
Subject: Re: [PATCH] arm64: dts: ti: k3-am62-verdin: Add RPi Touch Display
 2 5-inch
Message-ID: <179670623464.717138.14870453270432592775.b4-ty@b4>
Date: Tue, 8 Dec 2026 10:33:54 +0530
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
X-Mailer: b4 0.16-dev
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PEPF00018865:EE_|LV3PR10MB7844:EE_
X-MS-Office365-Filtering-Correlation-Id: 50587756-ce96-4291-378d-08df54e8c967
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|261009223027099003|13003099007|22082099003|18002099003|56012099006|261022105027099003|261026121527099003|261026140227099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	lj4zRPU9YN86ZZls8IQYV0vXc1JIv2umf+OHK/pzoveIpntw2U3Z3JQ4xcY1tM7zlKU/qug+30QdkcPyD9eFdi1bF3yi1GHR9JaoptioH2g8kXPuaXz6PCg6GaS4QcQIV1Mg4WtP1fPRz1+HXZB9i0Kz2O5AtbZa88yTEqf0buwwkLtt64YboiLWAqQN2jkinvNNGdZVQ2cL2j05gC+yJjeSKtKi5byWlRbNggfTvRwG2FDxYugG4w5V9HaU2z79jv/0wOxRcMS+NSN619DbRdb7POTe18PZpIeFN27XiiKiq0Z380j6pmvdJhdbmTWVmBHcosL7SjdYb9P/+KEIxUM0kPa+7+o7fpiMrHsF6jX0QREOBtpo6qzC320A1aueXOhp42aPeN5/MQ54G2qSX6wVGZ+skaFWVvUN0BnCWG147BogPC8DExUhSj7+3DVy9jeYpiO/is1U1+SOuSkURIV9jUALVOrv6uLKRPxX/5vVajgOuh2SGvWhKDegyAbCcSATEmynRASbl81KmIuEQ/7CLNbkAWsvSxytx9yD2H8WzScjCxCl3DSAChbmuI+uEv9pnBoksQB2cN/OVFqohV+4CBSTRXirvDxyRR5xMT6fnlUq+hVqFl89LPtSuIT0wHuKAJwdkwNpyolREZU5PLYqMOlLtynA2Bgf50ogNFA=
X-Forefront-Antispam-Report:
	CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(261009223027099003)(13003099007)(22082099003)(18002099003)(56012099006)(261022105027099003)(261026121527099003)(261026140227099003)(261022075727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	mzuxhDQMU2RpLMh23GyRK39nxNSUYVniHeaqcTQPCbce8Nq2lnx8SGQ1Vm5SO+sfE+Y8ksSDbuzczAUHijHVxx29EO4k9SvGTu/ygQgSbUrqjlJorg5F/dj+yyHvpMk/oKQSwUvaBXLuk5UVuv6rkm5wbyGpuYbUKNH7knD9CiKZQugx8MmFIejrDt3M5lljyluyk4ItZ4F1NC7+7Ipl2/1sb6I9KFJdCzboUvR7Q7i1oEKRQrtXuDlHmiqlfUkWiUN47bKo+zH70mdpiHf4P1vA+BC96xDYGZVejUY5rKObaOxeVBMeypoNASisZqtI4Oi28Zp1ExEjeWo5HKI+5B27Jk13NTI22BVFhFYmumhW7J6CctrIbp2ccgeS/AsRa9shYu4yK6iDG3diD7XiL0daj7fTt3h6fxncP/EE5z57XqWLNZ505+xGtDVXTUH+
X-Exchange-RoutingPolicyChecked:
	BFAxiBasWT+nmI7T5wFwY/s5EYBTzfcKwfQZSTNs0MYDM0w6b/bFrwsrjxHd90oBHa00vsXDUGp9Da5KS1CHk4PvegNBH5psfOJLvbCsL2JIzZp82Wwhnt/RgydnSxpDKt5/+gVnpYPAYy+YqcEqMISVgtDC4NMBIZEcKxlw+pWASBSCHPG2Xc8ksCM+fx7kjK8lFAjTk0nfb8f8wh0uzGzVNG49S1QlFz7NI8hrINfQLpjsgccnlqyZqRRtMhfcWtoL12ZOjChVrfPFRJfMaQl1dKGYqdks9kwUL6+iY8rZGtJUTGulX2xskRDUJrmuFwumzLiQCvdiZ3wDY7j0jw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 05:04:49.6710
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 50587756-ce96-4291-378d-08df54e8c967
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CO1PEPF00018865.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR10MB7844
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyMCBTYWx0ZWRfXxozNsKbg2ivD
 2pQLoMb1THeG7x0FGiAVcMbx0VAGJWP/eVcEb6hfhjzj99g9mZ6sZmdMsXSUkcMkTjcRLVGDRVa
 YJT/AXx6DDBy9U5lv0IwhzAxNbcngbI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyMCBTYWx0ZWRfX17pByDjX4zKA
 HkOpB1G3fP7G8nU0wA1K6Toi0a/VnAqFvdezsWhg5rbDJXydQFbAV2roA4EpxY9xpOMWjw0eoH5
 4cT9VECavjJ53r+SzOudb8IeMKjFYNSe61xJLjarSK0vO0c2A2G8XGqnQW485kQQDdlDfbmdW1q
 gv92tPnisPNZOYNK9lSXkjzh3Z5rNtTfkhNIBamGovRkUBUBbhAYJOyMy/OVAkJ58xvfd4ll3Xx
 SViCQi8PNfjSzQJs3ME7uG+TV/ah4n00ZAYux5LIlm0dh3c6gz5okse2d7NC9WPxlDCFokIWKAH
 Pwnlia3rHE3J/Av97UEAEMKCVaxs76dCcansMgE0COCup/GanrfjJhF/rfH8x5/2e26FnhYRb0Y
 4z8f9FpSUkafEYZDpo9BDnLKmnfu0hqsFRjdSoSEe3CDrnvN1bSOWrAoz6R1MFboop0xBazo985
 sVMn6OOxCMf+fMTnEbA==
X-Proofpoint-ORIG-GUID: deX0UF7o7b1ARJLQR4YfKv3DaNBkHCFI
X-Authority-Analysis: v=2.4 cv=AZIkjHXG c=1 sm=1 tr=0 ts=6b178ff7 cx=c_pps
 a=k/S6D1Pxv1bk3xTbD0KMJg==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=VwQbUJbxAAAA:8 a=o1kACPpZKAZCWsj7fAYA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: deX0UF7o7b1ARJLQR4YfKv3DaNBkHCFI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 impostorscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080020

Hi Francesco Dolcini,

On Sat, 07 Nov 2026 21:21:56 +0100, Francesco Dolcini wrote:
> arm64: dts: ti: k3-am62-verdin: Add RPi Touch Display 2 5-inch

I have applied the following to branch ti-k3-dts-next on [1].
Thank you!

[1/1] arm64: dts: ti: k3-am62-verdin: Add RPi Touch Display 2 5-inch
      commit: cdce787158b7896730ce248fe85827a31b8d3c3e

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent up the chain during
the next merge window (or sooner if it is a relevant bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/ti/linux.git
--
Vignesh


