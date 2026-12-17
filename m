Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797548910;
	b=cMCgJimHsWxI/hJt1h4lX9cDBVQ+YdEIWvfk6AfOo9JapoyS90Hwl/5n7L969gGT0B1C
	 A8C8I8aSM/gh3fHCU4viuMEu6aFLWd8cAWFhL2Yz6CjchTvOUQ4FoFrG9hUYijTMPALt7
	 crUqPLXtdbV4OAcU4rqysGRfRU6poYHecKhBfbH8fBGKxHizFtP4xDdkvaZ/+6IUeODIZ
	 Rb+zRjQCDHZPiYh+7ZBUXrrslzjhAmZsl+ZWVZSbTGFQc9yKocLTzGu+/2hiNYnFcCwiB
	 VokPEHWhASxgPFtZ5StwZs1Ha0JtsIJK12WGRKx3JmFMynXlNyGXzZiHYda+5xes2Vg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=86C5keyKZKuQfCnwvtBnONHK8alwyNuArlUlZW8ZThM=;
	b=u37UHLOdUloH7cSmvh5JcFgXGY2DKGk26Ah3/FjUTDou7HBy7CbeLSiPNYRtVJoBTi5j
	 ymrOylyJv711lOn1xV1YM/YVgI0p1FD/BUMt6qhbnRYOKRB6MoOyyKrJu+ibMUCDvAZef
	 Hv3tPdwsKBJJcrZQhV0D4LZ6uMHiw56XsT4awmymjmmaosv2WPdsoUX1tT7p2xq9QquTu
	 +8/uVNyZdKvT1pKjEuPGgNSn+QWUE2avCvJ9ZWuSCQVjvMVCKByJszfJJx1FYkGMI1GDX
	 xhE5rnn3EWICU9f+FHID+/owV9amkZQx0byYtJCkX1EXkQVXEVLqf6HCRY2ILV2aZ+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GJdV+ccs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26038606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:08:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26038606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GJdV+ccs
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6c35e4760b6so6847a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:08:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797548908; cv=none;
        d=google.com; s=arc-20260327;
        b=P9UWbNh483NbjS1y0OIbM43nzs4zqrhegZULPmmctEpA/pOYbCImqjogcXuymcT5J6
         ewjBLUOTY+ijQ9/rKUFPMzvxpHyXdxgXxIOhEPRbD+r/yIgv2wpedClch18IaYPa2a4F
         TLr+sAixMdVaVjP8wmZDTsURdmL5g3PaQnAR6W4vxfVj2LAiCrhX3J/dFXaTCxIbYyKr
         3p3gIgyvsts2tqkqiv+9LzFxrH8ohI2ROla4IG96X31Df/Y8rmAAXWlCEcOgP/HqZ0ak
         OUdrmdygjYREYVGZgZyDFJIA4qN+L/QxrC98ept7Lao9LSGUid6ORLON8cyxbQnprPju
         4gdw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=86C5keyKZKuQfCnwvtBnONHK8alwyNuArlUlZW8ZThM=;
        fh=wnWQjXax/J6V/nXbH8NhiGCbQ/JTOv8rzT4QEy80QYA=;
        b=kz8qKL7xuQC9lMbHF/56SvioV1hEdBMw+beuaZgcMwP7o9+GPSigPDrxLn0o0hlLWC
         c7Tbm9xbsezsjlVmvnH40T47Bc1h7TL+ARgnh75SvD+X7LVCwxVbHFv/jW34YESQFfNI
         IqWQoTu5VB+pkE1op9ZPbifzRl5RVK0Jp2KevqC1Qnr1twVDnNtrGfs9uC/O1ZszTfbH
         Jk/VJJjYpsOYfcf4OkEYkFDml8qQrvGu+PaOn/ErkwO7dcIdzfYGBpUtKFMcnVTxuvke
         lp3TW9pC92607PJJHpZQRM6TxUqaeWJF2UQHZJ4wnoevWMuXZYsH6WN7mai0BcNGjbwB
         YnYg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797548908; x=1798153708; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=86C5keyKZKuQfCnwvtBnONHK8alwyNuArlUlZW8ZThM=;
        b=GJdV+ccsAY17OAsdtS3C67SoLyLFVXZLO5oh7GzjrY3E1eVkqAJKkPz7OfZMfj6OGn
         mNHdhHvDaeXp0LQEX1s8Rahv9SjD2kYyVqFcO1BI8Jwc+T25uCYnusi5u9Ojw+F3abQI
         K+EvOWTYZUydZXRGQKL5nMCm7F7vdAFC7cUXaUk3wvK1pprmGXXQ6E6jjLHscXsEGvz+
         XSSEl6PUIUhe4a/sY7I2RjHXSqDQwwzAjs6EShH4NU+DthWHQl4apMAQwKNcrW3kBij1
         BOTqfSfsUUG1gcRUQoo/3Ry3YRo2k5l4kPAl6BDr7wzR2g4URRE7cFKGF2wsAMU37MAH
         t5pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548908; x=1798153708;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=86C5keyKZKuQfCnwvtBnONHK8alwyNuArlUlZW8ZThM=;
        b=uAF8eXFE+dDufF4Z40He/VZmDYl5K4MjcHWEU2gpMmefJb6WeCkSla94t/EcwkWtYt
         fjeQ36G55HGg8VUbNwZJD633AP0kZdvhDMRd7c4lmF225C34rKGpvre3Z7ohiHkRL708
         y9zuzoniP46WJv5EYiXIUmrsj2BP+22qL2PeK5WAp+s1dQJMWNBAaWZqniR1hbt/hF39
         34V94gAax/uZ8YdB0oWrKd8oUVJwvIGWdIxNgrQezVEqykK+dF1LuORIOXTqNJggTm9Q
         UbtlzB2jH4na8+s8U8ObOwY/nUPIT23RI3Ae+sg3l13ysKqykbMULUa5wW+wxkzn4H0C
         wq2A==
