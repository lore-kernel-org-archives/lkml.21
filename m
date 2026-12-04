Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796426013;
	b=0zLnFdJSk3rOB9cngWoPuxHq298yoOQEXK6osAZB3UA6d78Y7th47bXoaY7NoICxkWj7
	 xSDFa0Lj10kOWoPnj1YvbJNPCVoLAf8Uf6G/3b9JStRNFl8PGsYhAWYrnsyoVCWxoldq2
	 f1QP8f0mBFph2scLHwwcMWXhhdCSt0CW/45sJToE3wtdYf/swOXsrrdw33N5OsXFT3HgT
	 6iuqilpoCNqE3xvA9BaUnQkR3E2mVuSBGszF/E0Sr4jsKXaaxOcxUwq6YUcvzyenMgojM
	 cDO2uRNshnIM/UirjmKhRObqtEid4yGnfDKpEHyMzLG/RrB0DVqbzhZDkM2SVyrlRxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796426013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bRAqNxF7H+ym+4gIonx65Bmt/wJ8borLUfOz8Id3Up4=;
	b=gU+GqyqwpPlS5wJjOiaeEMMDrD7uzX3nbq5aCgznF8v8YkbT3wDxfpCSJNBOKYGHZa3L
	 fQ1zXOXDA4dTYAoxy+btouPNTzze+7RYQc7kEo6bKTVdGG8dizHQQVm3gGFkssV6pLtHl
	 2YxlCAMHSD+zMH2xLGd49Vmob64/8s3G1+71A7ili5qrDD2RMBpe+JOweKJjqVJywz0VO
	 kn9Ldkg7UJrU/vKBSm5IjGeDw3BIG7FU5WEPUr/WsCE4XdgUZM8n9Slo+lY17oTrv/h+1
	 VSQlQ6bjGdmHQipN4GcsY4/vcmIrqLS3rwfkbYqMtbaivgTzbqY61BvNwOVc5yAHJpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jq3RB1eM;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1748606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 23:13:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1748606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jq3RB1eM
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so14372165e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 15:13:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796426011; x=1797030811; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bRAqNxF7H+ym+4gIonx65Bmt/wJ8borLUfOz8Id3Up4=;
        b=jq3RB1eMA31NWS4amFDxYvoUN2aBKvQ/YhrrBxC2kFigQFHsVg0dexRDxM/9T/WnBH
         g+nlhvax/N1Ihe1DwGSjTcfNU5wT/9AhEIodusxVIrKd7s2Zmsjbef7dGZXyVcoAAlD7
         2CGEyFgfDJdlfzxg6QrConbNloQzaPRIe+ENZMzlw+fbb44Ou3c3Gvyl0JTDB7oj3CPw
         mhf/EO+lyhWo+1chtJ2wDKeW4iw0D4Am2MIdR58v2w6gi/JU3D/Q0MTRWyWOmUm8qHQW
         m2mWlqePG2LIQEEN3bc7K+kSvlXZ6malp1DgyiG2Ionv4b2AXwwJ1wnVNhqbNH3Q2LgK
         rUpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796426011; x=1797030811;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bRAqNxF7H+ym+4gIonx65Bmt/wJ8borLUfOz8Id3Up4=;
        b=y0NoiJ3eAOGDAk7AawC3kyDPzroNJJR4uubgrMJ8UkeTeKTZ/pjzCfU6Xm2sgw84ch
         LsuduhbDyWW/NRU3O069USErqLsXXTvq2Li92cyy6T5mT2Oq5fD2lrEaT/CVwuWIkjmb
         KEvEVJucgXyX2LFvJu66e7YKk3Pmdde4LxDMUjRGxBVZd7x0uRwXns3GXhcLXTBHNd8l
         dTSV7f7KawhU1zUoE5tY0vDJQdHfxDL6FEhiOsUrMLvW4Jg6iyyLcVThqknjDm3e2r6C
         PLU4Ba5kdkRM455h3KgcVAmYeQKXuEswCO660UTfVLZC85yLJneXtZMhCc9DWj5ETNok
         B2Bg==
X-Gm-Message-State: APuU4Z9LbdQqveaGSy41QaDCb0xNURvTsQqM07CbUDbod2jZAQrxfhy0
	Qj0Hlp1Sy8sNbMIrggSDE+YuQE9rhXtRqP6XSM+kZAu+vYOBzUb+l6V2
X-Gm-Gg: AZFdTZffk/W4r6+rJ24jV7rnAXHfk1BxdPZZJQdPVueyAL9RI7R9RxP1p6VNDwehHSc
	BkY2dENIw/4NE73wvpxQm5YtFxk4uNh34wgbeYAJcqmiZ8q/xJN0cP9B4qLlJsb6DQUGMJ3pjhN
	RDzEH5SDzODLEFnr45AZwUUlXYLDyJRTWFKQbdAWjqQM5Qk6dEwQiXkVMam2j1nkyydJNC21TEd
	mopZg5LjcB2CdInsXl8ZQe3bOiON33Q31I8n2v2rzuDzwOCMXOrMJMOp+4Kac4YUJuifjDryUbI
	Ytbks7qaX8tWVKkeHtXEjyi0Gaef1JfWk0BwPdr3ywNHnscNn40wA12DBtB++pi8mgz8itpySTN
	QRCA3RlvEnnf18zvq3yMZyOrVL5Q3ZVH0rD9+tkXCCojSwgR0CAxBZHr5g+jb4irPYBEA8LuRrO
	9iz8fEZjrDHXVvy9SxC9EyonWpU6SDcqkAI78cXe/JTRrkuoT/jkqP0QelIhG4vMJ8ezrECPSQs
	hMYPVwJkpNn5aDJXrnDQjeF+Xe5QPp5KDFTKXkweAHJgEU/+z6Rjvzr8IpYtJ0MuNn/KSEkUojT
	02nwyl20ioG9dFdETS2XvuR7eeD49uSfEf1a9yr3yKtnf1imiLcTERC5DXsQ1Vn/ES/XynGT75o
	T9csphHTofivGHwHutR20s2Qady6aV67d3B2utMk=
