Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798063558;
	b=zBFOnG4tKrXN+q5qpccvnIUzmHEkofftzRBxk6TbdTNT8ujVcun7s/ixil5Blh/9KorZ
	 q+xt3NK9zNro66yEccm1JQGFvXsFyFWt43D4TwwgKmQsU7exWYmXYFWCU8kM0cX6p0etg
	 EVibzUfY87q1NEUHGO3eeH+0YNrUjg68QmO3eN+xa6SzPV2p2S+WG9s0eIafrdXcGXYgf
	 O15A70MwY10q5TdOfs7yEAhjbvhyudF6JaWS0ys7cucfM0Ai5Vs/KR68lTCtj4mVtM3Eb
	 kLHAKqk10sIx0+hFwzsCGanoidZAYXcbJ5k5H/QqQLYEhgNzvbZxRBP6zDc+1No9EKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=z3QxHThYYokwExog54Uf/+BIsTrJbnI9E5sHvbYzS28=;
	b=N6+zLTNxnITdpzEnQIWV1hRiX+rmxW3wC9J9EK3NjhuCIufiNID0SAvlruSLvLsyrf4n
	 VTW/SHE/EQN+oY4YJ39eLngyhs8vjBIxs0q/YWmVQ9SuizZReuOv8dvQTkQmFtUqCubR9
	 dlyxBgpk7K+Zq7NWxPe0Fb7XC3Q09pKcUzJkinSL3YBQkZNYEO5IOpL8vg/fSjM0iXq9c
	 PTtsDAktUUQVZlWxWEMhlHACHepCkMED0rQVPS5r2guVVZRSMri9C8J/b8uEoJtaxIM1p
	 NYMFWHNSMvpjT7yOYsBW9o3giARm1a5qJ7PeR9v8twJU3dkYtzxoF/oQQQDrtXYoepw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=etsalapatis.com;
	spf=pass smtp.mailfrom=etsalapatis.com;
	dkim=pass header.d=etsalapatis.com header.i=@etsalapatis.com header.a=rsa-sha256 header.s=google header.b=saZ4r9WJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22A37606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:05:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22A37606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=etsalapatis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=etsalapatis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=etsalapatis.com header.i=@etsalapatis.com header.a=rsa-sha256 header.s=google header.b=saZ4r9WJ
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-951589aea94so212658585a.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:05:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798063556; cv=none;
        d=google.com; s=arc-20260327;
        b=KIYHgyBXa2rKRVgulAvbqBHdjsKo02VbcUTG/tl/vl74tpyWZ7IYWp4CHRuUDxC7dj
         tpiY3noiFWG3lXCFd5BlD1rDscsI4tjQl5fIStpmbRXZ/aFbkbAj1G8VjonGhTNT7LJC
         hvJ+T1fwUHvgvEdoPj3GvIu10EgbHSp25GncCzPPb/Pm/ESHbXCymg8E408wD+p+NfAE
         zCYO4wbfcvl0jIYXmFrZh5dJMbOPpQKSN/GZKE7nTkH1yyOUbwEl8gU5Txot1+edr2uj
         m6PWxE3sP2hBx/99awy49oIJCDeygxJ7rftJ3holBzkM8P9TiKKMO5nWviApF0CCy2no
         RDAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=z3QxHThYYokwExog54Uf/+BIsTrJbnI9E5sHvbYzS28=;
        fh=HfmrsJeSFDho/nEza/MvkJCZ87k8cAc+ugag+h6e72k=;
        b=drGi8Wp6aMOSZZOE+J0IZi6kIjX+uisMJksyUivuJCoGP+/e9yxmGXoY9hf0LaZfHW
         WnRGnpqDMhJmFP5/ULKhwiAdvqjEc7apifDvoQpN8J6OccZnQEWq3bzrCQn4ALtvdgRL
         pjaodwL+7ieRuVRYTAcll2wn6gI+BqlMWcZ5lXEmJXgddGV5Q/oVtV0BuMA9PANREa8o
         4FkBr2wBeUIPMSf6wdT47s76pgdsJnG//i2ZVoPcqc955Bb3LCm4EFOGl3CiR7p+f8M8
         UkR1mNzcdO8tL9OG+F1S/rzoxsBsyapp6ZdItiaz+XtZYyk2VCWVb1D0w+668X3hHiaT
         gtnQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=etsalapatis.com; s=google; t=1798063556; x=1798668356; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=z3QxHThYYokwExog54Uf/+BIsTrJbnI9E5sHvbYzS28=;
        b=saZ4r9WJeO5tQAkQmUNbGn7UTt9xe1hQ+c5UeQ5R+1SFkSxO+DPcbiO1pJvV/a1tBd
         TQ/3UC7/AIYeTnp9Nk+ZGlXsCWcw+BFtmFhFPfRTUXwMUNXeifPc8yx6oA60xumnaSlh
         FQnhYdNr8vaDvC/Bs1Nu6I3757MrJg5cMxDIVE0/CNY+7x6JTfUOxAel3IO+0RfXYY46
         +HLs64sfVUUGzC1x2MUk47hDO0lc3R9ycSl2Q7D6pzqUdlzyBgb0Oz2xzQ0L5yLRiucP
         ryg67t8dkE/9vLIkd6CU8sNmLfTEKpFMyRGovE9ZnfY6ZO0s0sxokldlAyu7E9cwu0cv
         ekHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798063556; x=1798668356;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z3QxHThYYokwExog54Uf/+BIsTrJbnI9E5sHvbYzS28=;
        b=XMXCkntzVj1wEe5GBRphIwQaw0oj9muNd8DtxeaFXOJgT+YuiToHPVSg17lHiQgxeb
         QO4Pi72w63AgCpVn9Q/PdENi6bLXlfMrXkvNFji6wejf5RbUH9uzAvf2Q4oRT0YZ5XvD
         t7EG29RT3nCQnWSaMcssM43Lrwey1PPmOCDn1YRaXKne67EFtrpVf5PgjzcuBXsUWMWo
         +y6EOr5NBClYG9HbixDkqRuYcDGdgO6hcwsDwV/YRoJUIcymfBrHl0gV7DseGr4jFXk9
         lsKLRXCVVZXz16YAeVXEI7mZJjhPHdxnWRBzcGSVqE5tcbt6J4DbeVTufqrlMUh0OsbR
         M0+A==
