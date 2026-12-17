Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479469;
	b=Jer+/gd0prg8clxMtvo9ROfVCavXPReqI3CWJ88i7K9sfxDUVZ74R23qv10W1Tg0aE74
	 6EIsYlMOnkJ273QBCDLd0m69dD1qfzDKWLccahu6Sh4nNaRf03Dx5Iohu+XYR69Pa8293
	 AlDnt2KwSOokdqYs0Aqqsjh72ZkgBxMnQKtvUk2fNHkTC6lj3E1/fAYFVPcgPnrYYEnPT
	 GzAQYiexVtsRut8TmwECPi8V7uL3Q3l3MMJbywgOSbs0lFwPEpmklDSiKMYljHoN4w5dl
	 uERTY/u9+Q7VvrBa6VRYuSfQdnlpWpuj7YGXi/JfebcwwTDMlJWJDkFlO3Fg4ANcOwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479469;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=Ve6n7dzpdl4vTczyBZukL8iRWzz9bGN0qXkWDjjRLj0=;
	b=0vTrNnC2W8ce04yCMC3avCXU7sQAgPflDOVoirSfPVKRpoo6MsTCr2qqgugySrv9y+mB
	 yjh92vvMqDdUoaypWVHL4eq4zSsSspm1ZYBJBeNRGCZVMpjYEWU0b8DiiJofql56bmkfN
	 ut+EcxN1SsEd9uFRml305uu/ZbeDaFwMToBArdiT1odRVmGsNTsJmw8aofwfxjhnHZJyM
	 rGOIpCSjfH6e3Lzj3a7Wc7pEVrziihLuGM2t4x3MoVRCIhIDlM7YpEg7Pah1qLcoIznmF
	 MquvaMk9MszL7nrOF6cHjWFzui7G3qX9G3iSHxe/LCfWoNLNNK0iNVax/OevQ7YK83w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ahW0wlL0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37955606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:51:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ahW0wlL0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 103E91F00936;
	Thu, 17 Dec 2026 03:51:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797479469;
	bh=Ve6n7dzpdl4vTczyBZukL8iRWzz9bGN0qXkWDjjRLj0=;
	h=Date:From:To:Cc:Subject;
	b=ahW0wlL0XRrGsq9X3pr4+iWZx1pVkWCSdjFtXqINbwlgoLhm58eIdcbxNwTKidZa/
	 rOyPqhHqytwUVgEZPlNIvdOj26Kg6YwwF1fAlVlt4jAQFk9ysqxH2r7yF8sSvv3Jfn
	 3J8fXsQqx/7nCUZM1eI+Svb1s1tZ1AMS/8PH9wxfitdKrkjrr/SQj4fi8TMsWVjGJs
	 HKDBs6OvpuXdGCyyUo2exG5GtAh+5NdxtkEtrmbdAv6cZQOV6NB1SDrS7s4ON6j40o
	 aCl/MGGO66DLp51Uf36Z+1dlDTa2Camq/r+vDhVs1pRFi+NVEOdEf6MSvAUUV8mFDf
	 5Gnp0uPnzuxvA==
Date: Wed, 16 Dec 2026 19:51:08 -0800
From: Kees Cook <kees@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, Arnd Bergmann <arnd@arndb.de>,
	Kees Cook <kees@kernel.org>, kernel test robot <lkp@intel.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [GIT PULL] hardening fixes for v7.4-rc8
Message-ID: <202612161948.DBE3E95B@keescook>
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

Please pull these small hardening fixes for v7.4.

Thanks!

-Kees

The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb:

  Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/kees/linux.git tags/hardening-v7.4-rc8

for you to fetch changes up to aea729df56c2fde2081a24a7619fbcc541dcb266:

  lkdtm/usercopy: Avoid unsequenced accesses to cache_size in lkdtm_usercopy_init() (2026-12-14 17:24:11 -0800)

----------------------------------------------------------------
hardening fixes for v7.4-rc8

- seq_buf: regularize termination in corner cases (and fix inlining)
  (Kees Cook, Sasha Levin)

- lkdtm: tweak variable hiding approach to handle recent Clang warnings
  (Nathan Chancellor)

----------------------------------------------------------------
Kees Cook (1):
      seq_buf: Mark a seq_buf overflowed when terminating it loses a byte

Nathan Chancellor (2):
      lkdtm/bugs: Remove volatile from element_count
      lkdtm/usercopy: Avoid unsequenced accesses to cache_size in lkdtm_usercopy_init()

Sasha Levin (1):
      seq_buf: always inline seq_buf_terminate() and the helpers around it

 include/linux/seq_buf.h       | 39 +++++++++++++-------
 drivers/misc/lkdtm/bugs.c     |  6 +++-
 drivers/misc/lkdtm/usercopy.c | 28 ++++++++-------
 lib/tests/seq_buf_kunit.c     | 84 +++++++++++++++++++++++++++++++++++++++++--
 4 files changed, 130 insertions(+), 27 deletions(-)

-- 
Kees Cook
