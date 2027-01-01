Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798795787;
	b=aOxak1pq/v9S5oNZw39Glsuth0FeSr5fOAH4R/P5uKbRndvT/JAYKtndZfNa/8sBdaW2
	 KDPfBg7C7zsyZ1/b+aAEUW9EmdKGYAh2ROzikyGEMJY9PcpHmzO1+9MRw/sLO6HYrLxcL
	 sK3fK4468bkZP7aEQAeaFDzL0iSAQc6ir4WcJYi1NDdiDt3QgiVj4XHKo9Gr+2plxjOkS
	 2B+DXsNP+/I+f4ke3ab7MtyKlXmoHQbwKjE281+ggxklyKjrwOjw1nF9hY4kiSTeEYDfn
	 c+bAeuMf4/YSzCiv8Hln9BbMFdd5eZL81XZ52nr8iJOXNZRs1IxZSTu3TLU8S6MKvTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798795787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MCaaHfyHx/MFeBMzp+O8ori/0SOXJRbEpuE/R9TISpE=;
	b=EitvhZOVhRkdv7muoy3rDedJt4pJ/W+l6403s+3oKTQBGq2h84Rov811ZIuXVwW+Xbzv
	 ChGiAa+bSs/PYVnxbx7I/4oX8njdo1oV+FdeYDasjITjP9cjpewlbopeZ7sonmyffQC2y
	 NNZF/PbeElL9EuQpPPJ1A8j5vPIDkdDvn2sbFLBgG793d0UD8EdCiQgvshjfRJqgQ2ugi
	 Au9AFAGOUPdhfDqO8d+8P85n2GVy08tU4XuX0Mufjy4/3invBWTpsYp7T3/DzxrkS9VQi
	 3abLKv9cZRRuzw1Vz9XwqMOaa+V2toG6z4XUPA7it1jgfQkfsT2Hy+eH0Nf/oZcHGbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sq3IyS0j;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DF7C606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 09:29:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DF7C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sq3IyS0j
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f715e64388so50753395ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 01:29:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798795786; x=1799400586; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MCaaHfyHx/MFeBMzp+O8ori/0SOXJRbEpuE/R9TISpE=;
        b=Sq3IyS0jDRpluk2VSsMklpxJXzl+Q0VFyl6f7fv9kq03YQdCQL0aadBvorEg2tC7xO
         NExbCQXXsYvLAVCT9R8WLsBY/KGCBwyr2zn+W+EEKtn9rLpxlQf6vUgVgIUFf55NupL3
         g3I3B2447LncazjocYkgeITkRW+9Wa9IN4NDHt4W8he9xXo5Ndo8tqZI1bHfNOYKiSjA
         nDOAmcYQ3oP6ZSAsuId+ROivqzIp6QBQK/tQZshaRB7FY05Iz4S20M57vnwKk/jSMN3E
         Nd6NEsndA65N/3YUQbsua/dvqcrM+XNl0ta82ebstjar8HVv4QpZCSFPkLeNpPdzuJAW
         ClCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798795786; x=1799400586;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MCaaHfyHx/MFeBMzp+O8ori/0SOXJRbEpuE/R9TISpE=;
        b=Khrn2XL5AcB8K9cNy2x/XT+mhaJDzb0xj3JGmFdXFrXoAMnBXcCaZAE2/58/QFUlCH
         fSLsG0jeq7XZnaF29BCFIwFNXp5Kr1dTd0+zp/ctgxhdAbbMazFkUC2uSCSs0LeiVOwR
         7ygx3WxceA9tnXL3yuFGNflzl15n31qfLAIX3ku+ms5enjmu4mUzHNGglhED5Rg1q2wW
         7Yj2IeOLSDcr0GKrKJ/UQ4CdWhFJ8Nly6FnRxWMEhFCYzxVaMj9q3xCXVbhad7nxAZL0
         kHSdkJWulpi25olRzlBLD0avrIKm8q2W9OTIn7IsZamNR9Dq8ztzMVMkfMXzDkkAW5ef
         HwKw==
X-Forwarded-Encrypted: i=1; AL+hErHw5Rp9qANcITk8X/Ozarn/m24t/JC1o4gLL9cbtNRJ5aXR0Mauxx5gZ0ogcjJed11EPz2EIbnEwXxPAmw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkhsInLSdxqmgT1DNjjmP2DAlXbmfZkEvw2fsmBgOBkMNfrMp/
	eNrtAQkkWtFOstXlMgKSwhOy7FcNd9PO/B7bZyjp5vp+FhrtoADeIEuC
