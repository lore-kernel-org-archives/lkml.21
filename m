Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797478708;
	b=gh+o1myngvUSw27YkOc3mCC4UaVEO+i1PqXOdnLAPj0VE/8xqOunOyDrilKjPs23E2Op
	 blVDBxI/yj4H8ByHQ+c3vcf881DNtdBxktHK/mIxLIadTzptAMycFhX7ELUayUKcaAaVs
	 B3Txi3tP8jsOroZPF2zNOXbIdHS/KihmwqSlV0dExNJyYNeptLKCFNoLd4pEshIYOJWEL
	 VJTnMChk/otpZlFcBMEHAEkADylEq3se4WCvvU6ZBU1qeWQYH93UYkmpw3KsGFc66m7HF
	 MU+cb4ZNXDhqGYAlLhV6gXo1gWbTSob/sjCczx84iuIq4DaxcsilTKdvjcQF4IOjO5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uKLxhxMwF1mHmeD96Q7ALfB2xDqOxKK3Gv3ZrT/CrAo=;
	b=nPrh6b6tfRR7VNu1aTKrVIUXkL5AYMhiEuLBH8eIM2Ea1s+aTUwEKXndmHSZEs/ur8kZ
	 VUBHH5AWDz5mC+TlsbLHEtixcExD0XR0V+p+VUiuxyXsLWHIevriznCxhdw78ZluEf56Y
	 xkT6QhwYcG4naWuG/d5LlJ5Mf3axwlwHlt1otZ0C4QM16kWiq2mbKhZdPOLLjoqoJ4H60
	 EM4P39H1A4jaCVp0LibloY3U0oFTja4d6Fx+KKYPDebQvyMpYlgpzaBWv3RcamB0Z4YO0
	 lg3hbOYXuYQoOWO1Li6z4mEuYLivBLGx9ocKTqVpIrWfF5ZsZmOrXIL1xNzph5lF37Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=StIkRnH5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 691CB606A326
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:38:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 691CB606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=StIkRnH5
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-54492d8a988so182981cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:38:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797478707; cv=none;
        d=google.com; s=arc-20260327;
        b=F1z2AZZueajMNrD8AoSfBD1a8anZTmrRH431CHAG38s7PMezVRVyeHTLEMAUZFv77l
         RqsQvcbg5Gdws5Ogb7fKTxst/cxA9yQDfxlkrsLBCnWIJec80b3OqURcobz3F+/zxUZt
         FhOjX54w7wzrsMFCNh4DQUC65A6sjrjMq+F+SeWskfEDrGnxB04b/U/6aqNg7fAlrF3p
         WUjDJ7qTjS91E0cExHZg3+iZEhLDBrN5xch42GXc4AL1P1HMEm6kHYEdBUtzUN9yNby7
         EAAgnaKy+BTwyY6NZuedsud5ozxm4rHojkW6G0hRletRe3lKmU068sEyDWL/ZnY3F+nZ
         Vruw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uKLxhxMwF1mHmeD96Q7ALfB2xDqOxKK3Gv3ZrT/CrAo=;
        fh=aOGwQt6h0hNv47eQsdGdnBs1+SRiF1TIkWXt/wq0fls=;
        b=of/jyjHOf2KDHYGS0rZ7g/dxEiX+RpglxjCpDhNcbWISIal6/hP5qCV4EJm+Kwq5jX
         Zx7k6fhWkyNANqhHsFJKFWtDE3X5gJekRDXLhUfIPnd2UzwSgkxm5h1i6sueVkB5pvok
         EfPfxIYdrGXFF3hOB7De9v26hQgD6xdDe+plauoFUr3jwEoW0RyM6Orpt0LEWAVOvsjT
         /GiWeE+6zMbeJtkM3fe/iu5B8Q8ES7QMIQ7ZfKQEqrpCcmCp9T36xIn6uR9aI7Gj8EyH
         Zx92GujWHT7/BSYjwaoASEvgyHnwI3XrB17F2iPFLn5iuvOAvrE9jmrnRYYdN9d61FLN
         5sLQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797478707; x=1798083507; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uKLxhxMwF1mHmeD96Q7ALfB2xDqOxKK3Gv3ZrT/CrAo=;
        b=StIkRnH5zsWbR5xQRDwqnvkOVH7M00gcDqyhiCGrNboqU6/FYWEVGkZDPlB3C442qK
         TQSsrCgWiVxbSEJRIUu6NPCNu53pk1pNGJ3+Ei8DxDYVfhHXSo55VJefkxg/hXMGZxCC
         QWP5HQvWekPJ7wQPfKaNGobE/S+TkqDlxChy5MQjBrR/cKWPXF3PTLCEX9jUl2Tt5HFx
         j6fD2gWalFseseSUeskKk+D+biAGium7LreZk/nPBwgvCmAaAlfbPPY1aJ2o39s2W5ds
         DMLTx9QoMB0VfI5t2zGafwk3x7sqTm+C0oJ2yKAwH/J+LoVFD+u9h3XiuCU97c+QqTG3
         TbhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797478707; x=1798083507;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uKLxhxMwF1mHmeD96Q7ALfB2xDqOxKK3Gv3ZrT/CrAo=;
        b=2omX3/uIW2in4wKvH7qrATDwZsl/p3Z/UvrmSP+o9ZyKQ3uSg2LLtZVEKsBBCdUrqF
         VvhuFR+4972ohgdgI/hvTejPnfkW1VSTPg98WTkH4OBlXi+bQKteVduha8yaFllRLznk
         wDiNfWwcxE/Daqwo+9wENoN20HGm6iu0VsVTwqRe73LePuFrWN+ntM7LZQIdrCCaxYkd
         6rgIomVz6vSUcagUZle+RTMG6ylQo2rQuOhiWntfrm2C4+96ZIvycX/TraJ+b+ZI816n
         26YJza7NM+UUkEgwDHGqYhSdN1O/jlGzOEPoS5PDdnhe5khIF8uDg3abGZbTrAf9Mwv3
         HEig==
