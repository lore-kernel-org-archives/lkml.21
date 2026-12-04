Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796400309;
	b=n+XJUOXwjDQUk76GML7zNev8/WYtUd9t+QbzYgOe1RIyFz7IW5D6/YQOyV6RlY5VZl4U
	 s4aiKmxYUcAofT2Lzkzrq1YgmdJdA/k1Nc/pMFqvkFZnAde22q8eaLwQcBL4S1LfhFFXl
	 e54YPqFHlAHUp1/zcWus2E3FHLh6BJJ55hoX/RWJjpzWF3rejduyf9AQp0grkgX9MRj4D
	 YK2JMmO/JwF05fMf6HFI13cHktKnZK1oV9Rjg6cFl/0hHCBaho8izlQljWsCs8tdJs3Ak
	 HbnqH840I8lYK3rOSqdOWEQFeobYZVxHM+ky1DOF3ZEUNSL9/8iKG01qh/hepsE5g2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=IdWVAuwQh5u1soP8/65bK9LuStZjdvzc+e1vSiUtY4M=;
	b=r8e/PDPXWQ18nFTa1UYjUbFjk4+4QFeXbXDDs6QsUFmS8lUgDi+tXsdBnuJOgLTicrSt
	 L7BuZyPbewA4J5ns79WIqy70ZxSie1HcKr5+qC79yaaNJ17G5P1yxsJVXwQnZCI6hwTNo
	 pXLtlkKtaxKpAsLXp6floTKAzxBOMJOuuhlUL2riqSBIKFErHAapbJEL54s6Jr+tFrVeV
	 BZELtllQnvbeXE9HAIGlmUYKRIyKfeWEoU3IAuVw0RtULz7haF1mbKA0rUVU8xNXbmbG7
	 qjJHM4iwvQFsVxgkKSJJ9FM2xh3jnFIag4L/mD0qugp8Y64hxM5mI398g4moOBpWIvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JzEhuUNa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBCE2606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 16:05:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBCE2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JzEhuUNa
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67c6a0abc2eso1301621d50.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 08:05:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796400308; cv=none;
        d=google.com; s=arc-20260327;
        b=UgM3lmY2BpMty1Qf6pQH/DO1+ZC79MH/AGK61BOtEZBI1I5mMdPfpKW9xSv3J+NjsP
         PJOtVfvAr3N0ujSF09RFJDdQQp6HlPVLQuKmd0naAXOUV8QdO1yJ+M0sVfcbqDuz9wax
         hh+OKMKcwsEkrokXQjmyJ8kW8TRO9hk/EPpXXVPd81TKxTZ1B/a8MTy+7EX/bTU1dEjz
         jk+Buz18dlzksqp55otEuNJkB38POOsj9wriIBNNLQuIMfsk8OeZIUUEdOt36RlfCCfC
         WdomTEtsB0UedY14pWl7f5ZNRZl1cRwTJdePV87lLagj6GsVTEEZ5pUL3AXWttQw68DW
         h1Fg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=IdWVAuwQh5u1soP8/65bK9LuStZjdvzc+e1vSiUtY4M=;
        fh=yE5r6aPAyO24ZfL2etffhhtqSmwt7V35ujftsdZeIfE=;
        b=Lynq1MV/TO6crfzFD3E7QNPz8flxcA6pAi92TZg7hkLZYPr1GFP06oqXcVf4+vnl0B
         dos1etRy87Jo9hUzgm/a9YFVy5qzsi6/qD8/8eFDF8+V8frkW3BHqv9te3KCLfVxHdU3
         i/9SH20ccqJXnXlMhdYX9WDMqWg76/v0q3hIkxx+2ee3pCodS1fT1Np+XBVFHtiFHoWF
         /pQV6JquDSC5nn/ij3qEjFNQJHSZ3gyEuvb2ecmGezkYnD+XjNrg32caXUudYefzAOJy
         pDpmhJVHhK5or2LXoLFBqyUMf9HRPRKL2KLDKTEbwQf6okUxQIWe5s0DGBDwnGBvhhUa
         5GYw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796400308; x=1797005108; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IdWVAuwQh5u1soP8/65bK9LuStZjdvzc+e1vSiUtY4M=;
        b=JzEhuUNaTvQ02zKTGM5lry0sZG5EVIIyDWGktcvonAs8ulrgACLh2ZnDl/1P+fklfj
         ohhVxoDKikPkLJ1aEFm70SM4s1eYuav49ocvM5EJHM86pr/+PXMdj+KAU/EGbZOiMxoY
         33+G2SdTIOcORD6vf4iaclYnYfV4NRSS95UR/4SKjDk2nYxNYDX1MO6g7puQtDXiSNdV
         YR8I3DGYOiAnl2Q7xNtLhrLHB4hSJVaRdg0ugaiXJyc2oaA1U+aJdUVzGblcRVXmwjei
         PZlM/ipXZmMqjcCRUSEYxUkNNv7aowqjsbGRHtFR3/tu8nMusAAbtLb//OLPevbZcZxT
         Anyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796400308; x=1797005108;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IdWVAuwQh5u1soP8/65bK9LuStZjdvzc+e1vSiUtY4M=;
        b=ly3N75QBRA173GjckvX/TKe8BT3ZeTOK0egZuTk0cKwTp3zHhnB7r4GWhUkjezXev5
         LAfXLMOaNmE0ZsGWk9jxE54yAINLDApkaEQIOxtd+1hlP8s5ymYi/D3pfQ2Qf3LbUzMb
         XgVSH0kL3h8Un2Y6RIZK1VlOxzZpS3ddtXg/bQez72WATxRA7ehPfNqg6ju43arIcKDf
         oc5F9k36gteUpIzkm1X8Z93za9GyeulV2gRT20qoDFD+UIBaOHCSVol+uV/oc84zRicm
         kcNvENM2cimYrTw37NE2lODEuWvVN9qYM1oBGsg859Ohm4KB1pQVXxy/xDv0Pi/bNH4N
         P9+Q==
