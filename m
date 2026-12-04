Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392293;
	b=GFLXf+GUnG05ZcZ2g6dJ9wsx7DxTVrwSxGIKVZ1IcDw3ylD2yHYkj0Z3MZNdJQGsEY6A
	 rM1D+ChWBo1Jl1epPX/slap3GlZiJHExS1ibzWODRrPVUFommxvPrVQtg9mCR7XSrWdsP
	 USy9VO1nbpdKrZuq94R2HcG6APGck7a5RtIMP4cBothajkyHtEKIc7D5V1ry4YwD9mF22
	 tzVYKBJNpRDBMok+jw3sSOiJyJHOUu1deDg9KXraHaI9FeXHa1IQzsCxCnVfO9fQM8ieP
	 2/DZi8OYtaLoyUBtmH6PIgM/8sz/iByTzvUiw+EKC0MIuTEp7V/TScVmwY2PDc0RULA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+HwBI06iywIFJV5o5/dcRp1CIGvRGXMcr1T3Z6tUtTs=;
	b=1MZIHv0Cdo8DQYBuJRWfgyaOO+gWKlBKGbOob0zXyvHEFJD1w4GlRBAoW1L7H9t7WLNM
	 TTboC5OiyLAjKvGrtQR6wjV95pIUp4TrHrJ0UYuBDhSxYkuFuDylQ/ATOGjQ5tZf5hk5X
	 heXYPZFqeeR4ZW5V1ou3JT6NOT8N2/2IGhx/yVT6xH6XNfB2zUIiIWTwxFCtDueX6Ldvq
	 0KBWxxaYLNtyU+Jfl72tiPuuj6t9EsL41dW1Q6sH4jhimJgYYHoIaUFZNJ72t6GSHQclL
	 i5fpdyHBh9VTtl6KryT826yvdcGmI+3CtqgP+vedLd4+q5llIHgeuIMmZm2CUq7bhqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Whkvil6h;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FAF3606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 13:51:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FAF3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Whkvil6h
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3282db206d3so2011785eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 05:51:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796392292; x=1796997092; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+HwBI06iywIFJV5o5/dcRp1CIGvRGXMcr1T3Z6tUtTs=;
        b=Whkvil6h3a0RZ2ps5TiUklexhKRTfJmtrtU6BGbz4DujVg3LdgLSB3l/tRCTr0Vu1H
         soZ9v+DzgN4LQv9ZLrwCge/0pAUfP2BYiKidaoP0mdgEt2WyPrlMXRx6irofe3wKP+FG
         +ZEuHWnY0Rl2HJpM4Cu8/oofzag77E0ZiISKFlWFj0/Px93ae3r3c1EQQ1fjZbbFgP1N
         5gd4x1jTcDhUg0+zARinafCmDyyjGMNgHbzZwEKCfZitZFVh6Qhg6eZEL7DiRIDkm24i
         7IJAqv4aCbK536NTe/P8pP9gho7/x9OWZsE+5OvaKo5j0xlsVw/8wPQe/NxAWBB7flTQ
         E+pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796392292; x=1796997092;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+HwBI06iywIFJV5o5/dcRp1CIGvRGXMcr1T3Z6tUtTs=;
        b=WV9JOpPtsNderB9ffJr4FHPrF0WW5x+QNmlwwODuzwZ8szKD5DZhvhA85CNUkkxU5B
         0gqUbwfXUBebqiwdzn0OzF3zxwOgq8bGAq055NHEiGivb8nHS65XdQ+RfzFZNnEKaTws
         xs6VX4+wkC2bkef9NiTKsG+onCHhhnRNE1FFQTFsDYgRaZmGiV8/atmfiITtea59N7Ue
         rWgNed8yQqV7LXxyQ9s+wj/LVGQvHhrnQROrfPprhGOlO90U2vEQxfOKIxWCXdtyXGkq
         o2QNl4gzbv9koLxNXy4wbFv0N2jqbbyVTqUOzvv8PwWkJqm2+e1I3mNdJrt5tH9zwdrj
         Mj1w==
X-Forwarded-Encrypted: i=1; AL+hErGKoYQolW/9gGRRvjPnXRnYKjKeJ9aBtNME95J0/UEwPf6dSGAl45oKeV1MWChJYebEvPdBd+Bpczf80+M=@vger.kernel.org
X-Gm-Message-State: AB4q+uEi4+4HLq08jhWoIRhx0mq7HmTPvXAkfSA/EGucnXktWztbWDV6
	WG/Av2huM2Z5tOF3yebjy89fNC8X2d5ZebmmYbp2ue5TUuztPbnog8lJ
