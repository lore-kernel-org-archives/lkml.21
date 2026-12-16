Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419293;
	b=zHEQ42BgBUe2sav5V+49YnLbW75272WDQuQ5txqzDgWkRiCBicsOLukmZxPXWA28btPA
	 3niQVWwh52MpH0vyxnoM95inucupaIlaalNRL08E/7a22ruVWGSD3nOe7lLpRtmn6YMOc
	 ZMBn6SogZ/sHWvUeWFMWgQd3lEZZNXvumkpPcI0Tv5vuLUWq3dY+QeTTAHk/f/B0eZDpc
	 /f/KE5myl/c4upVsg4ZsWw0fyriEHwsHK+TpCuiQJGEUSsk8O+G5jlM5ZNVGmdC1f9ciD
	 cWcqhixuvHWtmdqPMTLjgRkSUcHOiit+IqgGJhw7sp1Q9st3eVAX10SiPkBOdzdWkwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=ZvO4+6cfayLljQRTQuVnfVcMenquI9K5jr3dLX/2y/o=;
	b=1/hUl8NFgFKnJEEKTfoCEoBePorgZ/VKwmaijkHIwRNz/Z9PHt2dfeFN40GdcYABK7S/
	 jR4IW5RZXcGnOTp5MTOYqAgCNAjSbz8UTTKLVjbMSpDb3KoyTiJHdwoaDVqOjtf83SeRE
	 lZ0L3754OPB1ebwobCkNFkDjfLMywHoE3r+/K9hUogKmvFewhLYLROrXORDIEV4djFpX6
	 tzxfTIKMN+s1UbpYgZJhS1G4GFht/vZHLJErgz2ZN/0PlOQg3MKA+rXQgku3iDMELFOZs
	 cOffSkWtHixgZH4gpdKVyUrwlDNAZgoQH2kE/1t8yrGAVpnTEskPiEEpqYp91w/l7MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=readmodwrite.com;
	spf=none smtp.mailfrom=readmodwrite.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XVSP3vUQ;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E5E606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:08:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7E5E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XVSP3vUQ
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so12440095e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:08:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1797419291; x=1798024091; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZvO4+6cfayLljQRTQuVnfVcMenquI9K5jr3dLX/2y/o=;
        b=XVSP3vUQ9ge8A63FFNuq5EwdNra6MZsiqKPefI2ZZ5NBANGfi97Ijt0o+6fnOznpqB
         nPpVGkxhx7hKIh25RcVR00atZ1c5SSXjCLAaZHacbQD6XWguApb/9y0fa+3LompYH5PX
         RGlPVX8anvhFUbev6ROLmt08jcu5kzR1zwoZNFg01RlZkahDF7J3cLKwcerNjZ4fD3MT
         3dRYb+Ju06KG3Pa19MUee/ulCm0je3FMU9nE7gLwXY41mj4R1tHq9b3ocmRgmHEPukee
         QtO/ztc4iX9ZJU0sGPNOyluOMbOFlmdIeSO8Ri4fe+gFV4wNFBPIuRMES7wVaSTx2sB8
         vs3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419291; x=1798024091;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZvO4+6cfayLljQRTQuVnfVcMenquI9K5jr3dLX/2y/o=;
        b=fVm/d54R/YpIkr9nsA6+dH4gIulpYRhQpuraxuOeU4BkYa3xNVDKuLdNxgIQ96VJeE
         ZfTH0KI8pBS2vT2l92TPynl/DjzXDE/dwQao0Tr6A8CeVraQhu1+F2QzmBpSsgkJBsNn
         sBXjqs2Je/YEW807iK0aDdchu8aBOdDV3/7hQ3PGAL5kqPv+Uy52E1dH0vLvqo28CGJD
         nqXSiSFSRVsWb2WBodOs+RQDhJIEBaQKJOmM7MAxXV9+0HmaCfeNG0sCOv9ci0RmDyNz
         dJqFIV/1WOuTnJWTSWAWmPwY/DxR8JtRId/KB0VYvh+LBZHsjC+iBharfVUVejARAKv6
         i5ww==
X-Forwarded-Encrypted: i=1; AL+hErF16CiG1vn2IQAJMMxkSDtYDV/x3Eh7R6YezIO9Kxl34Oyx5CUAel3AEczI9++0GTVTeahg07vOuvoeBwc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMt1nZNeS9Kx34vsHoo38vhW9iCF5ZjrSN3Gx0HrdTFjG0sdf/
	m7crh50IGqunRH8ZjyCKdgrXntd1fP9otGN5ooSybJ6Xrv7g4G/itntL5F5nFG8HWrI=
