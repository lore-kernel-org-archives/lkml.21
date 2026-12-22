Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907885;
	b=wf9RB2MdZs+bmsftut00IYDBSYnvmw7tvND//8RifrkMv+vxPENdwi7ChEjmjfYChuuJ
	 P1QWzb8SnLOalWHmx9iCiSML8wsE2ESUtXqqEUfc63J8sfrYgdTxFku4XsCn0L7+aZMpT
	 Ehem842rm1bPkpt94u5U+omcMBb9KvNA7RWrJpBkvEmSzcCUNLjWejckb5gX/miqqTqEv
	 Ua6VMPBGWz31xGsNdBfAQAwQuZqSgRTCs6DhEiEcnn69GT3mFKmWPQzjWBNOQ4zVZvZoF
	 EU5EIN2hL/btNvkiHmUNA7NzrCu5V8udmHoMAjgm6XXl8w/EnaNLa1CwSa0vo0Zok9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+6w8LCelVVX5A3xSY148+KnSRUHcnh8iExgM93pT+gk=;
	b=yLubIqjsBtPFbR9lEcJqpIE8WheOOZOL+xkSOIXR6zToQvOLKPp0oRRm+MaGJ7R04KSW
	 YMTJnIL7ESVNwatoC4kb/qRxlh3WmHGaZffhNP0AjIur+6gsjUe0ElDOVjfbNwmfZtIiR
	 piLQrXM21mjBEdtNS2dNCGtu6DRk1rB2aXbts4iydnVIZzuzD5vi+/Lv1DS5vHacsZLlt
	 ukw927sHHOjDgTVYZSs28rYnyfg/sJZdY59mkuAnUMRdNvDeRAeu4OFVY6uUDTsj2r112
	 kS7NjkV7QrSaemgPhbY3c14jNB5wPuc9113ozQAEcsFfTlJXu58VvGHBjTCy7z1uLWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y0Kxkw9d;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14A7B606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:51:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14A7B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y0Kxkw9d
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso230489b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:51:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797907884; x=1798512684; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+6w8LCelVVX5A3xSY148+KnSRUHcnh8iExgM93pT+gk=;
        b=Y0Kxkw9dc9VST6NGhxD5h7DqRxB44/F/OwT+/sA8fwyHhhUwkpXlYdJhUgt7zgudZY
         EiGqfVT1ubsYNu1PDUjwmUaaZXmmlaWFG/6C2HMIW7+q3/eI+a7KHloY69yqnBWd+e2f
         TofAe2Ceab0wFqFDF0WdxI6nRnA5vFoUVahAhhXmIFo8nk/+6W3mOw72C7jE0iTHsBuk
         AhagI74DbcJedzKKEQF+QsivGldHpp4I/i28d3t1/fHHo2CHCxDK5ECTTuvaL0geXLeP
         /AoW05X/Fwa6zRKKZmaZ3Urr2t/B05ithbCYDtIHM1mtM8tk9Fe0MoTjowo1QakKZ/nR
         p7qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907884; x=1798512684;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+6w8LCelVVX5A3xSY148+KnSRUHcnh8iExgM93pT+gk=;
        b=JlIlg4IAQInPCGrfLB8W2PDpyb8J/NhUD17rvIM5CYojrH4/xijVyHOOZald2D12cL
         4OFWSD6lN2VyXOgFIQKGIm1bD6MsBlqRXaAx1sYOghApgPwKOrPWnsuhBq+i5f+HYT+z
         JNYE25BjSADaKRtPeatrkS9ZXMymWJ04JGG7wEh8J1X2o56qYNU964wcJ7kWEIYBlZDi
         Lo/FyYSpynnAg3kDDDYhict/SeJ/nQ5xOsNvytzov6fMwWNT6PsN7FtE6JZMnl2s8g+I
         VNf/fyL5PA/EmOMSPFirGDBd23zl77oo9xYlxegXQ7Q/qP0qcszUSdIMuW5wthBM7wwT
         S6sw==
