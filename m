Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619002;
	b=Z+vheiLKoYJnZjCHtyd6vCV+aOvhBD51rByN0CtFbphNnplOqUhzi88N4TG8Zqg11byW
	 Vi4+fQQKGERdKT6xexV03aEYv5YmJktwnx5uekRySeMbR68D3DbrHUnaz06xImq6nLiMX
	 DDjmhvO1KQELg+Fc7ImcrmPVe+LuS2paZ7eRehwEkbpgy8/Et1xv71QIAylLqnOyQ5vEr
	 CCTrLcw/e/obDWwTCoCLXJ1u0DII/8g0q93tXV/Mu7cvrBo8ejHVzITcCyUBf0tlMf7WQ
	 ucXZYtm2td0Etrx1ydZicl+BUIkqzgBYukt9qWpkN25zxk3kw09dpSbi26oPEFoc1Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/xYAjQLkLM65aSAhzG6/7MyPCKa7UbNR2hduxIbvjhU=;
	b=SMuScmby7dBnv9hxKVnet0ArjhoC/t/xGJQMV3vW4dUWMOlz2VSTrcU/M/d+noTMql//
	 DQD0kNpK26PpWPHSXCqCVshRU5FqPqWkxeTxNAgb20NZGhEKhuStSShFzdpXgY7VEpdKN
	 yWSGicIU7PjUu6k1wF/tK5hYizWX1FFqj4e2gCmWC2fyGtdZRoNc4NOL8LAKKt3annpuQ
	 oUjz7i2BMmWg4MU3Vz47r4vYQfO4V6mY+z5ZenxidTAq2WcoY3ZYZqO1nrhnNo+e+0BkY
	 9jONV68SYW0RAVRViMKWOxjd/ejvQEjw+7eY4SnyiZrkf+lIK/vHA5mJ1a1vXAKKcpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fwp0ukZa;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B936606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:23:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B936606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fwp0ukZa
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so43860835e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:23:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619000; x=1799223800; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/xYAjQLkLM65aSAhzG6/7MyPCKa7UbNR2hduxIbvjhU=;
        b=Fwp0ukZaE4pz+lZY71lT+djMgMLfooeKNu+oBh2xLai2ABj+pGPHFr5NBPT/Al/Mob
         ByScAhgQre+SlkYMB3skDwL3wrd/ggWZUaXEHJ7Sn4J7WVmS0AczKCkkgCkwJGSz/X/T
         Q/a77k5zM3pvy7plUV37+T+5UrpXRfCkQ7vveAh7rKucwyiuMWiIdqYzBU65ar8j6PAL
         uFodFSRT+EnIxElHdbWLVR9spR21wMCuvR8MlyaZ7iTAM2iS3cHKOUpJ/cVCmTQXJM8+
         WdANn5TKeqR+0xiIR/6W1N5LbS3xe/fqdIo7A/6DzopHd6IFF0+iDGJaOwFb9tfbz2SE
         FH/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619000; x=1799223800;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/xYAjQLkLM65aSAhzG6/7MyPCKa7UbNR2hduxIbvjhU=;
        b=uTVcAaBnsGJNiSP2LIttr2U3nKLxNewMSFP2K8e3dsUkXs/9RNUNY0sLuYhxf4VDKn
         uBekI207sEU+75TKVJ/MWJa7E7kVVcx2Ai1kNi+08UDOhxx8r9czt2U0hGRVvtM/OaRu
         Swg+9C6woTkcDzFWgVlREwAVrSKs7uddx9plHI0GR7IL1BlW4PWn9SkPTI34DvK04fPl
         74KBnaeMS8gIlh1xm+Glq2H84X8m62alaKbB1tB5MX6uIwhX11unlPF3XGnsjXxusJX6
         /qUeNBIoD7W3K8McqpurB1B8/myIxO4uvSmFho+gA12Z8OOam2amzAoQzMAKdIQlTthU
         p7iQ==
X-Forwarded-Encrypted: i=1; AL+hErHjUOUrbR59iMegwm0G8KzPFN2QDAIXwcJ4WPpGJ2EbuHMEdTdGNlnmyPQqj9Vusot63V7iXa6/zFrlHEU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHw2/7gTqnyg7bBsbzKpB93zmiJx95nMjtumjtyl8LBXYTu9dcc
	uusU9OjNWZpSHUgTdhu8/MjGPpASoKWxNufx2uFmJNm1o8fYALG890Lk
