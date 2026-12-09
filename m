Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809385;
	b=ze+WWgJIHlQrEAvikVOQRkwo3YHDTzCgQGDlikTuZvMN08Y4Ny1TXzryjO85xpJFteq3
	 O5CKb9uLd/HDDxRYNNPygCot+jPkVDYuwNms1fuuXO5eDW+9khMd1ToPFItledUSTT0hX
	 Nu5QsgjF57VZlkbQ241IdaSAqwVQfCV13aWRhHZeyefE01EX4RHa6+QB92wDhrfcrtSbs
	 b2ACrzoSxqVmNIgP2zbCa+j/M3hhi7Mdpf6Bcjy9JwLg17/eB1wxmSj75TeylwuKHNdYo
	 xfesUz49S8t1bp9vkjoXPAuext9tE/0GbgRgweN9g24vW1iQKqwGm+ZXo/QvkU7qTBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809385;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UEakQmvokAQK7D7tfn30ObvvruxFjlCVMk1EEUp2ZXo=;
	b=SwBtMA0BY63q/F4jthGBtfgUZHuK7qxgbO81I2Xm9wcL6m/PICAFgEnAIy2bQ9NoLqBY
	 O+3t+pSis/BIOlzNFHWKkEsHnCNaV6jxzBh24I1eeVmzzqUGYBphUQ69pwCXORfyDGZZQ
	 TXnXhV/HRSpO1JzeRk4NUrnadS9VYksJ8EOzcOrNenWAnCTO6PNCtlQVEFT1DlMbDVgtZ
	 q9RJ4L3RiRKsrhKDfkSSQOYC0gw5Ja8BGO6u2Cq3L7x/wmbp/p02GHXY6trZiP0bERNib
	 wQOD7bdUAq8M7L8a/vGdtsl7g2pcmKGe2OkOagnoAk30P0xKNud25tc7O3pPyRPtyRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=vNTThSLI;
	arc=none smtp.remote-ip=115.124.30.111
Received: from out30-111.freemail.mail.aliyun.com (out30-111.freemail.mail.aliyun.com [115.124.30.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 774DA606A32F;
	Wed,  9 Dec 2026 09:43:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 774DA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=vNTThSLI
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796809380; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=UEakQmvokAQK7D7tfn30ObvvruxFjlCVMk1EEUp2ZXo=;
	b=vNTThSLIUJaj64YP+rKTW1YsY+h7PYh73zroGaKJlkhAlQS502uLJjsSHeYD/3/u47K+5QNvozIbborMx1xI3YdHifyydOPYT0YnBs3ophc7jZJidPZk0zWqHzeqC8jhuWQUYEUxemixM2qSE91tUMJarbRP+EJwenLcrrpqIrA=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=16;SR=0;TI=SMTPD_---0XGtMf9G_1796809376;
Received: from localhost.localdomain(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGtMf9G_1796809376 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 17:42:59 +0800
From: Baolin Wang <baolin.wang@linux.alibaba.com>
To: david@kernel.org,
	hughd@google.com,
	ziy@nvidia.com
Cc: liam@infradead.org,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	ljs@kernel.org,
	baolin.wang@linux.alibaba.com,
	linux-mm@kvack.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] mm: shmem: don't expose 'deny' and 'force' via the kernel command line
Date: Wed,  9 Dec 2026 17:42:41 +0800
Message-ID: <5cbfef77032c2c5e69ee7b4df68d209c8e4f26c3.1796808953.git.baolin.wang@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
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

Based on the previous discussion with Lorenzo[1], the 'deny' and 'force'
options are testing-only configurations and shouldn't be exposed via the
shmem kernel command line. Instead, they can only be configured through
the top-level 'shmem_enabled' interface now.

So drop these debug options from the shmem kernel command line and update
the documentation to make this clear.

[1] https://lore.kernel.org/all/6e4aae7b-2c71-4109-945c-6481efde3636@linux.alibaba.com/
Suggested-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>
---
Note that this patch was split from a previous patchset [1], and renames
the parameter per Barry's suggestion.

[1] https://lore.kernel.org/all/cover.1789701677.git.baolin.wang@linux.alibaba.com/
---
 Documentation/admin-guide/mm/transhuge.rst |  4 ++--
 mm/shmem.c                                 | 12 ++++++------
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/Documentation/admin-guide/mm/transhuge.rst b/Documentation/admin-guide/mm/transhuge.rst
index b187d618452f..0a8265d1cb55 100644
--- a/Documentation/admin-guide/mm/transhuge.rst
+++ b/Documentation/admin-guide/mm/transhuge.rst
@@ -389,8 +389,8 @@ is not defined within a valid ``thp_anon``, its policy will default to
 Similarly to ``transparent_hugepage``, you can control the hugepage
 allocation policy for the internal shmem mount by using the kernel parameter
 ``transparent_hugepage_shmem=<policy>``, where ``<policy>`` is one of the
-seven valid policies for shmem (``always``, ``within_size``, ``advise``,
-``never``, ``deny``, and ``force``).
+four valid policies for shmem (``always``, ``within_size``, ``advise``,
+``never``).
 
 Similarly to ``transparent_hugepage_shmem``, you can control the default
 hugepage allocation policy for the tmpfs mount by using the kernel parameter
diff --git a/mm/shmem.c b/mm/shmem.c
index b40ab9dd3671..a233b18ab38d 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -675,7 +675,7 @@ static unsigned int shmem_huge_global_enabled(struct inode *inode, pgoff_t index
 	}
 }
 
-static int shmem_parse_huge(const char *str)
+static int shmem_parse_huge(const char *str, bool allow_deny_force)
 {
 	int huge;
 
@@ -690,9 +690,9 @@ static int shmem_parse_huge(const char *str)
 		huge = SHMEM_HUGE_WITHIN_SIZE;
 	else if (!strcmp(str, "advise"))
 		huge = SHMEM_HUGE_ADVISE;
-	else if (!strcmp(str, "deny"))
+	else if (!strcmp(str, "deny") && allow_deny_force)
 		huge = SHMEM_HUGE_DENY;
-	else if (!strcmp(str, "force"))
+	else if (!strcmp(str, "force") && allow_deny_force)
 		huge = SHMEM_HUGE_FORCE;
 	else
 		return -EINVAL;
@@ -5920,7 +5920,7 @@ static ssize_t shmem_enabled_store(struct kobject *kobj,
 	if (count && tmp[count - 1] == '\n')
 		tmp[count - 1] = '\0';
 
-	huge = shmem_parse_huge(tmp);
+	huge = shmem_parse_huge(tmp, /*allow_deny_force=*/true);
 	if (huge == -EINVAL)
 		return huge;
 
@@ -6047,7 +6047,7 @@ static int __init setup_transparent_hugepage_shmem(char *str)
 {
 	int huge;
 
-	huge = shmem_parse_huge(str);
+	huge = shmem_parse_huge(str, /*allow_deny_force=*/false);
 	if (huge == -EINVAL) {
 		pr_warn("transparent_hugepage_shmem= cannot parse, ignored\n");
 		return huge;
@@ -6062,7 +6062,7 @@ static int __init setup_transparent_hugepage_tmpfs(char *str)
 {
 	int huge;
 
-	huge = shmem_parse_huge(str);
+	huge = shmem_parse_huge(str, /*allow_deny_force=*/false);
 	if (huge < 0) {
 		pr_warn("transparent_hugepage_tmpfs= cannot parse, ignored\n");
 		return huge;
-- 
2.47.3

