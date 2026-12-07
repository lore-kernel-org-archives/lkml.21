Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663676;
	b=YetlxhZCTNuSpYuPf5cfAKFa+VHJmfNjImxWVroZ8gnWcLGCW82CsHkGKH07x+VuW6kw
	 Ya0S4y9bJprc+xv3FoUqMcwtlZW9RY5DgKEMY5I6eUiPtdq6I6vf/lgwT0ycvmpkevVJC
	 Wixco1RM3QFju6ZMgVNfYfupg/iL2T0pQJ8Fy5iFiDGw4jdlP8Jg9Nly2fZLQJ6CGdXBk
	 bpRM4RauBrYS9OHxqvMUlKWs8WjdDm48zciuJVSgsp9X8xdm419PH94yRHaZElhO1bCRr
	 8XMTi+KEas+9VW5kI9vntawvyLIjzjOS8DvPxVuS3pZ/71F/qz88AGijJ/j71XQpzrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663676;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=I1orW2wAn4ggT0jOA2F+jMyh5qCFD7MCnVP/DWq+uyU=;
	b=eBkdmsJYK4Iv86hsPMIaMbX9w5h8fhdxkw8m2EUQJ5q9rEY/lO4vY1xPWVYY7Xee3zlq
	 WG4UyObpNltmj1vhx/5ibB7+XjJZMLKcdqWtraz6RDgV2SMzqNKYeFCfRCb+2N4HYZllh
	 643/elkNIvuETWzlsUifD3iBIAlaNQTXit6cO8F+SvNjok+xoy2LN4Vcs0vnmAayk2wWE
	 gqITGyFYbVTvos7BBO10Rjrkjrw8Bnl/Q5Lj55or9ucHcA+u8n8p3glF/c1+lEKNhsyMC
	 4IllOjaAD23seK7tF4wsBeIW8/m7VMlo8kNCMObz89dmR4C+EeHD2u6/f1pCLQGx+kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=H3O3LXv7;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7EF2F606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:14:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EF2F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=H3O3LXv7
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 898AE1476;
	Mon,  7 Dec 2026 09:14:31 -0800 (PST)
Received: from [10.2.212.8] (e134344.arm.com [10.2.212.8])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 3DD433F7B4;
	Mon,  7 Dec 2026 09:14:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796663674; bh=XKztULbklMXiG+dM/4Y559Q1v2mrs5OFpvACbrQ45CI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=H3O3LXv7J3hoUqM3/LxDNfAbPf/2qktqK/rf/Q6lscQ7iQVZwfUR7jArOhyUA1R38
	 wIxEX46hf/hcNbeQGJcw3UWhkCaVYPomNhGSf9e3NwT6aicK3XZO+uoCMy61Lh287M
	 LAFaBXrmd1rkgYTMq6C+rshtfcvUnKFcB5WGSXyE=
Message-ID: <7dab041e-3d9a-4933-a17e-119ab3884236@arm.com>
Date: Mon, 7 Dec 2026 17:14:30 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC] resctrl: refresh forked task's closid/rmid when it is
 published
To: Fenghua Yu <fenghuay@nvidia.com>,
 Reinette Chatre <reinette.chatre@intel.com>, Tony Luck
 <tony.luck@intel.com>, James Morse <james.morse@arm.com>,
 Babu Moger <babu.moger@amd.com>, Drew Fustini <fustini@kernel.org>,
 Will Deacon <will@kernel.org>, Dave Martin <Dave.Martin@arm.com>,
 Catalin Marinas <catalin.marinas@arm.com>, Kevin Huang
 <kevinhuan@nvidia.com>, Shaopeng Tan <tan.shaopeng@fujitsu.com>,
 Richard Cheng <icheng@nvidia.com>, Matt Ochs <mochs@nvidia.com>
Cc: linux-kernel@vger.kernel.org, x86@kernel.org,
 linux-arm-kernel@lists.infradead.org
References: <20261207165501.38342-1-fenghuay@nvidia.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <20261207165501.38342-1-fenghuay@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Fenghua,

On 07/12/2026 16:55, Fenghua Yu wrote:
> Removing a resctrl control group while its tasks fork can leave a live
> child carrying the deleted group's CLOSID. Once rmdir succeeds the child
> cannot be read back (its membership lookup fails with ENOENT), and when
> a later group reuses that CLOSID the child silently shows up in the new
> group's tasks file without any task-assignment write.

This sounds familiar. Does this series[1] address the same bug?

[1] https://lore.kernel.org/lkml/cover.1796411500.git.reinette.chatre@intel.com/

Thanks,

Ben

