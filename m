Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796411736;
	b=PQB3TLaC8SYNnzRMk0ByjXLoxyxOBO4bb1WpkuceE8U2w2SQFhlI52agIBSYbgUAfsxN
	 7dq5sH0rVK0D6NfgM1E3mG2A3Frqud6Lsfe4ONOJBHxtnDbF1lIM+1S+rBVJU0eVqUXv1
	 SzaEiIUlC1Cz+/YN7KU7eQ9vqcYl4NWOC/i8tCjAYjLmBZxFpfTfw4uxD6mpy3ES+H8/O
	 9s6Oa4lOpRlVPGV1CLOG4q35mXny4vK9tqaVMwceTiBj5xanV8odC/iI74tH4BZSQFCH7
	 spnU/y2wOyjynNdDOIT6Oq+s4myP1nzZtKc8aZiDqZO7AInG3ANj5/d/ZMDwMsR/ciw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411736;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=u+TjyNiIovMG9Nu8mHvAZGnoLGz8sDS8E3/tvjo2Vj8=;
	b=1C8RIq72iTy6yvkOENCNgPjeE8jhzeyuOQCITwdv59qy165q5oKBY3D60Nn6Te7C+5j6
	 baOmXSHAwIP8WnJPvLxmHHWgzPWqaG8tSt+p0/Z4MdRdh3TYFh3nsZjNxqtjK+yj98wAL
	 yejzr9ldYZmgGiWz8ui8AEpKW/oejdOR44uJCMMt/RVc3DvfMqmntivm1YyJLBuBjqSAC
	 O1qDAnFUxZAtP1uw/I7/mG4FufMLrxJQGrKLLxKWYeerJ1DRyjwC9e98NpNmZnxvlFyE/
	 ImUA0Ij9w/m5YrWYPZT6NDOJVlCn7Q8g+LwcFqrW1cLgoyg4g7hPU+bk7hLwi3UMCNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LwD5DvKe;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 112F4606A32F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 19:15:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 112F4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LwD5DvKe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796411736; x=1827947736;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=u+TjyNiIovMG9Nu8mHvAZGnoLGz8sDS8E3/tvjo2Vj8=;
  b=LwD5DvKe+Or9PsTWbYb3IGE3RJbBmRRK+Xg31YipH+9TLnI7EKl+a5MU
   15qyc3g75FxBcOU2Hjk2eF+T6MI4O+mt1aUGBLBzfPGzUV2KkdPQoxAq3
   uv+n4G0HWJFJqVsHL+GhcKmxPA9M2FfAzeHCOZ/RaV/10CsbhH/gp3235
   pSIpYlHDB0qWShe4MICRF0uye85VdYkbgGByln9klRROZC2cSiDsXk0kS
   pvgQPm4MdRKLxbFGr6Llcbt5dvko78ja7mMFtsW18P1MMCD9rKfqJASw+
   fYB54XBRFTguMUDzrXz9tRDhGc4WOLl6imYd5PKpOEPPfCXaVh7icY7Xh
   w==;
X-CSE-ConnectionGUID: fJbxyKDsTkOl2oMRHx7eVw==
X-CSE-MsgGUID: bFWMUikkRRqEbYWcLlChOA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5410870"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5410870"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 11:15:35 -0800
X-CSE-ConnectionGUID: p3G8j8XaSTunik9CE2B8cQ==
X-CSE-MsgGUID: O0Cl5SbKQ5edXazC9p0Mrg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="15793138"
Received: from rchatre-desk1.jf.intel.com ([10.165.154.99])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 11:15:35 -0800
From: Reinette Chatre <reinette.chatre@intel.com>
To: kees@kernel.org,
	mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	david@kernel.org,
	ljs@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	surenb@google.com,
	mhocko@suse.com,
	tony.luck@intel.com,
	ben.horgan@arm.com,
	bp@alien8.de,
	tglx@linutronix.de,
	dave.hansen@linux.intel.com,
	Dave.Martin@arm.com,
	james.morse@arm.com,
	babu.moger@amd.com,
	fustini@kernel.org,
	jedrzej.wasiukiewicz@intel.com
Cc: fenghuay@nvidia.com,
	peternewman@google.com,
	yu.c.chen@intel.com,
	x86@kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	patches@lists.linux.dev,
	reinette.chatre@intel.com
Subject: [PATCH v2 1/4] arm64: mpam: Remove unneeded include of linux/arm_mpam.h
Date: Fri,  4 Dec 2026 11:15:13 -0800
Message-ID: <682cac9ba0f6fc9d0639f84498cbce4e5a256b28.1796411500.git.reinette.chatre@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796411500.git.reinette.chatre@intel.com>
References: <cover.1796411500.git.reinette.chatre@intel.com>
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

asm/mpam.h includes linux/arm_mpam.h but uses nothing it declares.
Every file that relies on linux/arm_mpam.h includes it directly.

Remove the include so that linux/arm_mpam.h can include asm/mpam.h, in
preparation for using the task MPAM accessors from linux/arm_mpam.h.

Suggested-by: Ben Horgan <ben.horgan@arm.com>
Signed-off-by: Reinette Chatre <reinette.chatre@intel.com>
---
Changes since RFC:
- New patch.
---
 arch/arm64/include/asm/mpam.h | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/arm64/include/asm/mpam.h b/arch/arm64/include/asm/mpam.h
index 70d396e7b6da..05aa71200f61 100644
--- a/arch/arm64/include/asm/mpam.h
+++ b/arch/arm64/include/asm/mpam.h
@@ -4,7 +4,6 @@
 #ifndef __ASM__MPAM_H
 #define __ASM__MPAM_H
 
-#include <linux/arm_mpam.h>
 #include <linux/bitfield.h>
 #include <linux/jump_label.h>
 #include <linux/percpu.h>
-- 
2.56.0

