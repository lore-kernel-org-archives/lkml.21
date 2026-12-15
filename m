Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352177;
	b=2wUxQc0/K3XY5HnwkTYBoej6gKw3g9mah9XxJvBCYvJFfMUppJ9lpLX0b/ncNlDhktuO
	 z5XMzkCRx1E17HfQdrcN1heq1gItulKCh0sv0g7uFdSu4gMLBTGnyBgTNgWNBnA6hxjTj
	 qbUVKxv/p/Yrcwk63uXBJE2EeSTnsv/mwhVNhMT0YXgr8cq1p3z308yH05yMYp/hsmzt5
	 jr1TmsxzxJtS0hzO863XDw7+VWdzKMWGZHbEoAYLqaFbkUPBMLCQbUlXues1YhfW4IPGj
	 qJJYlZwu9cGJNyCKd+fElBsotfQneUJO8SMFOGmC7IO5HPfEc/rtVxDpmc31NKngPPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=FZFWeZWWff4f2i9dy27LsZ1wP1jG9WSJCLTlkOdwI28=;
	b=e9g1ZMLujRdFqfDlxAfLvC3zrAvdI78suweWBSf4I1HzQS07YkHfVzrl2eUTkIvqHUCC
	 oQ45HHZxNyYbshgYB6LA/meoTYm7G0YiChjY+mIzXutQk4L0HDXDPt9GRhmp4c+Qyw+OM
	 aRacRvUeI/Fz3qSZ6a0WLgf4/fQmK6Z9hkZsTDaxz/vCD3Qy5XD/3RYs8gcDi0uwsnQcT
	 YhJi8VO7zNxxBF+/9sZN1SFqSyi2y4Vl2SJlfHUQfRCRJ3CmHmLtbJHyLufRg95Xa9WnR
	 bhswSqRN6a3ZKSN2XOCoJg+BpQm+1+fG/JdKRPHKV8n0hB+MI7RxId86OISwdFQr3XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EnQJcuNV;
	arc=none smtp.remote-ip=209.85.222.49
