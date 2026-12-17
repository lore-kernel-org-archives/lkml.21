Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525267;
	b=lNu/18n+NQrdzx/LwjR8mGF87F8qp6ii8ddeqG7tOB2n09W/2EXEJJPvWnnTXaoCiteu
	 fZHuR4+qF78VfxuMGRBeIgIV7Hut3ptN9pED8LXgi3R0ZWwV+ar83DRfZKjch+zBVim52
	 mVzRZiWBcb7KxOinGinSRrOFDkLmxpiDXOwtUcTOafyaUqZRnCixkjs5+fTsbJhdkC8pP
	 fh0j7VdBFZosPzUhxM+gGwRp34nXHcWYG//TWojZNeVpW8Tk6J6lNRFFeXw/osAQTgtuM
	 441x/R0KbydsSjPF0PPauO/x8MdpXgD5sDKISH/7SQtrXX6ztssp39b5rDX3UlFmAsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525267;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=26aeuz05NyM2rXbycVgRT2/bEg6HVcNzn6VTzTDa1Qg=;
	b=k1F8/bFdYVzc5qCAxKhdY5stUd5CdZl/oxq+XykLHrgiQptSOzVq2vEwzJHT2XFQbOPQ
	 oEKTn2Is+538Lh4RIxMN+qQDGua4pqZIE7RIkTPqRTMd6PnYRfvktWTLy0DztEUsxGoac
	 yXVASffva4Ajn22AQQiCGxIJh2ReiYZW5ohNQGFzX0vmaL0C4DTRpalvXPWc24Il4Nc53
	 fjA5cUiF6bcQbrErOnj482naX8IQZzLpDYAstoy8w3BgQwcnzyek4APGI1HfjhSjSzxRY
	 6jWaJdA2VA3OZHLl2kD9x6sT+75QNlLfwBHAy2owL1dIgBuilZkKhm35qVZ+zw8xgWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=KuyqY+as;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E8C55606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8C55606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=KuyqY+as
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 26DDA143D;
	Thu, 17 Dec 2026 08:34:22 -0800 (PST)
Received: from [10.41.1.20] (unknown [10.41.1.20])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 030DA3F628;
	Thu, 17 Dec 2026 08:34:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797525264; bh=1rlMEZkpH2/1BB/RZzHLqrdx3CyL4qNskxlulWjLk0I=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=KuyqY+astZb5OUcEZD3EVvc1+GT/lXR4vfDZnS1+zYtcxWNuk9ICe2agsKVLA+UaR
	 aAadhLgUv5JX+hphy+ZsVrHzlDmdnAbaOVlipJLIyDTZo72w1RVesqnm7yM+j0QYIh
	 KaRrTWKZTh/UfIy1MrJjurA599cU0nGnjnRhj51s=
Message-ID: <69cc5c80-d108-426b-afe2-86e76dce6e86@arm.com>
Date: Thu, 17 Dec 2026 17:34:21 +0100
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
Subject: Re: [RFC] firmware: smccc: lfa: Inventory and notification failure
 recovery
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Cc: mark.rutland@arm.com, lpieralisi@kernel.org, sudeep.holla@kernel.org,
 salman.nabi@arm.com, vvidwans@nvidia.com, nirmoyd@nvidia.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261203093420.3433195-1-jiangtianfeng@linux.alibaba.com>
Content-Language: en-GB
From: Andre Przywara <andre.przywara@arm.com>
In-Reply-To: <20261203093420.3433195-1-jiangtianfeng@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Jiangtian,

On 12/3/26 10:34, Jiangtian Feng wrote:
> Hi Andre,
> 
> I would like to discuss the recovery semantics after an LFA activation
> and after notification setup failures. This is a design discussion only;
> I am not proposing to transplant an existing implementation.

thanks for reaching out, and indeed I came to think about some of those 
points as well already.

> 1. Activation success versus inventory refresh failure
> 
> Once LFA_ACTIVATE has completed with CALL_AGAIN clear, the firmware
> handover has succeeded. A subsequent inventory refresh failure does not
> make that activation unsuccessful, and CANCEL cannot roll it back.

Yes, that's true. I saw this problem when staring at the flow lately, 
and in v6 have now implemented this (see below).

> The public implementation already ignores the inventory-refresh return
> value after a completed ACTIVATE and reports activation success. An
> earlier downstream 6.6 implementation propagated refresh_ret, which
> could invite userspace to retry a completed activation. I think the
> safer model is to preserve the public success behavior while marking
> the inventory as refresh-needed, logging the refresh error and
> recovering it independently. Success here means that the firmware
> handover completed, not that inventory refresh succeeded. Until a
> complete refresh succeeds, all sequence-based operations should remain
> unavailable.

