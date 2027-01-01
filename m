Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798787474;
	b=Ot6Bf/P2QAaA2ljqT6Po3UbJ96ry2U8HRuQ76lcMB3UtSG+6RGoScjwTn8FeO1t81HKN
	 FPSXKzHjsVaZc2jkwY8eI7ba7pRSpPZ8aP+Aa0pryYVNztNITLNxyi0TXNj4ucjzkdWXE
	 B51o+L1y1ae4X7t8PufxkXNGc4vA7pdAeL+5Ij3LWSp0UHNIBG3fABLhgYLro7WAgNpIH
	 Fb0BkDr2l+4VtBVK511Rf4Mt3NeQjhdwrHwuPMgZR01XVIiNGe20/NH/WINnoE+7MBHjP
	 MOmhqNjxqP2BZEtaQ3FJ1PuAjry0DQZzUargvaEGgLNlTHG2Q8JX5aNjeS4CafEv97Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798787474;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=iGHObU0oJAbIoTucQaOzmqwg302L+Yb8hpEMHCkVcGg=;
	b=k3Z+kJH+y3dAvAvwNbzh5md/dxFVcBQNbW6foLmDSD8Ko1KZpOFmLvnM0w9gUCb7eL2v
	 xmR4/9Fs0KXL2z6WluW52U4yB9UuBYQrO3nWHjyK4ZTcarbYlNHvDmQmkXDwYwrwuA36K
	 EDj+Nlt05WB05NkhaPz2RRHv4Kn6W09tZAhd/6x95BTajBVXcVJAT5PX4r6DdutW3SC52
	 mG/vg22fzhelddjNq44j9VN+5VX8mLwI4OrpQrgNaZaNne+pMogLYpIpuaRI8pQuzen1X
	 QTK2W1vGvl8OKC6mMxkY85S8UQiIG3hEjqBPqAeTPT9wKGmU5+U6qmveFGyausqbzqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WPudOjvp;
	arc=none smtp.remote-ip=95.215.58.138
Received: from out-138.mta1.migadu.com (out-138.mta1.migadu.com [95.215.58.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8283B606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 07:11:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8283B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WPudOjvp
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=9OykCca+XLhPTkKwThTrTQHqT3dTw9UND120Z2toTto=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798787471; v=1; x=1799392271;
 b=WPudOjvp8yVdwXONEGA2/oqiSi9KekNDGALkKr4tIa1rCirT/8jcvNenXBTMWNWRGocPRpOG
 ESke8ce7AdtwM0mWP1D2DPmZhkyxmP0A1EUIn+3F3e/+MQ3XAnvTdF+dbJ3U032nBPVs1Z8xWt0
 Q+/vW2pmUQjhoGE21W6vjodE=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 514437a27082d444;
	Fri, 01 Jan 2027 07:11:11 +0000
X-Mizu-Trace-ID: 514437a27082d444
X-Migadu-Flow: FLOW_OUT
From: Muhammad Bilal <muhammad.bilal@linux.dev>
To: Shyam-sundar.S-k@amd.com,
	hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: Sanket.Goswami@amd.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Muhammad Bilal <muhammad.bilal@linux.dev>,
	stable@vger.kernel.org
Subject: [PATCH] platform/x86/amd/pmf: fix deadlock between open and unregister
Date: Fri,  1 Jan 2027 12:11:02 +0500
Message-ID: <20270101071102.79461-1-muhammad.bilal@linux.dev>
X-Mailer: git-send-email 2.98.0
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

amd_pmf_cdev_unregister() calls misc_deregister() with pmf_util_lock
held. misc_open() calls amd_pmf_open() with misc_mtx held, which takes
pmf_util_lock:

  WARNING: possible circular locking dependency detected
  init/1 is trying to acquire lock:
  (pmf_util_lock){+.+.}-{4:4}, at: amd_pmf_open+0x13/0x40
  but task is already holding lock:
  (misc_mtx){+.+.}-{4:4}, at: misc_open+0x53/0x3b0

An open() racing with unbind hangs both tasks, and every later misc
device open with them.

Use pmf_util_lock only for pmf_dev_handle and call misc_register() and
misc_deregister() without it.

Tested in QEMU with lockdep, with util.c built into a test module.
Not tested on real hardware.

Fixes: 98432eec3180 ("platform/x86/amd/pmf: Add util layer and userspace character device interface")
Cc: stable@vger.kernel.org
Signed-off-by: Muhammad Bilal <muhammad.bilal@linux.dev>
---
 drivers/platform/x86/amd/pmf/util.c | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/drivers/platform/x86/amd/pmf/util.c b/drivers/platform/x86/amd/pmf/util.c
index 1f092d571efe..c17bcc56af4f 100644
--- a/drivers/platform/x86/amd/pmf/util.c
+++ b/drivers/platform/x86/amd/pmf/util.c
@@ -183,19 +183,25 @@ int amd_pmf_cdev_register(struct amd_pmf_dev *dev)
 {
 	int ret;
 
-	guard(mutex)(&pmf_util_lock);
-	pmf_dev_handle = dev;
+	scoped_guard(mutex, &pmf_util_lock)
+		pmf_dev_handle = dev;
+
 	ret = misc_register(&amd_pmf_util_if);
-	if (ret)
-		pmf_dev_handle = NULL;
+	if (ret) {
+		scoped_guard(mutex, &pmf_util_lock)
+			pmf_dev_handle = NULL;
+	}
 
 	return ret;
 }
 
 void amd_pmf_cdev_unregister(void)
 {
-	guard(mutex)(&pmf_util_lock);
-	if (pmf_dev_handle)
-		misc_deregister(&amd_pmf_util_if);
-	pmf_dev_handle = NULL;
+	scoped_guard(mutex, &pmf_util_lock) {
+		if (!pmf_dev_handle)
+			return;
+		pmf_dev_handle = NULL;
+	}
+
+	misc_deregister(&amd_pmf_util_if);
 }
-- 
2.98.0

