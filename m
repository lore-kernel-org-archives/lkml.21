Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797335150;
	b=vtEho+73OTt+OgU4mmCBo+vacJqDAJhAbAePt3gNu4cDT+E65wKN36xsVEX1PG7ah9p8
	 YLm6T25+8QmEMgC82kn5ygR1tVKmtJpMnAOhWDfuTVrIIBA6uBNUxdxf9ka0iE9nIhm6k
	 zV7yCHWGWIKIjwn+l542aWnEg3vHYMg93XVvLHGYD1MfYM7OvyZUwscmuKniWo+XF2dyr
	 Fy+tvV8sFFQUqs1WfZgw//hSJtCXl1QHSQGQr/SJi7OYEl5+H7iNqfBliXB7aA26ZDBX1
	 3TIYtU2HTK0wxicXuNfJApjg+K5IMm5mv8C56bBzGZCX00T9oCxAtkfpHr4VYXxrEtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=o2O/UCl95tEX3g0bYogeUucWv/Kc8LykkzCwVRGyYx8=;
	b=QUO6Ll2IN7tlOrSHurTnSjAay7X5NdMk8ZVKg18rO3Op9eUQU+AxeyShANwYYk9N2iSe
	 9FTVJUi7WmxGc9VbseuVgwI/+LnyHAZdb210RFhexSYKlJ5OEWhVZu4dfcJsJV1UvTd00
	 HR1rSOz/pGXZL7vwbvWJCb6bSjuCFDAY62vCnn5Y8oVvwJ12vIsmOwBM962wAyNMEJSie
	 axg9G15GklsJJ+VUdaSi+G/NIL2Q5r6YMMxsw3TGNowylkY2d/JUVPZCnwyC4V2T4mBpQ
	 CE0kBhbVz3SEvDzBsdx4aaxL2YoCrWXOUnESe+H/xoagHPX6fPmuBHnrbAftmVc5UjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i5yNM5YO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41DD9606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:45:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41DD9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i5yNM5YO
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94caa6bc4d1so93704085a.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:45:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797335149; cv=none;
        d=google.com; s=arc-20260327;
        b=RINTvkyrcCZrLlfd/E2JF20jzNyqXfzVWcdr1nbgvMZ4wQ6OEVav4ilTXEBu3sYEKv
         73duzUlllZitXcZbxgr7qE+S1BuiNerwZbpR9VghVc9sdPalw3ahsoIGD8UUB3EAyk4B
         GNKsGNBiXgZu7XYorGhUfXbzQZEijhOrRgXPqYa8E/la8w6cCWiGkSyshS3U3qDQn+5e
         CiftVtgtCYzquG7SGm9kJZv43OieGlFBo7aLkYFa+spwGxxK2kXDZrkWXxK+gi3yA6px
         I5SH+cZsXuLNumTVMNJJDA6NPnC9WH16Gr5csKJB3hDrJcaHVl4u11bBmVZdv2BMcqmn
         ByDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=o2O/UCl95tEX3g0bYogeUucWv/Kc8LykkzCwVRGyYx8=;
        fh=lu6CGIWWagYoTrGyvclL3tDVMx2ZoRJOeJJjxWezsIc=;
        b=eRq+etXMJS4qmkbQoRBWw7PJs8xS3QuniACeQNfgLC1bFMx/vIgcia7jkWDUumm67q
         /UMIAshcZ5pp/um1t2kMqHBsFTYG4djGKT2qjUAck/imGaXIBxx+QOeum3Y5Vyj0WgqF
         27LzyxNcbYciPiXK2IB1GgzXVbnPddK7Qn13l+Fp5gt1PeeVV/BwslcDSXfxIPdQAQ69
         CZPG+CUoPHzsVi11Rn2MQeMmvMVeKIeAq+ewXJs+Kx2pJXjDfusTztYIGKjecQD3+r0F
         Ilc82paaW4D2FnsqKJhHSsOJ+kHmOZlgYxQtZg0Uy2UWj9N51NFJQCFGzDQITDA6D+v2
         GzEA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797335149; x=1797939949; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o2O/UCl95tEX3g0bYogeUucWv/Kc8LykkzCwVRGyYx8=;
        b=i5yNM5YOTlMrH6+XWDGNhoUeERaKFs+bfIpAytCq7oEaeFuXudFPmmmmXO3MNKUK5m
         Tc/Hx4hXhx9URM0mfZo7yMkWyxabyJIDEzSnTPePlVKU/BR0d7wkZtN1dpUkIs/xqQPJ
         MdAL6miA0nYgOOPl9KUb6wtkko0X/t2S3LI/ULx/0BEsgXPXOyco9tPJLcA45DaXacXn
         /omV1qfUp/IV4UxvCz+02OF8+s88K25drlp287aQwZcm20cQOfwq1dx574d+LQfuvMYo
         nSqaBDTd+8VrXyhrD9/oCS+MnNj9qSI24S3StSkusM95eGldhhuViE7bxafZNyBUEr3n
         uMmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335149; x=1797939949;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=o2O/UCl95tEX3g0bYogeUucWv/Kc8LykkzCwVRGyYx8=;
        b=DHGkCKpn5g9PtGqMPhR3CcnZ/SdV2QHprcXT78cD2CY76DJhhFc5Mv95/qi2U2olgP
         pQP6BvOgLDlVBoAgm+pFZXsY6n9E8kwiy2YC9CImuzFSnLqy71hZ6gMeQsrMjETyiLie
         TUGMWgvOZLuIS6O2ttzeqFxv9UgPnc7bEBGRkc3osnWx8NCka7eM2Y1qQkAjVPcOZitC
         3JEqfIhf4ZvUuM8mrDIyhnKS90/RS9RWM8h4cWz/UWVEwaOfXhTEuET8/F+gXCc9JS8j
         ok+E/ej2KY/NTS9IyRs86HaX4c8mgyUERIobtLq79k9cVHnORSTLNkSgqOfKQo2eBCdF
         2Zow==
