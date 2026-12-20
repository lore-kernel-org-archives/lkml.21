Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797784886;
	b=AgwoyymymzxR7AB9VMKQRFqIWDn3oGEqC3h1ug9+wfYY2DWkfQRQ0ww7zVrSostAdnuu
	 Y9Lc7LyzXfQD4XpjMmqgFeiKbSsEoauSxZycnkV/DT/zZerrXx3Tm2kSRgcqpc3NlhBIN
	 taQ8Jf4adtXmiiglsljV94xE22/LaFTE+iWFqlSpeN9N9agJjpSLAU1HibTnyZw5tQ1Gn
	 qu/8YVxKox8koGgOWeqfDBGpFrmUapjXiStXWy0uY1vca1zWt8wLiLnjkJaiR9Br2fb9k
	 8g/2cIYcfmIJWlOfQF8CkEOrVr1ncQh+ZL02tiUZzovd5CrtPi3Oa5D/iXcHjaTu9Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=nWZqua8BH9X5M7oqMPkRoAWIW8DEox8f7dUXPUcVyIs=;
	b=P8hl93jgSs6qTALOyOIgWYefgvptDswDx71zv5EMwzEoW7ptqvmzCOah1VqyAzqcG1e/
	 ziTab+GPttrPOBBhf7GT/5ZqDrJmH5ha6Q057XHSOvHAE7GiTMCY4/hnyZSUGZXV6h4QG
	 HvgOgFGANMTu/wqs2P5I1XGdI0gmL/xS+TDJJUq+rnlXG90XYXRkribt+Vbnsqkr/3+7K
	 S2DWIx2KSGci5xEfueTFNYHDYw3npAweUmweV1bBGLQd4Uc0CbjbPLk21Kvysn53t8VhM
	 Nrx/ejuiTsbTUU0Rbew0lS97zpBlXUE7Urh9hE/7yGm15nQ9Dz7QzXgd2Zyhzn7xoPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=kjwayyRB;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE8CB606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 16:41:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE8CB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=kjwayyRB
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so20922305e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 08:41:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797784884; x=1798389684; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nWZqua8BH9X5M7oqMPkRoAWIW8DEox8f7dUXPUcVyIs=;
        b=kjwayyRBaIS4B8o8VZHWho9ZnO2qzYg0YDlQNLDOSikk40CwyW1dHWWrOlVNeZUkdU
         oqFqqjI1KAoQY6rhZr8ddKeP5n10hL9NK5E0F+Loay/1v7kiQrnH4AoRb5obiMbdLj8I
         84CB2AqHN1uNjcykZEGa7WHT4LiySekDNXmsc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797784884; x=1798389684;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nWZqua8BH9X5M7oqMPkRoAWIW8DEox8f7dUXPUcVyIs=;
        b=K3b39+OSpBl8KYoy4gaCcHVZJ9GpI57eqNuMIQDRRI5yCQfAXRk6CSCIOMobjMMrdg
         MwTVLs/xJNvKrIIBS9GJxvOIXyzVWeDTt9Nf4PCueOOMlXoxmNFIuxzulfwnnOHTt/0n
         Rrj4nia6rG3bgP6filIs5Fxu3YEFjIa/6Vy1w8ZaTnhRBlSf0sg9s7pePTp6086YN8AF
         BsGL8b/0+DHYEPbTDKXFEOZptKX3BzBbb2HYGuoYIKy+ayeqFESm+dsMIvVic5vFR5kT
         dNBbHxJ5CbNhGBeOmdm1TBYREms0BqqH35b4cCwYTyG+bDCysvDgLrNNKyGZt+8NZljr
         s9fw==
X-Forwarded-Encrypted: i=1; AL+hErHNaM6mxuofFU+D4pwX8SqzI+daDT0zAfwDNXwDCeTP3riVphiX5wNl88ngS92aGexY67GV9jbOHQGJK6U=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWSigKYsYN9IvRnKMOr81q1c/D4Yx3GATeHQ6pxeQKrUEtzRfS
	DPp5W5WM5ntuC+euY1vEU0Qi2jJG8obWvkhAIpw8zidjY7VkNVkqfwGuBIqNoK7J154=