X-Received: by 2002:a05:600c:8b86:b0:4bb:b7a7:8377 with SMTP id 5b1f17b1804b1-4bbeb8df0dcmr58877365e9.32.1796426010992;
        Fri, 04 Dec 2026 15:13:30 -0800 (PST)
Received: from nixos-office (195-23-151-163.net.novis.pt. [195.23.151.163])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a30absm187638245e9.10.2026.12.04.15.13.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:13:30 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
From: Julian Braha <julianbraha@gmail.com>
To: harry.wentland@amd.com,
	sunpeng.li@amd.com,
	siqueira@igalia.com,
	alexander.deucher@amd.com,
	christian.koenig@amd.com,
	airlied@gmail.com,
	simona@ffwll.ch
Cc: linux-kernel@vger.kernel.org,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	Julian Braha <julianbraha@gmail.com>
Subject: [PATCH] drm/amd/display: cleanup dead link_hwss_hpo_frl.c
Date: Fri,  4 Dec 2026 23:13:27 +0000
Message-ID: <20261204231327.2982965-1-julianbraha@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The link_hwss_hpo_frl.c file in drivers/gpu/drm/amd/display/dc/link/ has
always been dead code, since it was created with:
commit fd2492667680 ("drm/amd/display: move link_hwss to link folder and
break down to files").

Commit bc33f5e5f05b ("drm/amd/display: create accessories, hwss and
protocols sub folders in link") deleted the header link_hwss_hpo_frl.h but
seemed to miss this link_hwss_hpo_frl.c file, when creating hwss/. 

Later, commit cbb8e2044b9e ("drm/amd/display: Add DC link support for
FRL") created a copy of link_hwss_hpo_frl.c in hwss/ which is not dead.

drivers/gpu/drm/amd/display/dc/link/link_hwss_hpo_frl.c is not referenced
by any Makefile, and is not included as a header.

Let's clean up this dead code.

Signed-off-by: Julian Braha <julianbraha@gmail.com>
---
 .../amd/display/dc/link/link_hwss_hpo_frl.c   | 62 -------------------
 1 file changed, 62 deletions(-)
 delete mode 100644 drivers/gpu/drm/amd/display/dc/link/link_hwss_hpo_frl.c

diff --git a/drivers/gpu/drm/amd/display/dc/link/link_hwss_hpo_frl.c b/drivers/gpu/drm/amd/display/dc/link/link_hwss_hpo_frl.c
deleted file mode 100644
index 4b5eccd994c4..000000000000
--- a/drivers/gpu/drm/amd/display/dc/link/link_hwss_hpo_frl.c
+++ /dev/null
@@ -1,62 +0,0 @@
-/*
- * Copyright 2022 Advanced Micro Devices, Inc.
- *
- * Permission is hereby granted, free of charge, to any person obtaining a
- * copy of this software and associated documentation files (the "Software"),
- * to deal in the Software without restriction, including without limitation
- * the rights to use, copy, modify, merge, publish, distribute, sublicense,
- * and/or sell copies of the Software, and to permit persons to whom the
- * Software is furnished to do so, subject to the following conditions:
- *
- * The above copyright notice and this permission notice shall be included in
- * all copies or substantial portions of the Software.
- *
- * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
- * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
- * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
- * THE COPYRIGHT HOLDER(S) OR AUTHOR(S) BE LIABLE FOR ANY CLAIM, DAMAGES OR
- * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
- * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
- * OTHER DEALINGS IN THE SOFTWARE.
- *
- * Authors: AMD
- *
- */
-#include "link_hwss_hpo_frl.h"
-#include "core_types.h"
-#include "virtual/virtual_link_hwss.h"
-
-static void setup_hpo_frl_stream_attribute(struct pipe_ctx *pipe_ctx)
-{
-	struct hpo_frl_stream_encoder *stream_enc = pipe_ctx->stream_res.hpo_frl_stream_enc;
-	struct dc_stream_state *stream = pipe_ctx->stream;
-	struct pipe_ctx *odm_pipe;
-	int odm_combine_num_segments = 1;
-
-	/* get number of ODM combine input segments */
-	for (odm_pipe = pipe_ctx->next_odm_pipe; odm_pipe; odm_pipe = odm_pipe->next_odm_pipe)
-		odm_combine_num_segments++;
-
-	stream_enc->funcs->hdmi_frl_set_stream_attribute(
-			stream_enc,
-			&stream->timing,
-			&stream->link->frl_link_settings.borrow_params,
-			odm_combine_num_segments);
-}
-
-static const struct link_hwss hpo_frl_link_hwss = {
-	.setup_stream_encoder = virtual_setup_stream_encoder,
-	.reset_stream_encoder = virtual_reset_stream_encoder,
-	.setup_stream_attribute = setup_hpo_frl_stream_attribute,
-};
-
-bool can_use_hpo_frl_link_hwss(const struct dc_link *link,
-		const struct link_resource *link_res)
-{
-	return link_res->hpo_frl_link_enc != NULL;
-}
-
-const struct link_hwss *get_hpo_frl_link_hwss(void)
-{
-	return &hpo_frl_link_hwss;
-}
-- 
2.56.1

