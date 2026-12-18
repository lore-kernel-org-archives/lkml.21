Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578949;
	b=Uwq4gm1qYMXNl7BYIZbbTzdeVAcVzaFg101Aa2VQDoEpnJXaX8BZ5ioxSctDzhjWgJ8C
	 IPpU89E90yPSBjJT6/k5Q12M2qnDWsmyu73GgCUPUSFcUYlQCs1UQSYddMf502HJ8LgzD
	 khnBoyNUWZEhlfeJsFmDSF8Ia23JLnFiT2hMH55zDDhYFpsdzLAft+q5LZBmYm/lFmb4k
	 VGHjFFlN3ba0QsV8AbZGhv7Pd+P38rMKiy9XOtNr6sNUIkborLzOPGLn9LOE847M0vYDT
	 iUVSBRPa8lMLXNMCf4kTjVM3L8uSFjYKNppUyWHjhcWQ8lh30Q4KsdqAIrgWwHHxafg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=LrOgVgoxFA0r65IS6982tSoTF4fW7SWBmXP0rXosxkM=;
	b=UYajb+7ccE2c8yXFa2al/BAiI1wwvnnmgeCHiW7AXU2OA+7B7E+XurTmYwkIzIcUpzoc
	 bWH5Cd5mIZWUAJ1y0AsjjgwJaOYPB2M35aLyJoIh+X64IS594qgiS6n5Dhm6tEo2DquK7
	 eNYvdNzGd+YjGglM18tUQblIOSsFytKnLaLUDKMT3jKt/ppOjaR9eHmUKW9tXagIXJrFR
	 MGtNZZgHbMi2XNOWgGxVgAOxeBcU3XYhWE4o5PSC4LwoJ91pPUaCPwPoIulpakAkH0eyv
	 g7fNyIF3R76R5Sj1EbuIccMIs7+NeuOBLISH0zDUt42fvkLvxsOaXUT1LuLdNs3MaNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JvkOCi+D;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B410E606A339
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:29:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B410E606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JvkOCi+D
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so947744f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:29:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797578947; x=1798183747; darn=vger.kernel.org;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LrOgVgoxFA0r65IS6982tSoTF4fW7SWBmXP0rXosxkM=;
        b=JvkOCi+DRpzxKcO8nH1eaei8f3VJgPvOfTOWPMn9yuU7Pq1CPnia4A+TIKA/NN/Sv+
         27xO+a4Yx2qB6AI2fW7U9fheqeJK9cDuK0zNY7r29NEZiYtmV9U2sceI+Zj6YkrfZL8l
         USwj1DSJpuOpLcEJriOU5wkQqhIupxbrUHQn20H/rge84zQX2lvGygL8zmwOorsqtua2
         JZ0CAW2uKZNgArkwSKlHdAtW7O4oc8EkMifaURN8ttm3K4HW0G3j/iVtOtYzXA4F5mme
         BhMt70b1TVdqAlme5tD1ydJxg+nQQFgNMxlj54oHyiV7fNb4SUTHBPALP3aQvNvW/twz
         sTRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578947; x=1798183747;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LrOgVgoxFA0r65IS6982tSoTF4fW7SWBmXP0rXosxkM=;
        b=NFUujPuTh9SIjsISJEGLORXW5Yk93Ub06pTON931m3nqS0nRQMQX5YZpWmmdPavb4B
         CimP6OiCFI+by1Z9z8+wpb/v7yLdA/3ARjXhlfCI/8xvmN9SjPhERFj5+84zWeExg2sG
         +yGpixFvbLtuayAmGc2jW/lDNeE8Qm3/CWyYOYCOaxV4F8jsvAJJIvVXaw7/M+Skj90W
         +UooISjfx4rl8mfhcKEwWkpRzX91/VkaNBu6XT7Sz3PMp+xCypMJksvWZCAQglQnU4lr
         mwZY1k0zpDABJUtcpdOaPb37B3/UTmRRzkagXzsPmoFKIrodvL8893Lzb21VNwtI+Fzv
         EMkQ==
