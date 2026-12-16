Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797441693;
	b=MtF4fNTf+aCrLiz7JvJLV2hmvbUDbyfaF5zP/Bxl4MmaBGCz48TSWL01DsUDhMfpFagi
	 U0D/64hNkayekDF3uDZYr+TsxZ9v7C6zBdYKlRD4pZIDvxzzZ6RE92tJ1IsHsSBkN/aO2
	 qS/ATcEE6QOGBzcYG1ElfhcH4ZL/FDTkIpIcm0TE5Kdaw8ekr+adC0L82gbjosPjZkhsD
	 CSI/LC/PX/zmYtURRPXnnUU2ufbXv7jeq7EGh/eRpM5jPkKLPNHQvvcpl+VGLbNHm3p67
	 lMDO+7NdjZg7ImzXQYosf4Hkn3458v7jWoJxlfpR8QceGZfzzMDlV6ma5d0F2qKHOJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ewZQ57eIe44pceKYXKDQogvpHxcmsOziVBKNJ8211Ns=;
	b=KWVTWBE9Xc1t2GxA6IswzynL1oHBfB7JkJvXOOJHoDrlleqB5zA7pUNpPPP78wYW++Il
	 hNnV9Eb6U3jx7rXJV63DdE7LVrjQIVQa5CaU07YKWturZ4fwT569+335YdztbViA5bQg2
	 mecIvfB72CMuHS55WX2AI9TqwhnDoiHp5biK3bwnZZeAkcVpFtdVnaAU7Dd0i/oN0nYwB
	 AmvVzE8iN+xKi2YMW91LErxsBpKX/uA2y8/GBxPYLSair1y+2pHe8vxpabe8d6A9sNH8t
	 hv7VtmNkG1w0cdLlJaxdMGDf/LHFT39hOc+qDh27ip2HW0oj9T3cO6b5Rh5BkgmYv8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hFUgcz++;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F87E606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:21:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F87E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hFUgcz++
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5ffcf160dso2171646c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:21:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797441692; cv=none;
        d=google.com; s=arc-20260327;
        b=PTJfP/oD1LhYcqffoO6aERxs/urNIL79A5IkNZRjJGWG5ioRuhRqw0aXzWkzIfSQpc
         Y8RqV9qA4AKe5YdtZJ7c5g6OV88WDcw9EfJcr4sMe/x+G2MB1ZEmht+XOrmRiLN4aEGc
         8/Ha18wupU3AO1TUvOYdgsvBUkdILMkfLPHIrFSSpsw3W+mo5QK0NVthdv4TiS26PWYd
         C+2i9OXbb2ni7yVTG1mTt7U4eHQS6akBc1CYwgkyVTkQyJUEXL0CDRwUb5Lf2s0dY9Vc
         bhOdhOnU+wp1tx7FOToGkiCIHasi6ml79Pj3JpW0ecL+BJZcilG+TS2IJNyop28mwDq9
         WVlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ewZQ57eIe44pceKYXKDQogvpHxcmsOziVBKNJ8211Ns=;
        fh=PGi36z+YV879a5aiLCpGvVtYvwWKvwgpRAUmu0VQH5s=;
        b=q6L9arJYvafa7rKR3QrnFR/nirw2P2bpfrlqnsU2BnkA/e7Q+lfr9zhWB89a4IYpkB
         kYZwy5hZMvYwwEVfAG1G3D0a6R5+zosNtSvBXQUmWbQRA0I5NNeKktopsos8blqTiXu4
         5MnASw5DiVRUV8HOED+6obYJjcZBY4TCuDy4xeEzVdUigCLBW8Atw05nUlVIHCXOH8ov
         3ktvz9+S5xHnl88s3bCUQsbMev6Kcaix3CBC3wv7wJKeNN0aIePB/cU0Qb3CIwJJy5vQ
         JaVSKi2BT8M9OUDQ+Gxlzadoz7nxi9ifupYCs21pJ4VUGHQPwng6kQ+ImYh8ucXyHvGy
         qdLA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797441692; x=1798046492; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ewZQ57eIe44pceKYXKDQogvpHxcmsOziVBKNJ8211Ns=;
        b=hFUgcz++ekj7RJUekjAAcUWKkZZsWGMh+cSlcHgOGRzImaV0CRlb9h7MerAqFRmGDq
         tvCTqqfU+riMxwRiUaoy/ZnyTyFNymgCWCeOO2R4N2cgf9Zaqz6oQztnnxylhMgDc8g2
         oIxoxy5CicS5AmbbyPKSWWF9qjnSNtSKn/ZETL/gIlDQIQPIcVO3AN/shbLdg5bvC63D
         KfLjhv4V4jBnoKokJ+BaLdEE+t9ajsjtjJDBfBVnKLXGMzmI9kzJuxWZg6MXdPRpbA77
         TjndEsP0T8X99nObthkyR3c76ku0GFcLsGU7OKIJ89CfBTD3ROAR4JhbISHEVIfT7oTF
         9yRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441692; x=1798046492;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ewZQ57eIe44pceKYXKDQogvpHxcmsOziVBKNJ8211Ns=;
        b=TNMTsBy+1/remTwpAa/s8kTVhzC7zFvjsjbWpUN7xM3h8hYbeQbfPOFQpcVe8Zjxla
         b5xGKP8XmJ2Yvsw7jboo3L3Icug3uEjx/4aYmna2ADWP8+X/OZgJyIJ3vZik7wB0qwn9
         5+QlquD3+cByGy3aHTWV1dNaxEL0Oi4UsRY3vnm/7fH6al146k2wzzCFz8k7Pa+KoVQA
         qthN23rUnjMWW8JATtwa1DcgKmNzl8Lz87gR0KYRLRnWznmipAX23L/ykb/qrRCW3iDD
         +1C51ETnvp7EW+WAGpnJ6KinfU1G15gAHiWatxXjtj+NhotrdgPseCBeEnZs85jzRcmS
         mVsQ==
