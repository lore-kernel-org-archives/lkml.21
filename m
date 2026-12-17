Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797537355;
	b=wcyb8T6zTo7glDOFuPV2FLLhj3A2YpXtpOTYKw51REaZq5kDPFMu7YNoG3K7BPE6A78c
	 b14TY+XTZ2pJBq5T1rFAFYvFrjN9Qmwq/4OgHhao8SBM9y9PV5IQbhyrKmtm5qrr5+CMD
	 WW5M1N5TzOYAAp2BwYT5UW/UWeP9qdYBAGQzq5PHJM92h4LwAbGO+kwW/e+b3hHgg4822
	 pHlvMa1YWHJ84N+ZzKguwYRm7G03Km7gE2ajpqjloNYcHLfrThYuci8Lre09fSvPwSQHT
	 V7a3WyJQq8yv2Rm5qg3ULQVVVJEMUbmBeeBwZyhFwrqR3t63K4LG4h0kr+OxuJSzqqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4gog31MshX1Jn4V2TxzrKhp/PBV/etFQqMtEgc8MM+Q=;
	b=M3ICIlF/DNdKxbnb3R46tzFjkyesEgJ1We1MPrvU5t4Bde0nNgiJQtmXTOsipBv3DXE6
	 B0uMd8BBDoI4B+YSDI8ARDwvEhK6e0oHbyeYw1VlFXNdOM0IjRSlkzYMrVW9+4d7H2vTY
	 9vpWq6UIJy8mozTRFLMAFj0hEfu1HItj/1KA49sJpbZKTBE+JeKNgaSQvFY4LwIh5wH9T
	 1ezUDSd19ir+xtUiKbJAwifH/vBUrbCQcUrC3ZIEMyBm/jSyTEFerE9L+vFoD+euypYtU
	 Jhmu4jWNm/kSeIG30qt4pLFUT9ZgK0qQX7DtidTEdSds4XoCBq+d9gAR35O7PJ0lJHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="t8lQ/wOa";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82317606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:55:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82317606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t8lQ/wOa
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so6983775e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:55:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797537354; cv=none;
        d=google.com; s=arc-20260327;
        b=SvWAZH0JsnovzDkzBFBaz8Nj1FgZXGOQFFnrdAz1fGvJPXs1dgTxjl707FlBYdOXTj
         BDiduu5TxUM45nusrcJ7tPB7Kn9sdncG7zytja1bXW5iJ9ZDStNFnO2TzOVmujwIX7WK
         t1WyBHh5j0cPszkZ+a0NFk/hU3jCxZvqdrqbAZQJnF+e47UtO5+m9vCrj1a3Mo52Ykl0
         uNr38lmNG41M3jSYorXUKxpNxHkxL0oXQrtoq8qm45F6AvnOinW3rSVgTemcYwmbspPk
         qEMeWh5KEhb8YcGvGQbXPGcqK37Onso9t/mv5JVKKAKmERRBE6rmpy8ipfjrsMlJDoE4
         b3aA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4gog31MshX1Jn4V2TxzrKhp/PBV/etFQqMtEgc8MM+Q=;
        fh=IClJtP3VMbAKHnmgxRQIexVc8IbAnYutuivd3m9JiEs=;
        b=pzyLDg4lP+WSqQMToqIdDMkNvAfIyYwPn3YECNmPryEkk/E9MXNsf3FvpCNbGIe0My
         w78M7wHK2sJlTYX97QhQNlXQDzXQpWBs2aYFOWrD2HABI7pBN90lrhJ+z310doBNgJJy
         Y+5TdQ05LOu0vE+EMr0yv2sigiTt3U4XilZBlRUiQRi3UmxRGxRuxrXFKJwTPDjPyzP8
         xsPKM7OcWqG4rUSURVDob4hmHuHPteDY/NV+r+zyjk/mJHkhrRqLHegRoN1vHXa/it95
         MGEn13rmGxSZ+ilP7aXtv3ABnrr2j19HJ5hyIpo/Oh8w5Sz4slFMm53O8tBgWTBKVQYe
         vxEg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797537354; x=1798142154; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4gog31MshX1Jn4V2TxzrKhp/PBV/etFQqMtEgc8MM+Q=;
        b=t8lQ/wOa6A3uRD1Uq1ef/PDm/e0rLK9TOGmt99DhNLK7EwOZqdfeyesNHi4+P0nKe8
         1+Bg/zxavthEcg8JT3FpFGXScJCU16I6da44ZX3/uvRq3t/uEX446r3iza1LoPydEfV6
         gPUuchSRLo7xUbbtH8bv4SpA0h/rGRAKXDme3qBV7Y+XWSZu4EyV6aDeBS3YTl4jBXBY
         7c7wJPiQWfSxb2yoERbno50VE7Wlbwu2fksEeXEOkn9YJw1x8x7o9q82w4ooaX7gD9j7
         IFtYih8lxdwmDERYCmE1QzOsmJOBkW/thzc8joIyvRdAAUba5gFaMprAXLDWu4znNbhK
         I0vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797537354; x=1798142154;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4gog31MshX1Jn4V2TxzrKhp/PBV/etFQqMtEgc8MM+Q=;
        b=c/2Qwypb0dmx6T89c1fl9j99uCRHan4yGELxqo4xVWBp3JcsNYt5qmd1ys9PAjl7Vk
         lAbYQ5EyllXFg4eoBzVjwJmZy1JI+uKlldvabMafrgA9gIgrhq5/OVALhWvzz4YeMKMd
         mUK9v1VjbLGlkpqNnYn6INW8XrVN1yeXy+cails5KlWUSwpA6GPQMSATKCORkh+7+7Wt
         YdYtpC3djyX4HPYKXBhAAfkmsgfijfQixCY7OirzWRDiTk7qOrFnK9eCc2QJZCnaPLrc
         XBkBmtlvdHpngGZnTr+CIaDw1vMrTAVneIoWucFZRD1lkIwyGYgONKDhy9k7PSBLARwV
         ikOw==
