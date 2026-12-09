Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796823705;
	b=2R00962ZKOEaeRgyw2V+WvlRhRZCNYLgdF5OpGtPVeyJi3Lq89JC3N9/5S/ULbKSFrSZ
	 2Z9ZTkbtCySPB1LAoyMhVNd34BgaKS1on3P73zjxJi1p+nS6zTMT28aIeeyksomGEtnhD
	 0Tz4Rljaux4A3lgmko07I/XmCg5H+MXMLNsYqd26qnDK1LiSbXBTfJqpZvQcxmzkRj9QV
	 jl6JlxqkxUV+CDlWIpFH18H+jg7PgLW5J3RkQ3pFv9zj9m12jOKt4gnKMicU6pPpS3GpR
	 F3Ar8DmQXIwvj5fdYVhIR1va/q/NUd8lCtXsFukQ5E0CFUaR3jCTLCPpRdvTBHVPPZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=j2Vo0E3E4mNG6o8/pl3LB/tSPwpi9H+6wBcYLoFs6DU=;
	b=RYkyVV3r/j5K/M9rnI+bvKuRhqK1aR3ehegUeDVRcKqSmuwih1koyqF8liyTcweDuBkA
	 Uh4D3S1u0iKcnMLgvELheEqUWopL93j83XZOxbDIt5ebMQ+q4zl2E9niu2vk16FGHDhZR
	 94otnnt47lugFlDR8qMRTUqILwOCZj41vBMUIfb2lZlMgf1NcLhF6iSkBgOMilNclr+Ca
	 PWZ4V3lgLrBXRiFMwVPXXFWOGCfqYfIqkkNoGRAVz0CywVAzpqLCVQk7Cu1ftvWoBc0kE
	 zVp6EDN0wLs8GBxx99timycMbL7zVmDzjQ5mr0jCHaeFd+ohZRUJDiAEKWaw5g/wKhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sJn0Rqx0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35A47606A6A7
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:41:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35A47606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sJn0Rqx0
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67da69e7c31so1024712d50.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:41:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796823704; cv=none;
        d=google.com; s=arc-20260327;
        b=XdP/BwUHZkWjq8nXD8KZAppA2oVCVuViRtcj6S6ArzvcH919fid5zGKEhTgejSoygU
         HrQ0gOMGrIxgtE7Jc7uDwO1uRNNMVCG0FxPBzOFZaAECo8hQ0L380HVKWbJ1xYsV3hEA
         h0q+UgxPJs3Vw2WDKIX7PYsrcj3yezA5qvwrSxXqoUuaRZikh47jJxjFlXqWwAN9NJLl
         1llQy6qzbMiuTtxjCsP+zTIJcN1o8qpoJOQOeDVF45RLMvSy72ebhIMxWVYCYAORFZq0
         IiOEfgztMIetoToxOUGLvr0s73feWkDzVqodE37Y3xmlhn8RItxlhrnn8rR/rMbeieli
         Tw1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=j2Vo0E3E4mNG6o8/pl3LB/tSPwpi9H+6wBcYLoFs6DU=;
        fh=6+Vu1v7oKPnoRUGKzIw3YdlAJUBqqlUxDKzxke7gKK4=;
        b=IC9RANQ+hMoDDsqYe2UX6c776+3bpDrEA4IAZojbDdG8hhVbPNTdE3oz+blLJTbhPF
         1ilwHEJL8FtBTt6LpBIu7OxVB9nVtlXct0Hd91uSRQJhqTpTRJLdZY9XpkOQaw3x+8QI
         ljqkwMVMMo64WMge2Req/hjceY7j1s/v40iL/A1U3OUa+QL7ApZ+dRY00uTzDdvXdSI/
         5RHXmHecoFTTbw7sT5IcBb7qo6ejwbYTGg3y+Ev8pHTFW4KaMP5eLSMRzd2Oixgu+B2I
         clKQt0qYWvKACad/JaAsYoHo0PG6vcVW4b0/Bl32ya8/vtFwXtkmB8PdypBA014JP7bd
         bpuw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823704; x=1797428504; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j2Vo0E3E4mNG6o8/pl3LB/tSPwpi9H+6wBcYLoFs6DU=;
        b=sJn0Rqx0mEwLOYW8MoV4qSIfMk1u6pnR6/5XtCm7+Cf9oWocf3qJ5dJGigzM0u8pD2
         0QOiEBCmR3zcAXtTVM3c+YZDK7qruhtrVxRlNd6TNmMMmyvZZOXyz3BgNVGagTVW+wkq
         iMMAdr/naQmpnI5gVaPKAf8NMtlAu7wjY5U3p2LGAryxDpQ96b1z0uIaPKD2EW+Otsct
         fNEDUuz8mvFuyPNZrBOw5NxpkEPYDGSLaS2N8H7Z1T8vpiy2+pG3PnDN+0OQ8wb46P4l
         JOH1C3nrw4QON+kevAjzHucCO+cxzeva2TM11neONLHSQYE3d6UhyMu4Eo8QrdV7wO8M
         DQYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823704; x=1797428504;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=j2Vo0E3E4mNG6o8/pl3LB/tSPwpi9H+6wBcYLoFs6DU=;
        b=HFa7lYdyNPtZWZGmIpl95+OqG2cLx7460zVONy3mC7Dyqx5XIOVYzg2ycvdlo2Cnrq
         3epgJVLdX4Kej/i26b3F+IFEpu5znKJvZDAwpG+NcCLmCQ8r7AyHELfPLHpDNDjeQ5eO
         mNzq6ORw6L/w1qZOHJ9vwsnQzf/QHRHtPoLva+HrE/MJUkysvYPkEgMwDzmk1/Hxci/J
         LKgz87kD7kkn57dX36twRv8FZgrR9qvt5GyQFQ121QThJYn9lX5pGNoLVTeWrT/nwej+
         5+HVxV+3VuUim/aDdObQigC0bFtwozTD6qPvxmc89uxjWjXUQcoFpVlLRJyF06lEn3ZT
         THpw==
