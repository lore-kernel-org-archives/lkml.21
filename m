Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797479089;
	b=HGOukt/xwTIj0jm07omUt3EPSA0FVb21HUAifo/hnc4GKXn3OV5rIofZpQXAkSzqBXps
	 wFYDhnjeWyxHkd8vAkZgOmCqCwWrmNKe5Die5pDpLqm5m4cel22wVYk+AfJnknj6+JSj3
	 lYDJGHnQCe5q/DGhHuDtBaMA3ymO0ETh9NLpLUusM8pKVd8IdSOKdtNp81qr1gTVpLC2J
	 0rsEGjgtp0/MBHtsxMnSaZbWqEAgQGMa09TfgQ8w8aJ5S4gW8HEAwApPRFD9/53Hl0CjM
	 lKpwTcOeyeLoCsxcvzoK7JlPL+2OgN8eSLtnFzstfvsAkN563NgTHCzGH5uGHrDvasw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XnHyVgILJIcU7zMjPsoGsjy4m2O/D64ajrY+yyIWl10=;
	b=UO+q5nBpgrHiZrlKmqAfS4wl5nHNWAyPc3tYeqKR2M9NaJSN50OHJl3nMSEF/Y+c8bfH
	 6MSUdudlbyh0iE5KrVYzXg0v8eBsX7t6AIKaF6wJxBQ4FjSDKDsk8EJBzglooHb/0RxMq
	 K1JNIsBsWMPOSuWYNhWqHdFekP8MaDDm6DJzKbDi9CqjdA9CQi/+O5NxvrvxJLi89GNh8
	 rricSon0uyDYAqlApQXBF2h9LMB09WMrt/5vmk9Cpth0mqlO9JRIs21ucapuiDb/JRYrk
	 gI/cwJusUuPZ/yI47NzC40rv45SiseFOZCuF7Gu3S7jbtTXTWNiwTI864BrzSFgOvYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RIi1M4Y+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AB85606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:44:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AB85606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RIi1M4Y+
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-560369c1dbbso160111cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:44:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797479088; cv=none;
        d=google.com; s=arc-20260327;
        b=RFD+pNJ87bvuqn+8awQ6Z+rqTrFKZflVbP4ClUCrdtQ2ueaycqdWUuzes+H8+QiXXc
         bAVlT5ts93vbnsY0dANuNJndkI16kAZTDnuFLe8T0kSfJPPqbXLZvxgLGSPm4UAKCbY3
         ekYaOU4sICZR/edIYNGBuQbBUGCI23WjrQ8jU7CXQi7obyQ4H3c5/ey4Og9ViGUCHjH7
         XP2+uBDLGyQ5NnB1scx9qR+YZodQJNV1HuVZYXPka2nb7ro097NAIbPu9IfWxZ7cUsQp
         01YlXOP7MuaFRdsvewZsdKkg7WgiQqiSNzyGrv9ibxzU3tVqakguJA4qP2jYgzRaw/JD
         P9OQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XnHyVgILJIcU7zMjPsoGsjy4m2O/D64ajrY+yyIWl10=;
        fh=u0kVRw4CEnPECEL0MzpUyc5J2M2dMFe8+didVdXW6nI=;
        b=Y9AdzW7Vrbb+S8l21W8JrZllVB5acX3gzFTX97Y7pzOsvVo8L58lrSUf3aq2GZs8l7
         8/lk59dnTNGT8fgszv4Kqy6l7+43vH6dd7PG6DXTTQZ46zWimYeSq7HeZwg1VVbTG2aE
         1G7gCtD3zdnzyxksbheykOFfub0tsI+eUeuOsdLFUfTuF8SpnDgOUYPL9ZYzDGy7yxYB
         Gsjrkgyb0V4Et+eQq7DtDL6IknRtCjVWVl3vPayxI4pHsdFHcjNbQGrxQBluxfumKpOX
         26OJbSW6/3eph9h44pbhQCflLtSv5D4nVD5r2YGhqFvMTzWTLKZ5qOn5NLFdjVYQ30sc
         xlsA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797479088; x=1798083888; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XnHyVgILJIcU7zMjPsoGsjy4m2O/D64ajrY+yyIWl10=;
        b=RIi1M4Y+IN3VWh1gyUpKYFRtWSLRhZeExpIYHCtc/+BcJ65hX6WJDgEL/u/lKG3pyJ
         O2ECoVuqvVQl6TQHXyuZArax5tcxUdWObX1MbV+GR5tvwYapGAOe/On8JPQ9WbdPhiVs
         XtbFrX75qAdwFQm9BfpllTGDPji2Bw1Km0H2IvCJrg8n/DASrLQwsyA6+SgV5YjMai1W
         Kw/aGGAOrOnhuQd+N7yJg4MFEbbmNH5w9HFq93loza7OxlPdvZWRWQZQKaybGOHOOZnI
         qIVsT820WS0oSMer/4vkDVXXVdhxZhvl7itWDWZTEC0YedqhLHH7R7945r8SARAUS8D9
         h9wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479088; x=1798083888;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XnHyVgILJIcU7zMjPsoGsjy4m2O/D64ajrY+yyIWl10=;
        b=2gb32a5K7UsRGwN1a+GSxmTruYNMQoh8kJALCGQXKx0ugNYh7w2NXJespB2BggxIkb
         5GzISWOz9XYcMuY2+vqIGYM9HFis4oAGZOHNjIFpcaHYoYBANhTSnwSybsPnmgOD9b6X
         BS12AVCeQuCBrB975aeQlOJxcZcK5bWUAXPNekXxeojQBS9ZqZhChkIx/mFGxUcNmMX1
         Z1QnehLa44IuFqKlsFGWtleZuHurPClO7GVgEtFBcGaMuIs+5qtNdlElMBiYn/Q/0EoE
         R9XK2SK6H2oEoiTp6lNdpAC6LobyqnUdk2cZTx/ES4sxR7DUVBDgpc5Mchxtiek/e0W5
         Cn6Q==
