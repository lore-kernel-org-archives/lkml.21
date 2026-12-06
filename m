Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796566213;
	b=eKo5meXN+J5wflZ1VBPu5EVBzQp1tqyz35ekfuBQ/GkrNWOYcpPJiCCuXNopcHMktLNC
	 n1OggtIFAQXcmYPD9eXmA2e9RFf2Hw78zeYCvOiLmnLp/SK37Mxz2sqOMi3GM7OW2mjc7
	 I5ypRCLt9DWeRSSGCmycOJhjdT1M9n2kO6WnF6NVVpakkYpWstZBAfOP7OPNQvojBLW6o
	 +aypHgLdNUOBD2kANuDGYUAwJj2cIUk9p9BmN5EdiC5BdtmMAp/NEjoGTuYAgl3hxruHe
	 aBetJ6l9YW2L3J5fD3GxVEpT4sjNhOQ2PKyydjg3xawkvfjgQ2x9mRffx7/szs6Usag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796566213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=iq9sBRn4unbgSpbRDdz97MefPds3rVja6GQm3yLGKBY=;
	b=Kdt1vxm+0ui3qZxVvtNtawWuawjSWC2l8U2MBTVkpcMkg65ib0GWxwCQCzrcI3u8wUjK
	 7mm4EU+wp2fKNad7AtgK3eo/CbFMkXgcIYvuStYgkLpUzptyCGQMUkF+G6O4HLVWVimLE
	 y5cKVscoI//+C2j9sBmp1+bibeuJrUAo4kr4C7DM55dVlnMZsnPvHmmLQV02HmirJhAig
	 dqeqrBCMA23zTIcMkSVoDNHD1+KV5x0n/ufQqiNhOMEVKl7kHNIVYs9y2xsCBB/Rf8WNm
	 Zal7C/aALfkgAT5ZbWa+0+4TOUjaIwesI4XxUDp0RAu7aPurkJkLDFcWN+gHzw9HsVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cG1BcSPF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5FEE606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 14:10:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5FEE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cG1BcSPF
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c521de65d01so397772166b.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 06:10:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796566211; cv=none;
        d=google.com; s=arc-20260327;
        b=cCD+lbaMuWE0Lkk8CI05ya33vLMtWhn3F1bfBotJU3PtMasnXYEEmaY1ri073FFwKT
         m80hB8qVSeSBG383MZ6x08syyMEUoCB3d364WZqEJdw+kJbkZlEEpro9DKouhDl9BiNj
         pghmHqaFYI6l7bzhzh9xptNwuKZOMgWsdyvo/QciSTxpUq3540xL636XQdH+An7O0xWg
         o0Du7AhWjWhJyV6LADyXvp1Og06AwLfPA4iTsy6ylBXr31rDcS4cyIhMr76JfspWimcH
         En3gE7Hsq+NPA3IU2hwXBso6CNMmDm+J58dEhsnqHPzs9o/XhHpOiTgBNYQArzz980Is
         XY9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=iq9sBRn4unbgSpbRDdz97MefPds3rVja6GQm3yLGKBY=;
        fh=dj7QLXWPX4m1JQ26FJhuIT/AZkLQPCyxQYeMp/TUzeE=;
        b=XqFeF3inZAX4AdfPQKJTKbN4wo+TfP9uA5JdCLmtvaWmg6T0JaUi0njYL5erkG+Jpy
         1RH0DL21hKyUvEXdkAVawFB8TK6lAu6TXij+BfdQogELXbavpFst1Pqw9+2VD641zpyX
         YbowxYP/tGteG6lLZQd5t3+FMIodvEYhtq/SLM4QSru++XITGjPekOPqW9tSSXaniosk
         LWNj9i3z6JGToBwt2e2AOnoa/gUch/PywhP2AXxs4ujwWpaoRt7ndilq8ch4Zcoo1fp0
         Gp9MYasnH/SdGN9z04ALqERG/LGVBMm3I4de6DoQeZ0lCtF6iZWEnuQ5SWWwav8FIzOB
         RFBw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796566211; x=1797171011; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iq9sBRn4unbgSpbRDdz97MefPds3rVja6GQm3yLGKBY=;
        b=cG1BcSPF9fAhg2/CHPO2S2i11tHvFmqjiIft43wP32wkBULG+dKKP8LPwREMMoc9Ji
         Z/qUclHUqkVYxH7s1YERNS3UPxpFsctzsvJeFT/llNj1SzDRdmJ4wOa76CojU+kLJY9q
         SDvzqBWk8MLA59UOxsEoeghC5DNpO7TkVcRKB+0u7LIdUGdbto4ALTPvqfERdVhn9w1V
         xduFrFhKV820qZBA0yfpskSD5oWaCmvAA07bOXy0CcSfTJdYfPjW3xOmWjmLZajkraSz
         YXnn1Wc7Pw1XGEdrkaibSy2bcuXQC+NUEpObb2/ie14mhgQEVDqVtX7bM6s+P6Y97ct4
         mhjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796566211; x=1797171011;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iq9sBRn4unbgSpbRDdz97MefPds3rVja6GQm3yLGKBY=;
        b=10JKrWIsGpYr1zmJ7DwcXwJyK3lvjWSIxgXf5Gl0P+Sx/FbXODM9rdsHrD68PVUEdT
         7Z5FkVGz+OgeUxBWWDu9w3MK3lV/JjLvEwg3n0XEkhJEqHluVFMT9tkckBdOMVkFRXIg
         L/Z7+xgF0+25KY02Wkcim3Krxe/sojNBdf6U1KrHJvg/A/7ny1VoP330V7US0RjmrQVz
         6yOFw+g3PqQXmVL3RwcYSbOnjLplbyXo3Qf3T+q9T5mrpVpZze++HmlUEwF1kQIUDLEG
         ejsMDuAxFPmxLDAHCF+apEM71LJG2y2oWp+DG1tnhAFS/0c0yS6qt4+gGjSgg6yEfXWn
         wXwg==
