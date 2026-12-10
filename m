Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796878164;
	b=xUq5hujVMnM4sFHoSVf++cGt+e4bILj6azxYNU83aSorryYqVZQ2zZjOtWzmPodS0+Hh
	 WMlfvQBiI8PW8gwut2VVUMsdQhc5FjeEGKNdErwkpByZovkQ7/uaKyN48pctKTgNQ127D
	 gKCALQWlMNebJeP/GXTDx2GyqRs0YNflPAHuOGg1wxe8Tx3RW/ZDLzjoTF9Kl0yOIO0yG
	 dQe9pYFuPYFyljhICNiFdHQKWrVDi/mGtjZLp/AMQFll8nCCULLh88zTdKm7vI9AxGAgA
	 77yspFCAKV8GQ5cB3IYmW4hXj+oAthhEQnoEEuBEaEtj67fSSqzfDoj/f4s2txzkk5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=VbOq3aq8ncxfd/JElw9S3S/JdXVJVJYfwU5U9Abz8xI=;
	b=w/wy0K52ekjasd3H1MiZMQJ9gyK7AMUUcKXYdmaqaTr9aI+uyGcN3ljhvrcQVbBIq+2z
	 5anaNH9l00E8dfXvg9rTzp4zcABykVjw2sJJvBQb1RhlEaXR7BcpoVCtZzrd4jZBPw/Qi
	 GpcvPFq5n+FdJJX8xfgD4meL9jmX263ZqxrAFKNZRlocy2j+L2YX70x5bl6aIXBSmvHeU
	 rcGBSsZKf3KJI6yhsdl7ssXvMiuyCEmPeMcDuhuFk+R8NScmuSvBiLIE6OzcshtaP1hIU
	 F7hUBFbX4+I0nYkSTvOztn2EzmOY1lJUVvs4sUoUfkXwDy1vSmn/BaqB7Cknncx/x8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lu7E+Mq6;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59B0D606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:49:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59B0D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lu7E+Mq6
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f037bc348dso14266365ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 20:49:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796878163; x=1797482963; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VbOq3aq8ncxfd/JElw9S3S/JdXVJVJYfwU5U9Abz8xI=;
        b=lu7E+Mq6iqEVE/tdQHCx7MuyT5xrQBqdGki5je0ADiFdLTjQe+iaUG6Ph1/s4prDs5
         5x02pSLWVX2J1V3Cgm++wXLS5CkPw9UXHk+kv9gge+KGNgpJ40KpyKdsXAF1AdIWOzEJ
         JmFRjenpgaXjVSRPJX079Dxa2Yq62M84t2TlJBb52ZL9wRZjQvuNCAQ3x87QTGVp+EMV
         GW490n8VjEtb+yU95FIq/uR9GFeRQ7ulKqqVXcJONB9MDVT5qJIH+3P4J3DlCWeUPDmT
         04jO2fS3QOJ9+Id4GTdjqIWhMOP5T07DeN1jo6lFA+zvdkIz0CEpcrZX2XFel/+sfIAG
         cFVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796878163; x=1797482963;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VbOq3aq8ncxfd/JElw9S3S/JdXVJVJYfwU5U9Abz8xI=;
        b=OXEFnL43DMn/UFiFxiAKTy8Q87Adz5SpcGzK1HdzGVa3IhXTQyDnjRJjyfJIys+aOR
         FbbSuNmcFe7bbcN/6iQG790IcWQAw9AOs6q5R1wk9FQVYrw325oswaxvhjen8bHHHOYY
         kWjsFGaCit03GCeE6e52OYoBE8CvCQNF0xoejU7dSA61zQgNwGzN2NWpZMqGPurhHXx9
         JRCGcJRfa203khzQpQJ67dYFjQfOa4cpWA6/MK6NQl3SnUtebLaK1bP5ITUFzhW3wCAs
         9VuUI+s7gyNqHPg4YeJOL9PxBSBvRVrUQPHqs4Ave1A4Mcs1v+UDb3Jpgw5mjn3E0ePc
         AzOA==
X-Forwarded-Encrypted: i=1; AL+hErHZCjwce5dF5u38esYFHahxG/qAEITL7pYLCFnFIBsMkTDFaFeV/71y++vK9PjAMvOt1ynNLEL+7j+VnF0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6qHdg0aFOWAgj9045P9fQ5EOmCOMgHid7y2+LZfRs0VoJdwp1
	VH42/AH6Qo566UsU7jARebhI3NFUmhRSKIBVB6tOIcn2Njo7jTfD47YT
