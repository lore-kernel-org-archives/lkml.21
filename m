Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798524753;
	b=HQE/bNoTr/6LPRJ4RxdcFiqtoJVBgrgCnWMVgOQiE80AKOfoUBbX20BoGJT652vMClag
	 EmUJEujcbLxqKNegdEtsnhPlWF8yPLD/bQ2RY7TjVMtbBTd4m8Jc29E4hJCnFdtQ1uy1w
	 MauCRzfUZ0BR0+jzjUNizJAnaGFeernAkvtJic/kKXJYYnjyzpPPWRqoF0SphgfgvdTXs
	 b8EH9ea9Y1kKdjieucz6ZXcgZWCCYXJ5ndSXEZMgLzO3OVvrtB4obMYR1y/7voVe06ouq
	 W+dyRWdVFkpo+JEpJxaXgcQx8sMjicvLTmtZqDl4KPV891G7RKxYgerNM6PZ/LjM0/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798524753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tiw9+IT7zRKYcHPLQFCJ8AABHJevurQmSdvqephov7Q=;
	b=ukly0oqUOlNTiQyGZd5tcTBc6A0KxXVmhVHK/zsFsGZTD4Zoyh1iDz5CcpdJjmGgrSc+
	 YLLngDfRydHzfRj+Ewtt7vNlPQMsYRyctEQVyIwckXMKYPUUpV97eyzdzOS6QnsK95m+B
	 1xoYezMcp5/OOjtL9v69SV30fzraY0WzJkFXBv09BhDu6RqPAZLDe5SYlcit/lhU+wu/U
	 cuTjClaAfLa0VwYrpN5SiGFfEnahIzhFaUswKQJy0wEv6kz+9nKDQRLdaj8cs5gySePPo
	 gXvMMnwdiriwsnP3TbHMQQHkFRwB4z9Ow+50ctcyCa57p5aiziMy01gXMHPvfPK8cjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y8H3Ctge;
	arc=none smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDACB606A683
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:12:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDACB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y8H3Ctge
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-582f369f7fcso3184663b6e.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:12:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798524752; x=1799129552; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tiw9+IT7zRKYcHPLQFCJ8AABHJevurQmSdvqephov7Q=;
        b=Y8H3CtgejYRJaIfqbgaFAWLvVbccD3bWWjZfDfiBpDGtIyP2ZqP8up/8spGHazJ8k8
         gfeyLaG9AOvxqNFoGWuGE8g7rQT6Y9t59/OMkgM74cVBBw54e0plauL+ytFKJ8w9KIt4
         RY11oiXtFU2EGGl7wcxj1umvqmnwpP9SpQahza+eECc2yWs+gAPHvzgIdvnQq/rJ3SVi
         z7Wezy57cXgpjo7ePM+bb+mSoasQMJme2hrJnYsqg4iCGuHHcFh0VEwgJrPRmml6Tehv
         dVFlQLJIsFdVRhj2rHWDKhXlz7NdWA7eEBUsq0pUKoKzd1icjJVZ8UyM/V9iM/Q5uCEb
         ESyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798524752; x=1799129552;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tiw9+IT7zRKYcHPLQFCJ8AABHJevurQmSdvqephov7Q=;
        b=FAONHtHQfIImgi55H+/Q7lycqnS5wARw826YqtH7C3GQEnM1lv4j1TIhaMaibJK3YN
         avpijTOTTpXFM7n6crx8znwqyPuZv/q+xxES/LNNsJhyBTlhbLorUhe7sV9anS2hM0zh
         kHZdEVC/mrCs5/uZY9PtxAHph3Zik1BEwo1k84UqoFkAN+6pMq9PwESOZ+k2r6CYIybF
         Rb49HZpb6byZ8r50hwCoSkIdSVNgkBNcFSQuQEn17rZDS7K2rJEyItfDloIgWvGpykRT
         Nr32rkdJsirGQNrso1Idl/Q3rn5j2W/i/wwZTupW7lcY5TdinWA1AsHRGV9JfJQon35r
         g54A==
X-Forwarded-Encrypted: i=1; AL+hErHbA578Ghff6GEMv3i/fPD3cs5FPm138FzxKKKlPQrZTSVFpnakxKplhyFlu4Rm7eBzHrKhGz4RyPexNqE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHI1CyDFr6j1sEAl+b7waH7ii5rLCOsVtx7UnmOa/PbwJvyfz0B
	K26Qaa90Vc2SUmZuVNETDVwT34KlJhSnKDU+1My92Mb7IZkr9wrm66XF
