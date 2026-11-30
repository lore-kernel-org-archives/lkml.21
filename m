Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027932;
	b=bNBYxpbcU8SGGg50W5ZR3pd4B6U3JcfGnnfnpzjr9QdL3oCa6TbGqWG2oTrK1GjyxSWk
	 px6xQ9JbHsWLplqtiaxJBjbrvTuvZZcmTlqXhmSLUjyYgiYi2ZxduC7FFdXovEkY5Y7R3
	 1r1fygLiaBhXv9vBbAj8yMBPXNszjBZa8fm9R1uU9FdXtuLge7dANrAM6a/UZDbBl4wVC
	 izHCFiU8z3VXFi3gt1YwoacxUp3KwvscL1dLGl34eR/NUtjg4XvW8T6rpZyj23D0vFrsV
	 qw7CG5dyTvpNNr9pn+76CRSZaz5tP89DuJESkvJcsUxMMoqFOWfYZ1n2XnD3ml21OKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=q52lyEcwZ5QbollFaTfON3RSizEKj9u+GeA7gWca1+w=;
	b=ELJ4rQIFMberSU3xhTAyCQH4m2NyoDoMZB/wZfd8k8E9odvOfQ5LTrTA1N82YXv9Ss8v
	 f3wawCcf2w10hxKQOYe/QHbOURTxk7u8n1dDGYzmLo0r3u/zX3r4ztjowwFru7n+voQp6
	 FO7701VFqfHlX32samll7zV/lC9gXuewA0yeUtffKLuw90wfzfKaOL+kOw9n39K4RTipB
	 2J7pejF3w7Jv8Zyw6AbrhT05TCBrK5H5jVUAhGgrJYMBCYd/sblOs40n2g/J/mThLogSa
	 xL9lfsyn+0NQEZCqLhWFN/jFwrOPCdibyVI6MYeIVcW/3BOqtSDKs3Qv+AIXwtIH2rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="GreTo/Tx";
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF9E0606A329
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:38:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF9E0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=GreTo/Tx
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so546505a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:38:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796027931; x=1796632731; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q52lyEcwZ5QbollFaTfON3RSizEKj9u+GeA7gWca1+w=;
        b=GreTo/Txwp72FovP9a4cfs8dqMw/3ysq7Rv+S/Zdfwv3fQuKjeiorWUdGy7mhSOIRK
         d9jJ6LLaeWxlNNgyjyeeuhHKADPmMRWsw8ANxzGCJFGuXcItFrwrrv9G9QZSSQciZtkv
         rRtM2ypX2W29TwdOUtU4hw0PgA8Rhr99BYWGg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027931; x=1796632731;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q52lyEcwZ5QbollFaTfON3RSizEKj9u+GeA7gWca1+w=;
        b=qrqG6ZsMD6FDciLWA/Ou3qY4o5Ec2hjrRcovkilq/fV16rYByXwBo22IIQtx+y6gkq
         lspKNNdPiOlCN//9VEuHSUNNFNoxQASgSxVSFCGkE7I8UvbaW/y9vepTWieGIHj+zXFx
         nXYKXXLQ9I/QeEB9ft8UcKepHikl871pF1Bh7IMRYpaTyPB4bISyK9c5QyMitlQuiy0h
         6L6+JmLcgnkoIpWQ5DQ3Btorg5yqND+EvkBk0m55TWsPgWvL4mZ59SurCLdAFOhELN+i
         jtuor7n/LClJ6Q9XrExA1T9BZzd5iU4CkBz4hil+RZgXUAyme7vhEsHyIRN/nhcQ4SxH
         xkvg==
X-Forwarded-Encrypted: i=1; AL+hErE1FT/3gt82FqU7G1t51zcoiDk2YeSKpkNT+qC8ihhgQHdtt3FoNYNNr8IfS72hd30S7sdkbuMHF7JouaI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vuF85jc5qhAwPUZqTXTyOXVM/YqP2IBGm+stYEYOUSdel9ZnN
	cOD/c5Kc/Tuc+kr2vK2C7V+0L2ZNAy9oK3k+/OYEX1aIu39HC+aU0KIozCa69g9++Q==