X-Forwarded-Encrypted: i=1; AL+hErHAke/g20hwSjJe8uaraN+loiwcjCsc12RJgJy2sYaO7pA7+Tru85bTCFR2fZLX6C9XZ3mRT1KHcrGeM+w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGoOSDvVRElOCa41hidLvtbmhD96z9HXMjySHPzvEYTncWueA2K
	sZtcCYWm8tb69wpd2kHp8AhzYnXMvygFHMMFbKUV/P6FTTu243IHycmmotOnt4tY/jX5t1BSm+/
	c8jYNrnuLr/4pTZNMhllP4vUAnNmW08Y=
X-Gm-Gg: AZFdTZe0ixlX6Q82if6ANRRZ8a+m7+J9H+r9F+UM83JgEiV8lvw9ioUu44VbN9lxH+a
	2+7eSkX22HqQ0rFCMh1SYdWZNi5iQPSoIySouYbo4Jta9Usy6zZ9RMKEuJ/H5TDD0IvvjXPvdb9
	07Iqh7sm0hE8zd8LKllpzQe0dP20dlhuOEihU8o4h/cZm1vztRSEBuKaER2QhQ7cDMB37y5BM/7
	ktoR7+MtgVR9KUuS/HH6xjN9fhluKUs4LNJd2xYfO5yUNBNQraGYZ8NjLmxsf81pTsxU5fHAsA8
	Nq+C6eRWqQbeuYUH+fTc3E5WIk48DtRsufGNvfzdC0NixdQdsRav7ywfTlmpmtAcwlD0J2Qsv/Q
	m6gc7OAgtYgfda9CUDD0p12YHY5Y0kzOpffas0A==
X-Received: by 2002:a17:907:3e91:b0:c46:7645:861 with SMTP id
 a640c23a62f3a-c5261ecb321mr474076166b.7.1796566211008; Sun, 06 Dec 2026
 06:10:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiaming Zhang <r772577952@gmail.com>