X-Forwarded-Encrypted: i=1; AL+hErFJc0mKnHu5DC1aoVzpkH39UzzjXZOqzn/wcTmQAvZedLinPfaVi0Ipy/udsVePQ4PzzTNCIr6+XUw0GNk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgyke8uJ1gfel2zHgR5Y6EZ6gLcQEu5RTrUrGO3lGly5NcjXv+
	SqWH04WmM6PgM4vBeNGrNYQveoC5E61spPz+15M2ShAFQeLhOwhdaJoCTaV1G1zK+hbZlgm1AwV
	7DVZOwntndBYANmOPmGeLR8o9zAjJS5E=
X-Gm-Gg: AZFdTZcyWP4NfWUfZg8GEZ+xCg8WRCfq/P+WAkiEpmfa3el7gO3QQ24ZwKAy7h+qanT
	spYKVdhsBRw3cTP9bgnOmV/nSZT/NhtPROW2PNChyqYIad6y9DL6ur6uCybL7SLaekaL/3hFTTJ
	VSJmVx8y81sTdDMYRwdT/GNghAVcHXm9XY6CFhjlGPHTSmDbAu5ScnDjgCHgGyDU6BUFJD6FvWr
	dp+IjRwknVPt9ROy79oljraTpc9FXvjvhwRTpE6exU8whfWMDMMDrBqxx3Ip8kniFj9Om2WOU3P
	xl8f9RQ33kiZfSHhiTlVbplOBEk2ItrKG6nbThesqFS28Rxxymp7RpgB520R431SyfXwawyb6BM
	VVH3YquaUVWfKZ5NdWL/QD4XtNKkiUUaLd6RV
X-Received: by 2002:a05:690e:bce:b0:67d:e7da:4ee with SMTP id
 956f58d0204a3-67f7242da1fmr924019d50.73.1796400307663; Fri, 04 Dec 2026
 08:05:07 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 4 Dec 2026 16:05:07 +0000
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 4 Dec 2026 17:04:58 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Fri, 4 Dec 2026 16:04:47 +0000
From: bennettpayoyo3.14@gmail.com
Date: Fri, 4 Dec 2026 16:05:07 +0000
X-Gm-Features: Aa3M54qk-cdQFlNpogm9mrKeUSyYpBzDFbJf_oZ8G88ivyxGYTZ5rkpnyEIvzD4
Message-ID: <CAAX7S3LjywEqSUGJnfudtgsb3asxMRZS3E7ara1sjqsLwRB6SA@mail.gmail.com>
Subject: [PATCH] drm/tests: make reflect-x catch a skipped reflection
To: dri-devel@lists.freedesktop.org
Cc: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de, 
	airlied@gmail.com, simona@ffwll.ch, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Bennett P. Payoyo <bennettpayoyo3.14@gmail.com>

The reflect-x test uses a rectangle that takes up the whole width.
Flipping it left to right leaves it in the same place, so the test
passes even if the code skips the flip.

Use a narrower rectangle that starts on the left and should end up
on the right. With X reflection disabled, the old test still passed
and the new one failed in both directions.

All 43 drm_rect KUnit tests passed on x86_64 QEMU with the patch.

ChatGPT helped find the gap and draft the change and this message.
Codex reviewed the diff.

Signed-off-by: Bennett P. Payoyo <bennettpayoyo3.14@gmail.com>
---
diff --git a/drivers/gpu/drm/tests/drm_rect_test.c
b/drivers/gpu/drm/tests/drm_rect_test.c
index 3402f993d..13ca6cb9f 100644
--- a/drivers/gpu/drm/tests/drm_rect_test.c
+++ b/drivers/gpu/drm/tests/drm_rect_test.c
@@ -472,9 +472,9 @@ static const struct drm_rect_rotate_case
drm_rect_rotate_cases[] = {
 	{
 		.name = "reflect-x",
 		.rotation = DRM_MODE_REFLECT_X,
-		.rect = DRM_RECT_INIT(0, 0, 5, 5),
+		.rect = DRM_RECT_INIT(0, 0, 2, 5),
 		.width = 5, .height = 10,
-		.expected = DRM_RECT_INIT(0, 0, 5, 5),
+		.expected = DRM_RECT_INIT(3, 0, 2, 5),
 	},
 	{
 		.name = "reflect-y",