X-Gm-Gg: AZFdTZcEGTOkQ45XO6dop+juloA1k2F9qQhOHXr5br3xPanN9wAytlJnPIehOYmX2KY
	O3XlDKrnzR2b0/DgHquslex/Ed6+34RfkMicCevC3B3/58Sc4zORdRS93oyNmp2/JAq5nQkQLPK
	6oOTHh71vcgdQV05oAg+Ws4qXOHDlcwlxrgC9NtkL0vvlAl3qrRdoy2WdS8JW1uKotWCPn7/r0O
	24JLfPfT22KOfolVvpitu30XbVGhMbt9fR0xg36wH0MtZoM541PjLWRkv44L/+RUQeY2Me+d2dF
	CrXNdWFtLnOBaLyS2E1skVGGJAigdxvE08NHFPzwTUIYQMQxK+wa90w8tUijNVes5xrRv1G/Js/
	YBtf2Z17YjpSDUaj8W9HO9OkEw0BvDlISKfHQhcF/RTOfDuhoj6AiMefECdXg0SsjwAmqtJFbwm
	T738KHu49pT1Ehvju7Bhm4Cv7oidKQl9gImHzXMaAZ598MiTJ0C/bAalkgXmnkjfgCpGU8O/7Fk
	8OSn76YzjY37rhEHrbVaFwFU1mFS7um2w1WlgLZva3HHmHaGuadYCi/4fWZKPv3M0LHUrE+JD+h
	1QgmDmIyoDvf5Oj+Om8kPGFmdO6XkRlkQ/pb0bGE7CjKUonfBqa6uXRc8jF2+dhoIldigjk=
X-Received: by 2002:a05:600c:4c29:b0:4bd:5d98:ad68 with SMTP id 5b1f17b1804b1-4bdccf5d1e3mr308991915e9.14.1798619000306;
        Wed, 30 Dec 2026 00:23:20 -0800 (PST)
Received: from 192.168.1.242 ([41.82.70.235])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm68697005f8f.58.2026.12.30.00.23.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 00:23:19 -0800 (PST)
From: Alassane Ndoye <aloutndoye.an@gmail.com>
To: akpm@linux-foundation.org,
	mhocko@suse.com
Cc: rientjes@google.com,
	shakeel.butt@linux.dev,
	hannes@cmpxchg.org,
	roman.gushchin@linux.dev,
	muchun.song@linux.dev,
	vvs@virtuozzo.com,
	linux-mm@kvack.org,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alassane Ndoye <aloutndoye.an@gmail.com>
Subject: [RFC PATCH] mm, oom: throttle page fault retries after a failed charge
Date: Wed, 30 Dec 2026 08:23:09 +0000
Message-ID: <20261230082309.51723-1-aloutndoye.an@gmail.com>
X-Mailer: git-send-email 2.54.0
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

A task that the OOM killer may not kill, for example one with
oom_score_adj set to -1000, can spin when its memory cgroup reaches
memory.max. The charge finds no eligible victim and fails, the fault
returns VM_FAULT_OOM, and pagefault_out_of_memory() returns to
userspace, which takes the same fault again. The task uses a full CPU
and fills the log with

  python3 invoked oom-killer: gfp_mask=0xcc0(GFP_KERNEL), order=0, oom_score_adj=-1000
  ...
  Out of memory and no killable processes...

until the limit is raised or something else frees memory.

