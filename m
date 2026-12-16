Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421159;
	b=1SyFV9o/ZW3YQmSpAch8F9UK1z1k8HKD71a2RZdOiJPvIdxvUFvMW014kY76B+ZdTdUR
	 4A9LF4BLtzm2ok/tUN1vY3o3P1g74tT3tmBBElZOWlHThdrCxLoNWjVXZEBHNyCUJ4+xE
	 RqioSIg21BCqa7fTWaaEKLTwGhOWgDhYalvloqgTWX1vNjYaFp//7NYo5PkGmfgQDRdXO
	 BfCUsNRIE5xxvVCBNqgRvDM9Dfc8/qbpoN12ibPldJQ8Dz6ccnlVZjT5QuEMqSQ3ntfOr
	 YJ90DX+BdOKl9q/EbaKso3fvf0G9VnjIIjkKMeIPL9moutuZbeXEhEkUf1ElNRnEaxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=da3raA/JKqDzWHibp2W+z+C9KNo1TOo8z9Ddgt+qaHo=;
	b=b49Yqf50IrYsUFjxtTGg/bpDGX2DGsJE+zBfnPgHkyJndnR4HHDOeDmH7tufgLXtlQKF
	 jR7HpQMxis64koH6Obc5ed3YoE5SFEJX9qN9HRKkfVAymPNWr331RqIpeyNkRoF0DGACg
	 oSwKWDSxEK/TZ9Hq62frSoxcT72nxC5yhJNBBw0C5S55PmRxI/UmQoBzfgAiX4dr95unU
	 T6RoAmdSdpWGiLp9pOlR49u3Bs2Z8In1cB4Uo2GK7vgsUfKf4/XnsvPVZf1+PGslbwjAB
	 iuWPE5cOQMCu99ZIZr+AF1Xwcsj7qTdhbvdYXsbxgHl3uMrqwdnN3cp3D2anjgPjP0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=readmodwrite.com;
	spf=none smtp.mailfrom=readmodwrite.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CjPpdRgO;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ED34606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:39:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ED34606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CjPpdRgO
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so1324519f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:39:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1797421158; x=1798025958; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=da3raA/JKqDzWHibp2W+z+C9KNo1TOo8z9Ddgt+qaHo=;
        b=CjPpdRgO9DFLcUxEyEfPFSOiwCennjd2EZPnbOq2sfvMiWbrGLGp1Rfxo8gGVAnHBJ
         xmZozTKvuc4dvBzgYg+OQ4LAMJ3FSfiuPcP+aLrkXZMa1RooWtArp2im8fzRJyQIVotf
         k5h2r574U9CKfiqtxWa4VDKMGEUXzLqnKc2vMhmVYH1YpTtoBkzIvXhGUBDh4wqN4Vbd
         fWN0wDsSkWU8AU5j92vLZBagxXkb8+wuHZAn1KHEosy+GcBCELMAw/QnNEGRlncAFryI
         VH0aaitCkg3+62jybZBOZ/fEag1LP8LAEs7dwmdcBB5WDbvfl2Drzt6qH2BL4u5HTCRu
         IVGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797421158; x=1798025958;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=da3raA/JKqDzWHibp2W+z+C9KNo1TOo8z9Ddgt+qaHo=;
        b=0ylT2O5k8ACl4WYZLtpDBm2kBDbUJn1PGQk8vsdPIRxbED6qqHga3Pe0GEdSubaaFN
         7Iy6Ru8SsnTEMlXulkxixnqI+P1Ti6KBzBtRbTPvM4pPihMlWiHTRUJUmlG2eIGr8N0P
         cX5h6H3MpiqnzWH6mJsWIj7PIqcfMg53Gd4LDVagemWGfL2DwF7VcBepay+n33Rtghnp
         Rq2Tx988/Sg9ygACXcIQ39aXf4vSVC/+TWbmowXjw8AVP4QkfxSTsrQsyPJ6qxufdmRS
         rJo5CuErYdTkWZHsDQ1d1uHUB+2hykUDSm3qXgoBypMRWrOlHS4OWnt/Ab1nk8rinarg
         OR0A==
