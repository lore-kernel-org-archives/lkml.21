Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796781031;
	b=nINK3bxQNlrxnBIrDxTZLh8w9/rsbbPvGy1s42ydEh3xQwbp6QvmNd+PcysDUcCIYJd1
	 hvzA+VxJTE8Z94+eILkURVjDcQbOUfkXtMl5PIkJL6Lt9Mg+euU9yyP8FXmawWaRjU5oo
	 7GCHAdvWT4G/L5FJpmvH62TNyEwlO6L6K2zJQyEhvey1mCl7Hw6ZcWg/yxVuk62Kh3IWi
	 q/H/ZORl9Djc1DqcJx2xXTjnnhA+Nuvc3JwnrH3aRtjLvLKUwuw0haNnWgqGrUxP7IFZ+
	 7xFhJwtZVX1a/iPaRoX/l8VMM4UVRVD1GAfmmLlf0abBtXztFNRltRmCqsq9iYMyTVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=Z2+wV/LKdWwcNK1BuJHC2j3SL6wafkt77SVhDtE8FQ0=;
	b=2WEPCu8I4jGq//BoUM9noY9iXkW2SCKqZh6tYqZijh1foVoH2ThpM11A7ZJ7sh7kyV4B
	 hRZp5a5O4mCA8txJbzSd970hYGvfILOrJV/F7qENsMnM0CcgLcP+KoILq9NiGHSTqhTZc
	 ppygSTa89f/zbNPDDqwK/7aReVnTG6sezr39JLEosS8zB+OpUVZDlDKMgy8X/tTQEl2wb
	 u2gJbV5f840gOi167dfciuy74PnWeQrwAOzdM5tbf1GdAab0vdFhAYoZhCrX1frPguFbk
	 vCa/k0aKAkJtuzgCyUux3mjxpnWZeAA09cdOgfGqgoZUleN00AdW0kBfT0qX8utcTsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JHPWWLqJ;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1867606A320
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 01:50:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1867606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JHPWWLqJ
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so223605a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 17:50:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796781030; x=1797385830; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z2+wV/LKdWwcNK1BuJHC2j3SL6wafkt77SVhDtE8FQ0=;
        b=JHPWWLqJ2Wh1waxG3CjaK889oJCDCsGczT2eRHmGlTA3yxOCUPHOdq9Qb2x2zRZjv7
         U6qLkyPlM2EukLSOm7IJGJ6gLSKpsLgW3kKMnIdjTm+4zZeaMhhDRn8/lQ7bsYXfTizC
         djtWrlhpnW8Du18B6RLWKrkmWPn7T4VQBSrwXkAajg0CJAxYlizeo4+AoT5IfHhNGbuh
         gpi9a0WtjzftpLMcgqynHXb82lTHsBraTeK0SaeDpOOBtvRayxYp0Zje0RN7YjAlx/RM
         sneMRxjFsh8sjLWNFrCSBBDIwpzyCw2n5cKVfBPLFPgXxNVk5i8hgQ/bHv2MW70MLsXq
         tzDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796781030; x=1797385830;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z2+wV/LKdWwcNK1BuJHC2j3SL6wafkt77SVhDtE8FQ0=;
        b=hCpJBn2dvoNhjRVaaTWAeXYXTPrKGQPDCpEeurcxXnDQQLuzssJ0ghs/Wgiihgv0zF
         ZN/W4DWdbqf9EgiJsPvXmgp2/jrs/VGYIvuUHhavAtJD9JVzTHURdw6/hKX9tH4oVmX1
         vmzPevj45vBA6wGNVqghDotK/9bo7A8Nr40PnfKk6HVtOZ3O3wbMySoZzK9mEZVcUMcO
         eWgikArZq59lsqASc7T+LPgc1A6ZPzN0MJb33wOhLRDVbTRkCRtnZv2MLClyoqqioA4Q
         GZd5xJ1j7JbgqyoUEof3Q+zmFMZ2/X5Y/4sGxLa9o35H45sfdDMQ4kQSurj6JlC3zjHp
         48ZQ==
