Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797527937;
	b=Mm7Lpo07/luNsPh4mqqyztZYQRTSEjr07JCtUguQ83nJ0UYRNfjR+Czg3//pGXJr6as6
	 x0lP5TMjHlvtKRPimYYGkUCA7gTue+1qL8idwDkigZlVH+qj910MLts4z71DO8un1RJni
	 KOLYItKx5tZTvwaMd6NYkRRqaXxDqDNm4RXXYzvA6TQ25mKsQ6pJFfQ1Esx2QJjZyoUiP
	 ShZ2x+0wsI5Za+GNiCAWqf0AqMIiuasvUxquZQEz+7cVNLp1jtyTShuD86+lIiShgZ9z9
	 TWwQ3z0JCl7/iWD4xd/yxofsGHf+RZP0gqLsFU+DHDXqo2/5iYzPSgXp5jFnrk57n1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7W7FsXLLJqtOpdFU6Y4S09CAsGPoFI+YFLqCmsiGEa4=;
	b=2IUAAtdntCVvC7fnaSEch7nH6BCrIes84JXs2dicwgNOaAjDoM8ZzdAmc/fph/tkC8eW
	 LdHAZCs+CBpCbDY8k4oZs3wUkMCxYPhWaHFakfXfMyY4jXHaM4ecv4tlPNkcIiXHnMM/d
	 omRxGq5DgfnXgalLvQcTtGl0yEXcPeWxHol1+Yl7406vntCBIJo2LB+PyPNASkZYt7c8c
	 uwVVlHz4kDRt+vgMFDDc7wK3lmGTs7kAgtqFH3f2KL31yQIcFXUAZ3TE7Njoz/M+2XS/M
	 kkylkrXfiAbYEk6VwPKELq4NmeLiUO0EoxS8Vu1AI6NwmrIoTmoKV+Txl3bVgqfhAew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yLJQYXjR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C067606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:18:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C067606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yLJQYXjR
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so468179b3a.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:18:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797527937; cv=none;
        d=google.com; s=arc-20260327;
        b=ktGYAMZX3XdWKvEX7M5OqPRhITq0cLBhpRpb3oz6n0Volk04EEnkNx7rWQiYNQ7KJZ
         40B1/1ttPar6R8YWRCOaIVCS9TkfWw3elrCjwUE5DBsp1O658/opPmu8NlJd33vfhOTY
         z58ZvNZIGZK6G9pNugKmf/zSEF6j80nltQZOUPGCm8+yMBn3Klq3mXxnnWgux2s95c3h
         YUCsZ5yaRIgEMEj2z9NFvSzi2ay8Gw3W3DpvCVXXP7DrywHrrT7sK/TVWVKV+r4CDohM
         CfhYvh5V26aBh92asAWfaFw/HiHBo6ZPINvsrcCbg3yqg/JvBxMMbgvlqyKLjQ5n9DMa
         t3Dg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7W7FsXLLJqtOpdFU6Y4S09CAsGPoFI+YFLqCmsiGEa4=;
        fh=HH2xrPdKg5ZoOQtuzFuzUWYRrLsf/YOzszDyuSbkAjA=;
        b=auKiYyLeEFMHcbo2Q5zaYGsvSE7u3RoY5LjiGOqfWR4fZk/hAyQfIEluTHyYTRI5Xv
         hnQdd6PcXQfuI6W5Z5NtyLYHprH83BbZGzkEH8g02sZYPd4OwT2uNeVu3ORHBoeO9Sr6
         0Lb9/o7T4BHl7IdosqxG37J9FaKdbZ6GkUnk7xwtUJtk2NLP+D6Z7R8SIq3GJ50GVm8c
         GLZpiFFDIWdoUN6cT2eMXsy2Q6IW6e1rZ3LipS8CwHQ/JTKc2DAu4FSb/FGo9x34Su0D
         Sa/63Pmm1epVc3OpP6/hVyLvyiiqNvJOGuTKuHPF1cVdsKlOgsE/0wnWweMPkXq/wQvO
         HEDQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527937; x=1798132737; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7W7FsXLLJqtOpdFU6Y4S09CAsGPoFI+YFLqCmsiGEa4=;
        b=yLJQYXjRBoeoZQjdklYWc+lKMlPHu6ebSdUhmsk3ygUaYsbAP7ZTuxo5/fIoZenp62
         CdwVCTM51cl/AEJL46Jmh9jJxSo3fHkaOx4+Y5yyp/fA3nEp/mto38TJANLjpa8LvrJO
         37T3MJZeAbyyT67pN3Kv/WynYUJXe7S6+Dx3rI4NW7w2OTdS2m6RS5vzlbyghaXUyNDV
         v20qQORoKTpD1483PGlPz/LLlre+Dogc4VNuxWgo7ROyZoHzYZWjfPjD/b8tXlT5RluV
         32kGQBCsQupGAiBYWUOeV1H6Dr+j9WqJ06JAQVEe8FjAvqAEb1xJ9rlcOJwc10uq6Hrt
         EnLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527937; x=1798132737;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7W7FsXLLJqtOpdFU6Y4S09CAsGPoFI+YFLqCmsiGEa4=;
        b=jpz0VfLh0WrvCRNjaEsJmeUihvwoBcE8T5CuLdQZQIeay3tHzwgFI0ejAJm1cMc+U1
         zWlScwsB5I0JMaFNzrxC82RmKaF/mYUE31yPRTf5Wqlyj6JTviRXRCaldzy8j6x7Hbr2
         1Nq1p7NuXlpTVrT+duW0OcMjA/55pcwnGeHaa5L2Aq/5LG01KGg/yLLgjjznW4d9obat
         boowd3+ntGXbiSQMlVKfltJz/APme1sTjR74Fm+HQLTV1o0619CjP7m+k90NkNLQ3mNU
         VvII/cN5AXrcrYidTSFmw7q4rVcDPh/HZuZKlIvmeUGv5zudOiVTmMtxJ21SnZ7yj4Le
         XS1Q==
