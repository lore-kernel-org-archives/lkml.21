Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205305;
	b=jiTlV5POCP7l18Y4fqxP31MmYzubHayOraf62NMUCJGtgJ8WVJC+XP/9vLVQiQgDUv/1
	 +xNpBsv1FIo/wQvuLN/+FIJRE5m9v487rqtXF17LrDbnHZtx7aQz7LNAGC/XuacbeXSrP
	 QPCrCBuutcVycuZhO3q+L4cHN/LfXNPwGNswcdwkt3LgdMEvTnDDycLYA6dmFMPZVLbQE
	 3TaanOmMAl2le+wI5SiF6tXZ7WV0Y9XdEhcSe1tnhVtvpaJi36kPyXzEkQdluZgjF8G3s
	 lYjEq0NFPkpAODJbGn4AQDEqvEVikAM6RRhyvW8egqBDzD97b5ZQXdaDxqEmaOWHdoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205305;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=X1fY/WMsAMdJB4sclcl34yK/gZH5heCPExJFmYowsuA=;
	b=A4GsRfElKqOStw/DwR2e3gDvr6ST8oKcz5mtA0V0WaPI9+zKG0DU/396gmzisnxaLord
	 BXyCohNqsZk6h8JeKsADabq8xPNq87tLyBy8qbk5h9YLaorcOlCNJ6tm4mubIlBVVP08K
	 HwYIrUT1O09lQN7tK+0KU2y2tFlA/tVU/7oHF+7pq0Y9UTBbliPiLMaA2iF/LgCZLJonY
	 q/fismxuR1TUC2PvNGKKYabslBjqBznhksDzJqB2cnsSNqpKpttbLJyMMAl22yChzKqas
	 5+aGG8iv1CAccZfwZ7zF2FALcTVTc51+DpDO0piSuth+ewvBBu+3bJ3C78mOXaXCr8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1290E60A2611
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:55:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1290E60A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so8164964f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 01:55:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205303; x=1796810103;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X1fY/WMsAMdJB4sclcl34yK/gZH5heCPExJFmYowsuA=;
        b=o8s3uPksbkd6Du8J8p4CTKq5biDMTDt0TxKNuyra1gTl8Fvn6BrHV56GbLcbVH0xCA
         feUM5DmHQHJVYX6JX0CuRbMbngqoK55JPG1cNx1DWrKHFnyA8+pq82QossmI5BF+HzjD
         ZSIQ5vHrLdncH3UPwkQenzZtKaeDrjOybILRwEM5IcV8TvN8AUVht01oj4RnNt/Q+mxn
         7mPyjZld+DNi2fZ9zDqyax2TvmokL8uK45xxS8g6OhdLjZvWuEFYDXFWAYyNFlIr6iE5
         7zfzwAI5sjLdkWyJ4JijTDIzEZFZsTVTtFiFDj3FESSiAWhSuyMbfc9kmBP+KDAa2WIe
         OdHw==
X-Forwarded-Encrypted: i=1; AL+hErHsSuHho7Q6EvShKUry2+Mxxgz5UUOp9yRN9qwFc24HwzaMgMovVVo7QBmYEBsJUYNI3nnmkICtH1Bej6k=@vger.kernel.org
X-Gm-Message-State: APuU4Z/DoruKg4xOvS0XrqdpQ4dGFl8NdAdhcA4H9sPbhsCUG3ATBjwy
	IBnziMYaOsqH0+3Y7fE5te2jb/M+loeGm5fSCTrSbXsj5Y7AKWRSFddV
X-Gm-Gg: AZFdTZfJJcLr9JlHaoafynuAfpsBimznqGif+Te4Tql/EzVFDQE6DtIOeCutYYE8FxG
	LvnolBkQw81Qzy2lxoUWMGM/5bQdjtGlctXs+STvhwxbp9taZw6rjmt21Dq/hGo+ohDaM7ac03v
	KsaFEMdIvjRWOUw+muj4B555sv/L74GT72OpFV9RX6V0U98r3t/952+26Fau5lzyPS705sgbD0W
	W0LYp9mE/JbFMy72gD/lbzXjv49ycKmCn4XTlypqvDfbSDeVBdPIFLFA+BBfi6dGsAilwvHP9AD
	HZJee8ThskNDFMmW3GSaw0hwsHqWNxcecAQeHgkgXezBiZHL1GE+VhWhzA9X6OvDfFQs1Q/bwB7
	gyP8XZx8iVQ9hr1oStLpEN5PtUWhc2e8S93B7YN/wvq+vM6c3GTP869OTNK6siehFHR1zvLq8Xk
	WQ06AR2DvX3K3hszoXbCVzqBJl+BLbxezENDHMau3t6JJX8tk8S+dXLrxLpCBm9xUeLqFfP+KpE
	Xzr+1AFhat/kJvbtMuVQK/zRjn5opdDA1Bd+ztAbn2NRiDeXPCoxtXHz3x4ZPNK1A6FOdI5k0/V
	wVTHEG/I8bsTtc0qaRlMm1kaum5eTc9SICvs6xn2AjpgY9LfbVQ2zVPWiNWQ
