Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.137
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797751406;
	b=cuZffhJIfN6HCEz3Q/TzXXiDFieCNfBM/5yykxd9ao9a53icYpBRBWdIKLLworwqgDd+
	 odpua+U+WwhJBa4BjieR+YZXuTy+as0nr1rZSsJDoK3QR1IIHyuAYeA06r+yWVjUzzpf7
	 gQBZlVytkHof4uCAyoaq1IQxdE3J4dfopFi9Mx5DPq4WVc7z3jtl8aqcNZxuzMqn9ogaz
	 5hJutDikbsNAIQtzSJwALlTTGHRDMkKHFlr83j/lZ/3nm/2IJv2JdaoTUtfzPJWqv5DyF
	 /di643w20eSdZJc8vDMFA5gw5oNY81W3If3qwVvaC8Iz06HbiN9higPz46x+mr3RIpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=D3XS8eAg2CncLdtUN1A4DR6+RsG4VpvbZJef2LI+LEw=;
	b=CM5B4Y+FvOHZ6/rub+QUrV+z7OBXcbmo7x5xvr/DOqFCVPTSXC3YpCngsAuTSvJJapkg
	 LglBXqN77sf2Q1NbWHynJJg7NVzt8sGqVYUY7i4m0D9aUDE4Om3qFaTLxxfTqBJLdSanN
	 F59DO/WDHXc2U49scimsWKvYf+3y1Xl0ALU90nWgBhst8DhgnP4pgjJ2Raz9CUPahsFBK
	 12Fh7sYgT0jmCfuPJUSktefKEiuGU1i5kJdvnWcRl43kFyra0rUiGAc7KmGX1TKM0vDeX
	 jotb+bIaIMGOQY71kzDs7XNOlUDYTvjjUWnjOPiCZWc+P7PFC0UtQLE6c+2ZR4d6Hkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fIxnKqO/";
	arc=fail smtp.remote-ip=74.125.224.137
