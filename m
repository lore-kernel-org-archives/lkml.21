Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796841365;
	b=l/TtN8OFZIz1F+DBSfJFpAml2xnMsij9Xb/XRviZq8UqJAwm1ReBo11RM4bLtodO5TPI
	 2FlQXNqt8GkQtpQexXbGJKFPzI4KzQQJTkzJrha8c2DqtLTHWsqP0f2bJMKAxAGp6WVvn
	 M2jzaNxiUc5yP0TilM7ymL95eMcP9rpUOppQPdP/obPLsns5P0BRCepk0+ymLcviDbV3f
	 5awz7Dxqi2r7F3FOw/CYXxT/brUYwoSpzS7RdZsF7YmTq1UuTp/IhuiBi6igcVxaMzZQU
	 ucMmB7zLmFeZJe/fMNgwAY65pq6ysXfg0cXClX10Hpczoyqej2LJD3QInQ1Rn9EGOVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lFQelmPTzgiWEsGjpl2OD+6eQ8iR9zv1VdphvDmRZT0=;
	b=TbmIJKU/+YPOdcpHo8CybLqU4L0TzP8wgx/Zg0wTGoW+bCMhKW0tw6Lg12b99ZOqFb9I
	 HdT8H3ML453Wc6FucOPXUcNeJlQjIjzNe5jN4mfmVsp1r7DMa1N1AUcJa2JH1bM1s65UW
	 qpZGET/y/F0dywz1HxUa4GkaAzay5jYfysPjrxPsO1AyQ+5EbEK0862fuJJmgnCLi3mGC
	 KdYzh0hQaF3RWgHaUCDQ4ZWVzmeL/T/XQ1p+EBGU90cGELy1et/vRmj42atv+GPCH66N5
	 7UPzLKoLGhZE8MVLzlKOJtnl5NO+okpwfUEt8ZVOueESSx61UmzDxInenYXe7XrZufA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CxDN5TyH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AE77606A681
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 18:36:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AE77606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CxDN5TyH
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55c7445cf85so25671cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:36:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796841364; cv=none;
        d=google.com; s=arc-20260327;
        b=S9F6zaaV7X0myuR4t2yD8qpWkHdIocSVn4E6HZQvugHgfjTjtMgjbm6p/GTeUTuNE6
         ZCImDRNabnjD/2NJmhtjXD2RP9kmq9DeJ66a3DmrgZSj9kLVezm2fmIbA8Ua76a2/805
         ZT9/GtHHZSMBlCpt7hMiuht/9VZgNPubpJwIUxw/9M4AaaDXm5gV57LnYADXD1EPAtP8
         RDoElKxbxM1fDR+nMpXgb2cb4rrgW5FDaRy4k77vJNRDFBiex22vo6RJRm1MDG5kwFfO
         h8AThA6h8ogNPNb9maYCji/9H6pVmmD1cu9WCzzSMJvSXV2eE3un6trN90jUNvhlvesN
         iQiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lFQelmPTzgiWEsGjpl2OD+6eQ8iR9zv1VdphvDmRZT0=;
        fh=hJei9UbbIZqwWHSghLbXmjdK5Q2QRenQwcC58WiH7L0=;
        b=GUtV09tsJa0IvVlCt7OGBr1pFLWFYf+6lnDtFOgUcnlxz54Sz+AQL9/viKH9c82oHa
         EhxJJrp9BWFn18f5KYK7JOjZwHnYKpk5RmICv7/gZD/X1p5yCvaY0dhIfzpdM73xpTAT
         rFr4zmcRkDip2ypFU3JoR4OD77UAyCXpIDYpVg+TOwK1yXdE8qLxpkWXe/BZOYE4nLuH
         F1NEBnkK27iHADHzcK91LG73IR7G6GFmona3NuXkn1xq7yrTfBMia9IJ+Tk86usWpJL5
         /utRlr9YjTxY0fpTYoISxPBapcWKeJgQ4o+ph3p8Fg6fv2VuTuYAxeWQvZ3YjuKJsRx+
         rHFw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796841364; x=1797446164; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lFQelmPTzgiWEsGjpl2OD+6eQ8iR9zv1VdphvDmRZT0=;
        b=CxDN5TyHs7qzgu0Z6AOzoiO3+iXn2j5mqZPF7436j69Pbr9kh2mVxHeJRBKssq/k4w
         tk1YN+jGlJDCPv01ffyXJvcHRXJ7RvFVRrupkQ9NYkgbarMnF2uFoM8AFxIF3pcSwaaY
         U7oTCWW7Yh0AhGAMVF2csrfE91xR7afKJ3P9ycfFpq+5kH2UDvDjjtSwV8oP0Z8464kx
         4Ekgg9fN2dibTf8LFwJLS2ulj0pk8EG9TLTpzNLtRA49xyQaP9LfmnlKU8VTlubrFBbS
         BvJ2omAb6fo4a9QJ3JxrhTy5KegbHJLHg7Nh3eAlvt9ceYeqFlTIY9bd9hwr8G9xraDi
         FXrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841364; x=1797446164;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lFQelmPTzgiWEsGjpl2OD+6eQ8iR9zv1VdphvDmRZT0=;
        b=bqwOZ5yl9VbpVnKX0W0chLykpfZelyjLJIH50Ehwi5bXRvAH3fOF32TMmFi06R3D5z
         ser9q/vilyntE+4K6j8jMjYE9eu6Iq3dAzeB/PbNgRdTl0qc3i9cloTC708tfJjttmqa
         4eUDDllowbEZYRFg7RCdhnhPDjuQ8AnoeIDqsb8uhpZFvqKQTsYlFsxgPT62Bl/Vr3aB
         9jvgVFOVgtPhQj774cw5Q/h+7I5OHyXotDou2KiP2EEG6E8ZiXdQZRkPQb0kE13RUwL7
         3Wx0wqcVr9knbc8z+xq4rJyfxmxjqVMJrV2RjQqgO5pBLc8C1jyocami4wn9c3410aib
         TmEQ==
