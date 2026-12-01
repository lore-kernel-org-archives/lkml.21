Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117551;
	b=qJL7DkGKQ6kRd0VFfJoMCv7Mlu7imQ+c5XPwj+UxtHKDOEv5m+0Qy0bktvfSEF+RgFOI
	 FBwE1GrfSaDsq1u6O0mbQ2hcEkAFQfl80rxNudyA1rfYnrjzCnhCoFD/l/quT9togQMwv
	 NmpNFm0arshmQS2FiYotJYMIAi2NQ98elh3xl0KVwOrdVLhb4TYWJjGazU8xf8216x6I+
	 bWV3WGM9TB/egxSHkcCaDyPlnPWy2QzEU6ycxhjJKbOH9AvmChoA98XbOIePpgugIFoqI
	 2zJmhinSPS9K6TZ3er5gtjKaJs6sZjIqUHG59UitSzQ/3GBddLgerjvV8duO6bxchyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/O+lq593H0PXmK301BWVlv0TbSKoz31DBtbofbQ4oQs=;
	b=GesIP4YeMy7GwJIsyATCAwS2UfnDCHiRGrEI1Nqev5uWhl7rV3HlWDuiRGf1+PoWGJl/
	 rNdE16WpN1RtaiWdYUonjwV5NA0UekGeRTouMDbkdedq82gMbY+kEwHE7xeahteBQfs6F
	 w1JTSJXRoJ3t6zU5nZHt5W429z3Myq9Lop1U6Uk+VACDcKbZ6eGO+BSA5jnKNn7u831C6
	 +hZNApXP9sVWtT0zgjX1nPzSZYUxlCVhVFmvzK0RCYL+wSI/Uutx3iiWbbh1LkcxqGzap
	 H4fjIqKmPEIezGdRGSHsjBZDUjkKQlqE0xAv1blgxOQmR+l0ZOP2NWWZ7CSZVX1u2Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AtR1CRQq;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03CF6606A32A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:32:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03CF6606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AtR1CRQq
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so118403365e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:32:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796117549; x=1796722349; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/O+lq593H0PXmK301BWVlv0TbSKoz31DBtbofbQ4oQs=;
        b=AtR1CRQqzBpNZ8iwBnyarKkfUx0hEbaApayTJmqAS+s9tv6AQ08QNM704C8AUvopCD
         RbjBWZs12chPDxhMP9uzdBXCzinyFSvbiMqGx8DqP1LF3VY1yCuCRt2K3eclHf7s2w7P
         A1H4P2ZrmQtCjNv6DCczRVj/GxctTddOE2qFqUX2RZMe97zPn057+t85gxOinUqoIeED
         U8AIHAwznLq6TpjmdHabT7MxxgNjD4+yq43Mz0LO1M5I8mf+DrqeC6W2R92NkwxNd8YE
         VyavtEhSPiTkHL4NXrpa+D0nQpftNzgy4n9re8sM7MbBbKbk/LruLZQt5wEsbTIo4Etd
         IPjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117549; x=1796722349;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/O+lq593H0PXmK301BWVlv0TbSKoz31DBtbofbQ4oQs=;
        b=F4IJ1hO/nXTfnZC+xXyfoknkSYz2eNdgqczzJVXbb0MLeqSOqwwP7jD8PKELZzilrp
         xOzBhlKY/CWOTdP1zHaWyasNWzQAPZSku7dlR2c4TzpRkTfzC/dzgnXsOUg3qJ2b2rN0
         Ao076z6TkVCNJXgNQhGEnOP64WJ2rMStfkNthVMsopOzezLV+cSjB1vx34UVtzcIgLvR
         bC3VgBRqUCaE75BNnf09PQz6RcD7bIEIOtGhH18K+nb8lZ0tl5Z6/c+absGAe+BadbLM
         acb+W1gGLa4Xk2wr6ruJ/qLNuORPhdDZDjCvlTQQMTqSigBFJOOLutWlsl53YpQkyEKN
         eTEg==
X-Forwarded-Encrypted: i=1; AL+hErEaG6qUW9ZxpkDCqPo88qdtY5TOUUftYeJu8qz/dlFUulan5TpBjEQwZ8CWOnJTtcOvrRxwZjPeRESDaK0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9qQ2JVGb/Q3+0LIfY6Md9QsoMyunU10ur/sicAylEm2rKDTACL
	Fp3PSBx8A0+P8bPUe3zpgIZsOw3qMgK0j+JgYLMPYN4HvmSMb+Q6Pjur
X-Gm-Gg: AZFdTZc5Hre5JSQHfk7j+PFV/9nSabY8wMALRjNiuX4xO0HmKZTQ3HF7PImFILchfrM
	csW5EnFprz3O2JDHMq2DmNsN7P59n2zeS2YGYzbEP6vaYkqSwKFivIXEs3D4eOHvbHfAzpi7t+q
	gDwACvYYojc60Y58jT9/D2IevoB8yrZIqy7KjPz2Mt7odq2Rwv66Ff2CRDDY8T+R/8Z1fsGdo4i
	Dzv0eCSpbbaDLw2V9wcIwdeIuN8NXLYDBBbY0RGGGR5pKp7hKlZ0x/bLD7XzNyI4hpcBfKQerCn
	JZb1F1ZsMPyg6CrFiAadHxVBBopW5thkcKhejzb9wXRvw03/J3v0PNBN+8pn7vHWuNxPlQqLKEK
	Qk6jSLVF0MP4nzKYXqzZcbKXdjqmZ693hRdrMESHiZhP0oT4bo7zXcumZmazDRczUGjAY07V7AS
	qMRynfWn5gqtqiDjsFtdL5AWNm+LTvYHba6KWFwRcLgATjTHP5/haP4g8wwewjF4pzU/O1OdifW
	SKChvXysczePvIVS5/FIn0pDH0e6BlZqsBAyIN+Nv+sYq2/SWjtw8a7u+HJAEiCo6zO4Os1p9gD
	+GOsSpqaMWFX50aaffGhK2ZGURFwjaLr7u0aniSlECurA8Q8A0RHWok=
X-Received: by 2002:a05:600d:1c:b0:4a4:fc8c:cfd9 with SMTP id 5b1f17b1804b1-4bb9de0d5ffmr446398255e9.25.1796117549333;
        Tue, 01 Dec 2026 01:32:29 -0800 (PST)
Received: from ingenieria31.oficinasStQ.local ([79.116.4.158])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1574579045e9.14.2026.12.01.01.32.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:32:28 -0800 (PST)
From: =?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>
To: Kory Maincent <kory.maincent@bootlin.com>
Cc: Jyri Sarha <jyri.sarha@iki.fi>,
	Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] drm/tilcdc: Fix the driver data used in suspend and resume
Date: Tue,  1 Dec 2026 10:32:27 +0100
Message-Id: <20261201093227.242432-1-maximpedraza@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <5f25071e-8c8d-4b05-8359-fd63757a3c1e@bootlin.com>
References: <20261201091036.230021-1-maximpedraza@gmail.com> <5f25071e-8c8d-4b05-8359-fd63757a3c1e@bootlin.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Kory,

On Tue, Dec 01, 2026 at 10:29:04AM +0100, Kory Maincent wrote:
> This has already been fixed.
> https://lore.kernel.org/lkml/20261103-v7-4-topic-am335lpm-tilcdc-v1-1-b7f91f9c9a05@baylibre.com/

Thanks, I missed it as I only checked drm-misc-next. Please disregard
mine.

Màxim
