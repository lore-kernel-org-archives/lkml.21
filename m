Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798255458;
	b=ezu06UZhnDJulDxPwNww9ADclka1yZgDtZIHZsSS7PlqmnucrkrZlLMNDgD7ubIF21Te
	 dRyblAoQueScwRK7iYwi4KJl5uB8DzofbIuyu/ZaJN+tKAWizT85lTz53SIH5JLrfTnTo
	 eyg7aKwYt8oZTY/noQOnjxXADHgoz9/w7TsUzyJha0VadG+mMHbk8u7WRNcHVCo4Bt5qV
	 yIkuLLcTquCnjOywMPyGn0raFZDYUI24XJJAPTq24r5hQgiTu24n85OsrNuyKtkHYn14g
	 mhHf5tlzq7AThGFJwZpr7jwv3HR2XFGt0D0gsSMM7M/pUJ35ukRQLnIknLOq2dFJHsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798255458;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=Cr+lpESHlQfzZmrxdPpwGZf9znrk+rNf9UmcOMxTfp8=;
	b=W819CUOed3eLQe/Na1nO4GbqReqybUj6TT5gLm+EXzpBtpdwyxTa2lMpAGmryWS2geLF
	 oiNRN4+tephZN0BKArouo3cetTtzfrQd/mw49mvzCevpVIjqYU4vu/EF5AEAzhrCJrlQJ
	 S3sjtBoxGv4PrlOUOSah0Zm8ycao1ui06N2Oh+H0L70Yssg9yocyvoc6MkJnOJACGO7dg
	 YxGEURUxsafU9dN8dtASRuvp1T+bWvxH9vryLQ9gnAjPWyCwojjoVV7soLtaBdTNEhV3b
	 EPCJRQFJLRa9Do3vaMRzNHOzZNozw6B15JhKbcCRIX1n6g5fvv2w83iYUREqxBv0xtw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="y24I8qY/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.46
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012046.outbound.protection.outlook.com [52.101.53.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2706B606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 03:24:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2706B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=y24I8qY/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Dm9u7BhiqPeUxp1NFG0656Lvc8LJ77YexeZpGKt9H36c7NZZcag9G2LL7keMniTMRGWnGeCr1lJULldUC8trp+y2qnIe9sm/N2pBIjxpKe1PQ7ol/v9lXKmpOXU2/fPw2AuXXt5aB4O+/A7158izK73rHrTmfLymIVP4rt5wBAcG4jB3jBj5Q48q15Dr/zUO06y0LNi3xWIS3ujeMORYp7khkXVhPpF7qFHp3/iqcVmnO/XVZiagY3TnTolSnc4T+lvsAJwfWv9jwQVgrsciD+Wlku0s/AF5MsvbxeoK24VZc4l87JzFy664o3zJvtZNEQZX/5If/aY/AESUUxWCaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Cr+lpESHlQfzZmrxdPpwGZf9znrk+rNf9UmcOMxTfp8=;
 b=mvOEyjSpjWZ8bOj00Rz+C4r8ONRi3/gH9Azzb7rzyEO8AnA0zqpAspg1OI6a11NLKpl08SVZ4h4V6giM4zoW3DTXPLpUMbf/oysJYT50SQAk+XRKnfSifbaQglQuGDFkQ//0wzEsAM7ByYz69HY9vHy0NGJPeM9FYL2gNuvUqfI3H56XjtBvSlZAKGMrDVlQNEBZvUW5KGE5N3UzzIv9xKDIQ9wB20Q2qqaTP9m9EGs83CWvIDrHxybXSmxgAXuUJTiWJ/uq/DUSyvG4bw36NiWdznT9VVOJ7xJZ33DSYgaIcI9Grf8/9VN4GbXUWYT+7xXrh/Q7SDrTKLKYkrwJqg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Cr+lpESHlQfzZmrxdPpwGZf9znrk+rNf9UmcOMxTfp8=;
 b=y24I8qY/iHRLYayoznDk8LPFj3v/rchWm8srj85kqbSZV/5BjRYLHFdtJeHovIrebYjPjAQLa96QvJ8xjL3WZ4wITNqiv2IucljjkEwqQfAP6yF/X6aiLgLQyKGLpelVB2EzOqxsb2yqWwEy1Xslp3ledNw4c87Soxe6jrubqCQ=
Received: from DS7PR06CA0008.namprd06.prod.outlook.com (2603:10b6:8:2a::15) by
 DM4PR12MB8498.namprd12.prod.outlook.com (2603:10b6:8:183::11) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.13; Sat, 26 Dec 2026 03:24:14 +0000
Received: from DM3PEPF000265BF.namprd03.prod.outlook.com
 (2603:10b6:8:2a:cafe::1c) by DS7PR06CA0008.outlook.office365.com
 (2603:10b6:8:2a::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.13 via Frontend Transport; Sat,
 26 Dec 2026 03:24:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DM3PEPF000265BF.mail.protection.outlook.com (10.167.23.180) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Sat, 26 Dec 2026 03:24:13 +0000
Received: from purico-9dcchost.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 25 Dec
 2026 21:24:11 -0600
From: Melody Wang <huibo.wang@amd.com>
To: <x86@kernel.org>
CC: LKML <linux-kernel@vger.kernel.org>, Tom Lendacky
	<thomas.lendacky@amd.com>, <ardb@kernel.org>, Melody Wang
	<huibo.wang@amd.com>
Subject: [PATCH v8 00/11] Alternate Injection: Secure Interrupt Delivery for SEV-SNP Guests - Guest Support
Date: Sat, 26 Dec 2026 03:23:33 +0000
Message-ID: <cover.1798253969.git.huibo.wang@amd.com>
X-Mailer: git-send-email 2.43.0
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
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265BF:EE_|DM4PR12MB8498:EE_
X-MS-Office365-Filtering-Correlation-Id: 2d00aaee-2e5d-4a14-3823-08df62ffb72b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|376014|82310400026|36860700016|23010399003|1800799024|11063799006|56012099006|261009223027099003|6133799003|3023799007|18002099003|261028144727099003|261021130227099003|261021123027099003|261021135927099003|261021121427099003|261102130727099003|261102123227099003|261022113327099003|261022105027099003|261022075727099003|261026121527099003|261026130827099003|261022115727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	haT+9MxQKKhbKraElMinLVRlbsM50pLONibgP9HK58ivN2+VBTVQt6r1aAoQ40HVtEFkXov1TmqLU/putrAbtjhnSroeOTn9cJS8Nx274lbJKg2HwJ376GWstZbQV5Btv5MmhSOn4Zuzhw+ZQaPdtfGdwygZs2pdbbJLqY2sDDBEGDV4fkqg7jpTJeJZ1Hz3x288QTiTdAvabNeuZASeb0cw6RJoityFVGGh0yc4OICPHRaVZd/gjZ8cF8X3ldVN1p6HUeKsaFmEx97e24x5wHkrZxdXuDcBuwNAim14dzF6tytgH3DJZjnU0HCYHpTkIgw2IiXMOZyreXWXhPxMMjEjkNOiUzt69IruaOLJlz72kIQpp8DGlBYKUMskMUjy+7RYv3Ke4Mw2892O9puUqgyC+Q3g+HCMB9eDeoK/F84sDo/hRDRUdelMdAi4DTM/7pXWVKcXvv4yBRF8PI+KRnlZ6ImhdwmqW378x3XzsFuWskZMLo0lPgn4VrSWGhcH7klAxEjWcEd1Lihu1Sic/oqC7yKd2HGmqluIGWL4hnnHZBKfxQ0QMthuoEAKYlwIEiZ2cy5rvttaW+I2Ns5Sbg74icGCyRkxXytwX4xPxNBNbV7NvUQNXxyzpoAIjsjt+Bm/CAkxfqSZiX4vRd+ux8QuUEXUB4tNVU9hHuwjfupS08HRNxxjJjOammlHlDKfJ/Ewv0E1FZoHkv8LAhs/8g==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(261223233116899003)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(261009223027099003)(6133799003)(3023799007)(18002099003)(261028144727099003)(261021130227099003)(261021123027099003)(261021135927099003)(261021121427099003)(261102130727099003)(261102123227099003)(261022113327099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026130827099003)(261022115727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	xEbFoIcIlwvacsgq2M7wOLcLqPTMJo2Xmq2c00AeADMSR+SQTDtrJNUE+N/iRD1JGK82aLzP6e0xDLqvIZrYqif0I75uoq880xug0ujcqMkTtoTmZkKXMsnf2tDzD+2KGcX7HoINJ2qduWPtlTevSV9jpp5zlvaxhsWYcs9s7635lg+8np7zEJgV8fTi6yJQ0zPcgb0qiYbCIv2ebQqFReDrgRKMxDh25h2KHLJYKIkZ6HMqrARNfnNSjVlhGDgRfWT+3QcJQHGAt0vUIKYygcJjzBHikkmiaCqjpf5cCHGNddZKGCk9BU9cJDfS4e6OhOjvKDLGRi3oQeDmn82Iyiri5bCfgkZlojHqFr96ywc2ljfE2CCueuLLoHWA95T5j9yH9kwWuJHU8vL1vbC0Aazun4kwvYrrkNCZ8fC2ijY3HGzojTwYNJmnfYeot576
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Dec 2026 03:24:13.8336
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2d00aaee-2e5d-4a14-3823-08df62ffb72b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DM3PEPF000265BF.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB8498

Hi all,

This revision addresses all review comments from version 7.

1. Added one patch to prevent KVM PV EOI and PV IPI overriding guest owned
   APIC, and put this patch in the end of the set for the maintainers to
   decide how this patch should be handled upstream since it is part of KVM
   code. Any secure interrupt solution such as secure AVIC will have the same
   issue. 

2. Cleaned up the current duplication of __svsm_get_caa()/__svsm_put_caa()
   caused by commit: 6c43c72748fffd29, Added a new helper function
   __svsm_perform_call_protocol() handling case that no caa needs to be
   fetched.

3. Protected flag backup_ca_active with READ_ONCE and WRITE_ONCE.

4. Added disable interrupts in set_pages_state() when fetching caa.

5. Replaced svsm_data size with SMP_CACHE_BYTES instead of PAGE_SIZE.

6. Updated commit messages for better understanding.

Thanks,
Melody

Changelog:

v7:
--

This revision addresses all review comments from version 6.

1. Added three pre-patches to fix the problem that a nested SVSM call on the same
   CPU clobbers the arguments of the call it interrupted.  

2. Changed some commit messages for better understanding.

3. Some minor code fixes from the review comments of Tom and Boris.

v6
--

This revision addresses all version 5 review comments from Sashiko.

Key Changes

1. svsm_apic driver cleanups: Removed the read-only MSR from the SVSM APIC
   filter in svsm_apic_msr_write(), and the write-only MSR from
   svsm_apic_msr_read(). 

2. Clarified and updated the commit message for patch 5 to improve readability
   and context.

v5
--

This revision addresses all review comments from version 4.

1. As Ard suggested, used a bool as return value for svsm_register_alt_inj()
   instead of int. Adjusted code with it.

2. Added more comments here for better understanding.

v4
--

This revision addresses all review comments from version 3.

1. As Ard suggested, handed over the registeration of kernel guest for
   Alternate Injection with the SVSM to the OVMF insteading of calling the
   SVSM for registration from kernel guest before ExitBootsService().

2. Added a common function for SVSM APIC ICR read and write.

3. Added a common function for sev_apic_ghcb_msr_read/write.

4. Changed some comments for better understanding.

5. Patch "Make-SVSM-calls-preemption-safe.patch" was merged to the tip tree.

v3
--

This revision addresses all review comments from version 2.

The changes include:

1. Moved sev_prepare() from decompressor to EFI stub.

2. Changed "Register Alternate Injection" and "configure all interrupt
   vectors" as two APIs located in compressed/sev.c since they are
   self-contained, avoiding exporting functions. 

3. Added more comments for better understanding.

v2
--

This revision fixes all the review comments from version 1.

The changes include:

1. Changed a few comments for better understanding, deleted some unnecessary
   code, corrected some typos, and some minor code fixes from the review
   comments by Sashiko and Boris.

2. Unified sev_apic_ghcb_msr_write() and sev_apic_ghcb_msr_read(). 

3. Move x2apic_svsm.o after x2apic_savic.o so that the secure AVIC gets
   preferred on machines supporting it.

4. Reworked svsm_apic_probe() as Boris suggested.

5. Updated tools with renamed MSR_AMD64_SNP_ALTERNATE_INJ_BIT and
   MSR_AMD64_SNP_ALT_INJ for completeness' sake.

6. Changed svsm_apic_send_IPI_self() with writing to the dedicated
   APIC_SELF_IPI instead of writing to APIC_ICR.

v1
--

The revision fixes all of the review comments from version 0.
 
The changes include:
 
1. Changed a few commit messages, new file names, variables name and order,
   function names and more comments for better understanding.
 
2. Added a pre-patch to fix the problem that in two functions in the the SVSM
   vTPM guest implementation do not disable preemption when fetching CAA. It
   is moving the CAA fetching operation inside svsm_perform_call_protocol().

   This series relies on this fix too.


3. Removed svsm_do_call() helper function and some intermediary layer
   functions in SVSM APIC driver.

4. Removed the Secure AVIC check in SVSM APIC driver since it will never be
   touched. 

5. Terminate boot when Alternate Injection is enabled in vmpl0.

6. Added a common function for SVSM APIC read and write.

7. Added a new SEV_TERM_SET_LINUX value for Alternate Injection and APIC ghcb
   msr read/write.

8. Reworked sev_prepare() to reflect the error conditions correctly. 

9. Moved allowing all of interrupts right after registering the SVSM APIC
   protocol.

v0
--

Alternate Injection is a method to provide secure interrupt delivery for
SEV-SNP guests against malicious injection attacks. By handing over the
control of the interrupt injection to the guest itself, the security is
applied. Alternate Injection use Secure VM Service Module (SVSM), and APIC
emulation in the SVSM to secure interrupt delivery.

This is the guest side patches. The patch set includes the following:
1. Add support for enabling Alternate Injection.
2. Add support for the SVSM APIC protocol which uses a subset of the
   X2APIC MSRs.
3. Add support to allow the guest OS to request Alternate
   Injection.


Melody Wang (11):
  x86/sev: Add per-CPU CA runtime data and CA get/put helpers
  x86/sev: Switch the CA from per-CPU variables to the per-CPU runtime
    data
  x86/sev: Implement backup CA
  x86/sev: Add a config option for Alternate Injection
  x86/apic: Add an SVSM APIC driver
  x86/sev: Route unsupported APIC register accesses to the hypervisor
    APIC emulation
  x86/sev: Add a function to contain all SEV-specific setup operations
  x86/sev: Register Alternate Injection protocol during OVMF boot
  x86/sev: Allow the guest to configure interrupt vectors for the
    hypervisor
  x86/sev: Indicate that Alternate Injection is supported in the guest
  x86/kvm: Do not use KVM PV EOI and PV IPI on Alternate Injection
    guests

 arch/x86/Kconfig                        |  14 ++
 arch/x86/boot/compressed/sev.c          |  11 +-
 arch/x86/boot/startup/sev-startup.c     |  20 ++
 arch/x86/boot/startup/sme.c             |   3 +
 arch/x86/coco/core.c                    |   3 +
 arch/x86/coco/sev/core.c                |  99 +++++-----
 arch/x86/coco/sev/internal.h            |  75 ++++++--
 arch/x86/coco/sev/noinstr.c             |  76 ++++++++
 arch/x86/coco/sev/svsm.c                |  49 +++--
 arch/x86/coco/sev/vc-handle.c           |   4 +-
 arch/x86/include/asm/msr-index.h        |   4 +-
 arch/x86/include/asm/sev-common.h       |   2 +
 arch/x86/include/asm/sev.h              |  26 ++-
 arch/x86/kernel/apic/Makefile           |   1 +
 arch/x86/kernel/apic/x2apic_savic.c     |   8 +-
 arch/x86/kernel/apic/x2apic_svsm.c      | 245 ++++++++++++++++++++++++
 arch/x86/kernel/kvm.c                   |  20 +-
 drivers/firmware/efi/libstub/efistub.h  |  11 ++
 drivers/firmware/efi/libstub/x86-stub.c |  45 ++++-
 include/linux/cc_platform.h             |   8 +
 include/linux/efi.h                     |   2 +
 tools/arch/x86/include/asm/msr-index.h  |   4 +-
 22 files changed, 633 insertions(+), 97 deletions(-)
 create mode 100644 arch/x86/kernel/apic/x2apic_svsm.c

-- 
2.43.0