X-Forwarded-Encrypted: i=1; AL+hErFrG823ZgaujyPBdd0ZLYTdx77UV3KyJFZRW2xLndNpnDu69qt8rIP00swcPKIaL9TsmU0p3p+ZDQG0o8Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4+Bkb/1T4qzJ78oquMlbPryaK454/YSFTGtaeUS+J/13KREtG
	D3zOQzOqxrk9GGFkc9GhqLzVAfLZyGKcAJduS0CIS/zqgvRXHHmHKd12EJOFKTBRaSv7+KtIHY7
	+18u0iI9MSlN+CrP5JTt6xPHZjkVUDH3TbPJq/o4zUg==
X-Gm-Gg: AZFdTZe9/VU6Epctjrzg+yfP8wa/oja2f4URxLVmS9QqaqZd/UiwfKqOF8+xa5QLapm
	AxP7OxNAYo09NokAIDruiUaEEGXp/2jeV42p2ennABKvI9+a5aQC0u6JnM25Q3vgHaEqCvvPflN
	7KCJ4uTB8xr12bpKnXWPNaD+/BbLOKSAZQ+P4C46NC/cxxb+MPqyX0LBx7blDEzE9TJ03b7rGe1
	/unR3vm+e/9lqn/RTvzSfzbDnmjKgiTuLaQ+3POtc9HxoZiJC8AVEZwtlBXj+Qs1Fez1ojaErWz
	SaR+2HPtEooywh27u66F/SJzibIlJcSXI/q5ptoolrr1OAuuCt8WFgSLFnOdnJMGc6Jlw5QEeNM
	FHbK7s0x5oWuQcnHP09TuYzvNY4cpJvdenCp8uFAUF/4amtruh8LF3HGpxXE0tKAEijaLFeoG+p
	MDAkA1XPhprPselHY95Q==
X-Received: by 2002:a05:620a:c44:b0:954:6518:8b9e with SMTP id
 af79cd13be357-9562d183e82mr1238187485a.74.1798063555976; Wed, 23 Dec 2026
 14:05:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223150506.447388-1-changwoo@igalia.com>
