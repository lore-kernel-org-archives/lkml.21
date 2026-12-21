Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797844497;
	b=0d4UzB9Cpk/ya+QJbjBiipipMonDL1hikZN4NVp4tuUj86hHcACL6P8g9+mwFkFpnRRW
	 bEssn//FEjWMrzJHh+vpVXZSWHiB9defvxPrhRc04TQUbexw9Ys9GNs8dg+JWKTvNnwE2
	 mdiwjrhlgAZXhuV39kttPylrxFF3UJ7DRqSqqS1FwREnmCnKbaX/atP61ZmWC4yQVAoNt
	 Hsmwu09yK7ixwa9DQGeeLFWaV05gHVu7/Hv8hAMOZLJ9pz9YoO6o09uLtn5m4yTs1vWqO
	 kIMdJL0F0k98SejyixTK0gnNJNYBaQryGQWE+r6ixgKCgBR0OBSuBXVGHy1SYhCH1zg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=8NoYAwhnzq4xL7srH3UR6S+hgINz7zSzAvYWiYnG6E0=;
	b=0ZeAvwzjpdww5CYpC2sBNqv/1qTeyzbdQBY2L8cwqQFfjnpIhmYMghY4K4msSM+/3Duc
	 bZPg/HR1rKEnKlrTlb/XIToINUwaHvlzxQOA0BhVFrd0e7hY8JkL2/Pm8R4Y8oWRlA6HI
	 Sc70bxOytb9BYHoaPUYUL7GdGGS/jEX7af9WJRmemaJFsCOyU73VMVsE7sJn9dzS3+tIR
	 xVT8mQywo+/Y8vLxY7YtqrOYh35/RILGLtpi88xRpe1jWbEdxOD1vguTRn0jiezWAbqGP
	 apMYa8eB/HtXW/PTLFT5TVcZcmcpRumFsSXacAFHfXaxufnNChzhgmt9raMChnXDrag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HhlY1PHw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 142CB606A337
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:14:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 142CB606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HhlY1PHw
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94caa6bc4d1so568770585a.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:14:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797844496; cv=none;
        d=google.com; s=arc-20260327;
        b=ibXM9BZdiMcK0tsU5ermJZBJOZ608OBagE0oDJ7X/u6TKoN+BCto6HSrhw8u/f1dkX
         wKjuAAXS/cHdDSofn6z9Irvpz5Und4YZYu6fDoQgemVPK/Hq5fbf295hDsHR3zdYFJKw
         MJcugH+t1TEKZr+MsaBT/ZuTs4WOkA7w+IejzT8O1zJJTp6k7NrCkZV2/iQ2JTwxCMCP
         lO+pI/VX3zPNjevvHTpdt3QJSKkNpKjXqNVShAgIgHv9A5SHEjyeM8dnU2h5bWSW4a/C
         KgeModOc3+EabNAtkUAuCES0QYnEYVb2kUxwEv2JRLPY66N8D+m6odhOZYr2JDPhyZlu
         zfig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=8NoYAwhnzq4xL7srH3UR6S+hgINz7zSzAvYWiYnG6E0=;
        fh=59dqFalK0Dvr1MBGdIH/dkXtbZ56JHfV+sNp8b5CHuc=;
        b=Wk6kuHxzHriMwkEZEcnOrYMvPn0mrJG5LeYl/c6sB3pNdMIbS6HOJWFrHet/EzzL2M
         UXRnXBvtkNHIMnAOvC2F/BuA0FvDBTo6c8CbGiosTvMI68p47BDNIBxObnPhm03Bra08
         UKkb3NzdGUbEYd0FXPlZEa+l3TrsBFAqSpOwyCnNwXMDUXH+JIi6793r5XIw5oJaW1n0
         3vgakdFjg8tKsmcaPN/TzGiD21MhoQFbrYcUvLKJ6f+95gYwxPuGDB7m3tLh0I6XeBFW
         AJamURdWAGHC6+sG5g46ynjYD4wWxFS/EM4a9JO5dbUS4GVGOtEkvmBcdts9Rgr/jpfV
         249Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844496; x=1798449296; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8NoYAwhnzq4xL7srH3UR6S+hgINz7zSzAvYWiYnG6E0=;
        b=HhlY1PHwhM3S8vdIqjvw+YKf7233sVqK2/v51Af7bc0EVvDPA0KuNxTkNvU+wdFKcP
         KjRGJvDtPZhrqwoWlQ2QmIJxepxOadtIsTb9fz8G4cnE5FrJEmAfNzlrQKPQLRPR6pc+
         U3xfwG2fEb4Rdsx/W666GspQzR6QPeXoTVslL2T9jJTCeVTVgAdjxfNYqXicEMkTLpcJ
         BHtzJZLY5VZGk+t9oG9dwf544d+huifcD5qEEeqAu9/S8lY+JXxY0Ig8BtcQUCkFUyGP
         AVYf66dkwyEGJ1tUotExDs6PYBC6V0Wox//tYX4kbFEfNO7xHffStZrxKhIx9y/ISe7v
         Qd1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844496; x=1798449296;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8NoYAwhnzq4xL7srH3UR6S+hgINz7zSzAvYWiYnG6E0=;
        b=BWPnUXMeLnFQmOCT53GOQwguLxeNNTI3NrsjsPe1oXxDQQh9DIHhCPz44L4T2vHuri
         DN7J58RWLpzSpnMMO6o4tnirddi3j8nl2Z59wKH0AtuBlxhnjVbd7joxoQLqC4mwulwt
         UaQcFOu53o5mPyVPIJ4Dyt8dcujQRcsquDFUc5pgdXjbqCkpe6iFNBIcXELvAaW8JerO
         8voiukNrzrBFot+hGkigk2xEjTCujEeqUfa3Eg/yDYBytppzdpZlplraZUEdtl7em8EO
         6NSqcYV0kmwvBt3cXOrm1aYcp1THITzRwCeYABnwk2WoGswcQ6CKi1G0YZu40v8YTcpn
         +wEg==
