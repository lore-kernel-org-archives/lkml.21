Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796385434;
	b=P7dy+8HLDWg5KSFu+t79/w73BjyXcKZLuoGRsG/uRbz5ZC+X3NRmjWCma1TpbOZfL69i
	 z4jQobMeeXNovTdpasr9rRT1a5UppQvKIE4jBrLW5SgvugdgQyo6lKYuBD2ctQMaMpqmU
	 s7wrw2sDQ3X0tGZHHQR+OiTBcQDI+a3Oy+pq7SKqChmtc2gdXv+sXNyNKUKE2iiGfgQvL
	 XtRpEDqMiYtYBF8ckjx/ayMk9CQ7OUGOLUQZ8ZyQEwvxytnqxnzh1+L7RgVbjFjyNYmdT
	 mk2PwTHEw8bu2Yocy9+D2TSJukEt2JFom7dC0KIPB6QExBMxFLv3XITyxBHM2LMh/jw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=bdqDyzhRxsF7XM1/FtyBeLMrNhNhluGPN4lIFUa38+M=;
	b=ywTZ1N/q8OaLD2CQ2pyf91ISGyNVXgTwZjAMrqqVnJXhwi+8N+A71bolMAetcIGDa8MV
	 k1VXUD4JX1lProdkoK1TNaiCDTB7Y8SjVh2oTfe/tYpU21C9KHuQ4Co5cq0IhTAR1G2+w
	 flnEDiLFwo2E4LJ8TJH+UVmJ1iFMiILNBthB2WBnox+WuDqxYGCC87puiOwMRHWQnkrI7
	 epKO7Bg6UjSpBOeV9D9Vd40aFXORd88awRXTj6bWdOjA2p8wHVgtYPZaRsuz65cQtF3mx
	 oVO6AdHpsko/8UhliWNZgO0WjkPK2mYLCTeIAAnWh2Oy0DPFK0924MVLDQ558DJTefQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gmP9eb+5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A61D606A32F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:57:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A61D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gmP9eb+5
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so1099082a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:57:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796385432; cv=none;
        d=google.com; s=arc-20260327;
        b=jX1cbKYFds96XSpz8/YHLxEbY4XSleg/eJWPXAxyggm4qWedehuEbJn/rt5kszgPlz
         hSO75EOgVzH+dZ+zsvLpEGNv+IgFTj+Uw+jT0GdDcNF5AWdFFv0QezwSFzBlL0nKw1KK
         CSuPLnLTb/4op5zHXY2O/4AOBZVqKVdc53rcyk1U7vji6XCrHan4PVzv02k03KCRWWQY
         g9CgkxL+tIGAxbFfE9v6V4DMiLbccwau/Ou3SMFmg7bAz27D+SP1WlYOLMbV6FVQWP18
         x8jAqXptWORiLwdZ2MOok440AGqCSOacLmHPHi8clmGEEHvGcSlwJjKHITLt1gHBDY+v
         YRVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bdqDyzhRxsF7XM1/FtyBeLMrNhNhluGPN4lIFUa38+M=;
        fh=BTiZX97nmqocltaE0gdwJmv5ZiVHumhjv3GOnPAGvyM=;
        b=qcHrYVxDRTDZzxmajOZX3gcFB+BmybEZEQnFX7RNjUhMsGF6mOU7R75UInJ+QDmWQO
         djdOUOZiCn0UTytQB5ubI6qxLN3BLseekQC5c7w51iFpZLjvpambkNDQ1fxX6CWTe7tA
         dOTpoImI2jXQ0QISgX7bL44hIr5PMmk6QrQiZj70GzME/GEWDN/cR0USRFA/QJU3JGlY
         AjoV1FqWW+6y2W49NYKsn9/Au/yueIYCJjBRUvhGlXUNTODTEf0CtfWN5okGZyhF2Mn9
         g/Eyz5Si5vuA2WGnwHI1rXQDnx+m2KQDElJ1/mipRhQssC/MM7dmKddbCPs94/wrUhhk
         AHVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796385432; x=1796990232; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bdqDyzhRxsF7XM1/FtyBeLMrNhNhluGPN4lIFUa38+M=;
        b=gmP9eb+5SFON/YGE0wadJlf7qowpYLAjX5dWRLt8ZNaUMmwy9BbAy0JSXx+3omXmFf
         S9Yx4iXMY94qCktaNVSfyl+wSdSaqq7dtbFQKem/Y3lDkey1xXxPIiJ4/hQvPWfzeQcp
         oYePHTe9p3/2FlCFvsfLArIIEb+qWI0BMPOdhzdHDfClpKoPk0uROwUFhHUbdnvDsF6k
         0QBHuZwYH2fnPm9oEsGPYww7x97RCQBCdutybHWwhJlvhy5viYygAiP7Ujw3ZqPd5kP0
         cjQkrBh1EFQjmmA7ydcCscHiHfBqOe+IDvcLDAcYZQDj/n+6lKbh1AmwsWabjpBcyBBA
         algQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796385432; x=1796990232;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bdqDyzhRxsF7XM1/FtyBeLMrNhNhluGPN4lIFUa38+M=;
        b=PfzVxGWLOOHj/xXSzfsOHAIo/3MTdZCD+qSGL3z4aYA5z7OECkaRc9y6VlZjeS2q/+
         BiT2k4u7nNuDtyGYjXBTV//4XN+fywq/ngBg/tX2h8hSO3g/ZTFNMpg6WqhDAaEwrkO1
         9VxQdN127r0lN4GmR/XHRIOamRo5zsT5auulNd+WVa1VatVGnE0ocxk0poFBfJ+OC5XH
         KLWF7MEzhBQfOCBovPsmHT6zSLhCDXfL0qsebVBjps9OXXL/A73RuMY1muZ1XVL4Dc+Q
         O+KroRlJU1JYw0iPh+nO1RKiAtATDaPJsRRHlBObib1FlGBRq5OryIvglifzzzEW0LgI
         TfyA==
