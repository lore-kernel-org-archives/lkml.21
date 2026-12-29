Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544258;
	b=Fj+wZOCAtib3AbiGQ+KdZ2TePtpNBM1ZRHRMTHAabUnJaIWZqXUpbA1HQFXp+eKPcILr
	 E66Arkv5pxFDXOeEWXZOj392T9QhKkK1YBJSX1ZQdh96iVq5y2yGTN6X8gC+RJyJItSgL
	 x/ITRpl4yX1dmoeeiItBnLbzh2wKjCuCZ8Y5kUuzbpZ6/g7S4pz7ylp+NapXunPHdVaf6
	 ysVqMDXJMQU04Di/0iJzs9wKThtXcPP89zAyDMyG8Q6ZYEbFOToaYRz4jmM6t2W9Q5xEW
	 D734cNWVmqChjnDmN/AU7/yvtocXPGYaUijFKeezy7rJb4jNjZ9aJYAHRzQfUN12J+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544258;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cxTGGq4Ul2cJArAV9jZYApqr2824v46b0lSxv69zD0w=;
	b=ivj6ub4Zmtd5Hl5ja2JhDIERW2DMW9bNOvLp3hoECSr2Nm3t9pmw3WhFHFGWKpbNprDG
	 G+Nm3XSGExJkzmxJaIhF7gkiPH1rB/vKYGdifNdiLwvqbWLCzHEZ9fTfvEw5Kgyozpi8g
	 8JnVotW1pp7QWbW753TaAGFwIw/AG0hbGX12pUXaFxkezTPbnUIfmS1NSzwmWfAgqHtrt
	 cgtgT+uqghhA8KlYyjvu6wkUrLeUuNxBJlck7T9dm6W5oe6EVA5EiS/HN/ZLL7f9lKJ3F
	 Frx3HPV9SLpIk5p8lDAwoVRJv4E/T+F3jqxy8YpOqL5ogN6uvSAy3+pqdLRMZvyhIzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kKoFV+C0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C70A606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 11:37:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kKoFV+C0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 298701F000D9;
	Tue, 29 Dec 2026 11:37:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798544257;
	bh=cxTGGq4Ul2cJArAV9jZYApqr2824v46b0lSxv69zD0w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kKoFV+C0/S48NcX9lWsURuISN95x8UhMVjNjWL8qijq1IAFn6ximSrcah/9zclTU5
	 oMM3tSTklI6Y8MT/zBZIvGKxCOtBDlOm0XBaNx1qy9mPSIZgtbK9qWv5dpdw4qpemy
	 Atx7JJ10GDVueG72ri4AYTZjL2kd/6d/87J2SZbplUcLVERUopg/NjObybtcO/nxFj
	 3L+i7mXNSz9HYWr5g7CqSEDzpH6lA14LyVV7a7IvLWmHWHomIMQAA2369uzyyKNV3E
	 BbAxYU+gcHoexIRKUUGtdcwxjaW599QLktZ3K0c24KiyJj4z/rnRIP1zCUuZN8wRjQ
	 7+YN5FtFwMIxA==
Date: Tue, 29 Dec 2026 11:37:35 +0000
From: Harry Yoo <harry@kernel.org>
To: Matt Fleming <matt@readmodwrite.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Marco Elver <elver@google.com>, Alexander Potapenko <glider@google.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Oscar Salvador <osalvador@suse.de>, Vlastimil Babka <vbabka@kernel.org>, Hao Li <hao.li@linux.dev>, 
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Catalin Marinas <catalin.marinas@arm.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Jani Nikula <jani.nikula@intel.com>, 
	Jan Kiszka <jan.kiszka@siemens.com>, Kieran Bingham <kbingham@kernel.org>, 
	Omar Sandoval <osandov@osandov.com>, Caleb Kan <calebkan1106@gmail.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, kasan-dev@googlegroups.com, dri-devel@lists.freedesktop.org, 
	kernel-team@cloudflare.com
Subject: Re: [PATCH v5 05/10] mm/slub: use stack_depot_fetch_into() for owner
 tracking
Message-ID: <azObWr8sUOGGmieJ@kernel.org>
References: <20261207133807.3175503-1-matt@readmodwrite.com>
 <20261207133807.3175503-6-matt@readmodwrite.com>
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
In-Reply-To: <20261207133807.3175503-6-matt@readmodwrite.com>

On Mon, Dec 07, 2026 at 01:38:02PM +0000, Matt Fleming wrote:
> From: Caleb Kan <ckan@cloudflare.com>
> 
> SLUB owner tracking stores allocation and free stacks as persistent stack
> depot handles. Compressed frames must be decompressed before use, so
> __kmem_obj_info() and the alloc_traces and free_traces debugfs files
> cannot use stack_depot_fetch().
> 
> Use stack_depot_fetch_into() with TRACK_ADDRS_COUNT-sized local arrays.
> This matches the save-side limit. Keep the existing KS_ADDRS_COUNT copy
> limit and debugfs formatting unchanged. Continue
> to copy or print no frames when the fetch returns zero.
> 
> Signed-off-by: Caleb Kan <ckan@cloudflare.com>
> [mfleming: reworded for compressed frames]
> Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
> ---

Acked-by: Harry Yoo (Meta) <harry@kernel.org>

-- 
Cheers,
Harry / Hyeonggon
