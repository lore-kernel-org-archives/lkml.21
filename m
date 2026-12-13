Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797173192;
	b=jqcYne7YD4YvXWwWU22cBDXTqvHz0pGgyzJ2mdEt5kcjzkO6htwSDNTUJUB5ygpcWyra
	 WkmvJtfGCujHH2zs5Gs83p/nttKvkrnYz9PQBel2E+OWjS0Sn7SAc1C99nzWrvKBks95z
	 BiAQ+IrVy4hL+3Wc2LOQjGvZzXGu1a7dqm4LB0I4UVmnPQUp375+j4Ws7BBwled0pzP7r
	 47XLsHXY085pQZczo3RnzNH7irA/shkDNuBGPCiVtTODENfQPwc4Kn3REK5jyzce1Aer4
	 1fgBWTdyPgwTTXIkERlLrVglVsbU4RO2zZuCB+l0e6q1L8s53x0apGs0FJVCRXL4VMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797173192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=U4birkmte7vv7QxrzBjPpeUYg4BZTFG6ZegS3WIAbbo=;
	b=mZbfP0P6NeNZNTiJidWOROYmpdY2u8qphe18RFnnCXAgkoOVllgdQEGUn8bNTvUZNbHB
	 QkTxOI3Z0hKTJw8I/IANC7VKQSVWZiC+0IyoZl91cdPtrN+k255bmC173fwcdsM+lyWRt
	 Lq063TIIZ0wwXuF6VfnjxgwhYpg89X6eZcXOEeTij2ASbPeQ1oTi/1ztAgN3IhKv1TzKX
	 +gfICRrQBuprb2N4npuy27Cxhfxel8WEYV2vQIu5R6bgHrgMIkOWW/zS7yIwQUBUdxYb4
	 i170aYlOXAPmMIyN8fvCthFdjkkxsnCpJeqruVlrltY7CFpaU1QHUsw7KFyT6ZjZdPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EpKeAwjp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E2F5606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 14:46:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E2F5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EpKeAwjp
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4d26094beso18455157b3.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:46:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797173191; cv=none;
        d=google.com; s=arc-20260327;
        b=PUzlpIVrDgH/T/16bdrgtnwj4QHc+yzXW3DCucwy78naw/9xdy1agZIveBbL4k35Eg
         w3vLSovHPEMWi3Mo43I1gDPFcSyeYKFlpF0gKEVsvFIHKq01UF2tl3uDn+cDJq7qeaHU
         OzrHQRosUlz2tJZIgBbSdbD+89oWHbwQJtVknnIK/ZAxgjy1O0RcLhfOSGXPmOP1b9Bb
         7Mw4u7GoN+dghhkVXRGZ3bOx03fcrMDcxfwuSzk3E11hEx+Brf7wSFKLCXdHrhlLzhdA
         RsIfcxjXx1lWnakPvvMkihR5kX/aU6GP1qzgPfnYEiz2kRjxuaXd9ZhEEDAqMRSV8P8+
         qmww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=U4birkmte7vv7QxrzBjPpeUYg4BZTFG6ZegS3WIAbbo=;
        fh=x39DIjgiiezlGWUtjqFwF8RaeFpzFK5BxBkbJyOjn9Y=;
        b=eVIahnJb+5VeFKQdiTUfIPo+mAHDSOehgOU/CIm5eQ+Xo9enB6N8QlCgcMjOODlqi4
         n1kPYDqgumwYqvNmGlOMcBVJSj5zgAOzRMdG0YsRes9nioOmWSCuWY00lQleMZ+MTwnL
         r5Cwj2ufItEbvTLQQgQOq8nnG++pH6bdeDYBwxSkdosQdCl6MMbxkEFhuenuK7Lad055
         UyBB+h+SCI9dQg3QuQZq7Ny2S6Nq2497jjFuo3i956T9hW3y4c31zBj4qk3WzateFkm+
         E/PjPhFk9tsFaBgRdoBp+2KptT3ndI+vEXFHczOFE/K9w49/sW5O7lyDIVv36tmwS++A
         1HSg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797173191; x=1797777991; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U4birkmte7vv7QxrzBjPpeUYg4BZTFG6ZegS3WIAbbo=;
        b=EpKeAwjpONR4fA5e3El/INhUU9vH5Ai3Bv3yK2pgiV2DcYkcM0FWuDt2P8hD0KPp+p
         +I+/V82hpOMTLC7ahmdwDWyErrUmcymcRsRMOh+2x8noALII4qC5bvUlLaoVfM0ClqOK
         7LWPbGWOeN63Gj1h6G7zftHAEi4+KDtrMDLZ4RvG44Ol+l6DAZcS2o5vN/LqPvUYDvnJ
         b5LGDILJgyTb1MmorL2PiTJgFJLsVuUzAHWsC1nCu+oajsmdEieI3/eGa+P6nGDVNRQl
         H8ilWR4FdixpzCwSlMLQ6Qnzf9I7QCJYNuxMZmJAI7tHHznjh2hD+kPbsEPMuDBeTYXG
         QdAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797173191; x=1797777991;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=U4birkmte7vv7QxrzBjPpeUYg4BZTFG6ZegS3WIAbbo=;
        b=iKCF3u/tf5iJG2Jt6ZW1RcQdLHTetV5tZoHTilk0f9Nnv0Gl+uNMJ1CNz6zECiVtKc
         TOOAtY8oB1fYkBi1zKunrIVIPbaRJt04dmfBoxGlbLjSQt/3Em4d05236p2pI7pgy8mv
         7ye8dSogenLbfS/R/DwDTgu2NnK+YTBRyIWUksi2/XzbvnQ9Ef4727nkU7yDlT3fQ5FU
         eLeF7+d3eyYYv1HvmhAaVw/vmxr/Lsn0J/7vIs6W1yL0S9MWYxllnIhXLriUp1amoOCs
         uP7nyrMyXfqIPaDtHrqHFwFjACDjzN/kwyQ3Vw/gJbUTsvLL88YQiA5+ayLsOIGQiwxK
         s5Mw==
