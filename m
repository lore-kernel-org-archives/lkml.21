Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010508;
	b=nm0tYCM8g0642Q4k0UZN39EJ9siH2IIxtP/otukNuaUlIAt27GNlLmtGk3XXDFROLScD
	 A+id3cTfKQALVaNW4/KzFJtlPxEC227++Ld1A3L01YUhw84S9hL8VzqORs/IYKt9EsXhB
	 XMBWV0tcm3s5RoDfdUkOzEO+6/b854zBpD29K8meWOLUhDTXHYSJuuCjkzzmbLccNjw0Z
	 +bqEeVjPfsLcMg7dwSL/NTTDNeJmzohrtwHZ8VOHstnmHyNfw2rjMRYDMCqeRMVVr52JL
	 I24viSD8YpzHJRaT0+ewEUIX3zUvnihaZB9+PYpoiwr0ew1ObBxuzVfQjtmhrd4mgXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=g9GWdxdVxdIGkOxY5Tbk+lgGjO8eD0VHZafT5hWdJY8=;
	b=EZswdaPvvUKo4r96cGO+huufFVU1TSqYLoADuYURehN97mKDNBPOG7kjDkB/FGeGcgtD
	 LYJxfiC++OSq8oOvW0bRVnXtGQ6okCYbYrR/jb1lfSIoxqNblpDXtl4qFaTEKu6CQ9rn2
	 tz0d4EM+yDzLkOkda59VENT5vKdVKcLwsflwfaa/hkgmvm+e+XKA33gJL01ICWyqM9m4W
	 q6vKGgohlxyHBJgkzkV7OorWlsJeQVNGnYgaulnQ7PvW+k8A9JS/0QnqwMrEiMhmQsiSE
	 pNKTIzBDLkyO05027dJi9o7noyO0+TWHRqEhjUagD/f4SB1fIx9WPg4yPic7IRX0qTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=hFnQZWSO;
	arc=none smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3244606A68C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3244606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=hFnQZWSO
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67c58f18765so7546446d50.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 19:48:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796010507; x=1796615307; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=g9GWdxdVxdIGkOxY5Tbk+lgGjO8eD0VHZafT5hWdJY8=;
        b=hFnQZWSO2yMFR5GJB1/tR2c1P9G6ABfngedHwZ3M0kavH5TLLEFMtMBbLLo7tGXgnN
         Jp3AXnt4NO7cGBggOuF0XY2A3ktpcKqbqHVjxLlcdxnt7b4gqYC98S1eentMYxEAZVyl
         Y2t4ANXPIrlGYA3qmpG3ZxkOvIBXXX7llh1g0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796010507; x=1796615307;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g9GWdxdVxdIGkOxY5Tbk+lgGjO8eD0VHZafT5hWdJY8=;
        b=Sjsx6jxawhXZVDdh/CAH+zOL8ylUCjhBZ6ZSnKI3opprOCXcib4mxnYjJ3jgy2f93G
         3n8+m0mrJcp3uaka6nJt4ocJvQogQCeuLLMU1Hh15oQWhTP+Z9l166MNXf7EItRKkfv+
         AAy8GueOUB9mOaK+sA9Pvd3ZBsG2yjx/ZDhBrPXnKfIMOeoPZqga2CLsWb0kpm39t4VJ
         Yzgn5TaZSV5PqqLhftqnJnZ6CWoHzITR5WIRu8/Ri0IuoNZv7uGT72qcjv+GdiD3wBkb
         JrMDYUzB6OWUNsXl/O2vBt4aH1kIa6E4wfnW6f6tY/cjxe+GWj/tAbsKCAMutycn6/Bf
         Q5+A==
X-Forwarded-Encrypted: i=1; AL+hErFbDeqvSwYDF5r/Za6dz/vc7MsaNNHWVUfTi1fCoMVhPEQOzNs7dYaJxYM7cnsfzXBtrQWfxmf74yxORbg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+aHnslibPTIaDTBuJxd5yw84Ld1lUM549gYYpATyu5fRkN5w7i
	TaIJNlS8yGESwiEyGUSW4IOe8dJiF9HfqwG/Zx7UJncqtmiAW2TAkAjBIVUOgA4+oIM=