X-Forwarded-Encrypted: i=1; AL+hErFdjNnEZLQsj9WCZXLs+6nD85XjUJnmOvBIf3WZ5L1arKYwvqCsyFYTuukRDtSjrtSRag4SBca3AtukRmo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuWi4z0FI6mB3aLSsUVLgSg1MngH6NUkIOHrmdata+ur9bQkIo
	J+jwTVzziGCgDmTGurd1SP5ajXyUMf6gQTJ9vYW5gi2PuoHDSQqCBROg/7oT3BP19JgHPCj2j/B
	z1hE6PNsv1S2VWJG03lAcWnAXsYpgpcHDT4YNBXM3
X-Gm-Gg: AZFdTZeioaRyPKO4H6PQtIVrpDT1S1oi7G/TJlC0JzX1w16sbQXPLavvMCLIYt8PRSA
	+1M54i8S/UJn5PKYthmRPpXBsSCTTVpdkugTymeQMAPoa/ptqnWeH+43Dyuh3SrmN57qpMzAVq6
	wEL3ObkuGrNdsW0Ycxf7vlDCaY0YmRJSKkMeqzlVezoWcXx0YLAjTU94CHY46d0vacprCXfYf7q
	QTVdTVc4qka9gABI1pwT/90Xuws1cCHgAFECjE3bbNdliP4OnR83BLdIst1KfHyEryv/FMtTnUQ
	9FeaBkFrbEVk89QI1PLh70PHMN0ynsJY7N0CNOo/1hpSUf5AWfhdKPNiN3uqtc+5r4xuUwt0nuN
	keypAt/gPD3DNgWhqgWqWcZmhY52PN2H2nUNFoEKCehRroLV+2a9i17Md8X/aQdJExegs8UAwEq
	aPtes=
X-Received: by 2002:a05:622a:4d0f:b0:55e:36eb:dfb1 with SMTP id
 d75a77b69052e-5604af66539mr4988521cf.27.1797478706628; Wed, 16 Dec 2026
 19:38:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216210357.1287996-1-namhyung@kernel.org> <20261216210357.1287996-16-namhyung@kernel.org>
