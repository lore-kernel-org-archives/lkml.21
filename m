Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797331604;
	b=ztOX7ovyiyKjBajJf3MN+09CLIzJntTWTQe58JbaEKm6J6QmPJcpf6Vamyz7HKfTCE5a
	 pIcit3kft+wDt2XaT0wAJXrURzUGEAWcAQ//qcZ0VwyGZcuUxKIE84wxPEwVWPmWyhGA4
	 je64UDxp6tfm3+VK7GiJy4+4yvYWUghMn1rDLp1nv+5H3Cech1sDknECsnPUolq6uI2/3
	 JeI8qKkZCaAVC6jWGxeR8qZmituoBZ0OJtKz0pZ1tZ5OZVPMDhoJwHbhJhtuDGQ/uygB1
	 cSfNbyTHci3LYN9KcptzIxHQ0xpSTiu34JriqIFcc3B1Gy9x6kW/m0Gc9Wf/M0FBmQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IEMJ8OO1+zfiDFNHeq46iIvIblp9spBWESSAfrUqR9w=;
	b=MvjJG7vFUjv0d+pdIQSrxBBY2Z+5BnhtcORC6mJfWlhnEu6VSCHFRCbj6669JrK+W6EH
	 2QQprMC9aZ0OIT7AmnhEYuWXo34OEjrtN8vU+hxUlxD+pVqNX+wQRJGUJHFjL3M8ZcJCI
	 O/IcmB7y1jrKmxzTKTom3F6AWTpKH6nIsn885kTeymA8IReedv3qruQn/qOXDh/2zkKdG
	 BGLvtyIY5tJyL3avpzKFd4MqCn3YfW69SH4SVD6Q7NL0564Q9CBjgjstJMDtiNHjBFcFz
	 0UQk5RqzsPp5WNQS/MwtavA1ACuUzmeV92p6oBaAm7mtJyxWw0LQa1QSBVmpLbbXjnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OWDkGA+O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 555AE606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:46:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 555AE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OWDkGA+O
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b5c0d8a835so5941037b3.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:46:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797331603; cv=none;
        d=google.com; s=arc-20260327;
        b=haUx9pGaAbwm2pEV1S9Jx46PLgzOVXGaDz9F6JmyaAkmW5SAS/JN6nUTzIvsxPKLNT
         1315lqTtwvnJAGZl1dCAYOVRx0itGhrlMM7eHNTJXjzF8k5OhQKPsIzBy42lwuBu7GRb
         4OJDclsDjzSGYiKpu98W4ANbR+mqWAoLJaAUSyaJlVJD9Art9bg8ojWSMU/CohFjHCPe
         8kzclxFy+r4fpgS9hXcGDCIxa/E9uxwWRyonWWBmHISkjHwNd4d84pPSwzx6Q7jxGiWo
         40jc62vW2AWwgKH/ui0qurZBsMpFz49zLi9KfiVkmeLC5Mb8wqMv23vimck9hTWtvayN
         EiPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IEMJ8OO1+zfiDFNHeq46iIvIblp9spBWESSAfrUqR9w=;
        fh=STbd87H2LBbprHrs7xCl3y4vYGTXnnPlUnP3lxlPlqE=;
        b=hGN5BmEYipnKpRG3UyJPOrTw8Ut52l+QBTKooiOXi2QI65yPgujWnJGFCF7godEAAj
         UtMQh1nC71IOZNQUG3Rvo83f1U4gRd0j0zgmi22C/P5+0qkUMmf0uzk/e+dVGX+5Zk37
         HubopfNrinwCZiu13Oo+v67/TDR066vlVBzYZyz0/7JDuB1/gn6oT69JX0sAL4lH5FNT
         1nZmk+JSyWcBoLSOBXUvKd0v+nbB5UNg3DZjAzCS0LQaodQ3mr+8xBinRG99vDkOk1iA
         H61Ki0LAjKS1ZtFx0rFOgPZ/8rERv2LXIGC0w15Cs9RDqV4maSC2c7m5X1xjvdQ9brds
         4yIQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331603; x=1797936403; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IEMJ8OO1+zfiDFNHeq46iIvIblp9spBWESSAfrUqR9w=;
        b=OWDkGA+ODIp53gp8Fl+stkDx+LSG32wk5LIAx6rHPLZexAN8L/qJ1zWUlDA+H6z81b
         ACT7bbCUDmqCGlXHdIIhkpzi88XBbeSn/rkcA7SKTFrRVRGyjuSnTKd6gmVhUXzXhqM2
         KDPYBTd9ElT46viwa4Alsjownt+xBhTuqu+8/HkqAcTM8VsPMiOE9L7hZtRZienfI7Um
         Yozgvv+tDgeV9907HMkHgOaQrNIOTIBkz10JvlgketBNAHW1F5Uj1e8oE1oYLUbRw2MU
         XX3aPv073MsBhLWJInYbmjhNEyoISj0a8uanb6l8fYRQ2vFzLxDjIByKWVcNyz28qHH/
         uzoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331603; x=1797936403;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IEMJ8OO1+zfiDFNHeq46iIvIblp9spBWESSAfrUqR9w=;
        b=ZUBV/AqWswvx8uAvvW1aH1tz56y7KO2UU9uzMr1CwHVgSXTpQXLZQFdlZghkuUrzsd
         rsj+QRAzJTn/rh9mUC3WxDOB6FJK09p/GDEOtUsM0iS7AiEfp7ckpGKsKD9pzu/qSBgj
         5ms34qZN/C32nKbRV530yyB2dJcIffDJqKkCsdWSM9eRrNnZwpTsawe5K3L8GCyuipjF
         EuqlxPTwFEljGHi9IQuBtVweZu8I9Ud0FgsxwC2x6WKiKVZeDamBBik3kpNa+FIRUK2r
         hR5nkN1jr30MhV0n6+PvqijndfCFblaTY7lZmvwpVxIIFRz031RGPCMVKZQ11vr5I+BO
         dY7A==
