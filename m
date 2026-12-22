Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797935930;
	b=KM3FNDvijMbA2oly4yCXjSx+BtcZ8HHvw7+yXGfknxIHl0yXBYR7S88dsb1CHRsL0nUo
	 fwRBvjBkyyRu6wYYb5T94c9H8cjZ1IgqfPE1WaGanLWQBEmJWQ+h9ofowpNoD7Xb2llmg
	 aizR2fX+eF8yHKqFMqmPLY7DOSpo0kEFCnq7fEG3rKJrvr1gNjHBFsRKF6ybpKLgvVPNr
	 k+V5nf43r23VqMhxbc8IVJk4c6t7YmCRWt6OW4RxFXiSl2IBo4BsSzjcOcSsUuwT6blfy
	 +N+t1jtDQ1SWBc6Z+PJ5FM/QfEfbeobOpbKT/tXVRAdbWH9WDbIXzSSzmjAbxv68sew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hGuWE2CdXabJJXLCgkH91eXSr80XxcJ6ABGw5WJ56Bs=;
	b=gAwWrwETIt8tzbfFWXvO7S5JgiIDMC8HAMPEsnaZTQgJJNO8MsmWhacg1dhMy2N3pCJ3
	 +8DaPhtek8pAbJlpjA/475t1wsp3pwvU2Z/bUxlmmWxW+5GqSAqO1k9BmdykeyLJy079F
	 U96dzz02jeQMxk/B0iQmkaADNyfXGLJqxwakX7aUPCxlkFFwcGdKwOk+VLqAB8/7JxamY
	 AfCn8QRcA9/CAATjjW6tdZBvN/5JyM73mGU5+WWAlTPqixgIbt/Zj3Sx5N1IuYF8cBBL5
	 U9SgFnPyl1s4SBZdyCSN1IYG3x0nNRHSKMlyBfjsnckIFsKEmrugrw6zjO3nD91MzOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=lQO6vOUT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6219F606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:38:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6219F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=lQO6vOUT
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-865e37abe77so423906a34.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:38:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797935928; cv=none;
        d=google.com; s=arc-20260327;
        b=f22KRAXbyC/IqQ61LEbxzGtwU53UDp6lNFV51DYSFtwI0rONVX3yPEmXxtXF3Griyg
         4TkZ6Cuk89Xefpgig+ASnVNmv5GolpR+UIDwBPFHSpt5ko3irjqknVama+Q9LiblW8nx
         8dLtPsIKtFwtbvr8p7r8GkSwSzfF3I9WkwjGU+KNq117sFe06C3bGaFOZ1u95pMuiDvZ
         In2PvC/+TiGq0/oDH2OgkXrwwH5SqhlwVpFl6k0JcIzAeQd+/UOy8cAdoTMDfCjlbpOs
         IZzpGUkevIHojOonuQcIuT853TPcGhS5XSVrsZEaOFrs0BdCXRhejMvtQMFHdcmXJgZp
         8WJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hGuWE2CdXabJJXLCgkH91eXSr80XxcJ6ABGw5WJ56Bs=;
        fh=qBsYTorqCZ7J49zOGNIugCYBJwOxsSNvMwXOJqefxHc=;
        b=dCmGAWGjEPdk0Bwl+vBPPdggKiLhgZUsLcbVnOH96UKRj6dOrKq+IoiZJ+izdu1iIx
         N1o0Kr/q1nk2472w538EG2ga/OqYFp7LvRyDAWrPTBAuSV9JrxGGA3zA5v1SpyzkdheP
         QDKWRasJDlSfaB+s/XF2TdyuTV8nflpOM3nHX6jt94PnqG8DAfmh1VLmMHO6999xJZs8
         0KNKxZdD6JfG4Tk8YGZxw2gbIHt+95sIV1CPUQg2/T2oM/iCN/hfUTHlZdo7/9Gk2UP2
         4xxLhRII83ffeap2YzWa0gdCIgChFgHa0hkaJ7A5FFvFqdOOuVEKO6qJeNDvzB8Xc//e
         6VUw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797935928; x=1798540728; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hGuWE2CdXabJJXLCgkH91eXSr80XxcJ6ABGw5WJ56Bs=;
        b=lQO6vOUTFbw+o0+GqlRMi7wBDAnk0glKzpsup7zAGorOIJ9ZP827VaCjtcW+AHZ1hB
         gvIEDTvQb4xBIEn0wZiceCn6yw4lvp5vmvjCRiDs+KlUndAwD5zw04HN439QvjZVvPPV
         Ons5sPa2OwadsaodE0jLEb/48MIQh81vEgM3tu2fJ1tsNWfobdEQcm30w7F1Pcx6XrSq
         I7yodiqBqKGP8WdYbiR8jBH39r37KVYQAKU8avni+rz49sbmKge+eSf/o7moh7zRY9CP
         h44LsAu48mh8tZgsC+zs4g9TLSKxv3lwHHOW4cUkF4k3+HIwvD3t5emUVmRXWGJHuBLY
         tBBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935928; x=1798540728;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hGuWE2CdXabJJXLCgkH91eXSr80XxcJ6ABGw5WJ56Bs=;
        b=NkpF44q+ADKO24IVF5EverYryuCL1t4Zf2XOkue3wvhLP35XP6YnzzisHv7KmFW9TC
         +JeMYf9O1Hd1r9BkgZqT8glcmSJGtXO9WcPHuupwvGoCdnasUTcCQZgwWlOcrZWId8L8
         0rc7pexKfJ7bN/VAMrPgS0hClPKXeRLU7yzXTdoyPgRJWbLL4aTGjP4WRBkbJNRP59oM
         ogdVNtoJFT71RuaLQwbTfnvVX1GQV3/lPkdqX8Yt9mJvxsjiMxvGrH0CQ4pa60DMsbC5
         E9lwEx87t5rTJFSoZzqYrdW2muhAGs9+adJosR6x8NIHkqe4okurpYKs8NeMCccJMJQQ
         7HcQ==
