Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060118;
	b=hFSS2FeOKSWSfs3X6m/uhA2NxNavjIzjTniEysD88hyYPv4qo4DEgyTbbek4ZJY5PSPq
	 Y84VY0cY4psZK4/uuMfq9R1R51z7xKWru9vrriW29/hjk5Cdy0TF22CKB8g/gQVGevcV2
	 QNwxl1ZuVnwElxKw4KfCYDVWYBGr5ilDYNS/pvWDgSK5UmT2fac9fGj6FtXrJzhsmMGUq
	 1KYvpDRSQFOg769+HHJH1aOUoEFxurBaaX/N5bsXawk26lhc9Hqn/VpyuBglKqnUtXBMC
	 r7QknBafvs8rP9Ok4caFUTl2UEZLHWGeEUGrhfOeR5bciUCqbkG5q9dRg2CSM/xTyMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060118;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oRpgu0OAlPd9WKCVhxdNzRja5vdk3DOgt8hyzwypjQs=;
	b=ygHwso3CErpajT/aWx9UqPYVm0ORAgMlGRcPcKGOED3AnsdIZuQ/eZXVwql4WO4qw6AE
	 YgrdzBEbN+7crRtj15oaRabUSIbpKKLV8Qt+3uYINkqBWvmfENKKJwb5Drtfh8GmK7IDC
	 +QnEB52k70n0FB3ESUPXLONmkLn07/92REO+61vc+U4VEcZtttt0F3kZk+fYhJvdGixMJ
	 FZSPkKslP2lQp+lRvmO0sYdFmRCqyWMbJsktHiaRpKw27yOnlIMMrfsW+nQxifOm/SdSL
	 T5oweVFzQt/EsiVHWUHtLvQ0OjkTp8fnVsaNfy8BNCR/HTkWUZa3tuK4W0NgMPVusMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vh+milAH;
	arc=none smtp.remote-ip=91.218.175.24
Received: from mta0.migadu.com (out-24.mta0.migadu.com [91.218.175.24])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20CE2606A33D
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:35:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20CE2606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vh+milAH
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=TsoQr9smTVjVgi2DC3FKp5HxfLzQ7wF/XfnEK4OcXWY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796060116; v=1; x=1796664916;
 b=vh+milAHmmmbDV5ssFvwtMUWnOTGKxUQkXyt9vQkMHvzBzguihm8RGDZUuJXuBRAqXonqk2a
 QUVVrqodzuNdYNOYBduIc7FdXIsDtUP20nZFZImQy3uqItZkkYGRR/na9XPjEbwIVDOOklydIZu
 IYLJhnK3oJtryPhI4xZXg7cI=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d9aa66a63954938a;
	Mon, 30 Nov 2026 17:35:13 +0000
X-Mizu-Trace-ID: d9aa66a63954938a
X-Migadu-Flow: FLOW_OUT
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Tejun Heo <tj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Koutny <mkoutny@suse.com>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Christian Brauner <brauner@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Suren Baghdasaryan <surenb@google.com>,
	"T . J . Mercier" <tjmercier@google.com>,
	Usama Arif <usama.arif@linux.dev>,
	Meta kernel team <kernel-team@meta.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 05/11] cgroup/freezer: test the freeze trap bit under siglock
Date: Mon, 30 Nov 2026 09:34:19 -0800
Message-ID: <20261130173425.4117363-6-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261130173425.4117363-1-shakeel.butt@linux.dev>
References: <20261130173425.4117363-1-shakeel.butt@linux.dev>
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

When a task leaves the frozen state while its cgroup is still freezing,
for example a vfork parent, cgroup_leave_frozen() sets JOBCTL_TRAP_FREEZE
and TIF_SIGPENDING so that the task traps again. It tests
JOBCTL_TRAP_FREEZE without siglock.

cgroup_freeze_task() sets that bit and then TIF_SIGPENDING, both under
siglock. If the task sees only the first store, it can return to user
space while it is counted as frozen, until the wakeup kick arrives. Take
siglock before the test. The window is a few instructions wide, and this
was not reproduced.

Fixes: cb2c4cd87874 ("cgroup: prevent spurious transition into non-frozen state")
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 kernel/cgroup/freezer.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/kernel/cgroup/freezer.c b/kernel/cgroup/freezer.c
index a85f8897ffa2..b905df5e416b 100644
--- a/kernel/cgroup/freezer.c
+++ b/kernel/cgroup/freezer.c
@@ -127,10 +127,17 @@ void cgroup_leave_frozen(bool always_leave)
 		cgroup_update_frozen(cgrp);
 		WARN_ON_ONCE(!current->frozen);
 		current->frozen = false;
-	} else if (!(current->jobctl & JOBCTL_TRAP_FREEZE)) {
+	} else {
+		/*
+		 * Test the trap bit under siglock: cgroup_freeze_task() sets it
+		 * before signal_wake_up() sets TIF_SIGPENDING, and a vfork
+		 * parent returns to user space right after this.
+		 */
 		spin_lock(&current->sighand->siglock);
-		current->jobctl |= JOBCTL_TRAP_FREEZE;
-		set_thread_flag(TIF_SIGPENDING);
+		if (!(current->jobctl & JOBCTL_TRAP_FREEZE)) {
+			current->jobctl |= JOBCTL_TRAP_FREEZE;
+			set_thread_flag(TIF_SIGPENDING);
+		}
 		spin_unlock(&current->sighand->siglock);
 	}
 	spin_unlock_irq(&css_set_lock);
-- 
2.53.1-Meta