X-Forwarded-Encrypted: i=1; AL+hErFRnKaNKx2nKuf+8AM2qR3jGTtTwUrqqtXrd+gohikVrliCIYQF8GcFPxykmjO2mHMpIRSOMspb9A8y4rM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMLlTd7ndpbtJzvPyLwJVb+t4GlJWSvjNuin1KOr2o5mxzcv1C
	BMs9qrkTLG2ISrkVFWpTNCR7nY2wAHX6X6K7pBevn//cdaQexSAkz3qVfTcVpjI1HsQ=
X-Gm-Gg: AZFdTZd2aH1fUxMXiwO/GVaznBZDnNtB4ZlR9e9S2XWExbVMSuTCOfsRsdRzKJoFWyL
	RQlSN9UG/NmAqwc/vLA5nVmv5v+VspNBy/NjVgXEhSnqJfQxuJPSl7JYhcrvZibwawYzhRigCmV
	3DEsPScwjl9oU/Yr2Q90ZQcR3GeWflgxhQFnxygSlbvc8GC7N5+gdhau8SRYlIOyMslr5oGyo6b
	pWknAKhb+/8Rdeio/sNHZJ7acFw3QIZLHG2aBoJgrAoz071lWCGI5eyE+jpmFro2LEROd0KSsln
	K2FtbdjKzzJzMLjqL9g71zJ0tuxcApewj0M9DSTy1MRdIjaVeYkAnzpy4Eu8Op27r6TdiojD85d
	N4z2lbFDyr8gDe/Yo25olmTbXN4q7Ws0H96FNXexFZpLt/yJ0WQKyTnoCunWeqkDtExsvPpzv+M
	0V6UOkwhvBIR56JtcsYVZiHGEpzaH9tOxzFfcTXe9pziDOQNKY2gzEXOuyvJnYFPwJgvZ+esCtA
	pkNGYqdO6A46laIFDKawRJJgdomDS8k02kGwl+eIt1hhaCMD2TrrgifmzDtr+ke2FvS0dhwAftW
	kuSFyZoujnR2ZTojaTyWvpmrJVX6j5SwuLkAsKktxAuYirQvAtDRMziSUw==
X-Received: by 2002:a05:6000:184b:b0:4b7:66fb:b092 with SMTP id ffacd0b85a97d-4ea7fc2cb7dmr3646417f8f.48.1797421157519;
        Wed, 16 Dec 2026 03:39:17 -0800 (PST)
Received: from localhost ([2a09:bac6:37aa:ebe::178:1e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5cad0e11sm5343092f8f.56.2026.12.16.03.39.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:39:16 -0800 (PST)
Date: Wed, 16 Dec 2026 11:39:16 +0000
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
Subject: Re: [PATCH v5 04/10] kmsan: use stack_depot_fetch_into() for origin
 reports
Message-ID: <ayJ4P0vAxhms1wF8@mfleming-Dell-Pro-Max-14-Premium-MA14250>
References: <20261207133807.3175503-1-matt@readmodwrite.com>
 <20261207133807.3175503-5-matt@readmodwrite.com>
 <CAG_fn=X-3GqCjG0F56BxtjOyZ9iY4ZYc22SN7n5kMksD+WyGSg@mail.gmail.com>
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
In-Reply-To: <CAG_fn=X-3GqCjG0F56BxtjOyZ9iY4ZYc22SN7n5kMksD+WyGSg@mail.gmail.com>

On Tue, Dec 15, 2026 at 06:16:19PM +0100, Alexander Potapenko wrote:
> >
> > Update test_stackdepot_roundtrip() to use caller-owned storage while
> > retaining its frame-count and kmsan_check_memory() checks. This verifies
> > that the copy-out API returns initialized entries to instrumented callers.
> >
> > Signed-off-by: Caleb Kan <ckan@cloudflare.com>
> > [mfleming: reworded for compressed frames]
> > Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
> 
> Reviewed-by: Alexander Potapenko <glider@google.com>
> 
> 
> > -void kmsan_print_origin(depot_stack_handle_t origin)
> > +static void kmsan_print_origin_with_buf(depot_stack_handle_t origin,
> > +                                       unsigned long *entries)
> 
> Would it make sense to explicitly pass the number of entries here?

Yep, that's a good idea.
