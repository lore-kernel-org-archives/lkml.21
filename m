Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940789;
	b=BIxrtvcjfLBoogJngO612r0sN7s+ifrBm3R053GTxS6m0WO8PO73IxJca7KXraYbVfAq
	 3fWYSFXqUtS1I3ZFoabfJRvHfeDwHgGVLgH+2gIggI/ymiqMzojlFj3+lzsHertREciXG
	 ADtC3ovFgEhlaALIA3FHZl08yVJq3cA/ALcfegS1tb52qxs4WMEV42231Cj4Fyv8ssw1H
	 kjU9sDZr1Mf1JtlJ1pBvrGTEBkP1JVsXvKsQt1cHIMaFI4hHa5BqTfuA4MNSXpilWd9Cy
	 CnUlB1vUHguD93TK7VihvIh6ghqHfBfveG7hwGehPjOiqrZ9Lhxn31eF9xxYZ/XEpqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0NxB2cAeQIliuy3ii1fK+BV97pJ52+Jk+MfYvaoWAPc=;
	b=a+xNvlfdwkpP3ZRIxb4I19IfuvKGgFxNAHLu9TbgZvbzE9SiO5bv4Gu5ZhoG53E618hr
	 6bIEiPAGA72p53GPh+XauWUk2N9KdIhG+FCX71qxwn9G94PVTa1YFl9dOnxsVpmrrXf3Z
	 e9iar37i8VX7yqul4DWG9zSuOqMnRm6wg6hrz1EF67DzY+vxqT+b3IQO8gFILbTzPEKIa
	 4SnAulV8tEE5/fqeo/N7Arq8R6J2yHRqD2yT7pRfC98r9j1fbHhp5qcE9Ma5KfkiZLMyY
	 KRmGOc5RPbSxjBAGsXZOiXHNaE1nSLQIbWx4c5NCy0Xy8b3Lz8jY0qTJVaEjQgUrUNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E6Qq9HqX;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CC8F606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:59:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CC8F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E6Qq9HqX
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f3f8e00920so4201325ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:59:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797940789; x=1798545589; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0NxB2cAeQIliuy3ii1fK+BV97pJ52+Jk+MfYvaoWAPc=;
        b=E6Qq9HqXCV92HUf5LQs+p9WiT111Ws1tnAubVC2ME6B2gc7WXXxgLhc6hb78EUdZSB
         0VDAY+KvR1oToB5P0DysHtCwKCzzlRNPnaFULJE4UklfCM4ibi9ZBpQdEhOLMLnFDQoU
         5aIUAHplUAMoYc1l+2yskVzhAue/uYbEpdCBl3sDWb5YnIDrIghvluQ/S6k0EgNlErzM
         mvx0rajVhv5nyRnwixI+sKw+5E7L7gNxSwBTvnvfHGrXeVfVInoJWQEyogci69XAR3M1
         tfcEjIvU6prGqH5nk/fwIFqLDOrLp3LEXzpJJgP7yCZ9W6tRhOPI84WAvCRjSLGL5dEr
         5xag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797940789; x=1798545589;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0NxB2cAeQIliuy3ii1fK+BV97pJ52+Jk+MfYvaoWAPc=;
        b=eCewCvLUgUOO+o/+akGm/nhdyGUzmTiWONbrZFfQ3wGtdpu9wd8ontE4NVlR26Avze
         Q+EQ7d/cgKWKcRBo5kxm/o9jIHE3zWl1BlhtsN55CYdl8Ry0b2/1Ir0YPe4mjkfxuuF3
         3Q3UQbNegCAJHK2a7Xx8agl3oZAUZkHRN+gqhggTdLOwbGYw5dG8hQDEfGZ2SYLVPKQS
         pZ9nn6Q3MvkE+1NOSRaFpWRgLeGvEa3pHVXqN44CQTpdevIy4aS88sND03j3jWqiSUXQ
         eqJZzFDnss2hwj1goPsQ/6TOUVhaYsexLOLm1iqsv4zLfMd/dAepZVsiAkYu6Iiqt6NL
         swkw==
X-Forwarded-Encrypted: i=1; AL+hErGXlMWUR1vXZysaxQm/Ry+vvCUtcwuAPMYjEkM1mqNcfVQG5prmw9CdPNanjJtfJMK6dAGiZlJqKtyvK0o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGkmI2a1qZSomkafbxspd6Y5byAgXM1At3mHI1TW7HrGILnC4/
	pjWqbbOZUu9p/NYkGPO2LX+LHQq6lQCxvA1I+MeYv3JEw8VfViY/0Vo3
