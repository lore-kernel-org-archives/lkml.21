Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640839;
	b=0/ZSMioKbCzibQpxoOTRXXa/FuapXgyLquhMHM4Dfr8qaahXjpJTlN6SJuY7GkXVCgKY
	 2u2DK1+y1luQ76UBcnFC6IkCUS5+z1c3wnwMuCuiRZqmR4c7lE61VKnn7NjehC1/2bedC
	 PCRU3Rew2dI07k5znwAEko9Ce0W5mVrW+sCtz86rTIu8cioGp7d4s48qZ6JNRfpiwbKTf
	 kvtpsWxlO/RI5aT7M2GZ6koqEGemNjGMGBKTJoZ7EJJaB/dGn2iV+ni1c5pW1JVEosveL
	 xTRJJnrrwv4vOptngHUMt6F0C0CU9Xideb/4IcDe9PCrUZhrMJJ3grvm/BrLHDN6+bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8rYkhBjCebH+Lmml0t152YbouLW2TYpIiKc51kJ1kqg=;
	b=uzqCdoTWyVSLODqzCNLSQDiU34eRRtFLQXdnftSDc/EsW3E5pzr1HGsLsACksvZ2ELMj
	 l3O4QUkgmJv3Wpd0kUzoNVXG2ZdZhdKe7UhAq7a4nsY5t7itpZz524C4LteqoY7NpMVog
	 kTp9kT4ZCy+V2M15J9Z7NWbURySym/p6Q7BmLat0MdKnNAnp7HgnvD+0HB1uLLNvvwPSK
	 oDwkaJPYuKM1eoWDbG0kJYEFYhtY2JZXqZxEPENr2CgLrOnXEqsL8zZfzhbNgq195fXEy
	 oa6/NHFUbDCrsqmQMjwAKxiRt63siVZO92FNQKwosgjhYFqML0GCNh1I1gUkoNidDFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dGo/dJVN";
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DABA606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 10:53:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DABA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dGo/dJVN
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b43d6c3485so443954a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 02:53:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796640839; x=1797245639; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8rYkhBjCebH+Lmml0t152YbouLW2TYpIiKc51kJ1kqg=;
        b=dGo/dJVNW6oquoFFWR71MYAdyQRl46PLmzTgPxwY+dss2iE2FBfn6WEfLvRxowZj8u
         CvHU3PJ+ElrFgrVRHUnY5df1MfoaBSq/F3IO+v/6CRMAvqrMvUrHJdZb4QdrisFm9nm8
         ONO2WN1Rl+S23ronnq3K19L0cIV9rTEfbZzhLzG4iSsn/8g/abNyHiIin8+gO597oDSY
         ZEC56dZlr1BXfaU+TzGRJXfUf+vW5847RKO4hwIO2sQbXyr1l5caRPb007ANMqIz5SLD
         WfR3AOyk/2fjHwOg+FBPWzYLoEcIC4kwGMfx4PY47Z3JYRgdYwE8z1oYaj6fbVCOg9zm
         yv4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796640839; x=1797245639;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8rYkhBjCebH+Lmml0t152YbouLW2TYpIiKc51kJ1kqg=;
        b=FfisO5afjdrgwCYLgDNU6E0QHNEGjryV6gYD56jMa8KjPfL/qb4ZCJJmBN77qwo9ar
         IixG9udOpPRydx/v7ipAmuBYod1KA1WZ1bWJqi5gVxJHJ9/a9Rc+4eElJ4gzsafr3cWf
         VztsQpun4ve+3JN50gHPnJ4L5vz1awKnjLh7QSjFVpkhklbbMp0Y1r3BdSyj0PRtol7h
         aBbnjviJTuQvKbn2AZY4Jy+b0WKb0YxJ/AtFq0Kwcs7HGBDOs8IIVtluI7FG5QMNS1Q4
         bdiix5F3ttZzYGqqNYQTFXnn9uIogNVlkYVFd2KpSb6HiVxcwrD9wivhdJahOXWRh8yf
         OlbA==
X-Forwarded-Encrypted: i=1; AL+hErHXXV9chb0UHZGeA/gwhgjlqbB83LvWBu+yjR+rwGarp6KnbW7b7NuGLaY90FTnraVF3eiecbHWbXudVho=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAJdY0VwP/zqdGzParIPJfyJs0nElW98NjzRWDP0XfkJcOAXBj
	FUs+UPsrb1KcLjPs3V0K2Y5k0wteyIGIigQYFbUmFXh8lvFgZnnaBlh0
