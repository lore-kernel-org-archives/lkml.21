Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693408;
	b=maplvFtG/6jgyWTelT/Dgz08mUgzs/vTe9l6ehNgv+xtoryQmHeVicDE5Qp63rKDqxu5
	 ZRiJhmnViL6IZ6JFt+95aaLCdlkEGcN9c061J4cdCOTXcwcuFEmN9eaiYoiZBxuzAwh9V
	 UpvFhH5xHhN+wa98TV/Tr22XXP2H7kG2fpbHN0r64VWbbNQCeVr77PFvFrBcxU5PoiBFK
	 NO6meKYn64L/MR88tnhWOHUvsQt74i5TvBHQnqQnHQppl+z0Ludi2RpEa5Rg7GYpPrtqp
	 AO69JriEQy2vSfKnTiwBVVMfIT4xwcCONowo/UWHUZwrxvEtB5dbsUl4XtqPhJrMEFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Al3hu9jqBre+1th/ipiAgz6MFBrtyPNl4WaxUU8fGm0=;
	b=sKjF38wfEnWo9ez+TA10nGX1rzB1fvsJpCBxCrR4Ae3uM61zZNRLtLbgmGNuuh2oBEQH
	 FN5UxbcW78lDb5yAcPexDAKGx/T2cQaXdMy4mmQsZ7266SX5p/sb4HwjySWhPZffk0tS9
	 +AKZ0XCvlKCms1/EVL584lfUc23I9j0iXU2DM5Er2LiGrsoJ9CwLp1OIv4XBB1RJMBKj7
	 IABJFzU7EocGse7rurGLKicor79bJ22WygaeZV2ucgb4oLTVcuUQtSDTcJXbQ07tD8tl3
	 /nJyFB5uU7HG6QGgLXzzZM09vmN3n9iU+rs1ncVA6paY/QVtzzsthmPuMFynnFftjjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l1epedD+;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EC02606A684
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 05:03:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EC02606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l1epedD+
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3bbdb234b1fso3325841a91.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 21:03:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798693408; x=1799298208; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Al3hu9jqBre+1th/ipiAgz6MFBrtyPNl4WaxUU8fGm0=;
        b=l1epedD+rpiJ6S3sKOwB5BwBbpnGvJ2pE5P9ZCmqtlHqT3bjxywbkjhDVLNEjyHSqt
         gqYC3M97adXd95jJHlwIrm8elMW9il/v15PfawUoKwxDjGdMPnYbOuDP5+TcFSE4dHhK
         /jGbfkbrZfZJttruWs7J0jinfUykRLmlAlkgyERFY86IYXLcxQXJU6RnF058wuIMS+g+
         OUacp9M6u1qu8DkSADwDNnT5T2xRs4QfBMNsn9P3S+JG0S9t1PQaQB/CEbBBlma2C/j6
         bbSXInKF/7Njtf9UKw5ht5nVwQ/n0q9rBvb+GsEcpTGyguVM1POySywGn/xSfhZ3AZ1c
         OSag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798693408; x=1799298208;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Al3hu9jqBre+1th/ipiAgz6MFBrtyPNl4WaxUU8fGm0=;
        b=xzrP0GKVOaURqVveIAmsN7eFQn1Eko+CMX9gBQOY5y6o7L1vwFBUSTouFk3vKYh+J5
         sFA5Fth56ivWYZkyes8u9NsU56D9Cq62MbE2uzamPm1G5QdSuxqgCagtgE6xKcp8WGUc
         I0zC3TDe47aO3QsSl43UZbnNFY0o4PUGcVr/Z47VXtiNNtqzGGDkQ4GNZ4MelpK1u6T0
         g6KG5zYdjygBfNcUfVRCz0T01zBCqUIYWTJVJBdKHnuAYUlBl1yWRmyWRpByedHfRz3e
         tYrXUUP4Zix8OZVjKcAdOMb75sA/MidSrOm6BMFdW2Qbxqw9jgZkxR0x5WJ8n7aMbIlX
         KA6A==
