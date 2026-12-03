Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305789;
	b=HM+FUnmUK8B47Fu7ZXQ1pjUA+9sda/3UGdcBZHr88HpG8TEzegAfND866KFCCpTVdZbA
	 YVzvlsHqhmAcegQSyHUmCLGWKE7SesYlw1go+ciXB3FnL6NKEEHUG7m7iYfGqgG9tAbxI
	 C3rX7ZgbI8UWmjUk/2BppcCmZXGj5Fc9GaT6vCPmvDfcI1ssZvcflAwjchwjo0ZCfL4+X
	 A6xeeUNmjB9WyB+ihtVm1SHrd3BzDoxGt9rOZX08btS5IlBhBg1a/+mgViT3nJPJIKdn3
	 zQ9IaquuflFccTl+R0GextOzi2l33bGD6aWt6hIm5PHvjqjDPI2aOzfxOHIMmbs6hog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305789;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MmpUA/7ie1Ti0rW9653F2BmS/BAVtiWczx6VHPJ6qS4=;
	b=DdqG5enK6YKC7jtYIUYLMIWutwr43W14hb0pGc3sp3lSoZmANvuYNz7dsFYuW9rhqt51
	 tIQOwA3F+ovR5KsuuzT9IoEEXMsptikEqtoWwLE7rmKDuEBz1L9z0VTV8F57gglDZJlYw
	 CkPOOVKbEHgzoTDdGW+4oHv9XPqOUIQIzbl9riFtsoydc2QOY6a1Lf+U3U7LqnJOrzdIz
	 wOpgpbRjuCxCrlU8u8KqA+cEtYHdZoIHuRoKmKOIZBBKO0EsYawH3dME5gm/X2S5YGvCD
	 6NfQfEA3vGXD3aU1VHibPVeOQj3usCWrVABICgyJRzBsTZw6nSm0RecyHmcsJMjOqcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FW19n40n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52D0A606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:49:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FW19n40n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A955B1F000C1;
	Thu,  3 Dec 2026 13:49:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305788;
	bh=MmpUA/7ie1Ti0rW9653F2BmS/BAVtiWczx6VHPJ6qS4=;
	h=From:To:Cc:Subject:Date;
	b=FW19n40n3PWIGZTOqvjFDcsAINg43SLebeIZFvoKRl96iRGsbzzVJWKsbgSVA3MAP
	 VsdXqEMxhToXzKihZ/wfSMjqqPKrWAvQ531b6EiHyJ0WzujFAsfNGyVEUhOXPdhnSW
	 4Fr1NgX382aF4bj0o6xeaViq1Qr5/yRUqSJYVKphellrUcYw/DaF2jp7+qFMaKDfJI
	 Vix2n4c7g4HdsxeKq0qhK97sSKbj3kXilKfZKt4OXT7IdDePxW0w2gE7XZjwiWHBgm
	 iiep/gw7GPOvbUwClIwTR0YZOd92BSIiHDvj2YN2slWctQXWSavzb5PPldnCmNqrBr
	 pEhx14Ss+y2ZA==
From: "Harry Yoo (Meta)" <harry@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: kernel-team@meta.com,
	Vlastimil Babka <vbabka@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Hao Li <hao.li@linux.dev>,
	Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	linux-mm@kvack.org,
	LKML <linux-kernel@vger.kernel.org>,
	Zhan Xusheng <zhanxusheng@xiaomi.com>,
	Uladzislau Rezki <urezki@gmail.com>
Subject: [GIT PULL] slab fixes for 7.4-rc6
Date: Thu,  3 Dec 2026 13:49:41 +0000
Message-ID: <20261203134945.222052-1-harry@kernel.org>
X-Mailer: git-send-email 2.54.0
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

please pull the latest slab fixes from:

  git://git.kernel.org/pub/scm/linux/kernel/git/mm/slab.git tags/slab-for-7.4-rc6

Thanks,
Harry

======================================

- Stable fix for the kvfree_rcu boot parameters rcutree.rcu_min_cached_objs
  and rcutree.rcu_delay_page_cache_fill_msec being silently ignored since
  kvfree_rcu() moved from RCU to slab in 6.14. (Zhan Xusheng)

- Stable fix for a possible deadlock in kvfree_rcu() under memory pressure
  when rcutree.rcu_delay_page_cache_fill_msec is set to 0. The minimum is
  now 1 ms. (Zhan Xusheng)

----------------------------------------------------------------
The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/mm/slab.git tags/slab-for-7.4-rc6

for you to fetch changes up to 0983f88e2d6d734dc35cd9ba4f4c3b4082555024:

  mm/slab: don't queue the page cache work under krcp->lock (2026-11-23 14:12:59 +0000)

----------------------------------------------------------------
slab changes for 7.4-rc6

----------------------------------------------------------------
Zhan Xusheng (2):
      mm/slab: restore the rcutree. prefix of the kvfree_rcu parameters
      mm/slab: don't queue the page cache work under krcp->lock

 Documentation/admin-guide/kernel-parameters.txt |  2 +-
 mm/slab_common.c                                | 10 +++++++---
 2 files changed, 8 insertions(+), 4 deletions(-)