X-Gm-Gg: AZFdTZeN22S1BzdGlDOcjZ12aSOIuMxR2Y/p8M0Y205eDF8VnmnYKvYb3BnFl8F5bDv
	rEZ2Ql72xguaqhxuttU8XrlbDN20Y9RqfT5on613lK+L5mp6ZP3UI7mgd1xWWRKf6HkSaUkhoG+
	ZyN1DO4VdFuCxSd4kNXvsvJvrKiP0lqo/Z6lZATbLYiRKb/0Si+20e5aoAPzC18Fey+yjWe+LZh
	rkPjPjwz9Xlucqhzaruge4PYJeil6ZIY6QyFJXxlEk7UilC9udXFUmcvXYlosBO5gYqiQM1CL9r
	uR6qOOg7NeR4uzIsMwxH2/v2vvDSedaI8BWET75sOj2Vdndn1lzbKiUMp0MPV5OqZMvYCE1khtB
	mDMETIXsAi5vMB4cn7H55I60a3GbhYvs3Xc87xhPrKaIXgLloJt+aS9gHHmJ+7KcHhDIk9cDyzU
	K/xGGONhGnnRv6vj0i24NKFnh0dzKw1+a5VmhYsMCwLx0gTP7McYmRSfvjSsgGr4BqMlxEXf0eg
	GDk8qCJ46vK0L+gXr8ocgW1Qu0NZ+WVSzPwTBP8iKZWeZTN5jEgnzO/7tjysiz0wUKQla78czHO
	tToRsg90KTDbhz3ENGDH1Ro0GqZMcrOM8/MLakZNiBn9q0gummL3JDziPvi6KxD5TOoT/jNanuu
	R5de5FLnroqKlfT4hVOB+m4Zsj3bwi7l84heKhS6d1VgYx5MIef0m/XClLSouESRdhTxaG8kG1W
	xa+158nLmihTCl
X-Received: by 2002:a05:6808:23c8:b0:586:59a8:f46b with SMTP id 5614622812f47-589a4a6b938mr19052931b6e.42.1798524751933;
        Mon, 28 Dec 2026 22:12:31 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58565cad355sm20861218b6e.5.2026.12.28.22.12.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:12:31 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Harry Wentland <harry.wentland@amd.com>,
	Leo Li <sunpeng.li@amd.com>,
	Kenneth Feng <kenneth.feng@amd.com>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rodrigo Siqueira <siqueira@igalia.com>,
	Hawking Zhang <Hawking.Zhang@amd.com>,
	Le Ma <le.ma@amd.com>,
	Tim Huang <tim.huang@amd.com>,
	"Jesse.zhang@amd.com" <Jesse.zhang@amd.com>,
	Lijo Lazar <lijo.lazar@amd.com>,
	Mangesh Gadre <Mangesh.Gadre@amd.com>,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 1/4] drm/amdgpu: Remove the gfx sysfs files on init errors
Date: Tue, 29 Dec 2026 06:11:47 +0000
Message-ID: <20261229061219.3917775-7-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229061219.3917775-6-oss.patchbox@gmail.com>
References: <20261229061219.3917775-6-oss.patchbox@gmail.com>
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

When amdgpu_gfx_sysfs_init() fails, the sw_init of the gfx block fails as
well. Its sw_fini is then skipped, so the files that were already created
stay on the PCI device after the failed probe.

Remove all of them on error. Removing a file that does not exist is
harmless.

Fixes: 98a54e88e87f ("drm/amdgpu: add sysfs node for compute partition mode")
Fixes: 6c8d1f4b042e ("drm/amdgpu: Add sysfs interface for gc reset mask")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
index 0ae6e990c310..035982c7ed98 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
@@ -2336,7 +2336,7 @@ int amdgpu_gfx_sysfs_init(struct amdgpu_device *adev)
 	r = amdgpu_gfx_sysfs_xcp_init(adev);
 	if (r) {
 		dev_err(adev->dev, "failed to create xcp sysfs files");
-		return r;
+		goto err;
 	}
 
 	r = amdgpu_gfx_sysfs_isolation_shader_init(adev);
@@ -2344,9 +2344,15 @@ int amdgpu_gfx_sysfs_init(struct amdgpu_device *adev)
 		dev_err(adev->dev, "failed to create isolation sysfs files");
 
 	r = amdgpu_gfx_sysfs_reset_mask_init(adev);
-	if (r)
+	if (r) {
 		dev_err(adev->dev, "failed to create reset mask sysfs files");
+		goto err;
+	}
+
+	return 0;
 
+err:
+	amdgpu_gfx_sysfs_fini(adev);
 	return r;
 }
 
-- 
2.56.1