X-Gm-Message-State: AB4q+uGicqmxqu4SthylD4qEpKR50H40GCaQodE5jEnVsBP6iyTfTg0r
	kXH4SmGvz8J9Tfo0uC7rElxFcHo5Gy4kPmDvLKpmk3cyBt1DMdLXCLrR
X-Gm-Gg: AZFdTZfa5wUkeFH5BFqLsOBtqs1GethoKEL3Lbun0QXkBUfJmf7iUqtpvAM8xehz9Ou
	wUOOUEhXb5o5kLvziF0fhaY7AoROz1gmaXoZNjQGH/F4dmLh/EPPEGnqQVbVsoqZpGCEYKu6lqO
	+LiAtjMFUTtvLA5MADJXhkx4OuhIT3X57lRGjFUrdj669udVWx9t8H+Ouo5L+YyW5a86KYFqsxP
	Q4JiMpuITys3njLqYcKC01Cl7Vl/JHVfKS28sHQ6dqKXVj5d9BUQi6BQ2XVn47rDhX8ix1bmqfb
	ipDBb33mACaedjyONZVi58nmtkVfQfgP9qRo0JF7raQkO1IywvaW4R4eQJGGCALNznFrvTH+x4+
	E9U7LorIw6Bdedx90iAAvvrvlHaJWBuPfWt0xgVmD07csrjlzLgbVhpAiGrTqkeBVuwUDIs8WQz
	lWofuewzDtfzwKItOF1VVdRrsK3psiejPLRBz2hdkmjMXsJGJa9/CnfJdNThXItWektJdHr5kwy
	4q7ZJ+YR/LnVaRd3dn2SpAsDLJbX3UNlop6NfeabSaB0yB5d9Ubo2vFBNS53CLBwkIt1EUX+gBy
	2rRr5O21qDL0YqZ77bFSPQF6cjlt6dkmbjRA4wtrtQBE3OPObbcXOKunTXcCpYhcIrGvdQsBhGP
	mMuFDEX6s1STlZaRYNh3TFhO1kPqu
X-Received: by 2002:a05:6a00:4144:b0:899:67fe:3c52 with SMTP id d2e1a72fcca58-8f274c6bb79mr543592b3a.15.1797907884283;
        Mon, 21 Dec 2026 18:51:24 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm7006605b3a.37.2026.12.21.18.51.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 18:51:24 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Kairui Song <kasong@tencent.com>,
	Jihan LIN <linjh22s@gmail.com>,
	Kunwu Chan <kunwu.chan@linux.dev>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	linux-hardening@vger.kernel.org
Subject: [PATCH v6 03/15] mm/swap: extract swap_device_enable() and swap_device_disable()
Date: Tue, 22 Dec 2026 10:50:43 +0800
Message-ID: <20261222102026.16f384397572-4-lianux.mm@gmail.com>
In-Reply-To: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
References: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

From: Kairui Song <kasong@tencent.com>

Introduce swap_device_enable() and swap_device_disable().

Both swapon and a failed swapoff make the device writable. Resurrect
si->users in swapon before calling the common helper. On rollback the
reference is still live because try_to_unuse() failed before
percpu_ref_kill().

Preserve the existing swap_lock critical section across mapping lookup,
hibernation checks and the disable transition. Drain cluster allocators
after dropping swap_lock, retaining the device-identity protection
without holding swap_lock over all cluster locks.

Keep the existing cleanup path for the temporary file opened by
swapoff. As Chris Li suggested, leave the locking changes for a
separate patch.

No functional change.

