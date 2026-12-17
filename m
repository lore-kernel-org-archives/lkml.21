Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797475636;
	b=N1HnxerpgYjt1fV5V3+3fJnZkaiNrNYTCqkxJwcoEjMVMLIgK2dd70nOQtVXc8210iB5
	 dr6DVAaLFMKnluFGlOislN7e46/ff6vjuUBTcRHcTEeS6Fuzns0seBB1zVl544SFcBti4
	 l685JU+nm4aGid6DedvkyUBr8xADdueJLgWJmkHpTLNamkMHNIp+JbTZAOkV71xprT0hy
	 K3rH7PPwr4NU0S8+0KY+xXH3udV9AOB78WqyjkPVsh743Y8Q6GcmVAN3aocagWfug3xPW
	 hiQXY88x0Pe0zyJh+oZKTSyFZdnRL6QtPn92EDjGxzmZWAsfDbZEOXpM36vnpSiiIQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797475636;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=S8kox29mfpPy5g2J7dRQLeZPzKZeb2YKbB051GpuVtE=;
	b=ng79cv2EsBfgs6y0b+lqbxddAlnrdK5se8ojiJtWD1656iUwObsYYdaSs+V+MVd8K+Y9
	 T0BGAbJ+03Zj83llUzkFcASTHLX746w2baSRLhdRglpqoXhQaOU1RmJiyA5upCp2MeZEA
	 KqlW6NymfV5CIgUOoP4NvNLEIWPOAL3bMUMgYLrTxIbsZaef4roRtMW1VCsCgrmHW7un7
	 GeTA8nTNNS8WIsmrai6knL3c9Y4+7DwlveSop4PwQOHcEE7yBRSNw71RShHdgtJL4ty/R
	 2B8jAkq05OUpYOQQbGEnozYi8KCjh0X1H5TS3tNmxkOS3J57lob5FVbUpl9bfIn8rMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Agq8I8A/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B188F606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B188F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Agq8I8A/
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-560369c1dbbso144061cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:47:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797475635; cv=none;
        d=google.com; s=arc-20260327;
        b=qBwjWAMpApGv02bfUMpKG/kEUW3u/gs/i+GhrSJt+7ZQXZAaSPPr9GHxM4smDU+0o6
         aVodmg2ewhr8tiPcax+hdFibVhtVq0b+YZujjcDvoRcxqUl3uK8gHglo70/TJWdwyXed
         sJv3nZequ77bNzSi/0YbHWXHThDb7bEBzfXSEZ+9CnP10bTi5ynK8BeyGrZuahO/Mwd0
         a1sOarM0REeTvlsoXhZ+TCC9D6WQi01JiRgJAWtxhis55rEiuC2IS3OaQXWDQswt5G9K
         UjVSKlYQDgYnS2VmACR8Hfgmunw3n0hJo//e6JtIHcml6OBr5yBQ7JQzd4xXELRwDaXI
         xCOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=S8kox29mfpPy5g2J7dRQLeZPzKZeb2YKbB051GpuVtE=;
        fh=gFdr0ENO47YuG/uvh/29melYeYyIWsErMGgmw3r9exg=;
        b=UJFMGYf5ND8Ati49wW4h4bcRemKlqsCxMmJfJI5pkiS1pTtjs63uJ6nCoQjgT7DlQT
         mzWRCDP54i+vHzAaVNUwWkANHucF/lozLKx9VaplL1krv2kGl/Hx1W1QSScSg8CUAd+D
         h8VkETbENIuXEavoPqbKvhDeuBSqiDjodFKODuxNVevLr929iLsp5KOjBPie2lT14b5H
         59mN9XmWfKxBHt30ELIgPaCTE8ErQIxmnyPwNJ6pToQaf/maWgVMsh+drkBdM4SRIull
         YM8m/s7zzMDW56qnvKmJFOOsReKsQEySobm3PafZFXGSquHy8lG66tjqB2iFmS7ms+H/
         MnJQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797475635; x=1798080435; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=S8kox29mfpPy5g2J7dRQLeZPzKZeb2YKbB051GpuVtE=;
        b=Agq8I8A/5MW1Nz0Bu2O3Q5C8V2g3P4ugqrqt7B6ugazV1Nv391XtT0gZRn5Wpbu/HT
         Emg7fDZ+x65jFdxrxEB6s+jUbtxdMZ02w3QcpWhrmVB7QohD5/40I645xZGIOargVru+
         DuME6zRJbiWK1KDvPXAwWpEeiTWTgqD0UiSTRbo5ON681w7WK13595RJYdUI3teQSCCX
         QmNnZ7mmqtDA4j5B1YDE87S/ueuVW83WFRAOaeDrTlgG9hGkPFnMsrFzGEqFCpaYOBIc
         KctIHW2YQsqRwlqcUKa7BwA7ieNpSvqDczf91VToCbXMdzCf2JNoa1S4fkK7NKO6oxsZ
         VIaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797475635; x=1798080435;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S8kox29mfpPy5g2J7dRQLeZPzKZeb2YKbB051GpuVtE=;
        b=Np1ewWydbibe7ah3hKHgIfBWW1aBBMLC9TrzmV/tyO8RT4+nS5RTCLtC77EryTwt7e
         9ILNaxtwZqy6T2J/CAlyoPVcqFOmAK8bo36GN5iJkaqku+n+JWk875WOUS/4cRWBdOGZ
         F+H6wo/xqjVkCZPaMgPi1KFGkjg+Wf6UkzEbdHpTYc5aVzgSBdz37ISJ4Ki+rXdILmbT
         MiZJ4ZBk8mqRpQZSpm5xxsKRBX6KwDSTr5tT/Bo9mXVqqRBTrdk9ZmEaQdvjGgF8tHvU
         Q+ylKt8AOG8Qdge4d6YKKjynh7bXPyyT9aSUUmFKlrRBKEh6jvchtm03lGIpYvmKpD/u
         pQAQ==