In-Reply-To: <20261223150506.447388-1-changwoo@igalia.com>
From: Emil Tsalapatis <emil@etsalapatis.com>
Date: Wed, 23 Dec 2026 22:05:43 +0000
X-Gm-Features: Aa3M54p1UNg4CEzkVOAeYoXybwP-r_6RWw8Uhs2Fuo3d_3JPIhGrIyE5Tk_iKNM
Message-ID: <CABFh=a54WovW-EQ6k3j1dRrDqPf299bnVT7GV=xpEWGsj8ueZQ@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 0/3] selftests/bpf: libarena: Add ordered-walk
 and lockless-peek support to the rbtree
To: Changwoo Min <changwoo@igalia.com>
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Shuah Khan <shuah@kernel.org>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, david.dai@linux.dev, 
	Gavin Guo <gavinguo@igalia.com>, bpf@vger.kernel.org, sched-ext@lists.linux.dev, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	kernel-dev@igalia.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 3:05=E2=80=AFPM Changwoo Min <changwoo@igalia.com> =
wrote:
>
> A sched_ext scheduler can build a task queue on libarena's rbtree, keyed
> by vtime, in place of a vtime-ordered DSQ. Such a queue needs three thing=
s
> the tree lacks. This series adds them:
>
> - Serve equal keys in insertion order, as vtime-ordered DSQs do (1/3).
> - Add rb_next(), so that a consumer can walk past tasks it cannot run
>   in key order (2/3).
> - Cache the leftmost node and the node count, so that other CPUs can
>   peek at the head and the length without the writer's lock, like
>   scx_bpf_dsq_peek() and scx_bpf_dsq_nr_queued(). Add rb_init() and
>   rb_fini() for a tree embedded in another object (3/3).
>
> Each patch adds selftests, which run with:
>
>   $> ./test_progs -t 'libarena/test_rbtree*'
>
> Changes in v4:
> - Rebase on bpf-next. No code changes.
>
> Changes in v3:
> - Make the lockless readers static inline. A plain static function in
>   a header fails -Wunused-function under -Werror in a file that does
>   not call it (bot+bpf-ci, 3/3).
>
> Changes in v2:
> - Drop the comment on the insert helper and keep the name
>   rbnode_least_upper_bound() (Emil, 1/3).
> - Move rb_next() before the caching patch and into rbtree.bpf.c with the
>   other traversal functions (Alexei, Emil, 2/3).
> - Hand the head to its successor at the top of rb_node_remove(), before
>   an RB_ALLOC tree frees the node, so that a lockless reader never sees a
>   freed head. This drops the wrapper, was_first and the rename to
>   rbnode_remove() (Alexei, 3/3).
> - Drop the cache line alignment of the lockless fields, which showed no
>   measurable benefit (Alexei, 3/3).
> - Rename the lockless readers to rb_first_lockless(),
>   rb_first_key_lockless() and rb_nr_nodes_lockless(), and document that
>   a caller that dereferences the head must keep the node valid itself
>   (Emil, 3/3).
> - Drop __always_inline from static functions (Emil, 3/3).
> - Add Reviewed-by tags from Alexei and Emil.
> - Rebase on bpf-next.
>
> v3: https://lore.kernel.org/bpf/20261111100951.230730-1-changwoo@igalia.c=
om/
> v2: https://lore.kernel.org/bpf/20261111073416.203153-1-changwoo@igalia.c=
om/
> v1: https://lore.kernel.org/bpf/20261028060046.549097-1-changwoo@igalia.c=
om/
>
> Changwoo Min (3):
>   selftests/bpf: libarena: Order equal rbtree keys FIFO
>   selftests/bpf: libarena: Add rb_next()
>   selftests/bpf: libarena: Cache the rbtree's leftmost node and count
>
>  .../bpf/libarena/include/libarena/rbtree.h    |  57 +++-
>  .../bpf/libarena/selftests/test_rbtree.bpf.c  | 303 ++++++++++++++++++
>  .../selftests/bpf/libarena/src/rbtree.bpf.c   | 120 +++++--
>  3 files changed, 457 insertions(+), 23 deletions(-)
>

Hi Changwoo, we already merged this in the userspace version of
libarena. Do you need it
in the kernel tree? If so I can import it, the plan is to keep the two
versions in sync with the
kernel version stripped of backwards-compatibility-related baggage
(meaning it will only
guarantee bpf-next compatibility). I was waiting till I finish an
allocator overhaul before
sync'ing, but can do it now if it's useful.

>
> base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
> --
> 2.56.1
>
