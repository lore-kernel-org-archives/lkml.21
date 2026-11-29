Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795948716;
	b=5ER/ZhjsikNgAt8eqN1dH9PGN5zxCblhzT6cXrCF7PtgWrCsAhH2BtpzTDHOMViN/1Vq
	 tDN7mI7AA0hdJZXUID90c5cYzWQiLervwqC+xtTVpM0DiKtT07KXo8D6rM/emAI30M/kv
	 6PP08zUqm0cdAzfnwkDcY2LtYh8ao3to5KqGt6X6NbL9FkFPJDIkBJyX7VP/ijj93RjYQ
	 biPP78ktigKviVn9OsEQZhuIIqxEWwqfbnU0AzQdptHwEO2dKI3fjAVL5xDenKRygkKgL
	 F3XSpDz6w5v1J+QMo9GDt0HIkpVC+TqzArSMO07WvlRCB1S3uvtXNOLten56o+9QPlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795948716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=o5ExIy7pAdtrFWVa9T/YsyZJGQmQHih83qYusqFNedY=;
	b=tGapG+lQPQHJt4+ZgLx61EPatEJgEZB1YNgzpuoMPwvWJwLRYidAXcBzsebdo7kSfuSt
	 p2mzTTJQrfiUWPDEnKFlTl3b8h8K8rOsGfWagZso1klYxYHrGXhnrX+NPREyFyQyAzQth
	 10I/H6tqd3wt8zneiXiwrqbdG4pLbbI4YMXqbehWTEv6VuzKG+QP/23deLXMupBmXUOoo
	 wC4XH5+q5fiGLy84nWQIB/rYIQoq/0+muNZgVFAG76mR24l1AwYsPXdyfYzJ310FtaYsp
	 Ad7OEeaN0NYCijVSXBF8c+th7RZWbd1miLT00AWb+TEc7weTb1/E+sCPvEzAIuSt1qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UQnLcToi;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5119606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 10:38:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5119606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UQnLcToi
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so65096625e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 02:38:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795948714; x=1796553514; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o5ExIy7pAdtrFWVa9T/YsyZJGQmQHih83qYusqFNedY=;
        b=UQnLcToicIFNfzoVWeI3Ub7NILUZF4eFMMIyzTGxoZVcFabQBZKUagaUx/VDjxVMGe
         BCiCtJYHqkD1LLfG0OXW+Q/RO4sWuT7ID58oWS7nBGaleCMCfTYRxI2C2MEqTPl1u3gj
         RQ6696wWrhn669rP1Ot4QryNaEjBIdylravW3/srvgF76negLDIp/1eDkDzCooEQukRe
         MkdRnDDB1Y0D1id55qORgvuAeqpvoLAWDV9q2AgVn7f6n0Q2NONiC/yeEr/urHUKvW0m
         QI3YR6O4Ko17T6kGWNuX4aw++G/RDblfFTcUosRnUlxvYynGcU+93DhGy2sh2ROBGbf3
         fAqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795948714; x=1796553514;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o5ExIy7pAdtrFWVa9T/YsyZJGQmQHih83qYusqFNedY=;
        b=aRqPcoy0+hRmgQzZL5IFBojNDafjqZxEGMddUTNQYQsqL9fSnNtYVebRrok0C3QreN
         aE11f49wdMuMwZa1pDvElGjST0ORRBD45+xPSjGWxUst006oMpc8A3gQQaKlU+G6stXd
         YPLZAvqZ3B28twrfGeZ5wJn9dHkd8OcLuhv67cwCF3Q7RH508RyiPVXd1O2BrGaqi1VZ
         fOahC6T/2l/q7dhRT65HASfMp081oxU+gbmLiDgiBqkpdtGuPLQM+THwxgOkklcUzQ00
         CYxfKtHIeBhMzODrar8qRg9md8Cqh95neT2o16z2bYkQJruUBvxAjcFV4ge9v/45humU
         Sw6g==
X-Forwarded-Encrypted: i=1; AL+hErHcwE1U+PZuCwCLvoafDYwE9Ngs8DTd4Ynv/SDQV6Ez7DstVxOJsTNqbw0TpFAODjkzBjOw16JT+w9oTkA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9EY9tXipt7nUrgXCKAvDoQiAr2jBO9JtkFphzY1rz13clIXOsf
	hRluqOHbohMGOG2OaEMrKusxHrwbAEFA3yDbWOsMwLM5sbu/N8Wq6QXu