X-Gm-Message-State: APuU4Z9p7hENlF2skQSu1GU3CyyUgGOzah+uGqSWW2jP6V0qViRY2kue
	0v/ryYJ+U95n+fJuXFA/HZ0Wd/09wnovgIqC50naxFgOTkcNGGTSEve6SRiL4WzsdLPWyV5BDBl
	/vI1g4iJz2eh271g3suimxuyljer4QtA=
X-Gm-Gg: AZFdTZcZvgHAn1jtIKdoXBAQoKJ5k8DXlwFz2bmx/XhBNfsTJ3qjVRx/k4QGvMo5Ngb
	PMUaLEQ+xrGehJaDuO0wtPcrur0ctD3EKQXs27wUZEWZsnMPlu9eWHnezJnIAJ4VVm7Exa3gAkb
	QsqkSJU7/lMU5jmp+KbHqjw3xXBYtiuQOCGSpQykB1UvMRK9elAYOfpJFa4WJLnKHy8cWVUh/hC
	trBeraU7u/ZNr5KF2up9/sofKFqaNWG8fbBMqdSGvPSUz1MExTun6+tjRv4rdqcuFfpLgoZRJWF
	0CrMGqQkR5uo5jPpbXOYRmKpxEo9DLVPhC7DJs7/vEkl3wlHT21B17K3li8MsWjoqgtjlFKCxsx
	5d+S1NXzPMHWlb3B2JA5H7dQshzhynw0bNvOouHjeX3Qc9RnHbrzj16ptQUXdyi5dsAreVuwXXc
	ZPPRmjpPpJyiBpF1dJolZUfnDATJLFDtTvL+qcmlFuM/cs+CIaGTZordX+vaugz5QxTGponN8=
X-Received: by 2002:a05:6402:1cc9:b0:6ac:bd53:d29a with SMTP id
 4fb4d7f45d1cf-6bcc0bf908fmr1100042a12.3.1796385431845; Fri, 04 Dec 2026
 03:57:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204111754.1452982-1-mic@digikod.net>
In-Reply-To: <20261204111754.1452982-1-mic@digikod.net>
From: =?UTF-8?B?7J207ISx7ZiE?= <ihopenre@gmail.com>
Date: Fri, 4 Dec 2026 18:56:55 +0700
X-Gm-Features: Aa3M54rPl8di6y8JiVGBvPcOm_grqkn5drO9jlS931XdJJYs9gO8oMVw5nKC4fw
Message-ID: <CANTrAmytMSk7ONs=dLQGgMCbsbJHk91OQQ4E99eKGt0y3fXx1Q@mail.gmail.com>
Subject: Re: [PATCH v3] landlock: Do not hold exec_update_lock across the
 TSYNC wait
To: linux-security-module@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Micka=C3=ABl,

I applied v3 on top of mainline 20eef29b7c84 and ran my original
reproducer again (x86_64, KASAN, 2 CPUs under QEMU/KVM). The uid 1000
process calls landlock_restrict_self(TSYNC) while a sibling is stuck on
the parent side of vfork(), and root reads its /proc files during the
wait.

Unpatched, /proc/<pid>/stat, io and syscall block in
down_read_killable() until the vfork child exits. With v3 all of them
return right away while TSYNC is still waiting, landlock_restrict_self()
returns 0 once the vfork child exits, and there are no KASAN or WARN
splats:

[poc] while TSYNC waits:
[poc] read /proc/149/stat: returned (exit 0)
[poc] read /proc/149/io: returned (exit 0)
[poc] read /proc/149/syscall: returned (exit 0)
[poc] read /proc/149/status: returned (exit 0)
[poc] read /proc/149/cmdline: returned (exit 0)
[poc] landlock_restrict_self returned 0 (ok)

The new landlock_tsync KUnit suite passes too (3/3: marker_free,
marker_held, cred_sync_irqsave), along with the other Landlock KUnit
suites.

Tested-by: Lee Seong Hyeon <ihopenre@gmail.com>

Thanks,
Lee Seong Hyeon