X-Forwarded-Encrypted: i=1; AL+hErF4c62jM5Gq8/EFVh+zu9dwhVvPjXQWuHL9KN04xN10j3y5Lu/NlkwFRJSs4M/QGs01wfrXmcn1qdDGEuc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbQQEVB/jlaYzTbDJwI2/qvFBtcvHsj1eO2amGnZJtNgMVtltB
	qCtltdAphPlrn+Sk5K5DLdn1mBok/J6j05EZQLiUGQlje0ZNrqhwmJjXsoMX6WF2UuYV4HmItLL
	W3fFaZchtxm6QrIkQkkOsTt0Odwb0VV5SonEt3vAy
X-Gm-Gg: AZFdTZej81RcDEIYiLwsiwxj3eyCZto3vkmi9Alp8lgmAX5XLqBdZxBKdvPV9TSHbH4
	xHaxpt0bOoTlIcLOWXOWPscleA+SE1843W9jJjTzsMRxCW9G3HyEqRrvhgA7ghSJUZinFF4X1KQ
	AlyATSRWm+ilPflHrxLaqEn80pzGawNz/0kt7A4Rosjkw2NXLRhMKZlPsUFbZYP38H+jfm/e36V
	Srj46T9k0EGG7UaY1TkLNDxQioxl6XpSamlujWaDkPexO7PdU1fn7PGbA+O5pvCiTzygzKYbfAC
	2C9TzgnHhND/kJS+sPxuoM32gPcdVE9qvE6JD54O811oKUvyiffXdggbjbLeyhiMGFzjh5DKQ3J
	XQ0uHa548iKqCT9T5MpXvSzg1wftL2u9ZPSipWAUP2/j+Tc5g/jQ9UIXL
X-Received: by 2002:a05:701a:cb88:20b0:1b7:732f:f18 with SMTP id
 a92af1059eb24-1b8ebfe4908mr2593438c88.11.1797441690809; Wed, 16 Dec 2026
 09:21:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215193523.985078-1-zide.chen@intel.com>