X-Forwarded-Encrypted: i=1; AL+hErHLuJwuxQF6cjLwTSzilGOzDQWw+2mWJDGCXBRIBUhI3wwMhvIUfzMvHpLBIc6fn1s37/wOL0XZ+aKLOgA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGibXVUaHLvCfUCIR7lGStugk06Y7/x0AThysv726VsQ9eGtIIi
	j024XzsWyBarbvcwipVY9N0phjikLKJBxpkXYpp1Ljy5AT2d95pnx1F2rmuRpcF2VOswlWsvKd8
	0mo9lEhY/sO+XHrZpZ1fovJZ7sII64FbkjZ/WCtQ8bQ==
X-Gm-Gg: AZFdTZdNIwEIjh4FQzhbe3HKVXiqr/FZs2REQWo3ZoHTKV2VXIV8i3wmMKryMAk13wa
	/vQToffIZhbzQYMNyWsItCWFDmYgVHUgbHfNrhDwG/1zSyWeI6aHY7gf0TOeJ/zzeW91VlXxVOM
	M+okHxM3QH8yoH+yYjyovvXZslSKEx3dWk0KwRewtCexR2mXktiA3QedudiPbrjTJv/t1+mK6EJ
	9/Es1p8X0tEikEkZMTlIwaKSyknIBUcd+tkzch5/XQpIaynI6xK2rr1GcEW4aJm6be7duOv1ruo
	ljqjnmhz7QdYoUyQuwQYNJDS7ntLuLTEKc3EGQ10UktRdwdwPuJ4Bud9ZEMMq1Gajkz+lTkwNsk
	+muFTrESLiZ5qOW8L8zravxr0NT1oFrk+4B4aBSZfoJm7T7FGASUQt9O52G1zT/Uj
X-Received: by 2002:a05:6830:44a7:b0:866:7155:7067 with SMTP id
 46e09a7af769-86684064246mr1073443a34.30.1797935928252; Tue, 22 Dec 2026
 02:38:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-riscv-pmu-cdeleg-fixes-v1-0-180055bed085@meta.com>
