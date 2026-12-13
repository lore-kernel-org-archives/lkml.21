Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797188299;
	b=VoWHYMzuAezuNeQ+Q4Gs83BvLBTWon+yBRANPnTmtdYzfpASSdt5iVh+wfhvC5Ft2O5n
	 XGsdaIYvEFJizMiypP7HFOdKuxkWQuqKQWoiN/vGVU527UZWsxLj/gbF5Z1Bi8jIga4Xz
	 xZIYmNnalj/O+BYfDhsvamU9q6UGPp9Cli/MXuTENdFoVAxDAu9s/OGr6RaQY09zAmHKz
	 XxocLdweuXB66rKcTkceqH8ZjdBxzKDDP4Hj7cl+IYsOuT3sZ1H5QgFk9Eb465XWMVnGe
	 DGpqmOcN2oy+1lRG1inDSo4u2gB8zisA8AKvkZ0XJCzjhqiZVrrkhXgCEEulGB5i55Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797188299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=a7d5lGm4OekhIOinHe4JNyy6sZXPdMRTfnXh9RsqGVY=;
	b=tGbdgOpd1yMr57/zK3h/aCDsLEJ7ajByLi86pMQOCjEyFKrvuWcHinnfevql4LAXAYiD
	 qH9VukrAkAjpOl7UPLAxsBJkjn/WO+pHSVJSteJI+98ptyCzUqGcS6u1cEUnS82Ut7RQ7
	 /Iiw2iMlMjrqdPZFx1ydHluAbK/dGamrAOO2vFgFOPQArCGqp01Xd/o7lHr99H1MJO4IW
	 80iSJr58faw00SGmP3RrMNX4cgYGamyucibkD6B365Pf9AscDM/CiiU1kj+ZkXtWXZJ42
	 P37luA43dgqw4fm7SAFzPM8GgkYJpxbZFjltV51QBlmOmyOo/qMY0rZL7NdxZkMW+ZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="UYofnmu/";
	arc=fail smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75EA4606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:58:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75EA4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UYofnmu/
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so2696349a12.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:58:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797188298; cv=none;
        d=google.com; s=arc-20260327;
        b=JBjU0pgIS2IiRe+VXpjNU8rxDZfHe3zAJQcHr8BJz5VK1opSHi/bHOjgUIzz5kdmXZ
         oLeRHFKqt6fI5DatZUkvXoFesW4B2VSs9x6AIFjd81ORLkwzLfIYUZDPmt6yJQlEOyBM
         TsCUT3EhWOs3feCm0qJfWo0M3g4AFFQtPbg3xAf+vefgUAq09ErrxFaggvjYMAYXSTxE
         SRyKtGUnCBgfbpk2omLvO7z6vXZe1WoaIlApaYhKKT6LCetMQE6gPLuZQQWgsfRhUDhi
         iJmXn1eZYiOY9/uL2RF0Pd+ZN9jrkyuA284TUK0rC0v4shhiza2ywnfsfKq+8IMigsCG
         +96g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=a7d5lGm4OekhIOinHe4JNyy6sZXPdMRTfnXh9RsqGVY=;
        fh=ifXVhzUvDEUTZ7sC84ojSeGS5TuCXalWeu74XxV9ZWg=;
        b=Q+RBcDm15Wd9GuEAZN9yBJ8CbPCNYbGfkuplEiv5YnTxYzEu8/BpbtdwbnYil+KUIX
         1wBvikhRl7JRB1xXYzji+9V5ux3Xs0hUhzAFIfhfx/s1/4Lw1CbR7S44ExO2ilJHfJ3S
         lxfQQp2wLOzxIDDMAEtNLofWeSbkWE3xDcUC644RXVR4zSUYTqzwJyl60ga+C2WMFszy
         Qo67nKsYveNqoHfkkLATl05HNcjHzxSBUBwfSZol0ZO9FSDvLvSWoMZ91CBizMu/deio
         OD3/+BnPZcsU/6lPW5aAsaug2f26ZWG2gsUaWMDtDI9RnOpJEGndsYy4p5mW5E0FT2s/
         fpYQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797188298; x=1797793098; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a7d5lGm4OekhIOinHe4JNyy6sZXPdMRTfnXh9RsqGVY=;
        b=UYofnmu/wZqoRdt0T6lJTDuARbNFyXBCb8fHqHK7f7wSITxxJAqoGq+8rT0IEu+ReL
         AIBKYUCpJEE9t3Yi02M22zrcu4jSSVwB5kWrwWS5WdNpdUz819O0ZjEPUsoh3EHFLFSd
         FRJDWs+By/FXVjgtphrxWnf95/AGqXV9pxRD77lcQKW8jYlj6ybSNOc4seU8YOFA2Zo9
         w6Vjl6dzK5BAEvg8ArV5brsipxvEPdbvyTj+Xo2N43xueNeo+yve1eB2KUhWvKBJEKSr
         bKEynWyHj3mHwoMjCMa/bBn48wtmEDAXFLxMCQE8PStggOt9lyG4Xk9gtajlPqiCYwX6
         +J9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797188298; x=1797793098;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=a7d5lGm4OekhIOinHe4JNyy6sZXPdMRTfnXh9RsqGVY=;
        b=UkGZQcVDTlD51Rmkrj5+A7GD242COoTRLkLpuD8jtoTnuZz2KCC4ofnTfzNjbTwKgp
         3G8wHYxHSOkWOjlcHbzv8tzYO9I9DLFdvtCb/Q1PlI9VmUsW+YAMvyoC3uV1+Vhskrsm
         JwqtrGau4qMVbkgYskWOjCjEWyJQlQ5lBEwN4HVIijyOHgGOYa4QX9Zgltu7h5V4emhk
         G+xl1GFDvFE1k7sLbkNfNOj8PMXAb1cuCyTzqY7gmP48xtuKgDRV9+D/ToRfySVgsOGH
         htDIOMKpUOiNateLp+f/AObebSnyED1la64RlGk4KnKRL21dQHEG+nVLJgO6wIUm4aCo
         IpTQ==
