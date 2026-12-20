Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797760777;
	b=No0rGHaA5CdYYxOykmkuTo/ltmGE5Kcyr+IKaDly5b9H5Ro9V2q5mEESKJLxpSGyTLgm
	 vKfcL7N6yPrK9m9d2poUYlrOmqDKOmulBzTp4DbE7IL/3hUY32C1kR5xVPl+JbCBJ+lL8
	 fYnS3NwtoyF/pXoM6jFUX58edFjSai1aSeG2CgY8ngx9AsDgJkpjp9LOMmt0jTp8af6aj
	 NpMLChyQpdW7T63IlJWq4dj2DZTpTu905lM2HZ8/NJKniQ2TAUiXZFyuydwvC+UKhN2Ui
	 NvM8AEPekTmSVlFeIjlaBMiIuXunLBARYstMPwO8g+d24Vm7+Qisnb4PUzZfTwaL7ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797760777;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I5j24viFnSFHtrf1mCPFE7TXYKBUsGQqnHOC/HToDrw=;
	b=wa4plfwuXclD7TveY/UNJjtIPSrXYbyByXHBCPc6KaY+1pH186I+XVuAx6Z8f4tEgBvE
	 fFyP9ay0wi9IQOLuHHVrsyzqPK1vqiaVDe4zjbRlWYqMREbcOuy6y9u81wtl7huO0GHtQ
	 nwrlZbcT7Z1HRBRESyAjt+O+lLuHKubZd3UgdVRMYigyJR/0kB1AeFhNngkbjOC2zZmwS
	 IA5VGybI4x3MgvS6TgHkymIxexWo5pPKPkhMITxHMiFA8bXAqovGnP4E01vOyjbIis9Jq
	 zvNLi6p7cWgvWpLd+gmmCOYxINf56NZM/pNKU5I6fKStoanUs7RwnUV7RbEwDEpQnJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ouw1Jtdd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDE92606A32F;
	Sun, 20 Dec 2026 09:59:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ouw1Jtdd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FE361F000D9;
	Sun, 20 Dec 2026 09:59:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797760777;
	bh=I5j24viFnSFHtrf1mCPFE7TXYKBUsGQqnHOC/HToDrw=;
	h=From:To:Cc:Subject:Date;
	b=Ouw1JtddldJJT4V8t7Gr/Z7C8YHlGO4qxzTJkf4RC1K1H7Ii+lSuG4voq+ffzUgKQ
	 C3X6uUvgZ0I/Ns5pjNT3qVyolJtZTSZpbhwQRV9wMqrhuwRUe8c06oVLtij/ja4h+Q
	 uqdPSd3CIefJzyxS3/VV8/bJp1eOeJJoiNXxb0qPOMbwp1ZM6P8ZxOdsq0y1RSQ1lz
	 2n09jwavof6Pxvl1sCLvMYqdYQYxJ8kAk2doybkcAQC4Teq6K/CYJrSLQmA18/0isU
	 dg0ouFGFZQNGmxQffIqG01trd2FgX0fttZpFpAxcZaKgCHee+pANg5FfhRvkP2CBQH
	 gQU2v+I0rLNQg==
From: Mike Rapoport <rppt@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	kexec@lists.infradead.org,
	liveupdate@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL] kexec: updates for 7.5-rc1
Date: Sun, 20 Dec 2026 11:59:30 +0200
Message-ID: <20261220-kexec-v7.5-rc1-d80ef28c529a@rppt>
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

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git tags/kexec-v7.5-rc1

for you to fetch changes up to f37797b0fc77d9813bf935495bd5d9c025f54b9f:

  kexec_core: Clear the unused part of CMA segments (2026-12-03 16:37:54 +0200)

----------------------------------------------------------------
kexec: updates for 7.5-rc1

* The kernel configuration options that let an architecture opt in to kexec and
  crash dump features are copied over several architectures' Kconfig files.
  Declare these options once in kernel/Kconfig.kexec and make the architectures
  select them.

* Systems that already reserve gigabytes with hugetlb_cma= need even more CMA
  for crashkernel=size,cma.
  Let the crash kernel reuse HugeTLB CMA memory and only reserve the
  remainder.