In-Reply-To: <20261215193523.985078-1-zide.chen@intel.com>
From: Chun-Tse Shao <ctshao@google.com>
Date: Wed, 16 Dec 2026 09:20:54 -0800
X-Gm-Features: Aa3M54oAwQYpxUVZDz_kZNFTk-sfQluwiKlqV-FIsejk-3Oq0JB8G7fV5jO70rI
Message-ID: <CAJpZYjWo99ubuxGn6qUg+dKj5HDo04=TAv=tyLuQrsLp8e34QQ@mail.gmail.com>
Subject: Re: [PATCH v2 00/14] perf/x86/intel/uncore: Fix 64-bit counter config
To: Zide Chen <zide.chen@intel.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>, 
	Adrian Hunter <adrian.hunter@intel.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Andi Kleen <ak@linux.intel.com>, 
	Eranian Stephane <eranian@google.com>, linux-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, Dapeng Mi <dapeng1.mi@linux.intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks for the fix, Zide! Verified on DMR, GNR, SPR, ICX, and SKX
hardware (MMIO/PCI multi-event stride, 64-bit upper-dword/umask ops,
PCU filter bands, GNR CMS, and IMC format/threshold fixes)

Tested-by: Chun-Tse Shao <ctshao@google.com>


On Tue, Dec 15, 2026 at 11:47=E2=80=AFAM Zide Chen <zide.chen@intel.com> wr=
ote:
>
> Prerequisites:
> - Patch 01 ("perf/x86/intel/uncore: Add Granite Rapids CMS PMU support")
>   was originally submitted as a standalone patch:
>   https://lore.kernel.org/linux-perf-users/20261013194005.96615-1-zide.ch=
en@intel.com/
>   It is included here as Patch 01 to avoid merge conflicts.
>
> Changes in v2 (no logical changes):
>
> - Included the Granite Rapids CMS PMU patch as Patch 01.
> - Split Patch 10 from v1 Patch 08 to cleanly separate dropping the
>   redundant SPR_UNCORE_PCI_COMMON_FORMAT() macro from dropping the PCI op=
s.
>   (Sashiko)
> - Addressed review feedback and cleanup across patches. (Sashiko, Dapeng)
> - Collected Reviewed-by tags from Dapeng Mi on Patches 02-06, 08-09,
>   11-12, 14, and on Patch 01 from Dapeng Mi and Ian Rogers.
>
> v1: https://lore.kernel.org/linux-perf-users/20261205032253.258646-1-zide=
.chen@intel.com/T/#t
>
> Zide Chen (14):
>   perf/x86/intel/uncore: Add Granite Rapids CMS PMU support
>   perf/x86/intel/uncore: Fix PCU filter band mask calculation
>   perf/x86/intel/uncore: Fix ICX UPI and M3UPI box control offset
>   perf/x86/intel/uncore: Replace CTL_OFFS8 box flag with type flag
>   perf/x86/intel/uncore: Fix DMR MMIO counter control stride
>   perf/x86/intel/uncore: Drop spr_uncore_mmio_ops for generic MMIO
>   perf/x86/intel/uncore: Fix SPR/EMR/GNR/SRF IMC and HBM event formats
>   perf/x86/intel/uncore: Program upper dword in generic ops
>   perf/x86/intel/uncore: Drop spr_uncore_pci_ops for generic PCI
>   perf/x86/intel/uncore: Drop redundant SPR_UNCORE_PCI_COMMON_FORMAT()
>   perf/x86/intel/uncore: Fix SKX/SNR/ICX PCI extended umask truncation
>   perf/x86/intel/uncore: Program SNR PCIe3 upper filter before enable
>   perf/x86/intel/uncore: Consolidate SKX, SNR and ICX PCI uncore ops
>   perf/x86/intel/uncore: Fix DMR IMC threshold field
>
>  arch/x86/events/intel/uncore.h           |  51 +++-
>  arch/x86/events/intel/uncore_discovery.c |  44 ++--
>  arch/x86/events/intel/uncore_discovery.h |  10 +-
>  arch/x86/events/intel/uncore_snbep.c     | 304 ++++++++++-------------
>  4 files changed, 209 insertions(+), 200 deletions(-)
>
> base-commit: 9ab83cacdf4ce4e00c2240dd2e748166f6132b89
>
> --
> 2.56.1
>
>
