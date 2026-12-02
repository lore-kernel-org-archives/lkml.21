Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245462;
	b=dyMgBUcfuHoZ5J3Zx+XG1UwaPJXNfHvcnVAn6kmXL2Brt657GoaWk0/+UfavvKbD5xsY
	 QKVNVOGDyzXpJ7W8XNqn7N5BX/d7wXSuRxG1yNE/x3ncTYC8c6or79/DywzWBqWczENj6
	 bW7JEfk+I7gCLDXm9zVcRq2odVtFkPIrZblGmsjJgxFQ368rV7Iwr7+vIcPdZD8qHE5mp
	 vG04GpxVo/e7bqLYG4VkpE1+PdJ8L0rpj/Xi40/+q1BtWTWIaQx1stv7rfn2fTEI+1zYB
	 k2PNvPxv1uEsArdbCHb7Gta7nE4sq3v+CwI1ITtSh+SKvLVOEO2r7WKdhz385/c8fBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=VMFqbOOnPSVuUlnaOnHNHEtaVKM/qlxvAWuGIUPQzS4=;
	b=epycP12xkyem282VHeOqEKp9wOdGA15YqDAolFc3EmLZf8CYFhzkfNDA1JLwZUR7nKth
	 hiQ48qbYFn8lIZ3viBi+3Vv9NW1jcgd66WTc/zn7fexAKto2JUq0I7SH+qviFEPSB8LmC
	 Tsj8yJgpK+3Vx9FlD4eeQUpcbumVx5khHTkc+M6S6BYazEf+b7U2jPR+Fz+MBYz1YQg5t
	 ehzcjPL7ZcLEMc2jqZ1e2r093vYQKB6jnFizaJWo5uugcsZlSTFVjxZ5EP4aIct4PAHBb
	 MxwOYfnZ5CkMDpaE7+SUfsTcHRhr/wpvIYi1lBB209w0u78KxlzIOj64Ib8nF3fxudQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f6egDkJ6;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF0D1606A33E
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 21:04:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF0D1606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f6egDkJ6
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4cc89e86e4dso16150247b6e.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 13:04:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796245461; x=1796850261; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VMFqbOOnPSVuUlnaOnHNHEtaVKM/qlxvAWuGIUPQzS4=;
        b=f6egDkJ6Nr524Emwr51oG2D3Ay+cuNlm8q9DU4t746gFeDvrHQKbF0F9hRl8KhCuQZ
         39RTzCW0WU+e0sWGzfDTDRJ2Ih7FBPhHjovgEgdHLrm9XUukcwFpyVv2VTuh92JohN2R
         xeMfT+UEEFw1yShI3PRr2OxsR7a8qHv05LttMmPs7OwbAArbRXlSv5Himw5HAzwCa5wM
         GRWREndS6IzLkqE9Rqoy5gqt3d0cJPqFaNFPTA8C9h8FpxPQy7TyVoQOr7AQ5lWD9PE1
         Y3vvRdjWY892SBEQB5E+YuP1NJlqHUstzaqu7PdpuSG/is3y8V3rPRrZf5wOSUqGS4TB
         JSfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245461; x=1796850261;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VMFqbOOnPSVuUlnaOnHNHEtaVKM/qlxvAWuGIUPQzS4=;
        b=Li1vsec6dzzpHEO/2N3fdZc084Su8xK9Yz8Bo6dD4fdZotELPoAcVph5OVOPEC4KW0
         BOkoMqNAub66Lj6z3ry0SYAb34Q3AGaztYvwzR3cGIZqpzCe11DmV6iSI3tsLmgkxzcr
         a7XfpRgF49jIAZky/pmiaGompxCJqs3vdh9ZfEEXKIAM36Ur3z5er7Jm4/sRWzHoxWRD
         uR71gBIT+KBJM7hFjmRj7QJaHlUqTkTvziBuxt3vdumuQ2VnCMrGh3JbdDWHFDPDHGYK
         QmpXDrXD+oTKCjRWa6LukY8aN/OF69mVKF+CspBu1b2pddYioVxmY0remq9tvTa5AxrM
         Eeqw==
