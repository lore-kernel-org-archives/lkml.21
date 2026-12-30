Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634374;
	b=2vgR9SzIQvFaYPIC+76Xr9wP1IYYZrdkDtcGPQ3tDVijQiTs2FxosOsw50+2OAsRt5qj
	 X2DdqFSJ0Y92ClTcGCoHrVTzBQzA6QrmhGUC3AuIEFYMlxs/jrLF8HtNWGLES1a1wf3UX
	 AdfYDVYlzCVPUMofE1I0SjXnh4e5dQctEnk5CuhqYU5cWqPK/nWNMvK2hzBr+GJVwBjWo
	 mK26jvVEq66Xc35dcDPAXt4L3Qg255MalxWLnIy0wQlicB8CjeNfXpSpfbKLdY7+oGMGT
	 AvFIF5Nw4qGFldlTqqmohlcoZCpUflZCHWc99rBywmJrKWjsGoJ0xzmBw26JCrldMxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634374;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cG/TtyhlHF50j9hMg5rrFinroNj2KmgJoJBoTA/91pw=;
	b=yhfILp8A/Wa8um7iJi76TbT5xr6nbFOnvc6esRlbjIfPkW1zoIzqvoBJUAfTN6hkaUuF
	 uWXpcxusQkdcO+7soFtvNJ/o1Z0Ey2vvXINoORcDAXbqkFxOyncG0ZjYIbl3LOAGeuYKN
	 N93mji2zI/8QCERhMKNKiWxu6d7sFItHLsv8QIyaxGeKL2NwFdISG6xzA8xx35/xm8cM4
	 x2l0UzVZVk4olEP164MJt/L5YPvUe+I3UbQA7KJmzdP4U/P0bTmwvX5JgcODXBxj2ZFMm
	 Uc6lslpfmkhSKmM6JseyQLudneJEMv90XJPPXI7ow2I3Lz3wt2xC0O2J30LYaes16kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hitmux.com;
	spf=pass smtp.mailfrom=hitmux.com;
	dkim=pass header.d=hitmux.com header.i=@hitmux.com header.a=rsa-sha256 header.s=default header.b=EWJp3YD9;
	arc=none smtp.remote-ip=115.124.28.202
Received: from out28-202.mail.aliyun.com (out28-202.mail.aliyun.com [115.124.28.202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD004606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 12:39:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD004606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hitmux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hitmux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hitmux.com header.i=@hitmux.com header.a=rsa-sha256 header.s=default header.b=EWJp3YD9
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=hitmux.com; s=default;
	t=1798634364; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=cG/TtyhlHF50j9hMg5rrFinroNj2KmgJoJBoTA/91pw=;
	b=EWJp3YD9xOc0MEJwtM1ubNNIHVt63diojlrB8aSPFZFuHei8hYGIiQPwncDRPIMwKutCoFUfZio2Tk5ThWrrkkLVBzUdQpcMIQ3p0crnpD6/fR79t5tdkEBnPzkx1HAy96l4IhkafVlXX3izi4qmA/USAR9u7mFTvEy1e7Xxs8f02ZaHmRozcXSm6FRcj16RTM/ga/ZQTK6QD2vCkE+jDehLZXyvTyI+E0jjMnKFF9cA9/CCjg8VmyGqGIP96BJFhbahmDKox6Gl3gWgPWHiaq6Rr/sN94cHRi6oBkjyXe4SNgyANEd02jsL4GAO7/pLrhREthQXpmI+0kxVCq7diQ==
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.3255983|-1;BR=01201311R101S16rulernew998_84748_2000303;CH=blue;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0452415-0.0320059-0.922753;FP=11374322636024974819|1|1|1|0|-1|-1|-1;HT=maildocker-contentspam033071069091;MF=ck@hitmux.com;NM=1;PH=DS;RN=12;RT=12;SR=0;TI=SMTPD_---.kZgDomQ_1798634358;
Received: from hitmux.org(mailfrom:ck@hitmux.com fp:SMTPD_---.kZgDomQ_1798634358 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 30 Dec 2026 20:39:22 +0800
From: Cao Kai <ck@hitmux.com>
To: Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Harry Yoo <harry@kernel.org>,
	Hui Zhu <zhuhui@kylinos.cn>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Cao Kai <ck@hitmux.com>
Subject: [PATCH 0/2] mm/compaction: optimize fast search freelist handling
Date: Wed, 30 Dec 2026 20:38:23 +0800
Message-ID: <20261230123826.288731-1-ck@hitmux.com>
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

This two-patch series improves the list-reordering and lockless freelist
pre-check paths in fast_isolate_freepages() and fast_find_migrateblock():

  1. Guard move_freelist_head() in fast_isolate_freepages() against
     being called with the list head sentinel after a reverse scan
     exhausts a non-empty freelist without finding a candidate. This
     eliminates redundant list_cut_before() + list_splice_tail() writes
     under zone->lock and closes the transient false-empty window on
     the freelist head visible to lockless free_area_empty() readers.

  2. Replace the lockless !data_race(area->nr_free) pre-check in both
     fast_isolate_freepages() and fast_find_migrateblock() with
     data_race(free_area_empty(area, MIGRATE_MOVABLE)), preserving the
     KCSAN annotation while skipping orders whose MIGRATE_MOVABLE
     freelist is empty even when other migrate types hold free pages.

Verified on linux-next (next-20261221) with W=1 builds (including
CONFIG_KCSAN=y), pahole layout inspection, and 1 GB 4-vCPU KVM
fragmented order-9 THP direct compaction tests: 30-run interleaved
non-debug SMP regression checks (baseline vs patch 1 vs patch 1+2,
0 kernel splats in dmesg, no THP success-rate or latency regression),
plus custom instrumentation showing 28.0-56.7% lock avoidance in
fast_find_migrateblock(), 1.9-4.5% in fast_isolate_freepages(), and
redundant move_freelist_head() reorders eliminated on 1.8-7.6% of
locked order scans by patch 1.

Cao Kai (2):
  mm/compaction: skip no-op move_freelist_head() in fast_isolate_freepages()
  mm/compaction: check MIGRATE_MOVABLE freelist before taking zone->lock

 mm/compaction.c | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.47.3