Received: from mail-ua1-f49.google.com (mail-ua1-f49.google.com [209.85.222.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40BB7606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:29:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40BB7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EnQJcuNV
Received: by mail-ua1-f49.google.com with SMTP id a1e0cc1a2514c-990fbae94f5so434158241.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:29:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797352176; x=1797956976; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FZFWeZWWff4f2i9dy27LsZ1wP1jG9WSJCLTlkOdwI28=;
        b=EnQJcuNVfG6hbwjzY5ER1PnS1d+Kvhkft7G+I8mET0Q0+1dHoe/5bO302excJwYlcG
         GjTarwt+C5mKqNcVmY90nJPP+BHj4PgkSePFpbEXl5LuZe7Gmai5dVjc3GGUJDFOatOo
         EUw/9LzH0uMoSE11703shCPu4mOdaS/vrZGY72DGFrFrVLz3QI11a/nH8m8ZCgVf8O+J
         XkhKRJ+bwQo1QHeIJ+GB7rZoUd6J6sYVdTxU36QuAj4QaV+KRNtyfyUAYQM2cJjOnitk
         kDGThr8ACTPMzTckrsnX//BK+CrVWcz0BW7hNsJiZGjSNng7PzXTkG1SEEM1fUuNd47d
         N1Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797352176; x=1797956976;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FZFWeZWWff4f2i9dy27LsZ1wP1jG9WSJCLTlkOdwI28=;
        b=RyrtG/k26GWKut/IRkshH206xnJBN4yaXYcunotVRowNYIQ3oJTQOtAIBbvGljBLCC
         hilDGziuZ7PPJYurtn36D8ehh+dopH7aU9Ea0JAjpSBBdgwp0ARXM5Q5U6ad9Q88n3PE
         oLR+4Vb2vSMNQdBNNteOtCwUNILyuzt6wsAqXMoSxXz2bAPm8aTxtBEcw9CaO13Gcs9r
         Ux5u56qjkEPR33rEcNq7peLRwvVnXK1H8B5GLDGFvXcha7EKA2yoIo0Dn3grLVYI0U4Y
         3Jaf4/Z37zdqTYDMeGMZIYV5IxbGxZXsUlRsXs2v+f3gb2TihvNkOEDOoG2YID+I8tCQ
         6GCg==
X-Forwarded-Encrypted: i=1; AL+hErE0Ltk/C3BT1prJle60SpI9NZh2IdGsezOWJs6K2YZDWvG7cuz4cdmGSRDt4sxd0EJzDDomS354v95KIgc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVY9ekHgOOXuBppVBILtJd6zjp9YiR97JrV6mI++5UfseCOqN3
	EIaSbNRjWqVNYTo/CHfIYCieALLF7VpA4Eh8OhBMWy9gOvr28lt9gJu9
X-Gm-Gg: AZFdTZe4fl0+mV8QvwCoHsA1jjxhvW7ZsGDmbgLCZLTmQFPmFHignYvzGFQqKy5nC8c
	Web8PdleQ7kktqz7F3H3qk5e3NsFM+5egilQsHA8uFxgSfejc0wdBJnqmJ7KZcm2ITFZCrpsv82
	M/qEvOsawgFDFqxCsoHz+zwpfvJ3MwbngvaBHwWMePiSLD71p4r8LWHi6mQAxtU6vDnksMgVK1g
	9G6wI/nQuVzLzPL3TyM1IsnvqkP0ka6kkufdBmmiYjGosYjYd5NpCA8qLjPCHlScwYoYBch2Cam
	sCDhwbQYgFFcUm6GvOiGdbcBCnrZTWnNUjWd4OCcleyrU/8X9DChC+8CGXtgjA5Hs4PVQDY2iEq
	Ao9fWhi7aT8NzIN/m20s0fuyFeQD3u7URgOq9juN7evOKpj/3UZccSjwUDNMJqhsZxJhywPveiT
	zj/UAAbxHSRVIG171ayXGv9UIqtjIdV0QGPOX7UyninQFPuJiFxHdMlqFEv1nA0SjW0H9knK0zC
	8msMhDN9ggzS93n+d7ozdrc5D1V8PVBpfT4QY30Sa4dgR4TxtqvBQKV28uzGw06HIr4YCfWDkoT
	zuYcUBRtltOyfrzHx0rPw3bCmPAVZ1aI9bTzsgCZ434rOrKPlLghpEw95DwfP8G83FBSim3IanX
	lrb63OUhllzcoLXzUstxaKcX+udd4IHX3GVgkoIswfW/kdFoKfBFn2kE=
X-Received: by 2002:a05:6102:149d:b0:7cb:bda3:27ab with SMTP id ada2fe7eead31-7dbbf2efcc8mr1366977137.13.1797352175828;
        Tue, 15 Dec 2026 08:29:35 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc075fd2bsm801842137.3.2026.12.15.08.29.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:29:35 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 08:29:33 -0800
Message-Id: <DNLG65RTCVO5.297LIF1FAY5CI@gmail.com>
Cc: "Song Liu" <song@kernel.org>, "Jiri Olsa" <jolsa@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>,
 "Masami Hiramatsu" <mhiramat@kernel.org>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Mathieu Desnoyers"
 <mathieu.desnoyers@efficios.com>, "Jann Horn" <jannh@google.com>, "Oleg
 Nesterov" <oleg@redhat.com>, <bpf@vger.kernel.org>,
 <linux-trace-kernel@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v2 2/3] tracing/perf: Wait for a normal RCU
 grace period on kprobe unregister
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Steven Rostedt" <rostedt@goodmis.org>, "Qiliang Yuan"
 <qiliang.yuan@linux.dev>
In-Reply-To: <20261215111402.7fa17921@gandalf.local.home>
References: <20261214-wip-bpf-detach-kprobe-gp-bn-v2-0-b14fc1b976d5@linux.dev> <20261214-wip-bpf-detach-kprobe-gp-bn-v2-2-b14fc1b976d5@linux.dev> <20261215111402.7fa17921@gandalf.local.home>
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

On Tue, Dec 15, 2026 at 11:14 AM Steven Rostedt <rostedt@goodmis.org> wrote:
> I wonder if a better solution is to allow batching of freeing perf events?

exactly.
kprobe_multi and uprobe_multi links do the batching already.

Qiliang,
sounds like bpftrace is still using old links?
Teach it to use _multi.

we don't need these patches.

pw-bot: cr