X-Forwarded-Encrypted: i=1; AL+hErGbwlipRAI9nOqCgKfuoPPnoRqGVF3ofigZn34TNqzfVws2CWY77N8oTCJ3ylXN1pgkRjDAo12uylfUK8s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPDgv3N/knyT2nFiILPU8dXvBaLOA3Wdel5UBPXHKLciISughG
	rmCG7mzodH1lhzlphCNpJRDsvpzJhgu3Bu02nxmqKsEtYkVDCQL8lfIuenh4kL9N9z10HKQwg0P
	s6pYtXPxMlfZUrQZSPZY620vx3Txx7Q0Dip8hKqzFv3P/1RckXO6K6zNoEYA=
X-Gm-Gg: AZFdTZesse1LhBQwdGeiQ/DOOxw1PpHWMz8n1nz4tzUeYt8y6kmyitvLAYvJyExlLm/
	TG/UIpOEZN+93WH+M4hhmkcOC0iudCGTKBLjsm93brIDyC4KDLw3oZKjmTwvBUMrs213XOn0jWk
	p6cOlcf/GIhH8IcMdOwnSMEeH6jhu/1xr+G+dShW9fe/cznG2ezelc9qJCX5XcwGSniMYJo/OXh
	G7dFSkmQITeXWtqDBsieFQ293uIVuTWDSam505jlDZ0pCq7+eSIA1hznfGMm+5Y2uAaCz/O7Px6
	twwNNs2Yy9LR8ychF1ZNQ4WRn6ZGlqWlZvrhnqUvy30khh9Ej3V8LkJoKxChdaxNk1y/m1PjhKm
	lACWnWVwYFaX5YjQcfZZSfS/MmhRZfaifZjxUz8dv7rFQyKPHicYN881z/3IxEQzykZkKoi36zC
	sfc4DA8QQ6sV4dmpaUelbRYLDdNs7p77jSK0uT8gpgOn2F7tAi
X-Received: by 2002:aa7:d596:0:b0:6bd:37e2:d0fa with SMTP id
 4fb4d7f45d1cf-6cc6bef6330mr19342a12.31.1797548908118; Thu, 17 Dec 2026
 15:08:28 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201230228.579036-1-yabinc@google.com>
