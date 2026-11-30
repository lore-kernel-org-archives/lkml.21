Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796005832;
	b=qMi0ni4EJ1uqKexEUO17gcERA5HOcEOVGvq1xsRFPrQGlqw6TT3Q8spC5F9MgmZ8V2B4
	 fVjObaxcsioYhJFK6js3ERz0GOz31zHtEHa6nphK0lh2BW9/+vZQZlSFyGrUTJP/yj2tz
	 ZSjoNqh06AobJASk3Ce+8szHg5sLEtESj0TT7uM1mOABpgT6U5vL60c9xBO5QqvkZKfJm
	 s+4MjCLs6prSQaBarqdXFVwOMzrm9wZbLCSvYECezDUBQWnBxfIGD+1BknRwtG/tfDyGG
	 5G/WLGsYYGDxzGvgJBXfOzo5Z6YVdgfJ7VYw1ErRr+iNvl1xN1UG0+qHhISDUwXJk0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796005832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=csoNd3S5tn8gGsHcMOkvk1N3Xrdx6Zc1j9E2v+QAfEs=;
	b=ZD+dAi90lhUGQrSFQD17YgAfxxjaL4Nj4a9KPhy6U/FP2rrq7VVXNZ+cgLh5tLLBDFhm
	 6XEgGjBrMz+ZTlcbXx0nhtgZPyzjFjR8nOYZgsZyqHJvI2KjXUNHLw1T60jspMuWHaU7l
	 R1rzM+iUGjcUjzbcqaBPR7mbl7cj8/pj/oyVrd4jnI92IUFphJM8fCTvb18AgSIgMrsC8
	 igL7HKKSrzgL0HAeqfs/Q+Cdyeej+uA0jz3vsLO0h3eExBS/jhje4RY2pBpK6bbTLwx3J
	 4XnJCsjc1dHzAY4nNVGD/tR023m3vTHhm7jGkNRpBJdEOjBg7rYgpiC3Y69fwHkBQAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=MD7CptDG;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C2C4606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:30:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C2C4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=MD7CptDG
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b487f44ee0so4372001a91.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 18:30:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796005832; x=1796610632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=csoNd3S5tn8gGsHcMOkvk1N3Xrdx6Zc1j9E2v+QAfEs=;
        b=MD7CptDGyByR6VCD29kmDKRyCCQzlJ9lXZsh2GbHw1BofOdbvArB5CP9vsgM03BuSY
         COot6Oyzah1i81ImBEjxdvIy0HFTnzvKaE9beNMRgyZi4tUDk081HUleT9gzBAnPrs2y
         PPnZT2KsfFGGBVpiX8qCh3vNowwFeIInAsrrJbdK/FjFQqc/eWhRB51o5+XewaeIt5Dd
         Ar8rFSdL2pqfek7VHjALrthtAXMk7AqdXm/LUb4vtGbtf2RWmZxhX2s+PMsYNB0xJQSY
         f4g2S8x7y84qNtmyZHTfPOYEOPmG3P0KCccmFkbeSfBeRvIiQbCjnrwlz+VqyjIcjTXu
         MKJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796005832; x=1796610632;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=csoNd3S5tn8gGsHcMOkvk1N3Xrdx6Zc1j9E2v+QAfEs=;
        b=Fruize+Aj4z/ihmK182UD82OcCpoHCjWV9azfkh9EwOUuMk8Es6Uui7mDzoDpubsqP
         MrjyOpZtizIMs4jR8HVyT3GmkJ2TjMrPA1Sylr/J1I6W4LCuSSXaIHMQTWhPodVXA7TW
         pRoogtR39ophmAFUT5m6/99ecPJ0wqjvJP4ZI/oL6o9kdaEqLtBkEWsgNtDAGvKjllBF
         c9VmHDcLSQRc8W6zCZBQ5GB0DHIrxVWDG+0A07ASYDqdABFtgWquDou320W4AqxB8eqS
         cnuBgdIR4W1Bj8ERVYtUB6wkF4EP7CcczNTKaplT1z58OWvuqBFcbGyqhyw6RVlb1wmT
         apQw==
