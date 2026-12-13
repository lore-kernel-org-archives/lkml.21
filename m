Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.62
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797142068;
	b=Gv1g4B+V2yc8fvMhjlMGJz7TF9O5WrGR1CgCvczGA18BtGjxMM9wj3QLWfkKgsudGCRo
	 rZJx9SucPeazL5ppDhbxwebnf+LGSvDiNQAbu1rCHA8OYZYjNL2j3jY8Vq7ImbHomk2Bw
	 VwIUbXw95RvS695uInzn9D2kkd6UENW+ZyoaDtahopmyrGq5co77K/Q3R/S3g8IElZrA8
	 jWX0IqVzvtLOpOondst8+2UWCKmqiiqvU8mfDnyEBdqM34Cmkpa6cWbt1hCUcdtwNkxX5
	 nE2RhHoopKmbYjJab9D6fm3zCJg+h79PTcy1t3YZIX0wwFTux7H69v5DB7cH4yHrrbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797142068;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=GhhBL2tMRxMq+LwITrtpfc5m/w14Xs/nvs+he61+5BA=;
	b=Vd601CFCrSyMG5G1r1o3SGKYKRWo68sAhwuQImYWg1rKqEW+i3Fu6rdakgEhXuc/1K1p
	 iPEXFRO942ADARwQIha4Fo6tJPfEi8tejxD1+PMamQi8UYyUwSL7fwCKj+xzfupvtmkRz
	 H2IwU9z7whw3faws39JIZaSYttCcwFlS1G/2YYpzLWCSEVO2uNjHJiJ0CezUEDgRG+oQC
	 epocdt5iRBSXGUyKY6Nh3qb3WhMkZcQQJRkdt4/JUs8QEttaRsfoGU1DteKNeDmbTUseA
	 gU7gCa7GVWHWQ27+ocRjdGzr/s+Vsgoo1XFzEzt2Hp3mlrixbCAib/n66An17rZ/i2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=J6Uzrd4G;
	arc=none smtp.remote-ip=91.218.175.62
Received: from mta0.migadu.com (out-62.mta0.migadu.com [91.218.175.62])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 641F0606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:07:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 641F0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=J6Uzrd4G
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Tej45kNp3t1JW/p84qq7zRCLgSqawQ6aKlyf0K+XgTE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797142065; v=1; x=1797746865;
 b=J6Uzrd4GkYV1dtirIo5oG4xXGsHN1x2/bAqmAwMpXIA217ESK+AY1ccpxY84OCkPl/bQCns7
 X2RhtCHCc9kZUSJl1wG6HPcMVNEWevlBK9g51/ehmnKdCxqzLvAnqHu69ZtH1LjRzEbply1cdvE
 eD1utevbT0SOGaNMlYofAS3o=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f3e6e0289624c966;
	Sun, 13 Dec 2026 06:07:45 +0000
X-Mizu-Trace-ID: f3e6e0289624c966
X-Migadu-Flow: FLOW_OUT
From: Peng Fan <peng.fan@linux.dev>
Subject: [PATCH 0/2] clk: Add scoped clock guards and simplify CCF locking
Date: Sun, 13 Dec 2026 14:07:36 +0800
Message-Id: <20261213-clk-guard-v1-0-acd60d1ce09f@nxp.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXM0QpAMBSA4VfRubbals7kVeSCOThotCEl7264/
 OrvvyCQZwpQJBd4Ojjw4iJUmoAdateT4DYatNSotJLCzpPo99q3AjHD3HSStEGI/eqp4/N7ldX
 vsDcj2e0dwH0/qbXj4m0AAAA=
X-Change-ID: 20261210-clk-guard-664687f0e276
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Peng Fan <peng.fan@nxp.com>
X-Mailer: b4 0.14.3

This series adds scope-based helpers for clock enable lifetimes and
uses cleanup guards to simplify critical sections in the common clock
framework. It is based on linux-next next-20261209.

Patch 1: Introduce private guards for the prepare and enable
locks and converts suitable critical sections in clk.c. The guards use
the existing recursive locking wrappers, save IRQ flags per instance,
and preserve lockdep annotations. Short critical sections use
scoped_guard() to retain existing unlock boundaries before runtime PM,
parent-clock cleanup and final reference releases. Complex registration
error paths retain explicit locking.

Patch 2: Add public guards for clk_enable()/clk_disable() and
clk_prepare_enable()/clk_disable_unprepare(). Checked variants expose
acquisition errors through ACQUIRE()/ACQUIRE_ERR(). Optional NULL clocks
remain successful no-ops, and failed acquisition never triggers
unmatched cleanup. Unchecked guards do not prevent the scope body from
running after an acquisition failure.

Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
Peng Fan (2):
      clk: Use guards for prepare and enable locking
      clk: Add scope-based enable and prepare-enable guards

 drivers/clk/clk.c   | 390 +++++++++++++++++++++-------------------------------
 include/linux/clk.h |  49 +++++++
 2 files changed, 202 insertions(+), 237 deletions(-)
---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261210-clk-guard-664687f0e276

Best regards,
-- 
Peng Fan <peng.fan@nxp.com>

