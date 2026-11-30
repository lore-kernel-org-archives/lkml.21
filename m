Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027932;
	b=b+SRdHKhaGMF0eiKkFtGAsRFONS1x0+p4iEgNcB5RUOy33qc5x/QAqtuFdHiB9+9Qp5P
	 /Lc7rUNmXLWdU6kxaRR/bL+Uckz2EPqkmsDR7N+Ap38itKuuWjJPQzoAD1NpRE+ehbr1k
	 MLqRdMWPyOt/mnCAlXEEWFaGcwUa88vzlEVzdqBq2CESDEeeE+ms54qqdKYEPj4LGC93u
	 CiAYb064jY3gj8xA5dRQOFhJ7fnPX2Rqk7KF33C4JosC6c8oSUtVNRgasuS+zithwr3Ct
	 z8vGOHgqvC1EinyskBxPq9El2JVl4ZRa1/JOJgDzN2+jgXdOd+3WKRaGoaq2x3u61fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=M3wmQX6W3ggklxeQaCZJI+Vm2y+X3346jIWkmnUtM7A=;
	b=dzDME76d6ARFn65zkhKo6Km+WHXNa86Z1BlwdiCdIe7qepJophVYfO/qRnytzRpMVvBD
	 lUrAVfNGQRwSxPJbadNm0sm9KyWIoGCWe+cgev3uri7+B03/gMu1kfN64GckFs5GDAnKd
	 mn6WDHatCJyBj/L7nUk4oZLwHVF6mPH/992dRtz9n/yBcFD4KGl1JsA5dkm06w5l87AvJ
	 7U+YUrWFG6gMWr3LQepR/7JH8rpuWHCIsAjnkIGye8NjVMuoPAzIBEx+rAz8PHSlugaMC
	 t0V2oXuxZ9Qp32/nxnrb0a7YlAXtt1dUEnvYXPUYZWpzlhCi4L2gWe9CTGIXKtj5ocQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 346AF606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:38:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 346AF606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b402824d07so6531651a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:38:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796027925; x=1796632725; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M3wmQX6W3ggklxeQaCZJI+Vm2y+X3346jIWkmnUtM7A=;
        b=P+BgqSF0yLKTFnqa0xdqgCwfabWC7Zc1e83Ww44z4zyKKeyoINBBw/xRrQEPuPeuub
         PA2/GIqLQX/0HVwu0mF0zKG2dNM5WyP37OdbrT5/A/QC92yrl0/0UNaJ6Q6L8iHneShj
         3y5y9G1LkNfxsuF9BrGba9rTdlo64uxxf3AEI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027925; x=1796632725;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M3wmQX6W3ggklxeQaCZJI+Vm2y+X3346jIWkmnUtM7A=;
        b=Ccf9eNsyumeyXPVwtMXC7vlOb8jcYsnVVFt6rf6XxuK/0Iddl1qI/E5WE0r79f6m0k
         tVVoUT/eptVJ1pYBZV+v28eF9sNQso7eP2YLz0CX5yxBVfFJu5hVkXT2ZDk5Ec55yMu3
         GYZh92f+CYpgcDSTlp6pO4Y2QHw8tUEkTC66GEzEZtRiHLffKJe+oLs/CZYkq6EpU2NF
         P2Jwte1AC9gSlBRbv3XDQ6Fvs+RTNo/Gwy9G1L20vaL5kp08Ovqi+Cf+Q3720q7sdjxI
         pqbBdJm/WjQVzKnJctlWdf9CwSC+SYCR+E5egkp3ONgxhNI2aqtsX4qu57q7GRuu5geP
         1M+w==
X-Forwarded-Encrypted: i=1; AL+hErEgINFcJFtxhttvF6Wt62jy72wmGKoYYmdmP2Y4tK1Yw4aEadhLWYrWe95G+vSYsZ0J1b+XrZ5px2QiET4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9uGppNx46rtasflnrMjGy+hJiZIamJCBxRLDKZiG55eFM2zRKH
	ub2tvxTw3YL6hOWzncJaQcLOZ1Vzl//GscFhbjOD7LIjBKFzTGlQYYhVqaBC6Uy2Rg==