X-Forwarded-Encrypted: i=1; AL+hErGKHJHiRLWZE8q3FEWOqFLYtYQa0QlJcKeQePH2mQvevX1FvyJDxPc+xwj9upIRmgDvWITFVFvdFaBm2sg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGU8VrohX0na9wb3PeV1BWJ1V++FT43LWMe18XwROIlNWkgdOGd
	zmiQ3HrxiDxH63r599LqkJhH86ygS//P+7t13co+5Gs5UQCae3Iol2lAHt0pH3MA23QvGnLUJmO
	OrkQQCJzI/poXFnvL0cnnw0G9xYGmvguchlS/FzDz
X-Gm-Gg: AZFdTZe0EfkJFUySs97NfKQFlKaSxUdM839Ywfh724gF5DF71w3FAF4a3GJ1tsaKc8G
	Rt1PnIVjVdLNnGuRmXRG7S3MHhKxsdU9XSr0+af06ajS2/67O1oVBnn1bbRsXUMqmbihKCgMQ6F
	oE7sAm7iR8X7X/z05RRyjf9+Xdi5/OR4QdWz7sj82wCdIcwF58yTtHySBLjuKCGM+1KhxnivPOa
	PANNYDKfmBqh6wEwpaSJf0XttWNMFXp7+Mt+EdI6njHno06yS+ziX527B/eTnSwnRyhGTthATC+
	rzezalvkTV8P6cB1z1uiqevdoer/g3aPgvM0Jg3x59P9qZ94rWG5bZHAI6scojg7hEE5xO/irVc
	Iu5PjOAbu5K7AHBMF+7/4gS09w0Yg5pvz09ouReiAtQxS6gArd/WmDpOsMA==
X-Received: by 2002:a05:622a:4cce:b0:55e:36d6:d6b9 with SMTP id
 d75a77b69052e-5604af2ffdcmr4952661cf.19.1797475634130; Wed, 16 Dec 2026
 18:47:14 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216210357.1287996-1-namhyung@kernel.org> <20261216210357.1287996-5-namhyung@kernel.org>
In-Reply-To: <20261216210357.1287996-5-namhyung@kernel.org>
From: Ian Rogers <irogers@google.com>
Date: Wed, 16 Dec 2026 18:47:01 -0800
X-Gm-Features: Aa3M54o2dbizc3PAC7HytNsRrgduZxTzFlmPtgTNA6Cp4GqJl2ubT9Qr79yqz1Y
Message-ID: <CAP-5=fW8MVNkdv42nc9=5SEaHaSkaK_2qe50x0JqoCaKneG7aA@mail.gmail.com>
Subject: Re: [PATCH v7 04/29] perf dso: Use rw_semaphore for dso_data locking
To: Namhyung Kim <namhyung@kernel.org>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@kernel.org>, 
	LKML <linux-kernel@vger.kernel.org>, linux-perf-users@vger.kernel.org, 
	Alireza Haghdoost <haghdoost@uber.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 1:04=E2=80=AFPM Namhyung Kim <namhyung@kernel.org> =
wrote:
>
> Add a dedicated struct rw_semaphore lock to struct dso_data and use it
> instead of dso__lock(dso) in dso_cache__free() and dso_cache__insert(),
> and add down_read()/up_read() around __dso_cache__find().
>
> Unlike mutex_lock(), rw_semaphore skips pthread locking when
> perf_singlethreaded is true and allows concurrent readers in
> multi-threaded mode without contending with dso__lock(dso).