Before commit a4ebf1b6ca1e ("memcg: prohibit unconditional exceeding the
limit of dying tasks"), such a charge was forced over the limit when the
OOM killer found no victim. That commit made it fail instead. Failing the
charge respects the limit, but nothing slows down the retry.

A task gets to the end of pagefault_out_of_memory() when an allocation
failed, it is not waiting for a cgroup v1 OOM and it has no fatal signal
pending. No locks are held there, and an immediate retry is unlikely to
do better. Sleep for 100 ms first, so that other tasks can free memory or
raise the limit. Account the sleep as a memory stall, as
__mem_cgroup_handle_over_high() does, to keep the task visible in
memory.pressure.

With one such task on a 2 CPU arm64 VM (medians of 5 runs):

                                     before      after
  CPU usage of the task              100.0%       0.5%
  oom events per second                8566         10
  raised limit to task exit           11 ms     116 ms

and with 8 such tasks:

  CPU usage of all tasks             102.1%       2.6%
  oom events per second                7553         80
  raised limit to last task exit      85 ms     157 ms

The cost is that a task can notice about 100 ms late that memory has
become available. Shorter sleeps scale poorly with the number of tasks:
with 8 tasks, a 10 ms sleep still used 23% of a CPU. Fatal signals end
the sleep early.

Fixes: a4ebf1b6ca1e ("memcg: prohibit unconditional exceeding the limit of dying tasks")
Closes: https://bugs.launchpad.net/ubuntu/+source/linux/+bug/2086198
Signed-off-by: Alassane Ndoye <aloutndoye.an@gmail.com>
---

Notes:
    This is my first kernel patch, so please point out anything I got wrong
    in the process as well as in the code.
    
    I am sending it as an RFC because of these questions:
    
     - Is pagefault_out_of_memory() the right place to throttle? It needs no
       new state and also covers cgroup v1. I first tried a flag in
       task_struct that was set only when the OOM scan found no victim. It
       touched six files, and that version slept outside psi_memstall, which
       hid the stuck task from memory.pressure.
    
     - Is HZ / 10 acceptable? Medians of 5 runs, CPU of all tasks:
    
         sleep       1 task    8 tasks
         none        100.0%     102.1%
         1 jiffy       4.5%      40.0%   (HZ=250)
         10 ms         2.5%      23.2%
         100 ms        0.5%       2.6%
    
     - The "Huh VM_FAULT_OOM leaked out" warning also fires in this case. I
       left it alone. Should it stay for a memcg with no eligible victim?
    
     - Should this go to stable? The commit in the Fixes tag was backported,
       for example to 5.10.80 and 5.15.3.
    
    I checked the Fixes tag by running the reproducer with a fixed limit of
    10M on v5.15 plus the first two patches of that series, with and without
    a4ebf1b6ca1e. Without it, the task finished in 3 of 3 runs and peaked at
    28-29M. With it, the task was still stuck after 5 seconds in 3 of 3 runs.
    
    To reproduce in a throwaway VM with cgroup v2, as root:
    
      cd /sys/fs/cgroup
      echo +memory > cgroup.subtree_control
      mkdir test && echo 10M > test/memory.max
      sh -c 'echo -1000 > /proc/self/oom_score_adj
             echo 0 > /sys/fs/cgroup/test/cgroup.procs
             exec python3 -c "b = b\"x\" * (40 << 20)"' &
      top    # python3 spins until test/memory.max is raised
    
    Testing, all in QEMU guests with small custom configs:
    
     - arm64: test_memcontrol passes 19/19 with and without the patch.
     - arm64 with lockdep, DEBUG_ATOMIC_SLEEP, PROVE_RCU and similar: no
       warnings. test_memcg_swap_max_peak always fails and test_memcg_low
       sometimes fails with that config, with and without the patch.
     - x86-64 under emulation: the reproducer drops from 99% to 3% CPU.
     - SIGKILL and an unhandled SIGTERM still end the task in about 2 ms or
       less.
    
    Not tested: real hardware, distribution configs and cgroup v1 at run time.
    The patch also applies to today's mm-unstable, mm-new and linux-next.

 mm/oom_kill.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/mm/oom_kill.c b/mm/oom_kill.c
index e025efb35..80630fbe6 100644
--- a/mm/oom_kill.c
+++ b/mm/oom_kill.c
@@ -45,6 +45,7 @@
 #include <linux/mmu_notifier.h>
 #include <linux/cred.h>
 #include <linux/nmi.h>
+#include <linux/psi.h>
 
 #include <asm/tlb.h>
 #include "internal.h"
@@ -1218,6 +1219,7 @@ void pagefault_out_of_memory(void)
 {
 	static DEFINE_RATELIMIT_STATE(pfoom_rs, DEFAULT_RATELIMIT_INTERVAL,
 				      DEFAULT_RATELIMIT_BURST);
+	unsigned long pflags;
 
 	if (mem_cgroup_oom_synchronize(true))
 		return;
@@ -1227,6 +1229,16 @@ void pagefault_out_of_memory(void)
 
 	if (__ratelimit(&pfoom_rs))
 		pr_warn("Huh VM_FAULT_OOM leaked out to the #PF handler. Retrying PF\n");
+
+	/*
+	 * Returning retries the fault. If the OOM killer found no eligible
+	 * victim in a memcg at its limit, nothing has freed any memory and
+	 * the retry fails the same way. No locks are held here, so give other
+	 * tasks some time to free memory or to raise the limit.
+	 */
+	psi_memstall_enter(&pflags);
+	schedule_timeout_killable(HZ / 10);
+	psi_memstall_leave(&pflags);
 }
 
 #ifdef CONFIG_MMU

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.54.0 (Apple Git-157)

