Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797216913;
	b=AkUmfy6rfQxSnOOWeBLmLByGEm//6fSd8jfJa1PC830f22ttW6ksbYk2pZfb9ylrTGf/
	 PxpYYdGxHur7Lx8eNS9R+XPnqsMQEd1V3eB6VwKYKI94zPJlskL0vMaTEiNkntAyE2zYj
	 POab5SrdkhX3mlvnUxKRkuhNWX7cZoK1AZksvQ9tctdTgo5O+DltIISWzW4tLXsKnk/dg
	 yH1fdu1QVzRLNFU4XfSdf+LwJOx+vhVNbk/iLHJoq1rXO1RcKPTG/GeRo/lyxFsCWu8v5
	 lpT+a5KUi6Fj90Fc81s1OeVm4v6QFiKhdifZI4z6j4yivef4OulOnESlB43B35qpJCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=hRhCIo4bjhPAkzHYzKNlWwmLKHH4+HUIIGpmvJyg6+8=;
	b=0njWOAAojDS5pTcQOfM/cYt9Tbx28MJv13cbvVHdVgoktON7rwrV6wFz9+/nqOGRvsvO
	 143yjINdaKvJrHCncyUWrJTyLC4Zkx8T7PfxqHihU6CxvbFqF0cK+xzqGx/BdxEtksXIR
	 idxUnhb7cK96QRVnJRFbnhdpBLkOMHW+6ON9ApeRWXUkMxJq8yPkYd/3kYgCubENko7NA
	 D7/DFNSpJ6kWNYZ3WeoHtFEExAYUqKxedxDrwgoRZXblOFmsdoKikcmJ2Yd2fZrVazPe1
	 CrknfZAuj2rWHiPqMKBAcgTEySrVzQ1Tjj+74Kb+ZxdYQOjhcoaxfWIDytTgU5tqomQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="O6l0B/ci";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF1B2606A336
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:55:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF1B2606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=O6l0B/ci
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-48e2d5a69c4so1324264fac.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:55:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797216912; cv=none;
        d=google.com; s=arc-20260327;
        b=Rf0GHJuC4LzD1lcDUcAjXUTk8VWgKETPoemONDufw9+5PM0TFlL7YdbB4+gJZ6dzBC
         /TqsX/lNykEe89rnkTBX7n56CScRR16xggwgXRcMcBCmmkx9Gh/dU0PGmEy355k5h7Na
         8E74FV27ioYeyNgAdo0KtaGQdrSD3p92LmOy3ibHwaOFJYRj5z2nJ1RgPVi0cPvu2X3f
         pSgaUUQ6XNPnfSQ6q32p+IL2Yn5srAICfS9HfV4iZpd1ohboGed9I0Xd8fp004raB8g7
         olyAdJnBZDSFJARKhq2PlZqDtW1TzBuOT5MFrjCL6K+TXhjPSydqldAoRg7nJBDcyTxd
         pa7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=hRhCIo4bjhPAkzHYzKNlWwmLKHH4+HUIIGpmvJyg6+8=;
        fh=bCQ2sf0lpSU+xWFZLVbX5jbGJ0UGpRj5TAYDT6OFKhU=;
        b=GoE8o/zy5IlcHl3x7Fvryf7bb3eQsf5RDB7rTdwdw+GAcED6nZrFyZDoiNePyfrQrF
         MB44vg7i5As+fFOwtqaBGXGvW2+1lIjMeXMwOqj+Hw8AMsZV8V8I1Sc0/QSQmuVs24P7
         jaASJyOHsa7O1ZH153RPwkUEy/Rbx/0MrNdHsWFFY+Lbbw2oZPhRKAIxgBsZ+/i87wsq
         WdWV5eF1jMHLHgnQQDJabpDZgMSwnJktDcvQuQcl1rjivUduwDcOjFU1AmqTBCfzUeH8
         wdGICe9mk7TDEBMxLmGYC3ThASEQ9/FzAzFJUky6Rt8whYGjYvg2StQsJVPZjJg8GOHK
         5ufQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797216912; x=1797821712; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hRhCIo4bjhPAkzHYzKNlWwmLKHH4+HUIIGpmvJyg6+8=;
        b=O6l0B/ciYcADHjMDh5j1HhW3TV/T9ITgDA7qTpz0DPA3zLo8jixcC20izHSCPps65B
         qUuGdx3+ViGeRq4hFzmc/eDe0kFzskG63xituVUjv3l+XhwJsOXuoguqiuX70NtabMhW
         4wTig5siE9OKmJh7Mnxpb9cbaGZEt7WUMKSHEW3HHTyGmaEZsPE8lpMm3XizLDCe40IP
         M+lu5g5WxU/mYSJH68gbTpiIKkSnLjuhMlkQyDw+4PwArgFjZ0JW3a9OmKiAGFHHdgRy
         nBJ5lwySFlwsqhkVNj12jw9+yDp3snfAnofxmh6amn/pNRgtFKm6AfP7jhSY44AruJml
         NULQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797216912; x=1797821712;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hRhCIo4bjhPAkzHYzKNlWwmLKHH4+HUIIGpmvJyg6+8=;
        b=MqlMUJ2uH2hdKqShHHWFembkdOd+13PICkNoThSGoW6raS2ZZTDpBg0kZDUaE9Mkvx
         p3Tvt/wPnuEvh864cmIw9ZnN8oMzdDp1Ez3f8I4wJPGrVQLwKEPHvkpL5H8Wf6vczb21
         C4OoH7VeEmMFBeAEWDUp2QlULJrb2PmWXRCxWGyLLInasG/Ea8PmeVFkyLgbXjo16atO
         7hL0DzSNEB5tsDMBvU05KREZVAlBZTiG+wo0KrHTG+Z9vUbOosFcfSPyZoWOq+9EMCeM
         iM1sSkxy0zYXvMrYfEVu9S5pc4AdgI27x4f4FKoGgkYpf4B6dY0WmMidEnxXOZGIzT19
         CTuQ==
