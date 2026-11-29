Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795991699;
	b=F47hWv8wTV0D4TlXkOGGw2xzsrinW7hiNrBb9ES/2NniqovJiGM/wZDlob7MNiyHGQLP
	 /I/dAKp46j15UMFpb5Z3XDALhrzkSNvEttzQMPvwI+n4SPzJfCDKtKzKgogHStLshJ+JB
	 nXIVUDkKS2Fw+js86b5tvvbc2lgSF2GtUA9RR/00mN8ASKX6avhVcmfyv+9OHZ8ZojGFX
	 cI+lIHNAH7ZnQCo1cQNUKtU2puTT0zXWHrpgn0LKmaUC9Iv0MwtmlYi/lB1/fXI8Lwls7
	 2JC+1ps6XQYZbmL1j/cyfSOpr3z77Bi++vIymK2RC1tWT4rEH8m3uZuTdznHvu3X02g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795991699;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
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
	bh=kFlHkrnjlXj9IeSQ0ShbMBYfmHbonaBOEhmFtV3+x1c=;
	b=Sg2i23xod0CriNztBW0cAYUeKC7aSuUM3Xo+VBJHc2bZey4b0EmK/2g0Qz41m5FWXciC
	 ZEW7jcYQhtJImQ2GK9z3Uvki/9HEr9kYQqxUL0jAnFoh10ZmV1BwD+f7ALQXI7ES597Of
	 hkE0QRk478Y7pYux317CLfFhJkqEOhb8dGVoe7M5YGgtpm7XMnxfdDGReOsA5xzcmx2HA
	 rVCJd+oZjsowfkEcQEzyv3JlPTXAZT584LwmKN8kxtfhNKwD2o9iRsjWR4OPvi81IC85a
	 fOphXIYqR4DWLY1/JgW79XWIL0m6IRoqnlFPcPUjcs+V/ozozcJ11bzf1e95lpYfT5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=rkOQeSYX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.8