> 
> copy_process() calls dup_task_struct() to copy the parent, including its
> resctrl closid/rmid (PARTID/PMG on arm64), well before the child is made
> visible under the tasklist_lock write lock. rdt_move_group_tasks() walks
> the visible tasks under a tasklist_lock read lock, so a child copied
> before the rmdir scan but published afterwards is missed by the move,
> and keeps an identifier that rmdir then frees.
> 
> Add resctrl_arch_task_fork() and call it right after the write lock is
> taken, re-copying the parent's current closid/rmid into the child. The
> resctrl scan and the publishing of the child now exclude each other:
> either the scan ran first and has already moved the parent, so the child
> inherits the new group, or the child is published first and the scan
> sees and moves it.
> 
> Signed-off-by: Fenghua Yu <fenghuay@nvidia.com>
> ---
>  arch/arm64/include/asm/mpam.h    | 13 +++++++++++++
>  arch/arm64/include/asm/resctrl.h |  7 +++++++
>  arch/x86/include/asm/resctrl.h   | 13 +++++++++++++
>  include/linux/resctrl.h          |  3 +++
>  kernel/fork.c                    | 11 +++++++++++
>  5 files changed, 47 insertions(+)
> 
> diff --git a/arch/arm64/include/asm/mpam.h b/arch/arm64/include/asm/mpam.h
> index 70d396e7b6da..e63a450ae7bc 100644
> --- a/arch/arm64/include/asm/mpam.h
> +++ b/arch/arm64/include/asm/mpam.h
> @@ -63,6 +63,19 @@ static inline void mpam_set_task_partid_pmg(struct task_struct *tsk,
>  	WRITE_ONCE(task_thread_info(tsk)->mpam_partid_pmg, regval);
>  }
>  
> +/*
> + * dup_task_struct() copies the parent's PARTID/PMG into the child well before
> + * the child is visible to resctrl's task walks. Called under the tasklist_lock
> + * write lock that publishes the child, so a concurrent resctrl group move or
> + * removal has either already updated the parent or will see the child.
> + */
> +static inline void mpam_fork_sync(struct task_struct *child,
> +				  struct task_struct *parent)
> +{
> +	WRITE_ONCE(task_thread_info(child)->mpam_partid_pmg,
> +		   mpam_get_regval(parent));
> +}
> +
>  static inline void mpam_thread_switch(struct task_struct *tsk)
>  {
>  	u64 oldregval;
> diff --git a/arch/arm64/include/asm/resctrl.h b/arch/arm64/include/asm/resctrl.h
> index b506e95cf6e3..8db103f31030 100644
> --- a/arch/arm64/include/asm/resctrl.h
> +++ b/arch/arm64/include/asm/resctrl.h
> @@ -1,2 +1,9 @@
>  /* SPDX-License-Identifier: GPL-2.0 */
>  #include <linux/arm_mpam.h>
> +
> +#include <asm/mpam.h>
> +
> +static inline void resctrl_arch_task_fork(struct task_struct *child)
> +{
> +	mpam_fork_sync(child, current);
> +}
> diff --git a/arch/x86/include/asm/resctrl.h b/arch/x86/include/asm/resctrl.h
> index 8f6edcdcfd87..862f92b0258f 100644
> --- a/arch/x86/include/asm/resctrl.h
> +++ b/arch/x86/include/asm/resctrl.h
> @@ -153,6 +153,18 @@ static inline void resctrl_arch_set_closid_rmid(struct task_struct *tsk,
>  	WRITE_ONCE(tsk->rmid, rmid);
>  }
>  
> +/*
> + * dup_task_struct() copies the parent's closid/rmid into the child well before
> + * the child is visible to resctrl's task walks. Called under the tasklist_lock
> + * write lock that publishes the child, so a concurrent resctrl group move or
> + * removal has either already updated the parent or will see the child.
> + */
> +static inline void resctrl_arch_task_fork(struct task_struct *child)
> +{
> +	resctrl_arch_set_closid_rmid(child, READ_ONCE(current->closid),
> +				     READ_ONCE(current->rmid));
> +}
> +
>  static inline bool resctrl_arch_match_closid(struct task_struct *tsk, u32 closid)
>  {
>  	return READ_ONCE(tsk->closid) == closid;
> @@ -199,6 +211,7 @@ void resctrl_cpu_detect(struct cpuinfo_x86 *c);
>  #else
>  
>  static inline void resctrl_arch_sched_in(struct task_struct *tsk) {}
> +static inline void resctrl_arch_task_fork(struct task_struct *child) {}
>  static inline void resctrl_cpu_detect(struct cpuinfo_x86 *c) {}
>  
>  #endif /* CONFIG_X86_CPU_RESCTRL */
> diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
> index 10dfdca7f4bf..811c2aab510c 100644
> --- a/include/linux/resctrl.h
> +++ b/include/linux/resctrl.h
> @@ -10,6 +10,9 @@
>  
>  #ifdef CONFIG_ARCH_HAS_CPU_RESCTRL
>  #include <asm/resctrl.h>
> +#else
> +struct task_struct;
> +static inline void resctrl_arch_task_fork(struct task_struct *child) { }
>  #endif
>  
>  /* CLOSID, RMID value used by the default control group */
> diff --git a/kernel/fork.c b/kernel/fork.c
> index 6d7ca36f2611..be4c2d3a46bc 100644
> --- a/kernel/fork.c
> +++ b/kernel/fork.c
> @@ -64,6 +64,7 @@
>  #include <linux/task_io_accounting_ops.h>
>  #include <linux/rcupdate.h>
>  #include <linux/ptrace.h>
> +#include <linux/resctrl.h>
>  #include <linux/mount.h>
>  #include <linux/audit.h>
>  #include <linux/memcontrol.h>
> @@ -2466,6 +2467,16 @@ __latent_entropy struct task_struct *copy_process(
>  	 */
>  	write_lock_irq(&tasklist_lock);
>  
> +	/*
> +	 * dup_task_struct() copied the parent's resctrl closid/rmid long ago.
> +	 * resctrl moves tasks between groups (and removes groups) under a
> +	 * tasklist_lock read lock, but only sees tasks that are already
> +	 * visible. A group removed after the copy but before this point would
> +	 * leave the child with a stale, possibly reused, closid. Refresh it
> +	 * now; once the child is published resctrl will find it itself.
> +	 */
> +	resctrl_arch_task_fork(p);
> +
>  	/* CLONE_PARENT re-uses the old parent */
>  	if (clone_flags & (CLONE_PARENT|CLONE_THREAD)) {
>  		p->real_parent = current->real_parent;

