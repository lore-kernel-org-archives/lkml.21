Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796458887;
	b=HBefL0Nvt7rzjUo2qAaCYeMm+kOotYBZ43fqjQdgFQTmlxswLYg3YXQGd8rheLNVdNtY
	 eFz5CFFjv8JdQgAbbDFq0Fjb/NFgbcgSaaE3PkkcQ3PPnDcfGdzYA+nSLNWtYnb55IPTR
	 I5lQ8UqP5B3GU02k5ao5RA/jZhqFoOS9L7D096wSjkT4saHazpCSSiZDsUi9yGbggUt1G
	 2S2HmmKpaP1zbeeCKnmXVCUlfSAPJE+bbvDhbe16rcbXHmXa9vaz1DrknxQQMR4IU27Qr
	 ElWZi14a3x7kywllm+YVr9/zS1mWyGu87QnkQz9eqTa9HUR8vIrbtXNCQY9N9lsXpAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SplqDY2XKevG+pVMuruNvJHtV9TO7HkSW0eVHx4JW5c=;
	b=QoPRGr8v45P9tUgPRnn3UimkgYbs0zM8xIhE8gcyuXDboq2b8+S59gP0LUr1V8I+TiR3
	 h+rAPvYN+GKdZ1jsHRYfpVz0tX/qRfW+V4MRC65CKheHGLXtKrO7Rx8c6ntCWm+gI8rA9
	 5kQz9757fbTxAJJc3yA9KOuSPE6KI/dtV2FX6IZxqPgcDSjuQxDl4WC50ZXQicA8nt5Fw
	 CHYiGI/4LWgBHGSOMCSTqnTmqsfGC+yX6enZH84I3dGHljr8HzUXOZsuLIyzJmK4qM+Wq
	 ij/3qOheKGjGuhrBU5KwN1thqWD/OeV6rq0AWUGQaGSMQ5ss6DfffAEyatTaCGYfCAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KPfcloHp;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25297606A69B
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 08:21:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25297606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KPfcloHp
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-387486ad5abso2713124eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 00:21:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796458886; x=1797063686; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SplqDY2XKevG+pVMuruNvJHtV9TO7HkSW0eVHx4JW5c=;
        b=KPfcloHpxGx7CO2D47xYWZr4v1JUQQ4QBdmInFtuga+DjvAsWfT9oynMR5ltbMO9nd
         Zx1/2QXFINfdfK6HlS6eR/1l7gvv/Hk21Ydy3JCG3bVy/xXlPsa+7XUfe9k6WBaO/Uv5
         6tc22xYGFZI0ly6H3ksWx0i5xaumlIN/+WZkvTLrAO6MH098qZJQKFdN6dAKnKhBOLwf
         XdTOc64OuWRmKdG811EPX7T+Tbb5D3qPIDXY5s250Z6Y9JP7IcaGL6eHP32aNWbBUNKO
         3JyA4TPadUGiuQnCgcAHK4JMz49uNhOgyMg+w3ZQfwIfSkiui34FM2E55qXGJMGc1Js4
         n0tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796458886; x=1797063686;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SplqDY2XKevG+pVMuruNvJHtV9TO7HkSW0eVHx4JW5c=;
        b=nG5HhHLDeRFot1d9TU4GriX7+wn82wqrYewdZe+rk/JhqxC4LAe4UfCvgyEsR7PqAy
         uoq6OpB/GAY3+5rpX8o0vC0eeDGizJgs6pm2GznMj5yT6JMl6I47UquWJXxpcXZoVd+L
         jFUP4QwgGCVmU2/I8YeAign01QvGXli3uBnCE5QOlZ/nIaEqKNMIbk2eMktwQi0Fla40
         KFRMz3UDWnXSRhqn+YwAhnbU4vKZ1KETzkQ/bhYCq+sSIOiiFkTcIIb/qpn0GutyLtVh
         afszYkT1e2tYB5zZFzOVeWCK3jdp8AO3aGRfr3KT89quPUr4NEVbcEv+UPNfTjU6bGWF
         8T9Q==