X-Forwarded-Encrypted: i=1; AL+hErE1FEJqRu6GyEAYF7Ry1NNMqdA2A1N7VlNCOUaBoyaJ7Uf3m6mNivl1WZZmuuyPIwG9jd9Bo5oHxfSW/6k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaXp71l/eSbdcooNFv+NlJzqWk0motYcHw3GBESWnf0gM00m3+
	c86fIcmbSYTkLmbXsgSCsVvaeCJzHI0C2xQ3fKJ8/q7r5kCEcKeOVOU0cH1mcNnGvLtAmWyO/si
	z/1Kro6UXjyE5U2TVbmsxRSwcrH/KJtCRjO4IQpGs
X-Gm-Gg: AZFdTZdCt/bPilpsvwhsLAf3sHkG5/9hvVXL+DzUpfOoFuI4y9kRszp+aw7/cbr6t3W
	+isG5bt8ib/avuLy4SCGYFPSXblN3LTk+5gio+r+WqUmkMw/iDVzLcZfiM5vEKPwZRfzOsY//LF
	OwMu3JcCQjrv6Y8YXH8KXk5li+YbY0bgZmPb79+dNKu8T3oW9mKXIPy5gMFEuSolERfk0kdS43R
	8bTc3eSWmHz347MVDsjSRpxUiPn36rQ/J7/RJLm0GqlIXL75BbiH7BcMAUqvr3wUWvyn1u6KDzA
	FEggwO8SKytrD6Wx3tI8dXcpM4btEFTkcFfS8CJmQkXGc5bkULmz+cy+76SzzSTUk5Z45+JT8eR
	GkhjzsmwOmZuXW7oAYL+iQUG1yp4MonHhjEL2FdKpWKnFpL/kW1Xnes1sJg==
X-Received: by 2002:a05:622a:1f90:b0:55e:d1ec:4640 with SMTP id
 d75a77b69052e-56049fc20e4mr7001321cf.2.1797479087694; Wed, 16 Dec 2026
 19:44:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216210357.1287996-1-namhyung@kernel.org> <20261216210357.1287996-22-namhyung@kernel.org>
In-Reply-To: <20261216210357.1287996-22-namhyung@kernel.org>
From: Ian Rogers <irogers@google.com>
Date: Wed, 16 Dec 2026 19:44:36 -0800
X-Gm-Features: Aa3M54oVqkInFSqEixJgoo0fTDxlYMMYDq2MFtWhgE68L2WgUNb3cOa2ytZLaAg
Message-ID: <CAP-5=fVktEzPESq=69VXFg00Z__Pf-s3-oBgJcQK6S7btWfxpA@mail.gmail.com>
Subject: Re: [PATCH v7 21/29] perf dso: Allow standalone DSOs in dso__list_add()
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
> dso__delete() calls dso__data_close() before freeing the struct dso,
> ensuring dso_data is removed from dso__data_open before release even
> when the DSO is not part of a struct dsos list (such as dso__new_map()
> or unit tests).
>
> Drop the assert(dso__dsos(dso)) in dso__list_add() so lazy symbol
> loading and other callers can use the DSO data cache on standalone DSOs.

Eww. If we have a standalone dso why not have a standalone dsos owning
it? The assert's intent is to avoid leaking a DSO.

Thanks,
Ian

> Tested-by: Alireza Haghdoost <haghdoost@uber.com>
> Signed-off-by: Namhyung Kim <namhyung@kernel.org>
> ---
>  tools/perf/util/dso.c | 11 ++++++-----
>  1 file changed, 6 insertions(+), 5 deletions(-)
>
> diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> index a047cb45da77c9f3..19bfd39da927ed26 100644
> --- a/tools/perf/util/dso.c
> +++ b/tools/perf/util/dso.c
> @@ -543,13 +543,14 @@ static void dso__list_add(struct dso *dso) __must_h=
old(&dso__data_open_lock)
>  {
>         struct dso_data *dso_data =3D dso__data(dso);
>
> -       if (list_empty(&dso_data->open_entry)) {
> -               /* Assume the dso is part of dsos, holding it live while =
on dso__data_open. */
> -               assert(dso__dsos(dso));
> +       /*
> +        * dso__delete() calls dso__data_close() before freeing dso, so
> +        * dso_data stays valid while on dso__data_open.
> +        */
> +       if (list_empty(&dso_data->open_entry))
>                 list_add_tail(&dso_data->open_entry, &dso__data_open);
> -       } else {
> +       else
>                 list_move_tail(&dso_data->open_entry, &dso__data_open);
> -       }
>         dso__data_open_cnt++;
>  }
>
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>
