Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796746716;
	b=s7xWuYEuzpqP3MCp3m/oXl/N0D0+fKc5Tdo/FCGOk9OoEfFK/CPLLgyIeTz/ydXMK5Q0
	 5G9Ljcxhc1U9dnz/O1jlDoyMMoIsbF5gZUWItOC0vq0xO+XxbQol2/168bTMfkKA4ZZVj
	 xMT0nHBxS6/185b8UOE71QCJk4sqGUUz8GmPYMYzpi0BMXHJtPw6BGQooRQWvKIXIstr5
	 7AU1MbwX4wbNyYw7UZkakJHaG2dUc+Umm+QBysBjJn+enyt1nHsYJrEtS8PkmewORuZVh
	 QT3swEjS1loYj9WxgBLWEdVGxV0aiBaZOJFvFLTdNOPejUb545155iTWXQDp9X81EFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=q79Dod8dkSBKVwyhRUTVyWGHtLgS5QkTeIl10J+iIgI=;
	b=u0tQsaNRTN2LMdqeHSO/o/nLSdIhH2H4Ng5zSs7JMQszwt9ZpYYsuQqK15JNiZzMFMQ1
	 0WDs9pbhEbQVUOLnv56ZUgFLBQ4r0+b2Qx9kP1ZHKIMw0WnHnvS76U8V1YJoIXC7W8iOF
	 +3NwrAEtIbjE08wmeVE0i0TIyvG1QIgM9kHs+xBBJjbaP5/T+2xUSMfasgWiyZRYpJs8H
	 eoq5KXszBcPSSoxDaPgU15nZFSWrux82IJgJ94Y9Y/eHmDyEI1qKjGsH1BVdYlNIU5O3J
	 fTNRcnAKZ399p69mklcKcf4ZtbUrG82CJkZbhRgWhO2IWjHdD9yLH23wV0+XTvzqA2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z2LNB+ru;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55983606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:18:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55983606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z2LNB+ru
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b5e346b658so150017b3.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:18:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796746714; cv=none;
        d=google.com; s=arc-20260327;
        b=jd9B3R6GRvWiCcwvzsfyVyYTxhEEUKpzSbIycvlRBrDJ7oVo48nFm1ORy0DnVqgTqL
         QpaXNtiyuxdxVOqoIYU7cwLzD+qu2AGLC5ah5LB5E/Hn8U+N1Ocnn57+sBI0S5pMONJb
         y1M4p8VyWmWCkDxiRbNjiEemN4fDVBdiJyD5IEZJ7gAHqtmXlEoIor8xRK4sfUM+vNVn
         u1HF5sLy/U4EeH/4or6E1el4hyyPrB3v07MFl5E7r0e6EGtfYheOPmSfLXHPmQrqbo1G
         hKEF8UrCUj6l4+l8IdjigCvN+Avi5/Lx0juzR/lUHIkC0jwjdImE4FaAG9HoqeWVC6Mv
         X6BA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=q79Dod8dkSBKVwyhRUTVyWGHtLgS5QkTeIl10J+iIgI=;
        fh=yWOxurv8rdoRsZI6DONneQzt1z+Ydz1qhnX6xApYtKs=;
        b=K0gGD30v3Zq7Zl1PoxldM7ZZ+f89jxJV/rWLp0LMMS0PgCacJoBIFQql7NFDPhM+S0
         p6ztz6unUhHLQRA7NLd2KUg7/m1Gw/aU4AJEl/VK3rPrjPqs3pHLSL+KNzA7r58Nmm1e
         mGfnOSPPpDUZW4y4mTWDLktIY2fVC224aj67YK9SHPMdFfvrDhpM7u5HKGqrj6NPxnZP
         fAbsOWFeaGhKwdGB0KMolhDsb8HnwizJBPDfaB5U2jRyMWY1aO7MubX/CEe5PR92ZgZ3
         PvnClF+fPaX5gIufpHHum6ApFze46UDlMUHpLFCRKeXrRZRRipwIxOSrNG1qXMeEBJrQ
         eUZQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796746714; x=1797351514; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q79Dod8dkSBKVwyhRUTVyWGHtLgS5QkTeIl10J+iIgI=;
        b=Z2LNB+ruvA7gvo8KK32QFvcwwGeXInEqk8Xx/V/BbiWs5HPCsIWCnqoAB7dSYOekWF
         oeSf81olfTxeJ/uED16PuINXiIUCxJSKsf3tlEw1hdyd+oC6hKByhJY36YtReKfqynqB
         /LHG169G9Ez/Z6x0QsWy8xhJhA19OL2g5Cxzvgd1UA5GuYeucsndgQ+sOpvz6yDNNmEM
         wdoeMRB6p9/q9hY6fOKjCpLfD4fZiVjPIjyQWcMtj5DzRVn+vXGMHZ+3nOi3iP/Hk9Jg
         pd1/6tLQfg5IKmac3uQNJeEnIa3hLMZXg7VJVua10uJiBywmZCWaoeRt7HkiU5yCND2Z
         j4wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746714; x=1797351514;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q79Dod8dkSBKVwyhRUTVyWGHtLgS5QkTeIl10J+iIgI=;
        b=dbMYj9zUWmAHSd2LqnaCAw/CsZZvRMUbEAAq2W9jLl5q00W9hzosZa65vq8eyafBIJ
         vo6pSSBAa5QQ3mMH4/YCqDlEKWi5MOHoJk09fu2Ak5b01c2zrjAgZ6iPXLMXP4rjpKmI
         c4MKkDyWTgecNM9ylw79ibIhes0xpv4Rc4U1CWmBrel2bahWGcevP+VPAI0Xtt/N1laG
         niX8ZEd0u7Dl+YVfpr8t+xkNfytlUIPAPjjyyIoKRQdoB0Mluv7nUhUCBN+jo8j5+HMh
         UTEikPpg68xSmDgAXDQQf6nvsrKNjrSq96n1S1WTA4Gy6afxrBlU2FzvuKhMdsL639M3
         1fFg==