X-Gm-Gg: AZFdTZflaQBXtovu+zUlblP+ojtX3fNEVpc8V44z45edeOL2mqy6GhB6s4Ca6bi/B85
	8mLaaCDkeGY4vBQhgUHKAEpie5AY4OchMNEEPUXbHVfeFgANgmlveHaHMR2/vnfK/ciuyXornqD
	2IZ5PoURDNm6Sn0vYWlHga0POiPUZNF6NI5pGHZ1EGEZgGgkPojcFsryeUVK0QuFYIFak80cF5L
	0/UKjtF2QQcbTb1Z6lOteUGtjg41mp+U+VbwOeJASKhT4xLDtjeAa+ExI5wWclD4vYyCv2mwW57
	Eyu0BkXd9O4p8gvo5KVW0zlvfo4KLC7I5d9xUUQJqcYiq/8vVo2S840B588T82QYXANpyKG3fca
	6BouZX+9w5Bi0/Wu6ZN1VPJeme6SJ5CAxmpbcwoV9Y8Jh92Iz/h6jJYq5FRbo+IyHJ7NK8gX8xC
	6NZN4iiHTdbrlsBpwbeOTK+7mUI9fk0wAg/GoyO2/az5tFReh33d0K3qAQXGu26n+ILS4E6bb64
	QIKxSpB1ZaVLR3wzaDxQAHotT06X9f02TBda5Aa0ymmdtYEXvC8t5jMGGcqH6xcK8sWz5DkruXv
	tTlHsnEi7QNjzMDALEWdpu21vgVJPey0pR1fNKMzMmTsfth9RDz23L88pjclZScnOmZn2HKPwL7
	4XgjQFHE+cl7e2C8GJxUzhoO/9q5TMy6Vv4vV0hEiSJFbKZWaC+tUG04LTJV8G24xrOYUj0DEOn
	DOfsBlSsRaxH0r
X-Received: by 2002:a05:600c:3b8c:b0:4b7:6c16:7b43 with SMTP id 5b1f17b1804b1-4bb8881d019mr586791345e9.10.1795948713986;
        Sun, 29 Nov 2026 02:38:33 -0800 (PST)
Received: from fedora-portable.taile4b802.ts.net (2a01cb0082e4ed0003fef01df0cf8b0e.ipv6.abo.wanadoo.fr. [2a01:cb00:82e4:ed00:3fe:f01d:f0cf:8b0e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865b1sm859172615e9.5.2026.11.29.02.38.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 02:38:33 -0800 (PST)
From: Ilan Bonneau-Zamon <yolezz.secret@gmail.com>
X-Google-Original-From: Ilan Bonneau-Zamon <ilan.bonneauzamon@gmail.com>
To: Mario Limonciello <mario.limonciello@amd.com>
Cc: Yazen Ghannam <yazen.ghannam@amd.com>,
	Borislav Petkov <bp@alien8.de>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H . Peter Anvin" <hpa@zytor.com>,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	Ilan Bonneau-Zamon <ilan.bonneauzamon@gmail.com>
Subject: [PATCH v8] x86/amd_node: Continue initialization even if SMN reservation fails
Date: Sun, 29 Nov 2026 11:38:29 +0100
Message-ID: <20261129103830.78221-1-ilan.bonneauzamon@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <Message-ID-de-Mario>
References: <Message-ID-de-Mario>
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

Currently, amd_smn_init() returns -EEXIST if reserving PCI config space
fails for any root device. On systems where reservation fails for one
root, this aborts initialization for the remaining nodes.

Log a warning instead of failing immediately when reserving PCI config
space for a root device fails, so initialization can continue for other
roots. Return -EEXIST if reserving config space fails for all discovered
roots.

Suggested-by: Yazen Ghannam <yazen.ghannam@amd.com>
Suggested-by: Mario Limonciello <mario.limonciello@amd.com>
Signed-off-by: Ilan Bonneau-Zamon <ilan.bonneauzamon@gmail.com>
---
Changes in v8:
- Track failed reservations and return -EEXIST if all roots fail.
- Add Suggested-by tag for Mario Limonciello.
---
 arch/x86/kernel/amd_node.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/arch/x86/kernel/amd_node.c b/arch/x86/kernel/amd_node.c
index b7926ba3610a..14a97df63ce2 100644
--- a/arch/x86/kernel/amd_node.c
+++ b/arch/x86/kernel/amd_node.c
@@ -250,8 +250,8 @@ __setup("amd_smn_debugfs_enable", amd_smn_enable_dfs);
 
 static int __init amd_smn_init(void)
 {
-	u16 count, num_roots, roots_per_node, node, num_nodes;
-	struct pci_dev *root __free(pci_dev_put) = NULL;
+	u16 count, num_roots = 0, failed = 0, roots_per_node, node, num_nodes;
+	struct pci_dev *root = NULL;
 
 	if (!cpu_feature_enabled(X86_FEATURE_ZEN))
 		return 0;
@@ -261,7 +261,6 @@ static int __init amd_smn_init(void)
 	if (amd_roots)
 		return 0;
 
-	num_roots = 0;
 	while ((root = get_next_root(root))) {
 		pci_dbg(root, "Reserving PCI config space\n");
 
@@ -272,8 +271,8 @@ static int __init amd_smn_init(void)
 		 * specific registers piecemeal.
 		 */
 		if (!pci_request_config_region_exclusive(root, 0, PCI_CFG_SPACE_SIZE, NULL)) {
-			pci_err(root, "Failed to reserve config space\n");
-			return -EEXIST;
+			pci_warn(root, "Failed to reserve config space\n");
+			failed++;
 		}
 
 		num_roots++;
@@ -284,6 +283,9 @@ static int __init amd_smn_init(void)
 	if (!num_roots)
 		return -ENODEV;
 
+	if (failed == num_roots)
+		return -EEXIST;
+
 	num_nodes = amd_num_nodes();
 	amd_roots = kzalloc_objs(*amd_roots, num_nodes);
 	if (!amd_roots)
-- 
2.56.1

