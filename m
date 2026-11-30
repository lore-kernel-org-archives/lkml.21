Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001004;
	b=dXgOEUyEQnjROi4Hv+CipgZxm/+kD2JhxnT2aT4oAZs3wNzWlD6gZ1RJXRXeFsLm1tUs
	 MiHim6+0A50zued6LlndZVbes/UA7FUOLXLqwvudIYxdDl9DWIdHYFEznPTUGt895VGPY
	 /phzC+KxIRSjb/apEUaUtARejXtMLe/AZQD0qcJfMk91iqL8q/UQC0F1/DBqmvycAFntl
	 SLdY2vrfqmMssC17w51sZPtm/kMepk+WTVq+dYudd3xN/7xV3m2hDBXRZmoPAsPxDn4o0
	 it1gO1iPYVMGoDy5gkttLLcNkHoMdNIZuU0tQmYH4BI237ebQE2RA985GstaOc+cxrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Content-Language:To:Cc:From:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=uePKERkPYqyNMKFitbdJV3Xl/oPfgxHA9R+TZal+XKQ=;
	b=iDNgQ2YEDxYi+/O19wk6uAHjr2doYIcQEFibtD6V33NNWMc8trxkpMlvcomQ2ulTA0C6
	 IVaqLUdQZ/zUUSCaRK4FB+UrHjAArcV2O8uX1mufZ9vKkw94kcBUehXk0zd0L2/Th2Pig
	 YaDc7Qvod11+A/uep8s49cavbpwlOStDU0aiyyrlUUI+EKvwbNozmhBIlhnIPGeuPB/Nk
	 vF2vplktJXWrj+OAdBgdGyS79PFuQfdi4vFNSNlfito197bhC7ca+w/MERN9g+azlg/ol
	 rUyOkXUVLCjGHnlR87waVjFOOgpA4+pB9t/NTzVjM0MuG4UPsrOL58kCUpMbgdAvV9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wubHWHdz;
	arc=none smtp.remote-ip=74.125.225.138
