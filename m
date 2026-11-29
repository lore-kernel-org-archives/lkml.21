Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795941794;
	b=X7Qjs5EKUGfmADjczR5OuUgd//OhhaeGUseiyUJdGf6UBvSDAEt0QWXONnFRg50bXBTd
	 eDQrCBAPLX9YFoI7HnWHuxp63XqdSvSUgVnmjbYHfyCDVq08oeXwmKLTOX5aa5BKiDs9e
	 RAn7opPBaO8f7fxhroT7S6Ub7dsoGie6EC6vIbvOf1Qp/DK8uPQOOdHHjS0VlLKUJm+lT
	 zuQaWsbWCs+4morin8MvNOwqoK6/5nEJkHNxJoWVX6D5xSG5MoisIKqroVI5+GNA9yvtW
	 i4LKY/ebj+KnWv8P3m4P3ncExCx9aVnL9Y5O9YDuvA1myoc8HY2yRFAweQ/nysSpPhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795941794;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wdoCXltlcPznD1CidV+ryFpxBWJdqXpnKN9VFg2t0xU=;
	b=DQbK2Ho3I32HzbRtEynrFIc9grwQqwwi9nrIWKWKTJSWr8Ul2BfIskBX977CfRb15cP0
	 W5hLq9ccEweZ6pMC+cyx/hQpnwN4EK/aNv7MrnE41fkNGGYZOdbAlg/ktrVf2ZjmEFXZM
	 K8/JAk60ScbP7qRXcWwfp3OhBbWrWoUBCBU7sWOWNnmzWJEOHnTF6vUzAqgzlD4XnC2S8
	 1rCmvA8E9m9yOKIPbhnAbLVcy113eTqEvNm6g8JX99C3zWybPZvUqKcl8KStfXTK7rcNr
	 6wvT27UJI/EoKNMnyuFxxhI3yksl4uCCE79Deh8wI6EKA/Ez0wEHql/fVBUZkqyWGJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gTItpP8T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61125606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 08:43:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gTItpP8T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AA121F00897;
	Sun, 29 Nov 2026 08:43:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795941794;
	bh=wdoCXltlcPznD1CidV+ryFpxBWJdqXpnKN9VFg2t0xU=;
	h=From:To:Cc:Subject:Date;
	b=gTItpP8TH+V0khiZ9KE+FXxTWIParW9ioE54KTHIPuqbxHGdzaa7OLy8jQMMKF3u6
	 kqlc+CbnufdWcDKHzaBgmvcqTyvI0XBj4vd+gnVhZ9lxSwu6YdraJWDMHtIsg+3Cyp
	 o5HOVsQFU1aCj4I6zntJmPVb/9JP8ROPaJFMGsi+BDc2+vuOPj/jBTdu+8cn4cwQWK
	 jc6AX/BStuQC1jKqU7hm3S7nViIxNske55gav3Wx7WcenIZu6SSU07THnMfaO4U7Q3
	 sQAHfk3gAi7VmLew1wl/lrVBupb3yg7cab5mbRFDlH2nffUleeDZvTOlJbYdrUFcSO
	 0geU4b1GDXs9A==
From: Mike Rapoport <rppt@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL] liveupdate: a fix for 7.4-rc5
Date: Sun, 29 Nov 2026 10:43:08 +0200
Message-ID: <20261129084308.610545-1-rppt@kernel.org>
X-Mailer: git-send-email 2.53.0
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

The following changes since commit 58c5852ca96c58cdfdb9646870b217fc54d06a97:

  kho: check fdt_phys in is_kho_boot() (2026-11-08 11:20:19 -0500)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git tags/fixes-2026-11-29

for you to fetch changes up to fa1c0f103fd68558613d3df76e222463c6e4fc37:

  kho: do not expose incoming sub-blob contents in debugfs (2026-11-19 13:31:21 +0200)

----------------------------------------------------------------
liveupdate: a fix for 7.4-rc5

debugfs/kho/in/sub_fdts exposes data that KHO users passed from the
previous kernel. KHO does not own that memory, its users may have already
freed it and reading these files can cause a use-after-free.

Drop support for debugfs/kho/in/sub_fdts.

----------------------------------------------------------------
Long Wei (1):
      kho: do not expose incoming sub-blob contents in debugfs

 Documentation/admin-guide/mm/kho.rst       |  4 ---
 kernel/liveupdate/kexec_handover_debugfs.c | 47 ++----------------------------
 2 files changed, 2 insertions(+), 49 deletions(-)
