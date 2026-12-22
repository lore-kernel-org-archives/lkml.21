Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955870;
	b=0wleqQ0ug5PIWG8PqHk/+ug0hM/6HJ/Ptoyxf5Eu0ssL/GVClCBYtkaBEg9qBz9M2gaw
	 qsyv03oY9Z2hbN8FfYsfjj0GRfUNYTptds8CZYtmZ1iOJ7IcLTaxTYVHsqFoNERyrtw4J
	 R1Rx0kyv9U5uiyrFyz1CNvfo/o9MYplJs3bsvHFiW6nyyd0g0/T3X0kh2gRKd9CzOpDie
	 pBBcZsiw9gs6ukk4gVvB34lbM9pzg3VeiiqhebtoMmtZyWPFk+HaLRaBxxUeQITL53S2u
	 cYUVS7yVMKMVLS3m8cINYPJ/QzPFfDeohAMWe2+/kF9X5X0n+2f3/i6LSRKQUH8rrJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955870;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KXGIMxd6opsFc4PY9ushn5osdh1r3TBV+SInC05gwoU=;
	b=a+YEj7SmnEHzaCmf6Y13oQIDBo3+t+wfwcTcJT7+moWDy6syBwJbY5d6dzD+paWLjVei
	 vgpighN0uy/s+MzsclDfRYRdicBalGxqknwaikeuIy0NbqzZJCzQfNkihzgqVvuVCBHI8
	 rSQ14Nfiq46I0NPBPEn15QkXr5TbVpdacSjmULQO2fIvLFpIybOIFrW8ldnVjJqf2V5IO
	 twhYVRgloAC9iskGpdNs3mU33E93UJqzhmyduTHzYUhJpb2PpglNIXUEQCCnf5mmfixjk
	 MXzo7TtH4NeP6bFFqPWfkCsjuj+EBNSNuraisvC6Z1dTftRGBddM+QKaM9yqNGLUN1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=LGEjKgTr;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AC747606B38B
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:11:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC747606B38B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=LGEjKgTr
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 94B721596;
	Tue, 22 Dec 2026 08:11:06 -0800 (PST)
Received: from gaia.lan (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 8543F3F628;
	Tue, 22 Dec 2026 08:11:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797955869; bh=Xjr11z4rIIT9g59zG9ey+4/WLu3wKWq3AMWmyvn3XvE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=LGEjKgTrBYjZZETyLczFLCRwyWHJcinEIjJBI9NsVawG2h3MhYkFGbXb+cRqHTvJk
	 bZubj3E182FmWILNZ+JxReIOEJprGXDzStpkBsyCMpHwloiDh6exizCkjZ6MvoiFyN
	 HUWI20pVhV6plo5SoGtYPy94h4ykymXMRhkXCGik=
From: Catalin Marinas <catalin.marinas@arm.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Weilin Tong <tongweilin@linux.alibaba.com>,
	Keqin Zhang <2024302183046@whu.edu.cn>,
	Breno Leitao <leitao@debian.org>,
	David Hildenbrand <david@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/5] mm: kmemleak: do not block the scan thread on scan_mutex
Date: Tue, 22 Dec 2026 16:10:53 +0000
Message-ID: <20261222161059.2390225-3-catalin.marinas@arm.com>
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

Writing "scan=off" or "scan=N" stops the scan thread while holding
scan_mutex. If the scan thread has passed its stop check and waits on
that mutex, kthread_stop() never returns and both tasks hang.

Use an interruptible mutex wait. kthread_stop() sets TIF_NOTIFY_SIGNAL
since commit a7c01fa93aeb ("signal: break out of wait loops on
kthread_stop()") and wakes the scan thread, which rechecks the stop
condition and exits.

Fixes: 3c7b4e6b8be4 ("kmemleak: Add the base support")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-ebeb15e5-7e6f-4398-8d28-5a750a157d70
Signed-off-by: Catalin Marinas <catalin.marinas@arm.com>
---
 mm/kmemleak.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/mm/kmemleak.c b/mm/kmemleak.c
index 886c11341136..14bdc35b0cd9 100644
--- a/mm/kmemleak.c
+++ b/mm/kmemleak.c
@@ -2267,7 +2267,9 @@ static int kmemleak_scan_thread(void *arg)
 	while (!kthread_should_stop()) {
 		signed long timeout = READ_ONCE(jiffies_scan_wait);
 
-		mutex_lock(&scan_mutex);
+		/* avoid deadlock with kthread_stop() callers holding scan_mutex */
+		if (mutex_lock_interruptible(&scan_mutex))
+			continue;
 		kmemleak_scan();
 		mutex_unlock(&scan_mutex);
 