X-Forwarded-Encrypted: i=1; AL+hErHCRrZmHgpGQxNM5gxeJpCpBzeK6AvUXZuDnIgz0nhCeonyFq35mM8O56mo7MhkoQAHg6t8p6kR3VqxOME=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLGlbZ48g+1zfhmBIlqMWkNtSj7EofQmzXUg8nx6U4spKNd294
	rawPSdneE0V34Kx7J2NJpXiRbop6Y/b4t+pDh+ko/V8rLvTSrgF8qk+5
X-Gm-Gg: AZFdTZecOrUIVHk/GvyQlVDDsVNKpOpTXJayPaTzlVJ40wVyr880g2r8gPcTlwPdMt7
	tQ3Ar7czJcmB97RjOveVknj5QVpMn7ms16UfFFc8KwBfxad36ij48KE7aXaLTxixcOG7ZP4Vx4A
	QfZ99K11C4omuJYo5lUX4/2nDye4tlvN5so2sagnVjGHq5m6DMba8EVgXlQblvH3WejPQ28PpEI
	OVzVeLLLpe2uaVeafxE/vuIOdi5dmWBF4URjM/MFiOB9k5bd0AAl9vF3VytfD3mzQpR7YQmyF55
	T8y8k/a//qP+1Vyznf+vO5e1pmqarl/MprSX6l0RupCiHivaFIlr+3NxShuk8LmQdAl9YnbH9Fc
	VTgQ59N6yLfonejM9vVWfZCpxl+Tg+w+1pRRIvJ4wmWbKWKKY6X7mFbY7ccPwubB+skdvahbpm0
	pFCHAOj3rpD/hFYqwxCNjDnO4DCqO3MOrZ3v71dz6a6d45dnjNeHgCjDFvR2E1l7OQEDfV1TRNR
	xPqXZ2vh74FLJsmvukYBTs8UjbMiyhQ94sIQtjmulhO7CjQoouxjXfDQmT6goTEiMZL/tOmOVwY
	kpZ52wCKyoNKMN0rQvlf8KsZUDXglrEA6G5fQFEBoLasLAn8amjDrBJpSZI3Q4T8l/gGpxAdisq
	T8/ITSnW+7rRL7FscMxPz5oH8DXMMUT5bO1NRD7hgcc4q+iNCfd45lPaFSLMhJaVXjJ+fNFmPNn
	Sow8WS+Gg2IDjYvCs/rrDluRpLhfc+lzOdpZtWSW8FhEfQpU4aoHyVOl+e8WS5MpdNWLVCH4XVd
	COAZN4kygMaMBFY41upjy+q2p42MOwlpQ==
X-Received: by 2002:a17:90b:3ec1:b0:3bb:a714:b459 with SMTP id 98e67ed59e1d1-3bbbb7ca3f4mr20917563a91.33.1798693407718;
        Wed, 30 Dec 2026 21:03:27 -0800 (PST)
Received: from desktop-ukjw9at.dns (ec2-18-136-141-157.ap-southeast-1.compute.amazonaws.com. [18.136.141.157])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd1ef9af6sm25463690a91.1.2026.12.30.21.03.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:03:27 -0800 (PST)
From: Bin Luo <luob87709@gmail.com>
To: hch@lst.de,
	sagi@grimberg.me,
	kch@nvidia.com,
	cel@kernel.org,
	kbusch@kernel.org,
	hare@suse.de
Cc: john.fastabend@gmail.com,
	sd@queasysnail.net,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	corbet@lwn.net,
	linux-nvme@lists.infradead.org,
	kernel-tls-handshake@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 0/2] nvmet-tcp, net/handshake: fix TLS handshake teardown and module unload races
Date: Thu, 31 Dec 2026 13:03:15 +0800
Message-ID: <20261231050317.452-1-luob87709@gmail.com>
X-Mailer: git-send-email 2.43.0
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

