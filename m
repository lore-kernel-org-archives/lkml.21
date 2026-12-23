Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798052169;
	b=lRBrSs84e+WmqkCk1FjYTN7cjbKen2AaEJTrBL+I3yw47C2FOIUNMRxlfz5J/NjN1RS5
	 WyiZr2w6Kj/zDwNy/7XvWQFcr3bo9hvGxGcp10bY3SvKKmstR70vmrgscZlDVV+9eMGQH
	 zRz6bSQt9/b42kcS/l3kLZonRMUSZQb9+spQcxs2GCQBei7YCM1+FytwrLbsK8imbohxY
	 mLsQ4lLNVKuXhdqttick6BziaXxeT9SE2NZpjD7IeIIQqYqMPHMdn0OxCfC3LjkMto3ET
	 9h8WPoKCgoaD8Df5QBTJAbpfDWxwzXOUtDGNlAmUgXBpdubLM0ZYPbC/8MsgjLq7VoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798052169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=ARcxaHJCgz78Q/asJ4CNryd/F+aNc79rgd3wR2Z8Jzs=;
	b=UVmKKMWzUOTXYlj2oZSyJ6KWCki/3FAMBnxMBuO+gP6O5ADf++R6vlU7w5j1ENC1u3TV
	 lyiTSJ+yGOAcJENdRUy1J1OYlYK5w25/dpTiPq/UUsQRkHXvM0zDvcR0Yr18nJCmqEeoc
	 BjICTIAtWFXVeLcKbGNyAg+yU9NNkHdPgPxjOHmMTORzTplsEK3939syWuZCzqyzGvE7z
	 H/i1JhvdgH4F/Nil9MwVx0NCBTBAVuja3Zp9GH+1PHZaa9T41gzMRTHxSkR/kjZNzWq1Z
	 RTjgqjIHSqA7qaF/ZiOc1Zz5zzBsoTS3L8GXbrhA9FLHumpwiTyCmRRum2098GAcAiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=RbheRDy1;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9066606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 18:56:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9066606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=RbheRDy1
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so8184645e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 10:56:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798052167; x=1798656967; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ARcxaHJCgz78Q/asJ4CNryd/F+aNc79rgd3wR2Z8Jzs=;
        b=RbheRDy1ND7y9wGTeqUDlGZWSOm/IH+NWjhG3Sk8mbZLQZsFUjzbyNGTThqwbCFPKP
         PzWTXrc75y7S9ClLXUI4VJnmZDEsHNGbfyG/Y8teocZV+Ah+/nko6/HoUqB/yMBe6wr3
         ynkSix+OWHzsm20gxZfiADENMhvNffCBnj7IjqcyoZB/tCsVPSyRj9DCmO+gbrTScd9q
         CGR6M57LTUE7RvIjzbd/Kpt9EBJzPEAauWCOYXYhzkDOU0dTp7a3u0SRjpHxAngYmgq5
         jmRygfCDplrFlha7XRH0rRSRAs5Cz8bcTMhgeSwfRJBQCyujWvDVnIucbmBFNOBXgXok
         KFsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798052167; x=1798656967;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ARcxaHJCgz78Q/asJ4CNryd/F+aNc79rgd3wR2Z8Jzs=;
        b=tonxtG8IYYQaBncSx0obfez6HfQ+7veQzNrqepWQ2M148gHB4+SeW6d9zlVZ6Czp6Y
         USadAdbmVqhWRiqDeZviNm9I7ulBsq21qRgje/7AqUMoL589qyaqNqozZ1K1gTCYF/r8
         l0U90ahmTxAnZb3ifAo80awW2d5KI6heWIpkcauvvv8MaudSxRoHbl2ogMeF/1aBJd5M
         wZOzMDtDhsFpvQgn9U3l5xT93F3RqZaLEZXR4iiIWsQ/zB3frenZ3QX3B2y7SrV520+B
         tRo3uoCNPnORZiC/FuQK+Eh/lqK3Gq1s5NKZimYf7Y25GAQGBILoCuznjHWDaouT/syJ
         7eTA==
X-Gm-Message-State: AB4q+uEzDuq1rQ0CUuUas/cl2zM+EopPZ6sjb0wQNFyCil70ixdOqOdc
	Vtpdk0czBqMJptrvkBOvXPze6exg+o0I24eoj3Dnwkbxw2yP99R0cmmxH35ywYL+5IQ=
