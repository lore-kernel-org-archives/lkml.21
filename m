Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796755497;
	b=SDn3YNiraLt8rO3gYA0Cg5vou2QbiqFBfIxSlXI/7Ak62q5rBLUI7cFzXbwEobMU/+b6
	 +aQv5Ma3AFDAjDewMlyfTIQEqkTBvxL7ZIMyG9TSXp2PSyqxVHv3lMRTEC1ez7GZjmkEL
	 eokCQ7ryMVqM7yW1H2FOWtH8LFA39gHTL+IwUB5aeVMNKJ3TmPLi6cSP59dgJWBIrgoYV
	 GnngSrqhcX0uNMCBU6doxoLeKrgO9YArKJylcdHqIALI2OeVsBxd9jXgAZJgc+XGFaJby
	 7NHaDUgHaSt2zvT29K+1O4kbwW5VKQOdp9+pXvUflp0aRVqxsBaIGTGikKeeluZHqjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dsXMxLVeMNsE10sW91tUluvSd/QBlRdaZHmUTTMVMxA=;
	b=laKhCim+POanrqPjZ/htmMyHuFGyJlicbxx1BBCA5hP5ep4FmbIUj0Eu02j5Vj9er4Fc
	 uW44yc4U8whJI2f0T7/Rf+kocrc4mLX7t/ryvDZPEvf7FRocZvb05sjy3jx4kudVv2/9I
	 NW3PDH1jO5YCZLzScn2YbCJBrGOKCqo1zsfJXl12gxKm+hDfbLOCDXgBAulsHxo+Q0NNp
	 OxR4ZD+r58p/es5UaXJb5nnDnDM19+IXgDRYPC0zCMTElKYGaQqm4LpJKpjmeDpoLU/8v
	 uLFuq1Pw47JmGwdKHbMPhc7NYKWonOu7IwUNFaoOIyIMMqfs5iet7g0Z9RyIQ+KJdbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oHHm3a+t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE082606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:44:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE082606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oHHm3a+t
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55df91cf1e0so24731cf.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:44:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796755496; cv=none;
        d=google.com; s=arc-20260327;
        b=Gpj3s8FAjdtmHkQPdr6anHkbNQ0VA6ptmmC/C2mKi92Fq/kqc4BBtpVs1lBvA7tgHx
         XdH/ZjrQvwIj8ZBVSqnwsnMyH2a2Vdcd+wSTQvYbVDQqI7hMqWCnzDO4NzULytAAW741
         cLXk1fRpGH+EXlqjv8fH6dbE3JePhr0ulk+DyDCIX6sA5go69dJOzmHeH41IoGAFJNZo
         NzfzVlMeb03QUtJ0jPJ3BpfsEVlwPFY/ZT9qkdmrd2CGNAMYe4P+WTWRuXkluSx9VuMO
         r1ysoJuoCmtNYQOv5kOv1d+L4KmcaeNMi6vt0rrq1ja6X6IrD8Lm8ug3rFgDrrtOcZqU
         3xHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dsXMxLVeMNsE10sW91tUluvSd/QBlRdaZHmUTTMVMxA=;
        fh=7ILz9Y+E/ahcwHlHaWHDIaPbIMiG9NBMw+RmPZLgWrc=;
        b=lbYYhdc9WF8pxGWE7QN6rVksjXjtEkTTJHq0uSdIAcT66xjL5zOU1KwOe7JyQ+Etlo
         cdtAHH3RvDZWLXZGoTdfQ4eGw0pgqWTUTnGRxESLXLxb1bZvtC+IJRH6aakKxFeIQPuP
         BLsqqOooOg7WNdneNV0M8Z2OqIDFD8DnduV2AVOCjtOJL+XPaSCSOtYbgOx9bCibQjVN
         nMOucLVGUdWkkXWJoerTYoPsx9NipwXYTYZ+l50sXAAoM2LPitOrf7l0slPj5X+hTwsN
         7L7sZqUJRnFG2O3zrp1IC07ajfOc8SXCHNo8dDdcs1xt0Sruy7xgZSmZdlGjkdcLpmCh
         PU0Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796755496; x=1797360296; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dsXMxLVeMNsE10sW91tUluvSd/QBlRdaZHmUTTMVMxA=;
        b=oHHm3a+tlKSLFsLUVEQOKEzz/ER9Cpu2rPkGLZIWph/GFlodMBYSy/a/0xdBsH+5Ld
         tlFSWSEG/BF9GIvxBJgAiQR3oYMaqoDr9gBpxIqKYaNvN0XUVChFQ2Ja9ozwWgcSqIGY
         p6jpw0HaYFub/I1b641ZvRHuUyndbnuV2HWh8kQAsJtjyB6ukSCCFwUg9dqxTPHzlqeT
         IiycwflUZFgCdbtgvLROx5X1ZtXtglxIhX/s1EhJiKi77O91Fg4832/nJdhZLw7XbYY6
         JBDavnu7WYelHQQCySvs/kgp95ZUthJlJqrnSfo38Vl86+b9HaC+JT7r7KZ6OGfywzS1
         8l5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755496; x=1797360296;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dsXMxLVeMNsE10sW91tUluvSd/QBlRdaZHmUTTMVMxA=;
        b=frUYulo4P345GElX9TEMbhAlEV20Jl5VRrIrq+1l8g/biv/vZ99A8/XoyA2C52G7vL
         aqYcyXAR5lUDR7N5dd5gw5aqUcwRs9uxPtoeLLxMXlVeeSDfI9tHPSJFa+ae0KjKaDhy
         7DBNBKACJ1yJ0+Kle8Xf3zQne17ACdN8ntksxv6KN0+cWKi5A60Z3x3Miw3O2rTACQ1r
         /jQ41fPGVwFwQkd0DophgWfAoIrzFFXgjZGeQMTMFTQMoHcmAZBV410X48bzSagbXedY
         RjmhR3ZXD3hJd3RN9IGbMYrEqp0eiR+ali2aIk9vM3qJ8o0BIJLkJeJajMW4DhGtzFFL
         ssXA==
