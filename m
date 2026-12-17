Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797483587;
	b=hBKyOSAJbOfEha4Dyfl+Omy9vGUGpupKn2oqycH4VEtJgfdcDD3XQar5dl5BckTQhmq8
	 WThTQi+3T9zS7iINrTwFYZWmE3ypqXT9ppf5w3xY/L5x2mzD1SrguGjESQeddf0SgqAE/
	 QPvXOCyEzX5MOsP84cwCJbGBIHqT41u4NXKPqIp9zZX0nbAAV1Qy4vciuqgat1SgweooY
	 rml45YYRuhd5QrMgd43NzLgftxvBwgnBEGLrk3kPwDebcdYu8fkohnh8o1Q2n0l6afIBT
	 eHrBu62ZwYkRCJmd9ra1SrCG/TCjzTLfKD2/bjqMCu2CDmOlawW906+My3hVFHTH9Nw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EEXVPbLTzDocZl+gpfaW8Q9xVL1ISm4N6YTKz5EmXI0=;
	b=Cwn93/1z77lUIZbqzRzCC5j+0b6J5f7A7jy8MHZxon8wpN+GHhEyyZdoJL1Lb4s1htOl
	 83gEnTeXBnkHi+XHL8vmTDa4jseqktXjE9Twl3d0cpsXAop67w80lG6dVurQ7/OtnKUEx
	 bkfr9vr5wP83JbmiLRGEP7lIfT6UGQeReOKBlRL8rc9auVN91AFvsl5og8bVdqbmvbDE6
	 mlL1Eeao6PDJ/jfJySUinXYbYJcOaOpcIe1ZOAUn/WJEer8RJJ7ybACv11A3dPEkv/SMW
	 0ZZ487NI26+0sO75LhwD0ikSkgeHFl6jqNT7XSEcMYjQj8ExaLJaSY2HtkU60PMK2+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jqh1ekcK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14606606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:59:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14606606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jqh1ekcK
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-54492d8a988so193931cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:59:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797483586; cv=none;
        d=google.com; s=arc-20260327;
        b=IJic3z5E8Js+B0BeEyD3PFQd0EuyCVqVdujHpDz+I0DiM65ZH+GnXyasoxy2rs54O3
         vG6I1Q2jq50dAU6E+ReTjLdhIwHAejzs2R6YdRJhIy2/PoogCd1ygL0aWIe10SnpvJz5
         OADKbnj0s8mys3ZMmCWoBVbYQtQVcOkXssMf8f3YU8PEP/q2x28ovjBt9u4IaUSGz5Ma
         mhwcfC99X4N5X5ethk5ahLI3h11/FonRqtrV9f9iezizBEAbb0WGjQpweeWljyVbJkQn
         Wb0XlVf/CM07LR8mQIdKjU9rWd2ZX1owM6MtRL7nKyWtLiKZjeFRCW40coNTtZ5cmWRe
         6axg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EEXVPbLTzDocZl+gpfaW8Q9xVL1ISm4N6YTKz5EmXI0=;
        fh=rumWkqYBQgnCDbBqQB5oie72yDskSK3XKZZquw17Di0=;
        b=VblJuTYVsO6V7gYS5QgEH+75qJ4Yr/eqdF0yhRb4sJeqdYNPBFV27A9fS/OCYeaadH
         9aMmgPBLsRYAOiFUotfWPfQJ6hCBmOVI9vkoOo+IMWeQ3HV0oOjbNEaAYzG6psM1GEbF
         UCZ++SE7l+78mfSxANtU+kAU1x9lGa4V1KuMwc4zAn3H8q1IubTVpxkXdmQHkIPUSZfF
         nOfrkCjcXeVFU+0+As3YBP+3W9wwhIaoHgTzuFBVjRWnq2o47z5Rm6hWqjJ3OVX2bMOB
         SQuTu6HIy91ABbQ+ar7yb0vpvmOhX+ibz5epToQzdjlcFZeHclJguP2f0E+YNPFmsuY1
         SqcQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797483586; x=1798088386; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EEXVPbLTzDocZl+gpfaW8Q9xVL1ISm4N6YTKz5EmXI0=;
        b=jqh1ekcKwCBODpoWu/jiPtVgmrOhOhQYMiwXiXHEeQ3+PYPK9cZDN51asrL2sUkInP
         dqq8cGs4rgsLp2hUCveKXVG0Kduyd6QBUuqU2p+l4T0UwEaoMkx+jkq5UiO4c6G97Qkw
         nZw5irQXx67PZre39ngD/9+QT5ZcyDuZsOhTt3scQSoZaD9W5NRxRcEaVnTKOSIPy4Ph
         LdXgHb7fwO20BopN4fPpCZkGh16sgOclsqSRQmmuQ4VQsdvLjNAztAoGmvTcQgdUkLey
         tLudX7keJ/E9yXRtKxJw08ga58RhBRhV4HKb4r4HLXQze/oUMUon2+AAJYlCGiqs/82i
         v9RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797483586; x=1798088386;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EEXVPbLTzDocZl+gpfaW8Q9xVL1ISm4N6YTKz5EmXI0=;
        b=LR+isSYAqPlBtMOrs4SmuipZqyQ8GMmBrwGHAuz8VtzAaVkhaoa4mGzYQcVtXNSlwq
         7j5DJz3wOXZ1QXpyplA75xoIL+KzT1vbEWkE3xCG8VT0mVhR5kHzuDBk801ieVvKYLkE
         Cf3tuWRuvddVHJgpdsnj/zRyovSWXkmC+oHLyjonJYYGGwCWYp/IT7DK7fGIcBFis6mR
         rPNVsij3FkKkuj7vbONmQ2VyHJR+KgstZIF8IX+e6pJ94r8HiXbmhmHZwyUWTyS0poOy
         fGEZYJRLJ+wCPA9zONLSHFiFkAx6c5WAETaWRTNnNa2+p85Ni3zogS76z8UFnUAP82nS
         49hg==