X-Forwarded-Encrypted: i=1; AL+hErFqErZ/4gRZNMauQTz3Y8Pb1IRMw/9M8cxdo6RgVWrU0OBkaXPSOqed+MrIPVEQL3SxEhRpU5wglSBCgsA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/vLvArc2Qzn4IZNGh53bUKIgJMNnH/bLHmvLD5c2AgtzWdXPav
	K48APhB6XdWa4vRl6lxUDdah6+8sym/8XuakIcqtEqF/FcD2OG5HV1uQ8dSh2273160QP5jpzgp
	mT1jaU3VkUw==
X-Received: from jagd4-n2.prod.google.com ([2002:a05:6639:4:20b0:61c:bc1d:7f6c])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:244e:b0:4f5:aa1c:d934
 with SMTP id 5614622812f47-57a0a71998fmr47771334b6e.38.1796245460319; Wed, 02
 Dec 2026 13:04:20 -0800 (PST)
Date: Wed,  2 Dec 2026 13:03:51 -0800
In-Reply-To: <20261202210415.517651-1-bgardon@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202210415.517651-1-bgardon@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202210415.517651-2-bgardon@google.com>
Subject: [PATCH bpf-next v4 01/17] bpf: mark struct oom_control's memcg field
 as TRUSTED_OR_NULL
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
	Yafang Shao <laoar.shao@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ben Gardon <bgardon@google.com>, John Fastabend <john.fastabend@gmail.com>
Content-Type: text/plain; charset="UTF-8"

From: Roman Gushchin <roman.gushchin@linux.dev>

Struct oom_control is used to describe the OOM context.
Its memcg field defines the scope of OOM: it's NULL for global
OOMs and a valid memcg pointer for memcg-scoped OOMs.
Teach bpf verifier to recognize it as trusted or NULL pointer.
It will provide the bpf OOM handler a trusted memcg pointer,
which for example is required for iterating the memcg's subtree.

Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
Acked-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Acked-by: Yafang Shao <laoar.shao@gmail.com>
Acked-by: Matt Bobrowski <mattbobrowski@google.com>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v3 -> v4:
- Fix commit message typo ("It's" -> "Its").

v3: https://lore.kernel.org/all/20260127024421.494929-6-roman.gushchin@linux.dev/

 kernel/bpf/verifier.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 8021afe783b6..6e7c5a7b2018 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -6978,6 +6978,10 @@ BTF_TYPE_SAFE_TRUSTED_OR_NULL(struct vm_area_struct) {
 	struct file *vm_file;
 };
 
+BTF_TYPE_SAFE_TRUSTED_OR_NULL(struct oom_control) {
+	struct mem_cgroup *memcg;
+};
+
 static bool type_is_rcu(struct bpf_verifier_env *env,
 			struct bpf_reg_state *reg,
 			const char *field_name, u32 btf_id)
@@ -7025,6 +7029,7 @@ static bool type_is_trusted_or_null(struct bpf_verifier_env *env,
 	BTF_TYPE_EMIT(BTF_TYPE_SAFE_TRUSTED_OR_NULL(struct dentry));
 	BTF_TYPE_EMIT(BTF_TYPE_SAFE_TRUSTED_OR_NULL(struct linux_binprm));
 	BTF_TYPE_EMIT(BTF_TYPE_SAFE_TRUSTED_OR_NULL(struct vm_area_struct));
+	BTF_TYPE_EMIT(BTF_TYPE_SAFE_TRUSTED_OR_NULL(struct oom_control));
 
 	return btf_nested_type_is_trusted(&env->log, reg, field_name, btf_id,
 					  "__safe_trusted_or_null");
-- 
2.56.1.911.g883d8bcb20-goog