X-Gm-Gg: AZFdTZfdL4GTrM9dyVtqzRF4+5NqhWAqEWwkV83m67FhwX0/nPj+GqJOfmk5YwssXsF
	dNxp+w2ZqMEv0k8GqdheEh6cC4fZYe0VdC8Rpav8XcSamIydO50AVWGpoiVPfXy16Qq7/+vcQdo
	0neMKuDKTsHqL7uTbtw5XU7cWfAsVyszLXy8MjjMnjMYAxiLbM43MiUjGUvTf2xWmsXrAWCgZmR
	AsDPTUjKKBhbybvdAyduuxu5P/yLOsbG0LQI/CHMV2M302djNM3It/QkjvxLEBRbZ92eBDEKmAF
	DGPMqsy9imPUC5GOpFPGgkOaUoiLthNDp5z1kgKjEA6gKZ+qYjXWplkC0aH1gKnOCJ+77qB9gAR
	Kyg03HeQvJ6rbkH68OJPiMBdLvkbU0OKuUeTL913o0ACbPGwf7aJGRdwA2Xy75SSoBdr7mO8Ag1
	Lb9HBDGCpwzsahXoCDlqKhtECtRigO+IGXW7LfiG/KH6JRtRYLxIs1gtY5vSdiCZTael1CmLmZJ
	zRHgYwuPjMhezY0nlQc3foIj4ry4TXAuD97FqaS5zp1Jy09dpyFLSNrdKCYRg8k83sPiMa5V7aq
	rKj9E4ojK4ySJtj0cauZMeYhKcBliE+pMpi4mgU2in+f3qIVleJ7
X-Received: by 2002:a05:600c:42d1:b0:4bd:b781:bde9 with SMTP id 5b1f17b1804b1-4bdccf5d10dmr102915835e9.13.1798052167050;
        Wed, 23 Dec 2026 10:56:07 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm32505499f8f.23.2026.12.23.10.56.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 10:56:06 -0800 (PST)
Date: Wed, 23 Dec 2026 19:56:04 +0100
From: Petr Mladek <pmladek@suse.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, live-patching@vger.kernel.org
Subject: [GIT PULL] livepatching for 7.5
Message-ID: <aywZRK0jHPZsvavu@pathway.suse.cz>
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

please pull the latest livepatching changes from

  git://git.kernel.org/pub/scm/linux/kernel/git/livepatching/livepatching.git tags/livepatching-for-7.5

================================================================

- Replace the wild non-replace mode with a scoped atomic replace one.
  It allows to install more non-conflicting livepatches in parallel
  and update them separately using the atomic replace.

  Two livepatches are conflicting when they either livepatch the same
  function, or change the same system state or use the same shadow
  variable ID. It is just the best effort and a co-ordination between
  the livepatch authors is important.

  The use of a single scope, aka an accumulative livepatch, is still
  the preferred and the most safe solution. Though, some users clearly
  want to use separate livepatches, for example, for tuning particular
  drivers or subsystems which are not affected by other livepatches.

  The feature removes the `replace` field in `struct klp_patch` and
  `stack_order` sysfs attribute. Instead, it adds `provides` and
  `obsoletes` fields into `struct klp_patch`, see
  Documentation/livepatch/cumulative-patches.rst for more details.

  The feature has been discussed and approved during the Livepatching
  MC at Linux Plumbers 2026, see the summary at
  https://lore.kernel.org/r/asdwx-BENZy6dajG@pathway.suse.cz

- Fix building and running of the livepatch selftests in more scenarios

- Update Miroslav's mail address

----------------------------------------------------------------

The "scoped atomic replace" feature is controversial and has been
heavily discussed. The motivation is:

  + There are companies which use this mode in practice.

  + It provides at least some safety over the original wild
    non-replace mode which allowed to install any livepatches
    in parallel and the behavior was unclear.

  + It prevents adding workarounds, like `stack_order` sysfs attribute,
    which were needed to manage the wild non-replace mode from the user
    space.

By other words, it seems to be a step in the right direction.
All maintainers accepted it in the end.

----------------------------------------------------------------

Miroslav Benes (1):
      livepatch: Use my kernel.org address