In-Reply-To: <20261201230228.579036-1-yabinc@google.com>
From: Rong Xu <xur@google.com>
Date: Thu, 17 Dec 2026 15:08:14 -0800
X-Gm-Features: Aa3M54q27hva0W8TKCC10krG1IABDwTg_DhgrrZrpjxcWrFmCCguQNqdoLZR0tQ
Message-ID: <CAF1bQ=S6BH9ZaK+v22Hw-Kq553PrCt8QTqS3X9mbty8TFcmn=g@mail.gmail.com>
Subject: Re: [PATCH] kbuild: modinst: Strip .llvm_bb_addr_map on INSTALL_MOD_STRIP=1
To: Yabin Cui <yabinc@google.com>
Cc: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, Han Shen <shenhan@google.com>, 
	Nick Desaulniers <ndesaulniers@google.com>, linux-kbuild@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

 I have two minor inline comments. Otherwise the patch looks good to me.

Reviewed-by: Rong Xu <xur@google.com>

-Rong

On Tue, Dec 1, 2026 at 3:02=E2=80=AFPM Yabin Cui <yabinc@google.com> wrote:
>
> When CONFIG_PROPELLER_CLANG is enabled without
> CLANG_PROPELLER_PROFILE_PREFIX, Clang and LLD emit non-SHF_ALLOC
> .llvm_bb_addr_map metadata sections (along with .rela.llvm_bb_addr_map
> relocation sections and, on arm64, associated $d mapping symbols in
> .symtab) into loadable .ko modules.
>
> These sections must remain in the unstripped build-tree .ko files so
> offline tools such as llvm-propeller can generate profiles from them,
> but they are unused at runtime and inflate installed modules when
> INSTALL_MOD_STRIP=3D1 is passed to modules_install because --strip-debug
> only removes standard debug sections. For example, across 405 stripped
> arm64 modules in a 6.18 kernel build, leaving .llvm_bb_addr_map, its
> relocations, and associated $d mapping symbols behind adds ~4.2 MB
> (~5.7%) uncompressed.
>
> Append --remove-section=3D.llvm_bb_addr_map to the default strip options
> in scripts/Makefile.modinst when INSTALL_MOD_STRIP=3D1 and
> CONFIG_PROPELLER_CLANG is enabled. Stripping inside cmd_strip runs
> before cmd_sign and module compression, preserving appended module
> signatures and compressed outputs while leaving custom
> INSTALL_MOD_STRIP values unchanged.
>
> Both llvm-strip and GNU strip support --remove-section=3D<name>, remove
> all .llvm_bb_addr_map sections along with their .rela.llvm_bb_addr_map
> relocations and associated symbol table entries, and exit cleanly
> without warnings when .llvm_bb_addr_map is absent (for example, when
> building with CLANG_PROPELLER_PROFILE_PREFIX).
>
> Update the INSTALL_MOD_STRIP descriptions in scripts/Makefile.modinst,
> Documentation/kbuild/kbuild.rst, and Documentation/kbuild/makefiles.rst
> accordingly.
>
> Verified with out-of-tree LLVM=3D1 builds and modules_install on x86_64
> (both llvm-strip and GNU strip 2.47) and arm64 (non-LTO and ThinLTO)
> with CONFIG_DEBUG_INFO=3Dy and CONFIG_MODULE_SIG_ALL=3Dy:
> - Unstripped build-tree .ko files retain .debug_*, .llvm_bb_addr_map,
>   and .rela.llvm_bb_addr_map.
> - Installed .ko files with INSTALL_MOD_STRIP=3D1 and
>   CONFIG_PROPELLER_CLANG=3Dy strip all of those sections (and associated
>   arm64 $d symbols) while keeping valid PKCS#7 appended signatures
>   (unsigned prime_numbers.ko shrinks from 8384 to 7608 bytes on x86_64
>   and from 9168 to 8376 bytes on arm64, matching CONFIG_PROPELLER_CLANG=
=3Dn
>   installed sizes).
> - CONFIG_PROPELLER_CLANG=3Dn passes only --strip-debug, and custom
>   INSTALL_MOD_STRIP=3D--strip-unneeded overrides the defaults.
>
> The patch, documentation updates, changelog, and build/strip
> verification were prepared with assistance from Gemini based on the
> problem description and proposed fix.

