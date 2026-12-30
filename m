Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798610281;
	b=eZA9F6Squ5vX6EKPLozejlBmbBRNTiVV2gpPG7C8tHEhyZuCaCEE1dvWxhudBgG5MKxE
	 pu3K8+b7RwUqfViKWJ97jsOHaOkUpD8ru5lzIn7vfsD9MwiM6bnpif6g+jrXrx7eaBQFq
	 SlIAG85eGXlJUTGQVzE+4f66ub0DT9inChpwE23gXfsRn6v84uVMR07/BID1B8EafoZPW
	 ebVrTKHOWdBei0yxtmM8CzeQmmsd3lrglBzrEBSsgvZgsEWWkDL5bVkH121Z17CUmUUls
	 TpNoL1knoM0jhoQfiQmbSGAFsuBP8s3yobhhDFjdPxvzH48zl7jnosSXInrzfAyOtkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798610281;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=PJaClxEy6zOtoRvT2JC0eftE6+M7TCfe0lBXYgUdbTQ=;
	b=AkLrQ2eS4DtYiYFDxUQ47Z+88TgBrs5Ysu1q+4oN/ge04ipzo+gWNsvmLPxVMyzDrnZE
	 HgUiie0xm4MEjnL6r7BRgkLjvYtU2O2iAWF37dZMMOZj8Sqo0FRUYb3vAybNTMJyyywf4
	 TZxDk4PVpsGM9Wy6zZDX7hI6DAM9jg8+I2jLUPeonN4D6WIElDiYuy0C/YLt3hQwbDX6t
	 gGJSSFIJjO6tmOlr1ZvkBA8Ag7Baiu4zDThPtDBNmvL7wPaDcrUcxZXg7QwPhJzMkBbfy
	 Y9oAnsz3oSiX2+6aSkifnuAwxU943fHuScCleOfPTlZoCEf3ue/4oR6Jvx5jnHxpEdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=GepzXNiJ;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A1A7606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:57:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A1A7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=GepzXNiJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=PJaClxEy6zOtoRvT2JC0eftE6+M7TCfe0lBXYgUdbTQ=;
  b=GepzXNiJzN7FhR3j4ErXgdw5FcsOx2/4sXWxqaHhAdTWvc2vXFiY7K/V
   /K1GCR6fRZe3Bopt2c0aHMhS4T5OGtQMa0m8OFerUmpu8MdEXX7U8kdhS
   plNaHwv6WzdMKD14pX28Czq498oe4nzhUQPrNXIBmxDYMQ+kc5vQAZOw+
   w=;
X-CSE-ConnectionGUID: WPWizYnTQzmJaHl1pBf/Yw==
X-CSE-MsgGUID: ccXWzArQSjyWZKnkYrBOVQ==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,135,1794870000"; 
   d="scan'208";a="312235312"
Received: from 88-188-149-159.subs.proxad.net (HELO hadrien.home) ([88.188.149.159])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 06:57:51 +0100
Date: Wed, 30 Dec 2026 06:57:51 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Matthew Brost <matthew.brost@intel.com>, 
    Stuart Summers <stuart.summers@intel.com>
cc: linux-kernel@vger.kernel.org, oe-kbuild-all@lists.linux.dev
Subject: drivers/gpu/drm/xe/xe_tlb_inval.c:484:1-20: xe_tlb_inval_idle()
 asserts &tlb_inval->seqno_lock is held but lacks __must_hold(&tlb_inval->seqno_lock)
 or __must_hold_shared(&tlb_inval->seqno_lock); check prototype (fwd)
Message-ID: <f8a111a6-d7e-ea44-b6e0-e1fba6117499@inria.fr>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

Using __must_hold allows clang to check callers.

julia

---------- Forwarded message ----------
Date: Wed, 30 Dec 2026 02:18:58 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/xe/xe_tlb_inval.c:484:1-20: xe_tlb_inval_idle() asserts
     &tlb_inval->seqno_lock is held but lacks
    __must_hold(&tlb_inval->seqno_lock) or
    __must_hold_shared(&tlb_inval->seqno_lock); check prototype

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Matthew Brost <matthew.brost@intel.com>
CC: Stuart Summers <stuart.summers@intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
commit: 6b42b635d6a20fd418ecc7c4c3ad52ef99fe7227 drm/xe: Add xe_tlb_inval_idle helper
date:   12 months ago
:::::: branch date: 31 hours ago
:::::: commit date: 12 months ago
config: parisc-randconfig-r2108-20261229 (https://download.01.org/0day-ci/archive/20261230/20261230020951.mP7OqVty-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 8.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 6b42b635d6a2 ("drm/xe: Add xe_tlb_inval_idle helper")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261230020951.mP7OqVty-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/gpu/drm/xe/xe_tlb_inval.c:226:1-20: xe_tlb_inval_reset_timeout() asserts &tlb_inval->pending_lock is held but lacks __must_hold(&tlb_inval->pending_lock) or __must_hold_shared(&tlb_inval->pending_lock)
   drivers/gpu/drm/xe/xe_tlb_inval.c:236:1-20: xe_tlb_inval_seqno_past() asserts &tlb_inval->pending_lock is held but lacks __must_hold(&tlb_inval->pending_lock) or __must_hold_shared(&tlb_inval->pending_lock)
>> drivers/gpu/drm/xe/xe_tlb_inval.c:484:1-20: xe_tlb_inval_idle() asserts &tlb_inval->seqno_lock is held but lacks __must_hold(&tlb_inval->seqno_lock) or __must_hold_shared(&tlb_inval->seqno_lock); check prototype
   drivers/gpu/drm/xe/xe_tlb_inval.c:47:1-20: xe_tlb_inval_fence_signal() asserts &fence->tlb_inval->pending_lock is held but lacks __must_hold(&fence->tlb_inval->pending_lock) or __must_hold_shared(&fence->tlb_inval->pending_lock)

vim +484 drivers/gpu/drm/xe/xe_tlb_inval.c

6b42b635d6a20fd Matthew Brost 2026-01-16  471
6b42b635d6a20fd Matthew Brost 2026-01-16  472  /**
6b42b635d6a20fd Matthew Brost 2026-01-16  473   * xe_tlb_inval_idle() - Initialize TLB invalidation is idle
6b42b635d6a20fd Matthew Brost 2026-01-16  474   * @tlb_inval: TLB invalidation client
6b42b635d6a20fd Matthew Brost 2026-01-16  475   *
6b42b635d6a20fd Matthew Brost 2026-01-16  476   * Check the TLB invalidation seqno to determine if it is idle (i.e., no TLB
6b42b635d6a20fd Matthew Brost 2026-01-16  477   * invalidations are in flight). Expected to be called in the backend after the
6b42b635d6a20fd Matthew Brost 2026-01-16  478   * fence has been added to the pending list, and takes this into account.
6b42b635d6a20fd Matthew Brost 2026-01-16  479   *
6b42b635d6a20fd Matthew Brost 2026-01-16  480   * Return: True if TLB invalidation client is idle, False otherwise
6b42b635d6a20fd Matthew Brost 2026-01-16  481   */
6b42b635d6a20fd Matthew Brost 2026-01-16  482  bool xe_tlb_inval_idle(struct xe_tlb_inval *tlb_inval)
6b42b635d6a20fd Matthew Brost 2026-01-16  483  {
6b42b635d6a20fd Matthew Brost 2026-01-16 @484  	lockdep_assert_held(&tlb_inval->seqno_lock);

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