X-Forwarded-Encrypted: i=1; AL+hErHE93xV2COBB0CvO+rSTGLcxkVq0XUnuAtCYXsFQ7nl7tu1aa2sQL4STKkay86jaonQyxT+8KhiTqGXfL0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoiIJgdQIQ1M9vx56Q+lv5K1GHfDn86s9TXbqZk/NOeMYTzHnD
	ToDygYpqrOJRnNhivOXExtebw+3haKhgHRIpjNd41dsnsZG8mKGMxu8m+4cJuiRV6bX0sHK+235
	/PfhDhdfmgPSB74LcTpdIv/ZjfRcVmJs=
X-Gm-Gg: AZFdTZep1FSEAG+wqW63VzCk2hzjdlD03DNtN2aRivXo01fHRSbAmW9gy/G6mwbKsNZ
	TPP73NFgQsDKG41h0TlQxsxaARWqttDygdUch5PaEsI1stBcWdgPvc93/jZfRlJMedJxGOjzD7d
	i/i4G6yOt9h5ykK68dhoKI8g8k3ZQ4/B4zgOd9QbcDTINUic9Wt+7T5hStU7rdSL5Ri5M4WqHqX
	3GpM779dmlRvuMpSElcgr0APs9IEWKJMAI4u+qfhMClZcAIOkWXyJ70XA/9A6AVG5V5nnDaiPhA
	EQZ34Mh778q/Oc9wiZpUP7RJOjKxlP/RnQbmK3rJ4XFhHKR49foU/ggdsD5Y68Kfvk5xhDqq0p0
	LcSOuV4H4tLiqUaz6YvbMb5uRlxhPZj6eX78JuY42Ajre8MD8TKF24BfDhyJcKqLF4nJKrNlQWI
	Ky9yhHQAOr8gPhdCxNf0QRI4CnhEffXCA/ykGw8Gc=
X-Received: by 2002:a05:600c:384f:b0:4bb:6814:7391 with SMTP id
 5b1f17b1804b1-4bd9e116e16mr54811875e9.25.1797537353657; Thu, 17 Dec 2026
 11:55:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215221644.79-1-ndokutovich@gmail.com>
In-Reply-To: <20261215221644.79-1-ndokutovich@gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Thu, 17 Dec 2026 11:55:42 -0800
X-Gm-Features: Aa3M54r5yBS3X85RRJkf6I-0-2Zw0IwQIYHxfaIed3v0QX8A-VIEb789nvpN9ks
Message-ID: <CAEf4BzZ+Nf-p_5rJnU0zTFh6WwpWao-yG9pghiHE5yVX=2NfHw@mail.gmail.com>
Subject: Re: [PATCH] uprobes: Fix 32-bit offset truncation in find_active_uprobe_speculative()
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Andrii Nakryiko <andrii@kernel.org>, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 2:16=E2=80=AFPM Nikolai Dokutovich
<ndokutovich@gmail.com> wrote:
>
> find_active_uprobe_speculative() computes the probed file offset as:
>
>     offset =3D (loff_t)(vma_start_pgoff(vma) << PAGE_SHIFT) +
>              (bp_vaddr - vma->vm_start);
>
> The shift is performed in unsigned long before the cast to loff_t.  On
> 32-bit kernels pgoff_t is 32 bits, so mapping offsets at or above 4 GiB
> lose their upper bits.  The speculative lookup then searches for a uprobe
> at the truncated offset: if a uprobe exists there in the same inode,
> handle_swbp() treats the trap as a hit for that uprobe, runs the wrong
> consumer, and emulates or single-steps the wrong saved instruction from
> uprobe->arch instead of delivering SIGTRAP (or handling a real high-offse=
t
> uprobe).  If no uprobe exists at the truncated offset, a real high-offset
> uprobe misses the speculative path and falls back to mmap_read_lock().
>
> Use vaddr_to_offset(), which casts the page offset to loff_t before
> shifting and matches find_active_uprobe_rcu().
>
> Reproduced on a 32-bit i386 kernel with CONFIG_UPROBE_EVENTS=3Dy: a uprob=
e
> is registered at file offset 0 (on a nop instruction), the file is mapped
> at offset 0 and at 4 GiB, and an int3 is executed in the 4 GiB mapping.
> Before the fix the offset-0 trace event fires and the int3 is skipped
> (child exits 42); after the fix no event fires and the child is killed by
> SIGTRAP.
>
> Fixes: e0925f2dc4de ("uprobes: add speculative lockless VMA-to-inode-to-u=
probe resolution")
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> Cc: stable@vger.kernel.org
> ---
>  kernel/events/uprobes.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
>

LGTM, I assume it will go through Ingo's tree?

Acked-by: Andrii Nakryiko <andrii@kernel.org>


> diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
> index 747c680b1f6e..5c089c3fc660 100644
> --- a/kernel/events/uprobes.c
> +++ b/kernel/events/uprobes.c
> @@ -2484,8 +2484,7 @@ static struct uprobe *find_active_uprobe_speculativ=
e(unsigned long bp_vaddr)
>         if (!vm_file)
>                 return NULL;
>
> -       offset =3D (loff_t)(vma_start_pgoff(vma) << PAGE_SHIFT) +
> -               (bp_vaddr - vma->vm_start);
> +       offset =3D vaddr_to_offset(vma, bp_vaddr);
>         uprobe =3D find_uprobe_rcu(vm_file->f_inode, offset);
>         if (!uprobe)
>                 return NULL;
> --
> 2.43.0
>
>