X-Forwarded-Encrypted: i=1; AL+hErEWrSe24+xftQQMw3VprxLoJ9SCXxQP+aK3G0/zWLocXgTA7cR21pvZP+4RunR7us2aQ4rJ6BJyN/3UeXc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQeBAn1O/0ki/qb2w5DXa76B01SboZ+oDP5XNgj0rt2+a4pv/r
	JDfvg8kwfkHs6CQRg0BhqDnNh2eyszsZjvG2OCccQXAVXUmxXOxmzcEcCY2UX6btNnIbjpyAqdU
	HCmvSTQYdXLHRT3j6quG9Jep7hvD6UkSvHoE75JuGBt6Z93EIf6G+QsJ5
X-Gm-Gg: AZFdTZeaug2uDNsb7OD2Frc3DjnOORs1jDGHS7KpCaRHlk9jXyhkAJ0THWzU92h/JhB
	qCFVbt9fKf5+0SJH50r9AzBBr/x/tqbnB2WoouV3aEjOiOdi9wYx0n80hJ1FVsVS/OTYE9cnqm3
	kkQjLsNpXiZ+yAsyh4/hYU9nz5/Dy1CBa1HFwJHp4pT9LpKiGaozvryiDEukH59ssiPSbiHPGbm
	PFvuQoRECJdeX+pnlcF2/u1+7EQ832ilbDLssKbx549mynRfH+mXkTbHgOGAPQnRiBe5u8dZnKq
	b0D0eD5Jxo877HRMOFAchtK6IW0pfARbcH6RhiUns9qREdRcDe8FyRqwoH0gRBc/8/PZQLNt5GY
	9j09mW2v7963z0Ph8Zz8YAFqh9Lx3BX5EcewPgNTdVk9l93tNlC59BCHtqQ==
X-Received: by 2002:a05:622a:5e0e:b0:536:3ee4:81cd with SMTP id
 d75a77b69052e-56049fef42dmr7745651cf.4.1797483585386; Wed, 16 Dec 2026
 20:59:45 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216210357.1287996-1-namhyung@kernel.org> <20261216210357.1287996-15-namhyung@kernel.org>
 <CAP-5=fXJg6gGQdu5DW5jP-nU-H9M5t+OKnYAk7u90Ms-8AU0Yw@mail.gmail.com> <ayNn-n0oiQDdfuoY@google.com>