Date: Sun, 6 Dec 2026 22:09:34 +0800
X-Gm-Features: Aa3M54qVFrSTWBq9fCEkXkCEjsCeiU_bg9-VTktuaGU4WdyqgaXeypJc_Txmotw
Message-ID: <CANypQFb9VpwKA2ipZ32fddoehVvn5fBKqMYGOwXPjNQ7j3N_RA@mail.gmail.com>
Subject: [Linux Kernel Bug] INFO: task hung in ops_undo_list
To: Jakub Kicinski <kuba@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>, Kuniyuki Iwashima <kuniyu@google.com>, linux-kernel@vger.kernel.org, 
	Jiaming Zhang <r772577952@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi Linux kernel developers and maintainers,

We are writing to report a hung-task issue in the netdevsim driver,
reproducible on the latest version of Linux (v7.4-rc5, commit
fe6ff8d5d675) and net-next main branch (commit 76c4fde24582).

It is triggered by a privileged process (requiring root write access to
sysfs) creating a netdevsim device with an oversized queue count and
chaining ethtool channel updates while a concurrent network namespace
exits.  Below is the kernel report:

INFO: task kworker/u8:0:13 blocked for more than 143 seconds.
      Not tainted 7.4.0-rc5 #78
task:kworker/u8:0    state:D stack:25416 pid:13    tgid:13    ppid:2
   task_flags:0x4208060 flags:0x00080000
Workqueue: netns cleanup_net
Call Trace:
 <TASK>
 context_switch kernel/sched/core.c:5615 [inline]
 __schedule+0x17c5/0x5b30 kernel/sched/core.c:7437
 __schedule_loop kernel/sched/core.c:7514 [inline]
 schedule+0x165/0x2b0 kernel/sched/core.c:7529
 schedule_preempt_disabled+0x13/0x30 kernel/sched/core.c:7586
 __mutex_lock_common kernel/locking/mutex.c:726 [inline]
 __mutex_lock+0x814/0x1680 kernel/locking/mutex.c:821
 ops_exit_rtnl_list net/core/net_namespace.c:173 [inline]
 ops_undo_list+0x2a4/0x990 net/core/net_namespace.c:249
 cleanup_net+0x55e/0x7e0 net/core/net_namespace.c:713
 process_one_work kernel/workqueue.c:3497 [inline]
 process_scheduled_works+0xca5/0x1900 kernel/workqueue.c:3580
 worker_thread+0x8a3/0xda0 kernel/workqueue.c:3661
 kthread+0x38c/0x480 kernel/kthread.c:436
 ret_from_fork+0x509/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
 </TASK>

Showing all locks held in the system:
locks held by kworker/u8:0/13: 4, last CPU#0:
 #2: ffffffff8fc23788 (pernet_ops_rwsem){++++}-{4:4}, at:
cleanup_net+0xed/0x7e0 net/core/net_namespace.c:684
 #3: ffffffff8fc32360 (rtnl_mutex){+.+.}-{4:4}, at: ops_exit_rtnl_list
net/core/net_namespace.c:173 [inline]
 #3: ffffffff8fc32360 (rtnl_mutex){+.+.}-{4:4}, at:
ops_undo_list+0x2a4/0x990 net/core/net_namespace.c:249
locks held by repro.out/75048: 5, on CPU#1:
 #0: ffffffff8fc32360 (rtnl_mutex){+.+.}-{4:4}, at: __dev_ethtool
net/ethtool/ioctl.c:3637 [inline]
 #0: ffffffff8fc32360 (rtnl_mutex){+.+.}-{4:4}, at:
dev_ethtool+0x38d/0x2870 net/ethtool/ioctl.c:3680
 #1: ffff888054bf8e98 (&dev->lock){+.+.}-{4:4}, at: netdev_lock
include/linux/netdevice.h:2885 [inline]
 #1: ffff888054bf8e98 (&dev->lock){+.+.}-{4:4}, at: netdev_lock_ops
include/net/netdev_lock.h:42 [inline]
 #1: ffff888054bf8e98 (&dev->lock){+.+.}-{4:4}, at: __dev_ethtool
net/ethtool/ioctl.c:3638 [inline]
 #1: ffff888054bf8e98 (&dev->lock){+.+.}-{4:4}, at:
dev_ethtool+0x46e/0x2870 net/ethtool/ioctl.c:3680
 #2: ffff88801bebc2a0 (&root->kernfs_supers_rwsem){++++}-{4:4}, at:
kernfs_remove_by_name_ns+0x3f/0x140 fs/kernfs/dir.c:1790
 #3: ffff88801bebc180 (&root->kernfs_rwsem){++++}-{4:4}, at:
kernfs_remove_by_name_ns+0x4e/0x140 fs/kernfs/dir.c:1791

Following is the root cause analysis for this issue.  Note that the
analysis was performed with the assistance of an LLM, and we have tried
our best to ensure its accuracy.

The hung-task report triggers because the network-namespace cleanup
worker sleeps uninterruptibly in ops_exit_rtnl_list() waiting for
rtnl_mutex, the global routing netlink lock.  Meanwhile, concurrent
ethtool channel updates on a netdevsim device hold rtnl_mutex while
tearing down and recreating thousands of sysfs queue entries.

Since commit d4861fc6be58 ("netdevsim: Add multi-queue support"),
new_device_store() parses "id port_count num_queues" from sysfs, but
checks only that id does not exceed INT_MAX.  Unlike rtnl_create_link(),
which caps transmit and receive queue counts, netdevsim leaves both
port_count and num_queues unbounded.

When userspace creates a device with tens of thousands of queues, both
initial device registration and subsequent channel-count changes in
nsim_set_channels() run under rtnl_mutex.  Each change adds or removes
every transmit and receive queue kobject in sysfs without releasing the
lock.

Queuing repeated channel updates keeps rtnl_mutex busy for minutes at a
time, exceeding the default hung-task timeout.  Similarly, an unbounded
port_count loops in nsim_dev_port_add_all() creating arbitrarily many
ports under bus and devlink locks.

As a result, concurrent callers waiting on rtnl_mutex, including network
namespace teardown in cleanup_net() and routine netlink queries, block
in uninterruptible sleep and trigger hung-task warnings.

To fix this issue, we can bound port_count and num_queues in
new_device_store(), matching rtnl_create_link()'s queue limit while
still allowing zero ports as used by devlink trap selftests:

diff --git a/drivers/net/netdevsim/bus.c b/drivers/net/netdevsim/bus.c
index b792ee10b1c1..39bcca0cd2b9 100644
--- a/drivers/net/netdevsim/bus.c
+++ b/drivers/net/netdevsim/bus.c
@@ -175,6 +175,14 @@ new_device_store(const struct bus_type *bus,
const char *buf, size_t count)
  pr_err("Value of \"id\" is too big.\n");
  return -EINVAL;
  }
+ if (port_count > NSIM_BUS_DEV_MAX_PORTS) {
+ pr_err("Value of \"port_count\" is too big.\n");
+ return -EINVAL;
+ }
+ if (num_queues < 1 || num_queues > NSIM_BUS_DEV_MAX_QUEUES) {
+ pr_err("Value of \"num_queues\" is out of range.\n");
+ return -EINVAL;
+ }
  break;
  default:
  pr_err("Format for adding new device is \"id port_count num_queues\"
(uint uint uint).\n");
diff --git a/drivers/net/netdevsim/netdevsim.h
b/drivers/net/netdevsim/netdevsim.h
index fd5599cd3bb9..550681106290 100644
--- a/drivers/net/netdevsim/netdevsim.h
+++ b/drivers/net/netdevsim/netdevsim.h
@@ -474,6 +474,8 @@ int nsim_setup_tc(struct net_device *dev, enum
tc_setup_type type,
   void *type_data);

 #define NSIM_BUS_DEV_MAX_VFS 4
+#define NSIM_BUS_DEV_MAX_PORTS 256
+#define NSIM_BUS_DEV_MAX_QUEUES 4096
 struct nsim_bus_dev {
  struct device dev;
  struct list_head list;

The kernel console output, kernel config, and C reproducer are available
on Google Drive:
https://drive.google.com/drive/folders/1t9TmsbYgzzb9RASQZ3KT2HfbmUXb39kY?usp=sharing

Best regards,
Jiaming Zhang