X-Gm-Gg: AZFdTZdFFZrcpI7NpXxr/okPBU0h+IN7ZVvdda209cfkODDA1HLsKr6Nr5jMt6TlBjM
	90AJ7Tcfmb2syyuInWgTUN979XzaGPRH/QTIxCSjbZ5hYbY12ZE6iE+joC16FCJT6a8F4qk1Jed
	Lu4cL+2tNwWHLyvJx/YWEP1upxaKKz0WghoagKqvBO5gseBj65drDlNCuaQaCj3xu1U5EbPT2y8
	kCj0x9daRIA4E0B3MSRuPLSkT0yJCRX7MbTW5zdYOQXNdyZLWEOAjUtfQCJyKeTPmDWED1WQdLj
	gsN59qr6ImxlqraMKi50nWhr8M+lSy2wIvo8OcyJ5O3dPBUPaulkPAl5QX9MXQ4JWmWLWL/bnRQ
	YxQBC3LA4v5YumYDSYxmpDypiv2zHNoaVywJjYPDrpP8ic1ahmJPT99wcfr7l5GBEjTr2DMJxFA
	vStTqQ26amYvRhOmXv/B1wBCfYA6ytKqJ+TMptt1Sf8wFBUUcss9JHgmdwQTIlpy2JOvlC2JE+s
	GydZ45/j9xKHiynakR7gVGF8FsDC+MflDO/C6nVpNoWMmhji2j1SnPwnKkQuuTnKD/9gxvGjnNW
	e+vn9mBJT4eYsuZOIIUOSGVJijZoS0cdEOi8gTE5Y2EBXT0ccP1Z2b0SIv0osTWbkppDQUjlQmP
	ktS77w2oJvRg=
X-Received: by 2002:a05:7301:d805:b0:386:e9bb:d9d3 with SMTP id 5a478bee46e88-3875216c2a3mr2037108eec.28.1796392291852;
        Fri, 04 Dec 2026 05:51:31 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm8972759eec.25.2026.12.04.05.51.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:51:31 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Waiman Long <longman@redhat.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	Matthew Ruffell <matthew.ruffell@canonical.com>,
	Caron Wills <caron.wills@pulsar.com>,
	cgroups@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH cgroup/for-7.4-fixes 0/2] cgroup/cpuset: Don't migrate the parent's memory on CLONE_INTO_CGROUP
Date: Fri,  4 Dec 2026 13:51:24 +0000
Message-ID: <20261204135126.598380-1-hang.zhengyang1010@gmail.com>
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

Since v7.3, a child created with CLONE_INTO_CGROUP in a cpuset with
other mems has its mm migrated at fork. This moves the parent's memory:
the pages the two share, and with CLONE_VM, as posix_spawn() uses, also
the policies of the parent's mappings. Patch 1 stops the migration at
fork and leaves a shared mm alone. Patch 2 adds tests.

Caron Wills's "cgroup/cpuset: Don't make a forking task wait for memory
migration" [1], posted by Matthew Ruffell, removes the wait for this
migration, and Tejun asked for it to be split. With patch 1 there is
nothing to wait for at fork, so only its change for cpuset_attach() is
still needed. That part applies on top of patch 1; the cpuset_fork()
part conflicts.

Tested on cgroup/for-7.4-fixes in a KVM guest with two NUMA nodes: the
new tests fail without patch 1, also with only [1] applied, and pass
with patch 1. test_core, test_cpuset_prs.sh and the other test_cpuset
tests pass.

I used Claude Code to find the issue, write the patches and run the
tests. I reviewed the patches.

[1] https://lore.kernel.org/all/20261103075940.110308-7-matthew.ruffell@canonical.com/

Hang Zhengyang (2):
  cgroup/cpuset: Don't migrate the parent's memory on CLONE_INTO_CGROUP
  selftests/cgroup: Test CLONE_INTO_CGROUP into a cpuset with other mems

 kernel/cgroup/cpuset.c                       |  23 ++-
 tools/testing/selftests/cgroup/test_cpuset.c | 201 +++++++++++++++++++
 2 files changed, 220 insertions(+), 4 deletions(-)


base-commit: f7d2a428108d90a4e3fdd2c4d7e4660e780855ff
-- 
2.53.0

