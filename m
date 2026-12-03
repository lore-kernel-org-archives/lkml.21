Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796278666;
	b=pvmwcJ3/zXMyj3ccmdqoHi0vdCnB0tnkkQzwVSBMf3CZV6GLdmDP94RaIdUEpMNVMaFA
	 GPm3bxinPIFCxABVw/eEpxDit8AYDwxI/w04o1NvfzWghb2avX2M+JY37ke1nsEe+PqDz
	 zdrpn2oO1NYsgqfqZGi5aWkKD+YxBW72SJYQ9Ay0lg+KmLJfkBOxJN3XndfyowQRX7zvo
	 pi/bZfahrsOZofsbKoehTo1DpKzNwgqH6WvPxlWvgpJ19ygLzopsT2rJNZvQ2RP8wHyFO
	 5V0tUndbkwDIYheTbnb335HsyYW4OJUzGHhQTf3AmBU18IMIx0kDYmxHKIIAMTlZNQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796278666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=89AqTCWV2FDEornbUUKD2Ls4TcVn0KPrCMGWus45/1U=;
	b=FzadWO3seOQEREnsgxKVuCFFdvkp1pjv9rzOqSz4NYMy3TCm6MAHLYW3rOZkgMU8HYTw
	 EESQM/1bLZX7hfXRLLfDkbyDAQ7687I+Ht5eV7Av+AvDPmQQJkcGuYjNQ7vD0CThnkNfb
	 7z2F6VBB1z63XqaVPhEUFYGAnMlEXP0xjyGQiGBWJFTy6h/l8K9KCHcDknoe5sH4PkrMC
	 2hXZPw5mZ748qPZZcV+iaz8Sp/lSf91vdLZXp7MwtUeYK+m1t2cI23qrGcu0DkeyI5Bkv
	 8lAajlOsR4CVNLz76SMYGheWf8hxS0WcnUvGd8mePCtTgtZEc+fKexfTf6MHKg4/glA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=EiJoNgpn;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0015E606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 06:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0015E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=EiJoNgpn
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b589050416so7601880c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 22:17:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796278665; x=1796883465; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=89AqTCWV2FDEornbUUKD2Ls4TcVn0KPrCMGWus45/1U=;
        b=EiJoNgpnMn56I3f3Q5yr+qjRYamIpF74RkpHjcAM6yPgmLT3q+3AebX7o9De3iEgR6
         0RXLu9u0q/miW33gDF9KuXnZFWwYn9kanrkMGlZR6E88VlYZPn9yoQMDOVcVNxfKIlg1
         z3DDidQ8LkvinwY4zkv4Vu2duiOjRaUMsfp+M=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796278665; x=1796883465;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=89AqTCWV2FDEornbUUKD2Ls4TcVn0KPrCMGWus45/1U=;
        b=g6YIAEFS2aFniH8iXEeBDMNEWg/4rO7UcwLV5qtdgeHwhj65RRMonFPSG5FWOjlJol
         NAhebCLA71dIdwwkBhN32WfupDnyv5Q0NEELsHHFKvivG4kNaM1nxvhOBT4ui/5Gu9bf
         RaveUDuFFfQ+dwInsbZ4cVdV0EAGHwFqStle5z1J7eUi9273cKjDcd8L0mpTuxnW6sMa
         o0M6cPpWqDhCxduijNASG6gt/hpaTFU4YuqeQt9Md/FTxP/pYYJ4XsyZF9/5LiAFgXvR
         +aIcozJXJBoOdNRjf+keVCuEAVt/yIOnVY3uO0KgDFN4CaEW3K49hpeuEBW8F/E8Q7rr
         utOg==
X-Forwarded-Encrypted: i=1; AL+hErH/KIT7iT1bqalg60hpz3jDxvRFxbri8qxB026uL4n2zxRhYjNbnAKsYxoDve7U4V7PpgEOKU60d62x6G8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+5TNM+0D8+OQRfQUCOGGIrk4z2/eKUxuNJEXL8Cv6OD2KTtvPj
	/wISJpI1CMWTYbneHfUH8iifpkY2poDL9I8LcPdrqUTbpq8rYIPcYM4xBp10wJtJmw==