Yes, this is now roughly what I have, though more naturally: Once the 
activation succeeded, this is the error code (0) userland will see. A 
failing re-enumeration will not change that. I at least now log the 
error any LFA_GET_INVENTORY calls (or kmalloc's) produce afterwards, but 
I don't do much about it (so no retries).
In general I expect any errors during GET_INVENTORY to be very rare. 
This should just be information forwarding, in contrast to PRIME or 
ACTIVATE there is really no critical action involved. If that fails, it 
fails, we report that and try not to crash. Since I now have rollback in 
that process, we will probably see no components at all afterwards.

> Does this match the intended ABI? If a special error is still preferred,
> how should userspace distinguish "activation completed, inventory needs
> recovery" from a real activation failure without inviting a retry?

As mentioned: it really doesn't. The error will be logged in dmesg, and 
the effect is that any firmware components from /sys/firmware/lfa will 
have vanished. Which could also be the outcome of an normal activation: 
if the new firmware doesn't provide an LFA agent anymore, it would fail 
in a similar fashion.

I don't really see a clean way to avoid this, and think ideas like "just 
retry" are not really useful.

> 2. Refresh recovery model
> 
> Before any retry can be safe, refresh itself must become fail-closed:
> 
> - Invalidate all old sequence IDs immediately after activation, before
>    any GET_INFO call.
> - Treat an error from GET_INFO, any GET_INVENTORY, allocation or node
>    update as making the whole refresh incomplete.
> - Invalidate all sequence IDs again on error and keep sequence-based
>    operations blocked.
> - Never treat partial enumeration as success, publish a success event
>    based on it, or merely delete the "missing" nodes as if the inventory
>    were valid.

I think this is what I have now effectively, though the details differ:
- I now first scan the SMC interface, and put all the components
   reported in a *private* list (aka new_list). This means no list lock
   involved. The smc writers lock is still hold, so no other users.
- Then I go over the existing kset list (with that list_lock held),
   updating any matching components with the flags from the new_list,
   then removing that entry from new_list. Any components in the kset
   list not found in new_list any more (component removed from LFA), will
   be marked with -1 as the sequence ID. The kset list lock can now be
   dropped again.
- In a third step, all remaining entries in new_list (those which did
   not exist before), will be added to the kset list.

All of the above will be done with the smc writers lock held, so SMC 
callers will either have seen the old state (before the activation 
started), or the new state, with some components potentially marked as 
invalid. Invalid means "gone", so we can just return -ENODEV.
A work queue will clean those up independently, but this is more book 
keeping, as the -1 will prevent them from being used anyway.

Any failure in that process *should* now "roll back" everything, as in: 
remove everything, coming back with an empty kset - though this is 
admittedly not well tested. I have some better testing environment now, 
especially for those corner cases, so will see how it holds.

> A possible model then is:

I brainstormed about this as well:

> - Invalidate every old sequence ID before and after a failed refresh.

The problem with that is you are uncertain what an invalid sequence ID 
means. It could mean it's gone forever, or it may come back. So you 
cannot return a good error code, and retrying is not good when it will 
never come back. So the idea is to never expose the -1 outside of the 
SMC lock. Any sysfs users would run into this lock, either coming in 
before the activation starts, or after the refresh has finished, but not 
in-between.

> - Remove invalid nodes while keeping all sequence-based operations
>    blocked.

Really removing nodes is tricky from the sysfs handler, as kobject_del() 
waits for any handlers to finish first. And messing directly with the 
kset list is not a good idea, since the sysfs framework owns that list, 
and some operations might fail if entries are removed behind its back.
The solution is a lock (smc_lock), a "dead" flag (sequence ID -1), and 
cleaning up afterwards, in an independent context (workqueue).

> - Only after that cleanup completes, attempt a bounded delayed
>    re-enumeration, for example at most three times.

Why so? What do you expect to be fixed with a retry? If we are running 
out of memory, we are doomed anyways, and retrying will probably fail as 
well. If the SMC interface fails, we don't know why, and must assume 
it's broken. So I don't retry the enumeration at all, I don't think the 
spec suggests that this is a strategy to follow. And honestly I don't 
see a good reason it should fail in the first place, as mentioned above.

> - Complete the inventory and cleanup before clearing refresh-needed.
>    If userspace needs a recovery-complete notification, should we add a
>    documented KOBJ_CHANGE event only after a complete successful refresh?

I thought about it, but at the moment don't issue a KOBJ_CHANGE after 
re-enumeration. That event should be reserved for a change in the 
pending status. If a component gets removed, we will receive 
KOBJ_REMOVE, and any new components added will trigger a KOBJ_ADD. For 
prevailing components, only a change in the pending status would trigger 
a uevent. And I would argue that's all we really need to know. Is there 
something else I am missing?

>    That would be distinct from notifications for individual node changes.
> - On persistent failure, remain fail-closed rather than allowing stale
>    operations. Remove and probe rollback must synchronously cancel the
>    delayed work.
> 
> This raises several questions:
> 
> - Should upstream attempt automatic recovery at all, or prefer an
>    unbind/rebind recovery while remaining fail-closed?

You mean to ask userland to trigger an enumeration, after an successful 
activation? As shown above, I don't think this is necessary, we should 
have a clean way now.

> - Is a delayed-work attempt limit an acceptable policy, and who owns it?

With my new scheme, this is more hygiene: invalid components are marked 
with -1, and any sysfs handler will return -ENODEV, until the node will 
be cleaned up. Even a successful clean might keep the node alive, if for 
instance a shell has that directory as its current working directory, so 
the refcount is greater than 0 still. But the attribute files will have 
vanished, so no new actions can be triggered, and even if, the -1 will 
make them return immediately.

> - Discard old candidate snapshots on invalidation and rescan after
>    recovery.

Do you mean to start fresh with the enumeration after an activation, 
dropping the old kobjs and creating them as new? I didn't like this, 
because it creates weird effects where the same directory (UUID) will 
have different inodes. If you "cd" into the (old) UUID directory, it 
will stay there, but is disfunctional, even though a new (functioning!) 
directory with the very same UUID has already been created and is usable 
from other shells.

> Before any automatic activation, revalidate the UUID, valid
>    sequence ID, activation_capable, latest activation_pending and current
>    auto_activate setting. Also clarify whether auto_activate and
>    force_cpu_rendezvous are intentionally retained by UUID across node
>    recreation or reset so an administrator must re-enable them.
> 
> A delayed retry is only best-effort recovery, not a guarantee that a
> persistent firmware or allocation failure will eventually resolve.
> 
> 3. Notification allocation failure
> 
> The notification path can lose an update when its candidate-array
> allocation fails. Moving a GFP_KERNEL allocation outside the list
> spinlock can reduce that failure rate, but it cannot eliminate ENOMEM or
> guarantee that another edge-triggered notification will arrive.

Yeah, I was thinking about this as well. Two ideas:
- Move the allocation outside the list lock. The size of the list will 
not change when the smc writers lock is held, and we could retry anyway: 
get the list length, allocate, take the list lock, check the length, and 
retry if they don't match.
- Avoid the whole pain of the direct activation trigger on a 
notification, instead move that to userland: the interrupt/ACPI 
notification just triggers a uevent(KOBJ_CHANGE), and a udev rule then 
triggers the activation.

And for the -ENOMEM problem: how realistic is that anyway? I don't think 
we need to guarantee full functionality in that rare corner case, just 
make sure that we don't crash?


So as mentioned, I did some changes to the code in v6, which might 
address some of your concerns.
Happy to continue the discussion here, maybe in separate threads for the 
different issues, to stay on focus.

Thanks again for reaching out!
Cheers,
Andre



> If a pending update must eventually be handled, would a single
> serialized work item for rescanning be preferable to a synchronous retry
> inside the notification callback? The budget-exhaustion, remove and
> probe-rollback semantics would need to be defined at the same time.
> Would that work item share the inventory recovery path, or should
> notification retry remain a separate mechanism?
> 
> Three concrete cases I am trying to avoid are:
> 
> - A utility repeats a completed activation because the write returned
>    an error.
> - A delayed retry survives remove or probe rollback and runs after the
>    resources have been destroyed.
> - A notification is lost after an allocation failure with no later edge
>    interrupt to recover it.
> 
> My current preference is to agree first on activation/refresh-needed
> semantics and fail-closed behavior. Only after that should we discuss a
> bounded inventory retry. A small change to the notification allocation
> context can be reviewed independently, but it must not be presented as
> a reliability fix.
> 
> Real EL3 firmware, notification and fault-injection testing has not been
> run for these cases. Userspace activate-write retry behavior after a
> completed activation has also not been tested.
> 
> Qoder, an AI coding assistant, helped analyze the public LFA code and
> these failure paths and draft this discussion. The submitter reviewed
> the content and is responsible for it.
> 
> Best regards,
> Jiangtian

