Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798441862;
	b=ogaLi3ltJxQWnsmqICDLZ6AQx13c8rEajcRcrTtFZ5eLEZLupEwvepL8rACKGyIzxysn
	 8G5Q9EQTaZ8Sq+OSBoywsCC0NCuAV+qjWd3badz+bRjpNC0da9C0m7/eIfd8qyzqZe2lV
	 D5XupK4CJcxE/aQbGbttksf1SRWwAM/l726LFDyxnzFZ0vVBeSJ45xJfsa657ioaUf9OF
	 VnF5MIFOi3//32lIaLcYxbyG0uJ5PCs3wCEn5nEbmzX556LH6oOVaJXfZqM/nRZ0/OycZ
	 yVb5SfBdWMwAA1C6YO6hUiKURCDVYE456cCAn9c3933BL6IpVWCPym/iWXQYHiJcnYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441862;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=yKiM1tPWucI912/BSXZfkeSJqcDju4PZF/anH9QeejQ=;
	b=QdBUH6D94zFWdMVVGLjlD+tOL6HiPt98oPl6bwoPWvXdcxg3BKKnKbwNh5/MdcyjM78H
	 aNSyuqBYfLz96oQdabXiTKFQJb4aZukVrHlwm+q3/6UUWOQ/Dq3277QuZMqnc8IKyUVA/
	 I9YAN8m8u0xCJx42idvLBTL6LW3anNh6lsim/B4AUeV5bmKspAA/ZcwwnuCqi6V4t/USi
	 whk24sdc83Em9jRIMQYzAOqm46Ng2COxRthlP8bJJY0pYqPcHtIIEIvMu3VbWzAEQVcSr
	 GeqTyOLYgwU2sj6JclrjS9neGnPoHxDJD3LisdYa7WwtnSZniGvW4vcPQP0Q6wo/psg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=z5Q4X4MM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.0
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011000.outbound.protection.outlook.com [52.101.52.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BE4F606A684
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 07:11:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BE4F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=z5Q4X4MM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=giNI+inr0My9GQBNSPDR66Kr2Yg66qr9CLb2E04NaXwCv3d928MboMaOlPtCYrHbGNio4DIMvltajAx0bWGoDR6ISBG0Qatt3sM+luVlMhuGIqVaEljFvUN4wAqN9obpnjft+j85zHtFBV/0rDnxkBjeNgOIeH//ZPMRujW6U5Pe3ztr5Lr286CRSRJ5uwAef19exxr1XQ9A/r5Haq3g1cMRjNkqJ5i6YQYo4Tdr6W46ZbXf4csLvCPucMAyogEz5IzSDmvJYn+Qjxpk5ViN8WZAkGb4gNLpEyvPYYRamjdGXvZPHBqrGXvk3VVTtGV5DGOYrcnp7oOs2xsXIFC7bA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yKiM1tPWucI912/BSXZfkeSJqcDju4PZF/anH9QeejQ=;
 b=KXTqhSFKOIOg7LtsHokEzcgiZtYLkxpIhYsgZD/SmXqxaMGsz8EZOOpv+dnQVPq6YFJqO53ShhBC7wewaxNV0OAg6oQQT3tHRVSdyxW6EBWVFp+LAsFJkAU2CfSnYv7qyvKWia/casmBGyAgQvjNoLPGhPV+8+Mwral12cuux3LAo3hMQ7dljV+n00zqcT7eQgspe6e6bK6FCNumFC7jqo2XFcSBmFNzmnK2HKG509YWsPVBoGZWk1RBWIyqaW7Rzx9/PzwyTPKa3cT2EXotRdbv3EPt43w7OkrKYxgvulCVAYAaIfLA6UzXUV4e2rjYKbwt6oTI5AtFZ5pNZwFeow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=bootlin.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yKiM1tPWucI912/BSXZfkeSJqcDju4PZF/anH9QeejQ=;
 b=z5Q4X4MMQSu4MJtn5GUm5+NjXmYDhqNSzh5PNqJNOo5ixd54SSuYZ+hfE5TZYzM1F3u3qC0ISmp0a9TKY7YpBdIdqvVmyi4G4eHN0FjNvsO/Ou1cBq8a8tmllOIbIDNZbmJeUnbwxa01GhQZSmvE2rJgEUooSfCe40W+pu2DsO4=
Received: from BL1PR13CA0437.namprd13.prod.outlook.com (2603:10b6:208:2c3::22)
 by MN0PR12MB6053.namprd12.prod.outlook.com (2603:10b6:208:3cf::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 07:10:59 +0000
Received: from IA0PEPF0000003C.namprd03.prod.outlook.com
 (2603:10b6:208:2c3:cafe::29) by BL1PR13CA0437.outlook.office365.com
 (2603:10b6:208:2c3::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Mon, 28
 Dec 2026 07:10:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 IA0PEPF0000003C.mail.protection.outlook.com (10.167.249.73) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 07:10:58 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 28 Dec
 2026 01:10:57 -0600
Received: from xhdshubhraj40.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 28 Dec 2026 01:10:55 -0600
From: Shubham Patil <shubhamsanjay.patil@amd.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, Frank Li
	<Frank.Li@nxp.com>
CC: <linux-i3c@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<michal.simek@amd.com>, <git@amd.com>, Shubham Patil
	<shubhamsanjay.patil@amd.com>
Subject: [PATCH v7 2/3] i3c: master: amd: Serialize DAA FIFO resets with IBI handling
Date: Mon, 28 Dec 2026 12:40:42 +0530
Message-ID: <20261228071043.864331-3-shubhamsanjay.patil@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228071043.864331-1-shubhamsanjay.patil@amd.com>
References: <20261228071043.864331-1-shubhamsanjay.patil@amd.com>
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
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF0000003C:EE_|MN0PR12MB6053:EE_
X-MS-Office365-Filtering-Correlation-Id: f7cf5066-bbf0-4bc1-9d57-08df64b1b8fe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|261223233116899003|36860700016|23010399003|376014|1800799024|11063799006|56012099006|261009223027099003|261009221227099003|3023799007|18002099003|22082099003|261102123227099003|261026121527099003|261028144727099003|261022075727099003|261021123027099003|261021121427099003|261026140227099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	1bnn73tZ5RYZRW8aOUBGYHYJZPPKj6+W1iB296CQyrDBRDhjx63XFJKf4j5Wq6X7JJaST5LuADeqWUg8z4elPGzi8wIn+B2Ytdpo4fD0P3W5BT4FAc4SS9Xovvry4jgrtJEasGU686Px+WlYZU7H6LenOh0eLknBVBK1t+jBQ0uPEFZSxzY4703BbUqeasTVi4+UC6T2ho775yBh1huDSXSY1JLx82EEX8LSvPziamN6i1GHm5z4PB+QYQSAzkpwVkhTdJjts2rESTYdsAkxdNSw2D38dl3ozdCcv1Odu0OSpSLZ6Q1XkoDOFiXh/HAG/RqvU+bsYNnSkR26LP9SQpU2kIAmCoTVHgOJvOLVgNVlKqsGCLG1vRpNcBUkUy3HKBuwGAMLSt8mDLsadjx/8Ldgu88g9bmlz350qscpTg55atAgpmDTBvJyXeFeux2m0fC9npHXqQV1nIhVcKuoJTcl3RTwDAnllS3Edp4hiOAUfa/alBwC61uCVUFnLtvHzfyLSnkJU+OqVBCGeP+XhdG4wS6VWAzRX6imXQzLnOUCjOHKBEZYk1Nv1zVDk1iZD8W4FsHbGCU8W2uAHKwdmFKVdxXJI3y8U876uIoTVuPyUcNG6kec67vrjmEKlFJfqx0zWvYdTtwFveSucpt+ELTSJz/Xs+pS2Hal/H4Y9EW1mQ51w932RhYvfCv511ol/6j+wglFI3GKg5Hf1caRsQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(261223233116899003)(36860700016)(23010399003)(376014)(1800799024)(11063799006)(56012099006)(261009223027099003)(261009221227099003)(3023799007)(18002099003)(22082099003)(261102123227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026140227099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Ip7ec4lNHtY9sAGN61aQgK1X/q/WYHD811UxNZW1E9llAE5hoqf7sMG0qsJZnRv5kSWdV5/GWu4D9t9IOPCbYhFFrMyUl2Qw+2HAQJG+yjYp9nacM0uPmxbiskz3hn4qrrOQUmjO1pd2TlQANb0J6z01mUQtpOFXnKCrJ+rQX1Q2smlImvyvScZLecyYvKZKlFCnLqAIeZzcGnvvRewV7s7jPUhuD8aHF9kKQnoLrQr1CR/Yf4rWVeNH9A9xhUDLUjLhQpfo1b06OARXGEcBPz/PwW5ciWcnEPLQGFlod4G6aETrjbbULx7MjpHFW6bqDANlrMjFLNJrXbGNj1SOLR/HwGMHBmYwE7vxbHyNaqBl5wPxLj//EggJi+0Tr2QYbNuQumDi1M2GKo6Z+CcEutWEpKrprYOpokppTwMhQr/cNpAG7wCaOfe842ynpUtl
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 07:10:58.5222
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f7cf5066-bbf0-4bc1-9d57-08df64b1b8fe
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	IA0PEPF0000003C.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6053

DAA resets the shared response and read FIFOs when it runs out of
device slots or dynamic addresses. The IBI IRQ handler can access
these FIFOs while they are being reset.

When DAA runs out of device slots or dynamic addresses, hold the
transfer lock and pause IBI handling before resetting the FIFOs.
This keeps the IRQ handler from accessing the FIFOs during the reset.

When a DAA transfer fails, the transfer code already resets the FIFOs
before resuming IBI handling. Remove the second reset from the DAA
error path.

Signed-off-by: Shubham Patil <shubhamsanjay.patil@amd.com>
---
Changes in v7:
- Split this change out of the v6 IBI patch.
--- 
drivers/i3c/master/amd-i3c-master.c | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/drivers/i3c/master/amd-i3c-master.c b/drivers/i3c/master/amd-i3c-master.c
index 32eacc0eed59..c8df49acd5ac 100644
--- a/drivers/i3c/master/amd-i3c-master.c
+++ b/drivers/i3c/master/amd-i3c-master.c
@@ -815,6 +815,16 @@ static void xi3c_master_resume_ibi(struct xi3c_master *master)
 	xi3c_master_suppress_ibi_for_xfer(master, false);
 }
 
+static void xi3c_master_reinit_quiesced(struct xi3c_master *master)
+{
+	guard(mutex)(&master->lock);
+
+	/* A failed IBI wait has already reinitialized the controller. */
+	if (!xi3c_master_quiesce_ibi(master))
+		xi3c_master_reinit(master);
+	xi3c_master_resume_ibi(master);
+}
+
 static int xi3c_master_common_xfer(struct xi3c_master *master,
 				   struct xi3c_xfer *xfer)
 {
@@ -881,7 +891,7 @@ static int xi3c_master_do_daa(struct i3c_master_controller *m)
 		/* NACK on ENTDAA broadcast means no devices to enumerate */
 		if (daa_cmd->err == I3C_ERROR_M2)
 			ret = 0;
-		goto err_daa;
+		goto out;
 	}
 
 	master->daa.index = 0;
@@ -895,7 +905,7 @@ static int xi3c_master_do_daa(struct i3c_master_controller *m)
 			dev_warn(master->dev,
 				 "DAA: reached %d devices, stopping enumeration\n",
 				 XI3C_MAX_DEVS);
-			xi3c_master_reinit(master);
+			xi3c_master_reinit_quiesced(master);
 			break;
 		}
 
@@ -903,7 +913,7 @@ static int xi3c_master_do_daa(struct i3c_master_controller *m)
 		if (addr < 0) {
 			dev_warn(master->dev,
 				 "DAA: no free dynamic address, stopping enumeration\n");
-			xi3c_master_reinit(master);
+			xi3c_master_reinit_quiesced(master);
 			break;
 		}
 
@@ -930,7 +940,7 @@ static int xi3c_master_do_daa(struct i3c_master_controller *m)
 			break;
 		}
 		if (ret)
-			goto err_daa;
+			goto out;
 
 		master->daa.addrs[master->daa.index] = addr;
 		last_addr = addr;
@@ -949,10 +959,6 @@ static int xi3c_master_do_daa(struct i3c_master_controller *m)
 	}
 
 	ret = 0;
-	goto out;
-
-err_daa:
-	xi3c_master_reinit(master);
 out:
 	kfree(pid_bufs);
 	kfree(xfer);
-- 
2.34.1