X-Gm-Gg: AZFdTZc6DpWUi5xBzIlwwley4osSw9d77cBJ/rcjzZ/IYlJS0a+RnGIk9kI4uWzLEjV
	B1/uPHqk+Bqbry4JAqOF0wd2+dNS3R2ODDtbnNh5JJ3ZXkxRwqTsO4pCcDKCVY66iy5CB28jEqX
	2gwocAxJbeIz+GaUTryRuK0ye+ojP7whYhK2tBXmkn1QzS5/TfPj+RuUOkj1B4ISq66G4xjGFjJ
	sXNGpPH4hWkPCaY/iHqo5CfY29JXUjpN+QcyArC5tuU0ZTEIwFFwTcyCpmEjb+iJuzcYiuh+cCa
	lc+gS+rZHSiEev9/kKB+yw6AlWPDMeqrSgE2soA1POnoigs4wVwlUjKCVMY4MOfCHIo6hr370d5
	S2EloBiwG6lWr4QBLXBh+SFUkvvKueFYBZM8E6WMFsu07zIOH6sYt2hmMW84x3UYyAR9T6fVYDY
	j2t8fjQGEWWYqwSpQAXwj778tvdBGfBxab/j/DUJbYYNHavOp9QIYbDwQvCh93841gp/RV6UzK4
	hMkI51jqswkrbVEehcUTogBLIeOoabfUknHzl3nwJMVklylD2UOZHQs5mMqUGYbnsBaKCLNBNX2
	J8VkOR5Ksw41V4ookiKeZHdegoNg96Y/U27OPSd9zN/XjtlFeoBoB5ge5vCtg52ScjlI
X-Received: by 2002:a05:7301:dd83:b0:386:5adb:ac29 with SMTP id 5a478bee46e88-3865adbb03fmr35711083eec.7.1796278665069;
        Wed, 02 Dec 2026 22:17:45 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:e18c:e957:aa04:7114])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aaae4960sm89066691eec.18.2026.12.02.22.17.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:17:44 -0800 (PST)
Date: Thu, 3 Dec 2026 15:17:40 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Barry Song <baohua@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Nhat Pham <nphamcs@gmail.com>, Yosry Ahmed <yosry@kernel.org>, 
	Chris Wiseman <chriswiseman@google.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Minchan Kim <minchan@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Xueyuan Chen <xueyuan.chen21@gmail.com>, 
	Xueyuan Chen <xueyuan.chen@vivo.com>, Brian Geffon <bgeffon@google.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, Nanzhe Zhao <nzzhao@126.com>
Subject: Re: [PATCH] mm/zsmalloc: remove shrinker
Message-ID: <axEI2AOKkQakQNG7@google.com>
References: <18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com>
 <CAGsJ_4x9SGBQCy=kghFJRJ+06__kDcFvJedKLJ22tUYiNJOg6A@mail.gmail.com>
 <aw_SotsMY3wHiNcQ@google.com>
 <CAGsJ_4yuP2KhSnPzn00h9qDSjqTcs=QXmQvCbNWUPvSF9ezaVw@mail.gmail.com>
 <axDcRh5HUDWJQXfe@google.com>
 <CAGsJ_4yoogQHpxGigawTfMPEKL_A6OkfEfsmJHzDHLPS3FCUQg@mail.gmail.com>
 <axDhwDyXvP7jRmoP@google.com>
 <axDknU_Jp0asc1nS@google.com>
 <axDxrAla_MHEVROJ@google.com>
 <CAGsJ_4xFZQ1howBA-_GRwTP7n9MYmxObzAEMaTEzEGrK8FuPGg@mail.gmail.com>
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
In-Reply-To: <CAGsJ_4xFZQ1howBA-_GRwTP7n9MYmxObzAEMaTEzEGrK8FuPGg@mail.gmail.com>

Hi Barry,

On (26/12/03 13:10), Barry Song wrote:
> >  static void __init zs_stat_init(void)
> > @@ -1461,6 +1471,7 @@ void zs_free(struct zs_pool *pool, struct zs_handle *handle)
> >         struct size_class *class;
> >         int fullness;
> >         struct zspage *zspage_to_free = NULL;
> > +       bool kick_compact = false;
> >
> >         if (!zs_handle_is_allocated(handle))
> >                 return;
> > @@ -1481,6 +1492,10 @@ void zs_free(struct zs_pool *pool, struct zs_handle *handle)
> >                 } else {
> >                         kick_deferred_free(pool);
> >                 }
> > +       } else if (READ_ONCE(pool->compact_threshold) &&
> > +                  !delayed_work_pending(&pool->compact_work) &&
> > +                  zs_class_can_compact(class)) {
> > +               kick_compact = true;
> >         }
> >
> >         spin_unlock(&class->lock);
> > @@ -1488,6 +1503,8 @@ void zs_free(struct zs_pool *pool, struct zs_handle *handle)
> >         if (zspage_to_free) {
> >                 __free_zspage_lockless(zspage_to_free);
> >                 atomic_long_sub(class->pages_per_zspage, &pool->pages_allocated);
> > +       } else if (kick_compact) {
> > +               kick_deferred_compact(pool);
> >         }
> >  }
> 
> Hi Sergey,
> 
> Thanks very much for the quick patch! I'm always amazed by how
> quickly you come up with patches :-)

:)

> For both zram and zsmalloc deferred compaction, the kick is currently
> in the free path (zs_free() or slot_free()). I wonder whether we
> also need to kick compaction from the allocation path.

So allocation path doesn't create fragmentation.  It adds a new zspage,
but only if other class zspages are full.  And that new zspage with one
active element is the worst case, but there is nothing to compact: we
have all full zspages and one nearly empty zspage.  Am I missing the
point you are trying to make?
