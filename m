Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796439877;
	b=IqmuoekQP/L0Jc8HE0X3VB+T/IjCXb4/vVYuBaN3uGGIoDT401auHkklQF/yx3Wv1sdt
	 pH29SiJsl4jarlY5HD/36XYaI4p0m/tQ3aG1fw6ye3EKPd/mCVWhL1qOuO40wcffsmhxo
	 WLz8e64caUJ96JqnpH0mkd3BQYOpuF+YcxK+ORi7V6DnrkTrxFIGbDI2ahs+X7aXZ0h04
	 DJgXRoRbzjJnFEdBJy0FqVT+T72OuMIEv26ZghSwrRYfxmgJUc0CU7WA19rqitowyBa2j
	 3/bEDRakVyFw+j52tF1f1P5HbP69IVEN0m2F8kqL4UvJZxX7I+7uBjx2znsQEDPj/iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796439877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sjNfUSUyst1BJXDI6RniyNV7CcoTzWbDQJRYj6Ar4EI=;
	b=FEjusV8TmV7qM1acbCQjp4RZ36z4AP7OqW+WdeitE8SKaQKwD9Btp2oWcLoewEdEleyK
	 u0oh2S9GzSbj1985+MmQUCHMpRRuMK2CEkZAzb3T5w5kjotA96096pxBMToGDxcdsdlPx
	 wyc6C2khlpjktja4caZJS4xxb6JsGnjGnC7YFZNbJmMHHFCyMlGbhrL2V0hvhyWZJGQAB
	 Kkzkfkxk9TWtcEYqB6JgqEGp2V6t422/emS0ApKiUz3ktkuJW9qyQCnaq2TaJS+dgoJZ6
	 4QOFeZ0mitFl0hjHjdAlrARh7knxkFG3Nm1FrASP2bUD8tXAPHf2HonxKqBQj2kZ6xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VyVECRq+;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE2B0606A333
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 03:04:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE2B0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VyVECRq+
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so2778070c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 19:04:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796439876; x=1797044676; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sjNfUSUyst1BJXDI6RniyNV7CcoTzWbDQJRYj6Ar4EI=;
        b=VyVECRq+bps0puu3kLdkwMoyQ5jRNDNJZUV5rX5EXGWBsOqirEQmoXmXpSE7sFmkln
         OIvbsa/O5JeACgNy2I6SpSfA6p092v34Q/gx3Y3W8Qdx5+YX1ab3YmH3Gz65KSTbWujy
         /743esRBrtcSuhyBRBBrPzqC2o1vJ3afbYkdkF8B46hjWXJauhKe31J/6EGcMDXE9WUM
         cjgSp28/gPwaB3LYQWa/10NUOEiqjF2sENheZBSzVO7dfsOmnNCizuiQNXdtmAaoGWAf
         39ZqeupMTVPN0zwzvNagMn52cNhB2uZ5VBef3Q9oqc8KFA96Kw9BB5MHsqQQV6O4g2j+
         XliQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796439876; x=1797044676;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sjNfUSUyst1BJXDI6RniyNV7CcoTzWbDQJRYj6Ar4EI=;
        b=goLJ2HWO1y6DK8yfmr5Np5z07zqo1VheDqQr27azjMzANx0Eiq6nBetEnDcktFnKEE
         9RDxQ/d7WvhqHG0Mqz8dZkoauy+CbLN2T09GlrzySyj6KGN/31XD5d97E+jxZRyQgmT1
         13KlmZMhhhGzlm67DZIHfg2gr/1AqWKKiH4i8LZ1ENlPq+GHfRkzYcYxll7oDr1rkoFJ
         6xCtUsj0ih04WdsGL1AuiKBej9ZeaPPgENiSy7geK04UDzauk4oXUuolnBmokX1/Auj4
         Yyx2syD9XrEpLUpcnWFSl/Mu3fmUomIy6EdYj+zVttKSO9PXN1pWeWky1Fe9KshkrhHR
         ttuw==
