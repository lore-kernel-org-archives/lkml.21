Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111154;
	b=VCaLT9+uwJmNAGdCzMtQjMSLMW28hiQYnDLa57KXJ/PHLa1jCcHIZBaHZ6yl7UDNAqh2
	 SWDtgqoCwKmb+8jhPZ+XXzJk2OyEAEyN85Zc0FGf64Ve3eJFMPVTq19vCPxyqJjOadnQL
	 f95LEmDcowGbgEmlpy0NBcVDYjuepY4QVKugr3op46dFiVHrMhyp023UQ37DLq/2M4iQV
	 hUnQWrJCYVCmyUMfeKCLpHoWhZ/2AIHulMcpdiL0maiBcly5YoaxwgUkCnPFpzpA8v78L
	 FVKph56lcrKvslpE+gurjaY0iTYzFYQp+Xneadnhfbx6eix3S2Zyf2md9Fr/SAEi3Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111154;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=RVrAS/ozSOP2HOhEfA06lQ8nUX8b7TSIrEdpX1oEF54=;
	b=nzE2ucWSG76q5OnXEUzAw4LYZ/0K+yefxannTXvvbL9T5xRliHs8FQOBmQEMre71tHHt
	 8pBjjC0oeXbj+9Wet/RsAeEsxtqtzIqpnchHmG5xPvuww9E/oX/ysRMPNqClowAKnrl+c
	 lRSJs264sSCPnvyfRqFdL3TGIOoY4vEI2CfHcKnVutrwp49MJMO2feb6Rh1MMat3wl/4G
	 zU1xnNgrxKcr7NRFnw8SUqFHDdaL3FPyskC0fNDT85TnHdMDDb1CKtCDhnR7ZGFfpKLDX
	 9HLfkSQyPUISIOqyPwm+BwmXowM7ix2Aj3mefMXFOsKObFtfYsXZcR/7QTmCeFYlrFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=u15hZI87;
	arc=none smtp.remote-ip=91.218.175.65
Received: from mta0.migadu.com (out-65.mta0.migadu.com [91.218.175.65])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B415E606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 07:45:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B415E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=u15hZI87
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=0lk2kxRaqeiAfPCA+WzZnghpzyGklN5pWwcmpuVG0S0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796111150; v=1; x=1796715950;
 b=u15hZI87ZA9MZdtSy+jy94NI95qluLWsSYDm6NJsCe02a2sv40YfvYNB0bFHc4FS8b7Qqei2
 3QJk11zP0hYIOvms+B6e2ZFE23G/HQcuAeekLtpX1KKLg+94wwFRtZmMiLCporUd16Z5LRrdb4n
 ML+YLSBYtys3lQXAdKl2dKAU=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 234b0b5d3e0fa614;
	Tue, 01 Dec 2026 07:45:43 +0000
X-Mizu-Trace-ID: 234b0b5d3e0fa614
X-Migadu-Flow: FLOW_OUT
From: xu.xin@linux.dev
To: david@kernel.org
Cc: akpm@linux-foundation.org,
	chengming.zhou@linux.dev,
	donettom@linux.ibm.com,
	kmehltretter@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	stable@vger.kernel.org,
	xu.xin@linux.dev
Subject: [PATCH v5 0/3] mm/ksm: fix ksm_zero_pages accounting on fork
Date: Tue,  1 Dec 2026 15:45:24 +0800
Message-Id: <20261201074524.539495-1-xu.xin@linux.dev>
X-Mailer: git-send-email 2.34.1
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

From: "Xu Xin (vivo)" <xu.xin@linux.dev>

Currently, fork() wrongly inherits the parent's ksm_zero_pages counter
and keeps the KSM dirty-bit marker on zero-page PTEs, inflating both the
child's per-mm counter and the global ksm_zero_pages counter.

Patch 1 fixes this by resetting the child's mm->ksm_zero_pages to 0 in
ksm_fork() and clearing the KSM zero-page marker when copying present
PTEs, and documents the behavior.

Patch 2 fixes false-positive and racy bugs in the existing KSM fork
selftest by dropping init_global_file_handles() in the child, avoiding
8-bit exit status truncation, and pausing ksmd before fork().

Patch 3 extends the selftest to verify that neither ksm_merging_pages
nor ksm_zero_pages is inherited across fork().

---
Changes in v5:
- patch #1: Rename ksm_fork_pte() to ksm_fork_zero_pte() (David)
- patch #2: Add Fixes tag.

v4: https://lore.kernel.org/linux-mm/20261124130143.128411-1-xu.xin@linux.dev


Xu Xin (vivo) (3):
  mm/ksm: do not inherit ksm_zero_pages counter or PTE markers on fork
  selftests/mm: fix false-positive and racy KSM fork test
  selftests/mm: verify ksm_zero_pages is not inherited on fork

 Documentation/admin-guide/mm/ksm.rst          |  7 ++-
 include/linux/ksm.h                           | 24 ++++++++--
 mm/memory.c                                   |  5 +-
 .../selftests/mm/ksm_functional_tests.c       | 48 +++++++++++++++----
 tools/testing/selftests/mm/vm_util.c          | 16 +++++++
 tools/testing/selftests/mm/vm_util.h          |  1 +
 6 files changed, 87 insertions(+), 14 deletions(-)

-- 
2.34.1