X-Gm-Gg: AZFdTZdPOq4EcNr7Yqbuo3pK8RdO49XsKL44Be2kg0DcZvAsLA49AgYUPCo7bWCj6NR
	iRd2K2J3X0B/jYnmkF7G5ThsK3vt6TkZycR0mPS1/bhUe76k/6paNiLC2jOL82+6TyUl3VEgOLR
	tW2+FszUYjH+wYbT2akHkSJ1d6mYmPd+V6/D3EUEvUsSuoMFgSNJFMc5MjOlbUAjdTgmJUPoxGv
	cW318B36oRdjuNWjJpDah96qmoORB3jP264wcuFyQZYHVYgeDbfNcI8h0FPDKzsnQrWispeN6x0
	akZWr1ZGVPj/nS5JpMHDmGaFS6DIYO6ZVfPZj2MzhKJ/Pk3FnQhwlFvd0vbrCcA7XxNeMSqLMkm
	Idadc96Z4GI/s7stttWJ08H85bPHl+swnV3FQtszdVfHaN2jEBolV+oojsnlHbOCtUukl0t8pl9
	jEpJyXGE9KDP0Nfp3+gzcd56ulVuRb4Nri8xkerRHzS4SLgHanJSe/liknOLM74EsHNr4I6ZyHU
	zHoHsXHIKEQ8D3Qj3loj0TadWrvgtQBUunmDskwOuVH+KFeKDsr/TVQOSsPZcPqPH5oJdlxPw+E
	enNxjOzqZYEI9JXC5x3Aq4i5UsiANVe1l4eb9kcb1sLtZGefxIb6UOAAzz+u66w2MziEtdkr35J
	uJawBpecwtmq4MKq7qCITmCz6ub9zxaUh7s+WgW7DfA==
X-Received: by 2002:a17:902:f790:b0:2ef:e97a:917c with SMTP id d9443c01a7336-2f771d46ab9mr233375085ad.5.1798795786395;
        Fri, 01 Jan 2027 01:29:46 -0800 (PST)
Received: from localhost (60-248-16-127.hinet-ip.hinet.net. [60.248.16.127])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75509fb9bsm232793025ad.34.2027.01.01.01.29.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 01:29:44 -0800 (PST)
From: Chiachih Wu <wuchiachih@gmail.com>
To: Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] hfsplus: fix data loss when rename fails on a full volume
Date: Fri,  1 Jan 2027 17:29:38 +0800
Message-Id: <20270101092940.89283-1-wuchiachih@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

If rename() replaces an existing file on a full HFS+ volume, it can return
-ENOSPC with the target already deleted. This does not need a corrupted
volume. The deleted target can still be reached by its name, and its page
cache still points to the freed blocks.

Patch 1 drops the page cache when the inode is deleted. It is small and
fixes the worst effects on its own.
Patch 2 makes rename() fail before the target is touched. The cost is a
larger reservation in the catalog tree, see the changelog.

A patch from November 2024, "hfsplus: restore i_nlink and flags when
rename_cat fails", dealt with a warning in the same situation. It restored
the link count, but the catalog record and the data were still gone.

Tested on top of 2c73838e66db (hfs.git for-next), without and with the
series:
- rename over a file, an open file, a directory and a file with a second
  link on a full volume, followed by fsck.hfsplus (UML with KASAN and
  lockdep; x86_64 in QEMU with 2 CPUs, KASAN and lockdep for a part of
  them)
- 4 processes which replace files by rename, on a normal and on a nearly
  full volume
- xfstests, 298 generic tests (mostly the quick group) on UML: 133 pass,
  158 do not apply to hfsplus or this setup, 6 fail, and generic/615 did
  not finish. The results are the same without and with the series. The
  failures are generic/091, 128, 131, 263, 740 and 815.
Not tested on real hardware.

A reproducer is available for the maintainers on request.

The bug was found by fuzzing with Papora. Claude Opus 5.6, an AI assistant,
was used for the analysis, the patches, the tests and this text.

 fs/hfsplus/dir.c   | 72 +++++++++++++++++++++++++++++++++++++---------
 fs/hfsplus/inode.c |  4 +--
 2 files changed, 61 insertions(+), 15 deletions(-)

base-commit: 2c73838e66db9c6fd50f85cda6d1b1fc26b7ae83
