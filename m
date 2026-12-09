Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841183;
	b=t3gSJ06AbZbuEfCiVbz4pXQfYvNWaiEbB2E75Ebxs/vJVG4HUFCbuS0zCKKHyOSHIwA4
	 r/f99rMRI26YHgfD0DKUcP8+8gURv1BReyt/s/r/OFAGavhl4/qmrgsTjlo0NHX+vn5bd
	 3IYD6RQD655915suykQnZJ5R2iMEITYwO4mt2EpMQWFwpY04rBvMmJh7/uBs3nEmAVGli
	 i6/q6EZhwAHIld16OvhvUK9gYqL5PuGdh9RMXHoLwdrRr4UrYLsJM6LHZe3L++dzME6sB
	 cSJuxqs4CaXz5adr/4+7o8mQNrodFqLa4FDlJmml0D811pxhb5h5jSEMvCSysPw7nrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=/4q4j3k7ASbN/mQ+pfolvBJr+QnmS/AOTF2GJqPpFQQ=;
	b=JqChUImqYDm5y1txVhlF7nBoeZxpKyhq7PSPuo4SLx/PjQKKzFgKYhhCGg5rnMWI045A
	 yq8X99iGR6Py0GGqcMpgfiq19jUpP1ROVnv6s3Q3PmTV7Q+Yie9jqDbi70shsBH1Jb3+N
	 jUegBQBMGrut8qs299MFWs2BOASDMLmRxhh031ayHVY5PPxYlUkohiOLZi4EysK5aGimW
	 gg7BnzHmanx8q2QlI7roshWFkuS2RT1y7Ta9OHGUT7UpZsbI4Wod+2XLOO3uoMjCy7gPt
	 uBLgf/k8RK/sYj/weltYvEUOHnYoYk6aKrvllXFqE80WKtJJ6Sy1A6Ry+d9EWXjG20Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=phWPnUZ8;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1216E606A697
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 18:33:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1216E606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=phWPnUZ8
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-8643c5315b3so1945234a34.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:33:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796841182; x=1797445982; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/4q4j3k7ASbN/mQ+pfolvBJr+QnmS/AOTF2GJqPpFQQ=;
        b=phWPnUZ85fHFhviaxtF9jo5pciSrsz2MEB0prK7GgCsoOyoje/DCeITN5sEJeOUOoA
         KuL0p8SP6E+dKAdlCBoWIXQfoV49e9eTfhMZaylON3n71MiEb7kDsJfi/hPsGkacsbRv
         wgpDCEmaMC6ImDwuhxGNKmrm519ZyVrXcXDDSJXilWrY/83/P5DQn5QwxPKY1NXVWxNA
         7v4r/98U3ErevtwI9aCfKNTZueRIEDsypLx0Zjzk9/yzW5SH/jSxB/wxI+M8n3Z1YuQe
         pwIsHrggtY4Ff2UkMo2WOzLDjKICKgrDWTARqVIS1uO6LU+kn2AhP6/xHlzTJFRjLoo5
         Gu4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841182; x=1797445982;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/4q4j3k7ASbN/mQ+pfolvBJr+QnmS/AOTF2GJqPpFQQ=;
        b=znWOKgK2AR2KCM27i1Fdc1N/pc4LrXk28vB8QILd1w/nT8/Y3qyr3JI0IqgP+7dWSq
         xMCubpTi/N6KdLvjETZVpWvl6odzuPj2pVypAjpJi3qbP9txZFYJ5EfEiITOOFX2QJvX
         mUY7kKtIeey/9K9eHZExMdd/cr9TUfx314XHWG7OUIrYdauMy/2IH3a9qj5zE/cOrKFV
         svmHCZptTupHeHDY2c1lJhk24tvvAo+x3uaygI4HU3yKS0yPmO3QIeqIf/XAEgxgXQFL
         qg9QCIuEH5F5oXsrue+WWY1ZCua3u21WGGIf1wE2zfVxnH3tAkvUxPeQwmRqHfGmGhDm
         8T7g==
X-Forwarded-Encrypted: i=1; AL+hErF+BRWEZ97BNhTWPt6NSUh5AHl9cMLeGSzYUrWoA/RKe3OKYPKqkCQyiuEOh0Th0CalOy4cypXWj8EFvxA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9jOe5HnGb8kU1Pf0c5dnI91Jt3TVxzXWOfA0eM92lbyHRAtDx+
	167j7E3W94id/aEIdZEnz9KO01gBWs6yCpVA2ihMlzGFTtRpXVpKvu/7uxvh7x9AnYaRbxX53xD
	2STrjkNwnqA==
X-Received: from ilbep2-n2.prod.google.com ([2002:a05:6e02:2a02:20b0:524:772:9afe])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1819:b0:57e:c959:7910
 with SMTP id 5614622812f47-57f93d61343mr2874508b6e.13.1796841181730; Wed, 09
 Dec 2026 10:33:01 -0800 (PST)
Date: Wed,  9 Dec 2026 10:32:21 -0800
In-Reply-To: <20261209183232.2129429-1-bgardon@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209183232.2129429-1-bgardon@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209183232.2129429-3-bgardon@google.com>
Subject: [PATCH bpf-next v5 02/13] bpf: fix -Wunused-value warning in
 register_bpf_struct_ops() stub
From: Ben Gardon <bgardon@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>
Cc: JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, Lian Wang <lianux.mm@gmail.com>, benbwgardon@gmail.com, 
	bpf@vger.kernel.org, linux-mm@kvack.org, cgroups@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ben Gardon <bgardon@google.com>, 
	kernel test robot <lkp@intel.com>
Content-Type: text/plain; charset="UTF-8"

When CONFIG_BPF_JIT is disabled, the register_bpf_struct_ops() stub
macro casts st_ops to (void *) instead of (void), causing GCC to emit
-Wunused-value ("statement with no effect") under W=1 when a built-in
caller invokes register_bpf_struct_ops() on a !CONFIG_BPF_JIT config
(such as nios2-allmodconfig).

Cast to (void) to silence the warning.

Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261203132803.GZKi3lWU-lkp@intel.com/
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v4 -> v5:
- New prep patch fixing W=1 -Wunused-value warning on !CONFIG_BPF_JIT
  configs such as nios2-allmodconfig (kernel test robot).
---
 include/linux/bpf.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index 96e249bd00fb..b0efd2d4b3ea 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -2493,7 +2493,7 @@ int bpf_struct_ops_desc_init(struct bpf_struct_ops_desc *st_ops_desc,
 void bpf_map_struct_ops_info_fill(struct bpf_map_info *info, struct bpf_map *map);
 void bpf_struct_ops_desc_release(struct bpf_struct_ops_desc *st_ops_desc);
 #else
-#define register_bpf_struct_ops(st_ops, type) ({ (void *)(st_ops); 0; })
+#define register_bpf_struct_ops(st_ops, type) ({ (void)(st_ops); 0; })
 static inline bool bpf_try_module_get(const void *data, struct module *owner)
 {
 	return try_module_get(owner);
-- 
2.56.1.987.g2ec0ab4260-goog

