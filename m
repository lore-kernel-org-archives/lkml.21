Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797527639;
	b=sS7Cp9mEj5E+/GgvBfrGVZSI5GxWvPO8RtrYCsiID1KAYUEmUhlOKClttSNa5ZHcUiqB
	 3WF2qy5HH+ivNm8abMZsy7y2664R4gNNozJLG4pk+txCljrk91LgWgTsQFssT4AVYA5pC
	 u9i5YZfTFctxEimbwm6dJFCqgoKoprjtaglaLUweI7Rti2wVjnKKNTMOaGZfhGSu0DEHY
	 9sRMcp3PwvwEsJYmMD2u5Od90GJ2QbxPoXGCJUhl1V9YAsZcCLPRt4LrdeM/lQTBqeUrE
	 nlLQmQ4ywiEtFjJRE/AVwZe0FFD8xS5JWFZ7NBVcAtn/NX27eGeQfKCh6JN/rCGMYgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527639;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:Cc:Content-Type;
	bh=6fEd/oqSHWZzFWQC5FuVFwBEZpffJkob68m8GtuSvHo=;
	b=NJQHgyBTdXyyabQ+XhMM5ghMtRs/nk3y72viWnBxXMgo8KftnVoliP82mIpuz+KuAXZD
	 O7ttBPDwN86ec8bS2gudiXIpet7JuujihZGBIfkPVxm2GDQgpq3aBXyzPetSxrvgbP3Tw
	 ZuVnmfGL1YvRHhNzsdGB16NHKAsUWIELSDNgEPoMU8/g1v3q2zD1n0UUuGWMm5doslmls
	 eGfFtbU9tnYqmtc4Q4DE0+YsNv3lruUaRmpSyKuFKrMHvw0K6UqNf36cm5M0pqtwlhZe1
	 t/2BEIl2SQB6Uh5o79FHJmWkmYbQMICw2+GKDhXEMjBYF2y57Zmbh4NhIvo9GxQXZMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RTfaAL8r;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=YlVn6nSQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80419606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:13:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80419606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RTfaAL8r;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=YlVn6nSQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797527637;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:to:
	 cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=6fEd/oqSHWZzFWQC5FuVFwBEZpffJkob68m8GtuSvHo=;
	b=RTfaAL8rJxbpSLwGVgaKTTvMakz7pOZB4xhZGp32kME3Pyrz90fXgdX6UC0ADQ8v00x+kt
	BEskHnn5aK0uNGladVIklJOqDH3mUC/szxGLGWvlS+J63bkHWhjUsSu41wnxg6PYay6ZXm
	HM4BhlTsDdxsZi8fmPLxJPF+A9B5+w0=