X-Forwarded-Encrypted: i=1; AL+hErGcc4WZjUc9JevSBISE7dKWPfPkHqFPOUaB5H8Q4KrIwgFt4SKWAPZY4NmTlhLK2sh2XpRmZm5TGn33eAg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEml3LdizqWt/XK9takffP4M9PUbSh+QmLeQu1s8YU03r6QLhtN
	wvZZ1kWLOUFkYoN+Fkp4+QvnqzeNjJCc0uyEHJtsir4OTXHVVAAjaCLP21qhofJrFErc4veKl0q
	JhlCrvIm5VLEemA6oLbrMOV9R3DRXY8w=
X-Gm-Gg: AZFdTZfXZVZ+IjmMhiU5aNYMUFpc/8z2cifAIAA80lIhcunC+vHt9Vuj7CsFzw1qcLG
	3+APOOFuYrFBEeJaPEIvyEP1CfsmJb93pdok3pXOhrp82lePDhwY7+34P145gFSz+vya4iqfpgU
	F/XlbV6HU/lZAbHyPhmR00lmcMk4EMU8WQkbHt3i3hi9HdFfsIHZokaPfdEDa1MyZ8Sn8B2LHwd
	OKhK6MHIiDLC7SfXtHLbNUhN1Y6BH0HopGyvQzXjyw8VyP0TggeeyRfI3lSHpy0cnHNJiCK0h2H
	LlSOWCNWmuTERLu25S6KIcHYxt+b44ipSSFRxmgnKdgGpKANJg+ZdhgnFwU5N2DjyNVkZU47sg/
	bLT49ocoJ23ku58akNKptPWAl7AOSW6h9gzf1H4Si0I9mcHBKpe+yZavdhk9Oeyt9dptgw81Gug
	OZBFX/45xPVsP8jabnaaBWe471z1Ret5Te/8KcvndN1p05Ot9YL0GCb9JR