X-Gm-Gg: AZFdTZdFvh5yxzSVQPOrJsMxX330jMWO/tL4AV/l2A5z5WhzBvHimciLNcRJ09pVgNP
	2boBrW8jHadiQL8aUE0+6cn1trL4y3yxhwj94vDZ5bwi2+LLbODTAp7pYcUXAdndeVEkrav14yO
	HRFGoGueQ3Bd/npaBm3Y5CStLi7G3+A7nv1EklDqsKDgyeQSQfadkjV3S6X+5GjmTWuvpBk2LR0
	Tu9rkEqrtFdvI+8ITuGCHG7jeMKu/ypkDvqz7eJnLQrlFbVrOTQ9/J97FftvEnbbv43/EgkoYqM
	uJWz0OxBc5ijlUhtL/ywV7Qe/5KiVtAyGAv5S08i+T9eE80WQu2zpxXabuE+x7Uki+1D6vplfGF
	MZ58onYiOx/TizOK5UdesjfRVfo9vHZ1zr7AlZxI2D9vCGmaN2P/JUYwBw+ANICoYyDcGtCBENR
	tpXdCr7ifoXthlklISjdu0MQA8jtJEo9Jdc5Aq/JWKojmp9b6xAeddPV2bon2H4E1a9ttIRoQo3
	lmQLgQCTsVkSQAD8tvu+xCClURKYBbNVGgs9IT4/NouC42A/BdbaH3xh60DuNroCuUhjoGcMCrN
	s2PuC91tumum+fOeAo2RmzACO1LRaq8QLF453dw5ZeJj0R0znUFkCGz8i8kNr6T6jjfjd/VntrI
	CEhIOQIz7B4g7cfSo798bdkrZCiwzq93vEOtJLvLEq6LJws4CJ0ctlvvI7wF6+JIt8qIlMVW2bT
	9Y2R6dL3RGTCu6TG0vBc22+CoeJb0gYXq2sj3SLlIEDYHozvwv+LmYTU4KyJSLTzTSsv8gk6BH0
	Gzh+f3+nkE+VH189nj0ZQo=
X-Received: by 2002:a05:690e:134e:b0:67c:f0d:82d0 with SMTP id 956f58d0204a3-67df42c46c4mr12019104d50.11.1796010507100;
        Sun, 29 Nov 2026 19:48:27 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df330d552sm14535974d50.5.2026.11.29.19.48.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:48:25 -0800 (PST)
Date: Sun, 29 Nov 2026 19:48:23 -0800
Message-ID: <2cda204956868bd5e655b10feeddf473c0034be0.1796009856.git.chris@chrisdown.name>
In-Reply-To: <cover.1796009856.git.chris@chrisdown.name>
References: <cover.1796009856.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 3/3] bpf: Describe cgroup_iter's fdinfo path for paths
 which don't fit
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
    Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
    =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
    Serge Hallyn <serge.hallyn@ubuntu.com>,
    Ingo Molnar <mingo@redhat.com>,
    Peter Zijlstra <peterz@infradead.org>,
    Juri Lelli <juri.lelli@redhat.com>,
    Vincent Guittot <vincent.guittot@linaro.org>,
    Dietmar Eggemann <dietmar.eggemann@arm.com>,
    Steven Rostedt <rostedt@goodmis.org>,
    Ben Segall <bsegall@google.com>,
    Mel Gorman <mgorman@suse.de>,
    Valentin Schneider <vschneid@redhat.com>,
    K Prateek Nayak <kprateek.nayak@amd.com>,
    Yonghong Song <yonghong.song@linux.dev>,
    Alexei Starovoitov <ast@kernel.org>,
    Daniel Borkmann <daniel@iogearbox.net>,
    Andrii Nakryiko <andrii@kernel.org>,
    Eduard Zingerman <eddyz87@gmail.com>,
    Kumar Kartikeya Dwivedi <memxor@gmail.com>,
    driver-core@lists.linux.dev,
    cgroups@vger.kernel.org,
    bpf@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

bpf_iter_cgroup_show_fdinfo() says that if cgroup_path_ns() fails, buf
is an empty string and nothing is printed. That isn't the case for a
path which doesn't fit in PATH_MAX: cgroup_path_ns() now returns -E2BIG
with "..." followed by the end of the path in buf.

The end of the path is still useful to show, so let's update the comment
to say so rather than change what is printed.

(Also since we're here, let's make the comment BPF style to avoid the
wrath of Sashiko.)

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/bpf/cgroup_iter.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/cgroup_iter.c b/kernel/bpf/cgroup_iter.c
index fd51fe3d92cc..0d9c93d68325 100644
--- a/kernel/bpf/cgroup_iter.c
+++ b/kernel/bpf/cgroup_iter.c
@@ -250,8 +250,10 @@ static void bpf_iter_cgroup_show_fdinfo(const struct bpf_iter_aux_info *aux,
 		goto show_order;
 	}
 
-	/* If cgroup_path_ns() fails, buf will be an empty string, cgroup_path
-	 * will print nothing.
+	/*
+	 * If cgroup_path_ns() fails, buf will be an empty string, cgroup_path
+	 * will print nothing. The exception is a path which doesn't fit, where
+	 * buf holds "..." followed by as much of the end of the path as fits.
 	 *
 	 * Path is in the calling process's cgroup namespace.
 	 */
-- 
2.56.1

