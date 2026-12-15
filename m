Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304611;
	b=5ONxFet7Y7MHrqIdNiT20dMl1Jpd8iULRXS69/eA8PftZ8OFduHDNTYD406tSsPWbKMB
	 sE967DIxRJNkA68cO43+m1sazA3yn9lh1gml6LcNAIPe2iDQcWbGwYuyBAKBL18JiT6IX
	 1cSLi3xlKW/YdDlwUoiUEl1ulkzZ2J49vgN2BxcZxsrMn13FBDrfMD/QleZdtcKGyO9wE
	 q+MUPBAUIxaONqkQ6wL9XcOLQ83UlHojDR/RBR38gO0Q6e7sAEeCLpb+KJUQ86qQ4CB3U
	 GUPHM7hgeuWN6/pshMeL4RHWdfreiL6V76CT9L6XRWR7QgDiENmGXwO3tBeufWXKPEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=SfqgWzP3JL8xTHd4Z0pouPQxzUaUZz15cb42hZaql1U=;
	b=4M/1+g8CWkWIzNKSOeXePIZA8JKszaoGqTBtU6yy703+V3YCQcSYNXyrM3iF5hwkVD1r
	 37al0Pm+oXElgpVc6l9Za7nt4cFeLZhVEz3qeecMMFmHeqwu/c3dGK+GAnj5blQHGQFHI
	 Bb0UTzLtxMAYdA612+36B3d72cwqYOIkxKDm2EcNk365R1tyDHWliSn52DCzuClx840if
	 Z2U++Pn2TFXkg0Q5nu0Huk3WgCXEKzA36BaZhdX6toYgcf41m1RoJ0V/hTwtClV8/tJQs
	 Os463FufG6lEPVuywLIHAW5p8BgVB52JHPLRunCfBIF5rTph6Rz2/zoagbh0k51j6Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ouqY8ANs;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CD46606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CD46606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ouqY8ANs
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b8eab3b6b5so193268a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:16:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797304610; x=1797909410; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SfqgWzP3JL8xTHd4Z0pouPQxzUaUZz15cb42hZaql1U=;
        b=ouqY8ANsN7IFWvs/IV3aHFWLXuWbM9PaLv5VG7m/8ByldBCWybgwH7i8bcP/hOBZaS
         ZW30gS4qp9l+Ir742UlMq4qlfieowOcnYNsfROC9y6E20Q1cPMoxe8PSX9So7+Z3wAMa
         Z/G/PBcgkF4SJlHyZCAh90t8TJfG9yLpzeDeDaqnryqwhc+6IY19eK5cRQhlzrNg52Fh
         ewk+5UenFg7xuHyfOXzpxq0apKjp8igh8JsE5meuEq+14kCc2Cmolq5lIogDvvmzuh6y
         bBWEatWQeub564mDBV8ZoV0M0W7wsnHMQEduAK3KI+KWPQSj0HDBPv+4E6CMB7aLpGAJ
         SK+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797304610; x=1797909410;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SfqgWzP3JL8xTHd4Z0pouPQxzUaUZz15cb42hZaql1U=;
        b=hsQd4APVGwsY16ud9Q5fI2gUNuoIXaGsyS2ylptuiWrMMy5FKq+sjwqbIQxA8B9Ssd
         wWGubWc/dg6hcgPMVwWLGBn/JZDISlujJ6aozVCZcm/zbJ+aRYLOQkV5GLqxbafmYKP7
         HLEUft4+VJL3JQjvRez16HwSz9p7hziTX6UdLgjSliXYc1xN9V4vKwzOAnJ6jDJdDuwX
         6zRQejHsHC7f/Ir4ldK6LP2uwgRco3SbjyN6eI8YJP8AhD8UHrlb2H9Oc7+6c1w7Qukt
         zQAhKrxDHs84DCuFqalb2QAiTbxPf1AA9aVxpX/4ntxWRytofCoKSYW9h0+JytOtOCdr
         claQ==
X-Forwarded-Encrypted: i=1; AL+hErFyPK/0Uab/ZPLd6HWpJsQdfbDdThGt+ChJ9ReEbybTbhVnxTgeqM+U6kw6CG0ZzzF4DY8FaC2LOEW6QNA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZyZjuBrBlNTaR82JGpE2mf9BsQTC3YvIH6TGwFMLw6ZCDWT3o
	Q6P4toaErh9AFs89qwi0vZ/Lh2iiTfUiP5PNA4jz23ZqO7kIqPigI8NA
