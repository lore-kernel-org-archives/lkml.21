Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425869;
	b=2zZAY5KmrVOOYrfVBlX0yq2zq9ClP6OLRuBabjIo2lX04gFnndv3iAYNyvP1se9bmj0L
	 44IpOPe6PNUklZFMa1mpAD6ucKqivnbYYKf4X0Z9eFUVTfLeHd3Gns2BaGvlVYoTge7sy
	 r+eFxAmUBsGn5UY65NugS5M4MwvHTl9X7EUjWLasjhgdfTfM5oTuwNtzHF7SdCzaoXlys
	 h7dGPc0BQrocMTiqC6ZNvv6tE7LWdwgZSVrelByW/H3rVtKBkwjpQCOgp+gbcyMCm+nIT
	 Z41OuUrZll+/8Vi/b4IJMyHoMsJL0FUOgfiPqf9N4n1zWpjmLrppSwM0CAWgJl4o1ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=17087cS6JwT7XkD2S/naCCIP6L6/tSUCFjPJ+HZsHAg=;
	b=WSX/GbfXdeFyFNwTBsPLWcpT0p6KegL4mYil7BcIc8NoiMFDNwaXJ2vNzV95jIbIzSeZ
	 Q/vHzTabYaPSz3hAbajnUzXtTWdHvrIX9Cq0BOaRxG742zT9yHrUNhB9aQAJO8qGpkTmf
	 b4YaLgN5J5lN4KIwpraJHQrsJBNMhk1H5N94f5FmqvLmiujV2zndqaBEzBSbB+jsym34v
	 WM4Ja0qW2aB/yE0m7e5g4nSpHhTSut1C1XgLijBTHBa2JRzeGMyQeZWEOGbqQg0AwBgNM
	 bDruw5TIE61IfIo9pT6sAFxWYrFRw/ssVacTrn/HlUKaMTtPyh/D7XsJlUNUopqqbiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ioQD7B2w;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B1D2606A33D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 23:11:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B1D2606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ioQD7B2w
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so885061f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 15:11:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796425867; x=1797030667; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=17087cS6JwT7XkD2S/naCCIP6L6/tSUCFjPJ+HZsHAg=;
        b=ioQD7B2w8ndlqD2X1QJw2836mUgD/TT52MMcLPC6cL6D8ugLWs1jdGZMw0tK4DWKI3
         Z30L+hxTnUsXaIQHdvMk6D7r1Bfr3bVhWiUSF+NukKnzMrERGrwEERFMI+Ac+EvTIuJm
         GwwHKsdZeadHhdM2GDnfmRFfwKSwun7iXGZ5Jx3JN++436kSgthW6bNrL9D/cjkL197q
         8bwxz3vcV2m+fvD0jyXYwiTPs7bl/ibcepya5rYUghqUEAMfS2WPclYK5yKuaWwk2mTI
         Ilcnjf6eoYGsN0RB2DJylJ1Bm2L+jbrxJIYBMg2irMGlL24jtby7/YhN2oFaWDcVH8+0
         bK7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796425867; x=1797030667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=17087cS6JwT7XkD2S/naCCIP6L6/tSUCFjPJ+HZsHAg=;
        b=zCkAltXMcTBCQIWI1ra+NYxlmKiMVKO9ZbyLOMcdyI0USElspwVaYFKqSjxZHFaAwL
         gjaz4wQQnD45HBX0wTsEh7nmc/jo+P6xESMnxMYCKz1IMsBxFjVBnpN7eXv9gGcowAyv
         1AcB/6Pxcrq25SKWCp09qCD8q+H6DdhLWudaWVeIurrPwgok6IKuV+Fw6E/ANvAIpXmf
         P0ABHkD0sFEM30rrYZ39mZP+teImAsNGvC48qgWPcwsIiTpwd0tlVO3mXK/c2lXHxrca
         51589gP42EMzN+9jbexYzgtfsvrH3OUTV5s7o8Xf7e/GGPLs9HN9a/MxA95IyBfvTb0/
         EWBw==