X-Forwarded-Encrypted: i=1; AL+hErHsMq3FVeigNQJe7aUHh3RVNhAocDzrkJ+tyrt0wKYDx+016E/DPvnnbbD/FXmlfgmWMIO+V9D5/ZGoT2Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqEPKXJa0SqXM4xJX+CKtpBspyCg8gywWB/d3qtB/wkYVGp4QK
	hh8aRSUWQATshBKd/yyFDZPkGE/klRahtLqRoDl2T9pVSEBILZ2QTjuT
X-Gm-Gg: AZFdTZfuENt9TaObI3sH8ZCzdTUw7ebAUmhvdH0LvGgtCA5VUNbfj9R8LsYuOTglU+x
	TbghnGp2AZRA1MEs1jXekbrfM/ifhtaKyEtfiVX5lbZEcUgLLWrzVEvDWC8vw64XHxJaBydpqFh
	T4zGFh2omTxuHoPIdwxsUYziwVjPflg5Hp6MUvYI71xLxc5UHdrC5NGaJldo+SV/Kmf71ToUY12
	V5Iuofe/d8/LlbtZKh0/p2DpzNl0NaLitrMK433+kgBLQg+L3mz5dMhBlRDJCVLQIXo+a+cOV9+
	I3/RyO209uZL3jAWrcGzDqCCBnodV6APxbrSdTzLUmWY4sZmxguqf9XGnA4Fl1Ln0LTyQLhxtIf
	OTMhAjV+Bg6c+Z7WyVU5/ckQTeDRf/eoCRXnyymyZqT9e/loiygr9sSpJer8td8rffnLs6qBBFI
	2x7GAWm5ZgQ0/wTV19dYKJ2Awq8cebTw5MQQqhrVW8z27n/1h8gykXpOantD/uAcA1coTd+GNZV
	P+7is4ydLh2OzX78PEZYBVOev6xTTYW9soqXYEEb1GdawmCmkVOyBxNPV5tPyhZgzxqF+J5HSR7
	CkcUb2eiwr7ivx59S7rqOP8gZAao3xaV6is+GWRvOt1SRkG52w==
X-Received: by 2002:a17:90b:3901:b0:3b3:7759:d2da with SMTP id 98e67ed59e1d1-3b86f177cd9mr1527638a91.5.1796781030182;
        Tue, 08 Dec 2026 17:50:30 -0800 (PST)
Received: from [127.0.1.1] ([79.176.85.71])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8703a6403sm1400366a91.1.2026.12.08.17.50.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:50:29 -0800 (PST)
From: vineash <vineash30640@gmail.com>
To: peterz@infradead.org
Cc: mingo@redhat.com, acme@kernel.org, namhyung@kernel.org,
 kan.liang@linux.intel.com, mark.rutland@arm.com,
 alexander.shishkin@linux.intel.com, jolsa@kernel.org, irogers@google.com,
 adrian.hunter@intel.com, james.clark@linaro.org,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 zhaogongyi@bytedance.com
Subject: Re: [PATCH v2] perf/core: Fix double put of the system-wide
 perf_ctx_data reference
Date: Wed, 09 Dec 2026 09:48:52 +0800
Message-ID: <179678093242.1627442.12949499853244983099@gmail.com>
In-Reply-To: <20261208112805.GV2668564@noisy.programming.kicks-ass.net>
References: <179139291278.1120510.13167877618594247003@gmail.com>
 <20261208112805.GV2668564@noisy.programming.kicks-ass.net>
Content-Type: text/plain; charset="utf-8"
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

On Tue, Dec 08, 2026 at 12:28:05PM +0100, Peter Zijlstra wrote:
> Does that work?
>
> https://patch.msgid.link/20261208093645.GT2668564%40noisy.programming.kicks-ass.net

Yes, it works. I tested it on next-20261207 in a 4-vCPU QEMU guest with
KASAN, using two reproducers: the syzkaller reproducer that found the
bug, and a minimal one that triggers it as an unprivileged user.

Without your patch, 2 of 3 runs hit the refcount underflow, after about
6 and 8 minutes. With your patch, 9 runs, about 2 hours in total, showed
no refcount warning and no KASAN report. A kmemleak scan after a
10-minute run of the unprivileged reproducer also found no leaks.

Your patch is also much simpler than mine. Please take yours and drop
my v2.

Tested-by: vineash <vineash30640@gmail.com>
