Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797654642;
	b=Lhuj72nVfh06OhztNULrHQXYkEBi0VZYWRdRn9vJ7y/z+T1DolWb1nLj1Zc/clA0ZgCV
	 0TpD2W1Zu6vUh0BPdkNy/a4lnU/wABFskSyq2yTUzVSHRdhBQwkNTM2b7WJbc26KUKIeD
	 DjPeJnmbMpTvX9X43VfchzLrltZ2W+hviM3PNmjhuymj5jBxO1K5IzVjDmc3gZnkmjzD7
	 VG82nwFeUpziCIzlHq67gfZOcc9gpllD6eDppEHIXUKVlIo5z6J5zOn/uVkLWsxZWnV6t
	 RU8xWhpXTfGMmBitZ6PuB8hKwFOSNaAuYNBPxHkBNHpfcEn6kj0+sdlAPwlIYkS8VAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ikYqLiLRxpTGzaYD+s05oE/qBvipZR/hHvYbiKrth8M=;
	b=5tz0oEhlj21vJjbMiCAxuVQoCbVeY+t8fMbBVnnXjGAhUH4Hy3xQewNjyxkJj2KAErPz
	 fTsRDhEGcaiiV5CRzm7CVDnKBR8fEfIYLqsPTdeTBOOfH3Zz+VuMOHFkcMyeTmH4/KSYB
	 1ZYhqoLzRVKiGTSBw4XESulSMzVM/ROg5GXPH7HFXpU7TC1nipXla5K6e0UOroB27uOvN
	 bogKJkl1MKvjn4UBXZLcZdbz5FaVBa/FtSuIZMBriXNna9WqnKEHAikdwexebQeme9tVK
	 R/zZMedM+vHl8OFC3tS1YmSp6iquiXCJKtLnPnLAgALY4SUmKVcfeWZk7KOzQ4aBwMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GHGJ4opW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9E41606A331
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:30:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9E41606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GHGJ4opW
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3bd7eed7e58so7713321fa.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:30:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797654640; cv=none;
        d=google.com; s=arc-20260327;
        b=SC1+cr1QvAImuGVYorBZDzDH9o/O9DmpGLdOP3n+fwYZdz8ngflpiQulL3HV49sBd3
         /AzGL/nVVQwJFRRoWrXw7GEBuZ6zW6tx86JB3quoEAgJI3GKAUBJrxnfiO56KeOWVUko
         hP+RNQBgu/UKWCVdD07poj4nDlDFtU7DWxRaUKj4AYRkt5EY6cy/TkUo3PdVZwwJFIR7
         t/aVxW8tTePSAwbm6Y/VJ2mZgUjydpJsBsaU0MMlwYETqLZIi2miqGJk3zlmJjTn+4ZW
         p/++2R/tDroneGMbfME8flz/LD5L+My4la6tniJaJbo2SKdVmOxQAh1Pb9S9YggITlE4
         BA+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ikYqLiLRxpTGzaYD+s05oE/qBvipZR/hHvYbiKrth8M=;
        fh=t1vw2prHOkcSCYeayuET3zjq6IZRB0ia8cKk2q1OLoo=;
        b=KUrOaHNmVbpIhE1u1LzPYX3NvRRx4yXj79tNUU+cjDhdGtbJ/gknVEW01hhLlWOma+
         qeOWSPKLuLO1aoSYXfha8MypVoRPue7ogy185FKn2alPqJvjPPWpESKtv8ukBt8iJ+cW
         n5S2+XCVWIHxdj/b0vqkPmWI+CqngPujzihRVjuabQ1LwXUhTXQcXOdoeU5BLW7y17MY
         aRmYqV1XjVoPFqcaEnuRbpEY9534MVOX2XkI9KuGXlj/cXlrbNuWklwMIfCHzUvZ3+X+
         Pdv6qq0XpSnaQ3rmzDejO4ek647UyCJdghIpthK8tKRBi4NaexDZg9yIapEZKkTjkSXb
         UQcQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797654640; x=1798259440; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ikYqLiLRxpTGzaYD+s05oE/qBvipZR/hHvYbiKrth8M=;
        b=GHGJ4opWGZpwb94fQ/A2Y4AGMFJCLGX4zhZ9OAMnVkUin/qLZBet2L/5CZgrwfi2Cx
         ls/vyR9THQ36h4ue1UNWuOsjKXXzt2kDdm/hMqkjcWHDiYnzBlAHww5iCtf6U1YuRAx0
         fzNZ7REgcpvxE4hnDpqlcvuBml0Hv7TlZdXz/BIhysVTOJh8xGm78/cdN5R6s6cZeSRd
         RdtDGgLuLkHnclDPn9QXRoYf7KkgHQIf+BTHR1q9HWUTALEjc4c5PorkA3teI/WUlA3H
         0wjFbRcE6h6/gh22e4dTr2ZJKgFELYawp3XIKz/xqps5wYq0/Py/r0su4scz6UScUJDx
         Irlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797654640; x=1798259440;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ikYqLiLRxpTGzaYD+s05oE/qBvipZR/hHvYbiKrth8M=;
        b=HJfDDeQCXgeWJTP/fE9W9FD0cQrlTUa3joyiPufhnbOQNSk4OfH+MV0ZLJn3+TD/zo
         +CjxJQ4v9l0vvVyql12g10BtFtK1733hqytIGjxjWVSUgvTta1zJ4clyVXZEdqZdbNxN
         CGLy5JjmBxoV2bka7ZNr5IoVqqfna7gR3GtCacFT6Yfskowua5hYyJJhMz5bM1lhMITK
         cAR6QhPTkU5zCRGA5C8HmYcW2tEGk7x+4xsCN/HYVmFxtc0D7YR1i3HzSXJC91iQuQdV
         e7WuF4ZoCGWEcT8NTvPOHDF6Fuz/tgSdUhA0X6PxFmLeE8u9ACKI/VSjA79NWfVpqF7h
         NRrA==