X-Forwarded-Encrypted: i=1; AL+hErEX+IyB7fA1u4EcO+HW0hHih9PVzYeV1+v+U3TDYg8bjBJ3Amc9f2kWqJqAq2b2DLhbQjIoyiWT0URFOOk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOA7bnSUxqdJTW3vlQMDSeR7pF+PqJS/DQb9rkjSFJpT5NckH7
	VaS+wQ2nkhg8O+oqsIxNPHhWdQgqw+0yTLWDHrsTYkKG5ZhAtr/ND34d2rnv7ynZ8jj6P9ojC93
	VmJdK1HIqSCq15G0aIHmIlJKDau8x9bc=
X-Gm-Gg: AZFdTZdv55FxqdKY8EfMaiVhnFefjz/55qQkb4vzgfjczx5EWfZXOham3tBw9KeQtrF
	XzXm8ri/6D5T522EEsTu+hrUufuso0LvkGn9yD2RI98ZGh4hxNBmW//qQsgpSnHdgRXOMQ/y1Dj
	rc6qght4tLLg+XzV5jiYEKNCgLdN12dfgx9fw/RwqL5oBqoy2qMQf94A6+iO9+oL2GiaryfNtgH
	Gl5WQdrF8PAfobDRQF2pUi8Kh+ID/0mTc/0lbnm2qrJwKFr3ECwwNRYh3uMbZzAUpBihc/0uERg
	+v/0ADUZiOPOb9L6rMoAmqJxEpjsKmEJzJfSePOnXrc+fjGtmBLk8ED2r6i0DPVOl87tma1wWpj
	waL242giNsd38KTxNyOInje1DtmJUbqqNm/IykBqb
X-Received: by 2002:a05:690e:b81:b0:67c:1dca:808 with SMTP id
 956f58d0204a3-680644c8836mr1633830d50.40.1797173191184; Sun, 13 Dec 2026
 06:46:31 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202100555.3122236-1-gye976@gmail.com>
In-Reply-To: <20261202100555.3122236-1-gye976@gmail.com>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sun, 13 Dec 2026 23:46:20 +0900
X-Gm-Features: Aa3M54rD5eZdthg_2fQ0fAiEL2Ibh9h68roJ3hZwOQD5zpfAWkmAm2wThrhMoj8
Message-ID: <CAKbEznvVxLQ5Hh5RDaDPhnhc7ax=v_i-16wr8yoUbWK-kp71=g@mail.gmail.com>
Subject: Re: [PATCH] accel/rocket: Parallelize independent jobs across cores
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Tvrtko Ursulin <tursulin@ursulin.net>, Philipp Stanner <phasta@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Please ignore this patch series. It causes a performance regression
when multiple clients run concurrently.
Sorry for the noise.

-- 
Thanks,
Gyeyoung