This series fixes module unload and teardown UAF races for nvmet-tcp
queues waiting in NVMET_TCP_Q_TLS_HANDSHAKE, and pins modular TLS
handshake consumers in net/handshake across asynchronous tlshd
completion callbacks.

Patch 1/2 captures THIS_MODULE automatically via macro wrappers around
the tls_*_hello_*() entry points and adds an hp_cancel hook to
struct handshake_proto, ensuring all modular consumers (nvmet_tcp,
nvme_tcp, and sunrpc) stay pinned until ta_done() returns, cancellation
succeeds, or socket teardown destroys the request.  It also updates
Documentation/networking/tls-handshake.rst, kernel-doc return values,
and net/handshake/handshake-test.c KUnit coverage.

Patch 2/2 cancels pending TLS handshakes during nvmet-tcp port removal
and module exit, checks tls_handshake_cancel() before releasing the
extra handshake reference, holds a local queue reference and checks
queue->state under state_lock before arming tls_handshake_tmo_work,
serializes socket callback installation with lock_sock(), and waits for
nvmet_tcp_queue_list to drain before flushing nvmet_wq on exit.

Changes in v3 (addressing Sashiko AI review on v2):
- Patch 1/2:
  * Replace opt-in tls_handshake_args.ta_owner with macro wrappers
    around tls_*_hello_*() that capture THIS_MODULE automatically,
    covering nvme_tcp and sunrpc in addition to nvmet_tcp.
  * Add Fixes: 2fd5532044a8 alongside Cc: stable@vger.kernel.org.
  * Document module pinning and -ENODEV in
    Documentation/networking/tls-handshake.rst and net/handshake/tlshd.c
    kernel-doc.
  * Extend net/handshake/handshake-test.c KUnit tests to verify
    hp_destroy on early -EINVAL and hp_cancel on cancellation vs.
    completion races.
- Patch 2/2:
  * Fix post-submission UAF / live-timer-free race in
    nvmet_tcp_tls_handshake() by holding a local queue kref across
    tls_server_hello_psk() and arming tls_handshake_tmo_work under
    queue->state_lock only while queue->state == NVMET_TCP_Q_TLS_HANDSHAKE.
  * Propagate the nvmet_tcp_tls_handshake() error into ret in
    nvmet_tcp_alloc_queue().
  * Clarify the commit message and nvmet_tcp_schedule_release_queue()
    comment regarding nvmet_tcp_tls_handshake_timeout() and caller
    socket shutdown ordering.

Testing:
- W=1 compilation with 0 errors and 0 warnings across net/handshake
  (including handshake-test.o), drivers/nvme/target/tcp.o (both
  CONFIG_NVME_TARGET_TCP_TLS=y and =n), drivers/nvme/host/tcp.o, and
  net/sunrpc/{svcsock,xprtsock}.o.
- scripts/kernel-doc -none: 0 warnings.
- QEMU KVM (KASAN + PROVE_LOCKING + KUnit):
  * KUnit Handshake API tests: 17/17 passed (0 failed).
  * nvmet-tcp TLS teardown / handshake_done vs. rmmod / timeout /
    concurrent connection regression suite: all cases passed, 0 KASAN
    or lockdep warnings.

v2: https://lore.kernel.org/all/179828528297.375.18240648583500908070.nvmet-tcp-tls-teardown-v2-0@b4/

Bin Luo (2):
  net/handshake: pin consumer module across TLS handshake callbacks
  nvmet-tcp: cancel pending TLS handshakes on teardown

 Documentation/networking/tls-handshake.rst |  7 +-
 drivers/nvme/target/tcp.c                  | 63 +++++++++++++--
 include/net/handshake.h                    | 29 +++++--
 net/handshake/handshake-test.c             | 55 ++++++++-----
 net/handshake/handshake.h                  |  1 +
 net/handshake/request.c                    |  6 ++
 net/handshake/tlshd.c                      | 93 +++++++++++++++++-----
 7 files changed, 200 insertions(+), 54 deletions(-)

-- 
2.43.0

