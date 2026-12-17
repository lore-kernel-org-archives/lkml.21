Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550378;
	b=AbgqgLhl9KHhv3ieuUQ28rlRrWzpBYOoGThRUmmhVIr2QyWNiNscC/m7eZcwLHEs0yJX
	 9cAeMltV0SgEDj40lQ7R1DSV1enbcezAg8W0FQLtD/878YjKy8eGGMpb2eQtRtQX2Tpph
	 4JIP9ht72tIn44Fo4Xg+mhES+wAlT+ObeiAe0e81lBG96aoyXJPfS6cUTXwHCYeTbtmqB
	 3XmXptEdjqUjQvmChHpSOJR9N4r2/ilKsK4jYshZH+hGgYlEX7jtZnPL6pQotxYtna/Ew
	 XYeMM4WGOvYRVofhLgb5RtbUGdRClytkArnvP1kw9KfO+HQqovpToxGjkJFtq5DsqkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=zPv4w+tK9zJP0gS6e6mV0/EkOqpiL1eQe3MxXEqWEJU=;
	b=20nzA8YRA7fZGC5LXXjoIpx3WMvqxmmlZ45vR7PnB/c5Nlw/aDRa9y2dIL93N2JxDkMN
	 x3G1eMXlCupGvLLBuSrYzJuwOJH0aPLfGQoQZnSSr12oIi58Vligb8JS4DLnH2vOy9N7Y
	 acGt7k78OQQ8WL3RjVwO2rxZbHZJDZ89eB2K8ANCyW9WkWx58Jzfj6B4A0XC20QR8eB8i
	 SAagzc9qNEztUTcBCKPoSIXFGpcMt2s6WlXs22A2gnhBJ+r2LOmNIUEqJlcT50SHN6Fzq
	 Fcx2UuFtYHzURKYqAOCR6t4UKzlGCoGNLxXlPtUXNVm6uY7fDGW8xN22sWFRQYakoCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G03lvQD5;
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC16D60A3824
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:32:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC16D60A3824
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G03lvQD5
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71e03f31ff9so1136779eaf.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:32:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550376; x=1798155176; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zPv4w+tK9zJP0gS6e6mV0/EkOqpiL1eQe3MxXEqWEJU=;
        b=G03lvQD5VRm3NQVHto7gMBoVkMkEjwb1/0lBaw5g4NiWubm5UHiLKjkEP0pQhyCRUR
         mSxfInZl6VzOqoeVpQ51H+WONW5dU7he8xu5Ul9QU5n024JDvzPbPEHNV6cEslrHuH9o
         BGG2aapdl22qkJg3sV+FQEkT9/sIStQAix9/K1fce1suXMtaeVlGHRD6Uf9wYn//bOFE
         Gn+uytZ4buKosb9r5FgfTgFQFGnkunoGtmfVf4YizWLhoHVR89BZXsiFqo4T0xR2AxCh
         uyhqvdb/M+iNtDLsxhqNwLZ4mgtTXoyGeecbyaqJ9Jv9evHEIQg9Mmuzh++lKVQj3hJc
         hX1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550376; x=1798155176;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zPv4w+tK9zJP0gS6e6mV0/EkOqpiL1eQe3MxXEqWEJU=;
        b=vMEBjw90QYxbi5vx4IAzPQes67cGMXR7bybHybfoUV/cRN6PDS77rI/dv0NXKMmPts
         AL6UlVjBmnwEtiA33elr0i5ixF6dZqmBlGhRZDE2nqmQ+7EChPOM1vNmZaleM7DVci/m
         x/ub7hwBcfuGkf1eEbyZCwmiU2G9y0l4wwo2tI53ORHWcqpx2JQpqwP/yTbUGUPnPrjc
         I4U97h/ZOz50WQ0JXVpfJcjOigf5VUONmcj14ztwr+rKs/ym1hRG0FeFPUteyOuytWN4
         WMWtpw+bqvn7ovFvW7eI+shb1ZFE0IzvrnU5XytXuDTXIZgL8jDtLUcCbnmsN1MOrn/L
         Nxaw==
X-Forwarded-Encrypted: i=1; AL+hErEYObCX0FdqNdlA3Tvf4ei/v+83IiYNzAwiNjMjeJLTsBbH4C06ROiJNt+6DAqG5bfMt6QJGBRoidZFdP0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmHj66fkY8+4U/FfU7CbQP3WDW//yekgFoKP/88sgJdC/wWGJN
	xYG4z7698UhFU6asW3YAX9e+GjVcWgkgq0LF6kfcxR/dwroA85+yQd4s8Czxhs2XHfPd0JD2VSe
	uD8KkLHBlag==
X-Received: from jabgn24.prod.google.com ([2002:a05:6638:2c18:b0:61c:b6b7:f372])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1a28:b0:4fa:8d48:3a6a
 with SMTP id 5614622812f47-58272976e91mr2818171b6e.18.1797550375304; Thu, 17
 Dec 2026 15:32:55 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:56 -0800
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
Message-ID: <9e7847d80bd7df382289951d8ef34c08a35f1276.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 27/36] selftests/bpf: Enable CONFIG_PSI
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
	JP Kobryn <inwardvessel@gmail.com>, Ben Gardon <bgardon@google.com>
Content-Type: text/plain; charset="UTF-8"

From: JP Kobryn <inwardvessel@gmail.com>

Include CONFIG_PSI to allow dependent tests to build.

Suggested-by: Song Liu <song@kernel.org>
Signed-off-by: JP Kobryn <inwardvessel@gmail.com>
Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- Re-merged from proactive follow-up series.

v3 -> v4:
- Standardized subject prefix.

v3: https://lore.kernel.org/all/20260127024421.494929-17-roman.gushchin@linux.dev/
---
 tools/testing/selftests/bpf/config | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/testing/selftests/bpf/config b/tools/testing/selftests/bpf/config
index fcf6d71287a9..6ed35468e892 100644
--- a/tools/testing/selftests/bpf/config
+++ b/tools/testing/selftests/bpf/config
@@ -124,6 +124,7 @@ CONFIG_IP6_NF_IPTABLES=y
 CONFIG_IP6_NF_FILTER=y
 CONFIG_NF_NAT=y
 CONFIG_PACKET=y
+CONFIG_PSI=y
 CONFIG_RC_CORE=y
 CONFIG_SAMPLES=y
 CONFIG_SAMPLE_LIVEPATCH=m
-- 
2.98.0.rc1.299.g237ac43ce3-goog