X-Forwarded-Encrypted: i=1; AL+hErFjAJizjoBBUMBryFLSSdBtfed9Smzc1Dgdg1Wz9z/9cJavLonOwdcJZLR1d6bhvWanJlu0Ik2U+suZOA4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8PYvCg2EHTMbi8SUkVm5pcuo4IVTgK/WM+fbwhwKMfXeUrZSG5
	w2CrzlR03N3WomezCLJtt4W8Bi+jLAek3NfD4Lkln0J4AvTqgZTLhlKw7WlBfsy9p/vL5hz+ojb
	8HKrp2bKxMtroQ3ndqErxDE/JTor3EhrlynuoYXrg
X-Gm-Gg: AZFdTZc64qAW7InjrLbXzj3vAjk4xZxNM8CM36rlgsz5nzss5eq+3ZWwwJFyt99IPcH
	SNfDhKt7wM55HGEyQ4605oGfGTrWJtTxJD8d0evbY7VPGR4eDMCIY6z71drgV1UgQe2rjv/bDBR
	wyDobV2HaBFgBTVJ5dqkMkD1ckJYgd/eyS42Ta4H5vWkiEnMah9CLaUegoVp0w4h0/bwNf5WEJL
	QkQ9woK5ZS47Vho7uqY1a2fDxLajMLBNfWkAZOis4hu1A0l3OnpFGcv3CFQEghJJ1LcACib59eE
	9BZVHkIzMiZAq+oudk44LU6zwXW2DA28ZEnZvSruqlwroMZopNC57DFpIRSQ++8DcURErzyDDm3
	esWRcKUAlgKot+RUDHWACvlr7DTaUrDp1BH2TeZ/Q1b4ITw7+XJtfRUCPuZDNZKS56mRHCkJQCM
	2+ApFUglylEg==
X-Received: by 2002:a05:6870:1613:b0:4a8:b8ac:a718 with SMTP id
 586e51a60fabf-4fef5c43586mr5067733fac.54.1797216911490; Sun, 13 Dec 2026
 18:55:11 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 13 Dec 2026 21:55:10 -0500
In-Reply-To: <44d6eb01-0fee-4f42-a4d3-7d7005bd8a72@linaro.org>
References: <20261211035632.2181390-1-tsehanlin@google.com>
 <20261211035632.2181390-2-tsehanlin@google.com> <44d6eb01-0fee-4f42-a4d3-7d7005bd8a72@linaro.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Hans Lin <tsehanlin@google.com>
Date: Sun, 13 Dec 2026 21:55:10 -0500
X-Gm-Features: Aa3M54oRyJp1brKowvnOSRPqUNRfLRxNBv-r6Fi5viOm8ibCq4uPm5pf5_fuZYo
Message-ID: <CACwAPhMtHifFHjWBLbR=U-SnSd+U+PDJiFRbZGQUXO0pJm3f-g@mail.gmail.com>
Subject: Re: [PATCH 1/3] perf/core: Clamp wakeup watermark as unsigned long
To: James Clark <james.clark@linaro.org>
Cc: Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Fri, 11 Dec 2026 14:57:47 +0000
James Clark <james.clark@linaro.org> wrote:

> Isn't there the same issue for aux_watermark? Probably makes sense to
> fix both at the same time. But for this patch:
>
> Reviewed-by: James Clark <james.clark@linaro.org>

Thanks for the review and the Reviewed-by!

You're right: aux_watermark has the same 32-bit sign issue in
rb_alloc_aux() (where a large __u32 turns negative and feeds a negative
divisor into rounddown(rb->aux_head, rb->aux_watermark) in
rb_need_aux_wakeup()). Since it fixes a different commit (1a5941312414),
I plan to add it as a companion patch in v2:

  int rb_alloc_aux(struct perf_buffer *rb, struct perf_event *event,
                   pgoff_t pgoff, int nr_pages, unsigned long watermark,
                   int flags)
  ...
  if (!overwrite) {
          unsigned long max_size = (unsigned long)nr_pages << PAGE_SHIFT;

          if (!watermark)
                  watermark = min(U32_MAX, max_size / 2);

          watermark = min3(max_size, watermark, LONG_MAX / 2);
          max_order = get_order(watermark);
  }

For Patch 1 itself, besides dropping the redundant (unsigned long)
cast that David flagged, I am updating the upper clamp to LONG_MAX / 2
(to keep strict signed '>' safe on 32-bit 2 GiB buffers) and switching
the Fixes: tag to 2667de81f325 ("perf_counter: Allow for a wakeup
watermark"). Please let me know if your Reviewed-by still stands for v2.

I'll wait a day or two for any further feedback before sending v2.

Thanks,
Hans
