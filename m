Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796183370;
	b=Sro3Wn+kQ9eE+NZZnW89SXFz5nDUF9SrbvG/dDHYcDtiNaZdBfB9IMjHtonjcG/LzIqm
	 MWdDMVJwxmjpFKNp3UWH6AHI2z2haymAW/jkPkc02E06QvuDjBcZDsWDcTxde/w/RvmI6
	 QBGUK2zDeq41vGrgjQfnQ1aoLtHATbggBVLCWb1raYONh0hA6OKzDDi2jF2JZiaE9uKiC
	 QchVxVCQIB+GgMAQD4PJrJteLdCxJMclnY4u8jST9ITK9o/O7ceov1ZnLi74A0E7XR3TB
	 Tizxv0IOM7j+TausjBPggC/ZKcfOQFr2cJqoJZxGGrO5Hnvrsd7BpdaFA01b4TKf3qw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5ZS9emfQaqfzQsXhNBLzEfZOdQa0mHpQNugXwWtvFf0=;
	b=I1qVbpo7M/3Dfm2JOJv1xw/df7W/zEsAhcYQiqPEJ6Y3r4Wh66fvVI71RdQhwYwk3Uwz
	 JcH20pbRk4Hw2CoV6+QcoLS+hcV7hbinUfYVorcGBVP/Z0fd1MNvlTrq1Rq3zqnHBFbZq
	 4xuLE3lHnyMFK2AnMsqVtOHlh/pAt9uK9GOJgrfu9k2+5Bspj0kZJh2z4PsC1r69KF4td
	 A6/EeJShjWguCLlmSagK8c/b5k48whkM4F81TkHi+yRwKnd7ttKXXjPvuLuXWVYutb8c2
	 NxQneGvDFqPL9RcXbdFpzNxclxbNy9fCA1rgJqbdHT2udhioFWvVKlyVAstOFLP/rHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=Kbti9Ie1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 876C5606A325
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:49:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 876C5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=Kbti9Ie1
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so5015593a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:49:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796183370; cv=none;
        d=google.com; s=arc-20260327;
        b=PrhCY0gN8uFZ5FO0SVTzJcSvaEhyl4kJL3/88msyUTxs5s1cDmPGz7pOkYoMk+Hqdl
         IjDpMJuHIXQs0/HrpQCtoMVS8S4paP7PzzLFl82EZ/KULcQp4Y4YUu7y4PPySf9Iih64
         fpgPsnSLjpyafLnumSaQpwxgpsjWzYBBOesuvliTAkSXcp0025CD/ZaEFsfP6gZwnUWl
         aF9H/ND1a+ym4AhDbC6UhFFGA4ITEcV1CrjuNmFkrzD5/xzFemwxA6xbsIecNP6sNhAr
         KAjk/9FyiGi+3RDPnn+P/N86LvwG6qJ8371d/F0KBnB+11ePTnzs++rLodY4NJmc9vKV
         2ERw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5ZS9emfQaqfzQsXhNBLzEfZOdQa0mHpQNugXwWtvFf0=;
        fh=VF0nzRkwtrhiUHx6aIyFUyIQzxpg/ykTkFzoqpnCHDA=;
        b=DHM8mXp9wZMCQthA66t3yPO8gli6Ur1q2b6SXoIkr5Zib5LW+6EjNMy/x2PAEMfXyU
         6+xN02y3bOfabQEkZOLGa6uInWYUYBXO+hPy0LIrnvPvGVTNbRo200vatTqno2Ek3CDz
         6vzcAJtcILZRnS8/MGRPuIdVNxoaZcRIkRxSAsbfDX2UExUKjoVmBqzBt/jx+L9E5zAS
         uAaie86mZhe3NVe/vHeCq5W/4Ms63bM4r4xgISDHHUGYRmFOA/gN+C0LnckjRAvuwj+1
         BZBWF6uvCq/88JtUkA1aX7ArGLFmyBseGCUvXyO7XjWy0kSh+MDHXqOfN0pqbCc6s5Rk
         80wA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796183370; x=1796788170; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5ZS9emfQaqfzQsXhNBLzEfZOdQa0mHpQNugXwWtvFf0=;
        b=Kbti9Ie1utI7+hkLwTmrtVdTNwjYnznrPdTe669C01pYyyvJwoZldN1C+1D+vn4dOo
         5TKl/DEAK7Z9Y8YRG3nDInD7ZJKhZhAaPy/5bN8tCSNW3gAHlL9NLbHfNykY2qbK1yiM
         kuOXo+VE7T3t1o+mkaGY3zyBKefP8/C6IixI8UsrF4UFE1+DOgKLIqGgugRI7RsRflHS
         XCcefFeTop80zuJ7K6nep3r8ek4APAY9QN8A2YUwQno/xWb9ggx6C0M4aXPJc9NLQORs
         PxY1JX24wJwblaGO42nSedFr8pH9ygd0rmvBqat86A0gtW4RLfpzOsyvhM4UaD1q+K6P
         Ob+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183370; x=1796788170;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5ZS9emfQaqfzQsXhNBLzEfZOdQa0mHpQNugXwWtvFf0=;
        b=qoAcbokcYqoxChW8MGex3xcyL141Iy+DL01eKvpGC+UaGIapta2DMFJFqTATnwctMN
         bPjxWcGfLKp+kc4J1+SLD/LCdoZHQIxOLH5wJmzXkSfS8TmoRZr76FzQGwGtauK8DAbn
         9XTHfZT5scLkZz8MIG9+IAVGEODCD+IsLGLrBnGrjJtSKsD4HHH3JinLb6O4lGRxIuit
         c9IoSENZXZyOE4FqotgTqYUSPpjCq+2WrYZn3c5P8SeJtb/5683gdHo14TgjzjqYiaj9
         GMv/s0ZB6Y3MPMl7cyvZgqGrZghebY40EEd03BmcTXf3Kc8Ucy+IqqreGMq75pQvYoNZ
         L+wg==