X-Forwarded-Encrypted: i=1; AL+hErHHZcn+S8Xu4g5I1gkYRLs5iZ7yy8HFqo+rwo+HqnnjZf7cW34iSW9oe4buQVepGuVRv4+2CN7FvSB7zIU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDbm8lGj8+3DEMSfLXxG4W2cPUISjpcNF24iBYD8urJSGgoQCi
	Vbb54XwODXXc+rbmYdVMIvomX6Vsq+SrTJCRe4m7yjZQfN6XL6MYMxk4
X-Gm-Gg: AZFdTZfy/f28DQIMObRqf0o9f1S7rqR72t45zwW89AYWdW80ppUq9CPkCsSssattILD
	ynnefGk+G+Ga0fQ1LQuuryzYTrj37kakZPQyhdy+vubFOMGwcz3B+avHtbUhJTZvyrh4cu3AEkN
	wHybkfw2AYocs/SMXM2Tqn+47+Oln3NOwNbUW6wc7HfToMpG7w2XKeOerMvQRUs5cVlziLWemX5
	YjprgQ4RHRpB0ty+yZleyuFqdPXYML8YNgpXnWJlV3KRQTbh6WKBT2btMO/xAxfTt4EIa10wDzh
	M8TUJsAa8AQtqh5Dwzw5iMgjT7yPu/rTD+SEKs3Q1Ovyv9sspR+NR2oE/NrNj67HuTv0tdcIOmX
	liojWFrDP0F11lye4Zkxpt11EcRe7YueQZVAiMUGwS3NsRrDgBztB++GO5fbw1jn/3N3csHNqOS
	9nytvH8/KwCFseto6fscZVsXQLg9BrxWkQY15ZJD8+KHb5v9d7MpOwY1vMr5aAihoycU+OVEibH
	CIRxEtOCLw54sSlh59d+B6FEJgPpV5XT8shGCicdW4xzMgvXs42f9oXOiRtjsv6FTQcbNHE/Grl
	Zm8gO1suGCDiQGJlsg3gbir1yxt7M+3mlmuzBXrIzP9BRbh1xidp34ubSABmRQNnMC6SeFtDiyM
	=
X-Received: by 2002:a05:6000:3113:b0:4c0:a100:dc7f with SMTP id ffacd0b85a97d-4d1ea4b3bafmr6740097f8f.43.1796425867515;
        Fri, 04 Dec 2026 15:11:07 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0c9sm7707857f8f.28.2026.12.04.15.11.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:11:06 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 2/2] drm/msm/gem: use guard(gem_lock) in has_vma()
Date: Sat,  5 Dec 2026 02:10:58 +0300
Message-ID: <20261204231058.699120-3-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204231058.699120-1-vlwwwwww@gmail.com>
References: <20261204231058.699120-1-vlwwwwww@gmail.com>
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

Convert has_vma() from explicit msm_gem_lock()/msm_gem_unlock() to
guard(gem_lock)(obj) to match the rest of msm_gem.c while keeping the
preceding fix easy to backport to stable trees without guard(gem_lock).

Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 drivers/gpu/drm/msm/msm_gem.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gem.c b/drivers/gpu/drm/msm/msm_gem.c
index aac5926fb..06b8bc44b 100644
--- a/drivers/gpu/drm/msm/msm_gem.c
+++ b/drivers/gpu/drm/msm/msm_gem.c
@@ -57,10 +57,10 @@ static bool has_vma(struct drm_gem_object *obj, struct drm_gpuvm *vm)
 {
 	struct drm_gpuvm_bo *vm_bo;
 
-	msm_gem_lock(obj);
+	guard(gem_lock)(obj);
+
 	vm_bo = drm_gpuvm_bo_find(vm, obj);
 	drm_gpuvm_bo_put(vm_bo);
-	msm_gem_unlock(obj);
 
 	return !!vm_bo;
 }
-- 
2.43.0