Petr Mladek (2):
      Merge branch 'for-7.5/scoped-atomic-replace' into for-linus
      Merge branch 'for-7.5/selftests-build' into for-linus

Sasha Levin (4):
      selftests/livepatch: skip the tests on kernels without livepatch
      selftests/livepatch: clean the test modules without a kernel build directory
      selftests/livepatch: build the test modules against the kernel in O=
      selftests/livepatch: run the tests with prebuilt test modules

Yafang Shao (10):
      selftests/livepatch: Clarify test module file names
      selftests/livepatch: Adapt atomic replace tests to provides/obsoletes
      livepatch: Make klp_find_func() non static
      livepatch: Call klp_init_patch_early() earlier
      livepatch: Implement provides and obsoletes for scoped atomic replace
      livepatch: Remove stack_order
      selftests/livepatch: Add provides/obsoletes test scenarios
      selftests/livepatch: Add state test for provides/obsoletes
      selftests/livepatch: Add function test for provides/obsoletes
      livepatch: clear internal flags at init

 .mailmap                                           |   1 +
 Documentation/ABI/removed/sysfs-kernel-livepatch   |  16 +
 Documentation/ABI/testing/sysfs-kernel-livepatch   |  26 +-
 Documentation/livepatch/cumulative-patches.rst     | 115 +++-
 Documentation/livepatch/livepatch.rst              |  27 +-
 Documentation/livepatch/system-state.rst           |  22 +-
 MAINTAINERS                                        |   3 +-
 include/linux/livepatch.h                          |   8 +-
 kernel/livepatch/Kconfig                           |  15 +
 kernel/livepatch/core.c                            | 128 ++--
 kernel/livepatch/core.h                            |   2 +
 kernel/livepatch/state.c                           |  72 ++-
 kernel/livepatch/transition.c                      |  15 +-
 scripts/livepatch/init.c                           |  18 +-
 scripts/livepatch/klp-build                        |  23 +-
 tools/testing/selftests/livepatch/Makefile         |  29 +-
 tools/testing/selftests/livepatch/functions.sh     |  55 +-
 .../testing/selftests/livepatch/test-callbacks.sh  |  43 +-
 tools/testing/selftests/livepatch/test-ftrace.sh   |   2 +-
 tools/testing/selftests/livepatch/test-kprobe.sh   |  15 +-
 .../testing/selftests/livepatch/test-livepatch.sh  | 108 ++--
 .../selftests/livepatch/test-provides-obsoletes.sh | 656 +++++++++++++++++++++
 tools/testing/selftests/livepatch/test-syscall.sh  |   2 +-
 tools/testing/selftests/livepatch/test-sysfs.sh    |   9 +-
 .../selftests/livepatch/test_modules/Makefile      |  38 +-
 .../test_modules/test_klp_callbacks_demo2.c        |  12 +
 .../{test_klp_kprobe.c => test_klp_cmdline_kp.c}   |  10 +-
 ...{test_klp_livepatch.c => test_klp_cmdline_lp.c} |  21 +-
 ..._klp_atomic_replace.c => test_klp_meminfo_lp.c} |  32 +-
 .../livepatch/test_modules/test_klp_meminfo_lp2.c  |   2 +
 .../livepatch/test_modules/test_klp_state.c        |  38 +-
 .../livepatch/test_modules/test_klp_state2.c       |  46 +-
 ...est_klp_syscall.c => test_klp_syscall_getpid.c} |   4 +-
 33 files changed, 1344 insertions(+), 269 deletions(-)
 create mode 100644 Documentation/ABI/removed/sysfs-kernel-livepatch
 create mode 100755 tools/testing/selftests/livepatch/test-provides-obsoletes.sh
 rename tools/testing/selftests/livepatch/test_modules/{test_klp_kprobe.c => test_klp_cmdline_kp.c} (78%)
 rename tools/testing/selftests/livepatch/test_modules/{test_klp_livepatch.c => test_klp_cmdline_lp.c} (66%)
 rename tools/testing/selftests/livepatch/test_modules/{test_klp_atomic_replace.c => test_klp_meminfo_lp.c} (57%)
 create mode 100644 tools/testing/selftests/livepatch/test_modules/test_klp_meminfo_lp2.c
 rename tools/testing/selftests/livepatch/test_modules/{test_klp_syscall.c => test_klp_syscall_getpid.c} (95%)