X-Forwarded-Encrypted: i=1; AL+hErHNeoaE0x8rv3HYjA+NYK+Gl4c6ewwfdNZbsUII7426aWJBweBodyU5elrFQNdomXoVzSfh+wyKNEDsR78=@vger.kernel.org
X-Gm-Message-State: APuU4Z+U26SO0A8WI7P3joPBjicVeCjkmipBF1h7/82NQFOs6ixzo2Hj
	bjfKuzntX1xm4FS/2B+dtVNv7pNb/iqsyfPl9AgGpO5kxKEUaqZkIDGWictMspn+wPQkZfnTnOt
	rMEjFZ8hWWMtIauTFiVpruW+g4q3A2lnzpacJDG3j
X-Gm-Gg: AZFdTZf/DvhmV4rG6mlX0YnMqdsAVxtJWswtzviBnP2FBqMw4kACPWKTONjIA7KlbJj
	NVaa455HOJAX19Q4G8ITJ0IT+323DimyCRDCX33cweaTr+I2bHPJPGbcf205f/qkzgcR1WBexK1
	hcG8AxBRjqSmVe2bdX+Iz1VftAEYxjOS224l4Rtt4IwZLm0fkvChUm7utld+XQ26xChmCWVPc8o
	jWBSbDBIfItTciRcFPMVGPpNQr6DC8lfE7PeDPSlWXOUKQMpanbaPzpUDUtS5kkK2JRuIJtGwOI
	ktCqvD42W15s8gRuy/8kckNuDhXjXOvOdBpmTBabdbAVk8HIOv2BaT1peF2SF19hUBqAswy6ELk
	dJ7BMqfbOUCBkupJt0sFJdO7h7DAtbvDAgH7y6CKogpE9U6xlLfIQFObBWn71hjBV175WQh0cj2
	IBKBeigvTNGZ9G
X-Received: by 2002:a05:622a:4c0f:b0:532:9220:a9ae with SMTP id
 d75a77b69052e-55e8b1d509emr410271cf.6.1796841363280; Wed, 09 Dec 2026
 10:36:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207025812.925633-1-irogers@google.com> <axj-w89xvqxgqaXB@google.com>
In-Reply-To: <axj-w89xvqxgqaXB@google.com>
From: Ian Rogers <irogers@google.com>
Date: Wed, 9 Dec 2026 10:35:51 -0800
X-Gm-Features: Aa3M54qKAv7HwYdeqBbEfh6zML08S2BgqJwKMG2NFv2N1eqcM8RdIppfBqGdGgs
Message-ID: <CAP-5=fV1+8kD3tDdxA8pK4MAXn9+Mw3-CAk5ciy_PE8qa3wVjw@mail.gmail.com>
Subject: Re: [PATCH v2 00/16] perf test: Structure shell test suites and
 remove perftool-testsuite drivers
To: Namhyung Kim <namhyung@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Leo Yan <leo.yan@arm.com>, Jakub Brnak <jbrnak@redhat.com>, 
	Veronika Molnarova <vmolnaro@redhat.com>, Michael Petlan <mpetlan@redhat.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 11:09=E2=80=AFPM Namhyung Kim <namhyung@kernel.org> =
wrote:
> Nice, now I can see it has subtests.
>
>   $ sudo perf test -S base_probe
>   202: base_probe                                                        =
   :
>   202.1: perf_probe :: Reject denylisted probes                          =
   : Ok
>   202.2: perf_probe :: Add probes, list and remove them                  =
   : Ok
>   202.3: perf_probe :: Basic perf probe functionality                    =
   : Ok
>   202.4: perf_probe :: Reject invalid options                            =
   : Ok
>   202.5: perf_probe :: Check patterns for line semantics                 =
   : Ok
>
>   =3D=3D=3D Test Summary =3D=3D=3D
>   Passed main tests : 0
>   Passed subtests   : 5
>   Skipped tests     : 0
>   Timed out tests   : 0
>   Failed tests      : 0

Thanks! There is also parallel execution of some parts of the test,
bringing down overall testing time. There were 2 follow on patches
from this series if you could take a look:
https://lore.kernel.org/linux-perf-users/20261207215132.1626163-1-irogers@g=
oogle.com/

Thanks,
Ian

> Thanks,
> Namhyung
>