X-Gm-Gg: AZFdTZfNvZ5N3gjjWe8CPV79xlJ/FEMnJbKBae9xHMpXdLStnBfJX0YsFdFllS+hpjr
	2T7OGAYnMX7XRixsmDKj8nyd6BNzXHZAHLbqR7XEZMcKXY3V+A6wtA2xuGxAvycwFqKIjnIsVUQ
	dGf1uBRWjqnvmyhuy6QRUPOKpmTcx8s8gFWmAjvEH1VXCTbpLCij08okZ/Ioqx1nlG4resv4c8l
	6Ov8UGeooc+9ew6l2Ous1csZi7RgRoMOu0pAH8YjL2vTs5SF2cfWwJe5QXCJAlZ7J28iv6u82rf
	Jc6TxtQVHAmTHSXsPhD6lzd2gmL00AkE0VaGgA3Q2R5eIBeGcadKAd4b647zl4KsPurL+ZpfOz8
	LKvG46pDt21mIgD8jZ+IuR1VTeQeQFmqqD1myOcHcoNnTjIAzrMkn5EzJvgIde1hJbxDAm1bK86
	EpTiKuoY4NwWb6aiLKW3bwh0OcWOsM4DDuPMJTQ5Bqy3KP0JfFQN725BI7j5YexUI/EnkP/Suks
	reY9J76HmkMb/ImZP+jFLFbdCzznBrbccNW4gAb+2c9ek1BUKQ9Qfi1BrVbyy8LBGIYBQ2FSe1p
	mrO1i86iYm3KOgpr4kHgSl6r4jR1SkOGhJ48/gQI5byYWxU/OmEcnORIIvXoxcyUL8CVpNjcCzT
	cG905T2ForptEOjxK8RVgunz5BkuOPzWtmQ==
X-Received: by 2002:a17:902:c405:b0:2e2:c283:354f with SMTP id d9443c01a7336-2f42c53fb80mr50789435ad.28.1796878162476;
        Wed, 09 Dec 2026 20:49:22 -0800 (PST)