X-Forwarded-Encrypted: i=1; AL+hErGgdt4Vou1jHil5jFG9oj/YWKU4mXttL+RlEEWwl3+Er4ng6uS9aGmrUM6zWLhnZmrk/hOTrrPg4vRLRBg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/vFEJ/LnXTiENkwNWZxYKcYBnVKot4CtYz0NXWSpMG0EnFXX+j
	2+Xbu+vPjBG9NYnz3h60Inm7I7ia6K0a50N8K7Jj8cyDAWxdiIAqK5SI
X-Gm-Gg: AZFdTZfGtz9ryELk7UYl0SshJGOu26CCT7pCAQzgVjyrMGIeG0pgrCkTs9Y+rRnNkjr
	1x2VslvXjTwLJNUEbO8pY+znPeS6SfxJ8UocrQxM141A0CWFYqVZmoLX1ip4zmrvM0c6g6wcCUA
	MEwwk481zkHle7sTlw/3xUq9bRsm9BSRWcpsXGpmysF34C8iBFWQ7hompdexK9InVyqa01biYcN
	kYBGLaewWKYVlhduTwulWM4ABsXtfM/NpM0w/v4H8d8daPbkSz+boZU/KbOWYoqhAFJ2z13mKVL
	JS8RGfA62nffWJpbexaSIScFfUJYp6RrTvvbrxvuM87Ec/bbdaEKMPQUJ1xuLt9rXVwyNqXcuyv
	9WMJ5zKg82kT9StBRkT3L/02rEeSq9ftSKv/0Adj+GRy7yGvOwLGsEOgDHbBJoXHR3IgW0nm8os
	DD1IStjihNUKYDLnijJ4Ei+6y0zwknt+B8HKCE3dxXxKpc27ugu5HxAkIPFIFsDK0a4V7XYpwCH
	Sptnk4Igogw96EzI2rukTLsyjV7rgbsGd2NbiRA31NmCgo+xIWzhCMXMcWEE3WOakZx70b34i6x
	s4w0a9YNQgsYg+AN4jQVdN4quQ5yvhE6P9bz6WXDT3y75i7ZNDG0iF+t3b3NqJdang==
X-Received: by 2002:a05:7022:5f06:b0:1b5:49da:b969 with SMTP id a92af1059eb24-1b5d710f57dmr2767411c88.36.1796439875905;
        Fri, 04 Dec 2026 19:04:35 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644171bsm11495765c88.7.2026.12.04.19.04.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:04:34 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>
Cc: Cheng-Yang Chou <yphbchou0911@gmail.com>,
	Barret Rhoden <brho@google.com>,
	Josh Don <joshdon@google.com>,
	Hao Luo <haoluo@google.com>,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH sched_ext/for-7.4-fixes v2 0/2] sched_ext: Fix two races between fork and scx_post_fork()
Date: Sat,  5 Dec 2026 03:04:25 +0000
Message-ID: <20261205030427.933980-1-hang.zhengyang1010@gmail.com>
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

This version addresses Tejun's review of v1. There is no functional
change.

- The comments now explain why. The one in switching_to_scx() is
  rewritten, and the old comment in scx_post_fork() is folded into the
  new one there.
- switched_from_scx() reads the task state once.
- scx_rehome_task() tests the state the same way as patch 1.
- Rebased on for-7.4-fixes 82cd5232be43 and retested as for v1.

v1: https://lore.kernel.org/r/20261204012744.195571-1-hang.zhengyang1010@gmail.com

Hang Zhengyang (2):
  sched_ext: Don't enable or disable a task being forked on class
    changes
  sched_ext: Don't enable a task twice when it migrates during fork

 kernel/sched/ext/ext.c | 48 +++++++++++++++++++++++++++++-------------
 kernel/sched/ext/sub.c | 27 ++++++++++++++++++------
 2 files changed, 53 insertions(+), 22 deletions(-)


base-commit: 82cd5232be43ff25236c47d7c9126b3f0777359d
-- 
2.53.0