X-Gm-Gg: AZFdTZeiIakuvhUNKWXGcxO5xQATvc849UYSHGp0y4u4JobdRyGSR2o/ZeGCQBh4O/s
	uDVJn9YDn3wvH0ElCNulaJV0RuTTz8+pDNaPOB0+1YPxXxU9PWPQgJ6Mamgb6+DDPFyZxE/qKns
	AFKK49HHe7jpIR88jD+wDYP1XtVeQKxZYgMmMT/9+bsqOQAu+8HpPq59uU+D70dM5FV38LTBS8F
	dDAWESuWW8nEYhGBmcW3F1k1mVMppH5TR0vaHQTaC1p2OslPDRkW6XLcBUn4OtNhbcHOScDpUHH
	ixjQ15dXBxmNXqhiMZc0BeGRxKnLriYGSmU1ro6MnE0Nlp+j22lhSrbW0lZ/S4/8ucufRJdlmV0
	H0O8HrjNRqP0sI/xgNZP5ZMcAOOxJ8o7gR40tk+tvkoOkn0TWMeQ2azquR9hMUzhw8HN43D9z8r
	zoE8SULMGWs8IYl8DuhejoP0xbHM9fR8lUCG0HXxZCFGScsR2BnItVHWD2Tzs1igSCsNFUjbqZ9
	tYS/EasKA5XdfLU9CX2rqwLNcnJvZ5y/VZcjTAiOoowB0QRdW9cJ2PYKgAb7POl/7A2r4flMcnx
	L544P5J0acXRjo3cf9zoHMRejAGPFYVnrf4RUdlfstLEzAwWXPbcr9ReaaVSucr5y19anZBD1X8
	CjqOKwxyo2wOYrYSIYBZnQZBz62aZM/vEJjCV9dX/aNFxz/IV0prwPE2jKdJFgdQ5aZgXVkarnb
	M=
X-Received: by 2002:a17:903:37c6:b0:2f0:d976:655a with SMTP id d9443c01a7336-2f77213c2e5mr10839485ad.9.1797940788511;
        Tue, 22 Dec 2026 03:59:48 -0800 (PST)
Received: from localhost.itotolink.net ([1.53.115.97])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad16esm67334215ad.60.2026.12.22.03.59.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:59:48 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: netdev@vger.kernel.org,
	linux-afs@lists.infradead.org
Cc: dhowells@redhat.com,
	marc.dionne@auristor.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	linux-kernel@vger.kernel.org,
	Lee Seong Hyeon <ihopenre@gmail.com>
Subject: [PATCH net v2 0/4] rxrpc: fix client-side use-after-free and BUG driven by the peer
Date: Tue, 22 Dec 2026 18:58:03 +0700
Message-ID: <20261222115807.289718-1-ihopenre@gmail.com>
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

Four related bugs in net/rxrpc, all driven by the peer that a userspace
AF_RXRPC client socket has called. The commit messages have the details.

1. rxrpc_post_challenge() uses the freed socket of a released call.
2. A call aborted from recvmsg() is never disconnected from its channel.
3. The ref taken for a queued CHALLENGE is leaked if the connection is
   already aborted or the local endpoint has gone away.
4. A client connection displaced from its bundle keeps its ID for too
   long.
2, 3 and 4 can each end in "kernel BUG at net/rxrpc/conn_client.c:64".

Changes since v1:
- Patch 2: hand the abort to the I/O thread with rxrpc_propose_abort()
  instead of completing the call in recvmsg() context.
- Patch 3: also drop queued packets when __rxrpc_use_local() fails.
- Patch 4: only remove the ID if it still belongs to the connection.

Tested in QEMU with KASAN on net 035e85510185. Unpatched: both
reproducers hit the BUG and one also gives the KASAN report. Patched: no
report or BUG in five runs of the reproducers, the call sanity tests
pass, and two runs of randomised packets gave no report.

The new path in patch 3 needs a CHALLENGE to arrive between the flush and
the release of the local endpoint in rxrpc_release_sock(). I only
reached it with test-only delays added there and in the work item. With
those delays the connection leaks without the new code and is freed with
it (one run each).

Not tested: kernels without KASAN, a full RxGK handshake, kAFS.

The fixes were written and tested with the help of an AI coding assistant
(Claude); this is stated in the commit messages.

Lee Seong Hyeon (4):
  rxrpc: Fix use-after-free of the socket in rxrpc_post_challenge()
  rxrpc: Fix call not being disconnected after being aborted in recvmsg
  rxrpc: Fix leak of conn ref if a CHALLENGE is queued for an aborted
    conn
  rxrpc: Fix release of the ID of a client conn displaced from its
    bundle

 net/rxrpc/ar-internal.h | 27 +++++++++++++-------------
 net/rxrpc/conn_client.c | 17 ++++++++++++++--
 net/rxrpc/conn_event.c  | 43 ++++++++++++++++++++++++++++++++++++-----
 3 files changed, 66 insertions(+), 21 deletions(-)


base-commit: 035e8551018552be3eb2fd78c886a0f09d24363e
-- 
2.53.0