X-Forwarded-Encrypted: i=1; AL+hErF02LFni8C6V7ta9snimXhzaKGcUjb8mrBoP3lfQ/AVSytbk5stMD2R7WXXajflhlYx+xtuamH43Ies6WY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9KvmAKjhbarSjvD/4ntxc3Bv9/Lo6pimylFjsrjb6wxbhkmScY
	zPw8Sr1DFlRFVF2rIliObFolIchW+uar6iJQkR07rl5gYMHuhX/Q1i3CQVvQSy8MUrHhuEq8iLs
	fEY/CCZ64z/fyiEBcle2o1r60Y9xEi1L1eER6tkey
X-Gm-Gg: AZFdTZcNFWwaLLkK3IcWnFZFJqg+FGKb8MRuW3Pn8DbL8fbkC0AoXyL91Mys8rec9HC
	eLHT58ZK7oUw4+Ivq694hkE7rJiQcPnliNeo4CQVfmSES99ei+nPeyNlvKIHJkDBCkqWIarv9HX
	zYhMZyfKER230ijMK+BxfEsOBt24vSRiFUK5iz4Z/iZqSXKAjuEGO1Am5CMudtL9tY+2grmcRQu
	N/TQhZLzjq9O2Oiwuz8osiw5AunDLzMs1MlQkeCJOqH4mAc03TwLq17la+U7Vvc0O1v2IbTfCSM
	FuhZ5CibxK6QNBn81SAJfXKinQ/nUyU42cE1zJKYejZYg1ODaN5kGDdCd4H+92MwIIrSNs0i7pt
	SWvjdyZFhIEtwn7Y6k8ij8aBbFbQvEMSdkT0x+dE5NqJDlBTDpuu/o5MD2e5NmnhEJAewpsWS5s
	at7jQiTn7Hq5UZ2uEyR2tgmh0WM7X6hVdKKQ==
X-Received: by 2002:a05:622a:5e14:b0:55e:6ee6:d0da with SMTP id
 d75a77b69052e-55e7d3d8550mr383391cf.20.1796755495043; Tue, 08 Dec 2026
 10:44:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207161601.1483420-1-lalitmaganti@gmail.com> <20261207161601.1483420-2-lalitmaganti@gmail.com>
