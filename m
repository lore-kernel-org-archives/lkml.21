Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797891330;
	b=BcJnoe5IaF2U5y1VlJ0TocV6xwVJAg5RFIFe+Yz41oCJ6OT9vBFTwkO5LEAa5q6rqYcv
	 oZkUq8zW64JZgt9KDXAaCSGE3xeXdCCXvyPdArP9ZKLqSPC8nZVs9sOcQR55HB7ZE4v0U
	 B4t0JgyU9+c1C1QRYtApPfUDpJe4eXZijeahu3KAKiVY6OMDZTxJnFGppsp2ryyJoolcM
	 ljY1Km5GxqsWPt1AaiN6PxZRIGBqFaoUd3X/K/R6UU+cOhKUKuDYcg0SBSnBOxI1Tx9C+
	 dSo+AiQhqlT0SC5rh6jObaTANm+XYpmxcAvT+x+V4hF2AcvYNApwABgEg/HMqL/WXjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891330;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=4kuk4XC5OtbV1UUuzjh+z2gc6psDctX08qMJEHBiFN8=;
	b=VSBQydy26gSWKNAXGnmUnpjQSzfLdKXAgNubNfEBIHLDT7brqCgTgT3oWmTMKdTJDcjg
	 Gnba+NmIemmrJ6V3/wgBfYbFLW0FTvsMr0/OVSq5Ta0m8YkJ4WaeXe9E9Vriv9tTjkMEn
	 nR6HedkzzFX2e6MJXiStvhJ26GYYW57XU9Kjk2TmLF/bZ389as+SvUOEqRkSxPfq9YNQj
	 JKiG+uWlNoh29+p0afPOaOStysGC28BelrZemTQpHejjtiviQEOkEFjCEcHyLqqko5lGC
	 877Bh9v64o+DWBdTj9RqAjjzqMdo1x0ygdWIYeyXNXnwxlxN+shKIvI0vcXjuHTo2SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R2wzOT8b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CDE5606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:15:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R2wzOT8b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D65E1F000D9;
	Mon, 21 Dec 2026 22:15:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797891330;
	bh=4kuk4XC5OtbV1UUuzjh+z2gc6psDctX08qMJEHBiFN8=;
	h=Date:From:To:Cc:Subject;
	b=R2wzOT8bsx2huF6OUSzBtgUzIoJhwDkxuPQNlXlMIg2Oso5vPEuvoY1TdxfVQMxyr
	 JbXQ2eQcZfIbMJBwmzbFXLXuLjLwOkgb0lOwrtClKYBmd/0s56XxxkiisC0JVVpCIp
	 p6QBpAeTFLot8dlyHSh5qvnBa01WcBeIG2PK/aZ7uW70cjjfaibQjOar6EXnlcSOi4
	 gE1/Reu8OhmeMEglNYkiGDJmhiRXHbTxbzpSm/QSsi2BBWKHKsBQp4Ix6SLeCbWAnc
	 AqE7Y+pce8ypfpGEMosrz2XEu/9sdGTKxkFJQ1lDKWD0/3/gRwo/iEXzxD4rciOxwb
	 q2EiizRQmG4lA==
Date: Mon, 21 Dec 2026 14:15:29 -0800
From: Kees Cook <kees@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Bence Csokas <bence.csokas@arm.com>, Kees Cook <kees@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <n.schier@fritz.com>,
	Nimantha Kariyakarawana <nimantha.kariyakarawana@kuleuven.be>
Subject: [GIT PULL] hardening updates for v7.5-rc1
Message-ID: <202612211415.34D6E5E23@keescook>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi Linus,

Please pull these handful of hardening updates for v7.5-rc1.

Thanks!

-Kees

The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb:

  Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/kees/linux.git tags/hardening-v7.5-rc1

for you to fetch changes up to 7d8bbf983c79e2c67ce816fc43bfb9b10dba88ec:

  gcc-plugins: latent_entropy: Handle functions with several exits (2026-12-20 17:50:46 -0800)

----------------------------------------------------------------
hardening updates for v7.5-rc1

- string: Clean up kern-doc Return sections (Andy Shevchenko)

- overflow: Generalize open-coded offsetofend() for struct_offset()
  (Bence Csokas)

- bounds: raise minimum required Clang version for __counted_by

- gcc-plugins: latent_entropy: Handle functions with several exits

----------------------------------------------------------------
Andy Shevchenko (2):
      string: Group zero related memory APIs in the header
      string: Add missing Return sections

Bence Csokas (1):
      overflow: Add offsetofend() variant of struct_offset()

Kees Cook (2):
      compiler_types: Require Clang 22.1.0 for __counted_by
      gcc-plugins: latent_entropy: Handle functions with several exits

 scripts/Kconfig.toolchain                    | 14 +++--------
 scripts/coccinelle/api/struct_offsetof.cocci | 14 +++++++++++
 scripts/gcc-plugins/latent_entropy_plugin.c  | 17 ++++++-------
 include/linux/compiler_types.h               |  2 +-
 include/linux/overflow.h                     | 12 +++++++++
 include/linux/string.h                       | 37 ++++++++++++++++------------
 6 files changed, 60 insertions(+), 36 deletions(-)
 create mode 100644 scripts/coccinelle/api/struct_offsetof.cocci

-- 
Kees Cook