Suggested-by: Chris Li <chrisl@kernel.org>
Signed-off-by: Kairui Song <kasong@tencent.com>
Co-developed-by: Lian Wang <lianux.mm@gmail.com>
Signed-off-by: Lian Wang <lianux.mm@gmail.com>
---
 mm/swapfile.c | 147 ++++++++++++++++++++++----------------------------
 1 file changed, 63 insertions(+), 84 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 940ec5e4ef9a..ad694890359c 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -1415,14 +1415,7 @@ static bool get_swap_device_info(struct swap_info_struct *si)
 {
 	if (!percpu_ref_tryget_live(&si->users))
 		return false;
-	/*
-	 * Guarantee the si->users are checked before accessing other
-	 * fields of swap_info_struct, and si->flags (SWP_WRITEOK) is
-	 * up to dated.
-	 *
-	 * Paired with the spin_unlock() after setup_swap_info() in
-	 * enable_swap_info(), and smp_wmb() in swapoff.
-	 */
+	/* Order the live reference check before subsequent loads from si. */
 	smp_rmb();
 	return true;
 }
@@ -3141,58 +3134,79 @@ static int setup_swap_extents(struct swap_info_struct *sis,
 	return generic_swapfile_activate(sis, swap_file, span);
 }
 
-static void _enable_swap_info(struct swap_info_struct *si)
+/*
+ * Mark a fully initialized swap device writable and expose it to the
+ * allocator. si->users must already be live.
+ */
+static void swap_device_enable(struct swap_info_struct *si)
 {
+	spin_lock(&swap_lock);
+	spin_lock(&si->lock);
 	atomic_long_add(si->pages, &nr_swap_pages);
 	total_swap_pages += si->pages;
-
-	assert_spin_locked(&swap_lock);
-
 	plist_add(&si->list, &swap_active_head);
-
 	/* Add back to available list */
 	add_to_avail_list(si, true);
-}
-
-/*
- * Called after the swap device is ready, resurrect its percpu ref, it's now
- * safe to reference it. Add it to the list to expose it to the allocator.
- */
-static void enable_swap_info(struct swap_info_struct *si)
-{
-	percpu_ref_resurrect(&si->users);
-	spin_lock(&swap_lock);
-	spin_lock(&si->lock);
-	_enable_swap_info(si);
 	spin_unlock(&si->lock);
 	spin_unlock(&swap_lock);
 }
 
-static void reinsert_swap_info(struct swap_info_struct *si)
+static int swap_device_disable(struct address_space *mapping,
+			       struct swap_info_struct **swap_info)
 {
+	struct swap_info_struct *si;
+	struct swap_cluster_info *ci;
+	unsigned long offset, end;
+	int err = -EINVAL;
+
 	spin_lock(&swap_lock);
+	plist_for_each_entry(si, &swap_active_head, list) {
+		if ((si->flags & SWP_WRITEOK) &&
+		    si->swap_file->f_mapping == mapping) {
+			err = 0;
+			break;
+		}
+	}
+	if (err)
+		goto unlock;
+
+	/* Refuse swapoff while the device is pinned for hibernation */
+	if (si->flags & SWP_HIBERNATION) {
+		err = -EBUSY;
+		goto unlock;
+	}
+
+	if (security_vm_enough_memory_mm(current->mm, si->pages)) {
+		err = -ENOMEM;
+		goto unlock;
+	}
+	vm_unacct_memory(si->pages);
+
 	spin_lock(&si->lock);
-	_enable_swap_info(si);
+	del_from_avail_list(si, true);
+	plist_del(&si->list, &swap_active_head);
+	atomic_long_sub(si->pages, &nr_swap_pages);
+	total_swap_pages -= si->pages;
 	spin_unlock(&si->lock);
-	spin_unlock(&swap_lock);
-}
 