X-Gm-Gg: AZFdTZdcHTjGlKVFg1K8IoeqJY+c07h/sGHeSFTkgvILsV5rI91DT8PgLhgRQrd6CGO
	RNQaT41ixPMGIrf07SzPuoVcxe8J4UzYsTy64ElpW/OgfPe70sov1v62R3X7fby0L3DThLhiAXw
	aAxx7dTVSvsurAYBYpU/Nfg9miLdpJqiW2gzCNB37vITfICj0vie4TR8qeEQXRvWCrJZLkGOhjp
	adVywxmg/TprSnzRLYOVZs+jWGPhreTUiH55ptOCEi3M+1N/897+IrG4SBAQQC7ozjHaoC6Eyvf
	qBqrfovmx0jUgOAOb+zaVWjFKx3h0f/RxdEfaaRA4fSNKjB10H3Z+d3VhXP1X8MOlUDJibkSIel
	B9U9F/yhMpKw2VqIs+T7m/NuOWoSbfvPYbc2SgBjgiVC5J2DxATRpCjhYAHwyqlqyhPYk/sjp0Y
	9XeZk5u35hICgFBmvsJTgB+noadZYFyftKE3Tea7+tuxWcuiFyUOHjh23KoCZSKDjFymIgjn8Da
	fhRqwHOqbicji02T7yncqEvQq29PfMdKpyABt1au5sqs692bgVoNuj/6NL20Mhv02M1exwil/sz
	3iwOIFmmcEOcgI4yrf4Dx9MMkeauyiO+fvNk5zvK2qFtay0xTzdQQzXI
X-Received: by 2002:a17:90a:1c97:b0:3b5:dd3e:91a5 with SMTP id 98e67ed59e1d1-3b8ea002e0emr4173512a91.33.1797304610368;
        Mon, 14 Dec 2026 19:16:50 -0800 (PST)
Received: from localhost ([2400:2650:24e0:bf00:cc77:213f:afc3:65e2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351edd6csm680950a91.10.2026.12.14.19.16.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 19:16:50 -0800 (PST)
Date: Tue, 15 Dec 2026 12:16:48 +0900
From: Zhenyu Wang <zhenyuw.linux@gmail.com>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: zhi.wang.linux@gmail.com, jani.nikula@linux.intel.com,
	joonas.lahtinen@linux.intel.com, rodrigo.vivi@intel.com,
	tursulin@ursulin.net, airlied@gmail.com, simona@ffwll.ch,
	ping.a.gao@intel.com, intel-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
	matthew.auld@intel.com, thomas.hellstrom@linux.intel.com
Subject: Re: [PATCH 1/2] drm/i915/gvt: Fix potential GGTT leak on scratch
 tree failure
Message-ID: <ayCxIMQVEEf7aJRP@dell-wzy>
References: <20261204133112.1953285-1-202300460064@mail.sdu.edu.cn>
 <20261204133112.1953285-2-202300460064@mail.sdu.edu.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204133112.1953285-2-202300460064@mail.sdu.edu.cn>

On Fri, Dec 04, 2026 at 09:31:11PM +0800, Tian Xuechen wrote:
> GGTT allocation precedes scratch page-tree creation. If the latter fails,
> its local unwind releases only scratch pages, and the outer vGPU unwind
> skips GTT cleanup because initialization did not succeed.
> 
> Drop the newly created GGTT and clear its pointer on this failure.
> 
> This issue was found by our static analysis tool under development.
>

Oh, exactly same patch generated by AI tool was sent before, pls check
my comment then.

> Fixes: 3b6411c2c205 ("drm/i915/gvt: implement scratch page table tree for shadow PPGTT")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> ---
>  drivers/gpu/drm/i915/gvt/gtt.c | 9 ++++++++-
>  1 file changed, 8 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/i915/gvt/gtt.c b/drivers/gpu/drm/i915/gvt/gtt.c
> index 5056a5887b31..17d61548ec05 100644
> --- a/drivers/gpu/drm/i915/gvt/gtt.c
> +++ b/drivers/gpu/drm/i915/gvt/gtt.c
> @@ -2403,6 +2403,7 @@ static int create_scratch_page_tree(struct intel_vgpu *vgpu)
>  int intel_vgpu_init_gtt(struct intel_vgpu *vgpu)
>  {
>  	struct intel_vgpu_gtt *gtt = &vgpu->gtt;
> +	int ret;
>  
>  	INIT_RADIX_TREE(&gtt->spt_tree, GFP_KERNEL);
>  
> @@ -2420,7 +2421,13 @@ int intel_vgpu_init_gtt(struct intel_vgpu *vgpu)
>  
>  	INIT_LIST_HEAD(&gtt->ggtt_mm->ggtt_mm.partial_pte_list);
>  
> -	return create_scratch_page_tree(vgpu);
> +	ret = create_scratch_page_tree(vgpu);
> +	if (ret) {
> +		intel_vgpu_destroy_mm(gtt->ggtt_mm);
> +		gtt->ggtt_mm = NULL;
> +	}
> +
> +	return ret;
>  }
>  
>  void intel_vgpu_destroy_all_ppgtt_mm(struct intel_vgpu *vgpu)
> -- 
> 2.34.1