Received: from mail-yx2-f9.google.com (mail-yx2-f9.google.com [74.125.224.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D78A606A332
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 07:23:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D78A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fIxnKqO/
Received: by mail-yx2-f9.google.com with SMTP id 00721157ae682-8b4d009162bso7780057b3.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 23:23:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751405; cv=none;
        d=google.com; s=arc-20260327;
        b=E/J/hX9XSmMl/PhR0puWGR+6mOKOa+pNjMVPQeMKAdjp/1JPd9lgGwZXGjDPY7pOp+
         DPTn3zl2ak7ZLNOx1ndjZsk7a26giK3BFtJ9NF3lnd3OqPfh5Tc4V+pn84+BNdOoikb3
         H5g7vk/X+k2WAVF/zp1tLeU75hQFVPGhinPXZItTxoLopN/ryKnMbRzPMJGb/5fpew9y
         aRnrjJXG08e8kplIKd0IlPU164rkSFo2yXdqDE1iJ4545MYUz/VXrKZhHPZHYBQ62rh4
         md2zsvI7egkfcTRUtoyyCnZFElleqX2AM+E8LRF5sVZGzON8fpvlwWqjbEdnuymLE6P9
         Nvjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=D3XS8eAg2CncLdtUN1A4DR6+RsG4VpvbZJef2LI+LEw=;
        fh=MjiFaRXwVsgo2BadFG/kthLU/XsMcBGcxnpwiwjCEmw=;
        b=K/R17WN1rx5Ug1dH+OBtQjl1giQ6mCm898Wv/GlK1d20QlTUdt8hTJtbyJShcQjELz
         1XZUwrzxJF1anj3EYCCRSD00oskoIHEEwUIH4fXC66M68xzYnkPpgLHWIAPsIXk8bsl8
         bkX4QHzwAZs5UDZ5GYu0mPTHLdDYOp2+R8YhXnls54soaYgdZnpk3P0mNYw5lj3SwiKn
         XiIHal0iqrlGvZD31CtSeVbmcYBecwOEKoO/CNzaJnAojANTITa4gS5iWw0xo9mBJtPK
         IFkPCnCPAoMmL49ZXFcGWoy5ZfVr4fU29HEFuVYvsgVvnwhCFNLoFZq6IuzQ5e+ptbrl
         2j6Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751405; x=1798356205; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D3XS8eAg2CncLdtUN1A4DR6+RsG4VpvbZJef2LI+LEw=;
        b=fIxnKqO/TddLy2mFCpm8AFYoYN2k60o9u91O0+MMviRTNTEv7U/SrDA5P9kD6LZWex
         kcmtXWPgzIAn2wigg3h6AEjtcEvUh8j6vHNAg4WXgJ4+jSmW68cxiptCaO0GzixpQGmZ
         CJk+X+n2wa1/+tR2spuNgEinciaKoGBP1KTbc4NkcXPeS71VHD2NXXSZDRpEAe7wbDgA
         AadBJD66VnPe93uZauBwCosZARztAOg3p69x5N06F6TD+Ld/jfYPsejU7l6FGtR5i0hX
         +5tswlrJSlNCk5/t+M4SBkqTZjp5Z/n3uU0OSUohaxmgWbqkCqdUryKjJtlfcqc7bvoF
         EA4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751405; x=1798356205;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D3XS8eAg2CncLdtUN1A4DR6+RsG4VpvbZJef2LI+LEw=;
        b=DJ4tzb5Hh3XayTBU5fI+XBQ/soiUnFpA4OtXOinbWkOESBbfjIXB58AyfWJhpnVPO0
         zchCsaGJflzD+xGprjJEAXxiO3RED4oCnPRP8EXedesp5zxvJN8A6HTE6QrXcnxGU1cH
         gRQDqE1eKf9ZdD5YWUgw3/yZDW0FEn/FlWzd4JA3WYICjf2NQe/aQTBZNThC0rK8m1a4
         dW4PiZ+pPD8AaB6ljsbtAUTRBWwqURRSw3jGtkqyiLg++6qIpn3NHgt6r3huXsCGcywC
         1mStpPtVEEm+lF4mPaWe7yZRx357VoN1BJgo912wo2dkjyhl3Kjji1cPKTP7oFHX4Lxq
         jVqw==
X-Forwarded-Encrypted: i=1; AL+hErHibjhZqQepQtcb4RpzJHlkgTC8kpfw+6oI9vMOLBh8X6DNR9WBOzBnupnuBWQ46ooW9Dzy97DzqmyKhoE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFp2dqtOS9PZXUxaXQ9pcbRdLAOqeqVBHfhG3nJ9d2gjPATKmUG
	ltl0ti3EKuA62gllx851qYAWIV9NdJTOg2Vr/aBv7ItPe6x9a6nmNMkLuSEF7gl3CPM7Ron74w4
	Xq+onuVgaukoKeFcppoDfi18SyVPXWZIeMA39hOonrtOmThsBj9zK
X-Gm-Gg: AZFdTZfrxP4wFBy6l49PAlHZATHTprSCnzRR+ajxLxSvYcnVGh1n7kolwiJBIvljZm+
	RIcMC+mveN9tIWb9hXlegLhWTFgapC4ZA8mBLzbqUb7oUDEntKJpdTXQgDch3UPQf+OdCtzCfYi
	uRRFepxAePJnufklUgZZwA4lZHrX0U8LInoKS3WnvScSACTc5BGCxrmbaBW9PxXSzYe+/QNDuni
	jHD8t52kZS3ZobNvGbvYeN8ph3nTYDGxYm+eRsWEXlU7g7z8/E5v/OHp5QtimlcWsda9nGJZoNY
	+bHPx06VxGmjPRAIqYTiry7UobAnlnnh545TByRZVkx5/UEm1yRLDmi9GCx3UXRcUFW97tQHDJm
	opQqGc/MPmvZ683CSazrMU05zQMEUYxK1xqLN2CR4kgoODYjIWGvO2SdIgqs=
X-Received: by 2002:a05:690c:fcc:b0:8b1:f47:9c07 with SMTP id
 00721157ae682-8b8e3364c73mr13275877b3.25.1797751405294; Sat, 19 Dec 2026
 23:23:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218160328.3859305-1-l1za0.sec@gmail.com>
In-Reply-To: <20261218160328.3859305-1-l1za0.sec@gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:23:13 +0800
X-Gm-Features: Aa3M54prHYZhbgAlwsXjIsg9iVygIpQDOJ7wL7FRp_9sxg9dZFstg4mY-ygPee0
Message-ID: <CAAwbnpcwVvdAt5xfYPSN9ux9yYeqyz6sWJjaaTb_WmoPvd_S4Q@mail.gmail.com>
Subject: Re: [PATCH] tty: vcc: release machine description on allocation failure
To: davem@davemloft.net, gregkh@linuxfoundation.org, jirislaby@kernel.org
Cc: yiyang13@huawei.com, sparclinux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 12:03=E2=80=AFAM <l1za0.sec@gmail.com> wrote:
>
> From: Haocheng Yu <l1za0.sec@gmail.com>
>
> vcc_probe() holds a machine description reference while looking up the
> port's domain name. If kstrdup() fails, the error path unregisters the
> TTY but never releases that reference. As a result, the old machine
> description can remain allocated after an update.
>
> Release the reference before jumping to the cleanup path, as the other
> error paths after mdesc_grab() already do.
>
> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> Fixes: d81ffb87aaa7 ("tty: vcc: Add check for kstrdup() in vcc_probe()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> ---
>  drivers/tty/vcc.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/tty/vcc.c b/drivers/tty/vcc.c
> index 9adb533..49c03ae 100644
> --- a/drivers/tty/vcc.c
> +++ b/drivers/tty/vcc.c
> @@ -630,6 +630,7 @@ static int vcc_probe(struct vio_dev *vdev, const stru=
ct vio_device_id *id)
>         port->domain =3D kstrdup(domain, GFP_KERNEL);
>         if (!port->domain) {
>                 rv =3D -ENOMEM;
> +               mdesc_release(hp);
>                 goto unreg_tty;
>         }
>
> base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> --
> 2.43.0

Please hold off on applying this patch for now. I need to properly reproduc=
e
and verify the issue before resending it.

Sorry for the inconvenience.
