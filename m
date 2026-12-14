Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292535;
	b=FqQHsgA7S9s288WsiVCm0sqolpXb4etTcoKZO6RGsK4YYHI8jQRluBqF+6J3StihdZeP
	 75jEbpiKGoWNy9LMLQYllD1f+YtnwmlVDAgD5G75eMGw2K+G3aCn/G/TlVr6sEmf844S7
	 1nl0yRrJIp5p1CNUJlDX5nUZgfNfLHZNfs3OUwyCrqx9QGfRCaXSF+lsEcGOj6lWBZldQ
	 IosO+om2ePHGtr645kv2Tkpsd3JMKcTm5L/Kv9A+Ty3Xch95S5vfjLf7e/B/iqmIbcM89
	 zrhLwVtzO62n6/CjY4rIMSdHA1pMicDvY6zlDzXOve7ugmmhi/SkybHMd5mo/FeDSjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292535;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=oaJemkhKv2kvBwF/uOYapz7l4OXM/65uQl6MuwKPXNM=;
	b=bwzP6IWlkLVaNkU8YE9sDNt665p20bteWFwL37x/UW95CfkgdA40D0aWVx4pKOZPvN8Y
	 nMhaTctwfd51nbEb/Fkz+h58kYIGiZqt8Y0bAReYGqlgH/FtKFfHUdZ3SYeWKBoOaMHMg
	 vaDpyETSAzK5qXl4zj84eVOKzXAEfg+9wjIyG8mhiEYHVqnBHHMP2MFErIlLAxI2LV9kY
	 UXX04yczrXH3DF3yAhB6TehbbQ/lYeImDEu53xgJ8S3LxBiaAcq6MrtMsojgK9KfEqHTU
	 3yvv6/ChwAwWgqhS4gh0Dv7gF0nbrc0JVKXg4Y8LP1OwWfvwkw12VjI3XkziavB8+8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=q8eEVF3W;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA47B606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:55:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA47B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=q8eEVF3W
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1797292532;
	bh=K4EDftEVCaXyfG2xZTE6Chu6KJtWlTmptl4ofjdLbIo=;
	h=Date:From:To:Cc:Subject:From;
	b=q8eEVF3WQBSD4MV01PqDYqY8wzCZ3krFFLBrptVjI7LaUtsBDxRMaQ5KjBOvpDAt2
	 oKSlQt8BA2ZdntLJ2O5T1HB+aa0lOZLOCyc/97WBWTrUoFd/T4NkOHpcKzKbBANaF5
	 TNxLeuc8zaBT2QD8FP1eKnD6TtyLOE0BYP53OLDo=
Date: Tue, 15 Dec 2026 00:55:31 +0100
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <linux@weissschuh.net>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Willy Tarreau <w@1wt.eu>, linux-kernel@vger.kernel.org
Subject: [GIT PULL] nolibc changes for v7.5
Message-ID: <14b4cbe4-37b5-44cc-a104-11bdf8fef3c9@message-id.t-8ch.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

Hi Linus,

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/nolibc/linux-nolibc.git/ tags/nolibc-20261215-for-7.5-1

for you to fetch changes up to 7f77437e795bbaed6de60fa8b8bf1290eefaa5c9:

  tools/nolibc: fix strstr() with an empty needle (2026-11-26 08:47:11 +0100)

----------------------------------------------------------------
nolibc changes for v7.5

Changes:
* New library functionality: dirfd().
* Various bugfixes and cleanups.

----------------------------------------------------------------
Arav Verma (3):
      tools/nolibc: fix strchr() and strrchr() for the NUL terminator
      tools/nolibc: make atoi() and atol() skip whitespace and accept '+'
      tools/nolibc: fix strstr() with an empty needle

Daniel Palmer (3):
      tools/nolibc: Add internal __nolibc_dirfd() helper
      tools/nolibc: Add dirfd()
      selftests/nolibc: Add test for dirfd()

Danish Khateeb (1):
      tools/nolibc: fix fopen() errno when open() fails

Thomas Weißschuh (2):
      selftests/nolibc: drop readdir_r() override
      selftests/nolibc: don't download GCC toolchain for clang-only architectures

 tools/include/nolibc/dirent.h                | 37 ++++++++++++++----
 tools/include/nolibc/stdio.h                 |  3 ++
 tools/include/nolibc/stdlib.h                |  5 +++
 tools/include/nolibc/string.h                | 12 +++---
 tools/testing/selftests/nolibc/nolibc-test.c | 56 +++++++++++++++++++++++++---
 tools/testing/selftests/nolibc/run-tests.sh  |  3 ++
 6 files changed, 97 insertions(+), 19 deletions(-)