X-Forwarded-Encrypted: i=1; AL+hErEjfeQaxIorqBid1KOSqrfB6oQeFg4nTQ/N5lupCsDJLZ3BEuSV/NpTLzpm2ihFFmMN3U1ji2RK0wMRp0A=@vger.kernel.org
X-Gm-Message-State: APuU4Z8xuEicJmSb+89zkugCBxAqnITB0LuMyakJ5rTrhjX9kPjGpmpx
	fWED0Dl0fwzntl1oZq1CqbtXdqf3nB9cdg4gd8evZscTGOdefXRcV9bR1/Lo0NfHHPU=
X-Gm-Gg: AZFdTZeYxM9VwiyCBY4djYhbFhlEXWQZKXE+f0gAt6VlccbQoQng3y/m7MMAXYz1/dK
	5q8N/ztAKsG8LeIqajQ9erN/bkIV618TxPZcz7TtFBnzrG7Kd6Dg5zVMgSo5eCzplv+agALHLeI
	lg4vhEvFH4fistp0dHpZYIVq2DCDU/HUwQxxRTJk0+ZhcNj7mceeGRv9yLuNsJCYrbSDto/HdFu
	D0HEd281cPsFWekkKZCKODrfKjMFqcSk14n0QtPR2aVkOrpyndMImOHb5rFgowZZeOPySyqSI1i
	RNsCtJWYKCJIjgE1+QZtWB7WCj5abvg6/17Aj0pDgCIAJOXS8QXuBsQjRvHioFg0Ctm0y/Hz25s
	66TcCALX46cLxVKeHIktieUfEaaxfj+Pxp+OWTCFiaTVIMOGMcrCvbvenNcFq7D8/cZAT5INNsw
	NEbrfNZWR7mbx5Ar/YvyU0EOCNwp2R1tquhJ3Z3Y8uBCFNyElDbBlFHLJNWFDAnLzkX1XTKy6wO
	wEka+xFCW3bDj1VbbAKfu0COqsg7ERSnNiVnlKEYkyjydLGjm0N46WVvvu/mGqJumG4xH4VX8zn
	kzHCgmlBdH116/7j1E/m3n/6mTiObP+D/wtGtrl2xQHQV9Hz5J3qIKSCmFnA0pGTC6Vu
X-Received: by 2002:a17:90b:5109:b0:3b1:82fb:7e03 with SMTP id 98e67ed59e1d1-3b41c9b25a2mr34025499a91.11.1796005831567;
        Sun, 29 Nov 2026 18:30:31 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.228])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm37055744a91.0.2026.11.29.18.30.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 18:30:31 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: tony.luck@intel.com,
	reinette.chatre@intel.com,
	ben.horgan@arm.com,
	Dave.Martin@arm.com,
	james.morse@arm.com,
	babu.moger@amd.com,
	fustini@kernel.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	fenghuay@nvidia.com,
	shuah@kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-doc@vger.kernel.org
Cc: Yunhui Cui <cuiyunhui@bytedance.com>
Subject: [RFC PATCH 03/13] resctrl: Add a release hook before logical control ID reuse
Date: Mon, 30 Nov 2026 10:29:19 +0800
Message-Id: <20261130022929.71748-4-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261130022929.71748-1-cuiyunhui@bytedance.com>
References: <20261130022929.71748-1-cuiyunhui@bytedance.com>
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

A logical control ID may be reused after its group is removed, but any
remaining controller mapping would make the new group select the old
policy. Add a release hook after tasks and CPUs leave the group and
before the logical ID is freed. If release fails, keep the group and ID
for retry; apply the same rule to failed group creation by quarantining
an ID whose entries cannot be released.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/x86/kernel/cpu/resctrl/ctrlmondata.c |  5 +++++
 drivers/resctrl/mpam_resctrl.c            |  5 +++++
 fs/resctrl/rdtgroup.c                     | 16 ++++++++++++++--
 include/linux/resctrl.h                   |  3 +++
 4 files changed, 27 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kernel/cpu/resctrl/ctrlmondata.c b/arch/x86/kernel/cpu/resctrl/ctrlmondata.c
