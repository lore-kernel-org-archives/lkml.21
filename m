Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.79.88.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616146;
	b=TbgfFkLOebmbiedb4eCWPgS5SLaeivLBsmCtUpN8cgW9yTpOjdX/HMsc/4Yh3mQwTGa+
	 BD+k7RmNlnSPG+s6PyoP4YrrwcU1E69CkV05zIn07BKzmXRixjZjlk6h16QKF1OUXvXBw
	 aEwHYTvcR8RCK253lZ73SzzgZRBn8cErjSuwdDfkmC94y2G1baL6lzf+3DaiEMeCM7okY
	 H7u0WaKrlyAj6v/9zBODJi3JPqCJz0Nk50SnVZxtfLVyRSugN4SegbpFqPbU3GVZyBD/U
	 SdG/RN/V5RHd/mLffv977EguuFvQbXhyUqwPEsyHW7706EaHPKZkgHtcR0aplc/NvVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616146;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=96BcGzzDdcsDgsxag6oVyhwdJjIHqCTieaVSwZ9hyMM=;
	b=5RPBg1LCZLqgTkBa1HEl4cvAlBCMe9cwxDxHhftWkweF5FoskwqSXi1kQDIkF7yBsQYu
	 A8pX7AuJHEUfxmiG0VLM2bksv1+mazXysWXKcy/yxSfI0PxxzcICL4A/v3M+qIGgSgqCQ
	 6DD+8CtnSO3Z03THg9syKc/ZlLSSiEqgCJyjHvFobfPAwyJrzwtKhUbxGE8IR0KaAyl+t
	 N9uQab1D7f7s/9lPbtma+t7N1+9RUP7e/a3y8oyPWjfPsyfEOqVTgR8aceOposxLawbgs
	 H80Td+DabEFthjUTOc/sm3OyU8Sc/M4OHB05637H0LdqRxVYEyljpzlp9PD2g6saCeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lwn.net;
	spf=pass smtp.mailfrom=lwn.net;
	dkim=pass header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=QsbfmkEA;
	arc=none smtp.remote-ip=45.79.88.28