X-Forwarded-Encrypted: i=1; AL+hErHL3cKZ/UuAbdcWHRCGHAPnlKY90EYyKPcb8HrjtFuNlfkDHyZ1rZwNnf3VUOyo30J56OBuf++MKQdDKgo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIsM+R6DuP0hQtCFbLfwiiYh5HOewWZ9vE6d0dLAEXGqpB60M9
	NTsP8fgD/ZFssuIOby9ANjTKeA5XlA35KTpbIK6eSNoZBmYaSZyx0sWqionVqCVdAUSFmhFIwm9
	xOpL6XDk7GcXnC4+FM0wYO7QbworXOzE=
X-Gm-Gg: AZFdTZf4Igeu1IMMojEC+Qgk/cBtU0+3+RJkszTCTbO7HKsUZSaalU6jlWIHLwhLGCC
	XOxmP5f5vuH4tX3DTNXFw2ZxutW3ZrPqTOhrgUkEmJ+O89lZ7PNoG0J6pFvCslU4sdQnoHjMogo
	rtkJoZd1ovVlSC4y4iPxUt/50ojdk4HzxJ7TB/3icVNkopQYcps/2NMFLkdyAd7pS/eAsqAXuqI
	f7Zvn8kJ2neGDsG6Tct+Vh51Ut4iEr7wwiLJCXR6RkupNBOKQGdwPgWhg/5AYPQkp9LGZ6EFhMJ
	/wgkT3MrOThpvKx/wuTGjIINgEFgYPuiVzdTJTGgTfO+5E3+X410aYJsHO/wJDpgjPzdOsIBcYN
	3b+L2AqWFLEVRNpNzSAtzianNOLarVNwH2f88QqrLvXPhxJYI3hxDqWIZPbfZZxsvBKl85dSPX/
	IaG2U/eYF5zf0IEzOsN0k=
X-Received: by 2002:a05:651c:3136:b0:3b0:2257:511e with SMTP id
 38308e7fff4ca-3be735cc149mr891191fa.14.1797654639927; Fri, 18 Dec 2026
 20:30:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261029205751.3513474-1-holofermes@gmail.com>
 <20261029205751.3513474-2-holofermes@gmail.com> <20261030-dynamic-oarfish-of-dignity-feaef6@quoll>
 <CAB3Lz5a67uvP3+1fXd8iUeJWzH8wUoPdauu8zVW4t4KXMbTN8A@mail.gmail.com> <xlv1wlqgsx3g.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
In-Reply-To: <xlv1wlqgsx3g.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
From: Fabio Piparo <holofermes@gmail.com>
Date: Fri, 18 Dec 2026 23:30:12 -0500
X-Gm-Features: Aa3M54rkqVijroQgNs6QYTQQf2rD2XbVp2rzF4-nER6MYuwbz9r0ALxg3681L3g
Message-ID: <CAB3Lz5Y3h-xTo6wBQYoDb8xEU2dCjyhKf3Wwcf5bwWZWzktORQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] dt-bindings: display: solomon,ssd132x: Add col-offset
 and dclk properties for the SSD1322
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Amit Barzilai <amit.barzilai22@gmail.com>, Mario Limonciello <mario.limonciello@amd.com>, 
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Javier,

Sorry for the late reply.

On Fri, Nov 13, 2026 at 8:02 AM Javier Martinez Canillas
<javierm@redhat.com> wrote:
> Fabio, I suggest to just drop this patch and as a first step just
> set a default_dclk_{div,freq} in the SSD1322 struct deviceinfo.
>
> That way, your driver changes won't be blocked by the DT binding
> schema changes. Later, once your driver changes land, we can figure
> out what to do to make all this configurable from DT.

Sounds good. I'll drop this patch in v2 and keep the clock defaults
in deviceinfo for now. Once the driver changes land, I'll start a
separate thread on adding the refresh rate control.

Thanks,
Fabio/