X-Gm-Gg: AZFdTZdC8j5Qu7ZXvjPV1tUWPdWvQHoKyeUB+bDXK+TLrUcKOd1ud+tVMeAF2nXLmcN
	laNygyW2UVEekp7uXlIGOOJ8/Za2jjZY0lSH5f5ZAQwssRGLLOJkPm4KMmT7gPWwt/FN3wF8kuw
	nxVL4OU0gsvY6BrtljLVGchm4pY0Q78kvOZwp5MI1nMALfCv/8Xm7i4zxGq0nuzo6m41EUxql1z
	TgBYRUHp5nEJquD4is7DwDw6zOXjhWzK8Ut8R2/V5izcXsmBt3BqW5ofzVU1Ri37y3wHs8uTfHq
	tj3kq5zv9c/JN8gTXQCTwzq/3fKjz/c17xzG0mjK9wKiwmQI26QPz4w15cdQGRVJzGd4g7ONP14
	Z+jn5qLK+ZSeqhwRaPmt2BwZwtTLi1sWq8LOjyrtLn1l2TJNoeH7shEuOD+pWhzfNPugFRmA0gy
	EJ4brq/k93h7qOtFbC6IV6X1ATbI8pByojIqV1Ha3H6qcZY5O6uUvowXjO3WeiJuht5eAcok+8g
	YyId8O51JgLUP9BISwRaXv5Ts4cV2BIkRRKtR7DlkrKyOn+gfbcnhe4VH87PCPLKcp7uTVcVd2B
	yrJkjW58B85ouRyIJdzWiuPEUydFWd4b0gaSMwcrcpf6eMBfoUPHKd54WO27WU02LRrPxZGjSqZ
	ntE8Jnxxrf8P/aRpJ8cGqB6CcNQR/dTv+6p+WYHf2yNj1Vlg+Rz/sxivyqiJjmuK6DT/gzvgQVb
	4b1j3u+jTHtKTZCMxNzi7/QAEQKNbUKSKKW/wuhBlReYW01s+IyqkyB+MxT7QK2TyIxlazPaQto
	AopNoC8pPVcNuCOuWZhXEm9YQqRjbcKHZhflAyXsG0=
X-Received: by 2002:a05:600c:5248:b0:4bd:999d:9a99 with SMTP id 5b1f17b1804b1-4bdb2575f87mr88852605e9.8.1797784884302;
        Sun, 20 Dec 2026 08:41:24 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4adeeeasm116794595e9.3.2026.12.20.08.41.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:41:23 -0800 (PST)
Date: Sun, 20 Dec 2026 08:41:22 -0800
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>, liveupdate@lists.linux.dev
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>,
	Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org, leotimmins1974@gmail.com,
	David Matlack <dmatlack@google.com>,
	Samiullah Khawaja <skhawaja@google.com>, kernel-team@meta.com
Subject: [PATCH] liveupdate: Don't leak FLBs whose files are finished before
 retrieval
Message-ID: <84f7907575eb8f7276df16a87892907aff0d8d17.1797784803.git.chris@chrisdown.name>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

An incoming FLB's count is loaded from the previous kernel by
luo_flb_retrieve_one(), but liveupdate_flb_put_incoming() drops a
reference before it retrieves the FLB. If nothing has called
liveupdate_flb_get_incoming() by the time the first file depending on
the FLB is finished, the refcount can underflow and we never call
->finish().

Nothing in-tree hits this yet but it seems pretty clearly wrong.

Leo found this in March and Pratyush posted a fix which retrieves the
FLB first [0], but it was never applied. Since then the count has become
a refcount_t and the retrieve() status is remembered, so let's do the
same thing on top of that and retrieve the FLB if that hasn't been tried
yet, then drop the reference.

Link: https://lore.kernel.org/r/2vxzmrzlfq4e.fsf@kernel.org [0]
Fixes: cab056f2aae7 ("liveupdate: luo_flb: introduce File-Lifecycle-Bound global state")
Co-developed-by: Pratyush Yadav <pratyush@kernel.org>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
Pratyush, let me know if you'd rather not have C-d-b :-)

 kernel/liveupdate/luo_flb.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/kernel/liveupdate/luo_flb.c b/kernel/liveupdate/luo_flb.c
index cd715a7c1d99..ab2019c7c101 100644
--- a/kernel/liveupdate/luo_flb.c
+++ b/kernel/liveupdate/luo_flb.c
@@ -214,16 +214,19 @@ void liveupdate_flb_put_incoming(struct liveupdate_flb *flb)
 	struct liveupdate_flb_op_args args = {0};
 
 	scoped_guard(mutex, &private->incoming.lock) {
-		if (!refcount_dec_and_test(&private->incoming.count))
-			return;
-
-		if (private->incoming.retrieve_status <= 0) {
+		if (!private->incoming.retrieve_status) {
 			int err = luo_flb_retrieve_one(flb);
 
 			if (WARN_ON(err))
 				return;
 		}
 
+		if (!refcount_dec_and_test(&private->incoming.count))
+			return;
+
+		if (WARN_ON(private->incoming.retrieve_status < 0))
+			return;
+
 		args.flb = flb;
 		args.obj = private->incoming.obj;
 		flb->ops->finish(&args);

base-commit: 5b8a3f8fc1e81bf5ae4c77e8b644a5e6883466a0
-- 
2.56.1