nit: I think perf_singlethreaded needs to go, so I'm not motivated by
increase performance reliance on it :-) Do we have multi-threaded
cases needing access to dso_data?

Thanks,
Ian

>
> Signed-off-by: Namhyung Kim <namhyung@kernel.org>
> ---
>  tools/perf/util/dso.c | 22 ++++++++++++++--------
>  tools/perf/util/dso.h |  2 ++
>  2 files changed, 16 insertions(+), 8 deletions(-)
>
> diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> index 74e4ba1c0b5e1e2e..f1c5649f7b161a7a 100644
> --- a/tools/perf/util/dso.c
> +++ b/tools/perf/util/dso.c
> @@ -1109,9 +1109,10 @@ static void
>  dso_cache__free(struct dso *dso)
>  {
>         struct rb_root *root =3D &dso__data(dso)->cache;
> -       struct rb_node *next =3D rb_first(root);
> +       struct rb_node *next;
>
> -       mutex_lock(dso__lock(dso));
> +       down_write(&dso__data(dso)->lock);
> +       next =3D rb_first(root);
>         while (next) {
>                 struct dso_cache *cache;
>
> @@ -1120,7 +1121,7 @@ dso_cache__free(struct dso *dso)
>                 rb_erase(&cache->rb_node, root);
>                 free(cache);
>         }
> -       mutex_unlock(dso__lock(dso));
> +       up_write(&dso__data(dso)->lock);
>  }
>
>  static struct dso_cache *__dso_cache__find(struct dso *dso, u64 offset)
> @@ -1130,6 +1131,7 @@ static struct dso_cache *__dso_cache__find(struct d=
so *dso, u64 offset)
>         const struct rb_node *parent =3D NULL;
>         struct dso_cache *cache;
>
> +       down_read(&dso__data(dso)->lock);
>         while (*p !=3D NULL) {
>                 u64 end;
>
> @@ -1142,10 +1144,12 @@ static struct dso_cache *__dso_cache__find(struct=
 dso *dso, u64 offset)
>                 else if (offset >=3D end)
>                         p =3D &(*p)->rb_right;
>                 else
> -                       return cache;
> +                       goto out;
>         }
> -
> -       return NULL;
> +       cache =3D NULL;
> +out:
> +       up_read(&dso__data(dso)->lock);
> +       return cache;
>  }
>
>  static struct dso_cache *
> @@ -1157,7 +1161,7 @@ dso_cache__insert(struct dso *dso, struct dso_cache=
 *new)
>         struct dso_cache *cache;
>         u64 offset =3D new->offset;
>
> -       mutex_lock(dso__lock(dso));
> +       down_write(&dso__data(dso)->lock);
>         while (*p !=3D NULL) {
>                 u64 end;
>
> @@ -1178,7 +1182,7 @@ dso_cache__insert(struct dso *dso, struct dso_cache=
 *new)
>
>         cache =3D NULL;
>  out:
> -       mutex_unlock(dso__lock(dso));
> +       up_write(&dso__data(dso)->lock);
>         return cache;
>  }
>
> @@ -1902,6 +1906,7 @@ struct dso *dso__new_id(const char *name, const str=
uct dso_id *id)
>                 mutex_init(&dso->lock);
>                 refcount_set(&dso->refcnt, 1);
>                 data =3D &dso->data;
> +               init_rwsem(&data->lock);
>                 data->cache =3D RB_ROOT;
>                 data->fd =3D -1;
>                 data->status =3D DSO_DATA_STATUS_UNKNOWN;
> @@ -1940,6 +1945,7 @@ void dso__delete(struct dso *dso)
>         dso__data_close(dso);
>         auxtrace_cache__free(RC_CHK_ACCESS(dso)->auxtrace_cache);
>         dso_cache__free(dso);
> +       exit_rwsem(&RC_CHK_ACCESS(dso)->data.lock);
>         dso__free_a2l(dso);
>         dso__free_a2l_libbfd(dso);
>         dso__free_libdw(dso);
> diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
> index 1423a7348ae79993..ea3294b4fbe6edf2 100644
> --- a/tools/perf/util/dso.h
> +++ b/tools/perf/util/dso.h
> @@ -13,6 +13,7 @@
>  #include "build-id.h"
>  #include "debuginfo.h"
>  #include "mutex.h"
> +#include "rwsem.h"
>  #include "symbol.h"
>  #include <internal/rc_check.h>
>
> @@ -303,6 +304,7 @@ struct dso_cache {
>  };
>
>  struct dso_data {
> +       struct rw_semaphore lock;
>         struct rb_root   cache;
>         struct list_head open_entry;
>         int              fd;
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>