Received: from ms.lwn.net (ms.lwn.net [45.79.88.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 555DE606A32E;
	Fri, 18 Dec 2026 17:49:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 555DE606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lwn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lwn.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=QsbfmkEA
DKIM-Filter: OpenDKIM Filter v2.11.0 ms.lwn.net 8E811415CF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lwn.net; s=20201203;
	t=1797616144; bh=96BcGzzDdcsDgsxag6oVyhwdJjIHqCTieaVSwZ9hyMM=;
	h=From:To:Cc:Subject:Date:From;
	b=QsbfmkEA2OJqpUT7r/tWhvDAO0x1qE3iap6SVyE8olnfoai3rF5vsRN4UOJJjP13h
	 jfQjmntbQg+AWTySBp5i5r2MJJdumgClQET3uOOjCEGbXvqURMYs7lz05Ujm3pKfxU
	 XsdYsPCZFotMx79wBBLOLhjORjsLOiURc0xZDYiHU4CRsSNKmf+K5LlLoOUCyuxpPu
	 ARMafuuhKEaprtwJIbf3GoUVOFVAOf4B/SeD30PO9cbwidJS8QknqZAM/U637Bp6TY
	 qay+S67sENH4+EV29B2QD5JiicWkaAns7PG3F64Ic8duMoh2cxJ4lg/bu8ROSBWMX4
	 KzlX/EqaX/SDw==
Received: from localhost (unknown [67.162.132.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by ms.lwn.net (Postfix) with ESMTPSA id 8E811415CF;
	Fri, 18 Dec 2026 17:49:04 +0000 (UTC)
From: Jonathan Corbet <corbet@lwn.net>
To: Linus Torvalds <torvalds@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [GIT PULL] Documentation for 7.5
Date: Fri, 18 Dec 2026 10:49:03 -0700
Message-ID: <87y09mlbsg.fsf@trenco.lwn.net>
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
Content-Transfer-Encoding: quoted-printable

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/docs/linux.git tags/docs-7.5

for you to fetch changes up to d5bf204b0904bed8e4a9f746cc9cb114d8203629:

  Documentation: embargoed-hardware-issues.rst: Remove myself (2026-12-17 1=
2:27:53 -0700)

----------------------------------------------------------------
It was another reasonably busy cycle for documentation; the most
significant changes are:

- Quite a bit of translation work, especially for the Chinese and Brazilian
  Portuguese translations.  There also a new guide for would-be
  translation maintainers.

- Updated documentation on how security fixes reach users.

- Various development-process documentation tweaks, many of which are
  intended to direct automated tools toward doing the right thing.

- A handful of docs-build fixes to keep up with our dialect of C

And the usual array of typo fixes and minor updates.

There is a minor conflict with the mm-nonmm tree which deletes a file
updated here.
----------------------------------------------------------------
Akiyoshi Kurita (3):
      docs/ja_JP: translate submitting-patches.rst (patch format)
      docs: submitting-patches: fix literal block markup
      docs/ja_JP: translate submitting-patches.rst (patch body)

Antonio Borneo (1):
      Documentation: .gitignore: exclude .renames.txt

Atanas Kunchev (1):
      binfmt_misc: fix typo in "auxiliary vector"

Baran Tuna (1):
      docs: digsig: fix siglen parameter name in digsig_verify()

Carlos Bilbao (Lambda) (1):
      MAINTAINERS: remove bouncing reviewer for Spanish documentation

Chen-Yu Yeh (15):
      docs/zh_TW: process: remove maintainer contact information
      docs/zh_TW: admin-guide: remove maintainer contact information
      docs/zh_TW: arch: remove maintainer contact information
      docs/zh_TW: dev-tools: remove maintainer contact information
      docs/zh_TW: filesystems: remove maintainer contact information
      docs/zh_TW: cpu-freq: remove maintainer contact information
      docs/zh_TW: remove the last maintainer contact references
      docs/zh_TW: remove the unreachable plain-text translations
      docs/zh_TW: move security-bugs to process/
      docs/zh_TW: move magic-number to staging/
      docs/zh_TW: move gdb-kernel-debugging to process/debugging/
      docs/zh_TW: add missing :Original: fields
      docs/zh_TW: add a notice for translations not kept in sync
      docs/zh_TW: mark translations outside the maintained set
      docs/zh_TW: link filesystems/ and cpu-freq/ from the index

Daniel Pereira (16):
      docs/translations/pt_BR: process: fix 1.Intro.rst and add labels
      docs/translations/pt_BR: process: coding-assistants.rst: add bug proc=
edure
      docs/translations/pt_BR: process: security-bugs.rst: sync with English
      docs/translations/pt_BR: process: maintainer-netdev.rst: sync with En=
glish
      docs/translations/pt_BR: process: maintainer-soc.rst: sync with Engli=
sh
      docs/translations/pt_BR: process: changes.rst: sync with English
      docs/translations/pt_BR: process: license-rules.rst: fix lists and ta=
ble
      docs/translations/pt_BR: process: 2.Process.rst: fix translation erro=
rs
      docs/translations/pt_BR: process: fix cross-references and list markup
      docs/translations/pt_BR: process: restore links, emphasis and headings
      docs/translations/pt_BR: process: fix kernel-docs and enforcement sta=
tement
      docs: doc-guide: add a guide for translators
      docs: pt_BR: translate doc-guide/translations.rst
      docs: translations: pt_BR: fix wording in index, disclaimer and howto
      docs: translations: pt_BR: use plain filenames in process index
      docs: translations: pt_BR: use "branch" instead of "ramo"

Dongliang Mu (7):
      docs: improve translation update checks across locales
      docs: Recognize Deepin for dependency hints
      docs: Correct comments in Sphinx dependency checker
      docs/zh_CN: translate coding-assistants.rst
      docs/zh_CN: translate generated-content.rst
      docs/zh_CN: translate threat-model.rst
      docs/zh_CN: link AI guide to translated documents

Gabriel Ribeiro (4):
      docs: translations: pt_BR: translate programming-language.rst
      docs: translations: pt_BR: add init troubleshooting guide
      docs: translations: pt_BR: add maintainer PGP guide
      docs: translations: pt_BR: add researcher guidelines

Igor Giamoniano (2):
      docs: pt_BR: process: translate driver development debugging guide
      docs: pt_BR: process: debugging: point references to translated drive=
r guide

Jani Nikula (1):
      docs: conf.py: use master_doc instead of hardcoding index

Jiandong Qiu (2):
      docs/zh_CN: add process/changes.rst translation
      docs/zh_CN: update sphinx.rst translation

Jonathan Corbet (2):
      Merge tag 'Chinese-docs-7.5' of gitolite.kernel.org:pub/scm/linux/ker=
nel/git/alexs/linux into tmp
      Revert "docs: changes.rst: set the pahole minimum back to 1.22"

Karl Mehltretter (1):
      docs/zh_CN: PCI: Update the pci_device_id header reference

Kees Cook (3):
      CREDITS: Regularize email address for Kees Cook
      docs: cve: Describe how security fixes reach users
      Documentation: embargoed-hardware-issues.rst: Remove myself

Krzysztof Kozlowski (1):
      docs: submitting-patches: Clarify partial review tags

Leon Romanovsky (1):
      docs: submitting-patches: Remove the trimmed backtrace example

Manuel Ebner (5):
      Documentation: Add category of subsystem-apis
      docs: UML: user_mode_linux_howto_v2: Fix bracket
      docs: doc-guide: add command to output
      kernel-docs: Update book info
      docs: doc-guide: improve language

Mark Severson (1):
      docs: changes.rst: set the pahole minimum back to 1.22

Mauro Codella (2):
      docs: sysfs: Align example callback names with __ATTR_RW
      docs: checkpatch: Fix DEVICE_ATTR_WO macro name

Omokefe Emmanuel Onanaroghene (1):
      docs: kdoc: fix struct_group_tagged() parsing regression

Prateekshit Jaiswal (3):
      docs: xforms_lists: handle __cacheline_group_{begin,end}_aligned()
      docs: kdoc: emit warnings for symbols selected with -function/-export
      docs: kdoc: don't print warnings of stored entries twice

Randy Dunlap (18):
      docs: kernel-parameters: alphabetize NVME entry
      docs: ioctl-decoding: use a list for bit meanings
      docs: power: supply: fix inline strings
      f2fs: fix various ABI documentation issues
      Docs: mmap_prepare: don't italicize structs
      docs: kernel-parameters: correct a typo
      docs: ioctl-number: update MM entries
      docs: ioctl-number: update sound entries
      docs: ioctl-number: update block entries
      docs: ioctl-number: update networking entries
      docs: ioctl-number: update video/fbdev entries
      docs: ioctl-number: update SCSI entries
      docs: ioctl-number: update MTD entries
      docs: ioctl-number: update USB entries
      docs: ioctl-number: update virtualization entries
      docs: ioctl-number: update FS entries
      docs: ioctl-number: update platform entries
      docs: ioctl-number: update DRM entries

Sasha Levin (2):
      docs: stable-kernel-rules: drop rules the stable trees do not apply
      docs: submitting-patches: say which commit a Fixes tag names

Sean Lyon (1):
      docs: conf.py: register sphinx_rtd_theme as an extension

Sebastian Andrzej Siewior (1):
      Documentation/printk-formats: Remove notes about %pK

Simon Sudarushkin (1):
      docs: kdoc_output: don't add a man page tail for filtered-out symbols

TAKANO Mitsuhiro (2):
      docs: ABI: hid-lenovo-go: Point one entry at the top-level attribute
      docs: python: abi_parser: Detect a symbol repeated on one file

Uwe Kleine-K=C3=B6nig (The Capable Hub) (1):
      Documentation: Update after split of <linux/mod_devicetable.h>

Wei Lixiang (1):
      Documentation: fuse: fix spelling of 'successfully'

Weijie Yuan (9):
      docs/zh_TW: drop unused enforcement statement label
      docs/zh_CN: update maintainer-pgp-guide translation
      docs/zh_CN: clarify free Nitrokey requirements
      docs/zh_CN: update maintainer-pgp-guide kernel.org link
      docs/zh_CN: add kernel.org trust repository reference
      docs/zh_CN: remove empty proofreader field from maintainer PGP guide
      docs/zh_CN: sync maintainer/configure-git with upstream
      docs/zh_CN: improve maintainer/pull-requests translation
      docs: submitting-patches: use git switch to create branches

Zenghui Yu (1):
      docs: submitting-patches: use :ref: links and remove unused anchor

Zongqi Liu (1):
      Documentation: fix typo in sysfs-bus-intel_th-devices-gth

 CREDITS                                            |   3 +-
 Documentation/.gitignore                           |   1 +
 .../ABI/testing/sysfs-bus-intel_th-devices-gth     |   2 +-
 .../ABI/testing/sysfs-driver-hid-lenovo-go         |   2 +-
 Documentation/ABI/testing/sysfs-fs-f2fs            | 114 +--
 Documentation/PCI/pci.rst                          |   2 +-
 Documentation/admin-guide/binfmt-misc.rst          |   2 +-
 Documentation/admin-guide/kernel-parameters.txt    |   4 +-
 Documentation/conf.py                              |  10 +-
 Documentation/core-api/printk-formats.rst          |  20 -
 Documentation/dev-tools/checkpatch.rst             |   2 +-
 Documentation/doc-guide/checktransupdate.rst       |  42 +-
 Documentation/doc-guide/contributing.rst           |   9 +-
 Documentation/doc-guide/index.rst                  |   1 +
 Documentation/doc-guide/translations.rst           | 652 +++++++++++++++
 Documentation/driver-api/basics.rst                |  31 +-
 Documentation/driver-api/mei/mei-client-bus.rst    |  12 +-
 Documentation/filesystems/fuse/fuse-caches.rst     |   4 +-
 Documentation/filesystems/mmap_prepare.rst         |   8 +-
 Documentation/filesystems/sysfs.rst                |   6 +-
 Documentation/pcmcia/driver.rst                    |   2 +-
 Documentation/power/power_supply_class.rst         |   8 +-
 Documentation/process/cve.rst                      |  30 +
 .../process/embargoed-hardware-issues.rst          |   2 +-
 Documentation/process/kernel-docs.rst              |   6 +-
 Documentation/process/stable-kernel-rules.rst      |   6 +-
 Documentation/process/submitting-patches.rst       |  45 +-
 Documentation/security/digsig.rst                  |   2 +-
 Documentation/staging/rpmsg.rst                    |   2 +-
 Documentation/subsystem-apis.rst                   |  21 +-
 Documentation/translations/index.rst               |   3 +
 .../ja_JP/process/submitting-patches.rst           | 220 ++++-
 .../translations/pt_BR/admin-guide/index.rst       |   6 +-
 .../translations/pt_BR/admin-guide/init.rst        |  58 ++
 .../translations/pt_BR/disclaimer-pt_BR.rst        |   2 +-
 .../translations/pt_BR/doc-guide/index.rst         |  19 +
 .../translations/pt_BR/doc-guide/translations.rst  | 666 +++++++++++++++
 Documentation/translations/pt_BR/index.rst         |  19 +-
 .../translations/pt_BR/process/1.Intro.rst         | 382 ++++-----
 .../translations/pt_BR/process/2.Process.rst       |  48 +-
 .../translations/pt_BR/process/3.Early-stage.rst   |   2 +
 .../translations/pt_BR/process/4.Coding.rst        |   8 +-
 .../translations/pt_BR/process/5.Posting.rst       |  24 +-
 .../translations/pt_BR/process/6.Followthrough.rst |   2 +
 .../pt_BR/process/7.AdvancedTopics.rst             |   4 +
 .../translations/pt_BR/process/8.Conclusion.rst    |   9 +-
 .../translations/pt_BR/process/backporting.rst     |   6 +-
 .../translations/pt_BR/process/changes.rst         |  61 +-
 .../pt_BR/process/coding-assistants.rst            |  45 +-
 .../translations/pt_BR/process/coding-style.rst    |  14 +-
 Documentation/translations/pt_BR/process/cve.rst   |   2 +-
 .../driver_development_debugging_guide.rst         | 250 ++++++
 .../translations/pt_BR/process/debugging/index.rst |   4 +-
 .../debugging/userspace_debugging_guide.rst        |   4 +-
 .../translations/pt_BR/process/email-clients.rst   |  12 +-
 .../pt_BR/process/embargoed-hardware-issues.rst    |  10 +-
 Documentation/translations/pt_BR/process/howto.rst |  18 +-
 Documentation/translations/pt_BR/process/index.rst |  73 +-
 .../translations/pt_BR/process/kernel-docs.rst     |  16 +-
 .../pt_BR/process/kernel-enforcement-statement.rst |   1 +
 .../translations/pt_BR/process/license-rules.rst   |  18 +-
 .../pt_BR/process/maintainer-kvm-x86.rst           |   2 +-
 .../pt_BR/process/maintainer-netdev.rst            |  76 +-
 .../pt_BR/process/maintainer-pgp-guide.rst         | 898 +++++++++++++++++=
++++
 .../translations/pt_BR/process/maintainer-soc.rst  |  20 +-
 .../pt_BR/process/management-style.rst             |   6 +-
 .../pt_BR/process/programming-language.rst         |  64 ++
 .../pt_BR/process/researcher-guidelines.rst        | 176 ++++
 .../translations/pt_BR/process/security-bugs.rst   |  53 +-
 .../pt_BR/process/stable-api-nonsense.rst          |   2 +
 .../pt_BR/process/submit-checklist.rst             |   4 +-
 .../sp_SP/process/embargoed-hardware-issues.rst    |   2 +-
 Documentation/translations/zh_CN/PCI/pci.rst       |   2 +-
 .../translations/zh_CN/core-api/printk-formats.rst |  15 -
 .../zh_CN/doc-guide/checktransupdate.rst           |  38 +-
 .../translations/zh_CN/doc-guide/sphinx.rst        | 167 +++-
 .../zh_CN/maintainer/configure-git.rst             |  48 +-
 .../zh_CN/maintainer/pull-requests.rst             | 127 +--
 .../translations/zh_CN/process/changes.rst         | 528 ++++++++++++
 .../zh_CN/process/coding-assistants.rst            |  74 ++
 .../zh_CN/process/embargoed-hardware-issues.rst    |   2 +-
 .../zh_CN/process/generated-content.rst            |  97 +++
 Documentation/translations/zh_CN/process/index.rst |   2 +-
 .../zh_CN/process/maintainer-pgp-guide.rst         | 154 ++--
 .../translations/zh_CN/process/threat-model.rst    | 168 ++++
 Documentation/translations/zh_TW/IRQ.txt           |  41 -
 .../translations/zh_TW/admin-guide/README.rst      |   6 +-
 .../translations/zh_TW/admin-guide/bootconfig.rst  |   3 +-
 .../translations/zh_TW/admin-guide/bug-bisect.rst  |   6 +-
 .../translations/zh_TW/admin-guide/bug-hunting.rst |   6 +-
 .../zh_TW/admin-guide/clearing-warn-once.rst       |   3 +-
 .../translations/zh_TW/admin-guide/cpu-load.rst    |   3 +-
 .../translations/zh_TW/admin-guide/cputopology.rst |   5 +-
 .../translations/zh_TW/admin-guide/index.rst       |   4 +-
 .../translations/zh_TW/admin-guide/init.rst        |   6 +-
 .../zh_TW/admin-guide/lockup-watchdogs.rst         |   2 +-
 .../zh_TW/admin-guide/mm/damon/index.rst           |   7 +-
 .../zh_TW/admin-guide/mm/damon/lru_sort.rst        |   7 +-
 .../zh_TW/admin-guide/mm/damon/reclaim.rst         |   7 +-
 .../zh_TW/admin-guide/mm/damon/start.rst           |   7 +-
 .../zh_TW/admin-guide/mm/damon/usage.rst           |   7 +-
 .../translations/zh_TW/admin-guide/mm/index.rst    |   6 +-
 .../translations/zh_TW/admin-guide/mm/ksm.rst      |   6 +-
 .../zh_TW/admin-guide/reporting-issues.rst         |   7 +-
 .../zh_TW/admin-guide/reporting-regressions.rst    |   6 +-
 .../translations/zh_TW/admin-guide/sysrq.rst       |   9 +-
 .../zh_TW/admin-guide/tainted-kernels.rst          |   6 +-
 .../translations/zh_TW/admin-guide/unicode.rst     |   6 +-
 Documentation/translations/zh_TW/arch/arm/Booting  | 176 ----
 .../zh_TW/arch/arm/kernel_user_helpers.txt         | 285 -------
 .../translations/zh_TW/arch/arm64/amu.rst          |   4 +-
 .../translations/zh_TW/arch/arm64/booting.txt      | 251 ------
 .../translations/zh_TW/arch/arm64/elf_hwcaps.rst   |   4 +-
 .../translations/zh_TW/arch/arm64/hugetlbpage.rst  |   4 +-
 .../translations/zh_TW/arch/arm64/index.rst        |   3 +-
 .../zh_TW/arch/arm64/legacy_instructions.txt       |  77 --
 .../translations/zh_TW/arch/arm64/memory.txt       | 119 ---
 .../translations/zh_TW/arch/arm64/perf.rst         |   4 +-
 .../zh_TW/arch/arm64/silicon-errata.txt            |  79 --
 .../zh_TW/arch/arm64/tagged-pointers.txt           |  57 --
 Documentation/translations/zh_TW/arch/index.rst    |   4 +
 .../translations/zh_TW/arch/loongarch/booting.rst  |   5 +-
 .../translations/zh_TW/arch/loongarch/features.rst |   2 +-
 .../translations/zh_TW/arch/loongarch/index.rst    |   2 +-
 .../zh_TW/arch/loongarch/introduction.rst          |   2 +-
 .../zh_TW/arch/loongarch/irq-chip-model.rst        |   2 +-
 .../translations/zh_TW/arch/mips/booting.rst       |   5 +-
 .../translations/zh_TW/arch/mips/features.rst      |   5 +-
 .../translations/zh_TW/arch/mips/index.rst         |   5 +-
 .../translations/zh_TW/arch/mips/ingenic-tcu.rst   |   5 +-
 .../translations/zh_TW/arch/openrisc/index.rst     |   5 +-
 .../zh_TW/arch/openrisc/openrisc_port.rst          |   5 +-
 .../translations/zh_TW/arch/openrisc/todo.rst      |   5 +-
 .../translations/zh_TW/arch/parisc/debugging.rst   |   5 +-
 .../translations/zh_TW/arch/parisc/index.rst       |   5 +-
 .../translations/zh_TW/arch/parisc/registers.rst   |   5 +-
 Documentation/translations/zh_TW/cpu-freq/core.rst |   9 +-
 .../translations/zh_TW/cpu-freq/cpu-drivers.rst    |   9 +-
 .../translations/zh_TW/cpu-freq/cpufreq-stats.rst  |   9 +-
 .../translations/zh_TW/cpu-freq/index.rst          |   5 +-
 .../translations/zh_TW/dev-tools/gcov.rst          |   2 +-
 .../translations/zh_TW/dev-tools/index.rst         |   3 +-
 .../translations/zh_TW/dev-tools/kasan.rst         |   2 +-
 .../translations/zh_TW/dev-tools/sparse.rst        |  11 +-
 .../zh_TW/dev-tools/testing-overview.rst           |   2 +-
 .../translations/zh_TW/disclaimer-zh_TW.rst        |  12 +-
 .../translations/zh_TW/filesystems/debugfs.rst     |  11 +-
 .../translations/zh_TW/filesystems/index.rst       |   3 +-
 .../translations/zh_TW/filesystems/sysfs.txt       |  10 -
 .../translations/zh_TW/filesystems/tmpfs.rst       |   1 +
 .../translations/zh_TW/filesystems/virtiofs.rst    |   9 +-
 Documentation/translations/zh_TW/index.rst         |  13 +-
 Documentation/translations/zh_TW/io_ordering.txt   |  68 --
 .../translations/zh_TW/process/1.Intro.rst         |  10 -
 .../translations/zh_TW/process/2.Process.rst       |  10 -
 .../translations/zh_TW/process/3.Early-stage.rst   |   9 -
 .../translations/zh_TW/process/4.Coding.rst        |   9 -
 .../translations/zh_TW/process/5.Posting.rst       |  10 -
 .../translations/zh_TW/process/6.Followthrough.rst |   9 -
 .../zh_TW/process/7.AdvancedTopics.rst             |  10 -
 .../translations/zh_TW/process/8.Conclusion.rst    |   9 -
 .../process/code-of-conduct-interpretation.rst     |   3 -
 .../translations/zh_TW/process/code-of-conduct.rst |   2 -
 .../translations/zh_TW/process/coding-style.rst    |  14 -
 .../debugging}/gdb-kernel-debugging.rst            |   4 +-
 .../translations/zh_TW/process/debugging/index.rst |  70 ++
 .../zh_TW/process/development-process.rst          |   2 -
 .../translations/zh_TW/process/email-clients.rst   |  12 -
 .../zh_TW/process/embargoed-hardware-issues.rst    |   5 +-
 Documentation/translations/zh_TW/process/howto.rst |  18 -
 Documentation/translations/zh_TW/process/index.rst |  12 +-
 .../zh_TW/process/kernel-driver-statement.rst      |   2 -
 .../zh_TW/process/kernel-enforcement-statement.rst |   4 -
 .../translations/zh_TW/process/license-rules.rst   |   3 -
 .../zh_TW/process/management-style.rst             |   2 -
 .../zh_TW/process/programming-language.rst         |   3 -
 .../{admin-guide =3D> process}/security-bugs.rst     |   6 +-
 .../zh_TW/process/stable-api-nonsense.rst          |  10 -
 .../zh_TW/process/stable-kernel-rules.rst          |  12 -
 .../zh_TW/process/submit-checklist.rst             |   4 -
 .../zh_TW/process/submitting-patches.rst           |  12 -
 .../zh_TW/process/volatile-considered-harmful.rst  |  12 -
 Documentation/translations/zh_TW/staging/index.rst |  24 +
 .../zh_TW/{process =3D> staging}/magic-number.rst    |   9 +-
 .../translations/zh_TW/subsystem-apis.rst          |  99 +++
 .../translations/zh_TW/unmaintained-zh_TW.rst      |   6 +
 .../userspace-api/ioctl/ioctl-decoding.rst         |   8 +-
 Documentation/userspace-api/ioctl/ioctl-number.rst |  97 ++-
 .../virt/uml/user_mode_linux_howto_v2.rst          |   2 +-
 MAINTAINERS                                        |   1 -
 fs/pstore/blk.c                                    |   2 +-
 fs/pstore/zone.c                                   |   2 +-
 lib/test_firmware.c                                |   2 +-
 lib/test_module.c                                  |   2 +-
 tools/docs/checktransupdate.py                     |  83 +-
 tools/docs/sphinx-pre-install                      |  53 +-
 tools/lib/python/abi/abi_parser.py                 |  48 +-
 tools/lib/python/kdoc/kdoc_output.py               |   6 +-
 tools/lib/python/kdoc/kdoc_parser.py               |   8 +-
 tools/lib/python/kdoc/xforms_lists.py              |   4 +-
 tools/unittests/kdoc-test.yaml                     |  72 ++
 tools/unittests/test_cmatch.py                     |   2 +-
 tools/unittests/test_kdoc_parser.py                | 215 +++++
 203 files changed, 5752 insertions(+), 2538 deletions(-)
 create mode 100644 Documentation/doc-guide/translations.rst
 create mode 100644 Documentation/translations/pt_BR/admin-guide/init.rst
 create mode 100644 Documentation/translations/pt_BR/doc-guide/index.rst
 create mode 100644 Documentation/translations/pt_BR/doc-guide/translations=
.rst
 create mode 100644 Documentation/translations/pt_BR/process/debugging/driv=
er_development_debugging_guide.rst
 create mode 100644 Documentation/translations/pt_BR/process/maintainer-pgp=
-guide.rst
 create mode 100644 Documentation/translations/pt_BR/process/programming-la=
nguage.rst
 create mode 100644 Documentation/translations/pt_BR/process/researcher-gui=
delines.rst
 create mode 100644 Documentation/translations/zh_CN/process/changes.rst
 create mode 100644 Documentation/translations/zh_CN/process/coding-assista=
nts.rst
 create mode 100644 Documentation/translations/zh_CN/process/generated-cont=
ent.rst
 create mode 100644 Documentation/translations/zh_CN/process/threat-model.r=
st
 delete mode 100644 Documentation/translations/zh_TW/IRQ.txt
 delete mode 100644 Documentation/translations/zh_TW/arch/arm/Booting
 delete mode 100644 Documentation/translations/zh_TW/arch/arm/kernel_user_h=
elpers.txt
 delete mode 100644 Documentation/translations/zh_TW/arch/arm64/booting.txt
 delete mode 100644 Documentation/translations/zh_TW/arch/arm64/legacy_inst=
ructions.txt
 delete mode 100644 Documentation/translations/zh_TW/arch/arm64/memory.txt
 delete mode 100644 Documentation/translations/zh_TW/arch/arm64/silicon-err=
ata.txt
 delete mode 100644 Documentation/translations/zh_TW/arch/arm64/tagged-poin=
ters.txt
 delete mode 100644 Documentation/translations/zh_TW/io_ordering.txt
 rename Documentation/translations/zh_TW/{dev-tools =3D> process/debugging}=
/gdb-kernel-debugging.rst (98%)
 create mode 100644 Documentation/translations/zh_TW/process/debugging/inde=
x.rst
 rename Documentation/translations/zh_TW/{admin-guide =3D> process}/securit=
y-bugs.rst (97%)
 create mode 100644 Documentation/translations/zh_TW/staging/index.rst
 rename Documentation/translations/zh_TW/{process =3D> staging}/magic-numbe=
r.rst (85%)
 create mode 100644 Documentation/translations/zh_TW/subsystem-apis.rst
 create mode 100644 Documentation/translations/zh_TW/unmaintained-zh_TW.rst