Received: from DM5PR21CU001.outbound.protection.outlook.com (mail-centralusazon11011008.outbound.protection.outlook.com [52.101.62.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA9E9606A325
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:34:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA9E9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=rkOQeSYX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oF0/6e8ZW9EjmUOXKMtY1dReTZFkwXUm+IAd9nHH9/vzim9VQleLqGVtJn0+rxAyo7exn8TiLz1YUK3V08qblFeWh4EP9iTyUjED1PhyMhsammP6DwKcIjGDq3OpiIEGBeeiXf2AI5+8nkgUIugF6a3ny1ejhI4NuBkIhH+Lh7qcuRqTIWRtwVvh71npyweLcKnpx3hIt67QFru0Wj9oKF4LuxGbLaHogqI9WptnzMr9dc1ZjMUHsxucG6/0J7P509+DEUz5lgYW6kIe3s7poGRgcxOpvj8ACW5kFtDE4kxaJCBnU7X3Gwif0A2r9obfm92ktnhU5A9ZPhqZQH+wTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kFlHkrnjlXj9IeSQ0ShbMBYfmHbonaBOEhmFtV3+x1c=;
 b=HWdWAkKtqqGbEBRUOZoHKBk0kU3GHbSJGSuA5zR32hrkatKcAiwB5xbd0GMkqbZIK5VHrD9oIxipy1x867Z4dt6iOAQH0sB1ErvLUVPgNbAKl871+GKm1ClUZH1FSAFL8p/3umC+I6/HmMyfTF/VzbEwl0/uWccqnUFvqUQXZDhuaCGm/cuxJ0w03zOPyNLbUkf+TzE3vd27Vs9RtP3XPiDkbVVKZpir3Y0zr5Tw1GbZLx5PnxwfAZ2gghj6+BbDPOCNpZ3stSgBZD3Cv6dxjv1TO1LxYX0wQ1/LRk98URiJ6TQOKvHcMOGCMrLyojXtK5BaThj2uZxskWnwqeHJRA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linux.intel.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kFlHkrnjlXj9IeSQ0ShbMBYfmHbonaBOEhmFtV3+x1c=;
 b=rkOQeSYX38jK8/21AZWJqQiLmeXbNmlk/MVuTBAdEW5+aMVbiWAEnR9v68zDoQKNaJFEflSLLvelFh7mh0bzNyvQgPDfcvjTPhMB13KOkX/lzWRFQ8g7xbJCxmpRB/4553qce4mCueodT/3o0p31PSa58IbArvlXU6YoWfCZl2o=
Received: from CYXPR03CA0049.namprd03.prod.outlook.com (2603:10b6:930:d1::10)
 by DM6PR12MB4251.namprd12.prod.outlook.com (2603:10b6:5:21e::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 22:34:54 +0000
Received: from CY7PEPF000000F6.namprd05.prod.outlook.com
 (2603:10b6:930:d1:cafe::78) by CYXPR03CA0049.outlook.office365.com
 (2603:10b6:930:d1::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Sun,
 29 Nov 2026 22:34:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY7PEPF000000F6.mail.protection.outlook.com (10.167.247.154) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Sun, 29 Nov 2026 22:34:54 +0000
Received: from BLRKPRNAYAK.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 16:34:49 -0600
From: K Prateek Nayak <kprateek.nayak@amd.com>
To: Dave Hansen <dave.hansen@linux.intel.com>, Thomas Gleixner
	<tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov
	<bp@alien8.de>, the arch/x86 maintainers <x86@kernel.org>,
	<linux-kernel@vger.kernel.org>
CC: Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>, Andrew Cooper
	<andrew.cooper3@citrix.com>, Kees Cook <kees@kernel.org>, Pawan Gupta
	<pawan.kumar.gupta@linux.intel.com>, K Prateek Nayak <kprateek.nayak@amd.com>
Subject: [RFC PATCH 16/27] x86/error_inject: Use CET helpers to insert just_return_func trampoline
Date: Sun, 29 Nov 2026 22:29:41 +0000
Message-ID: <20261129222953.9124-17-kprateek.nayak@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129222953.9124-1-kprateek.nayak@amd.com>
References: <20261129222953.9124-1-kprateek.nayak@amd.com>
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
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY7PEPF000000F6:EE_|DM6PR12MB4251:EE_
X-MS-Office365-Filtering-Correlation-Id: 83dcc7f4-34b9-43ca-2378-08df4e68fd62
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|7416014|376014|23010399003|82310400026|10067099003|56012099006|11063799006|261021121427099003|261021123027099003|261009223027099003|261102123227099003|22082099003|18002099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	iQlR9OWZCiW2hO1wnytfHWMu4PTY7mOy8AVs3CsE+LQ7MuNVqeRyWtMqY5bMEyKZhN/RyvPnBoNYmyfZefT+NJPhAuLcXHAGdOTf5DnCqw7qgQ3yEAieqC0UUcrpnF14ha8GXEeFvR2CT8v2fYj/KiOjPlC24SlPwt15dvtFYNGxuTgf6ZRORfFu67pzHuGGToeV20mL61XWvrKcy55TRkWpQemQvQ02tSTtOR/YgG0BEmwzfF7Ybw2PnEHvE+oftXhDieaY6pBwMB+Xd0iGWbqw7AhSR+GBr+ZM7la7oJ6/Mj/Y5bjseezviK8SgLagGNb8g854Ut3X81zb01bGGLpymN2ieAbzrSB5U/Ma24PUUOsNqP0ygovghxEdU0ExRBmPNISZ8Mcq2HvbS2ocGzdultbB0BZXfhjD44GVyEIiEVgWJk6HBQkqw+ZSTFDrWFzskQh3m9e6fzubctDjLD/zlbz7YD3d+gszxn7Ck2hXK2ASSuvJkaYcnDxNP53wKBJOqoA2ra0/UFAsZaEYBTdeElVKzCYXk2M9Ee6ew/oNmuN3EyaFkWaqXRu2W5pAaSrO7whfnixkcxt6hefln6GB6x0777PxB1mpuXSj8SejLW9OHxOnVwnED04/ts/IqS5FeMBiX6o0vPIQIEL48zFTXVSMZSuV+rKe2w0iu5N+tUGcOt2qYMZo9wAy09KfJ7rX6IhY5873ciKHf4739g==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(7416014)(376014)(23010399003)(82310400026)(10067099003)(56012099006)(11063799006)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(22082099003)(18002099003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	HR36qXh8xTlqfaxbiATbcqpAXW3hepkznRS/qnR6jIiC0ipU2CzQgYo6TftEfrDyDnFOSgjbOdtiLnqnw3srLZUWJdZuU4aLeJkpC8ZtdBP0OIq6/JPgP5Foh1sKlB9GcGUET8SFq+CQpymS3SVcN3CBg0Sd5FKVkK7NNgKuOYq/6BwO/Ky5reZXlJnBy+hxBB3mm+zLO14DX6/gNe2HNi1CCNHi2WYrHpePf/0wW7Jj0nrEfLtNwMWZ9o8VVEHzjczYRh+gjWNI1oWoQNR2ZhntLKvVeqjri7WZ8hw9UNjz/sDFCKqKX0bWrsDkpAtV6Aotke8mg/Eg2s3UwQadKZrUoGKBDQHl5JDL7A0+WvUEMwzCJXGFBdnUg6DwZgYy6uC4seryJSihBQ90d2Hh0TChzjToPNDvgcDE7c9WHBLYIQwf6XXxj1Wy0gSyA/ey
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 22:34:54.3643
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 83dcc7f4-34b9-43ca-2378-08df4e68fd62
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY7PEPF000000F6.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4251

Use regs_set_return_ip() to insert the retun to just_return_func. Unlike
a return trampoline, the just_return_func hijacks the return from
ftrace_regs_caller / int3 breakpoint (much like the direct hump path
from ftrace_regs_caller) to jump to execute just_return_func which
directly returns to the caller's slot.

Signed-off-by: K Prateek Nayak <kprateek.nayak@amd.com>
---
 arch/x86/lib/error-inject.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/lib/error-inject.c b/arch/x86/lib/error-inject.c
index 512a2538596f..f64469d350f2 100644
--- a/arch/x86/lib/error-inject.c
+++ b/arch/x86/lib/error-inject.c
@@ -20,6 +20,6 @@ asm(
 
 void override_function_with_return(struct pt_regs *regs)
 {
-	regs->ip = (unsigned long)&just_return_func;
+	regs_set_return_ip(regs, (unsigned long)&just_return_func);
 }
 NOKPROBE_SYMBOL(override_function_with_return);
-- 
2.43.0