Received: from mail-wm2-f10.google.com (mail-wm2-f10.google.com [74.125.225.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9FA3606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:10:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9FA3606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wubHWHdz
Received: by mail-wm2-f10.google.com with SMTP id 5b1f17b1804b1-4b886ebe069so26807155e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 17:10:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796001002; x=1796605802; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uePKERkPYqyNMKFitbdJV3Xl/oPfgxHA9R+TZal+XKQ=;
        b=wubHWHdzxYEe6foHuPKUgAP1Xc/L96TUtLMD3hgvf1FOOV3zHfCpLu+Zs2dvpgu/0o
         4oRQORk+EGjewPW3KW2Xx9eOEdVZKmPRkLw7frtKZLFHxpPYoWZ9Jp2711F2ypwimb9h
         A2qVIzFVtmgKrFLw7VFcrd1WLLtyfek9mvDaWqXklyXkdVz0R4x9E7pXOL0y+/rBSqRY
         /FvL9RDArJrXIEZEO2PlzIY8Qu7FlV9+I8X63XErr9EYI+twScvmS7KjfM8MZUhAOPly
         J+XVc5TksxC9hTsRZEfktGlGclgFXdjcmeIi2zi0+/h+5OM0lx91PRvVVWH+B1WA9bp7
         ZKtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001002; x=1796605802;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uePKERkPYqyNMKFitbdJV3Xl/oPfgxHA9R+TZal+XKQ=;
        b=s97MFkTuS/zXwjQv4gEy3Z7+bC5GzGTjYNpj/5LNxezTVD4OCGXMeZibw6yUBhiDxE
         rMEzOlPfV3440T1fm5iPhRJP1b1K1o0dp1ZctF5NhlX2GDAoVRHOcQJejZN7hi2EzXZJ
         +OXlzkzELkS3aA5CBo1SbPIzGl5EN9HSZQ8ohkXCCZuSig7hv7p2qz2c/FwExBhSXptz
         v9Wl+RrXEaRl+6IzGqHbJqu9OmnX3saBuIheLXi2TKwg5BknOsL7UCXnpOGjaZpgMSto
         aY8S4yv/3JeQLH6pn9KTl71f5xst66OhXCzwYu5HjD+cMUcJeSjEr2TYcmAU64y0sWEa
         tATw==
X-Forwarded-Encrypted: i=1; AL+hErHE1WbfJZUf0G6OGYJK8Py2Dj3Abk/QojuX7dR7ewtJj+Dj5H8+E40p/xJx4UfKrDu0CCK2d4GOGpgHn1I=@vger.kernel.org
X-Gm-Message-State: APuU4Z+qMQWASKr1JHeecp9OwDqTYLzyv0HTglp+qweyZUeLT0aipVU2
	2HiWUVrls55ngUBpevx4KxMZu0lfCX42CbeYG3GfYw5XA6C9rb7iTmtP
X-Gm-Gg: AZFdTZekQqMd8hTvGYOqLySTARmywOZLAtfOIeW8Ahyo4P3HmmEIfGo66k+6mwRSznv
	nl+5cOuJh9H5zI6EWl7s+b09Kpz1UahooRh5ztHmoZY6ExJjyeYXiloUi0Y0ya3r3IAaMOC9hUG
	3rE3NUclPIc1dEDELORFPKc/U9f4K70N1hmmXXDpqx/wXR0WfQPo8g49St+D/AiexQ6UgC/P/EN
	7yE74WguG94U09FUkBjfvjfJRNAo+xR/L+cKktVOm5nDamMsNNJHzhQ8ywktRGSsodnpRpOY1si
	+tdHrdINegjjKs6VCN+HzkVzF7cUr4JJBSbazghXXK1FS+SXd28oL5lDvhbduY8S7OuVMufRJL9
	DkJ3WfzcXuFWSBZC88lHLIK8nIZfx1NM1Mtq5Egsydo5Y6fMiI67+KJbe9v3ReenEAdwe/o6Ntc
	QMiuho1v+thXeLgsCo724y3jrF0HramOVKcyEivC9jFJAjT6Hmhwbu8AYcJfC/LDpQyXzCWzlrL
	t8vlRwfn+ki8/bDJfAgLC0qZQ7NQk/eeZfbjW8Sjxw2WbbVLqT29zT8FJQdEprqb9tqZYYIxuRG
	HDIIaI0yn+qKP0PB3vaD2YdRAu7iab4RVZTYx7dIh7Qt8Yiyo/wfyXMD/Q==
X-Received: by 2002:a05:600c:83ca:b0:4a1:9661:14b5 with SMTP id 5b1f17b1804b1-4bb888176eamr672975675e9.29.1796001002223;
        Sun, 29 Nov 2026 17:10:02 -0800 (PST)
Received: from [192.168.1.11] ([31.94.68.154])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110c3csm58781052f8f.36.2026.11.29.17.09.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 17:10:00 -0800 (PST)
Message-ID: <14ea78a6-3ada-47ef-bf94-b69789093e49@gmail.com>
Date: Mon, 30 Nov 2026 01:09:57 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
Cc: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Mario Limonciello <mario.limonciello@amd.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Richard Lane <richardlanedev@gmail.com>
From: Richard Lane <richardlanedev@gmail.com>
Subject: [PATCH v5 1/3] drm/amdgpu: use pitch and surface offset for GMC v7/v8
 fb size
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

gmc_v7_0_get_vbios_fb_size() and gmc_v8_0_get_vbios_fb_size() currently
calculate the pre-OS framebuffer reservation as VIEWPORT_WIDTH *
VIEWPORT_HEIGHT * 4, assuming the scanout stride matches the viewport
width and that the surface starts at offset 0 of VRAM.

On Apple Retina iMacs, EFI initializes a single-tile viewport at boot
but allocates a full-panel stride surface in mmGRPH_PITCH and places
mmGRPH_PRIMARY_SURFACE_ADDRESS at an offset (e.g. 0x300000) from
vram_start. Reserving only VIEWPORT_WIDTH * VIEWPORT_HEIGHT * 4 bytes
allows permanent TTM driver BOs to overlap the active scanout and
corrupt the boot splash screen.

Calculate the reservation size using mmGRPH_PITCH instead of
VIEWPORT_WIDTH and add the mmGRPH_PRIMARY_SURFACE_ADDRESS offset from
vram_start so the full active pre-OS scanout region is preserved.

Signed-off-by: Richard Lane <richardlanedev@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/gmc_v7_0.c | 8 +++++---
 drivers/gpu/drm/amd/amdgpu/gmc_v8_0.c | 8 +++++---
 2 files changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gmc_v7_0.c b/drivers/gpu/drm/amd/amdgpu/gmc_v7_0.c
index c09f5153679e..00704dbfc1bb 100644
--- a/drivers/gpu/drm/amd/amdgpu/gmc_v7_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gmc_v7_0.c
@@ -929,9 +929,11 @@ static unsigned int gmc_v7_0_get_vbios_fb_size(struct amdgpu_device *adev)
 	} else {
 		u32 viewport = RREG32(mmVIEWPORT_SIZE);
 
-		size = (REG_GET_FIELD(viewport, VIEWPORT_SIZE, VIEWPORT_HEIGHT) *
-			REG_GET_FIELD(viewport, VIEWPORT_SIZE, VIEWPORT_WIDTH) *
-			4);
+		size = REG_GET_FIELD(viewport, VIEWPORT_SIZE, VIEWPORT_HEIGHT) *
+		       RREG32(mmGRPH_PITCH) * 4;
+		if (size)
+			size += RREG32(mmGRPH_PRIMARY_SURFACE_ADDRESS) -
+				lower_32_bits(adev->gmc.vram_start);
 	}
 
 	return size;
diff --git a/drivers/gpu/drm/amd/amdgpu/gmc_v8_0.c b/drivers/gpu/drm/amd/amdgpu/gmc_v8_0.c
index 15592027e7c0..a64a3cc07858 100644
--- a/drivers/gpu/drm/amd/amdgpu/gmc_v8_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gmc_v8_0.c
@@ -1037,9 +1037,11 @@ static unsigned int gmc_v8_0_get_vbios_fb_size(struct amdgpu_device *adev)
 	} else {
 		u32 viewport = RREG32(mmVIEWPORT_SIZE);
 
-		size = (REG_GET_FIELD(viewport, VIEWPORT_SIZE, VIEWPORT_HEIGHT) *
-			REG_GET_FIELD(viewport, VIEWPORT_SIZE, VIEWPORT_WIDTH) *
-			4);
+		size = REG_GET_FIELD(viewport, VIEWPORT_SIZE, VIEWPORT_HEIGHT) *
+		       RREG32(mmGRPH_PITCH) * 4;
+		if (size)
+			size += RREG32(mmGRPH_PRIMARY_SURFACE_ADDRESS) -
+				lower_32_bits(adev->gmc.vram_start);
 	}
 
 	return size;
-- 
2.55.0