X-Forwarded-Encrypted: i=1; AL+hErH7Rb1v/ZKPnOolzof8s4Xj7dUKCVQIOIi2iLbxUVz3/OlF43f6mRMqfP85pLSduA886k8kDyzPAwrvFEI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPfchz2nuVqQZrIXQmvXbTMUYi3u3ALUSwBKxkaJeiFH13GaTl
	bQtEeUN+HCXHqCOJK1M4XptvOsHyfT2yh/cPc4s8jpFm7nIuVqBGZBd5sKnpzTyxbeqsGF50+id
	gu50eip1pvlBfrxIseVZaMkvFrh9jYrs=
X-Gm-Gg: AZFdTZcPIunWjc0Ay/oCGHpAd2visnXVMeZk4DBUdG68M4bFn4mIOUMlLdORar0V1g/
	zlLQyihLQKszXgng1CMZLLW1ep9gnyoYLOi95Ik5+cGk26LDQQGRAqOvxa/subRmctQXl9G4IjF
	DAZR4Qsmwkb2X3xZosF+Sd8ARCyiPKq5M9ftw+8KcQQgCXhiXofRob1wPlHbt+hupSeOX18Lve2
	F2wYcsVS3dvwx9tHpBqiqAaHW0c6MasJ7jtwZvTx4NNpxHgNs5S+5sPUkblydRNGOvrO8nWJ4I2
	d87eP5BXUl9MhHrLZI6jjm3eWXa0ANu60aPVFjyeMZNGcjShMXmwYiTAMNw7oZFS6UZGzWfYwOp
	jiMZBMLth+Ce99jx0VDcNB5vZ55iOkmYZuq6qOIs37hDROgyrQWB9yGzBLSO36OzWieI3kVsOWl
	aLaM/sP90faxn6RVJwaDma
X-Received: by 2002:a05:6402:1cc2:b0:6c3:7819:da0f with SMTP id
 4fb4d7f45d1cf-6c3c5ed24a0mr1807023a12.23.1797188297743; Sun, 13 Dec 2026
 10:58:17 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213161447.3225155-1-lee@kernel.org> <20261213161447.3225155-5-lee@kernel.org>
In-Reply-To: <20261213161447.3225155-5-lee@kernel.org>
From: Muhammad Bilal <meatuni001@gmail.com>
Date: Sun, 13 Dec 2026 23:58:06 +0500
X-Gm-Features: Aa3M54of3yJFI_GqSWjFzZdxdhZnSecVn9zWGM3miPe1aj2EjFjyPGBEVmp4DUA
Message-ID: <CADqcGBkFxApc2P82616un276zd4eAE4AF9u2+pG1fAKnzH4OFg@mail.gmail.com>
Subject: Re: [PATCH v2 04/10] platform/x86: hp-bioscfg: Avoid integer overflow
 in audit_log_entries_show()
To: Lee Jones <lee@kernel.org>
Cc: Jorge Lopez <jorge.lopez2@hp.com>, Hans de Goede <hansg@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	=?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> -       if (count * LOG_ENTRY_SIZE > PAGE_SIZE)
> +       if (count > PAGE_SIZE / LOG_ENTRY_SIZE)
>                 return -EIO;

LOG_MAX_ENTRIES is 254, and the WMI entry numbers are documented as 1..254.
On a 4 KiB system this check still admits counts of 255 and 256; at
256, i + 1 wraps when stored in audit_log_buffer[0].
Suggestion: also bound the firmware count by LOG_MAX_ENTRIES.
The division check protects the sysfs buffer; this would enforce the
supported entry range.

Muhammad
