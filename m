Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798318309;
	b=EnWAhf1QXafdJjWnIgRDzgMDr0IqR65Oqv76ZDecEML/S8AJbFkf4eMRItT5mx2V3olf
	 5Is/MzcujY5TNUDkzUy9Ltfp3CQhKs/rh/zhz6qp0SU59Yha2rLsy3LEheexlSooQ6zmR
	 NzDkQXw7Tl2p1pEFwpKVLYdOMt/Il8s7plivGTb+dtLTfrcsFqcvQzYOngnN6mRceJypA
	 8nv6qjFGW4gycY30LiCGva0xePWWPredCuvtgNJrfzsLMB8MM75D60juxT6KvCMvI8KUO
	 5Tw0xjYYrp6aYredELs4wR303CRs+JO7m540taDdU3aj60rr89dYtUn2szBy4Dr0lkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798318309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Content-Type:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=BPZaIJ7VNQaF+axmilPQnZ3YKsO0sdb5uaMzHqb7hSw=;
	b=L2qYDsWoGH1NUZ3HrL6Fm/i1MU1ouF1YiFj4odYZIWnJ63FWTJcctqfN8p6z+n4bilMB
	 V7tSLX6lM2CpXsV18D5hx1397hHcNGKcDMW92aXaQnzZppt7e3EEtzttd8j2+zRF9yWRS
	 OmjJTs2At8/KU2xlwl3BMujT44p1LZmZrTW77SA6xniwb1kn6yPM14h7+CW17q0i8ici8
	 35LCKmwx1mLo8q3FgUGl63y8CrAXqA5D04iZ0WGwbCKlSQYd7FBS3nk2rSbx5KUKii7jS
	 EdyFHzqy7dAwPiSlVagl2jGZ3SPP5Lv7ZLFGA+oi2fPH92c82vpdUwwkVlUuBod0oOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=dYnxDOed;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31303606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 20:51:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31303606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=dYnxDOed
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so4790515a12.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 12:51:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798318307; x=1798923107; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BPZaIJ7VNQaF+axmilPQnZ3YKsO0sdb5uaMzHqb7hSw=;
        b=dYnxDOedN4gy7C7H++ij3zFqd1HH/PVvd397HCNP55zNGfVKX2qTtqqHCCcxtVQi15
         jO4FNYfXPG7TwOimIP3riwm/h35ia4kZUwxl8OCOlu8+3nUIACQ0t5ouuUyiihXjuniM
         Kaqp8dAMB3f3CI3EXR65aWIC9WJhE5qNwgb620INwEsFxQyU9z7nFBVz13WHJpE46FWj
         aoq1QyESWkeMjcc1K5BlblDxLIsEEVtXt3V6kXF7WxuUSuMaclkhKgMUaJUKkjYzatnm
         WFrdBLGz7NAN73zm+EWJLLjhCms9dnZc21RiN8N6GBpgCItovCFq/lmLH7aaZ958T9KA
         R9Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798318307; x=1798923107;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BPZaIJ7VNQaF+axmilPQnZ3YKsO0sdb5uaMzHqb7hSw=;
        b=H5NteLWMzZIQs5eZ96yxAO1jU9QD+Wh5qNGMCZWhWri6SJKo+aEqPhNy0ztYVq4P3U
         hsAaZuFJ7AHfVNCJv1VyHc75D9NXysM5zWK+KbeR2VSMuB6genDoUG6gcSjHBwmpirpv
         rsN50fQCKw/B/0Cj+jy74QvwiYsGrpiHLXdAjOMt6jIWEC9zvC6qUXYlP0OcLs4uix7o
         7qY5PRZFvyvN4oNU7Ed4fFUC+uANc8RfFVqjqFgzfT44nwOZBLDYEx8sbSwSmsjNz8OQ
         TIBgD59dXGIKd5Fdkth58CgMC8O6vIKZX44BJ+3q52dXbozOkyE4wbL92LgxeMWLPVOR
         alHQ==
