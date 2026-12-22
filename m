Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797957464;
	b=5Y1rthpPceNlq6DCzAmA5OCrSCFbkRcQB4a+nmUuMGFtquOT73YeWCY8xv0zdO+29JME
	 HU2b0kRmFDF3hCyad1qvvKYR91rg2cvrwP4Kwu7Yyzfb1FI+rSQFAkU/Q9/Ojz2ZT4CYp
	 3LS6BVvWzsampBiHkTLClTuUPhBGvDCh0jVXIuYLMDlllJ/z+W/BfaOAtVP1ON9FyLzEs
	 aCbxD35Wbrs329lbDDALlaBn9BSOkrXKuGW083Q4/F4uij9XwhoH3MWsznFyRuEcJObw1
	 KoBAhgnqDBKRVLOndeiqKI0q8EZ1o7TSma0pSYTvNc4K/TI2MBrHZpAEqcs8baELyiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957464;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Fvi8kW8C4mNwUgFBZJufeDIbGjVs4jPTTg3TdZh41Vc=;
	b=2zOuLuXV+FMHbuMBUs1ZKryN8nZVKdYo6XWnF+AY/+hGXtpiL4arPKTl/ho5u35M+k8m
	 Vt4WHrdxCayxfUjR+ghtDPrZnx9zq289g0bHQ546ayw20mUFOORNRf5kkfrr2RiW0Hfk/
	 GFnudN1jk/Yf1QtHjiOBNfgoRR2ZaC6mDZXLS6azf6VLhkS5MMuVhpXzMJetj/0+aiaJZ
	 u+if4dOWIWVHZk1Rm3Rez67JyPDzyZy2yJPzjAYjEaFOhlo9rbUlsVQ2wuo558xOFtGcl
	 wLxb3fH9LeT4wp2G452QErCAYu2aI2gSLcrU/D/We7tSMPOoCZJHVg4seISB4Zc6oxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ShjMh55m;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C0BF606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:37:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C0BF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ShjMh55m
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797957465; x=1829493465;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=Fvi8kW8C4mNwUgFBZJufeDIbGjVs4jPTTg3TdZh41Vc=;
  b=ShjMh55mAacR4/sy+flj4FiyIbFWscZAY3Vr5gt1X0sQ0TzGDMlLKY5I
   EYos1908wzVMhVfwAJfawQLk7KDqq98YcA+gfLmYp1NQ2j5DJtZ7ZIpSc
   QFgHiktkwNy+8LOK8pf3PWQEA1kxero7NVN1KtUlD8zEUf4pYaz3KXzKa
   TJjEyRXObEvoDVItHGf0Zw5ueoB7b0MoyyNM8tABK6GK6aiWff2ALZpEd
   yRe6JnPY9Rm9tcn3VV3nfuWFaxht2dRNC6RMYUzuuX4uv+L6mgSti8Nzn
   ebZfmsuUGNXYHYG/yaotdPkTGXlYwJy0Vdq2Ai9bYeTRReJ7ClWTNXMr6
   A==;
X-CSE-ConnectionGUID: QzW0jFypSbW1CCS3udSmjg==
X-CSE-MsgGUID: 2bwBQrEHTXaxUrvSGMWvyA==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7093431"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7093431"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 08:37:45 -0800
X-CSE-ConnectionGUID: KzCVOKV3Q0S4zT+dB4+1sw==
X-CSE-MsgGUID: xk+TX1gVS2Wlkd0Yyz2jiw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="19401800"
Received: from smtp.ostc.intel.com ([10.54.69.131])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 08:37:44 -0800
Received: from ray2.sr71.net (unknown [10.125.111.39])
	by smtp.ostc.intel.com (Postfix) with ESMTP id 09BF0601D;
	Tue, 22 Dec 2026 08:37:44 -0800 (PST)
From: Dave Hansen <dave.hansen@linux.intel.com>
To: torvalds@linux-foundation.org
Cc: x86@kernel.org,
	linux-kernel@vger.kernel.org,
	Dave Hansen <dave.hansen@linux.intel.com>
Subject: [GIT PULL] x86/mm for 7.5-rc1
Date: Tue, 22 Dec 2026 08:37:22 -0800
Message-ID: <20261222163722.3466343-1-dave.hansen@linux.intel.com>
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

Please pull some x86/mm changes for 7.5-rc1.

The most imporant thing here is adding Rik van Riel as an official
x86/mm reviewer. We need all the help we can get these days and
there are few people on the planet that can bring Rik's skill set
to the table. I'm thrilled to add him!

The fixes are in three different areas of the codebase, but all
related to user shadow stacks. Fix a user-visible ABI buglet and
remove a pair of warnings, but for totally different reasons:
one for performance and the other because it trips when taking
unexpected exit paths.

There's no central theme other than the LLMs seeming to take a
recent interest in shadow stacks.

--

The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb:

  Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git tags/x86_mm_for_7.5-rc1

for you to fetch changes up to 76b8d9c0594c138fb9b10887a50b1834efa974f0:

  selftest/x86: Test ARCH_SHSTK_UNLOCK (2026-12-01 15:33:26 -0800)

----------------------------------------------------------------
 * Add Rik as an X86 MM reviewer
 * Avoid accidentally treating ARCH_SHSTK_UNLOCK as ARCH_SHSTK_ENABLE,
   selftest.
 * Don't warn when the shadow stack is freed twice
 * Optimize by removing shadow stack mapping checks

----------------------------------------------------------------
Bill Roberts (2):
      x86/shstk: Avoid accidentally treating ARCH_SHSTK_UNLOCK as ARCH_SHSTK_ENABLE
      selftest/x86: Test ARCH_SHSTK_UNLOCK

Christian Brauner (1):
      x86/shstk: Don't warn when the shadow stack is freed twice

Kiryl Shutsemau (Meta) (1):
      x86/mm: Remove the zapped-entry checks

Rik van Riel (1):
      MAINTAINERS: Add myself as X86 MM reviewer

 MAINTAINERS                                     |  1 +
 arch/x86/include/asm/pgtable.h                  | 16 ---------------
 arch/x86/kernel/shstk.c                         | 21 +++++++++++---------
 arch/x86/mm/pgtable.c                           | 26 -------------------------
 include/linux/pgtable.h                         | 20 -------------------
 mm/huge_memory.c                                |  2 --
 mm/memory.c                                     |  3 ---
 tools/testing/selftests/x86/test_shadow_stack.c |  8 ++++++++
 8 files changed, 21 insertions(+), 76 deletions(-)