X-Forwarded-Encrypted: i=1; AL+hErH+mlRJ0tDcjZuIRaD72MZH6WLD02QeYfmTybOZgsflPhTDmVuBqZfR5a1YZY5I1ACAryletoq1CFDWvvU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEX0CYp4Dk4gqHf/3QDGAAArprY0ow4lOKzpz15sZL7rEqWEYQV
	Uk2OJTDnMgdgQaNqVrMCMJm6hIiIzTrJe8k4D2rIWkizCrz0KhR6CLYYTcvJ70ZB9VXFupZnx55
	wl9Lu7lAJElW6a6PBVLI0/B6WN4yxGpNci2RA
X-Gm-Gg: AZFdTZdZYS4BfwHtxUBtOLLHHtHx7yGvyc6nFGzPCye51ls5hHsVlOZqBWFtd901Wx7
	9MAXtICvL7JGM/jpn0J+xVjecqs0ywm1/evX4HyDx+u2T5A+Rc5gzs/Vrh45DlLrVFC56QD9q51
	qwLP9WDAORX+eIwuk0/+8xfSi0ne/hJPtHF4jLQPKQSRRnRk+EHoO41qJy3mSOjh5Rm18YrM9Dh
	OhzLHVJJe8AQirXW2H29nRqV8nywIY/VeCTtScZTpgOEu2XC+Vuvi0eQsQHSjl2YbgNwaehciXv
	8CQtodG3c+h0+lqoj37jQsHvXLD8lvG83y37Xr4CnH6svDj47DW1oqBL1HY5n1IXkuP3UFRZsei
	4dl59rZD/JQHKItlC6Jou9L+G3i6DS6D10fv/vHG4mhkNRDZUMwe5o8BR/78ZYd9dtvzaIgRheS
	1Im8AgNBrnkV5DzjA=
X-Received: by 2002:a53:da42:0:b0:67d:a3f0:7d98 with SMTP id
 956f58d0204a3-68093d711d9mr565019d50.81.1797331603304; Tue, 15 Dec 2026
 02:46:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212-pvr-unmap-all-loop-v2-1-e1a86e3d491e@gmail.com> <CAKbEznsmp3MfRkjtE1GMUBPBTxAKgb3yptd+ENM1h4b-u4w9HQ@mail.gmail.com>
In-Reply-To: <CAKbEznsmp3MfRkjtE1GMUBPBTxAKgb3yptd+ENM1h4b-u4w9HQ@mail.gmail.com>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Tue, 15 Dec 2026 19:46:32 +0900
X-Gm-Features: Aa3M54orxetobHLGsyvjZvCwpTKVZOnklcqOwd1Yq_n8zDtvqw5rTl-npc3YnqE
Message-ID: <CAKbEznsd+Ha8Oa7hNRVz4=NPhr0OG=RNVz2Wkq3tFiyQg+V+9w@mail.gmail.com>
Subject: Re: [PATCH v2] drm/imagination: Don't retry a failed unmap in pvr_vm_unmap_all()
To: Alessio Belle <alessio.belle@imgtec.com>, 
	Luigi Santivetti <luigi.santivetti@imgtec.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Matt Coster <opensource@mtcoster.net>, Brendan King <Brendan.King@imgtec.com>
Cc: imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
	stable@vger.kernel.org, Alexandru Dadu <alexandru.dadu@imgtec.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 11:02=E2=80=AFPM Gyeyoung Baek <gye976@gmail.com> w=
rote:
>
> Sashiko's review raised two points.
>
> Point 1 (L1/L0 table leak) is the TODO we agreed on, so I'd leave it as i=
s.
>
> Point 2 (GPU DMA UAF) is new with this patch: after a failed unmap, the S=
W
> cleanup drops the GEM reference while the PTEs are still live, so the pag=
es
> could be freed under the GPU.
>
> A proper fix (an unmap that cannot fail) looks hard, and I don't know how
> long it would take. Until then, I think we have to accept one of these tw=
o
> on failure:
>  - keep the VA and GEM ref as v1 did: no UAF, but a leak, or
>  - free in SW as v2 does: less leak, but a possible UAF.

Looking at it again, I think an unmap_all() that cannot fail is feasible.
I'll send a new patch.

> I believe either is better than the hang we have today. Which would you
> prefer?


--=20
Thanks,
Gyeyoung
