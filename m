Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429735;
	b=CmM479MEhae3P+RkdkmpsRcCai6hjarvnPrI64StVY7M+L+5bUSGq7JZQifera4zOd8J
	 F8zsJZyZ/iGCWHxNMNn8xhJLsB6UDab3A8RierpUyD0c3K3P5h0bO0U/0qM7wQ4Kxvrsq
	 qUxKDcM8WLgdubKxxZisVUBBjNQ8CtAtpR8hM5c2mDIG9BtPEqiQaSbyIU85KACFreqrK
	 7kYk9Mp+2cq/SEiwmospjMeM3m6lEyNgE10tcSE4gGRndlD//CCYx9Dekce5YOtkDhLCS
	 YhsWDThprFXgJpTd2duoLU+FQBzNYF9PZu1rubbwZOOC4GL9W+UuoYe7MtUZnsgIpWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429735;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=OCM+I4IvDTbrYpoejBiE9CGeWa9WQj7iUx5fh9SPorM=;
	b=zEqp4wKVDHpdjhb1RtxJXGPuDzUYIPWLyiqAqLvOT681TAvpbdjFOet9PG3N57++cAxg
	 qxlN8lyPaBGjSx3X07qomn2yoCd55OZYDvNzFCo+VqQDWgVAtYzGf+CtCSAoaS3q5e5nl
	 xvf3GabQqpN16BShYD26+LOROCytezYzlmyx3XSPW4kiekYY9XS3N6FiXXtnykk2WFrtB
	 bqOs89nWGa8Loa73RCjGotjzFQux0QfjgnCdGynt9k+lmKnK7oPHGU8ol/pPiFRhNufch
	 /dbzNzrmIfONpI6IMH19aDtkjcwXS/h69c87MEjkoeiRbooP+ru381eqhJEtIom6LRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=vxIopIov;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B9FD7606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:02:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9FD7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=vxIopIov
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 69B68143D;
	Wed, 16 Dec 2026 06:02:11 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id EF3A73F632;
	Wed, 16 Dec 2026 06:02:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797429734; bh=1sPqOeeHJdKjRJIBnql+TsyhZiYUv0ifEGBiCvt+6qg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=vxIopIovLnRym9FNv7tJqLNyswdh90qTxV3c/81lLqyW7+6XOGOutFyHArV5r6snu
	 vZpxm3ooGV+5J+qvVSDy1UQ+KyHBQYQMjNxkA3lg+LN5RR9EAGOKEsXFg2Ny7QBNUn
	 m4PSp2Aebj07YF6IDKgZSGF8v3FNnq86hFhzWl1s=
Date: Wed, 16 Dec 2026 14:02:07 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Matt Fleming <matt@readmodwrite.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Marco Elver <elver@google.com>,
	Alexander Potapenko <glider@google.com>,
	Andrey Konovalov <andreyknvl@gmail.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Oscar Salvador <osalvador@suse.de>,
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Jani Nikula <jani.nikula@intel.com>,
	Jan Kiszka <jan.kiszka@siemens.com>,
	Kieran Bingham <kbingham@kernel.org>,
	Omar Sandoval <osandov@osandov.com>,
	Caleb Kan <calebkan1106@gmail.com>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, kasan-dev@googlegroups.com,
	dri-devel@lists.freedesktop.org, kernel-team@cloudflare.com
Subject: Re: [PATCH v5 03/10] mm/kmemleak: use stack_depot_fetch_into() for
 leak reports
Message-ID: <ayKZ35aH47yp9X5J@arm.com>
References: <20261207133807.3175503-1-matt@readmodwrite.com>
 <20261207133807.3175503-4-matt@readmodwrite.com>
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
In-Reply-To: <20261207133807.3175503-4-matt@readmodwrite.com>

On Mon, Dec 07, 2026 at 01:38:00PM +0000, Matt Fleming wrote:
> From: Caleb Kan <ckan@cloudflare.com>
> 
> kmemleak stores allocation backtraces as persistent stack depot handles.
> With compressed frames, stack_depot_fetch() cannot return a pointer
> to unsigned long stack-record entries, so leak reports would omit the
> saved backtrace.
> 
> Use stack_depot_fetch_into() with a MAX_TRACE-sized local array before
> formatting the report. MAX_TRACE matches the save-side limit, so every
> valid kmemleak trace fits without truncation. Preserve frame order and the
> existing report format.
> 
> Signed-off-by: Caleb Kan <ckan@cloudflare.com>
> [mfleming: reworded for compressed frames]
> Signed-off-by: Matt Fleming <mfleming@cloudflare.com>

Acked-by: Catalin Marinas <catalin.marinas@arm.com>
