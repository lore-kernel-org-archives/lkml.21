Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580208;
	b=LzAmKlafmIAGPvrS81mhib4JuZudI6oYtx/LQtGkvWPYf/cQmw2wcM+MvG7dRVfZ+Pro
	 /IecuBPR4RoMBs2ucEF9pod3ZOx3XEklcMX9U+5rZCSUMbxRlEVmj560P4theEzP7spr+
	 +ULqkV2sv3dMo9cyVtByw2su5CCaxu+qTHWZ8iwfeFWpVaCLNLZZChFPGrKuOZ7FnQ71q
	 3jdx5zKAfqsUiUz9V0mlcaKgmvZRqgOYfRis98RSf6m7Zf7KjUZ3u6J2CMgPwby8l2E5/
	 GCP16tLBoDz4NCpuISVUmfBJ9+nzHe3L1AoeoQ37VOEwXhdH0IgxlWGksVHDlU18ksg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=HzGSxFBbkN1FGjbRbuYaBDFDGIl8kHHUEfPL05mXQ90=;
	b=pR95jLHVHgQt1hrqquR+GvEFZ5IKHogWVvODNSa3Xdta8tWRvJAqKJgLQnAI8P1+91Rn
	 WRk3Wqb8RaN8DxsXkKoMFMVrq10NOLWtrv4O8MMGzubTehOujfu38PDRYWdeuczOKv91Y
	 A+jt8KJkQoplGQbsF+gMq8yQfuqkWelGbsF5nsMfGrSSYf6xdW+xdEQUGNuo7cP5IwThx
	 vxzBAI0bdlwMPiAVuEaZucROhbrmW3nbumZY2fwRrC+taQdtEvo6a3ikhgMxPDG3ePp8P
	 7ZChtJsrMH9b65tNMcHgjVRI+Uy0sYmszGPvrZ31YJXWFxW92oBVekab2lhuq4KA2SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UUsjxPLn;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58E4C606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:50:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58E4C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UUsjxPLn
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so13873165e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:50:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797580207; x=1798185007; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HzGSxFBbkN1FGjbRbuYaBDFDGIl8kHHUEfPL05mXQ90=;
        b=UUsjxPLn5lSDoYOoAXUdUCmWLwWjP8p0p5ZW8xNhC6G2zhssiP1ZtprPy8eeiO5b1e
         fwta7oADtG0F/GnlQwNqLw5neyIjupQPNrSmbO4aIl19Rlk5Wo7Rcgo3+CbvhtsQVL6x
         B7IK9NrpufGxaGoDTaz8PnrKxje3UFL1nk0e9kZx0H9XofZcv1xlVxB/bhxzQhS0rGFx
         QaX+0H7gT7eRTrUPvVG6yDYxdloSq/xSbmoaU86P3FBSJwXZ+h2b5CwXVRguBt9gBNjQ
         EUADsTjIsCw4ZGrmzLt29emhGp1uvgnzBCTuPTo+MI1InvbC3bO6jPf2r6EtX022jQog
         20Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797580207; x=1798185007;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HzGSxFBbkN1FGjbRbuYaBDFDGIl8kHHUEfPL05mXQ90=;
        b=WWq2j+iFmWVqmOOfg7RT/RravsvW82h6g/fqq4kpbg1XglSOvfZBHRYo/na9hVBIzc
         6YqEsF/va9QiguNngiggIQ3QxoFAWiXx4wt7BunNBqU2zAcOUc5qIaZMvebFB3JuG7yj
         RmYsMvynBTFs1UwAJhU63iM/LrZoGnFYMgUtnI81/hN7x74pPqn3qIJiRvRxFEeKQPn1
         yBn2JpuNbvg1ILkNOm0DHF0XkdR9m/jUvbrh+0ub37oSIiDBFuYuonEF6aKFLNLRPc0o
         nkqZ0r6Narl0QMpf9veg22pqQMyW1YxlFxCLDVuQjP1+xx3lfsU06bCAsBXvZ669+HG4
         7jnA==
X-Forwarded-Encrypted: i=1; AL+hErHPRtpLf1H3MZ7x5q3JrFlMYsiTkbYKtBSJJIJwJLM8kiJ6ySSoq9PClPyKT/9N7JrZeXBdkEStsVXfM0U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSwAOnnKMCHlAQMKUXzmzgfjcTOyVobmvzViU6yvRAGKOcvaGy
	jgs7pKJLFycEWrUDZw+L1vufv4lKMRbV4CnwlekHDmQEzsrVLbW76Jij