X-Received: by 2002:a05:690c:dd1:b0:8b0:d785:b850 with SMTP id
 00721157ae682-8b660d70becmr72995017b3.29.1796746714221; Tue, 08 Dec 2026
 08:18:34 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208103451.2650992-1-hildawu@realtek.com>
In-Reply-To: <20261208103451.2650992-1-hildawu@realtek.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Tue, 8 Dec 2026 11:18:22 -0500
X-Gm-Features: Aa3M54rcWqa_6RZIjV_uykW9hVnS1eKby1qAW4v1lRxH-mZioCRLwLVBjyLFjP8
Message-ID: <CABBYNZKSdPKi0QRwMuW6_xv0eW=CLAeYTr1=yKYiR+KAJwb2hw@mail.gmail.com>
Subject: Re: [PATCH v12 0/2] Bluetooth: btrtl: Add firmware format v3 support
 and RTL8922D
To: Hilda Wu <hildawu@realtek.com>
Cc: marcel@holtmann.org, linux-bluetooth@vger.kernel.org, 
	linux-kernel@vger.kernel.org, alex_lu@realsil.com.cn, 
	jason_mao@realsil.com.cn, zoey_zhou@realsil.com.cn, max.chou@realtek.com, 
	kidman@realtek.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Hilda,

On Tue, Dec 8, 2026 at 5:34=E2=80=AFAM Hilda Wu <hildawu@realtek.com> wrote=
:
>
> This series adds support for the new Realtek firmware format v3 and for
> the first controller that uses it, the RTL8922D.
>
> Format v3 replaces the flat epatch container with a section/subsection
> layout that can carry several independently configurable images, selected
> by key id and IC cut, each with its own register fixups and optional
> per-image config file.  Patch 1 adds the parser and the downloader.  The
> new code lives in btrtl_enh.c, which is linked into the same module as
> btrtl_main.c, so the lifetime of the parsed image list follows the existi=
ng
> btrtl_device_info and no extra module or symbol_get() dependency is
> introduced.  Support for the existing v1 and v2 firmware is unchanged.
>
> Patch 2 adds the RTL8922D id table entry, the matching quirks and the
> MODULE_FIRMWARE() entries.  The firmware binary will be submitted to the
> linux-firmware project separately.
>
> Both patches are needed for a working RTL8922D. Patch 2 depends only on
> patch 1 and the series should be applied as a whole.
>
> btrtl.c is renamed to btrtl_main.c so that it and btrtl_enh.c can be
> built as one composite object while keeping the module name btrtl.ko.
> The CONFIG_BT_RTL option and the exported symbols are unchanged.
>
> v12 addresses the Sashiko review of v11; see the changelogs in patches 1
> and 2.
>
> Testing was done on RTL8922D over USB (0bda:a82d, chip id 55) with
> rtl8922du_fw.bin; the boot log is included in patch 1.
>
> Alex Lu (1):
>   Bluetooth: btrtl: Add firmware format v3 support
>
> Hilda Wu (1):
>   Bluetooth: btrtl: Add the support for RTL8922D
>
>  drivers/bluetooth/Makefile                  |   2 +
>  drivers/bluetooth/btrtl.h                   |  90 ++-
>  drivers/bluetooth/btrtl_enh.c               | 799 ++++++++++++++++++++
>  drivers/bluetooth/{btrtl.c =3D> btrtl_main.c} | 233 ++++--
>  drivers/bluetooth/btusb_main.c              |  26 +-
>  5 files changed, 1068 insertions(+), 82 deletions(-)
>  create mode 100644 drivers/bluetooth/btrtl_enh.c
>  rename drivers/bluetooth/{btrtl.c =3D> btrtl_main.c} (87%)
>
> --
> 2.34.1

Sashiko flagged a few more issues:

https://sashiko.dev/#/patchset/20261208103451.2650992-1-hildawu%40realtek.c=
om

--=20
Luiz Augusto von Dentz
