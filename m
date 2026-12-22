Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955867;
	b=kiJMalCluzKd3oxbKf/xz9UeeX1RBX5VYoDbnL1kjsf/x0VbiWBeN8yNWRIOLnpA7EEW
	 B608gkBbl7xhNpyWBmxv78jwAJwr41g5iSV5zxtc2ShGSjdiy5O/VU8JaVguUkXc1dpZq
	 CXnYGkglKhc78IcPsm0JsrGPH0vBdz0ISskG8pMv61g2/wOzXISJcXf5BieHmhPc1uzCz
	 oVHRuHIVG0i54xbOMpO2YXoLRIa+TsY69XVAv7OF2bL83QrfcyEsYn4o2CT2v1OEYyDLe
	 cHSpBM/emrd6ih7u0JfNbmXEdgM8VmqKn/xbyDgwE8bQ699iCYVeJymkx299wlyD/ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955867;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2dgXy80yfX+JIGxeBzIgUViqyNEZ3e17cWPjuIJn2U4=;
	b=a3zW6L+0juEA2FycMHj4DWaJlLgOUBHdexLgZsK/zSb4pUUL7gH8Egq4I7qek4IliyN4
	 QSaY7wrIArYnNAuoMWQZdnmMTv2a6/Azkcsy6/ufkvkpLpO0LfskIcwhlhr6AZOScR+bi
	 +cjoLjTC5l5i1+rREOMQkyAEgxcS7WqyvG8+sTc4xcZ4DLHR1PW4QLWm4INuBbhSMhoRy
	 JyPexBMrM+3H/OudevPndHLe/xMN9bfONpVeNqIU2K2CS1C077TkbM/riu+1x+Y0mGlMJ
	 EJyMzRKwzJJPMevJp4Yc7mzDQmI2QPCgAobu+V7Wtlh4f3zmWB67Dlgz1A9Jz86T2EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=uIc4YCjp;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4860A606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:11:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4860A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=uIc4YCjp
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 90EF9152B;
	Tue, 22 Dec 2026 08:11:02 -0800 (PST)
Received: from gaia.lan (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 7D69E3F628;
	Tue, 22 Dec 2026 08:11:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797955865; bh=TEaPTA71R//G4MFQXF3xqTDkABl+rL5Ej6DkR+culbY=;
	h=From:To:Cc:Subject:Date:From;
	b=uIc4YCjpoMStLk1bC5VIZrIq/MPWlQ4bh7yGKZomNOW5rsNr7I/AIhewQ0nAgKleU
	 PnzykaIjohfSLyDwsIzeydD8nDVOg6L3pb4kV/3vMRI9h6phUVlQQRrjn27DJvlwiv
	 mmpaye/Vn+o3qVVQI/fKWAS7E82RS+exs2Y9cByA=
From: Catalin Marinas <catalin.marinas@arm.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Weilin Tong <tongweilin@linux.alibaba.com>,
	Keqin Zhang <2024302183046@whu.edu.cn>,
	Breno Leitao <leitao@debian.org>,
	David Hildenbrand <david@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/5] mm: kmemleak: assorted fixes mostly from Sashiko reports
Date: Tue, 22 Dec 2026 16:10:51 +0000
Message-ID: <20261222161059.2390225-1-catalin.marinas@arm.com>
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

Hi Andrew,

These are the kmemleak follow-ups mostly to Sashiko's reports and one
more finding that turned up during code analysis. They are based on
mm-new as they depend on Stefan's "mm: kmemleak: keep full physical
address for OBJECT_PHYS objects". Normally I would have sent them at
-rc1 but I keep getting patches from others trying to fix the Sashiko
reports, so I might as well post them now (feel free to queue them post
-rc1).

Patch 1 fixes a potential page fault during scanning after vrealloc()
shrinks an allocation with tag-based KASAN enabled. It affects 7.2
onwards (including the 7.3 LTS) but I left out the Cc stable as it
depends on object_tree_addr() from Stefan's patch: it would apply
cleanly but fail to build. I'll send a separate backport once it's
upstream.

The other patches fix races reported by Sashiko, mostly around disabling
kmemleak at runtime:

- Patch 2 fixes a deadlock between stopping the scan thread via debugfs
  and the scan thread waiting for scan_mutex. Keqin also reported this
  one [1].

- Patch 3 is Weilin's earlier patch [2] with a new commit log as it
  fixes a different race, with the readers of the debugfs file, when
  kmemleak is disabled before kmemleak_init().

- Patch 4 prevents the scan thread from being stopped twice or restarted
  after the disable-time cleanup. It depends on patch 2, otherwise it
  would deadlock.

- Patch 5 keeps tracking the partial frees until the scanning has
  stopped, otherwise the scan can fault on the pages freed by
  vrealloc().

I'm sure there will be more but I think these are the ones worth fixing.

LLM help, other than Sashiko (Claude, Codex): race analysis, testing,
code and commit log checks/suggestions, identifying the problem fixed by
patch 1.

[1] https://lore.kernel.org/r/179782980660.186134.4965535990944003511@whu.edu.cn
[2] https://lore.kernel.org/r/149d93f2cfe20d355f4d9882ce2bf99030217772.1793871596.git.tongweilin@linux.alibaba.com

Catalin Marinas (4):
  mm: kmemleak: ignore the KASAN tags when splitting an object
  mm: kmemleak: do not block the scan thread on scan_mutex
  mm: kmemleak: stop the scan thread with scan_mutex held
  mm: kmemleak: track partial frees until the scanning has stopped

Weilin Tong (1):
  mm: kmemleak: hold scan_mutex while freeing the kmemleak objects

 mm/kmemleak.c | 42 ++++++++++++++++++++++--------------------
 1 file changed, 22 insertions(+), 20 deletions(-)

