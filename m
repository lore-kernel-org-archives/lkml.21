Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796461536;
	b=RXpmgIv+d2Z8+3XIfOYmYl4xNBjGBVOW5LcD0RKxRtaKRUAXFwjq00S/gn1jh+p6zRCr
	 XCZIfmqKlv5jhjcKRx2mBHmnEFODM8298Zp4kW4XYGA0dYCHN/z5x95LqouleigkcX3t6
	 WQMoeqCnaIa4DgKcFWlnwAPAA4TF3DIMipPfseimq0ohfbMbSd4TIyfMtzxMp78Z2uvRf
	 +HuVa7Z+Kc0m4nx2Yzo8/QiX0nvtQXQ6Ei0m7JrsE0Y7BxJLF4cQlaFJBX7PDUuBEEtHl
	 5pk+rg4ux86cqaJb7RZqgzx3fOMe0mgmYsFYAakEJKhAeFIZ0cO092o+oMRUtcEAWMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796461536;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NfA9EV0lkXmaZM2bac5+VnnHaeE4wxde6RImjy6pmM8=;
	b=cY28z6NY4GSbfe/6RNyaKthu9RFKxrfr32O1+5E5XmG98fcT0tlqA3DXyUA9OyKPROv/
	 5+1PeH4Jt2s0ODZ+WVv7sOFh42adQ58lVauCTCC8AZ0LWwCviuddvz72tiTkbW0trnACU
	 06oaSVA2kJdag0T++o4J2/ce/hzd2yF4JzgHsmseJPcb/+NMdQ9wKiZ4FkFgzd6LMX/2T
	 XLFSfdhqnI1pSJLGnKY4k2F9ryAjH7EVfgNr4kBtmVpZsV6CYmTwLRhNvjWWjzTsqm6DT
	 +EKHImaY0H8fJZy4YMbOCakkz8H6FgVLPYrkw68vydZY1bYeS6TBwAIfqlhmh1XTvMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TLBxfX3R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 995FB606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 09:05:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TLBxfX3R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95CD31F0092B;
	Sat,  5 Dec 2026 09:05:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796461536;
	bh=NfA9EV0lkXmaZM2bac5+VnnHaeE4wxde6RImjy6pmM8=;
	h=From:To:Cc:Subject:Date;
	b=TLBxfX3R9lmGQMerXl7BWq3QwuY4CTsAIh12XxzECmNr8DZxT1nyZLYpi8Wdy09YJ
	 QvOnAOMUzjW3o/5S3sKrRNVUt134S9Zsaeco4P6vWZuCoov87FD0SbFIPdrjVfvTPr
	 ZSkPN/UhXbujVVLixFP2HCumCzReIaWHjAkB6XJdf+CWNu8cjCRwFVNIjjweybvQtT
	 8SEx0WIyESRuWHYr/CDljoyUhk6hcLs1cnWn1VNsvl99ekJCfkPALFvPf//UToufTu
	 JPvZ7guRXNMGzl95gpfvuZfzheD4TCWondOYQavC9nmbhne+nuWhzWuyF4ApMTKTWp
	 Fd6klcu6q4UMA==
From: Mike Rapoport <rppt@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL] liveupdate: fixes for 7.4-rc6
Date: Sat,  5 Dec 2026 11:05:30 +0200
Message-ID: <20261205-fixes-2026-12-05-5c13201dc2e0@rppt>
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

The following changes since commit b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f:

  Linux 7.4-rc4 (2026-11-22 14:57:40 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git tags/fixes-2026-12-05

for you to fetch changes up to 5b8a3f8fc1e81bf5ae4c77e8b644a5e6883466a0:

  kho: don't fail kho_init() when debugfs is disabled (2026-11-29 21:33:47 +0200)

----------------------------------------------------------------
liveupdate: fixes for 7.4-rc6

* A failed kho_init() on a KHO boot frees kho-bootmem memory that is still in
  use and  panics.
  Free the kho-bootmem areas in error paths of kho_init() only on a cold boot

* kho_init() treats debugfs initaliation errors as fatal and because of this
  KHO can't be used with debugfs disabled.
  Don't fail kho_init() when it can't create debugfs entries.

----------------------------------------------------------------
Chris Down (2):
      kho: don't release incoming bootmem areas when kho_init() fails
      kho: don't fail kho_init() when debugfs is disabled

 kernel/liveupdate/kexec_handover.c          | 19 ++++++++-----------
 kernel/liveupdate/kexec_handover_debugfs.c  | 19 +++++++++++--------
 kernel/liveupdate/kexec_handover_internal.h |  8 ++++----
 3 files changed, 23 insertions(+), 23 deletions(-)
