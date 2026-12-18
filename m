Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797630663;
	b=ueHvAn12iRKOoVJukte5dInRRtqyUddPdXndAcA29ufmb5ar9f5iLWMB+VJRqhP8og9q
	 29tFkrsDxZh7PN3UmX2JNzacRxVKoXZrjDTuOEcmDJh3id4ZVmKwQZumVhq8D6sHL7qJP
	 aTvadCSLcQR+Sf23wWZd2G/Qn0Cjwg7atRf85O/ajTTvlT3lVN42YcJXATEYzQOA5hJ2f
	 LHz5lpGLSOW30P0aRCBGCPwaGcw+1rgWxPSrvXKVR3/3fGLHXlhBhiuxdOIPjrzRHUINr
	 YpbJ8gxqgJCsZqT47Zl9RWO4dTr01CpHUl8KmYao3XLm5IXHFl+hhVk4LjGujJo8wMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=FZ6LpJKKOvURb8txQZDo7WBjT4xedU3z8mlouKlmnqM=;
	b=l01ejIB1W8HMmsff6VpOeGJuYkvrzvZ5HK6SHN2KpF7tFEihHQOI9A0wM9k0U5vng9XC
	 klepbbBW4L194HgSM3M8o6BfwkZp1iq6Py4xDjdycTRFL0MmKZlWGIE0N9lak8GZP9zvL
	 rM4A7G814emv78J3WnCQ3PZIgxDxuSwFZ93Jmhz7Po7yZM+l/CqAKKYGWI1BbhDia0l7J
	 pDkbHzg3/qnOEaRHL3ia2M+KfeQtWisoeknjtNoW6UIJ+Xskk2B5B+WxT0+pZy2+BDrCP
	 2Sz3zx1V+rwUAovOCZ40mqcy08Y/3ZTP38kbnKAYikLMOg7DSK6VM6c+g6r8vEPORRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=M1PDaLPw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.75
