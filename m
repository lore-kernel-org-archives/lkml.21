Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797957490;
	b=DHhM+B2rKqJtury/aMMVizf03LPBAAZEdXiRnXr05IWZvYVayhK4Tt1rMGBKEmnbRgeF
	 /CVCWdCwWj7ncHX1yg0q5LhkNjjYZtAYr+zRmJ2f4/LpwSSd1C9M3m/XqWBa24rTX1wSR
	 GhsureY0/oAl0n/H9QKeSlI9wG6x5+Lp4w35KfdOF0EgNbhs97Si3GikEByieLraXLG7a
	 OR186H910tmt6BYsiv/K4ALydhMlIqgIjVko26cLAGZXxt0gJe8CrG20LpAcVWhCHXzYG
	 XA3Nt62+7g/WkNv0NwdpVWs9vRgNNHvkWaXwowMQL0NU6jJy/YO7RIokmm0ttpEWXoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957490;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=44bFuq03Zw8upAWKUlpBZmlrzUT1ndAhrMexUvDV1Xk=;
	b=lmu/VkPXEP43MggogFCbCk5YzKfIfWD7zkf3v2Fs/4TcxE46iV0RZ+d7e2Or4cD8URbU
	 6jZA+3Gl/1vG2vuD/dhP4Mt8804vxXOfTjWurd/VW5MrzhUhE1WOOIRNY2VBp5v6nWTJ3
	 S7hypmQhj6ChcEoq0ocfeJfSR2Ecqmxs0DHB1yhx5nhI00sYRDv2oHje+BVGZVN3u7MFM
	 2FOEgLLEEphb9DHkfh9a7MfAp5EQ9JBc8lPzhImwqL4TkbbCxnVltck2IoYMA1aQt6a+1
	 rbByxYn5SfP3umHB0527NaQymnmTZFuNGTr/4LicFZpu19p7v5aP/wSiQbms1Um8ZRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GFcdWQ30;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72987606A33D
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:38:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72987606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GFcdWQ30
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797957491; x=1829493491;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=44bFuq03Zw8upAWKUlpBZmlrzUT1ndAhrMexUvDV1Xk=;
  b=GFcdWQ30RXAYJzWdO/DErgXAM1vhB6Ffn8aWO2Z4FRzX7gBx5CO7NhgE
   avDAMHD6doxMtg9ut/hY0PYqwIDn2FkchIB14XNyVH45kILK8mAmnEjlm
   n3i0lOuBTNUrHlmq+YtkCo5uBL/1RjovqI8c7lcsVsnqaMEBD4pl/tgWJ
   2kgEaSUzHml2wKZcTBgbjz+m/glXv1DK9tkEBMmYglgTHlL8+sAqEtZym
   2bq2kNOLRixU/1XS3pkoVCeKJEOJ9caBrLoNNFjqrXEz6uzRw7exN7tmP
   y+mzzR6hj1Z2Y6cAyxuNy4DBA5gpAR+sOd+eT8LD9ACpmlwYXFnQgWTWe
   A==;
X-CSE-ConnectionGUID: /8I9qJS3QLGUTjuaf6XD7g==
X-CSE-MsgGUID: lYIvwBetSp+t5GFmSR0lOA==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7093473"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7093473"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 08:37:55 -0800
X-CSE-ConnectionGUID: VFf2eeqpQcGbe5kBIOAoFw==
X-CSE-MsgGUID: 9MJQ1YerS+qKKUEoXS9ljw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="19401868"
Received: from smtp.ostc.intel.com ([10.54.69.131])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 08:37:55 -0800
Received: from ray2.sr71.net (unknown [10.125.111.39])
	by smtp.ostc.intel.com (Postfix) with ESMTP id 87B22601D;
	Tue, 22 Dec 2026 08:37:54 -0800 (PST)
From: Dave Hansen <dave.hansen@linux.intel.com>
To: torvalds@linux-foundation.org
Cc: x86@kernel.org,
	linux-kernel@vger.kernel.org,
	Dave Hansen <dave.hansen@linux.intel.com>
Subject: [GIT PULL] x86/entry for 7.5-rc1
Date: Tue, 22 Dec 2026 08:37:32 -0800
Message-ID: <20261222163732.3466419-1-dave.hansen@linux.intel.com>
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

Please pull an x86/entry cleanup for 7.5-rc1.

Normally, we're not big fans of silly cleanups. But the cpu entry area
code does need some refactoring to make kernel shadow stacks easier
and this is one of the very first preparatory patches for that.

--

The following changes since commit b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f:

  Linux 7.4-rc4 (2026-11-22 14:57:40 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git tags/x86_entry_for_7.5-rc1

for you to fetch changes up to 135dbd0519cf7f72af120801ec7dbb79275a362d:

  x86/cea: Prefix exception stack names with ESTACK_ (2026-11-23 08:23:40 -0800)

----------------------------------------------------------------
 * Prefix exception stack names with ESTACK_

----------------------------------------------------------------
Xin Li (Intel) (1):
      x86/cea: Prefix exception stack names with ESTACK_

 arch/x86/coco/sev/noinstr.c           |  5 +++--
 arch/x86/coco/sev/vc-handle.c         |  3 ++-
 arch/x86/include/asm/cpu_entry_area.h | 26 +++++++++++++-------------
 arch/x86/kernel/cpu/common.c          | 10 +++++-----
 arch/x86/kernel/dumpstack_64.c        | 14 +++++++-------
 arch/x86/kernel/fred.c                |  6 +++---
 arch/x86/kernel/traps.c               |  2 +-
 arch/x86/mm/cpu_entry_area.c          | 12 ++++++------
 arch/x86/mm/fault.c                   |  2 +-
 9 files changed, 41 insertions(+), 39 deletions(-)