Received: from mail-lj1-f199.google.com (mail-lj1-f199.google.com
 [209.85.208.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-588-VT31LtC3NMaYwJEYjwZCXg-1; Thu, 17 Dec 2026 17:13:55 +0000
X-MC-Unique: VT31LtC3NMaYwJEYjwZCXg-1
X-Mimecast-MFC-AGG-ID: VT31LtC3NMaYwJEYjwZCXg_1797527634
Received: by mail-lj1-f199.google.com with SMTP id 38308e7fff4ca-3ad36e654f1so7592401fa.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:13:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797527633; cv=none;
        d=google.com; s=arc-20260327;
        b=ZwZ/HgGaDUmZ8SIJNvxUZ5SoGEpM7ArhQmOm1k4iQA7JoQjvTZ97oWQxYPIbx139gn
         O2ENYR2hnZm4yPxdoxuK+PxqVdtfeVR28UFnijoYj+I2koxdEbCbulf8l3GjnD6PqnEz
         M53KZ6cQOSmwGCG9hqo1Tom2zhn8ErCcaHAOpEjD18BEk5QV1TmOKDaO+MqUByaAagsP
         vW5oP+r2GHwJRY7tIDjDGKIwnVRXid22XOOgGrj0BFQi+byFx2LZ9DxchBwSYYwNvArw
         7w4u/9KMIgdXOxWo8f5PVkK5Sr/Z2rAEXcTMWyjZUsgYZH3nALdFFeQkw1M3NkiFlqMu
         ZgAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:subject:message-id:date:from:in-reply-to:references:mime-version
         :dkim-signature;
        bh=6fEd/oqSHWZzFWQC5FuVFwBEZpffJkob68m8GtuSvHo=;
        fh=4QbOrgAcrlxxXbUwT9k0KmNJMP1zwJCYJMOTIEukFF8=;
        b=J/ttAqs4ERD263HeGoV1iT0b5G82ceGEverIoMHdUuZg2kDor/BcX/LdO0oX/+QmaH
         niYupoah0APA2I3w1XIfNW8HF6/ZuBQJKGcsq7lgEtIDV35S88V8OJsc4TOOnlRPzUSR
         /gO1uWDYZrsbrASjPY02VMizl27QSDJYhdSDvN0HMzd5uvi37+AGcLo06ooyd58PjCZv
         bzOigZsM/2BCSeGElOFvwH2LwH36+ow06zNmEriS4u/P9y0bflG+MLX6ttoH8jINqPjL
         hSJJ5jOM6CXcTBvtHeOoNTqaxnjrE0m5L7zA1sIqCC+rnLm1+jOicMK9/FaBV8gF2cMb
         kwsQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797527633; x=1798132433; darn=vger.kernel.org;
        h=content-type:cc:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6fEd/oqSHWZzFWQC5FuVFwBEZpffJkob68m8GtuSvHo=;
        b=YlVn6nSQPPHxRFXHhVltbHnuLjufWlOXXb410eQ46eO0jS1Y/lcZMKzRFOzbIIVK4+
         Kng4VLCVCT0TmbagKjk/bf3zw7SICLa78bYYurQ7wh063lN0vfVgxrgdQs8CZ742cy6c
         yOCW6TYrPlmwP2VS86Kpew/7+ydtTbfKMXh+Fd6C5MjAxZa+oAba2fu6i0d+vOm1X/et
         ykGs1fBOrsfNd9co4jNvDbZ0B5gPqXv/zFXAmTixAw1fAcdaNwGWn2FIh0WWNT1y4Rdl
         FnH+aWh0TVmVrOA66JjDPWAfnkSBuhceovAppC7fZhzjdu+3Xz84OTNduvfukBQQ+fZP
         fjFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527633; x=1798132433;
        h=content-type:cc:subject:message-id:date:from:in-reply-to:references
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6fEd/oqSHWZzFWQC5FuVFwBEZpffJkob68m8GtuSvHo=;
        b=GghP302Hi2eVzY8MJolwQu8cR2e0zyzCia0/XKubmGYE1N+0ZjJ+46lj962EWkPcJX
         wpLIJynahxsUnzTIpgZ+gl8UqZOIfd8wIgrTnP5ekCpEveSsr1YDo/I90pjIazyaS44w
         /4HgLKqwgVQV8I4VcuM5yw7KPFOgif1fJJxcSaqPRkX3xU+hDdrgHIGINySufntBJ8ki
         0URlltOLyrrAXHT3s6Y5VA9Dp1uGxf94X7I/evMYaGC38caHMV3aT/DHsWVzct/KmLbl
         DiodlQOJHLW5yoLe/nADdImBJL6Pi1Wtd3vEGYqEC6WTRJU/NwR4Y4jZ5k6jzXigo0PR
         2GBA==
X-Forwarded-Encrypted: i=1; AL+hErERN1n1GWb/uksZsH3JLMCgWB2MBhzo52f1+gi6uWE8COuhIhCYfRi6GSXLNWh/cncHjXZw46Hxm7CBXlo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfeWMj86zalUJnUG4wECnlR4ntpuvOuIU4EV/5HLJUuhtAg733
	xISqRMaFKU/4i/SzoXrxcVaCV/mq6usnm2gEgWw5BYFL+3FpH2nq/lfsox6lUlTtjyjJgzLkLKY
	7Is8+ZA85wAPM2oUGmfoQUfc4KpF49KmT+TyP2C3dsX8axBEeAgMp92hgVO8kqSbtTwuC1O9/09
	bWdRofJDhE0zJprOHpCRl4PtKQk2WmrayvbR6bBSc8
X-Gm-Gg: AZFdTZdBwL1tWG5NvdPjzVi4RHGKaAVMz2q9UAEvdVEZ0PD+9OtL+LIuSzhtXZcLv/s
	UrawUiWJOel3Jy0MKqJ2tVkjofP3XgkvKye5zZkViI/6RUCP+XKfvdVpwVHhWJTc+vEnUJD7RTQ
	rGzBsYqCQ1CfB846/u2H2lGInHSErrbVKB/ZEicYe5XcYEO8fv52aOYZVNGrMH/wx59CUe
X-Received: by 2002:a2e:b888:0:b0:3ac:fd58:5e7b with SMTP id 38308e7fff4ca-3bba66b310cmr6682371fa.22.1797527632511;
        Thu, 17 Dec 2026 09:13:52 -0800 (PST)
X-Received: by 2002:a2e:b888:0:b0:3ac:fd58:5e7b with SMTP id
 38308e7fff4ca-3bba66b310cmt8175161fa.22.1797527630540; Thu, 17 Dec 2026
 09:13:50 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-scsi-debug-devsel-v1-1-fa6c49022506@redhat.com>
In-Reply-To: <20261215-scsi-debug-devsel-v1-1-fa6c49022506@redhat.com>
From: Paul Evans <pevans@redhat.com>
Date: Thu, 17 Dec 2026 17:13:38 +0000
X-Gm-Features: Aa3M54rCvjY_KoeUBadlZzw8tgG73gTOGtPVeY6WS2i-9cWkUiz5IfDEquuqwsI
Message-ID: <CAC1fq3vnye0DU7m-PqcdDNEamdnDwQiNqgR2dVHKBT-T55GBzA@mail.gmail.com>
Subject: Re: [PATCH] scsi: scsi_debug: Check the device type for
 single-definition opcodes
Cc: "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, =?UTF-8?Q?Kai_M=C3=A4kisara?= <Kai.Makisara@kolumbus.fi>, 
	linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Please drop this patch. Zhao Gongyi posted the same check earlier, and
it is being reworked in that thread to also make LOG SENSE and WRITE
BUFFER valid for tapes, which this patch would have rejected:

https://lore.kernel.org/r/70dbe66e8a2ccee42853099e414aa8072636b47a.camel@redhat.com

Paul