Received: from localhost ([153.61.198.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f7c65sm30221105ad.67.2026.12.09.20.49.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 20:49:22 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 04:49:21 +0000
Message-Id: <DNGS5BHFVOCI.3MUJ9QDFC4NVE@gmail.com>
Cc: "JP Kobryn" <jp.kobryn@linux.dev>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Martin
 KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "David Rientjes" <rientjes@google.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Josh Don" <joshdon@google.com>, "Sweet
 Tea Dorminy" <sweettea-kernel@dorminy.me>, "Chuyi Zhou"
 <zhouchuyi@bytedance.com>, "Yafang Shao" <laoar.shao@gmail.com>, "Lian
 Wang" <lianux.mm@gmail.com>, <benbwgardon@gmail.com>,
 <bpf@vger.kernel.org>, <linux-mm@kvack.org>, <cgroups@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v5 00/13] mm: BPF OOM
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Ben Gardon" <bgardon@google.com>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Johannes Weiner"
 <hannes@cmpxchg.org>, "Michal Hocko" <mhocko@kernel.org>, "Shakeel Butt"
 <shakeel.butt@linux.dev>, "Roman Gushchin" <roman.gushchin@linux.dev>,
 "Tejun Heo" <tj@kernel.org>
In-Reply-To: <20261209183232.2129429-1-bgardon@google.com>
References: <20261209183232.2129429-1-bgardon@google.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 09, 2026 at 10:32 AM Ben Gardon <bgardon@google.com> wrote:
> To make BPF OOM immediately usable without requiring clang or kernel
> sources on target machines, patches 8-12 provide a built-in
> systemd-oomd style policy compiled as an lskel. It is disabled and
> unloaded by default, can be enabled at boot via
> bpf_preload_oomd.enabled=1 or at runtime via
> /sys/module/bpf_preload_oomd/parameters/enabled, and can always be
> overridden by user-loaded bpf_oom_ops policies.

Thanks. It's getting there,
but it's not quite out-of-the-box experience I was talking about.

To protect one service from the OOM killer the admin has to:

  1. build with BPF_PRELOAD=y and BPF_PRELOAD_OOMD=y
  2. echo 1 > /sys/module/bpf_preload_oomd/parameters/enabled
  3. mount one more bpffs. populate_bpffs() pins the maps at mount time
     only, and /sys/fs/bpf is mounted before step 2.
  4. find the id of the cgroup and write it into oomd_policies
  5. do step 4 again after a restart of the service.
     The new cgroup has a new id.

quite cumbersome.

Steps 2-5 can go away.

For example

iirc systemd keeps ManagedOOMPreference= in the user.oomd_omit and
user.oomd_avoid xattrs of the cgroup, so bpf_cgroup_read_xattr()
can read them and do its thing.

The unit files that people have today will start to work.

Here is what to aim for:

  the user wants to         the user does
  ------------------------  ------------------------------------------
  see the policy            bpftool link
  turn it off               BPF_LINK_DETACH, or the boot param
  load a different policy   BPF_LINK_UPDATE to another bpf_oom_ops map

Whether to default bpf-oom on/off at boot time is arguable,
but if people selected BPF_PRELOAD_OOMD=y, I think default=on is expected
and bpf_preload_oomd.enabled=0 will turn it off.

Also pls rebase

diff --git a/kernel/bpf/cgroup.c b/kernel/bpf/cgroup.c
index e4e680d..ecb5698 100644
--- a/kernel/bpf/cgroup.c
+++ b/kernel/bpf/cgroup.c
@@ -3265,7 +3265,11 @@ int cgroup_bpf_struct_ops_attach(struct bpf_map *map, const union bpf_attr *attr
 		return err;
 	}

-	cgrp = cgroup_get_from_fd(attr->link_create.target_fd);
+	/* No target_fd: the root of the cgroup namespace of the caller */
+	if (attr->link_create.target_fd)
+		cgrp = cgroup_get_from_fd(attr->link_create.target_fd);
+	else
+		cgrp = cgroup_get_from_path("/");
 	if (IS_ERR(cgrp)) {
 		err = PTR_ERR(cgrp);
 		goto cleanup;
diff --git a/kernel/bpf/preload/Kconfig b/kernel/bpf/preload/Kconfig
index aef7b0b..f7b4fe5 100644
--- a/kernel/bpf/preload/Kconfig
+++ b/kernel/bpf/preload/Kconfig
@@ -18,4 +18,11 @@ config BPF_PRELOAD_UMD
 	help
 	  This builds bpf_preload kernel module with embedded BPF programs for
 	  introspection in bpffs.
+
+config BPF_PRELOAD_OOMD
+	bool "Built-in systemd-oomd style BPF OOM policy"
+	depends on CGROUP_BPF && MEMCG && BPF_JIT && BPF_LSM && DEBUG_INFO_BTF
+	help
+	  Attach a systemd-oomd style BPF OOM policy to the root cgroup at boot.
+	  bpf_preload_oomd.enabled=0 on the kernel command line turns it off.
 endif

diff --git a/kernel/bpf/preload/bpf_preload_oomd.c b/kernel/bpf/preload/bpf_preload_oomd.c
new file mode 100644
index 0000000..ab78684
--- /dev/null
+++ b/kernel/bpf/preload/bpf_preload_oomd.c
@@ -0,0 +1,46 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
+#include <linux/init.h>
+#include <linux/module.h>
+#if __BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__
+#include "oom/reactive-systemd-oomd/oomd.lskel-little-endian.h"
+#else
+#include "oom/reactive-systemd-oomd/oomd.lskel-big-endian.h"
+#endif
+
+static bool enabled = true;
+module_param(enabled, bool, 0444);
+
+static int __init load(void)
+{
+	struct oomd_bpf *skel;
+	int err;
+
+	if (!enabled)
+		return 0;
+
+	skel = oomd_bpf__open_and_load();
+	if (!skel) {
+		err = -ENOMEM;
+		goto out;
+	}
+	/* bpftool generates it with target_fd == 0 */
+	err = oomd_bpf__attach(skel);
+	if (err)
+		goto out;
+	/*
+	 * This reference keeps the policy attached. The link has an ID. The user
+	 * sees it, detaches it or updates it to another bpf_oom_ops map.
+	 */
+	err = PTR_ERR_OR_ZERO(bpf_link_get_from_fd(skel->links.bpf_oomd_ops_fd));
+	/* The fd can be 0 this early and skel_closenz() skips 0, see bpf_preload_kern.c */
+	close_fd(skel->links.bpf_oomd_ops_fd);
+	skel->links.bpf_oomd_ops_fd = 0;
+out:
+	oomd_bpf__destroy(skel);
+	if (err)
+		pr_warn("failed to attach the OOM policy: %d\n", err);
+	enabled = !err;
+	return err;
+}
+late_initcall_sync(load);

pw-bot: cr