X-Gm-Gg: AZFdTZf+LmAbgFYQuIk/9jCatT/99vX5FTo0hkhzjFso6QaOIRktxQ7merSicjtcua0
	CTakiM8s67L8EmcTvZDpLJ7u6wjrnxyjEhsEEXkQzxCpFeDCqQ3ebBjyVXjC9Tdg6G1gWEFMXq4
	amXempOwkLMx16OgYQLLeF22pqA4BgP/k9Ue15iQ16IoiPRhaFyHxWNuVs4Vv9MAm6hREaLXvni
	BOAWW+bi+nh9cK1qw/MSJSh5G3eEfwYHl1L53ziYqonJAxT9/JHYRMM42pve+XntA2Y2bqR84hQ
	EuLzOUvz36EROoITkwvj17XqAXd6Q0NQ62YWMhvN+ZS1JQjQ/QCFu5S0U/9ue0szhFI9kg+fW2q
	PSEysCw+cYbmBaK7p58XQ/qjODVr7Q45UQIdJPWdkkNShrCLXYF+MV5a6qHSMF2HRGJQkBM/fmx
	irTRTdo98sm/dTlDVET9N+19HCNBNEudV5WKVCyQu1AjXFSYSU7s3MwqExEwskGS/Wm4oyKnulJ
	sjKmkazJmZ92Xhmi97tkUXxhlAKjp3VmMyk2m59ckYK/PSRii/jxIOTHOVRDcEUrxESlUHnva40
	3UmTqZLbduvyrhVHiNS86ulbvNXvRfKred1V
X-Received: by 2002:a05:600c:310e:b0:4bb:6687:5394 with SMTP id 5b1f17b1804b1-4bd936bf32dmr35605375e9.9.1797419290669;
        Wed, 16 Dec 2026 03:08:10 -0800 (PST)
Received: from localhost ([2a09:bac6:37aa:ebe::178:1e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93490ebdsm33024565e9.3.2026.12.16.03.08.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:08:09 -0800 (PST)
Date: Wed, 16 Dec 2026 11:08:08 +0000
From: Matt Fleming <matt@readmodwrite.com>
To: Alexander Potapenko <glider@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Marco Elver <elver@google.com>, Andrey Konovalov <andreyknvl@gmail.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Oscar Salvador <osalvador@suse.de>, 
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Catalin Marinas <catalin.marinas@arm.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Jani Nikula <jani.nikula@intel.com>, 
	Jan Kiszka <jan.kiszka@siemens.com>, Kieran Bingham <kbingham@kernel.org>, 
	Omar Sandoval <osandov@osandov.com>, Caleb Kan <calebkan1106@gmail.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, kasan-dev@googlegroups.com, dri-devel@lists.freedesktop.org, 
	kernel-team@cloudflare.com
Subject: Re: [PATCH v5 02/10] stackdepot: add caller-owned stack trace
 fetching
Message-ID: <ayJxCUl3hOEgndnl@mfleming-Dell-Pro-Max-14-Premium-MA14250>
References: <20261207133807.3175503-1-matt@readmodwrite.com>
 <20261207133807.3175503-3-matt@readmodwrite.com>
 <CAG_fn=U+4jFkDWbr5bcY3vUCR=VetGF+wdFSTd+yvoUNoPxARA@mail.gmail.com>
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
In-Reply-To: <CAG_fn=U+4jFkDWbr5bcY3vUCR=VetGF+wdFSTd+yvoUNoPxARA@mail.gmail.com>

On Tue, Dec 15, 2026 at 03:34:43PM +0100, Alexander Potapenko wrote:
> On Mon, Dec 7, 2026 at 2:38 PM Matt Fleming <matt@readmodwrite.com> wrote:
> >
> > From: Caleb Kan <ckan@cloudflare.com>
> >
> > stack_depot_fetch() returns a pointer to contiguous storage owned by stack
> > depot. That cannot work once a later patch stores compressed frames, so
> > callers need an interface that copies the trace.
> >
> > Add stack_depot_fetch_into() to copy a complete trace into caller-owned
> > storage. Leave the destination unchanged when it is too small, keep a zero
> > handle as a no-op, and document that callers must keep the handle valid
> > while copying it. Warn and return 0 if a caller passes a NULL buffer, zero
> > capacity or a buffer that is too small for a valid handle.
> >
> > Unpoison the copied entries before returning them because
> > lib/stackdepot.c is not instrumented by KMSAN. Add built-in KUnit tests for
> > exact and oversized destinations and zero handles.
> > Later patches add tests for stack depot internals.
> >
> > Signed-off-by: Caleb Kan <ckan@cloudflare.com>
> > [mfleming: reworded for compressed frames, WARN on undersized buffers]
> > Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
> 
> Reviewed-by: Alexander Potapenko <glider@google.com>
> 
> But Sashiko is right, the tests are worth skipping when stack_depot_disable=on

Right, good point. I'll fix this in v6.