-/*
- * Called after clearing SWP_WRITEOK, ensures cluster_alloc_range
- * see the updated flags, so there will be no more allocations.
- */
-static void wait_for_allocation(struct swap_info_struct *si)
-{
-	unsigned long offset;
-	unsigned long end = ALIGN(si->max, SWAPFILE_CLUSTER);
-	struct swap_cluster_info *ci;
+	end = ALIGN(si->max, SWAPFILE_CLUSTER);
+unlock:
+	spin_unlock(&swap_lock);
+	if (err)
+		return err;
 
+	/*
+	 * Called after clearing SWP_WRITEOK, ensures cluster_alloc_range
+	 * sees the updated flags, so there will be no more allocations.
+	 */
 	BUG_ON(si->flags & SWP_WRITEOK);
-
 	for (offset = 0; offset < end; offset += SWAPFILE_CLUSTER) {
 		ci = swap_cluster_lock(si, offset);
 		swap_cluster_unlock(ci);
 	}
+
+	*swap_info = si;
+	return 0;
 }
 
 static void free_swap_cluster_info(struct swap_cluster_info *cluster_info,
@@ -3246,7 +3260,7 @@ SYSCALL_DEFINE1(swapoff, const char __user *, specialfile)
 	struct address_space *mapping;
 	struct inode *inode;
 	unsigned int maxpages;
-	int err, found = 0;
+	int err;
 
 	if (!capable(CAP_SYS_ADMIN))
 		return -EPERM;
@@ -3259,52 +3273,17 @@ SYSCALL_DEFINE1(swapoff, const char __user *, specialfile)
 		return PTR_ERR(victim);
 
 	mapping = victim->f_mapping;
-	spin_lock(&swap_lock);
-	plist_for_each_entry(p, &swap_active_head, list) {
-		if (p->flags & SWP_WRITEOK) {
-			if (p->swap_file->f_mapping == mapping) {
-				found = 1;
-				break;
-			}
-		}
-	}
-	if (!found) {
-		err = -EINVAL;
-		spin_unlock(&swap_lock);
-		goto out_dput;
-	}
-
-	/* Refuse swapoff while the device is pinned for hibernation */
-	if (p->flags & SWP_HIBERNATION) {
-		err = -EBUSY;
-		spin_unlock(&swap_lock);
-		goto out_dput;
-	}
-
-	if (!security_vm_enough_memory_mm(current->mm, p->pages))
-		vm_unacct_memory(p->pages);
-	else {
-		err = -ENOMEM;
-		spin_unlock(&swap_lock);
+	err = swap_device_disable(mapping, &p);
+	if (err)
 		goto out_dput;
-	}
-	spin_lock(&p->lock);
-	del_from_avail_list(p, true);
-	plist_del(&p->list, &swap_active_head);
-	atomic_long_sub(p->pages, &nr_swap_pages);
-	total_swap_pages -= p->pages;
-	spin_unlock(&p->lock);
-	spin_unlock(&swap_lock);
-
-	wait_for_allocation(p);
 
 	set_current_oom_origin();
 	err = try_to_unuse(p->type);
 	clear_current_oom_origin();
 
 	if (err) {
-		/* re-insert swap space back into swap_list */
-		reinsert_swap_info(p);
+		/* Re-enable the device. p->users is still live. */
+		swap_device_enable(p);
 		goto out_dput;
 	}
 
@@ -3791,9 +3770,8 @@ SYSCALL_DEFINE2(swapon, const char __user *, specialfile, int, swap_flags)
 		return -EPERM;
 
 	/*
-	 * Allocate or reuse existing !SWP_USED swap_info. The returned
-	 * si will stay in a dying status, so nothing will access its content
-	 * until enable_swap_info resurrects its percpu ref and expose it.
+	 * Allocate or reuse a swap descriptor. Keep its percpu ref dead
+	 * until the device is fully initialized.
 	 */
 	si = alloc_swap_info();
 	if (IS_ERR(si))
@@ -3960,8 +3938,9 @@ SYSCALL_DEFINE2(swapon, const char __user *, specialfile, int, swap_flags)
 	si->avail_list.prio = -si->prio;
 	si->swap_file = swap_file;
 
-	/* Sets SWP_WRITEOK, resurrect the percpu ref, expose the swap device */
-	enable_swap_info(si);
+	/* Make the reference live before exposing the writable device. */
+	percpu_ref_resurrect(&si->users);
+	swap_device_enable(si);
 
 	pr_info("Adding %luk swap on %s.  Priority:%d extents:%d across:%lluk %s%s%s%s\n",
 		K((unsigned long)si->pages), name->name, si->prio, nr_extents,

