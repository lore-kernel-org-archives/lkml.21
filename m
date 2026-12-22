Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797957460;
	b=a/8/WzeqiatebOocXFAmC0BEh2JXQSv6fVBCYYRtWsnOgX24t8d/Fn0dT6aIQtkvF5ea
	 cCQTWNI8XUhr7N2ZQZ57pkJYo912O+sh7tpfiGW05eDYMK72XsYDt8A5heKu9pP+zsZ6K
	 HCvwiUBXiQzB4+kepyo947OYQH/W3xMInRYvFezpJv7L4oOFSBlWUVxiajlQIMcpZiYi5
	 BfMUMJMvag8xx2Q3CUbFPUoDGgr5/qjXYpzABRRXjQK6fhBnpBZ3qYQCGNMBxmElE8qT9
	 ZWbPs9UcPVm+X3aH9q5QmunxPJSofNOYRaPoDwGw+CZ2YLjstMVRJ/CF+Hm6q31E7sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957460;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=doG9fBLtVE7NQdbhscUYC3KLTXpKOdMRJkbx+L+gaJY=;
	b=k5pe9sj8ilMzNakJScQMXkb6NWlKo4BaSydPTL9u2DVuCcy//BJF0SA5GomfMqtzy6WY
	 eCiMtGxteLA1kHhqLT+9/fYQYyGQCWoWrK3L26NCuWIngD2flJyNJITm/Bnh1zqJYtGdh
	 i56sDbe7iriyHQstGXKX9SI34Jfo4+aigYiOjx1WivX+Pl2ohaQaog+kPV/DxDwC9fkZT
	 sMukGpkCIDQ6EhuONbo9S1J3mkMfagbf+VxTnNzfFOf/n4zPe7xwMT/gsnR2rgBRGCtKQ
	 L1TIoxE7cXUdmNWWsrlBy6uFHM9yvuLQAn62tkM+PMPrMc/zmuY0pA6A6rWElpo196w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kDFbUn1v;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51C96606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:37:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51C96606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kDFbUn1v
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797957460; x=1829493460;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=doG9fBLtVE7NQdbhscUYC3KLTXpKOdMRJkbx+L+gaJY=;
  b=kDFbUn1vbG5ecmvfTI2b61VZqDFOZhSUTRpvBxpC8Nm7h/6kbs3kssCV
   m+Ex3zCRTKMHtInBmdDPZ/4zJ6wqpEwNb+81h/gMwO5adhmTI6xzVp1JU
   d0XltiwFWbay9LJJTz/7JVbVUOcQ4AP02R5igvAFtE0/Y5ff8LjSivXL3
   Q7VDmireYuP9HZjJZTQWRio+RYNXxxaZ6bei5qhNP4azLZRaVfjoQWVDH
   zOwQW3QxKJgdmj6Le67F3fj4O0oYIExNhlzFDVrn+pK8LAc/1GiAt7Vds
   2CPAHHSVSkVxbio884IxGYFNH3nvNRepoazGPLZ6zSuW8rdXqdZODTLHd
   g==;
X-CSE-ConnectionGUID: XqwFGQaRQOSSwITbNhb8wA==
X-CSE-MsgGUID: /aZYb3mxR8WZKhHa8zNOHA==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7093422"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7093422"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 08:37:39 -0800
X-CSE-ConnectionGUID: 3531jes+SQyvW3/S++zgOQ==
X-CSE-MsgGUID: UVwkem6/TK6vRI8/Kc+0Tg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="19401796"
Received: from smtp.ostc.intel.com ([10.54.69.131])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 08:37:38 -0800
Received: from ray2.sr71.net (unknown [10.125.111.39])
	by smtp.ostc.intel.com (Postfix) with ESMTP id 5E82E601D;
	Tue, 22 Dec 2026 08:37:38 -0800 (PST)
From: Dave Hansen <dave.hansen@linux.intel.com>
To: torvalds@linux-foundation.org
Cc: x86@kernel.org,
	linux-kernel@vger.kernel.org,
	Dave Hansen <dave.hansen@linux.intel.com>
Subject: [GIT PULL] x86/tdx for 7.5-rc1
Date: Tue, 22 Dec 2026 08:37:16 -0800
Message-ID: <20261222163716.3466311-1-dave.hansen@linux.intel.com>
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

Hi Linus,

Please pull some x86/tdx changes for 7.5-rc1.

First, TDX modules are growing fast as new features are added and they
have already outgrown the capacity limits of the original ABI.  Add
support for the new ABI. Despite grumbling about the ABI designers
having inadequate crystal balls, the new ABI is not horrible and is
fully compatible with the old one -- at least until the "old" 32MB
module limit is hit. (It hasn't been hit by any publicly-released
modules.)

The other thing is adding a special earlyprintk=tdx mode. Today,
a single INB/OUTB in a TDX guest exits to the TDX module which
decodes the instruction, delivers a #VE exception, reenters the
guest, reads the decoding and then makes a hypercall up to the TDX
host. It's *insane* and not the kind of dirt simple flow needed for
early debugging. earlyprintk=tdx makes hypercall directly instead of
jumping through the TDX module and exception handler.

--

The following changes since commit 292ac9b693fa0ccb541abb54c60a8507507ce364:

  Linux 7.4-rc6 (2026-12-06 14:33:56 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git tags/x86_tdx_for_7.5-rc1

for you to fetch changes up to 6cde7747bc26c0a2c0597dc81fd64184737e7cd7:

  x86/early_printk: Add earlyprintk=tdx to drive the UART with TDVMCALLs (2026-12-11 09:25:31 -0800)

----------------------------------------------------------------
 * Handle loading larger TDX module update images
 * Give TDX its own earlyprintk=tdx mode

----------------------------------------------------------------
Chao Gao (8):
      x86/tdx/seamldr: Add helper for module limit
      x86/tdx/seamldr: Move to new loading ABI on old P-SEAMLDR
      x86/tdx/seamldr: Introduce SEAMLDR tail pages
      x86/tdx/seamldr: Rework structure assertions
      x86/tdx/seamldr: Comprehend tail pages in module size limit calculation
      x86/tdx/seamldr: Add tail page population for larger modules
      x86/tdx/seamldr: Add space for tail pages
      x86/tdx/seamldr: Support multiple sigstruct pages

Dave Hansen (1):
      x86/tdx/seamldr: Add a container structure for module images

Vishal Verma (3):
      x86/tdx: Remove the early #VE handler
      x86/tdx: Move port I/O definitions to a shared header
      x86/early_printk: Add earlyprintk=tdx to drive the UART with TDVMCALLs

 Documentation/admin-guide/kernel-parameters.txt |   8 ++
 arch/x86/boot/compressed/tdx.c                  |   4 +-
 arch/x86/coco/tdx/tdx.c                         |  59 +++++-----
 arch/x86/include/asm/shared/tdx.h               |   6 +
 arch/x86/include/asm/tdx.h                      |   8 +-
 arch/x86/kernel/early_printk.c                  |  20 ++++
 arch/x86/kernel/head64.c                        |   3 -
 arch/x86/virt/vmx/tdx/seamldr.c                 | 148 ++++++++++++++++++++----
 8 files changed, 196 insertions(+), 60 deletions(-)