X-Forwarded-Encrypted: i=1; AL+hErHd0PYS/gLMqCDdCpJG+UBzslOKs3tc5syVt2YNb9VxHfc5AuEINMaoUysEcYjGmKrha514XgLkXbSh7kQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+tDrhZVdxuQhDEUuqEA3xeu+HKOkd+shbJG6WjZ72WpLsRIdiD
	6YOn331NhfldT3LhrIP5nPjhQM6UleUUIcChd+R1RbIococZfOQU2w4TuAyBX0TGwQRgCfVegw4
	XIpFuOcycQoAlEkqldDAi+lvxr0NfNFc=
X-Gm-Gg: AZFdTZfpaU57jb42XYF0D3t7xYfLPjsuv0ZH5BV+jubLyWETvZoPRsTRpHfb/n3toty
	up0jqLDMW1hmS9OL0vyBoqQTwXCyXfTe5I+0FYoTUdZGAFZrD3JbR1P6uOwiUQLhQvq8AjguVeV
	8LxOpNBRgjOYvEihXE+0dphyxv4GvNK6oulb0b7ALa3/q/ZKKoU7p8RwKAh8nAHsdiut+VXdvjJ
	QSl7vk741n2mzp5b/O/bl9qnO78cK4zx77soLdSqPPATQdU1kFTPJSGH+1qwCHxjcHnYrsrbWGC
	nhPApe+ps/wQpO9GpqM/P0NKL7Khi7j/CIrLR9xjTYyvXZbtOT7eNg9RH2/SM7BlTKvnMb8soXT
	R76bThZQIAsx7JzngfSDlAmMatddmGSstYWZadPb+JY1zKpiH62qKS4FS+QU1W/Y7f87zYauww3
	bq9Fps3XLKWB+2RQ1r0OAsx6TH+CQRuXujn/7nGrW6f7vY7Q00
X-Received: by 2002:a05:690e:806:10b0:67d:b472:88b0 with SMTP id
 956f58d0204a3-6802db1a55emr775876d50.86.1796823704000; Wed, 09 Dec 2026
 05:41:44 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205-ideapad-refine-kblc-v1-1-21a42513cae2@rong.moe>
In-Reply-To: <20261205-ideapad-refine-kblc-v1-1-21a42513cae2@rong.moe>
From: Punnay Sharma <punnaysharma805@gmail.com>
Date: Wed, 9 Dec 2026 19:11:31 +0530
X-Gm-Features: Aa3M54odcIqCq57BAfiTN-HpD35a67AHjNf0T99uCG10mhnVESXecJxBtVhRX3Y
Message-ID: <CANw-i3kUR77rrQcE0M+OA9Zj6GwBnpT1u6HesFWkOZDwf3G4jA@mail.gmail.com>
Subject: Re: [PATCH] platform/x86: ideapad-laptop: Unify keyboard backlight handling
To: Rong Zhang <i@rong.moe>
Cc: Ike Panhc <ikepanhc@gmail.com>, Mark Pearson <mpearson-lenovo@squebb.ca>, 
	"Derek J. Clark" <derekjohn.clark@gmail.com>, Hans de Goede <hansg@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Artem <temmi556@mail.ru>, Arnav Kapoor <kapoorarnav43@gmail.com>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, 5 Dec 2026 at 01:11, Rong Zhang <i@rong.moe> wrote:
>
> a QUERY_TYPE failure no longer prints a warning on devices with a
> stubbed KBLC method, and the warning message itself now prints the
> correct type (with only the relevant bit field).

Hi Rong,

Tested on my LOQ 15IRX10 (BIOS R3CN44WW) on fea9dfe6c4d9, old and new
module on the same kernel. It has no KBLC backlight, so only QUERY_TYPE
runs: the warning now says type 0 instead of 1 as expected, and nothing
else in the probe output or sysfs changed.

Tested-by: Punnay Sharma <punnaysharma805@gmail.com>

> +#define KBD_BL_PARAM_VALUE GENMASK(31, 16)
> +#define KBD_BL_PARAM_TYPE GENMASK(15, 4)
> +#define KBD_BL_PARAM_OP GENMASK(3, 0)
> +
> +#define KBD_BL_RETURN_VALUE GENMASK(15, 1)
> +#define KBD_BL_RETURN_SUCCESS BIT(0)

From the ASL, these match my KBLC, and it sets BIT(0) before the
Switch, so SET returns it too.

> + /* KBLC does not define KBD_BL_STANDARD. */

Also from the ASL, my KBLC GET/SET do handle IDTL == 1 (SET does
KLEN = IDTH & 1), only QUERY_TYPE never returns it, so maybe
"QUERY_TYPE never reports KBD_BL_STANDARD"? Same for
ideapad_kbd_bl_kblc().

> + if (!(FIELD_GET(KBD_BL_RETURN_SUCCESS, res)))

Extra parentheses.

Thanks,
Punnay
