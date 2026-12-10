Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909757;
	b=TVabFOMQVUuO7jIF8dG04On+lb1n7UlcQdeStFv05pZV9RVproOk2n0prG+UZWvfF+Mt
	 1OzBSyp83Cja1cGgaw3yJGj0qrJ0kHetnyP9q7va6orEKmWi0qk1S/QL4sjsAKG9E1+4t
	 F79bdIzAceJxR0qQqU9RiIAvKj3ZHkAchj8ZHSTzwv1+nNhicBz81daslrZSC3kT4U1ne
	 RgCBn2MLerL1YM3yl+xvMEr1JXNMHFSvvw+j/DmGi8dsBmqy7Vt6WE0PCfDWSEhUoTM0f
	 uShLx3UfUIFOi/jfirnEf4gRD1aAFNCgkLpkSsxVkUcw6xM7bDUFyI45rKZJoG2tIeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909757;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DjjjqqcbPQSOuq41j8WpBa1Lkb9IGDlN8icUW7F4dtc=;
	b=Vzhsufj+eM9+MkERtFcqcuEOGJdPyoEPaZFAB66Hc4kvnictgSDE0OjRj9KuJBdF7KZP
	 qrrzLfwjTcIAvuhYgsf16CYucH4U3G+hTqg9yx+nj5uL8N0QYuWdUflzybUNMG0YrzTp4
	 lRSBWfh9eICgvueeIe5QqpB1l9gfKMOa0kjws1Z5E39YByPlpTSaCD4Ms0XaS+x6A6QEj
	 Pyiw9YjBeT6zUqYVRuinKU6s52lVH7jsUwAPweka0HTEIWpplOysvV58j4sj/MMJrE2eT
	 TlQ6cwbWpiHvG9hUCcFj4w4S2kPZkvn3xIelQ6PIMs2+Jyoc2yyunUrwVpqLEKpwaPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VdgeJwtr;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 769A9606A331
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:35:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 769A9606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VdgeJwtr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796909758; x=1828445758;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=DjjjqqcbPQSOuq41j8WpBa1Lkb9IGDlN8icUW7F4dtc=;
  b=VdgeJwtr30KcfaDrdAkUg2XlHhuQ7vmnq/dvcUOL8zugjLQdQkPAhXY4
   pUdzVNb84TdQHum4q4Itq/5ukO8847ZNxdaOMY5ND9UybKfLfCLRxhCtF
   EnUsctCyyirDflhizBR90O1Q5rxdPybHG1ZTboyzJz2pnHXvLYcE7C2h1
   iHBkvdqX9VRTDN5TTmo8rdFaJh2YMCsE1bQ3PIBO9Kye9MK+2Hhf5BM8W
   jULQ9QjHCiZYqQz6OIZYefRFkf6VkneZekfuwjdKho1RI5zGbPAXS6Z9D
   CeckX4rvplTBvllkwmV/Wys3PxN/RdwLR8iUXL9bkUo9w/FoWyiocV/nv
   Q==;
X-CSE-ConnectionGUID: DdeA63A0R5SxlMlNJ1GEZg==
X-CSE-MsgGUID: DgzflGNdTymMVLbsQQeC2Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5891106"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5891106"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:35:57 -0800
X-CSE-ConnectionGUID: OzpGbfpzRAWh0GyaHmx0bw==
X-CSE-MsgGUID: 54eRY2MgR+6rSnhwuw3lGw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15699209"
Received: from chenyu-dev.sh.intel.com ([10.239.62.184])
  by fmviesa007.fm.intel.com with ESMTP; 10 Dec 2026 05:35:54 -0800
From: Chen Yu <yu.c.chen@intel.com>
To: tony.luck@intel.com,
	reinette.chatre@intel.com
Cc: tglx@kernel.org,
	bp@alien8.de,
	mingo@redhat.com,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	fenghuay@nvidia.com,
	babu.moger@amd.com,
	hongyu.ning@intel.com,
	chen.yu@linux.dev,
	x86@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v11 04/13] fs/resctrl: Return -EIO when an L3 event read hits a kernel bug
Date: Thu, 10 Dec 2026 21:24:44 +0800
Message-Id: <73df579d4a765813c512fd4578b4eb40e521465c.1796906740.git.yu.c.chen@intel.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1796906740.git.yu.c.chen@intel.com>
References: <cover.1796906740.git.yu.c.chen@intel.com>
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

__l3_mon_event_count() sets rr->err to -EIO when the domain header is not a
valid L3 monitoring domain, but returns -EINVAL. __mon_event_count() does the
same when the current CPU cannot read the event. Both are kernel internal bugs
that the read cannot recover from. Return -EIO so the return value is
consistent with rr->err.

Suggested-by: Reinette Chatre <reinette.chatre@intel.com>
Signed-off-by: Chen Yu <yu.c.chen@intel.com>
---
Changes since v10:
- New patch. __l3_mon_event_count() and __mon_event_count() set rr->err
  to -EIO for an invalid L3 domain header and for a CPU that cannot read
  the event, but return -EINVAL. Return -EIO so that the return value is
  consistent with rr->err. (Reinette Chatre)

 fs/resctrl/monitor.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/resctrl/monitor.c b/fs/resctrl/monitor.c
index 5bc9e4d5a2d6..ab06e8511f54 100644
--- a/fs/resctrl/monitor.c
+++ b/fs/resctrl/monitor.c
@@ -461,7 +461,7 @@ static int __l3_mon_event_count(struct rdtgroup *rdtgrp, struct rmid_read *rr)
 
 	if (!domain_header_is_valid(rr->hdr, RESCTRL_MON_DOMAIN, RDT_RESOURCE_L3)) {
 		rr->err = -EIO;
-		return -EINVAL;
+		return -EIO;
 	}
 	d = container_of(rr->hdr, struct rdt_l3_mon_domain, hdr);
 
@@ -555,7 +555,7 @@ static int __mon_event_count(struct rdtgroup *rdtgrp, struct rmid_read *rr)
 	case RDT_RESOURCE_L3:
 		if (!cpu_can_read_event(rr)) {
 			rr->err = -EIO;
-			return -EINVAL;
+			return -EIO;
 		}
 
 		if (rr->hdr)
-- 
2.25.1