In-Reply-To: <20261216210357.1287996-16-namhyung@kernel.org>
From: Ian Rogers <irogers@google.com>
Date: Wed, 16 Dec 2026 19:38:15 -0800
X-Gm-Features: Aa3M54rnmULt6c5iL9OD4tp91suugGOcSYrRLIju2EEsJavmgOitvrt9z40J6go
Message-ID: <CAP-5=fWbhxE8KTbEFsVetNf892pwWqBpow9UNzFh0fi42Uzm3g@mail.gmail.com>
Subject: Re: [PATCH v7 15/29] perf dso: Pass binary type to dso__data_size()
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
> Add an enum dso_binary_type parameter to dso__data_size() instead of
> assuming dso__find_binary_type(dso), and update existing callers.
>
> Tested-by: Alireza Haghdoost <haghdoost@uber.com>
> Signed-off-by: Namhyung Kim <namhyung@kernel.org>
> ---
>  tools/perf/util/auxtrace.c | 2 +-
>  tools/perf/util/dso.c      | 7 ++++---
>  tools/perf/util/dso.h      | 3 ++-
>  tools/perf/util/intel-pt.c | 2 +-
>  4 files changed, 8 insertions(+), 6 deletions(-)
>
> diff --git a/tools/perf/util/auxtrace.c b/tools/perf/util/auxtrace.c
> index a5d87ff05c065db7..cc8a30f69d6029c2 100644
> --- a/tools/perf/util/auxtrace.c
> +++ b/tools/perf/util/auxtrace.c
> @@ -2962,7 +2962,7 @@ static int find_dso_sym(struct dso *dso, const char=
 *sym_name, u64 *start,
>
>  static int addr_filter__entire_dso(struct addr_filter *filt, struct dso =
*dso)
>  {
> -       off_t size =3D dso__data_size(dso, NULL);
> +       off_t size =3D dso__data_size(dso, NULL, dso__find_binary_type(ds=
o));
>
>         if (size < 0) {
>                 pr_err("Failed to determine filter for %s\nCannot determi=
ne file size.\n",
> diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> index beba06b1ed4a3983..546999993b057d28 100644
> --- a/tools/perf/util/dso.c
> +++ b/tools/perf/util/dso.c
> @@ -1625,16 +1625,17 @@ int dso__data_set_file_size(struct dso *dso, enum=
 dso_binary_type type,
>   * dso__data_size - Return dso data size
>   * @dso: dso object
>   * @machine: machine object
> + * @type: binary type of DSO data file
>   *
>   * Return: dso data size
>   */
> -off_t dso__data_size(struct dso *dso, struct machine *machine)
> +off_t dso__data_size(struct dso *dso, struct machine *machine,
> +                    enum dso_binary_type type)
>  {
>         struct dso_data_entry *entry;
>         u64 size;
>
> -       if (__dso__data_file_size(dso, machine, dso__find_binary_type(dso=
),
> -                                 &entry, &size))
> +       if (__dso__data_file_size(dso, machine, type, &entry, &size))
>                 return -1;
>
>         /* For now just estimate dso data size is close to file size */
> diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
> index dce71154b9ef01d9..011b2d80b5239d34 100644
> --- a/tools/perf/util/dso.h
> +++ b/tools/perf/util/dso.h
> @@ -947,7 +947,8 @@ void dso__data_put_fd(struct dso *dso) __releases(&ds=
o__data_open_lock);
>  void dso__data_close(struct dso *dso) __must_not_hold(&dso__data_open_lo=
ck);
>
>  int dso__data_set_file_size(struct dso *dso, enum dso_binary_type type, =
u64 size);
> -off_t dso__data_size(struct dso *dso, struct machine *machine);
> +off_t dso__data_size(struct dso *dso, struct machine *machine,
> +                    enum dso_binary_type type);
>  ssize_t dso__data_read_offset(struct dso *dso, struct machine *machine,
>                               u64 offset, u8 *data, ssize_t size);
>  uint16_t dso__read_e_machine_endian(struct dso *optional_dso, int fd, ui=
nt32_t *e_flags,
> diff --git a/tools/perf/util/intel-pt.c b/tools/perf/util/intel-pt.c
> index 95769d0fc8e5afb4..3791ce5ec23dc464 100644
> --- a/tools/perf/util/intel-pt.c
> +++ b/tools/perf/util/intel-pt.c
> @@ -585,7 +585,7 @@ static unsigned int intel_pt_cache_size(struct dso *d=
so,
>  {
>         off_t size;
>
> -       size =3D dso__data_size(dso, machine);
> +       size =3D dso__data_size(dso, machine, dso__find_binary_type(dso))=
;

So I assume the way this is going is that eventually
dso__find_binary_type will go away so that you can get different types
of binary depending on your need say annotating code, or reading debug
info. It would be nice if the commit message could cover this as
otherwise it just likes the change is trying to make encapsulation
worse.

Thanks,
Ian

>         size /=3D intel_pt_cache_divisor();
>         if (size < 1000)
>                 return 10;
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>