X-Forwarded-Encrypted: i=1; AL+hErE0hKik4Sq4xEkulEfBwFC6Yfy0t47qz9J0KQc5c1DKnZF/zzPhFqmW2+8CqWQs6CHITlJSuy/0LL9MsxM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcebJXZ5f6LXAZssClqUVbl/G0r505kmpH+6WQ+5ZGBNPZrcpF
	X/19IpL8Z7IlbibBnqIwEM7/qrAxCUQGRIxKI5d17XLQxEpSw66iO+PwZKgsR+8NQEoNiZCZ+/c
	n1EoTOBsLqo0sX8mv+darcBtU0YGYkVs=
X-Gm-Gg: AZFdTZdoCEw3ZdaxajFFxlV8RdfUbB6mMT2xLEWRUZjQU1JpN/vNqGZrZaWLODxc+Fh
	+tXhm0JLSpoyq5ZB8gpmLjPQRCe68md7bsYRuhucZqxymeIGqvTO/Ru9VWBjcPWGACjDR5w2tkr
	zOKYeTew9mDJomaFcGDEq0x1z00VfkuLn1rymWPV8D0yBVQF3a60f34Lcm43X7ZoJh43hBrjBoQ
	upyzPr6nYVFOxlxfH9tcFSqfEmS4vWQVcF1q5Oyv3PNdOjP78YJY/a1197Gxc/n9o7vcTWPuOcp
	J8Gt8Wn9uQAyKT98i9aD0Jus1cM/wNkSEJ20TGhgrFsfixbBqKoVPFAPCfyTYmategWBCltInTb
	NGCUBaN5MvdAvFEqiMxTpR+jVFBTAZ1UySgz43seovvhIJD4dEQdFW1w+9V/NwrmtpZTKSEtYox
	GL+jWx1SUnj4tNew==
X-Received: by 2002:a05:6a00:1794:b0:8dd:a9c:d3ad with SMTP id
 d2e1a72fcca58-8f210617718mr2054728b3a.22.1797527936797; Thu, 17 Dec 2026
 09:18:56 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216133440.3663947-1-joshua.hahnjy@gmail.com> <20261216133440.3663947-2-joshua.hahnjy@gmail.com>
In-Reply-To: <20261216133440.3663947-2-joshua.hahnjy@gmail.com>
From: Kairui Song <ryncsn@gmail.com>
Date: Fri, 18 Dec 2026 01:18:19 +0800
X-Gm-Features: Aa3M54pJM5KpwHsEi4oDKadS_uy9sKrceA78WBN23q6_UUDr8Ikw1I2jVVVEAj8
Message-ID: <CAMgjq7Cmgh9W6YQ_2vfAaKAcyxS6CwBf1snju7+Fug420Pz9kA@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] mm/swap: make swap table allocation more reliable
 for defrag_mode
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Shakeel Butt <shakeel.butt@linux.dev>, Alexandre Ghiti <alex@ghiti.fr>, 
	Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, 
	Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 9:34=E2=80=AFPM Joshua Hahn <joshua.hahnjy@gmail.co=
m> wrote:
>
> Since commit 4c0ed883e051 ("mm/page_alloc: fix defrag_mode for
> non-reclaimable allocations"), allocations under vm.defrag_mode=3D1
> that can't reclaim can only fall back to other migratetypes if they pass
> __GFP_KSWAPD_RECLAIM. Because swap_cluster_populate() doesn't pass the
> flag in its atomic attempt, it just fails whenever there are no free
> unmovable pages and no free pageblock to claim, even when there is
> plenty of free memory that can serve the allocation request.
>
> Use GFP_ATOMIC instead of __GFP_HIGH for the atomic attempt, so that it
> wakes kswapd and can fall back to other migratetypes under defrag_mode.
> Keep __GFP_NOMEMALLOC though, so its watermark doesn't change.
>
> In a VM with vm.defrag_mode=3D1, atomic attempt failure rate across 6M
> attempts was 99.7% without this patch, and was 0.005% across 20k
> attempts with this patch.
>
> Fixes: 07adc4cf1ecd ("mm, swap: implement dynamic allocation of swap tabl=
e")
> Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
> ---
>  mm/swapfile.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index 29a53951b6283..778483e133bf2 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -587,7 +587,7 @@ swap_cluster_populate(struct swap_info_struct *si,
>                 lockdep_assert_held(&si->global_cluster_lock);
>         lockdep_assert_held(&ci->lock);
>
> -       if (!swap_cluster_alloc_table(si, ci, __GFP_HIGH | __GFP_NOMEMALL=
OC |
> +       if (!swap_cluster_alloc_table(si, ci, GFP_ATOMIC | __GFP_NOMEMALL=
OC |
>                                               __GFP_NOWARN, true))
>                 return ci;

Thanks!

Acked-by: Kairui Song <kasong@tencent.com>
