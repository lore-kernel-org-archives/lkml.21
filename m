Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797078813;
	b=CMef7uHP5Mih4YXOtlKuKzjvdO4sEgMAQdRu1DZ9eBf3hmJTM5hP6VIuK0riSgBzEIRf
	 qSRnTzsqnhxqZ2fG+dk3xWqcCICRs8B6ZGmX0goIRUX/GynwXr87dEEyQ1BFuPlSTqcc5
	 OvAIzwxMaK0pQRWwCmbZLMbgAp6Mzbf+csy0YibMQfpZhAKUJJMX38BzxjedsDG/k8aBD
	 L6MJDwkWq/XA3ANRWiROI9UBCjR3pdnsMnCnwlyZjp3CcQZFQlV56JkjMH4l9n/l9eZVI
	 z89HNkp5BaCVC7sEA4Cu/tT8UhRgZu4NuQbzoRmRHFluLHxVrYaqXaveq+m7Iml+I9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797078813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=nDYk2g7oWzgyw9fp1vlA4w59WZ0PHj7jXNSgVikRbx0=;
	b=XI+gKXILHmV29h+a9l8IVa2TeJ8PkUskAeQXz40GrrqenvIPUA78q/dLSdEF+NCTury8
	 wNz0TYoL31OXzizlTVDk9mT0+BWum9lbMizD38R8Iag4809oVvNSVOi5vbmOCk+jcZ/JW
	 Kx8wE/WqT4e6yNIG12yr9ZodOYNOuwb/AnxZHBOW78t5ByRBhmIUHfsUv6rQu6hOkCr3H
	 7l+Eb7UG80MSB2/P0PO/wCGqYWDJArnIug5UD1vkptbkt3Ba/2ngSF3EjrqG8rh52jG8t
	 KqVxV8IlweaNWDMj+SgpgqqBuZlHyMs0YiNy5IVxFdES0Di5j6gHMCz2ezkmAKDQXDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DZQel8YW;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06085606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 12:33:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06085606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DZQel8YW
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so801473a91.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 04:33:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797078812; x=1797683612; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nDYk2g7oWzgyw9fp1vlA4w59WZ0PHj7jXNSgVikRbx0=;
        b=DZQel8YWgrOmpFJqzgRPip++a4faw172sC+05aE/z5RRHvdhXZUUFOzSDEkauFi5Wd
         pZ1LHQ1wEj1C3PV1xr8qo8LjZzD6k1vRcPv+qek5hETLzib+JN0SI3aAp0lFBEq0X1b6
         X+mq93zOd8hp6pBvXiHOi9JLvxZka7z5CXJtElzU7sQwCbfsiNFks7/akgsJ9OTJ3uQD
         ioe+JXyfZHTrdv+lrtErLXRwMbw8lnNt7WATq6Y9VLUB3DRIVQ6GhmREU4Djlp5t6sGW
         gKwkjyQp2TgQyKoLTnn+Mfatiq6pJPVOjpf5/6jWlTNYvKVJcIxHR8zSVurshCgEXpNM
         goAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797078812; x=1797683612;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nDYk2g7oWzgyw9fp1vlA4w59WZ0PHj7jXNSgVikRbx0=;
        b=SV9Ai9+VOs15tWlygjZs76cOZmGSLIqLnqYiRt6X4B7xT89HdmlDG43LNDEZRJpN4F
         I/+2AfOwc6vFSNZNn25HhMBktG2VR+8SSSWlq5VpBLU4iNLKDKFDbvRD3rA4ki5rH1Q0
         NYfOhs0ZQqTMpt1lPP1HD/GbKbpS5ZIEONLsWHlsLakFyrSjrTk4rFTI3KlKW5hewQpx
         YrKNAjCRu8BbmMy0KxoLuSUURzM2hiq7GqI2jS/3v9FQYJ9bipMM4q3IQpnCqaRBG3J9
         vvSuYxgVlsCVbjhQa8RhP5t6Gzn/S2P7nUYzq48IwMiQjEHVWFDL6remOictaD9+WkUl
         sTkg==
X-Forwarded-Encrypted: i=1; AL+hErGC2m/07vDXvYK7yGzR7Sua0typDgij+4v0bsmVd4qRPXz9ypojAWh7J/tXplRsTk9+8w9CarStpbSbM70=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUufPqYj+Pm47lAty7VvzSd80SqvenFgHzFVpfkiu6iMsdxHdi
	uHv79nKJbaGRl3VQIlzRDckYuN1gFqctYeHKxOSBbPmifVENh17nQUDE