X-Gm-Gg: AZFdTZfEYJmRNhTDteW92azqKA36Q6t13w8z6UU4T9DCx8Lj5CnCr0YKqxaC/EBbKnB
	qM3GirI6DKaLLIME/hk0vxVEik4vx3aCCnGfNUXSkDLrASn1Ts3fvsCA/41v5JNRO4rgkaOS55O
	7DMTffAiDw2qMb5nbh9TUiRt/seBykzqgjQW6Dc76VSrSnfDpy36AcI+P8mrnNlpUewSgZ8hZ93
	CewD/xAydJ7geTRq5iNU+FNjzozKPi/ceZ+WccC5ZU8TWEj9pTLtInUoJ5w81LSBKSHnnbysx5L
	kXCO7nrxDG4ej6OGnQrFmnhXyL2rry/xPUypIybgm6qIrj77cb/LONAtfEEb/P1TCsTl5Xx9tBg
	LTs9GtwrsOLNY7xqrKIBp+NqPzXYE8xVsi5EvmdD6wMftKOu17uhRb795XwbyJxpOkxbbH93J/s
	0JeWGehEDFRsdFwXdu4OkLH+Y5vl8Cu15ZAACjleoSP/YEhBWjbAbc9GPP1Y8CawrVtlI3lTqet
	5j8ly+yKQ25IXacBEZcLPJ5CKRQ05o/SukSHPlzGXmbTlYcT0lAM097zDwO3SUfEt9dngcoboeD
	xEw2JZbOs/HLjmRRTbSKocKENbybxDlEX/PJk/JptFW69iCGtODtbeqBprI=
X-Received: by 2002:a17:90a:ec88:b0:3b4:127a:2bb9 with SMTP id 98e67ed59e1d1-3b41c8d9275mr32150891a91.13.1796027925630;
        Mon, 30 Nov 2026 00:38:45 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:243f:5342:2e7:954e])
        by smtp.gmail.com with UTF8SMTPSA id 41be03b00d2f7-cde6cfebdbasm17436353a12.13.2026.11.30.00.38.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:38:45 -0800 (PST)
From: Chen-Yu Tsai <wenst@chromium.org>
To: Liu Ying <victor.liu@nxp.com>, 
 Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>, 
 Lucas Stach <l.stach@pengutronix.de>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej@kernel.org>, Samuel Holland <samuel@sholland.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Chen-Yu Tsai <wenst@chromium.org>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 linux-sunxi@lists.linux.dev, imx@lists.linux.dev, 
 dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20260916033327.3054126-1-wenst@chromium.org>
References: <20260916033327.3054126-1-wenst@chromium.org>
Subject: Re: [PATCH RFT v2 0/5] drm: Add and use
 drm_fb_dma_get_gem_clipped_addr() helper
Message-Id: <179602792025.2912928.9665601046842881869.b4-ty@chromium.org>
Date: Mon, 30 Nov 2026 16:38:40 +0800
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
X-Mailer: b4 0.14.3

On Wed, 16 Sep 2026 11:33:21 +0800, Chen-Yu Tsai wrote:
> This is v2 of my drm_fb_dma_get_gem_clipped_addr() series.
> 
> Changes since v1:
> - Add and use new drm_framebuffer_get_block_offset() helper (Thomas)
> 
> 
> This series adds a helper to retrieve the buffer starting address of a
> "clipped" framebuffer. This contrasts with drm_fb_dma_get_gem_addr(),
> which gives the address of the full buffer.
> 
> [...]

Applied to drm-misc-next in drm-misc, thanks!

[1/5] drm: Split framebuffer pixel offset calculation from drm_fb_dma_get_gem_addr()
      commit: cb35769bb8a68c360f4d4be4055410f44321066e
[2/5] drm/fb-dma-helper: Add drm_fb_dma_get_gem_clipped_addr()
      commit: bd97c3c02f8255ae8fa8383228da8804240bfa2e
[3/5] drm/sun4i: layers: Fix VI buffer address for clipped offsets
      commit: a3146757147e62a0385ec22d3b9006a46f9d888a
[4/5] drm/imx/dc: plane: Switch to drm_fb_dma_get_gem_clipped_addr()
      (no commit info)
[5/5] drm/imx/dcss: plane: Switch to drm_fb_dma_get_gem_clipped_addr()
      (no commit info)

Best regards,
-- 
Chen-Yu Tsai <wenst@chromium.org>

