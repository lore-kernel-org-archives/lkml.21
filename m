Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796818287;
	b=CAYp7Tg4Rq7ow+aZLaovBKXiOv3fP701ApiB67Z6ZeYkGkNxJ4fwm+pom1L/LS9ish5j
	 0WAx+TSuHlsw2IM4g/bzkCOWli0WjMbbzXw46V4PzhRzKZNLTKrEfGJFLGTVGmN8fCC89
	 6fRVQUDD+tvI57lJs9Yh6lHUldJ2URY02UdQsy0ivTyHWX9D+tiNav96v5SwV+kaCqeEd
	 bnl3/VJsBFLBaCAoOre3rReQBhuqpfdsdajNskowNmi3ZQuamVB1fErayE9OTrlZsIlhx
	 zkiI9kR2RLzLGOPko5eCkRFwwrhkch+HnTiXNkoyvrImeCd2RhXDEc4zDLnPwDKiIfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=etiK5BdlaqplEZAZ1oqM+xrbt0lbiP0ZMzRmaK7A6cQ=;
	b=4yIDDH74w6aqJMISgYGlf6C6BAkn0mL1I/B5HXetEkTY+Pei2rAEHJGN+9jJUA6Pi0nD
	 nD0Y+TOj3+/hiKeHx/mc2dnpbPf+wP0KHMieDhj/TBxgpsnzf7XQCLjTf5sGEQnhiZDCI
	 XUf/eWF9JzdnBWPav3QXVDclUPmVEhBsbAGnK804tlR7iFUkrvy6SD6AnUU5YVFSzQy12
	 gmYFJOfzZehRsE0n6Pt7RA2CHNF45U6v0yR9lEdjFEznqkfgyHsFUtpINIJy08Qtf/6J7
	 TTOd16MxzwdBHXBWZ92yNWmvpvg8nZuntI1RtrJGlWr/2oD5NGXfi9LMX4OwPKZNHpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e3RW6EKx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA5B3606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA5B3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e3RW6EKx
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-53664b4860bso7876681cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:11:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796818286; cv=none;
        d=google.com; s=arc-20260327;
        b=X1F2aahrtNc+dNAP6kJZzmiA6IF3flhj3SS2TYEIbZN4Wwm/SozuLDHTdBYRrASoU3
         aNrkvaVkPYkB+fww9BC5LPECx4V9zZKKVUj0mYzuQoVYvUq3H2Yr55kRYnW8ITw9F6/c
         /qLD4UyggpHAulIa11kLDHaA/z8NHzAoRP8dVoHjUEONNIj1qprtARrDv0JCFEspTWD7
         d2OptwZrN9JlllSvmt+J/BkP5fGS6V0ws48pTimESoHDds/QLvP55w63y241rrYRvQ0m
         JDO53A7IN2DKDIPw6Yf2Idv8JKC4PVCLNGCdTgY9AXLdqrG4oUP/jGHMOt+ynRaZ4teF
         w7Tg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=etiK5BdlaqplEZAZ1oqM+xrbt0lbiP0ZMzRmaK7A6cQ=;
        fh=90Rt4gL63B0eoN9L8V7Smj+ud7em/OQNb5kP1xgEsOU=;
        b=dF3ua1hzZPOm93yPxveqUhBAKxfIt4eSByjIkbv8fw467xTNiIWXW7AGzf1FREl6nO
         QAD32oNWPRMxFU9Z5HrCK+wBl4WUQT2r1+qUq7nxabb/eoh8uDz9RUAIVqK9CeSt0+Bh
         D/nXtNdjnGBDN6icGTvs/efFyMVPr3NQiLbXTkP+g7UpiIvhwmmrmUODv2KZ+Z1I3WR6
         aT/SQOuWADHK7+r1JJTNWwvSd9fkuhE2SLOxlaG8WOd0NjDyEaF2gGfO5KCUIBsqC/2Y
         vm6EKbbO33CHzxXU23PYSOpZUChYrhW338ZAW2Q0jkJtF1b1SX/lqRdEXIKeW8cFBTfF
         eGjA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796818286; x=1797423086; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=etiK5BdlaqplEZAZ1oqM+xrbt0lbiP0ZMzRmaK7A6cQ=;
        b=e3RW6EKxe9tH32NQjqdmIVW+Q19hfMOcN8ojpNwzcxT5dd5w6AhlRoUsO37ZlDSccS
         eHTWM7LN9Dz58uhmjoSS5NGkjIUqDBfqD5ym9GSYFk+8ZgsbSF5AUKpbTKy0KAJZAxOc
         YCJ4EhS94VYsBx1fYUZqDOgMbLbFvVyxCrsQAdQvWF+lYjQ+9hQaHSR/KQ9bK2nF2wnE
         u8OxOEnHPZMq+mti8ZDJ6rhn60xg0t4SdlxnBqUHKgNwu7sbAepEpSScUjqTnNPrgLSk
         3BIR8iQekgfep0SusNf31hI18MHB3y6PwwUmqCsb/klK3B2/rKQs3RG5XqXp/wQbJjH4
         N/Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818286; x=1797423086;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=etiK5BdlaqplEZAZ1oqM+xrbt0lbiP0ZMzRmaK7A6cQ=;
        b=EH/ZuuljXmJtHMyYel0opeyuRaTK+cs7IMcybH4bP0eFkfzdJ+i9IR3nX3YIKlC98B
         Cb48tp/gNEoLNLv/J+7BeaR+1nLwEnI0/UnxU/kIvvMGxBO5gW0XIiRB2fWnPV73QCeN
         tXp93NZfxKgQ9FDZcrDIo1AUfhq2o/Yh+P9lrDqueBIr+lk7FA38E+ED8e85OBJvDCv9
         x2dqQLtFMNcRc2X8869Y2d+gnkMg0cFdeJwHLB3kH585EuYmWsgRowLn3SNmiF/Iaj9h
         +Pz4j1GOLipQMtfMNHHEInZgCoq8bvsWRdmgW3/DLc0xRc3k0Zhbvp2Lj413n02M8E9w
         Cn4g==
