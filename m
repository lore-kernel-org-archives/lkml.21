Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798151830;
	b=JBXVn9K15G2LduFGX+X8KjEcK6VKKY90TmWc+09lG4C9q8Ml5ciVXzrtGk/Dd7eZl4lA
	 Wq6/PFT3rXxaeBbr8sxT3YOTvqkiawo/eZ8fVxKDmQJKMyGjJsQyjLC9uGJ0cCLmeOZI0
	 28CKqCjcLIBK4GUuITd4uOT7G0Io42nQqg2QhOmgeITJQgXGiaUgE7NCkiT70cdLR6oJO
	 ffAZFdT6MVWMBskyVs/a6K/Bl10HpT7jVUKEyxce+dvvOs6oXTaFT3TTh6VVjS2dfjUhE
	 uZmwX+DbMMRxZKGUx4UoBPLQYMoekdaQyd5J9d4q3Jotwk7rZDDehmfd6SMj9WZ82Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798151830;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iq0XaLK9rIYYqwSRG0CI3hvrkl5jEIEW6ad97gzc1R0=;
	b=UKCdQhBm2F4tafG6TiNK7ni5FJbkbPYASLpcQAV/E4AqrKDsOJH/A++pY4s3vE379IYy
	 KRRqO+rJtaiObs6Vrz174/ANrt+9zIj3QSyDqXNmNVi2o086kKSphjbXLpMR9+At2RCmi
	 3YeYBaiyIi+9cTOCmAxrs562Ao+OG1CVgF+jB4mJdUQw0TLGO0PevYaVqedYVp3nGmDL+
	 3im9ccRtbGGpwQVQT47qobL1nJgNuHibeoKeGSm01cqJWAEumZz8RfyiCi/LNnYbLMvem
	 vgvBcd10rDRuqZgVSfxurPKTleGAJns5ege/azszQZxjoNW07lMWOgln96ckCJ635dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kq3CzWkL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A609606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 22:37:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kq3CzWkL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C7221F000D9;
	Thu, 24 Dec 2026 22:37:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798151829;
	bh=iq0XaLK9rIYYqwSRG0CI3hvrkl5jEIEW6ad97gzc1R0=;
	h=From:To:Cc:Subject:Date;
	b=kq3CzWkLur+IGCURgKOPrYLdB+oG28DfcqsYcSYP7tD1G22TD21eOmq23hUgsD7+N
	 IPSPmg/cUOi4N+WbgBYI4QDo/IlhGOJJOUyyozpWvXc4gTCxdW9FmcSyKmsIuDM0SA
	 A2ZSjp5H1oM9bYcuWPGtWsWAKTh8jci55QsO2prbJvDCGZ0asptSsuH2Z1QvQuWSK3
	 z7Iaao/Bb589AErxmn8jwUhNdP0v20ud96IQ9PL/fHIapLO+ISxkYqy+KDtmKKf5Wd
	 nRQQrj++FM7hgDyNgN42g+XIUYJIBkFQcH4bsEHwJFwKzpqw+RcqIVkJVRlUiWp6WX
	 B0YudE7BZo6QQ==
From: Pasha Tatashin <tatashin@kernel.org>
To: bp@alien8.de,
	dave.hansen@linux.intel.com,
	mingo@redhat.com,
	tglx@kernel.org,
	x86@kernel.org
Cc: baoquan.he@linux.dev,
	dave.jiang@intel.com,
	hpa@zytor.com,
	jschoenh@amazon.de,
	linux-kernel@vger.kernel.org
Subject: [PATCH v1 0/4] x86/boot: Fix memmap parsing for physical KASLR
Date: Thu, 24 Dec 2026 17:37:02 -0500
Message-ID: <20261224223706.861134-1-tatashin@kernel.org>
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

The x86 decompressor chooses where to put the kernel image before
the kernel applies memmap= options to the E820 table. If the two
parsers disagree, physical KASLR can select memory the user reserved.

For example, memmap=2G%1G-1+2 converts RAM between 1 GiB and 3 GiB
to reserved memory. The decompressor treats it as a 2 GiB upper limit
instead, leaving part of the reserved range available for placement.
It also mistakes an exclusion starting at address zero for a limit.

This series fixes those cases and makes the parser handle repeated
memmap= arguments and comma-separated lists consistently. A malformed
item no longer hides later exclusions. Once all four slots are full,
a further exclusion disables physical KASLR, but a usable range or a
memory limit does not consume a slot.

Host tests covered the parser, and x86-64 QEMU boots checked physical
KASLR with both forms of the command line at the four-slot limit.

Pasha Tatashin (4):
  x86/boot: Detect excess memmap exclusions across arguments
  x86/boot: Keep parsing memmap after a malformed entry
  x86/boot: Honor memmap exclusions starting at address zero
  x86/boot: Exclude memmap type conversions from physical KASLR

 arch/x86/boot/compressed/kaslr.c | 42 ++++++++++++--------------------
 1 file changed, 16 insertions(+), 26 deletions(-)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
