Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955880;
	b=2MDGiDS/uoBWrLiYdUDkMcr45bes8dNhxrdmIawNLfBnc1caJ+DuRMOULZ56xv7oOL5R
	 QWg6H1b1ONDqh3PEycknC77Lfiwpw3Wz7H01eg/ENParhOFIi3Ft4/kkbwivgi1lFo6Fx
	 KeHk9OsZQORdEZ8ABDnWu3BivqrvRM8wLZP6otLnFEY1YpcyKVP7Af7ZfWXzqML5Cb0t8
	 2Gi7ML1/llAgfApbs/IgkibeItjurPfuID6BTl0uCtdiVTvueEDi63TMgH9xrIhcl/ZVN
	 +DEP6Zn8024u3Ye9kzFfrpApd0BXyZxvB6hc1DpN6b2BqptaBaWA/rSpb3+qxAeNZvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955880;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Nxe6VnyxCmkbcjog4mltERVjTQsP5hKpRp36HnCrusQ=;
	b=fuxtNv70haLXPMU0I6B2xnP5SonPR7Q4nxnZqp4pviFb2tlICFDhW57JILlJyY7wUTLv
	 OdsKggNmvv/1UIF4PcjmQFCv3ELfl8BT8lpcFOoQKoyFWbs1QJyOdjdtG6aao1r4Vw9NT
	 N2Y/YWJ4SN2gU0e1/rzEELScpyEFBHgs0jGATRwaHD+vQ74YMiL98e+A3mXKy7IRPkkTQ
	 3xdztGDOCxKEzMaUF0+sDoZlS8FMylQR/DfRoZpHCxRGLq1TlWe8/FWYVtJJwN6LyCLC0
	 Ssz7YZCu4hk7BP0kMebR+AEDHkhGk8a9UoczrLWrppNM8Zmu+6sYV7EvjHpd0wP02gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=AkcW3Lyf;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8DD58606A68F
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:11:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DD58606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=AkcW3Lyf
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 47D8715A1;
	Tue, 22 Dec 2026 08:11:11 -0800 (PST)
Received: from gaia.lan (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 948C13F628;
	Tue, 22 Dec 2026 08:11:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797955873; bh=+1UDjW7id6fg0hayFTckjIbkGyHcuOJ2fDC5pM0SVl4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=AkcW3Lyfz+se1J0YR2FEQKjinGFknwW9FwmHAiBCmFOK5r8cTbI7U3d5bRTkbuH8P
	 h9BsGiTlkjS1yKUB2IzdxJljk5nPHHSEloFchP5ITGPj1iR1M+K5+qV1aoGS2zjtuo
	 AoLNXxe6C7ZR9h+Zt0y1jOwRwazuXiozwbuOIjIY=
From: Catalin Marinas <catalin.marinas@arm.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Weilin Tong <tongweilin@linux.alibaba.com>,
	Keqin Zhang <2024302183046@whu.edu.cn>,
	Breno Leitao <leitao@debian.org>,
	David Hildenbrand <david@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/5] mm: kmemleak: stop the scan thread with scan_mutex held
Date: Tue, 22 Dec 2026 16:10:55 +0000
Message-ID: <20261222161059.2390225-5-catalin.marinas@arm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222161059.2390225-1-catalin.marinas@arm.com>
References: <20261222161059.2390225-1-catalin.marinas@arm.com>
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

kmemleak_do_cleanup() stops the scan thread before taking scan_mutex. A
concurrent "scan=off" or "scan=N" write can stop the same thread,
calling kthread_stop() twice on it. The second call can use the
task_struct after its last reference has been dropped. A "scan=on" or
"scan=N" write that passed its kmemleak_enabled check before the disable
can also start a new thread after the old one has been stopped, which
then keeps scanning with free tracking stopped. So can
kmemleak_late_init(), as it checks kmemleak_error before taking
scan_mutex.

Take scan_mutex before stopping the scan thread and do not start a new
one once kmemleak_enabled is cleared. This relies on the scan thread
waiting for scan_mutex interruptibly, see commit "mm: kmemleak: do not
block the scan thread on scan_mutex", otherwise it would deadlock.

Fixes: 5f369f374ba4 ("mm: kmemleak: do not acquire scan_mutex in kmemleak_do_cleanup()")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-c33597ea-2b64-4f63-88e2-d70a5fa0dd28
Signed-off-by: Catalin Marinas <catalin.marinas@arm.com>
---
 mm/kmemleak.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/mm/kmemleak.c b/mm/kmemleak.c
index 62fb469ac941..d04372931f3a 100644
--- a/mm/kmemleak.c
+++ b/mm/kmemleak.c
@@ -2289,7 +2289,7 @@ static int kmemleak_scan_thread(void *arg)
  */
 static void start_scan_thread(void)
 {
-	if (scan_thread)
+	if (scan_thread || !READ_ONCE(kmemleak_enabled))
 		return;
 	scan_thread = kthread_run(kmemleak_scan_thread, NULL, "kmemleak");
 	if (IS_ERR(scan_thread)) {
@@ -2299,7 +2299,8 @@ static void start_scan_thread(void)
 }
 
 /*
- * Stop the automatic memory scanning thread.
+ * Stop the automatic memory scanning thread. This function must be called
+ * with the scan_mutex held.
  */
 static void stop_scan_thread(void)
 {
@@ -2604,9 +2605,9 @@ static void __kmemleak_do_cleanup(void)
  */
 static void kmemleak_do_cleanup(struct work_struct *work)
 {
+	mutex_lock(&scan_mutex);
 	stop_scan_thread();
 
-	mutex_lock(&scan_mutex);
 	/*
 	 * Once it is made sure that kmemleak_scan has stopped, it is safe to no
 	 * longer track object freeing. Ordering of the scan thread stopping and