X-Forwarded-Encrypted: i=1; AL+hErH0MUMyN+xZ8gf1+R1Bpdzu6vs93VA6fapBEst8Vu3qvgtEKgVrJGBGwKclibyQXcrD5T4Bmd3xiiGOXAw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFL3gvaZv+RK553Z9Yk5JOEn+vdildhi7ZWNR2SVSijgDufrUnP
	xQV/21LjqIIBzO/9CC+yaTp9YpHyyTizaouyzHlsQYAcYWZf3fvDZeZc/+Is+kqV9Q+AAQZ+zZ9
	I7yvm2kAZxyHme7/wGVl5pbK+X5i3oU4=
X-Gm-Gg: AZFdTZdM3SMvja7F1RnB4SDv8xG8b8kkLkqnXsAlAxrUW6CQEWTaKEDZhM6kxGmdlpr
	50mHr4k5uBmHki8fzheOqiPC150v4HWe2hZrdj2ojYcHsaVFYoHoSNaLbrQRObPjoSx8O7Il4Pp
	1TA8amqjvkKTG5vLVninPVlOq4W9/rJbNssLc9wEKmgSjm7srioJvLorSQtYe1VZN4JA8iJoyXA
	PCAiHkKco3iLSD/kGzXpioVp2G/1a+5yUW2AMBIEXjZzS4Bm2cKC3vX+jAyfLtPqgMcBKEngTuW
	Iv7ByjOaW3tkg5Oq/bRSEwwwWypjYyxrIVVesf9rh5SjOeLxmFfXcAuDST689Jc3YcQznqWYqAY
	g17z6y4dTmoxKuK5Z4bEXy2a3HiNh73d4k/5L3NmcBOnqNe6dMHa4qCJz6tzboZbIrEg+VF/dMq
	tzMCvhvZS3gsJExk8Lmh8Vp+cMm/GJ0he3g0SEiBEwGrHG20m6p1L/sqlJiV+8Mf7Z6BcNldk72
	TriIPepnGMyIXrdO8Hx/Uj3dPsxuh9UFJt4
X-Received: by 2002:a05:622a:1ccd:b0:536:6378:c806 with SMTP id
 d75a77b69052e-55e7da3b860mr25553701cf.26.1796818285530; Wed, 09 Dec 2026
 04:11:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208160626.17200-1-ms1qaz@gmail.com> <20261208160626.17200-2-ms1qaz@gmail.com>
 <sashiko-outbox-257026@kernel.org> <6ab68394-1e32-43ed-9121-627525ba0584@suse.com>
 <CAJVRaEX+4MJqAnQfQo3ketdUtaPvSSMXWo5MaEnWMHAPOjD2dQ@mail.gmail.com> <a784585a-c166-4c52-b934-d39315d94ab1@suse.com>
In-Reply-To: <a784585a-c166-4c52-b934-d39315d94ab1@suse.com>
From: Mateusz Sikora <ms1qaz@gmail.com>
Date: Wed, 9 Dec 2026 13:11:14 +0100
X-Gm-Features: Aa3M54q24afvesFf8XbYziARBJw-szUunfVOjrf4wYygqvIvXo4cu1oXJbFHi_w
Message-ID: <CAJVRaEWBEmfiOjz-W=ZAxqNBrs5ijy=+uG31f0kqdHF4XazBNg@mail.gmail.com>
Subject: Re: [PATCH v3 1/5] USB: core: add helpers to kill and poison several
 urbs at once
To: Oliver Neukum <oneukum@suse.com>
Cc: sashiko-reviews@lists.linux.dev, linux-usb@vger.kernel.org, 
	Alan Stern <stern@rowland.harvard.edu>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Johan Hovold <johan@kernel.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 09, 2026 at 12:39:29PM +0100, Oliver Neukum wrote:
> Well, we have a helper for an aggregate operation. That should
> not rely on interna. Now, you could write a helper for that wait as well.
> In fact, probably you should. If we centralize an operation, it should
> be as good as we can make it.

OK. In v4 a first patch will move the wait into a helper in urb.c and
use it in usb_kill_urb() and usb_poison_urb(), and usb_kill_urbs() and
usb_poison_urbs() will then block all urbs, unlink them in reverse
order and only wait. I'd keep the wait helper static, as drivers have
usb_kill_urb() for that; tell me if you'd rather have it exported.

Mateusz
