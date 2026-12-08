Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=83.149.199.84
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732093;
	b=gx1WsxiIRcw7LvT85EsGc9tbbQeo5I55IZJUu7/74UcYvKhJOg/kdbF1PAjI2AXiiUyf
	 h75KwzDmmGXz/cBYeBI5qhaLFnYif5xU2bRbPqaWZCtWFi7Qym9+23uH9yl98zAFVI/Z6
	 wun7pj7kkKIjLqbueHgtRy+4FQEI0U+OqD/VlADr4GxQOFfa+iYUC1GeemHXttDPHkCmJ
	 KYNbyhelYOewZxk4ORP78i33vJsmzvBe6yeRsOvPdutW/h0Mm9U69NxZ5oKShWcmLuzUm
	 4bbT+nK86MjL4OtK+rGCYAv+SVzK47dVDKbRRiMyBcG4MgcYvwM94xfmGgV8AoV+EMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732093;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=H1Mlk08caTb7kwFuGubiZC71oR8N8skmHrlig0B8ZTs=;
	b=niLHAbkw5GYOa6ta/3a8YYzv+GNWMqeJxTwvdN/ndVydfHE7pTEXsGVcDmT7CygSxDzT
	 uaw1vUudoxUaIYHBJM96J2u3xHPmpGX1EljvK4mkcvAwlRAaaWhrGU2wN9yJuEN9RMul+
	 32fXq8y82GMrA7LFHtXrPYGCHr9cTheyogBcoknn4x4RRsO/HaGx/zVw58vBAnt69SsPC
	 GNPf+sODIPDqeTLnCzK3JeiUNgk7g7p8TJVoM21D7u+ur5fwrj5rVjI4CUJVXFVdKQPGE
	 LFWg0ytM3gib8sOsIodfyoLKf5EZIAp0FvYWybn1gmcg8P8ubbUC73a0XMuPOMwnjag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ispras.ru;
	spf=pass smtp.mailfrom=ispras.ru;
	dkim=pass header.d=ispras.ru header.i=@ispras.ru header.a=rsa-sha256 header.s=default header.b=VNPvYeyA;
	arc=none smtp.remote-ip=83.149.199.84
Received: from mail.ispras.ru (mail.ispras.ru [83.149.199.84])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3B1F7606A33E
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 12:14:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B1F7606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ispras.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ispras.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ispras.ru header.i=@ispras.ru header.a=rsa-sha256 header.s=default header.b=VNPvYeyA
Received: from ubuntu-jammy.. (unknown [5.144.68.17])
	by mail.ispras.ru (Postfix) with ESMTPSA id 209D6406E9A7;
	Tue,  8 Dec 2026 12:05:39 +0000 (UTC)
DKIM-Filter: OpenDKIM Filter v2.11.0 mail.ispras.ru 209D6406E9A7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ispras.ru;
	s=default; t=1796731539;
	bh=H1Mlk08caTb7kwFuGubiZC71oR8N8skmHrlig0B8ZTs=;
	h=From:To:Cc:Subject:Date:From;
	b=VNPvYeyAxWEHX16Hg8ORfeLuFB1+/jSuJxEl8gAkDFA0dx2FW60sLz5ZpgHl4lhNo
	 sYyVHLovv03meY9G2T/xat2zOoWCfccmQWXDSFxwHSs+dV6RBYeyS+wavNEtoVfj7z
	 i6wLZUQQGovTy5UxwavDBqIoVSXTYAo6EinGaGkk=
From: Dmitry Morgun <d.morgun@ispras.ru>
To: ocfs2-devel@lists.linux.dev
Cc: mark@fasheh.com,
	jlbec@evilplan.org,
	joseph.qi@linux.alibaba.com,
	heming.zhao@suse.com,
	lvc-project@linuxtesting.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 0/2] ocfs2: fix local allocation validation and recovery errors
Date: Tue,  8 Dec 2026 12:04:56 +0000
Message-Id: <cover.1794867222.git.d.morgun@ispras.ru>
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

This series fixes an invalid memory write caused by a corrupted
la_size and a related infinite retry loop in node recovery.

The first patch checks la_size before it is used in
ocfs2_clear_local_alloc(). The new checks can return an error during
node recovery, including from ocfs2_begin_local_alloc_recovery().

The existing skip_recovery path leaves the failed node in the
recovery map and immediately retries it. A persistent error can
therefore keep the recovery thread looping indefinitely. The new
validation adds another path to this pre-existing bug.

The second patch stops recovery only when a filesystem error is
recorded during the failed recovery attempt, and returns the saved
error to waiting tasks. It preserves retries for transient failures
after an earlier error has set OCFS2_OSB_ERROR_FS.

The fixes are submitted as a series because they address separate
bugs, but the validation changes expose an additional failure case
that the recovery code needs to handle.

Dmitry Morgun (2):
  ocfs2: validate la_size before ocfs2_clear_local_alloc()
  ocfs2: fix recovery error handling

 fs/ocfs2/dlmglue.c    | 14 ++++++---
 fs/ocfs2/inode.c      | 13 +++++++++
 fs/ocfs2/journal.c    | 68 +++++++++++++++++++++++++++++++++++++------
 fs/ocfs2/journal.h    |  2 +-
 fs/ocfs2/localalloc.c |  9 +++++-
 fs/ocfs2/ocfs2.h      |  7 +++--
 fs/ocfs2/super.c      | 10 ++++++-
 7 files changed, 105 insertions(+), 18 deletions(-)

-- 
2.34.1

