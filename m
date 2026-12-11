Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981066;
	b=2S66kE+ZmLBttvdXw3eLcbHacteOBvVXM26Y4hkKjpleQxL4mSRQbaFddsL8TNwD9fqE
	 TTXQthXaAA3toTjVOghHFCdzZUXEvlpp7RC53rtuheInS3BaZeWEwEXK+BSVDgUzR0xol
	 TAq5VFMMr5+AHgJ5W1rkq+1q9eLfFpRkXEPB8AU8q9ew1fTANNlWHQKxDQr9xmP+nHoUI
	 L4tjHGa8seJgLrL/9aV+qNH29ikMHjEIoXDv0BShZ91wSdIJjLrxbsAZ3/86YjAJ8+ab3
	 2KOg+t/3tCDYvzGWSTaz4rwt7WJXRVbMLnP9PnnmAmDCuiDJ1jHeSzhJwz9Zol3t/UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981066;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=f+m99iP6Cm5LGykJCeZi6zuRMKh7UhQ/4AkixuQ9Akc=;
	b=sXUvtFJeSfAwhh601OuDx0oXO0iAbtY2Mx3fLJkeGQUNlZw+3mPW3oQ7C6Uxj3boFw/u
	 vkG3Y9aUvRUj51g5Kb/i8U9SD6HY33r2PtJKpkvkEYXIezFSUh3Ieh4JqF3MgdyuMJJm+
	 yKkqntsdzXPY6SodT/srtQKjJAYgMtCUPdWISHlSvFyfwLf0RU/Z5yKyXIbWwnE4n/WkQ
	 Wo08gdvZE5QGwBNc6DZj4ME/Q2zWZVlt35dOb3qeA8SbJWROdWAHw+XIm8Fw0VO89idsk
	 vugzQQvEGYz4yPu3SfA4h29gbuT19mwjCGN1c6P9u/FeUWiVgU+HnGH1m7GjSUhsFsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Ls+ppK3v;
	arc=none smtp.remote-ip=115.124.30.119