In-Reply-To: <ayNn-n0oiQDdfuoY@google.com>
From: Ian Rogers <irogers@google.com>
Date: Wed, 16 Dec 2026 20:59:34 -0800
X-Gm-Features: Aa3M54pELluh2ZiWYyv5mx7fXmNBfXXAknq3I2FgEbOiap0yqjnpOlE3omhl3e8
Message-ID: <CAP-5=fUzA36z212B_S3-R+871OiWmD9VeNLSrvTJ9i41qyE2cQ@mail.gmail.com>
Subject: Re: [PATCH v7 14/29] perf dso: Pass binary type to dso__data_get_fd()
To: Namhyung Kim <namhyung@kernel.org>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@kernel.org>, 
	LKML <linux-kernel@vger.kernel.org>, linux-perf-users@vger.kernel.org, 
	Alireza Haghdoost <haghdoost@uber.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 8:41=E2=80=AFPM Namhyung Kim <namhyung@kernel.org> =
wrote:
>
> On Wed, Dec 16, 2026 at 07:28:59PM -0800, Ian Rogers wrote:
> > On Wed, Dec 16, 2026 at 1:04=E2=80=AFPM Namhyung Kim <namhyung@kernel.o=
rg> wrote:
> > >
> > > Add an enum dso_binary_type parameter to dso__data_get_fd() instead o=
f
> > > assuming dso__find_binary_type(dso), and update existing callers.
> > >
> > > Tested-by: Alireza Haghdoost <haghdoost@uber.com>
> > > Signed-off-by: Namhyung Kim <namhyung@kernel.org>
> > > ---
> > >  tools/perf/tests/dso-data.c        |  2 +-
> > >  tools/perf/util/dso.c              | 33 ++++++++++++++--------------=
--
> > >  tools/perf/util/dso.h              |  3 ++-
> > >  tools/perf/util/unwind-libunwind.c |  6 +++---
> > >  4 files changed, 21 insertions(+), 23 deletions(-)
> > >
> > > diff --git a/tools/perf/tests/dso-data.c b/tools/perf/tests/dso-data.=
c
> > > index edcecc73235e615c..ad0fb5a904c36fa5 100644
> > > --- a/tools/perf/tests/dso-data.c
> > > +++ b/tools/perf/tests/dso-data.c
> > > @@ -108,7 +108,7 @@ static int dso__data_fd(struct dso *dso, struct m=
achine *machine)
> > >  {
> > >         int fd =3D -1;
> > >
> > > -       if (dso__data_get_fd(dso, machine, &fd))
> > > +       if (dso__data_get_fd(dso, machine, dso__find_binary_type(dso)=
, &fd))
> > >                 dso__data_put_fd(dso);
> > >
> > >         return fd;
> > > diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> > > index 4b2153a02e42177e..beba06b1ed4a3983 100644
> > > --- a/tools/perf/util/dso.c
> > > +++ b/tools/perf/util/dso.c
> > > @@ -1129,8 +1129,19 @@ bool dso__data_is_open(struct dso *dso, enum d=
so_binary_type type)
> > >         return open;
> > >  }
> > >
> > > -static bool __dso__data_get_fd(struct dso *dso, struct machine *mach=
ine,
> > > -                              enum dso_binary_type type, int *fd)
> > > +/**
> > > + * dso__data_get_fd - Get dso's data file descriptor
> > > + * @dso: dso object
> > > + * @machine: machine object
> > > + * @type: binary type of DSO data file
> > > + * @fd: pointer to store file descriptor
> > > + *
> > > + * External interface to find dso's file for @type, open it and
> > > + * returns file descriptor.  It should be paired with
> > > + * dso__data_put_fd() if it returns true.
> >
> > nit: It may be clearer to say that true is returned on success with
> > the fd being set to the new file descriptor value. Perhaps the API
> > would be simpler if the file descriptor were returned, with -1
> > indicating an error. It makes the 'get' and then 'put' scoping a bit
> > unusual since the put is conditional on the return value of this
> > function. Could we just skip inside the put if the fd is -1?
>
> I had exactly the same thought at first.  I guess there is a historic
> reason for that.  IIUC 'get' and 'put' contains internal locking so it
> needs to be called even if 'get' failed.  Will update the doc.
>
> I'd rather not change the API in this series as it's already grown up
> too much.  We can revisit it later.

Makes sense. Thanks!
Ian

> Thanks,
> Namhyung
>