X-Forwarded-Encrypted: i=1; AL+hErFzq1SpPUJnY3ydEu/uh+SNqtuUYjSBtMhtHnlQBpfPadzVyVKwn09HmZoTZly+Ld+2Sk9DTi2hRAlK6S4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEylboMmONoqP0ZQOr281KGBwygpDFB+t83L10VBcM8mxw5TA0U
	3cebj3kL0bGfCewmYNRqvzznQAOgfSvbMJN5yXWmmPDGwzilZYxbk4CTnrhgg9ckPPOsPzoq8dA
	WWJyGPVXIqlcrbSySQll3ZDZVrqyIMjo=
X-Gm-Gg: AZFdTZcgCO5cWncktkg6Wgz2HqWxIxdscrJ9+S3/9BberN8lIY7Xa68SrYkzdOlTunE
	MTyVPRdaumd8RALdoUg9W78pWCImJy+8hn/mV++4GIdFkJA6R0MzT+2WvNZEt609juNGquJtQlF
	D83dGkyjuWFS+GQbjWtNw2aM1Io9UIudvtGLThNKDtM/6nesWWwW9ITf7W80PxxHbPwacQ4r2tT
	Jf5vlrmCeEj1b4BjHmPuA7uTOFJ5CfzoV9UVliDxZv47yZTWgoxUJjRoVKrW1OkM9EuVIB1Qu1i
	196fDO+f6GGTt8hAOILQqsumO4c8GgvNk/dAntocMwTmPdKTXj56Z0/lK1kPr9VjAuDRE0i5BJi
	VN7hcEx42JNjrB1xK4lq59JKEcu2VAa9YaakmLRm1p65mf5lSGacP6XdzWw==
X-Received: by 2002:a05:620a:2ad8:b0:94b:3ed7:1ffa with SMTP id
 af79cd13be357-94b3ed72709mr1299208685a.51.1797335147833; Tue, 15 Dec 2026
 03:45:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215022235-mutt-send-email-mst@kernel.org> <20261215102308.1054-1-zhaimingbing@cmss.chinamobile.com>
In-Reply-To: <20261215102308.1054-1-zhaimingbing@cmss.chinamobile.com>
From: Jia Jia <physicalmtea@gmail.com>
Date: Tue, 15 Dec 2026 19:45:11 +0800
X-Gm-Features: Aa3M54rmW63oZdunxn8_Iqqt8Ut_Yk1QYg8Y2juq0mHY9VXd4JKrVJyjyjEJHXA
Message-ID: <CAJwVaM+ttQm6uobMYucRbSxAXeT6qWRM8+OX3CWqQW42K3_PVQ@mail.gmail.com>
Subject: Re: [PATCH v3] virtio_console: treat the ports as unplugged after a
 failed restore
To: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Amit Shah <amit@kernel.org>, 
	Stjepan Poljak <stjepan.poljak@gmail.com>, Jiaming Fan <fan.jiaming@hotmail.com>, 
	Arnd Bergmann <arnd@arndb.de>, Rusty Russell <rusty@rustcorp.com.au>, virtualization@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Mingbing,

>
> Same bug as Jia Jia's April report and the variants in that thread:
> freeze frees the virtqueues, and a failed restore or an unbind with a
> port fd open leaves the ports with dangling pointers while the driver
> stays bound.  v1 was an independent find -- Jiaming Fan's pointer
> later in this thread was the first we saw of the April series.  I
> won't post a v4.
>
>

I just looked at your v3. It is indeed smaller, but it doesn't seem to
cover the HVC read path or failures before virtcons_restore() is called.
I saw Sashiko's reply, and its comments on those two cases make sense
to me.

If you have a simpler solution that covers these cases, I'm happy for
you to take over the fix and submit it under your name.