Received: from mail-ed2-f11.google.com (mail-ed2-f11.google.com [74.125.228.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F394606A333
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 21:51:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F394606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=M1PDaLPw
Received: by mail-ed2-f11.google.com with SMTP id 4fb4d7f45d1cf-6b8dc672b7aso773603a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:51:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797630661; cv=none;
        d=google.com; s=arc-20260327;
        b=fkhEAvH4bpNHMx8WbARWVa0ts0XEzMk6RCiMdNsPxrAbBK9fK4gaMdQrMK44Y4SXTR
         6Z3m/oPTu5+xYJR+wphqHp7zS/+XpsMZ19aMTcfPSrF+xZFZfwMVjI8I3Ww7Z4mqcWAn
         cVRoplHp/vvqV8cyrt6u96gyYJGzVyoW+EVAxTCc4Er4w6yg8S3vwxEFAaE+9kAnpcWH
         YNjEVcA7fU8UcLE+8GA57ISSC2ecIAnrv+Ey//AM3i7l7ABolFeb/D0fX7FOiXdjgg15
         W3uoHHqoGCGWTaGoQN4oUR9tNkgxerkl6xWHuPlz0GEu+w1bzykoA5Pi05RWVuLahviH
         d0iQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=FZ6LpJKKOvURb8txQZDo7WBjT4xedU3z8mlouKlmnqM=;
        fh=kAu9YFhpIyWTS1TIDRM7BK7wD5qYYWXBSJEZi315is4=;
        b=CiTIi8UzfrETNrs8gDmp5q/M04xMNcLXQwy8kcjrpNluFX0oPKBQfDAyo8pG5/kEwF
         3Vy83YjSnyPwnNP/YdCReS663OGD1BuAzl79himUmTsULeZ8/aJ3dik3Pw9QtmCreTPt
         eEZWqHsYxDgVQNxlVkWI650qrSrmF0rbrjYlmtMUefl9OxRTYYlrXffKG/zAWHKIMUln
         pax8f1tfNo1eNY40Y/AJ1lU6TikzqGbrLwxFIL9RQdBkR29dJcHmESGFWacth4QgmjrY
         1WizaAEJIH+Cgs3sjut5zqJR7OUw2lOTGSa820dixIFzmP//bCRfgi3SFxBJMfG1Sici
         Rrpw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797630661; x=1798235461; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FZ6LpJKKOvURb8txQZDo7WBjT4xedU3z8mlouKlmnqM=;
        b=M1PDaLPwYf5ZG/Xv5gWbqHCeV49ryucVYVSHy3i5m8qNj3etJxj0YOEvazVEqNXP49
         e+8Vpkc2eOY9cibwdQh8Cz4Y0YSxK6g2+yd+Ev4qt8wNQP274EkFE60elEegxBjB9OYy
         213F35xpjBBr7nqUMIElcKJ0VHEh54N325inE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797630661; x=1798235461;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FZ6LpJKKOvURb8txQZDo7WBjT4xedU3z8mlouKlmnqM=;
        b=JnvWMJD3106hOtGkkL4R7oO7rw+14OkYdHyeSR72izSXk04F8uVzkOIUqvB3uOJEpX
         yq9wxnjH7Cz00gclb6MjcvbOk1BnE5cbQL7TuCJzM4kdZUCWIIskHNxUyB+kA+uk7Dts
         S8d1IaEGV+N/4XmFxVHpDnis5LwVjU9LgkmRAteeoTSZMEAsT7Mtb5Q2tvUZ4NPnT5oI
         Of0rvBBbKsq2Owvw05UvA+cWoNlwDya6ZWa4xIm39jUOdaWbhe5byjIkACljrgXQjqfa
         v+xCN8adTsN1MTCa6RVmTd8fbNakvOxCIqbddQN+aTghQHMKzEbw1LUyRbH0pSau7J7O
         VSSQ==
X-Forwarded-Encrypted: i=1; AL+hErETiZBBVUin1NH8BzprNDI9l4ACPk2IPXOkms8ntefldXZ64cJOK3/93T4qDhyeXFyFnxdO4s2Qa22TvKA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9X2gU+98JubHsf7ekDiI6q7tl811/nngRHyMXERbi6nnGjJYK
	OpmNOsTcxJRPauFL38Mw/kTdE4SAdokgX6JRyaypTQWneIKSEqJtqH06gQaELx+KKXayFEoG+jO
	qpOwr8RD5QCOrEoNdzDsCuyPhXTWGwhW7HSKh3S/t
X-Gm-Gg: AZFdTZdO17yzHYZZ4o7u2HnUK3xNmKwezkud9nxlTdgfyT1NYn4jD2JyxhZz4BzYcQr
	nV0YnJ8tEtDE1miPByeH0HlENpGWkj2FvLwSEVxi++8wEpJeicQ1FtLdQ5mHOAWR2glFHBogcP1
	TMvnfEpPdwXE7bZnjLkSIl5j9tKYGm3RUE6+xGLrLR+gsdF/yoyMwyd1D973Ui92X9+TV3IYRBF
	1hL7wiGu5zL1KiR8NghwLsIflw6m8z5iSgJaxKgh5JiGcChXG0g3ZY/A6GIgMO8BPC8Naa8LcMW
	8bcElPNL6fJCbtVxtWlXBWLZwgq8hM6MBnHfoece1u4BbuFtbEIFqTcYh/SSe2Iz7ZDphuKLKeB
	lsLs+0p13/xhsDm0f18+eXdeHZ6WEVtCj8ioa16UiEjBeuarm9GIxY/m8hs0V1LFmNJ0M5UG7z8
	FYLTFyjN81qGcYXhgHUVNHioRXCpPBbVYU4YE3Dg==
X-Received: by 2002:a17:907:519f:b0:c4d:28ba:f221 with SMTP id
 a640c23a62f3a-c56a374d79amr481636766b.42.1797630660932; Fri, 18 Dec 2026
 13:51:00 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 15:50:58 -0600
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 10:38:22 -0600
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261113130858.RFC.v2.2.I5cd8aab4380bc4cfd302c4e4708af58c43370715@changeid>
References: <20261113210918.356261-1-dianders@chromium.org> <20261113130858.RFC.v2.2.I5cd8aab4380bc4cfd302c4e4708af58c43370715@changeid>
From: Simon Glass <sjg@chromium.org>
Date: Fri, 18 Dec 2026 15:50:58 -0600
X-Gm-Features: Aa3M54q3DV_jKi5-CgcnWQULi7ZUOnorToDPh007IHvPH032sxAVjHAE3IyfswI
Message-ID: <CAFLszTh4v9zSwuLivm+QKWADWH5YhUxpLZoZSOSknWpAimbYXw@mail.gmail.com>
Subject: Re: [RFC PATCH v2 2/5] kbuild: fit: Support selecting DTBs and config
 properties from a file
To: dianders@chromium.org
Cc: Devicetree-compiler@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Julius Werner <jwerner@chromium.org>, Michal Simek <michal.simek@amd.com>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	linux-arm-kernel@lists.infradead.org, Simon Glass <sjg@chromium.org>, 
	Peter Griffin <peter.griffin@linaro.org>, linux-kbuild@vger.kernel.org, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Chen-Yu Tsai <wenst@chromium.org>, 
	Will Deacon <will@kernel.org>, Nathan Chancellor <nathan@kernel.org>, Devicetree@vger.kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Nicolas Schier <nsc@kernel.org>, linux-kernel@vger.kernel.org, 
	Saravana Kannan <saravanak@kernel.org>, Brian Norris <briannorris@chromium.org>, 
	Alice Ryhl <aliceryhl@google.com>, Jonathan Corbet <corbet@lwn.net>, 
	Josh Poimboeuf <jpoimboe@kernel.org>, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
	Manuel Ebner <manuelebnerli@mailbox.org>, Marco Elver <elver@google.com>, 
	Mark Rutland <mark.rutland@arm.com>, Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, 
	"Peter Zijlstra (Intel)" <peterz@infradead.org>, Randy Dunlap <rdunlap@infradead.org>, Rong Xu <xur@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Douglas,

On 2026-11-13T21:09:09, Douglas Anderson <dianders@chromium.org> wrote:
> kbuild: fit: Support selecting DTBs and config properties from a file
>
> Allow passing `FIT_CONFIG=<path>` on the make command line (relative to
> either `$(srctree)` or `arch/$(SRCARCH)/boot/dts/`) when building
> `image.fit` to select which DTBs are built and included in the FIT image
> and to optionally set properties or subnodes on each
> `/configurations/conf-N` node.
>
> The `.fitconfig` file uses standard INI syntax parsed by Python's
> `configparser` module:
> - `#` starts a comment.
> - Each `[<dtb-name>.dtb]` section header specifies a `.dtb` filename
>   (relative to the directory containing the `.fitconfig` file), starting
>   a new FIT configuration entry.
> - Optional `<prop> = <value>` lines inside a section set or override
>   properties on that `/configurations/conf-N` node, or on a child
>   subnode when `<subnode>/<prop> = <value>` is used (for example, adding
>   a `match-1` subnode with board/SoC matching properties per [1]).
>   Unquoted integer literals (such as `0x070406` or `123`) are written as
>   32-bit integer cells; all other values (including values enclosed in
> [...]
>
>  Documentation/kbuild/kbuild.rst |   7 +++
>  arch/arm64/Makefile             |   3 +-
>  scripts/Makefile.dtbs           |   9 ++++
>  scripts/Makefile.lib            |  25 +++++++++
>  scripts/make_fit.py             | 117 +++++++++++++++++++++++++++++++++++-----
>  5 files changed, 146 insertions(+), 15 deletions(-)

> diff --git a/Documentation/kbuild/kbuild.rst b/Documentation/kbuild/kbuild.rst
> @@ -376,3 +376,10 @@ FIT_DECOMPOSE_DTBS
> +FIT_CONFIG
> +----------
> +Path to a ``.fitconfig`` configuration file (relative to ``$(srctree)`` or
> +``arch/$(SRCARCH)/boot/dts/``) selecting which DTBs to build and include in
> +``image.fit`` and optionally setting properties or subnodes on each
> +``/configurations/conf-N`` node.

This doesn't describe the file format, which is only explained in the
commit message and the parse_config() docstring. People writing a
.fitconfig file will look in Documentation/ for it, so please can you
document the syntax here, or in a separate file referenced from here?
That means the section names, the 'key = value' lines, the
'subnode/prop' form and the integer/string rules.

> diff --git a/scripts/Makefile.dtbs b/scripts/Makefile.dtbs
> @@ -5,6 +5,15 @@ all-dtb := $(dtb-y) $(dtb-)
> +ifdef FIT_CONFIG_FILE
> +ifneq ($(filter arch/$(SRCARCH)/boot/dts%, $(obj)),)
> +dtb-y := $(filter $(all-dtb), \
> +	$(patsubst $(obj)/%, %, $(filter $(obj)/%, $(FIT_CONFIG_DTBS))))
> +endif
> +endif

Since all-dtb includes $(dtb-), this also builds DTBs for platforms
that are disabled in Kconfig. For example,
FIT_CONFIG=qcom/sc7180-trogdor.fitconfig with ARCH_QCOM=n puts the
trogdor DTBs in a FIT with a kernel which cannot boot them. Is that
intended?

Also, this filter silently drops a section name with a typo, so the
first sign of the mistake is a FileNotFoundError traceback from
make_fit.py. It would be worth having make_fit.py check that every DTB
in the config is present, with a clear message if one is missing.

> diff --git a/scripts/make_fit.py b/scripts/make_fit.py
> @@ -160,6 +177,49 @@ def write_ramdisk(fsw, data, args):
> +    if len(val) >= 2 and val.startswith('"') and val.endswith('"'):
> +        fsw.property_string(name, val[1:-1])
> +        return
> +    try:
> +        fsw.property_u32(name, int(val, 0))
> +    except ValueError:
> +        fsw.property_string(name, val)

The typing here is loose, and anything that doesn't match silently
becomes a string. The commit message says 'compatible' can be
overridden, but a stringlist such as this one starts and ends with a
double quote:

    compatible = "x,y", "x,z"

so it is written as the single string 'x,y", "x,z' instead. Also,
configparser does not strip inline comments by default, so
'match-1/board-id = 0x070406 # blazer' silently becomes a string
property rather than a u32. In the other direction, a value over 32
bits or a negative one gets past the ValueError check, and I believe
it then fails with a struct.error traceback.

It would be worth using dts syntax for the values instead, i.e. "a",
"b" for strings and <0x070406> for cells, and rejecting anything else.
That matches what people already write in the .dts files next to the
.fitconfig file, makes the typing explicit and allows multi-cell
values. What do you think?

> diff --git a/scripts/make_fit.py b/scripts/make_fit.py
> @@ -170,20 +230,35 @@ def finish_fit(fsw, entries, has_ramdisk=False):
> +                for pname, pval in props.items():
> +                    if '/' in pname:
> +                        subnode, subprop = pname.split('/', 1)
> +                        subnodes[subnode][subprop] = pval
> +                    else:
> +                        write_prop(fsw, pname, pval)
>                  fsw.property('fdt', bytes(''.join(f'fdt-{x}\x00' for x in files), "ascii"))
>                  fsw.property_string('kernel', 'kernel')

If the .fitconfig file sets 'fdt', 'kernel' or 'ramdisk', the property
is written twice in the same node, which makes the FIT invalid.
Similarly, 'a/b/c = 1' creates a subnode 'a' containing a property
called 'b/c'. Please can you reject these with a clear error?

Regards,
Simon
