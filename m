Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550354;
	b=YFRM8r+ys2MMoSqHmo3dwq0jSbU/Fr7pLPTzB5i7eVgqvVTgAAhQ6eXL74keDxlhxvnv
	 WKoId+Cr1C/2U5gh5jdn7lmhZ8tUvhDK/EgpiHuVIBZNeoeBf5XnXrXcVQsz5y94CjmI0
	 cq8cRjF/4Xpan07KING4olnYUS9SqgPLLlyZMMbP0M++FfTE8eyu9oT+naDB87tw4j8gh
	 nmrfKf3/XeRWQbMLW51alWkKUKB9cL/XtvfMdlRCOBm1dzbbogMBTM5wfgY+HqOwDS8Hw
	 Pwcvn+b0zyfq0c0lNS8xJPngIVzjNPiNK85DOZwIKCSczk3qroiCyQl6/ifbXG+XU1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=oe90tAEuKXwhMYWbt53f55oSgxg3rhAS+NkCYLVWqxw=;
	b=4WZSXfgQCLevzv1OJKSvCL1872NSzcSw5uLgtPYpsdHgy5aF80EWBesD8SkvRJhDUIWL
	 j8GXY3q8YWCjfHC+SGcDNUm2nWUAEuOKMKf4CqW2hOp53xuVIwPx13ZjJSg3/ZlkPkniH
	 J3TzGIbMy5JVZ2Veodl/4X1is0WhHERwcwEBVC30FJnuAMSZT8cOm1P30JA2tTroTJBwY
	 AgamiDXGhur25K7CnXkO3XAHu3rCeDrdjVFA1VtViNh9cm0j3Ul3I++k10Uju/mn13Diz
	 VSdRiAJGXKfxrF5HaW1uoyHskkfgS63BfwUXmUzHxlKFX4E7Z0m2hhet5Ds94KgiPhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="G/B3ougR";
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F316860A2634
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:32:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F316860A2634
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G/B3ougR
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-8662968e4f6so1664240a34.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:32:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550353; x=1798155153; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oe90tAEuKXwhMYWbt53f55oSgxg3rhAS+NkCYLVWqxw=;
        b=G/B3ougRqh41NL2OhvU0iLW1kXSgXkM/A5SppNZwUhysvB3jQ3gQsm0SlUuweEylTO
         WjPSI7GI008+lFy79Y3aYI/9Ne8VgtEwbaoKqaz0DJDlcrBtkldJfo0W7oBo57jwH+FG
         htnnH6qDbL58qnaTIPp9yHPHZF8Werj8Trmqm+SLwAYDiy3ORYptKMCOuiOkhHkLUWZa
         PAXcQxM3nWyDRr816/eKccpF1H0hIUh5nlls8kIkWcD5utRhZ7BxWNzU7YI5OUX4rHOZ
         SxXImS0CnFHYUDBod8vZVtF5GtEKAYbs9DZlv3oe9OC4NYCb9RrImjvsDvDY0naa61rG
         UUSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550353; x=1798155153;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oe90tAEuKXwhMYWbt53f55oSgxg3rhAS+NkCYLVWqxw=;
        b=mYvi4HheUzg6iyzY2uLkHuvZD7egupV5IGybnZApEZ9skVpepcQmSR1owlGzj4wD8X
         tRM5zBLXYBcbUOSNE3FQiTHvmN5bNuQjbGIZElrGG9sJp/MN2vLh5ZQZePBu/2cBcNEH
         2yuOJYQjgETCKno0EFuvYkcVIrdMn5M4z/SklaVWnOdASSktd/TChcCNEfwDZfrjnPsI
         inF6qJLAq7+EuuqvqlE1IvFSmUjs9m9dJNL2cOdif9VEUwZ6c+IBbMDcmasctsxavfuZ
         HF40gSOQfz8uT6DwbOlkbgSAYKFMgdyQSUbm3/qnr3FyT1ecNia6xLZ8zLpnmH1gvWi0
         NECQ==
X-Forwarded-Encrypted: i=1; AL+hErHPSnJLbGJ30fch5lM2xdCuauqp3/P0cku5p+YnZv5xaNOwvHz8ZIZ6w7UcBXkTFQ8khDcWP54S3ccqViU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2940LijDXQQz+bTqZOIPoCl7Txjk5eZxsqaaqcTR3QoLN44oR
	mLyj260XM4/GxTNEtayJGZAwlK72E3ckvWDiSwlqumZvAnTghxUgCu48mhxO7kIeILGUOc2tJCy
	j6l2Tzbo1HA==
X-Received: from iobep22.prod.google.com ([2002:a05:6602:41d6:b0:9ea:3f2b:7a16])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:17a9:b0:57e:581f:f2df
 with SMTP id 5614622812f47-583bcc421famr414245b6e.3.1797550352545; Thu, 17
 Dec 2026 15:32:32 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:38 -0800
In-Reply-To: <cover.1797549893.git.bgardon@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797549893.git.bgardon@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <9063de083da8b9c9cde69d8b097605fb21db05e5.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 09/36] bpf, cgroup: default target_fd 0 to caller
 cgroup ns root for struct_ops
From: Ben Gardon <bgardon@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>, Lian Wang <lianux.mm@gmail.com>
Cc: JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, David Rientjes <rientjes@google.com>, 
	Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, Chris Down <chris@chrisdown.name>, 
	Peter Zijlstra <peterz@infradead.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	Ingo Molnar <mingo@redhat.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ben Gardon <bgardon@google.com>
Content-Type: text/plain; charset="UTF-8"

When a target fd is not provided (0) in cgroup_bpf_struct_ops_attach(),
use the root of the caller's cgroup namespace instead of interpreting
the 0 as an fd.

This lets bpftool's generated light-skeleton attach helper attach
preloaded cgroup struct_ops policies through the standard
BPF_LINK_CREATE path without needing to look up the fd of the root
cgroup.

Based on a prototype patch from Alexei Starovoitov.

Suggested-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- Replaced kernel-internal cgroup_bpf_struct_ops_attach_cgroup() helper
  with target_fd == 0 defaulting to cgroup_get_from_path("/").
---
 kernel/bpf/cgroup.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/cgroup.c b/kernel/bpf/cgroup.c
index dba22e99197d..7e0cb8390bdb 100644
--- a/kernel/bpf/cgroup.c
+++ b/kernel/bpf/cgroup.c
@@ -3266,7 +3266,15 @@ int cgroup_bpf_struct_ops_attach(struct bpf_map *map, const union bpf_attr *attr
 		return err;
 	}
 
-	cgrp = cgroup_get_from_fd(attr->link_create.target_fd);
+	/* If no target_fd is given, use the root of the caller's cgroup namespace */
+	if (attr->link_create.target_fd) {
+		cgrp = cgroup_get_from_fd(attr->link_create.target_fd);
+	} else if (!capable(CAP_SYS_ADMIN)) {
+		err = -EPERM;
+		goto cleanup;
+	} else {
+		cgrp = cgroup_get_from_path("/");
+	}
 	if (IS_ERR(cgrp)) {
 		err = PTR_ERR(cgrp);
 		goto cleanup;
-- 
2.98.0.rc1.299.g237ac43ce3-goog