Do we need an Assisted-by: tag? per
Documentation/process/coding-assistants.rst.

>
> Fixes: d5dc95836147 ("kbuild: Add Propeller configuration for kernel buil=
d")

Do we need this? This is a size optimization rather a bug fix.

> Signed-off-by: Yabin Cui <yabinc@google.com>
> ---
>  Documentation/kbuild/kbuild.rst    | 6 ++++--
>  Documentation/kbuild/makefiles.rst | 7 ++++---
>  scripts/Makefile.modinst           | 8 ++++++--
>  3 files changed, 14 insertions(+), 7 deletions(-)
>
> diff --git a/Documentation/kbuild/kbuild.rst b/Documentation/kbuild/kbuil=
d.rst
> index e71a692a559a..6fd22b0af069 100644
> --- a/Documentation/kbuild/kbuild.rst
> +++ b/Documentation/kbuild/kbuild.rst
> @@ -270,8 +270,10 @@ INSTALL_MOD_STRIP
>  -----------------
>  INSTALL_MOD_STRIP, if defined, will cause modules to be
>  stripped after they are installed.  If INSTALL_MOD_STRIP is '1', then
> -the default option --strip-debug will be used.  Otherwise,
> -INSTALL_MOD_STRIP value will be used as the options to the strip command=
.
> +the default option --strip-debug will be used (along with
> +--remove-section=3D.llvm_bb_addr_map when CONFIG_PROPELLER_CLANG is
> +enabled).  Otherwise, INSTALL_MOD_STRIP value will be used as the
> +options to the strip command.
>
>  INSTALL_HDR_PATH
>  ----------------
> diff --git a/Documentation/kbuild/makefiles.rst b/Documentation/kbuild/ma=
kefiles.rst
> index 535d30eef59a..69c8a8da6544 100644
> --- a/Documentation/kbuild/makefiles.rst
> +++ b/Documentation/kbuild/makefiles.rst
> @@ -1686,9 +1686,10 @@ INSTALL_MOD_PATH, MODLIB
>  INSTALL_MOD_STRIP
>    If this variable is specified, it will cause modules to be stripped
>    after they are installed.  If INSTALL_MOD_STRIP is "1", then the
> -  default option --strip-debug will be used.  Otherwise, the
> -  INSTALL_MOD_STRIP value will be used as the option(s) to the strip
> -  command.
> +  default option --strip-debug will be used (along with
> +  --remove-section=3D.llvm_bb_addr_map when CONFIG_PROPELLER_CLANG is
> +  enabled).  Otherwise, the INSTALL_MOD_STRIP value will be used as
> +  the option(s) to the strip command.
>
>  INSTALL_DTBS_PATH
>    This variable specifies a prefix for relocations required by build
> diff --git a/scripts/Makefile.modinst b/scripts/Makefile.modinst
> index 9ba45e5b32b1..1cef4b4485cd 100644
> --- a/scripts/Makefile.modinst
> +++ b/scripts/Makefile.modinst
> @@ -75,12 +75,16 @@ quiet_cmd_install =3D INSTALL $@
>  #
>  # INSTALL_MOD_STRIP, if defined, will cause modules to be stripped after=
 they
>  # are installed. If INSTALL_MOD_STRIP is '1', then the default option
> -# --strip-debug will be used. Otherwise, INSTALL_MOD_STRIP value will be=
 used
> -# as the options to the strip command.
> +# --strip-debug will be used (along with --remove-section=3D.llvm_bb_add=
r_map
> +# when CONFIG_PROPELLER_CLANG is enabled). Otherwise, INSTALL_MOD_STRIP =
value
> +# will be used as the options to the strip command.
>  ifdef INSTALL_MOD_STRIP
>
>  ifeq ($(INSTALL_MOD_STRIP),1)
>  strip-option :=3D --strip-debug
> +ifdef CONFIG_PROPELLER_CLANG
> +strip-option +=3D --remove-section=3D.llvm_bb_addr_map
> +endif
>  else
>  strip-option :=3D $(INSTALL_MOD_STRIP)
>  endif
>
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> --
> 2.56.1.911.g883d8bcb20-goog
>