X-Forwarded-Encrypted: i=1; AL+hErEjJ8q4tbMuQBz9Dkh/0Qnof2sJGCwe9AiJqHroNfuYG45b8O8YnvEn8pbTIbFFPHzqjfuMe3Rsi7jrtOU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHm/c+jyiCGarDP4kNLXR649t/4rWdd2EyVUm4nOsodo6KtDZTB
	S4bugS0FDjNQbPUjqt8IyeKO44Zo+uJBraxyfLU+Kz36lzXjNKzKLUGgaslqHY8SabFxnB8QfaF
	aMDgSNmOxQyW1S5OJqZR6Sy2dGUVFn18=
X-Gm-Gg: AZFdTZckuh764+ueL7paMPfUSl1l3qFsir7wAAHWTseDGavs0JTQi3rd4cxp3tWGe6U
	ldGZUaC8kda9Cci3feS7SzW1fK/AZiq959JjRRYc8ragBRKPTCEQ14i7l2juY9T51Cml6hF0y8g
	k4UvGxWc9DSwZzxO1W47CD/QjFpiNKihwbIzECzyrrk9ztXLo7OB3xiNNwgG8xnbQQwASOgj9Ln
	l79Nemy+3LZF/kjCEq5sBL6eurButMEhk07F1x4pTJFolA91xa+ncF45wzXeMDTMWIobvxOus2W
	JdofkaZ9w9hlnZ8TWi7SgJJZ8lEauXrt3hb7ftXMhr1inZj3/+AumXFUtI4oM5pcE/JWqADN2BQ
	AlgbQlyYXfJ2KDzzL7wLIeG3W6o5ISiXKEZpKYHv7oKo4V+6mycMw4xyOp129Bmms3iKiRLcICZ
	+7P86GC1k2O16/9w==
X-Received: by 2002:a05:620a:294c:b0:949:733e:dde5 with SMTP id
 af79cd13be357-9520c012b1fmr1078019085a.66.1797844496020; Mon, 21 Dec 2026
 01:14:56 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-kernel-fix-atomisp-u-digit-fitting-v1-1-1d015f77614e@gmail.com>
 <2026121713-congenial-lustily-ee3f@gregkh>
In-Reply-To: <2026121713-congenial-lustily-ee3f@gregkh>
From: "Jessica H." <thedirtypanda001@gmail.com>
Date: Mon, 21 Dec 2026 10:14:44 +0100
X-Gm-Features: Aa3M54pfOjaHGz5SpK6e1rxDsB555W0k_24Gg-ABhqedLQXRR1mYA6y5qcw38M4
Message-ID: <CACm3iL2WLwagvr8upgBZbe0FphyQB-y6306ANiD8zg8tN2HNkw@mail.gmail.com>
Subject: Re: [PATCH] staging: media: atomisp: rename uDIGIT_FITTING() to u_digit_fitting()
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Hans de Goede <hansg@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, Andy Shevchenko <andy@kernel.org>, 
	linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Thu, 17 Dec 2026 at 15:30, Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> Why is "u_" still needed?

Good point! I'll rename it to digit_fitting() in v2. Thanks!