X-Gm-Gg: AZFdTZfqCwo4+PGamoGLPFKU6u93A0p112kmLBGgL978PhmxPt8gSJwT/pwplUT5oHD
	JbyneBfZDLFKaOQekdSM4FrJ8GWK/4FiPx00mFePxUmnfVCrNup2rv5rBbsCRb/RbY+hgAWUOPR
	O+29MFE1leHZUNsqayLoGdOfR4uukt2ITN/LtJkWI+3w8v+6QooRR6qcsu1HP612erHu65007QU
	AYu1I4QOX/N8gdCKRI0zxE4XtK9p6qBt8GcMYcvyQgxgOgtr6DtwhJEEY2ni+ebl1Mc7fk1o7ki
	4wPiPQnPo7UUsSWF2iTLvkdL/zVwQ9fViQR7l69xevhyeMU19ptzSXfzodJjJJl46jVEewR+n2L
	En6Ozt/ze4+ALUMyczb3Zwl2JqD39feG8nzJl5oesCwTqrfIV5DzDdYVjp3lAxc2H16GQN8gUYO
	qWNzX/Dq4MMQuJhsEQS6gCD5d+EL1PwkCuYWEMRDxFZi013aC/2QJxB1MXnnCg8mlyQ0m6hqzqJ
	XE3mqVZlgYzIFBa3eyVELPRPwjme7zvYppO2ZVRZaVZosmbW1tQcdUxubj2vPTk1dEJ+ESIud24
	jeZ3jq+uptwBlUe0/Xy+pMpdG1Y+0VCNfzWghbkZgpNEnqOgy4dAkQt4imY=
X-Received: by 2002:a05:600d:82e7:b0:4bd:8377:c249 with SMTP id 5b1f17b1804b1-4bd9df4bc21mr85333685e9.3.1797580206434;
        Thu, 17 Dec 2026 23:50:06 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0ebf1e36sm7686732f8f.59.2026.12.17.23.50.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:50:04 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, 
 Matheus Alves de Almeida <matheus.aalmeida@inf.ufrgs.br>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20260928005301.367977-1-matheus.aalmeida@inf.ufrgs.br>
References: <20260928005301.367977-1-matheus.aalmeida@inf.ufrgs.br>
Subject: Re: [PATCH 0/5] drm/vkms: support more formats and fix RGB565
 regression
Message-Id: <179758020148.36158.12732154210770195172.b4-ty@b4>
Date: Fri, 18 Dec 2026 08:50:01 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2


On Sun, 27 Sep 2026 21:52:56 -0300, Matheus Alves de Almeida wrote:
> This series adds support for RGB332, BGR233 and BGR565 writeback. This
> is done with new helpers added to make conversion easier. It also fixes
> a regression in the RGB565 write conversion.
> 
> The argb_u16_to_RGB565() code currently truncates the resulting
> channels. This behavior was originally fixed by commit
> ab87f558dcfb ("drm/vkms: Fix RGB565 pixel conversion"),
> but the fix was lost during a refactor in commit
> cc4fd2934d41 ("drm/vkms: Isolate writeback pixel conversion functions").
> The rounding behavior has been restored using the new
> argb_u16_to_channels() helper.
> 
> [...]

Applied, thanks!

[1/5] drm/vkms: make argb_u16_to_RGB565 round resulting values
      commit: 13d8b253a89980e07832ef5ed8e732ce19728c53
[2/5] drm/vkms: support BGR565 writeback
      commit: 05ec9ff2167ec18724ba25f676d694b7d93e112f
[3/5] drm/vkms: add a helper for channel to argb_u16 conversion
      commit: 3d50b0358bb1859f5304b6f3312a546b03ee28eb
[4/5] drm/vkms: add support for RGB332
      commit: b0cd7e941cd47b68f8da39eca831b9df73055c7e
[5/5] drm/vkms: add support for BGR233
      commit: 9d3951739d71e676a1be144df83b6e3fcb6ef78a

Best regards,
-- 
Oarora Etimis <oaroraetimis@gmail.com>