X-Forwarded-Encrypted: i=1; AL+hErEV5z9Wd7y+PNWkc0uvMU+OICKQwXiZz/QvSXc7uINtLsvRLYXTyWe+eSQwdYr5Udndmuwy5tsyoGMvkUM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLSoZnaOzruItRZW3rdaUMhVVHsHxYK+P8vH+3JnjBW5w+U6Rf
	+W/q6ag4Mmrc5Il64Tw2Itj2z0sn9uwsFqGl2rIsyKQ3QUZ3kJGPHfmm
X-Gm-Gg: AZFdTZdWeIoZewwOv8blljnUO5sIz+0sbTFA0iQEVUWDFLf+AHA4FqHHiuwr/kpOHwO
	lnA80x+KPgmPZQRC0XEyQYzqKjIBSpOH2RyNc6I8S01ft4nd5/Zek9wObVlBlNITbKk7PlvIWa6
	G7e4AMR50WGyJ8G7vN/CzxqT08jA+LKZcvpjyjEF/Zl0IO74pMo3Gk+wt8bki5Fea54x89rxGcY
	4H6EinbNdE8vj7x307Rz9cEBEREcPTtGjEfXTyEstPPqSAY0T9wnWjJ0pqYFrWnBHclNFEpHhvf
	twJ/NYTrCyIDyz0xaykBSUe4i1iY1k9P+qJ3Je5fVmd6Wrj/clIJ9s4BELmbbJAg5Oq9kkR8l0e
	jzp86vnPwwWZlYy88TTrZCjYSnjHpajWCONbudjRbwZKvxdyMjZrdyY5ogGZTPj5QVXRpuON0kg
	do1LVnFDGkIVjFJjAX8949OyfNjZ2jeVpZWR6i0lPh20vCdfmbwEsb4lQZ9hzhTFwWMMAUeTKeN
	R7pcsOXvkohTE95FC3dtAIq+9OcWivzNdkEG0BkGENrFKmKQoKkNnScGgRXDi81wQe22o2glvlc
	ObaXTYwg5L1Wl2gVcV1rTRAPgtzjR+PVTl3iBTfci7csskl9JfeqWlXa2rVJRWCDlCr28ioWayo
	=
X-Received: by 2002:a05:6000:420d:b0:4ec:5562:2025 with SMTP id ffacd0b85a97d-4ec55622139mr7049522f8f.44.1797578946794;
        Thu, 17 Dec 2026 23:29:06 -0800 (PST)
Received: from ArchOarora ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c32805bsm17315382f8f.41.2026.12.17.23.29.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:29:06 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Matheus Alves de Almeida <matheus.aalmeida@inf.ufrgs.br>
Cc: Louis Chauvet <louis.chauvet@bootlin.com>,
	Haneen Mohammed <hamohammed.sa@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Melissa Wen <melissa.srw@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/5] drm/vkms: support more formats and fix RGB565 regression
Date: Fri, 18 Dec 2026 08:28:59 +0100
Message-ID: <ayTgs8MUHsUdARf5@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260928005301.367977-1-matheus.aalmeida@inf.ufrgs.br>
References: <20260928005301.367977-1-matheus.aalmeida@inf.ufrgs.br>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Sun, Sep 27, 2026 at 09:52:56PM -0300, Matheus Alves de Almeida wrote:
> Hi,
> 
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
> Matheus Alves de Almeida (5):
>   drm/vkms: make argb_u16_to_RGB565 round resulting values
>   drm/vkms: support BGR565 writeback
>   drm/vkms: add a helper for channel to argb_u16 conversion
>   drm/vkms: add support for RGB332
>   drm/vkms: add support for BGR233
> 
>  drivers/gpu/drm/vkms/vkms_formats.c   | 136 ++++++++++++++++++++------
>  drivers/gpu/drm/vkms/vkms_plane.c     |   2 +
>  drivers/gpu/drm/vkms/vkms_writeback.c |   5 +-
>  3 files changed, 112 insertions(+), 31 deletions(-)
> 
> -- 
> 2.43.0
> 

Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