X-Received: by 2002:a05:600c:8b76:b0:4bb:b796:66f8 with SMTP id 5b1f17b1804b1-4bbb7966874mr291580505e9.21.1796205303470;
        Wed, 02 Dec 2026 01:55:03 -0800 (PST)
Received: from tiehlicka (nat2.prg.suse.com. [195.250.132.146])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm1148433885e9.12.2026.12.02.01.55.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:55:03 -0800 (PST)
From: Michal Hocko <mhocko@kernel.org>
To: David Hildenbrand <david@kernel.org>
Cc: David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	mhocko@suse.com,
	Andrew Morton <akpm@linux-foundation.org>,
	<linux-mm@kvack.org>,
	LKML <linux-kernel@vger.kernel.org>,
	Chris Mason <mason@kernel.org>
Subject: [PATCH 10/10] memcg: wake v1 OOM lock contenders on unlock
Date: Wed,  2 Dec 2026 10:54:03 +0100
Message-ID: <20261202095450.296675-11-mhocko@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202095450.296675-1-mhocko@kernel.org>
References: <20261202095450.296675-1-mhocko@kernel.org>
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

From: Chris Mason <mason@kernel.org>

With the OOM killer disabled in a cgroup v1 memcg, a lost wakeup can
leave a task that contends for the memcg OOM lock asleep indefinitely in
mem_cgroup_oom_synchronize(), with no OOM notification sent for it.

Only the task that wins mem_cgroup_oom_trylock() notifies userspace. A
task that loses the trylock sleeps without a notification of its own, so
the holder has to wake it when the lock is dropped. Commit 18b1d18bc2bd
("memcg, oom: remove explicit wakeup in mem_cgroup_oom_synchronize()")
removed that wakeup, because userspace triggers one. But userspace
answers the holder's notification, and its wakeup only reaches the tasks
that are on memcg_oom_waitq at that time:

    holder A                      contender B
    ========                      ===========
    mem_cgroup_oom_trylock()
    mem_cgroup_oom_notify()
    schedule()
                                  try_charge_memcg() fails
    woken by memcg1_oom_recover()
                                  prepare_to_wait()
                                  mem_cgroup_oom_trylock() fails
                                  schedule()
    mem_cgroup_oom_unlock()

The lock covers a subtree, so the holder can also be at an ancestor of
the contender's memcg: another waiter, or the OOM killer in the charge
path, where memcg1_oom_finish() drops the lock without a wakeup as well.
The contender can then sleep on while its memcg is still at the limit,
again without a notification of its own.

The fix used here is to wake the contenders from the unlock itself, so
that every path that drops the memcg OOM lock wakes them.

Userspace can get one more OOM notification after the holder has left,
if the memcg is still at its limit. An OOM kill in the charge path that
held the lock now also walks memcg_oom_waitq, which holds the waiters of
all memcgs, and is empty on cgroup v2.

Fixes: 18b1d18bc2bd ("memcg, oom: remove explicit wakeup in mem_cgroup_oom_synchronize()")
Signed-off-by: Chris Mason <mason@kernel.org>
Acked-by: Michal Hocko <mhocko@suse.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/memcontrol-v1.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/mm/memcontrol-v1.c b/mm/memcontrol-v1.c
index f2391eea4e0d..bb850d1f0092 100644
--- a/mm/memcontrol-v1.c
+++ b/mm/memcontrol-v1.c
@@ -81,6 +81,7 @@ static struct lockdep_map memcg_oom_lock_dep_map = {
 #endif
 
 DEFINE_SPINLOCK(memcg_oom_lock);
+static DECLARE_WAIT_QUEUE_HEAD(memcg_oom_waitq);
 
 static u64 mem_cgroup_move_charge_read(struct cgroup_subsys_state *css,
 				struct cftype *cft)
@@ -958,6 +959,12 @@ static void mem_cgroup_oom_unlock(struct mem_cgroup *memcg)
 	for_each_mem_cgroup_tree(iter, memcg)
 		iter->oom_lock = false;
 	spin_unlock(&memcg_oom_lock);
+
+	/*
+	 * A task that lost the trylock sleeps without a notification of its
+	 * own, so nothing but the unlock is sure to wake it.
+	 */
+	__wake_up(&memcg_oom_waitq, TASK_NORMAL, 0, memcg);
 }
 
 static void mem_cgroup_mark_under_oom(struct mem_cgroup *memcg)
@@ -985,8 +992,6 @@ static void mem_cgroup_unmark_under_oom(struct mem_cgroup *memcg)
 	spin_unlock(&memcg_oom_lock);
 }
 
-static DECLARE_WAIT_QUEUE_HEAD(memcg_oom_waitq);
-
 struct oom_wait_info {
 	struct mem_cgroup *memcg;
 	wait_queue_entry_t	wait;
-- 
2.56.1