X-Gm-Gg: AZFdTZc0eWW0d8iTC7wFJ4yluy53JABAZeXObO+b0TyI435vlgjZp/sWnG2fblhWc7M
	aIShNx8ll4S57v/XfbZ6DNJ/chxXprelLUh1Xu31k95IwZ92fY2atbzhkJmV4DvxiEa3NlQ0Xwm
	0dbQlw7IF8/M/RRYlNZdF9yklR7QIj8JITkGAamp+5DpVywzcPFhHo0vvFTtICrI07p1Brzb3b+
	2uf2i7psRv6rR4algOipCGsN5tWZQQXr2U8dUT09cItPAM0l+zDNrCCFdez1eL7JKqUlHdPtkCr
	4+/Y9MVMUjGOjl7NqAXraLawGOCR8EK9eYiLFAPAyT5SpUrbahnngTXo0S+K+WjL6QcIDMBeb9m
	tq2NmlNwinKn8whec4QG6XIZZsHsx29r8SoOdC0+7yQaMq0skP1uc+kTocyW/MXIgnN1OTKbKHm
	c6OdxnA7YNqEo1nNN+wBLpNyrBM5GkWcbELkYT0gX+4uhqe/6u99pupbdEjh38ZekjrXxaq+uXe
	TdJ0dgNUlyjmDoZVSt6S5g2hpa3A49iabmOmBBaGK8qLWQFu3eqcySLG1zXImlAg5dWkHCi4z/M
	SSVGBT8Msh+D/ZhMjUbRTKDs7vaTk4SkK2zaIkxCFg==
X-Received: by 2002:a17:90b:3b85:b0:3b1:4018:bfdd with SMTP id 98e67ed59e1d1-3b8e0402566mr1072096a91.7.1797078812303;
        Sat, 12 Dec 2026 04:33:32 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bedf0949sm8309032a91.2.2026.12.12.04.33.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:33:31 -0800 (PST)
Subject: [PATCH] drm/tegra: Reject non-linear modifiers on the cursor plane
From: Alex Guo <alexguo1023@gmail.com>
To: Thierry Reding <thierry.reding@kernel.org>,
 Mikko Perttunen <mperttunen@nvidia.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Jonathan Hunter <jonathanh@nvidia.com>
Cc: dri-devel@lists.freedesktop.org, linux-tegra@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Sat, 12 Dec 2026 12:33:27 +0000
Message-ID: <179707880738.2590764.1361936389918171249@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

tegra_plane_format_mod_supported() is shared by all Tegra planes. For a
single-plane format it returns true for any non-linear NVIDIA modifier
(subject to the sector layout check). The cursor plane, however, is
registered with only linear modifiers and has no code to handle tiling:
tegra_cursor_atomic_check() does not look at the layout and
__tegra_cursor_atomic_update() has no surface-kind programming.

drm_plane_has_format() uses only this callback, so a framebuffer with a
block-linear modifier can be attached to the cursor plane. The cursor
unit then fetches it as linear and the cursor image is garbled.

Return false for any non-linear modifier on a cursor plane.

Fixes: e90124cb46bd ("drm/tegra: plane: Support format modifiers")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Evidence that the bug can trigger:
      DRM_IOCTL_MODE_ATOMIC / SETPLANE / cursor ioctl -> drm_atomic_plane_check() ->
      drm_plane_has_format() (drm_plane.c:926) -> tegra_plane_format_mod_supported()
      (drivers/gpu/drm/tegra/plane.c:103) returns true for tiled modifiers on the
      cursor plane (cursor advertises only linear_modifiers, dc.c:1205-1208/1250) ->
      __tegra_cursor_atomic_update() (dc.c:1005-1052) programs it without tiling.
    
    Similar fixes: window planes handle tiling via tegra_fb_get_tiling() in
    tegra_plane_atomic_check() (dc.c:759-767, hub.c:447-461); only the cursor path
    has no layout handling. Commit 28c2490458ca (rockchip vop2) shows the same
    pattern of enforcing per-plane limits in format_mod_supported.

 drivers/gpu/drm/tegra/plane.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/tegra/plane.c b/drivers/gpu/drm/tegra/plane.c
index 2148b0c59815..454d6a4d484b 100644
--- a/drivers/gpu/drm/tegra/plane.c
+++ b/drivers/gpu/drm/tegra/plane.c
@@ -109,6 +109,10 @@ static bool tegra_plane_format_mod_supported(struct drm_plane *plane,
 	if (modifier == DRM_FORMAT_MOD_LINEAR)
 		return true;
 
+	/* the cursor plane can only fetch linear buffers */
+	if (plane->type == DRM_PLANE_TYPE_CURSOR)
+		return false;
+
 	/* check for the sector layout bit */
 	if (fourcc_mod_is_vendor(modifier, NVIDIA)) {
 		if (modifier & DRM_FORMAT_MOD_NVIDIA_SECTOR_LAYOUT) {
-- 
2.43.0