X-Forwarded-Encrypted: i=1; AL+hErET+QobBkEkDzMiIYQC8joxJQHFvTL0yyKuw6rpn8zlTSdz2XN/2y0ByCLwKe88J6Qjk1y8AP/Iz5jlK6k=@vger.kernel.org
X-Gm-Message-State: APuU4Z88u8yLJ9VEl+ejyZpm2OJKXIvYgH0dCHtKd/9R058YurShie0U
	7CKQwC19y6utKyV6WDMLn7wGQLdRDOMCaewdqnSu8av7rqordmpMaUnE
X-Gm-Gg: AZFdTZflwQQhLdEUK7vkp2IuYVckHKpCE+tokr5+7rXmze0ZmDw/hmSZaRYbefV2bUG
	EE8un9D7EFD/AAdXslBr+NHLi0AVDf7GSvosAd7FXVWKxasus//UhVkyv14xRYVkoVzoDmZDmIl
	CZSDsg+q8b0v7aKMUECWQmsZKjnP7Gc6ykLWRqMDg+VtnuKOqOD9aBtLMe/Hg0qedblP7K2ns13
	6IUPeBhs4hoCa47xbHgePmZ5msE/5LYZ1MkOQLOsYwO5XB7GqEO9E69RdQB1DVbXWXBcut2/+en
	WbtRxpZT/vnt0IZHeSDLC3EtMJhpjzmQfQ/1x04wJt5l2HY0qcmanuMkcpbITmjYnfw33/7/sW9
	uJp1oqpPIuJEdvjyXonEvFrmKmPRo7AdPse6yOgnIiD0Hb/mIB2gODpDmg2W10PGgSp/xK8emV7
	+mDf52G3hi1+tKG5hGNZa4BYNprwWH6m55HErz46+L5KDuZt93PRvdHUYZW8yjIT1rnlfmio426
	Lb+drXYLpp1/r4/TRsVGaji+9sti8uei+nEX9au7SiiDbQqHVYuFnWnB2Zok8bT3Uj3jsN9OLkd
	F5s6Tar9V9SNwWTW1K2sA/PeZbk0CUH8jEjGflvO8cTcQrJ5QkUo/wrFWM3lIPc3fxg=
X-Received: by 2002:a05:7301:5158:b0:386:f868:8caf with SMTP id 5a478bee46e88-3875216043dmr3654265eec.8.1796458886207;
        Sat, 05 Dec 2026 00:21:26 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm15864955eec.24.2026.12.05.00.21.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:21:25 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Matthew Brost <matthew.brost@intel.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>,
	Honglei Huang <honghuan@amd.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] drm/gpusvm: reject device pages not owned by the caller
Date: Sat,  5 Dec 2026 00:21:23 -0800
Message-Id: <20261205082123.2597400-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <sashiko-outbox-251184@kernel.org>
References: <20261205064202.2527445-1-praneethb2002@gmail.com> <sashiko-outbox-251184@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sat, 05 Dec 2026 07:03:31 +0000, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Can returning -EOPNOTSUPP here livelock Xe GPU page fault handling on
> foreign device coherent pages?

Yes. __xe_svm_handle_pagefault() retries -EOPNOTSUPP, -EFAULT and -EPERM
without a bound when devmem_only is not set, and
drm_gpusvm_range_evict() leaves a present device coherent page where it
is. So v2 returns -EINVAL for a foreign page, which ends the fault. The
userptr path returns it to the caller as before.

> Should this include:
>
>   Fixes: 99624bdff867 ("drm/gpusvm: Add support for GPU Shared Virtual Memory")

Yes, that commit already read zone_device_data as a zdd without an
owner check. Added in v2.

For the DRM SVM folks: is failing the mapping what you want here, or
should foreign device coherent pages be mapped like system memory? And
if failing is right, is -EINVAL the code you prefer?