In-Reply-To: <20261222-riscv-pmu-cdeleg-fixes-v1-0-180055bed085@meta.com>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Tue, 22 Dec 2026 18:38:35 +0800
X-Gm-Features: Aa3M54qrwTBL_i1e5_E6eoiZBTg859_kGhGwrpUp6MV8tjRZkuEJuZ8O8Iroe2Q
Message-ID: <CAEEQ3wnfO97pc5tTCjrw0H7aWEw9uCgEtvV2WhneHCC0nSE8EQ@mail.gmail.com>
Subject: Re: [External] [PATCH 0/7] drivers/perf: riscv: Fix various issues
 reported by sashiko in counter delegation
To: Atish Patra <atish.patra@linux.dev>
Cc: Anup Patel <anup@brainfault.org>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Charlie Jenkins <thecharlesjenkins@gmail.com>, 
	linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Atish Patra <atishp@meta.com>, Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Atish,

On Tue, Dec 22, 2026 at 5:33=E2=80=AFPM Atish Patra <atish.patra@linux.dev>=
 wrote:
>
> Address the issues reported by Sashiko's AI review [2-5] against the v10
> counter delegation series [1] currently in riscv/for-next, as noted in
> [6]. Most of the issues do not affect any regular functionality but are n=
eeded
> for correctness and to avoid unintended side effects of misconfiguration.
>

The seven Fixes tags point to v10 commits in riscv/for-next.
If v10 is reworked, those commit IDs could change. Is the idea
for the maintainer to fold the fixes into the corresponding v10
commits, or to send them upstream as separate commits alongside
v10? My understanding is the former.

Since v10 can still be updated, could you send a v11 directly,
with these seven fixes and the earlier patch
"drivers/perf: riscv: Restore SBI PMU fixes lost in a rebase"
folded into the corresponding v10 patches? That would give the
maintainer a complete series to pick up and let us review and
test the version intended for upstream.

Thanks,
Yunhui

> This series applies on top of riscv/for-next independently of [7].
> Pre-existing SBI PMU bugs (such as the unprivileged exclude_kernel
> bypass via config1) are left out intentionally and will be a part of
> a follow up series.
>
> The patches end up in a bit larger cleanup that I expected so I will
> squash these to v10 and send a v11 in case Paul prefer that approach
> as well.
>
> Tested in QEMU with OpenSBI across SBI and counter delegation modes
> (non-retentive idle, kdump, KVM with/without SBI PMU, and SBI v2.0).
> RV32 changes are compile-tested only.
>
> [1] https://lore.kernel.org/r/20261211-counter_delegation-v10-0-f1cf3eba8=
3ab@meta.com
> [2] https://lore.kernel.org/r/sashiko-outbox-263201@kernel.org
> [3] https://lore.kernel.org/r/sashiko-outbox-263247@kernel.org
> [4] https://lore.kernel.org/r/sashiko-outbox-263282@kernel.org
> [5] https://lore.kernel.org/r/sashiko-outbox-263325@kernel.org
> [6] https://lore.kernel.org/r/4ea46c9f-8b54-4d53-925a-ca541548366d@linux.=
dev
> [7] https://lore.kernel.org/r/20261215-riscv-pmu-restore-sbi-fixes-v1-1-c=
4fb790358e7@meta.com
>
> ---
> Atish Patra (7):
>       drivers/perf: riscv: Fix cyclecfg and instretcfg writes for counter=
 delegation
>       drivers/perf: riscv: Fix legacy user access with counter delegation
>       drivers/perf: riscv: Reject raw event codes wider than hpmevent
>       drivers/perf: riscv: Fix counter state inherited across kexec/kdump
>       drivers/perf: riscv: Reprogram delegated counters after suspend
>       drivers/perf: riscv: Handle missing or pre-v3.0 SBI PMU with delega=
tion
>       drivers/perf: riscv: Unify counter mask lookup and fixed-counter se=
lection
>
>  drivers/perf/riscv_pmu_sbi.c | 279 ++++++++++++++++++++++---------------=
------
>  1 file changed, 144 insertions(+), 135 deletions(-)
> ---
> base-commit: 5789f030ad976beaa78f5231fca6a6c0409853ea
> change-id: 20261216-riscv-pmu-cdeleg-fixes-52a4d8d03a32
>
> Best regards,
> --
> Atish Patra <atishp@meta.com>
>
>