* crashkernel CMA reservations have two problems: an area that fails
  activation is released to the buddy allocator while it is still handed to
  the crash kernel, and several areas with the same name break their sysfs and
  debugfs entries.
  Keep the pages of a failed area reserved and give the areas unique names.

* kexec_file with CMA allocations may place a segment below its required
  alignment or leave stale data in it, so that the new kernel fails to boot or
  purgatory stops on a digest mismatch.
  Fall back to the regular memory hole search for misaligned blocks and clear
  the unused parts of CMA segments.

* On 32-bit architectures with 64-bit phys_addr_t, shrinking a crash kernel
  region above 4GiB frees unrelated low memory.
  Use phys_addr_t in the generic crash_free_reserved_phys_range().

* Add missing files to the KEXEC and KDUMP entries in MAINTAINERS so that
  get_maintainer.pl reports the right people.

----------------------------------------------------------------
Merge conflicts:

* With the integrity tree, in kernel/Kconfig.kexec, reported by Mark Brown:
  https://lore.kernel.org/all/ayAg5CjfVGTRC7lg@sirena.org.uk
  Keep both additions:

     config HAVE_IMA_KEXEC
     	bool

    +config HAVE_IMA_KEXEC_OF
    +	bool
    +	select HAVE_IMA_KEXEC
    +
    +config ARCH_SUPPORTS_KEXEC
    +	bool
    +
     config KEXEC
     	bool "Enable kexec system call"

----------------------------------------------------------------
Han Gao (2):
      kexec_file: Honor the segment alignment for CMA allocations
      kexec_core: Clear the unused part of CMA segments

Jingyi Sun (1):
      kexec: use phys_addr_t in generic crash_free_reserved_phys_range()

Mike Rapoport (Microsoft) (2):
      MAINTAINERS: add kernel/Kconfig.kexec to KEXEC
      arch, kexec: declare kexec and crash capabilities in Kconfig.kexec

Mikhail Zaslonko (1):
      kdump: Give crashkernel CMA areas unique names

Srivatsa S. Bhat (Microsoft) (1):
      MAINTAINERS: Add missing files to KDUMP subsystem

Usama Arif (2):
      crash: keep crashkernel CMA pages reserved if activation fails
      mm/hugetlb: allow crashkernel to reuse hugetlb CMA memory

 Documentation/ABI/testing/sysfs-kernel-kexec-kdump |  3 ++
 Documentation/admin-guide/kdump/kdump.rst          | 22 ++++++--
 Documentation/admin-guide/kernel-parameters.txt    | 16 +++++-
 MAINTAINERS                                        |  7 +++
 arch/arm/Kconfig                                   | 12 ++---
 arch/arm64/Kconfig                                 | 36 ++++---------
 arch/arm64/mm/init.c                               |  2 +-
 arch/loongarch/Kconfig                             | 20 ++-----
 arch/m68k/Kconfig                                  |  4 +-
 arch/mips/Kconfig                                  | 12 ++---
 arch/parisc/Kconfig                                |  8 +--
 arch/powerpc/Kconfig                               | 30 +++--------
 arch/powerpc/include/asm/kexec.h                   |  2 -
 arch/powerpc/kexec/core.c                          | 12 ++---
 arch/powerpc/mm/mem.c                              |  6 +--
 arch/riscv/Kconfig                                 | 28 +++-------
 arch/riscv/mm/init.c                               |  2 +-
 arch/s390/Kconfig                                  | 28 +++-------
 arch/sh/Kconfig                                    | 16 ++----
 arch/x86/Kconfig                                   | 48 +++++------------
 arch/x86/kernel/setup.c                            |  2 +-
 include/linux/crash_reserve.h                      | 14 ++++-
 include/linux/hugetlb.h                            | 12 +++++
 include/linux/kexec.h                              |  6 +--
 kernel/Kconfig.kexec                               | 42 +++++++++++++++
 kernel/crash_reserve.c                             | 61 ++++++++++++++++------
 kernel/kexec_core.c                                |  6 +--
 kernel/kexec_file.c                                |  7 +++
 mm/hugetlb_cma.c                                   | 50 ++++++++++++++++++
 mm/mm_init.c                                       |  2 +
 30 files changed, 289 insertions(+), 227 deletions(-)
