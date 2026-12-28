Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798443177;
	b=ChAKzBsbb0TyEqYAioXXmZpyUJRmLvFQ58Ap+SboCLJyKvm76gvSK0H0qkLiaPhpuqa9
	 jlpH/XdSufUSByUXXfaEgjmpVe331YJYz3COLlrvwbZB4y+qBnr9+qOcJ9NxRCe0nirpz
	 M9ckOAGPqZfkx8Yz0sRP6hqeNdfuXl4RdA+9S9SYJnA6jeR/DFetjzyEX/K/LK5Qk6Juk
	 E0qFygP0ruQTHIKVz1/OVR0jdho5wfHzyxym0q7UOd2HIvM/j1OkJByUizmAhdH+1ezlG
	 4wKgxKRoLnt06sifM/YvWpF1A10oTGfnB8KTfPYyHHmzRdLOojb7kQl3+7FOScvaYTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443177;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:X-EOPAttributedMessage:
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
	bh=JAuNgZvai0WcPJMx/RXftJWxAZImfOsWsyEkcZb88BE=;
	b=TBJrAaBCRzPjrllcmejtEj7FNSuPdHryAM0edrDIobt6LT9AwZwOE5cvmd/85MWpH8oD
	 sjGskBc6D//uSpd9GxIe1lf6o8nZKPKm4FwA4teuC9IfYq7+Uiks59Q7rj3IDaF+poems
	 zE/VhfC513cqQoIR0WQTrcKfMGKlpJ33mA5uW2KUxdyC5QYwYF52deBxwblTa/KSgMcLn
	 XzhnDXqlVjKht+oh58Ju6x5Qvs+wpGmqsWnngijOrZT5miOogVh5fG5uyV3holMJOrvi4
	 d4XIa0sBuAO2iTTv10yDk2keHHWBj3pYAwQztQCbRpoN15oiiJ5DziNoMjgAJqVS2gQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zzPvmX5x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.33
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013033.outbound.protection.outlook.com [40.93.196.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3901606A31F;
	Mon, 28 Dec 2026 07:32:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3901606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zzPvmX5x
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rYDeRqydDlSBifylMJ0/AKNwt/aSZfL8/6PTon7vIpiAgCPPNItxyQCi0sRBNds+Qt3EaUEknEZujY/DB7j1dTUPA2WdHPjeXNiz3+y03l9SslzJQBy6hQStsqrv/3cpoaxGQ3kRhdaIliT4Ns/CEyJBkCjQSOXYouEUjl/OTJs2sn7I9QUJeInyV11hcWO/eJWTLMiWo4ysDgFpeNwHG1tqU6CRWMHKwHCFVqJyDyi9n1iaUTQeKAzAv5hcgV7kNg3LNvR6HV3OcfrJYaW8gKyvllAOZMY7VlqFWsbUZa0DXPmwfcYLzXgqchJ8lVQ4TXAmdWkjo8QUAs0gWS8Dcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JAuNgZvai0WcPJMx/RXftJWxAZImfOsWsyEkcZb88BE=;
 b=EdPKR6d/6UcPZvUqxTvdkWdMVwX1aG8ZabiOdL9MSfImcuuig3dbhfADFjdxO88zWkvyHm4jSKNkC94wNUjNaerXvDLfHlYgICi8VPMfKfI4kMBd58rU167mKw7jHBBV6OmISCJhWrkKl3f4+UCW5XH70WhSOA9gsB9A1qKxzj+m0dASC348cghNOUDX4smFUjaT/Ih6zGZS5ZrT69lsA07+Nv9FKgWNn0ktT1ibn5+Ii1bwkhOwTCTmVh4LShcydQfgzToZy731hMs+1S4iuj6AZlgd7a4SJB3HQ4hDFUKoO0xRxo++VOV///RfA6qdq65rbmeAeAM4M2pFXlXaXA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=alien8.de smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JAuNgZvai0WcPJMx/RXftJWxAZImfOsWsyEkcZb88BE=;
 b=zzPvmX5x+v+xVDqqfiqxpJCkjXeajAvZ/5AV/Bf2XprVpJIOR0/Tw294p0sP3s2OZuFG0xEr4NDFaIsxo+KoSmRT6owTeZsJlxkkHs8Bf3v20Rt+LcvXTYeABmrj+b8yPUp9hr2CfjGA8HzgPtMk3araiZtVbxWEZ/dGvKcBBv4=
Received: from DSSP222CA0001.NAMP222.PROD.OUTLOOK.COM (2603:10b6:8:3d4::11) by
 IA1PR12MB6018.namprd12.prod.outlook.com (2603:10b6:208:3d6::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.14; Mon, 28 Dec 2026 07:32:53 +0000
Received: from DS2PEPF00006E21.namprd05.prod.outlook.com
 (2603:10b6:8:3d4:cafe::27) by DSSP222CA0001.outlook.office365.com
 (2603:10b6:8:3d4::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 07:32:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DS2PEPF00006E21.mail.protection.outlook.com (10.167.23.214) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 07:32:52 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 28 Dec
 2026 01:32:41 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 23:32:22 -0800
Received: from xhdrveggala50x.xilinx.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Mon, 28 Dec 2026 01:32:18 -0600
From: Rama devi Veggalam <rama.devi.veggalam@amd.com>
To: <bp@alien8.de>, <tony.luck@intel.com>, <michal.simek@amd.com>,
	<robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>
CC: <linux-kernel@vger.kernel.org>, <linux-edac@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <james.morse@arm.com>, <mchehab@kernel.org>,
	<rric@kernel.org>, <git@amd.com>, Rama devi Veggalam
	<rama.devi.veggalam@amd.com>
Subject: [PATCH v7 0/3] EDAC: Add Xilinx XilSEM error monitoring driver
Date: Mon, 28 Dec 2026 13:02:12 +0530
Message-ID: <1798443135-2867654-1-git-send-email-rama.devi.veggalam@amd.com>
X-Mailer: git-send-email 1.9.5
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00006E21:EE_|IA1PR12MB6018:EE_
X-MS-Office365-Filtering-Correlation-Id: 0f48f176-c0e6-4f63-fe5a-08df64b4c855
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|7416014|261223233116899003|82310400026|18002099003|10067099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	zBlrGvYQ6GLlrDV8epj3NPSuou1QvStwzmqIHzFRuM7h4WGPakIqLreDet974nev7m6XS3CoMJLTkUuizCgFFnBhM1symc1pPuR6VfNCT3BQcRS/uIxsJd1PjjwGIkBse17ai51SHw1TUkeiqtq+ZrGXG6b0RFmru3LMhzttz4AVY7I5F1B1s3ErQWTvG/C6VtaQCLJ4Nlt5Ppy+Cy2YLdjtycwqpcEz+ZJH/fsg6I8wy6dugvYCE2gwnA5uNBuNz4yJyrFX28BxrZyb8+SnXeiklz4Ijy42+SzmG5E2r11DfLjzAmXWBAlp7lA2vADBZMCmTgF/ZbvRbeXlQHW1Bvm4384wlodiFdwu+30QNbMjZGomG1eJesKPX0+RabsysMLdZVCvpwYzD35RbUrNYdjiw3ONiU5S9EDenGul4Ptqyci6AZPd6Ciq7HdrvsY6muNYckFtQ58B0KYNvQG20rn05sMBmb87SCMFUqsfyZq2B4qEFPAw3L7ks4L+ZMhFAx+GpDYt36mBclpR0WXW8tqSIYFKUvp7mldbvAiwJPXRz18S6JDvDVl7+Zb3j/T8pNHWsaJH0MsUdlr+RJxosZruQ4XP54q+naGJjnMk2SpCAknEKEikA3piaRHOp5q53E4GY78G0cb4M9lkgeAJOtYrenxnei6PRTVMZWnsboNgZc72T4AvYlk7dg2A5XkCHGQ3rWlj71c5WHgYD202Eg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(7416014)(261223233116899003)(82310400026)(18002099003)(10067099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	LJoaJMg4ULkiXJuKyl4EvxjkwuQQDjB1MY8w5HK/2bQzFyahSkZZ19chR4bA31Rf+nd5ayTwu++7cwUeY7gknGaRs4v+at1Mt/4Vwv9GQdyZARLyiyKrA3QSnLXhj6VNNmwOG0IqtML6AU9yhI3M21RM/KmgLf0ltkYFBn7IuIOJwYm7ctYBK+LzecTBao838hz2eG1e5RFJ2VCatQqAJKqnWU5KHin803a+RURm+H1Ord/IvDoo/ZwXxep7KD0KbwRU01CQv4rdL3CtJo4j4xxeoxRj8x77SCvQ9JbIvcTwsQyfoRRYe2TSvGwObJs2fk5etJYWosTC/kld82YK23yLvS7eUQWKwKSu/RsMz/EnEmto4VpVdjI3hMHoIMXTRA1NenLIHH8TzOcLmYumcRA0K/GIqXBN1T32T1f0+PXjI5WSo+/uhYXJ7oXZB/Sq
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 07:32:52.7166
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0f48f176-c0e6-4f63-fe5a-08df64b4c855
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS2PEPF00006E21.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6018

Add a driver for XilSEM (Xilinx Soft Error Mitigation) on Versal and
Versal NET devices. XilSEM runs as part of the Platform Loader and
Manager (PLM) on the PMC and monitors the Configuration RAM (CRAM) and
the NoC Programming Interface (NPI) for correctable (CE) and
uncorrectable (UE) errors. The driver reports these errors to the EDAC
core and provides sysfs attributes to control scans, inject CRAM errors
and read status.

It is a separate driver, matched through the SoC specific compatibles
"xlnx,versal-xilsem" and "xlnx,versal-net-xilsem". Only monolithic
(single-SLR) devices are supported.

Note on CE reporting after a bitstream reload:
The PLM clears the XilSEM RTCA, including the CE count, when a new
bitstream is loaded. The driver takes a count below the saved one as a
reload. If the count has already reached the saved value when the
callback runs, the reload is not detected and the EDAC CE count is too
low by that number. No CE is reported that did not happen. A complete
fix needs a reload counter in the RTCA, added in the XilSEM and PLM
source, so this driver is not changed for it.

Note on xlnx_unregister_event():
xsem_edac_remove() unregisters the event and then frees its state. This
is only safe if xlnx_unregister_event() does not return while a
callback is running on another CPU, which the event manager does not
guarantee today. The wait belongs in the event manager, where one fix
covers every client, and it is planned. Until it lands, unbinding the
driver while error events are raised is not safe. The probe path is not
affected.

This series contains:
- A new devicetree binding for the two XilSEM compatibles.
- The firmware (EEMI) interface and the XilSEM error event masks.
- The EDAC driver, with its sysfs ABI documentation.

Changes in v7:
- Reset the saved CE count after a reload during the CE log read.
- Comment why the callback holds the lock while reporting.
- Document the CE count limit after a reload and the octal input.
- Fix the Kconfig help and commit message: NPI has no CE path.
- Patches 1/3 and 2/3 are unchanged.

Rama devi Veggalam (3):
  dt-bindings: edac: Add Xilinx XilSEM
  firmware: xilinx: Add XilSEM firmware interface
  EDAC/xilsem: Add Xilinx XilSEM error monitoring driver

 .../ABI/testing/sysfs-devices-xilsem-edac          | 184 +++++
 .../bindings/edac/xlnx,versal-xilsem.yaml          |  65 ++
 MAINTAINERS                                        |  12 +
 drivers/edac/Kconfig                               |  20 +
 drivers/edac/Makefile                              |   1 +
 drivers/edac/xilsem_edac.c                         | 880 +++++++++++++++++++++
 drivers/edac/xilsem_edac.h                         | 139 ++++
 drivers/firmware/xilinx/Makefile                   |   2 +-
 drivers/firmware/xilinx/zynqmp-sem.c               | 125 +++
 drivers/soc/xilinx/xlnx_event_manager.c            |  10 +-
 include/linux/firmware/xlnx-zynqmp-sem.h           | 124 +++
 include/linux/firmware/xlnx-zynqmp.h               |  10 +
 12 files changed, 1569 insertions(+), 3 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-devices-xilsem-edac
 create mode 100644 Documentation/devicetree/bindings/edac/xlnx,versal-xilsem.yaml
 create mode 100644 drivers/edac/xilsem_edac.c
 create mode 100644 drivers/edac/xilsem_edac.h
 create mode 100644 drivers/firmware/xilinx/zynqmp-sem.c
 create mode 100644 include/linux/firmware/xlnx-zynqmp-sem.h

-- 
1.9.5