X-Forwarded-Encrypted: i=1; AL+hErGxOtKTm1wBDI7UeQkUmOuEGEu/LHS1oNNifKeqQ1BGNW9fARjEJJs+0SIwpNjsV2HN2NU5HfhHASqsQmE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+a+OIIsby2Vtk007soNe0ktq6C2/killtVjS2v3PhynUU44d+
	xo9KdIaKrkgviI+yAVlhFuB4z+h4tPneimZ41sjaFZzrBhaoTiYuf85rHFS/4vt9kg==
X-Gm-Gg: AZFdTZeD1yL00vJt35GsWCspvJF/eDggt96eC1Hq11lP0O8yu6aW++in0dXl4db3iZg
	3hfqiad0usnz9AymQq83CPJ2iRFoCkrcLN0vkxeq863GpZmL3tY1BeHvcA0avJz3+qoQTA9vlCt
	k5Sm5SNWJ33QhXqpIpDfSiG9IYJ3RwXIBPLpZ5C4pjTEzeFUkRc+JvMsyZoZJojOHiQL9sTTswc
	GJtXg4ztn6gJJj6bnqzV4R239soE/xpO1nAI7D0bA47NkeRP9tiYIkLM9Yy1FEk/2CTts5grflj
	n0ZN0+SKTbmRZmHZi/8EglZHhZscOWGTPTwVGJmpJcBhoZKy7igd6zADpJ2j8xFocLPLWeNXGTg
	Qqenzjff1gpDHvo8ZY1+p3OBG8w009sFypwZ1KSclTAHKsPGKUgNSg/DxW0GlnnaigMNSniA5u4
	L3UtnjKyJGUjj31kjSPc1W1ZALDodMRnfkg4iYpKPh8Kcufrew1pGdN2kAMZK4b5FUVnGz2pDU4
	X0bW0yTB03Nr/CYtb5r5eHtfxJd9WiuN77BFG9jdY7FRGirL6kIkFT6XcX27CqecbbKHytc6Iov
	8mV/BoppFsI/+gtOjJo2gEoJtAm+WABwyR5f3NlwJ3fi0/BhtWWfm+zcqIfTFbvsh+dIlIjKjIg
	vAE282SwwhV7WLoj+O+QLtMyJJTMZiE3VpJINIoP0SkuZrG7iG6csVGquIhmTWm4mDZslsIMyjd
	nerux2gOK4D2HD7ULaGgWkNBiSt76XNOFyCotzbcai+7qCxkG4D7nQFVAhUJgN2fV3Rutb4mHo4
	En69fO06902vb1dYNl/2o5doStZtUpBgBCQSZyfOWVUWdcZLL2xvOWIWhRyyIGY3ZU7cEQyXy+z
	KvtQb9gIvPNm0Wk2L4KNUx6tX/04dK/vJ1P1O2JYiXIByJ5TksL1jyry/DqeAoVB0OxZgRwBCmw
	=
X-Received: by 2002:a05:6402:241a:b0:6c7:2194:ce60 with SMTP id 4fb4d7f45d1cf-6d30055a900mr7888932a12.45.1798318307538;
        Sat, 26 Dec 2026 12:51:47 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d1c41a565bsm4936076a12.21.2026.12.26.12.51.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:51:46 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org, ath12k@lists.infradead.org, linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next v2 0/2] wifi: ath11k, ath12k: request firmware-2.bin directly
In-Reply-To: <20261114222058.184034-1-julius@bairaktaris.de>
References: <20261114222058.184034-1-julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:51:45 +0100
Message-ID: <20261224-13-1211600-julius@bairaktaris.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

On Sat, 14 Nov 2026 23:20:56 +0100, Julius Bairaktaris wrote:
> ath11k and ath12k request the optional firmware-2.bin with [...]

I withdraw this series. Too many of my patches are pending, and I do not
plan to send this one again.

Julius
