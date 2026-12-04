Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796415586;
	b=EaYUxhahRV0btcDJu5SBvSI4X1yp30VAm03bdh9yFMcJ4fFiRH5G0nJw6nhtyicX4Wi9
	 ApdumqyAV5i1AicUWjgUWBf8a5lVlg429ObALSZpXjIZ3ArRWhUJacSgX/H4rZ+jNGZbx
	 fIqdmdtyz6p83LL1TZEj9cMO4n/YxSoJa16o7aG1dZHtvdxCBidiCrXEsxRLmO2vytOpT
	 MCgqT6mWrjDm1Z1RwjxpbLYOwyAO3fBp/KIwwKNdG72byMKHs1UoGXpLgqUDcRmGnDDCM
	 P+fnk6qBMYjerZjES4QSMk6STgpT8Om8/AVgNNzmWmwK6YHZerhLZv9W4kZiCUmj98g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796415586;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=jzZcVzaA0iQviqtvWgTYEnX4bQfF6ZkMRXBAvxO279Q=;
	b=V/c6YctEuCVN0i/gkIDaHXKN3OOJi/Za8hsa2ix81gKkb/3OCaLvjuSoWuW6+fDMq0a8
	 G5USS+vOKx3z6wbCtdJxA3LaxvoGcZdqMxCV0zmeTMm7wJcaavJ6GAS5teRQ2NB/HTXos
	 oH8P2t3Hizcejx2dliVr+1HFHMEeh6E1eSh0BUKZgAtNoVtzW1JwstuWoBpirdM8h/kVm
	 SlzwLm9kw7atW0wzz9keLJxZrxJX0eNOUdvrf7lxYITlwARkhOh9H7YQGAiOOQ4ZcHs6q
	 TAcP+vEyPX1HUqlCI8H/alwXP5ZH4MHItrgfj0DWclBeETM+OB+xBpT/THVpHczmjiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=K0l0qUOa;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 681B6606A33D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 20:19:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 681B6606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=K0l0qUOa
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A866914BF;
	Fri,  4 Dec 2026 12:19:41 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id AC1633F7D8;
	Fri,  4 Dec 2026 12:19:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796415584; bh=wJ9gCW8cCRVjVihnIZQIDckb+kIbjLYfsktCydJVqZY=;
	h=Date:From:To:Cc:Subject:From;
	b=K0l0qUOan6tzxiWtA2MclSnE4y8Me07t7/y9cYjdKZ8sGfnUFA01h33mLxzSniGuM
	 xVUfTvZQneREqGvd23L7gMSB3rDOfTvMCzrAHdCfANc2/Edi5O2vGQDAElkdJf/cH0
	 1WAHof20bfjLd70UK82WVs5kIfHZghloRQd0WnS4=
Date: Fri, 4 Dec 2026 20:19:40 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Will Deacon <will@kernel.org>, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL] arm64 fixes for 7.4-rc6
Message-ID: <axMgXHk4Y71nBPvm@arm.com>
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

Please pull the arm64 linker error fix below. Thanks.

The following changes since commit 18817028301de963a3a25f6d7d652d1d3b79f570:

  arm64: fixmap: fix missing break-before-make in __set_fixmap() (2026-11-26 11:08:46 +0000)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/arm64/linux tags/arm64-fixes

for you to fetch changes up to caf9636865a8d7ca367d119d68459fc20d627077:

  arm64: Fix transient negative image size observed by the linker (2026-12-01 16:11:30 +0000)

----------------------------------------------------------------
arm64 fix:

 - Fix an LLD "does not converge" link error by avoiding a wrap-around
   in SPAN_NR_ENTRIES()

----------------------------------------------------------------
Ard Biesheuvel (1):
      arm64: Fix transient negative image size observed by the linker

 arch/arm64/include/asm/kernel-pgtable.h | 13 +++++++++++--
 arch/arm64/kernel/image-vars.h          | 11 -----------
 2 files changed, 11 insertions(+), 13 deletions(-)

-- 
Catalin