In-Reply-To: <20261207161601.1483420-2-lalitmaganti@gmail.com>
From: Ian Rogers <irogers@google.com>
Date: Tue, 8 Dec 2026 10:44:43 -0800
X-Gm-Features: Aa3M54rhWAwb3hw9VvR7BBQ50TcAQa5QY-OJD9qQbLFkeu7u0qX4Lq8Mzt3TX5Q
Message-ID: <CAP-5=fU2BAc1ArpQMyknudBb4b0UeJRL9sOy6Tf0H3rAMB5JSw@mail.gmail.com>
Subject: Re: [PATCH v2 1/4] perf python: Add is_kernel attribute to callchain_node
To: Lalit Maganti <lalitmaganti@gmail.com>
Cc: acme@kernel.org, namhyung@kernel.org, adrian.hunter@intel.com, 
	james.clark@linaro.org, jolsa@kernel.org, mark.rutland@arm.com, 
	alexander.shishkin@linux.intel.com, peterz@infradead.org, mingo@redhat.com, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 8:16=E2=80=AFAM Lalit Maganti <lalitmaganti@gmail.co=
m> wrote:
>
> Scripts that convert callchains to other formats often need to know
> whether a frame is in the kernel. A callchain_node only has the DSO
> name, so gecko.py guesses from names like "kallsyms", "/vmlinux" and
> ".ko", which misses kernel DSOs named anything else.
>
> Add an "is_kernel" attribute that is true when the frame's DSO is a
> host or guest kernel DSO.
>
> Signed-off-by: Lalit Maganti <lalitmaganti@gmail.com>

Reviewed-by: Ian Rogers <irogers@google.com>

Thanks!
Ian

> ---
>  tools/perf/python/perf.pyi | 1 +
>  tools/perf/util/python.c   | 9 +++++++++
>  2 files changed, 10 insertions(+)
>
> diff --git a/tools/perf/python/perf.pyi b/tools/perf/python/perf.pyi
> index 525d34ed08dc..a206501c85d2 100644
> --- a/tools/perf/python/perf.pyi
> +++ b/tools/perf/python/perf.pyi
> @@ -354,6 +354,7 @@ class callchain_node:
>      symbol: str
>      dso: str
>      sym_offset: Optional[int]
> +    is_kernel: bool
>
>  class callchain:
>      """Sequence of callchain frames."""
> diff --git a/tools/perf/util/python.c b/tools/perf/util/python.c
> index abb34776bb83..2a9eb3fccb40 100644
> --- a/tools/perf/util/python.c
> +++ b/tools/perf/util/python.c
> @@ -988,11 +988,20 @@ static PyObject *pyrf_callchain_node__get_sym_offse=
t(struct pyrf_callchain_node
>         return PyLong_FromUnsignedLongLong(addr - pnode->ds.sym->start);
>  }
>
> +static PyObject *pyrf_callchain_node__get_is_kernel(struct pyrf_callchai=
n_node *pnode,
> +                                                   void *closure __maybe=
_unused)
> +{
> +       struct dso *dso =3D pnode->ds.dso ?: (pnode->map ? map__dso(pnode=
->map) : NULL);
> +
> +       return PyBool_FromLong(dso && dso__kernel(dso) !=3D DSO_SPACE__US=
ER);
> +}
> +
>  static PyGetSetDef pyrf_callchain_node__getset[] =3D {
>         { .name =3D "ip",         .get =3D (getter)pyrf_callchain_node__g=
et_ip, },
>         { .name =3D "symbol",     .get =3D (getter)pyrf_callchain_node__g=
et_symbol, },
>         { .name =3D "dso",        .get =3D (getter)pyrf_callchain_node__g=
et_dso, },
>         { .name =3D "sym_offset", .get =3D (getter)pyrf_callchain_node__g=
et_sym_offset, },
> +       { .name =3D "is_kernel",  .get =3D (getter)pyrf_callchain_node__g=
et_is_kernel, },
>         { .name =3D NULL, },
>  };
>
> --
> 2.56.1
>