index f6ecbf10ca700..4635069df6174 100644
--- a/arch/x86/kernel/cpu/resctrl/ctrlmondata.c
+++ b/arch/x86/kernel/cpu/resctrl/ctrlmondata.c
@@ -118,6 +118,11 @@ void resctrl_arch_abort_ctrl_update(u32 logical_ctrl_id)
 {
 }
 
+int resctrl_arch_release_ctrl_entries(u32 logical_ctrl_id)
+{
+	return 0;
+}
+
 u32 resctrl_arch_get_config(struct rdt_resource *r, struct rdt_ctrl_domain *d,
 			    u32 closid, enum resctrl_conf_type type)
 {
diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index 9d34b1c214d32..72b4f2b2e4b6e 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -1562,6 +1562,11 @@ void resctrl_arch_abort_ctrl_update(u32 logical_ctrl_id)
 {
 }
 
+int resctrl_arch_release_ctrl_entries(u32 logical_ctrl_id)
+{
+	return 0;
+}
+
 void resctrl_arch_reset_all_ctrls(struct rdt_resource *r)
 {
 	struct mpam_resctrl_res *res;
diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index caa9fe68308e5..30dfdc1edbf00 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -4125,7 +4125,11 @@ static int rdtgroup_mkdir_ctrl_mon(struct kernfs_node *parent_kn,
 out_rmid_free:
 	mkdir_rdt_prepare_rmid_free(rdtgrp);
 out_closid_free:
-	closid_free(closid);
+	if (resctrl_arch_release_ctrl_entries(closid))
+		rdt_last_cmd_printf("Control ID %u quarantined after failed creation\n",
+				    closid);
+	else
+		closid_free(closid);
 out_common_fail:
 	mkdir_rdt_prepare_clean(rdtgrp);
 out_unlock:
@@ -4209,7 +4213,7 @@ static int rdtgroup_ctrl_remove(struct rdtgroup *rdtgrp)
 static int rdtgroup_rmdir_ctrl(struct rdtgroup *rdtgrp, cpumask_var_t tmpmask)
 {
 	u32 closid, rmid;
-	int cpu;
+	int cpu, ret;
 
 	/* Give any tasks back to the default group */
 	rdt_move_group_tasks(rdtgrp, &rdtgroup_default, tmpmask);
@@ -4231,6 +4235,14 @@ static int rdtgroup_rmdir_ctrl(struct rdtgroup *rdtgrp, cpumask_var_t tmpmask)
 	cpumask_or(tmpmask, tmpmask, &rdtgrp->cpu_mask);
 	update_closid_rmid(tmpmask, NULL);
 
+	ret = resctrl_arch_release_ctrl_entries(rdtgrp->closid);
+	cpumask_clear(&rdtgrp->cpu_mask);
+	if (ret) {
+		rdt_last_cmd_printf("Failed to release control ID %u: %d\n",
+				    rdtgrp->closid, ret);
+		return ret;
+	}
+
 	rdtgroup_unassign_cntrs(rdtgrp);
 
 	free_rmid(rdtgrp->closid, rdtgrp->mon.rmid);
diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
index db6558a8f47eb..495acf2f83ce6 100644
--- a/include/linux/resctrl.h
+++ b/include/linux/resctrl.h
@@ -424,6 +424,9 @@ int resctrl_arch_commit_ctrl_update(u32 logical_ctrl_id);
 
 void resctrl_arch_abort_ctrl_update(u32 logical_ctrl_id);
 
+/* Retire entries before ID reuse; partial cleanup must be retryable. */
+int resctrl_arch_release_ctrl_entries(u32 logical_ctrl_id);
+
 bool resctrl_enable_mon_event(enum resctrl_event_id eventid, bool any_cpu,
 			      unsigned int binary_bits, void *arch_priv);
 
-- 
2.39.2 (Apple Git-143)