Received: from out30-119.freemail.mail.aliyun.com (out30-119.freemail.mail.aliyun.com [115.124.30.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F367606A31D;
	Fri, 11 Dec 2026 09:24:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F367606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Ls+ppK3v
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796981062; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=f+m99iP6Cm5LGykJCeZi6zuRMKh7UhQ/4AkixuQ9Akc=;
	b=Ls+ppK3vdLhlDxCxwjFumPCi+jRU3H3BDgg8uC8u9idThD2Kkn9HS35P9CE7Ah2r/HfqbTyxQTINEFjn6fMHfC4aXwL7hU0kNJv/RdyIdqHX1VDGmeuk8PRbqshCYAHDhk7i1qJ8gT9+AIa6497OJ4Pd5cu54egsmyM/px/FGG8=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R281e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=16;SR=0;TI=SMTPD_---0XGzG2z3_1796981058;
Received: from localhost.localdomain(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGzG2z3_1796981058 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 11 Dec 2026 17:24:21 +0800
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
Subject: [PATCH v2] mm: shmem: don't expose 'deny' and 'force' via the kernel command line
Date: Fri, 11 Dec 2026 17:24:07 +0800
Message-ID: <786656ca9f7d56905c1fd5c959c511fe27394d8e.1796980847.git.baolin.wang@linux.alibaba.com>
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
shmem kernel command line.

Additionally, these boot-time settings were already broken: 'deny' was
reset to 'never' by shmem_init(), while 'force' normally failed validation
because huge_shmem_orders_inherit had not yet been initialized.

So drop these debug options from the shmem kernel command line and update
the documentation accordingly. They remain available through the
top-level 'shmem_enabled' interface.

On parsing failure, fall back to 'never' rather than the configured
default, so rejecting 'deny' does not unexpectedly enable huge pages.
Update the documentation to reflect this fallback behavior.

[1] https://lore.kernel.org/all/6e4aae7b-2c71-4109-945c-6481efde3636@linux.alibaba.com/
Suggested-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Barry Song <baohua@kernel.org>
Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>
---
Changes from v1:
 - Fall back to 'never' instead of the default if parsing fails, per Lorenzo.
 - Add reviewed tag from Barry. Thanks.

Note that this patch was split from a previous patchset [1], and renames
the parameter per Barry's suggestion.

[1] https://lore.kernel.org/all/cover.1789701677.git.baolin.wang@linux.alibaba.com/
---
 .../admin-guide/kernel-parameters.txt          |  8 +++++---
 Documentation/admin-guide/mm/transhuge.rst     |  8 +++++---
 mm/shmem.c                                     | 18 ++++++++++--------
 3 files changed, 20 insertions(+), 14 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index dce9b8f3ae98..325c43198157 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -7901,16 +7901,18 @@ Kernel parameters
 			for more details.
 
 	transparent_hugepage_shmem= [KNL]
-			Format: [always|within_size|advise|never|deny|force]
+			Format: [always|within_size|advise|never]
 			Can be used to control the hugepage allocation policy for
-			the internal shmem mount.
+			the internal shmem mount. An invalid value falls back to
+			never, regardless of the configured default.
 			See Documentation/admin-guide/mm/transhuge.rst
 			for more details.
 
 	transparent_hugepage_tmpfs= [KNL]
 			Format: [always|within_size|advise|never]
 			Can be used to control the default hugepage allocation policy
-			for the tmpfs mount.
+			for the tmpfs mount. An invalid value falls back to never,
+			regardless of the configured default.
 			See Documentation/admin-guide/mm/transhuge.rst
 			for more details.
 
diff --git a/Documentation/admin-guide/mm/transhuge.rst b/Documentation/admin-guide/mm/transhuge.rst
index b187d618452f..e3e27ddaeade 100644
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
@@ -401,7 +401,9 @@ four valid policies for tmpfs (``always``, ``within_size``, ``advise``,
 Additionally, Kconfig options are available to set the default hugepage
 policies for shmem (``CONFIG_TRANSPARENT_HUGEPAGE_SHMEM_HUGE_*``) and tmpfs
 (``CONFIG_TRANSPARENT_HUGEPAGE_TMPFS_HUGE_*``) at build time. Refer to the
-Kconfig help for more details.
+Kconfig help for more details. If either ``transparent_hugepage_shmem`` or
+``transparent_hugepage_tmpfs`` cannot be parsed, its policy falls back to
+``never`` rather than the configured default.
 
 In the same manner as ``thp_anon`` controls each supported anonymous THP
 size, ``thp_shmem`` controls each supported shmem THP size. ``thp_shmem``
diff --git a/mm/shmem.c b/mm/shmem.c
index 61e95d32b769..91564c38a69e 100644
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
@@ -5931,7 +5931,7 @@ static ssize_t shmem_enabled_store(struct kobject *kobj,
 	if (count && tmp[count - 1] == '\n')
 		tmp[count - 1] = '\0';
 
-	huge = shmem_parse_huge(tmp);
+	huge = shmem_parse_huge(tmp, /*allow_deny_force=*/true);
 	if (huge == -EINVAL)
 		return huge;
 
@@ -6058,9 +6058,10 @@ static int __init setup_transparent_hugepage_shmem(char *str)
 {
 	int huge;
 
-	huge = shmem_parse_huge(str);
+	huge = shmem_parse_huge(str, /*allow_deny_force=*/false);
 	if (huge == -EINVAL) {
-		pr_warn("transparent_hugepage_shmem= cannot parse, ignored\n");
+		shmem_huge = SHMEM_HUGE_NEVER;
+		pr_warn("transparent_hugepage_shmem= cannot parse, fallback to never\n");
 		return huge;
 	}
 
@@ -6073,9 +6074,10 @@ static int __init setup_transparent_hugepage_tmpfs(char *str)
 {
 	int huge;
 
-	huge = shmem_parse_huge(str);
+	huge = shmem_parse_huge(str, /*allow_deny_force=*/false);
 	if (huge < 0) {
-		pr_warn("transparent_hugepage_tmpfs= cannot parse, ignored\n");
+		tmpfs_huge = SHMEM_HUGE_NEVER;
+		pr_warn("transparent_hugepage_tmpfs= cannot parse, fallback to never\n");
 		return huge;
 	}
 
-- 
2.47.3

