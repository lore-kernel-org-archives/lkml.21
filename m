Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798151381;
	b=dQawPQjuJtuNH7lJluNAs8eHQoRM6hJC30SzEwihOUSUig0p/wOY28ib32rtfAgjj2H9
	 uWMex0Z3/ITd9czTVgeGz9+TICFfIM9wp38HANCP5IajGVtVhyyBl9aGl+fbs4nB7TpaW
	 9fO+mIt/sDO7K/dXZp+wic2EokborBg7slzLFICHobNbF0fDjSL7eeDujAaqQK38syJx6
	 V8NPyZJxM6/8351gNlM/XATTycmb6AD9fhZ0G6+6M65np4YN32QJBwL+mrAvSczb2zMOe
	 JtKrNAjC3Ne3qdYFjokyYm64/fuZW4GL1/XHwrw7SrY73QGwQZzGbrSa7oJGisoaErw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798151381;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5JMGGEcM5aDgDdgOq3kq+eGnKn6sHcsZqo2jgZZiCiw=;
	b=5Hm7ZVaqh5+6CUB6coYf19Ed6eGqtmNDclvVo9bNbMmO6p4z1zCp7FgB8Nz5wSqlLN9I
	 Do3epnbDnlcWJSURQ6xg6omUGWXyLqxE9RnNIz+TijGZwU27SXue6wfKx2cTMj9wukkxa
	 FqnfYUBOguZ8/Bx3TO70ZYyIEjLfVYvu+0YIcB2051yWWnPg+iP4ReWc1GVuh5IYJIjwG
	 S6VQZpmrIWXFAUA2s+xqLGcdAdQV/tJMb8Oz/1YpDvLN8XsMs0X+cR4F27A6V09Yvpkou
	 JasCAMWIvrrgmRdLB5iXb+kCt0yqSjyCC2H1o1yA/CEO2OLGKuHnMNNsb2ujR5mrpmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="e38VXRr/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3C31606A31A;
	Thu, 24 Dec 2026 22:29:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e38VXRr/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F9C11F000DA;
	Thu, 24 Dec 2026 22:29:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798151381;
	bh=5JMGGEcM5aDgDdgOq3kq+eGnKn6sHcsZqo2jgZZiCiw=;
	h=From:To:Cc:Subject:Date;
	b=e38VXRr/xJG7XZv8pvntOe/LbHVoDXtJiYR2qkwCEBZ9TyfbR0SdWqSCA/qn/f7IL
	 s7opvpcWOUPgxzUgQaF71O4B6J0N5wlYkRBekMqSRgW90MzjVJXjPTHlqEl6ICksjV
	 fqEqQ8ip+hRdrVIs8jmKYma1AZugExYLHE6mXsx7N8XhBAqtck3kx58Z0vyfNvSazW
	 8mwWpKO5K+r3tB8hiJhBaWNknzeUvZ0S4nt2tcvMO8EHFoQPHaTUtJ113AwV3JUOtY
	 28xCyhZkXy9ZkgdepjhVvcHI1FACTzSrvHTmJI4Pm+o+aznjg+XanZRiPpEgh49byc
	 XMABxeOiuA8iQ==
From: Pasha Tatashin <tatashin@kernel.org>
To: akpm@linux-foundation.org,
	baoquan.he@linux.dev,
	pratyush@kernel.org,
	robh@kernel.org,
	rppt@kernel.org,
	saravanak@kernel.org,
	tatashin@kernel.org
Cc: devicetree@vger.kernel.org,
	graf@amazon.com,
	kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	liveupdate@lists.linux.dev
Subject: [PATCH v1 0/3] kho: fix FDT property access and stale handover data
Date: Thu, 24 Dec 2026 17:29:35 -0500
Message-ID: <20261224222938.811248-1-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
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

A couple more fixes from working on kho-ro series...

FDT properties need only be four-byte aligned. With
CONFIG_UBSAN_ALIGNMENT=y, a regular kexec exposed misaligned 64-bit
loads in kho_retrieve_subtree(). With reserve_mem=, the same problem
showed up in memblock. The first two patches use get_unaligned() for
these reads.

The last patch fixes a separate issue with successive kexecs. A
kernel built without kho support can reuse the memory described by
inherited /chosen properties, then pass those properties to the next
kernel. Remove the stale properties when copying the device tree,
even when the current kernel cannot provide a new handover.

The x86-64 QEMU tests covered kexec with and without reserve_mem=.
Host tests using libfdt also checked that the outgoing device tree
drops stale properties with kho both enabled and disabled.

No need to backport these to stable, so no Fixes.

Pasha Tatashin (3):
  kho: read 64-bit subtree properties with get_unaligned()
  mm/memblock: use get_unaligned() for kho memory reservations
  of: kexec: remove stale kho properties even without kho support

 drivers/of/kexec.c           |  4 +---
 kernel/liveupdate/kho_core.c |  6 +++---
 mm/memblock.c                | 16 ++++++++++------
 3 files changed, 14 insertions(+), 12 deletions(-)


base-commit: 507b1167dcd868ab7ad0fdb92051a723aa4bb44d