X-Forwarded-Encrypted: i=1; AL+hErEnNac/kixWNtxp0DuEiWTAtvVjc+haDQ65WRc638LYxWyPQpef0hssaHzq/+7rz7/+oKlCAfrmNoxFvAM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+h8jPkOZILlHFqTo6clN9A3aqZND12S+gEVDFcU+od6L1pHjZ7
	KrO6MYOxnxyru/ii/QBOH1Al4GeEmIAWh/7NboK9CgTO0//K4fQmGmfqMxU1SlZ2xk4aXhmKKm6
	BO2B1XQ/UmaXwRprlbbIKEY2dCGoYoONn772mAMYm
X-Gm-Gg: AZFdTZecSCgJ26r2Q35mr5jwpemKqyiBPieS6KKqC+/7w/qqM0N3mtSHBmTAO5s1VhL
	jWEv4SucejHyyYkxO6hCFR6W/j+EXiNwAU6VGEVsqUmxqbGcD2Owin9iINH+OsPfiu/Pcyy+5/7
	fakT4vh9w1MJipaMxDVIyHCVle/0vPBVAFJsgAtkZuYFEQ2jivpfibRhqsBDYb2dcK6zVztM26g
	+/qihZdqaRBhs99Q/PnvuUSzs0oUP5aJu6zcdg6ijuqSgSwXeHOSa0x/wGITJIhlihvv1kkb+sQ
	n+aOgrc+2tF82gna6PQ2Pmo7RBz5UiiarqfkRrgLLFHfti/Tq5Sxf4WjqkGlN7vFjTsSEOnQeHk
	nK6eNG+1qYyfUWb/c4HBZY8F0qxnoul/0yXO9tZoU6T85f46ztJP/B1NtxFQkbq8Mf8Zk
X-Received: by 2002:a17:90b:1801:b0:3b0:9984:18c9 with SMTP id
 98e67ed59e1d1-3b41c8e16efmr37426913a91.11.1796183369704; Tue, 01 Dec 2026
 19:49:29 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124-late-2026-vma-flags-v2-0-bf3fade93064@kernel.org> <20261124-late-2026-vma-flags-v2-8-bf3fade93064@kernel.org>
In-Reply-To: <20261124-late-2026-vma-flags-v2-8-bf3fade93064@kernel.org>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 1 Dec 2026 22:49:16 -0500
X-Gm-Features: Aa3M54rT2qnYy7emnbXES_ZTDWJYVOtMkgXZQVmc4-TDaeotIlxuH4o_hlxcR7w
Message-ID: <CAHC9VhRdwy2jBUMhBirO9PocVdD2Xm0d7fwUphxn1be4k5ESkw@mail.gmail.com>
Subject: Re: [PATCH v2 08/11] selinux: convert VMA flag tests to use vma_flags_t
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, Rik van Riel <riel@surriel.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Jann Horn <jannh@google.com>, Lance Yang <lance.yang@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Matthew Brost <matthew.brost@intel.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Pedro Falcato <pfalcato@suse.de>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Leon Romanovsky <leon@kernel.org>, 
	SJ Park <sj@kernel.org>, Rakie Kim <rakie.kim@sk.com>, David Rientjes <rientjes@google.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Oleg Nesterov <oleg@redhat.com>, John Johansen <john.johansen@canonical.com>, 
	Georgia Garcia <georgia.garcia@canonical.com>, James Morris <jmorris@namei.org>, 
	"Serge E. Hallyn" <serge@hallyn.com>, Mimi Zohar <zohar@linux.ibm.com>, 
	Roberto Sassu <roberto.sassu@huawei.com>, Dmitry Kasatkin <dmitry.kasatkin@gmail.com>, 
	Eric Snowberg <eric.snowberg@oracle.com>, Fan Wu <wufan@kernel.org>, 
	Stephen Smalley <stephen.smalley.work@gmail.com>, =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	kvm@vger.kernel.org, damon@lists.linux.dev, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	apparmor@lists.ubuntu.com, linux-security-module@vger.kernel.org, 
	linux-integrity@vger.kernel.org, selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 12:11=E2=80=AFPM Lorenzo Stoakes (ARM) <ljs@kernel.=
org> wrote:
>
> Replace use of the legacy vm_flags_t flags with vma_flags_t values in the
> SELinux mmap backing file and mprotect LSM hooks.
>
> No functional change intended.
>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> Acked-by: Paul Moore <paul@paul-moore.com>
> Reviewed-by: Lance Yang <lance.yang@linux.dev>
> ---
>  security/selinux/hooks.c | 14 +++++++-------
>  1 file changed, 7 insertions(+), 7 deletions(-)

As it doesn't appear this has been picked up yet (?), I've gone ahead
and merged this patch into selinux/dev.  If you would prefer this to
go up via some other means let me know so I can drop it.

--=20
paul-moore.com