X-Gm-Gg: AZFdTZcNTOC3SgUmlMh9vmtfT6m+Exz7lUxtsWPy55jVypQ3ssheosQn2InJifFjZOh
	u7H/+bTJLhGx0lj5afQqrwZgQUnJzy975bC35jm0bmduH0xXaTjH45Yryv8AouMFXpjOldWfqgY
	Je6IgjeafFxarAtRr7xcq/4mJnfZRAvF2vLwkXbV2FJC76bP7V4E2VjvU/4/RCOk88yEM8r8ecB
	ZGcwG40mPY8zv3WYp0vPigTMyHbiP573SlW8/mP466L6zeVUPaOn392tqN44ICFMcSpbxQjYPzc
	ns67P3wApCSZXQs2i0kj/0cxREoNmXH8b42s8hm+/KCRlDVNjzS3DjdkW9gQOzS1Wc6e0ZnaXvV
	hGK3YD2qgRje7O6IafNWxRl7lVOA0PtcLLgHMJkxrySlpQgQfzzhjN0KMME5qFY46QhMDzo1d8j
	umdpPYuLGWrc6DY+Q2XHR7hYRWLRpD/doRDBQix19NFlEvuc36A5fx5gLIHtigNLyLPEh05llkE
	Y7KXpVzPXNO08fj7ax3jyBKl2r0O/AHgrDObNmEdshrGdy8TwHhLEJVdS24XcbURIOMsQWgseRz
	wPd/pGAjBBUBLpTPt57gkURRm8CW7KRUXKA+hE68tanVzHdJ65ukPYirTkk=
X-Received: by 2002:a17:90b:3d92:b0:3ac:7842:bd50 with SMTP id 98e67ed59e1d1-3b41c8dd1a2mr32187751a91.15.1796027931344;
        Mon, 30 Nov 2026 00:38:51 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:243f:5342:2e7:954e])
        by smtp.gmail.com with UTF8SMTPSA id 41be03b00d2f7-cde6cea770asm17852585a12.3.2026.11.30.00.38.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:38:51 -0800 (PST)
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
In-Reply-To: <20261126071314.253890-1-wenst@chromium.org>
References: <20261126071314.253890-1-wenst@chromium.org>
Subject: Re: (subset) [PATCH RFT v4 0/5] drm: Add and use
 drm_fb_dma_get_gem_clipped_addr() helper
Message-Id: <179602792598.2912928.2659530476666190290.b4-ty@chromium.org>
Date: Mon, 30 Nov 2026 16:38:45 +0800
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

On Thu, 26 Nov 2026 15:12:48 +0800, Chen-Yu Tsai wrote:
> This is v4 of my drm_fb_dma_get_gem_clipped_addr() series.
> 
> Changes since v3:
> - Expanded drm_fb_dma_get_gem_clipped_addr() kernel-doc to explain clipping
>   and added an inline comment highlighting the clipped source coordinates
>   (Thomas)
> - Collected Reviewed-by tags on patches 1-3 and Tested-by on patch 3
>   (Thomas, Jernej)
> - Link to v3: https://lore.kernel.org/all/20261124074041.115251-1-wenst@chromium.org/
> 
> [...]

Applied to drm-misc-next in drm-misc, thanks!

[1/5] drm: Split framebuffer pixel offset calculation from drm_fb_dma_get_gem_addr()
      commit: cb35769bb8a68c360f4d4be4055410f44321066e
[2/5] drm/fb-dma-helper: Add drm_fb_dma_get_gem_clipped_addr()
      commit: bd97c3c02f8255ae8fa8383228da8804240bfa2e
[3/5] drm/sun4i: layers: Fix VI buffer address for clipped offsets
      commit: a3146757147e62a0385ec22d3b9006a46f9d888a

Best regards,
-- 
Chen-Yu Tsai <wenst@chromium.org>