X-Gm-Gg: AZFdTZfvnx/Tb3Lu+KIEGFe67WK9GrAgNwI0CwcBYoERuf8we8KUMJ0PlpYqMyOpQ1Z
	kJYZ3LXL0Rv1DKxPu3txK2tHl7XRnkiZrydifj+Lz4cK96JorRa7CRLsfJ/G+bfA8V52cmz/WMy
	q+L/iwMGwIkf+RNLIw9HMy+ny09rTZc6JZWIMf4qfl/jpgv7FuXB8Hc5mvLuP4eD5ik27d/pvoQ
	pgB6cw7JUlPiu2FayFKbKt5pB269X95IWB3Y8fqeKRS6yrYwiVbn+ADUZMoU2npujorEPEI6Ix2
	WtUOyngqiX8ACcrMOS+VOmmg8xl15DCZPyD0T53GctbN8zWK661rRkUB0KpOH/pfotFyVXhDpio
	uiJBBtJeh6wf4h/MfFJ1rJr3zJJU2COoifqqWwcrEkm8a/a9BF0mhfY2nOTZ8SIS0qwGZlu3Yb5
	97F37/MKrjx0zhL4xBdCVl1McdPadbDja8cm+l/ofbZCFNMEbiWs6h2Z5Hyo8ISqHy7TtZ20qbe
	KFIYlypFKQSlfncqMh1BKWzYHp0YIk2uX7S/kPgyH14EUqVwP0WXSjWQMfmmpJDc4176MOolhNE
	3qPj2QsjKQqkVpo6MXG+TxndeA==
X-Received: by 2002:a17:90b:3144:b0:3b7:e58d:8cad with SMTP id 98e67ed59e1d1-3b7e58d8d35mr7409941a91.1.1796640838811;
        Mon, 07 Dec 2026 02:53:58 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d5e934sm22045181a91.10.2026.12.07.02.53.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:53:58 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	dri-devel@lists.freedesktop.org
Cc: Philipp Stanner <phasta@kernel.org>,
	Matthew Brost <matthew.brost@intel.com>,
	Danilo Krummrich <dakr@kernel.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <ckoenig.leichtzumerken@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] drm/sched: Preserve entity->rq when no schedulers are ready
Date: Mon,  7 Dec 2026 18:53:53 +0800
Message-ID: <20261207105353.1950259-1-wirsbf@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <e0705ab9-0647-4ce0-aad1-843560a65a12@igalia.com>
References: <20261206112958.929358-1-wirsbf@gmail.com> <e0705ab9-0647-4ce0-aad1-843560a65a12@igalia.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Dec 07, 2026 at 10:13:01AM +0000, Tvrtko Ursulin wrote:
> For example what if we simply did this instead of the revert:
>
> diff --git a/drivers/gpu/drm/scheduler/sched_entity.c b/drivers/gpu/drm/scheduler/sched_entity.c
> index fd59844cb989..8bf4a9847b5b 100644
> --- a/drivers/gpu/drm/scheduler/sched_entity.c
> +++ b/drivers/gpu/drm/scheduler/sched_entity.c
> @@ -630,7 +630,7 @@ void drm_sched_entity_select_rq(struct drm_sched_entity *entity)
>                  sched = drm_sched_pick_best(entity->sched_list,
>                                              entity->num_sched_list);
>          rq = sched ? sched->sched_rq[entity->rq_priority] : NULL;
> -       if (rq != entity->rq) {
> +       if (rq && rq != entity->rq) {
>                  drm_sched_rq_remove_entity(entity->rq, entity);
>                  entity->rq = rq;
>          }
>
> Doesn't that eliminate all the problems with runtime sched.ready games?

Hi Tvrtko,

Thanks for the review. That looks much cleaner.

One small detail: if we skip updating entity->rq when rq is NULL,
should we also move the num_sched_list == 1 clearing inside the
if (rq) block?

	if (rq) {
		if (rq != entity->rq) {
			drm_sched_rq_remove_entity(entity->rq, entity);
			entity->rq = rq;
		}

		if (entity->num_sched_list == 1)
			entity->sched_list = NULL;
	}

Otherwise, if a driver narrows an entity to a single scheduler via
drm_sched_entity_modify_sched() (e.g. vcn_v4_0_limit_sched()) while
that scheduler is temporarily not ready, clearing entity->sched_list
before the switch succeeds would leave entity->rq stuck on the old
scheduler permanently.

If this looks good to you, I'll send an updated patch with this
change.

Regards,
Li Sheng
