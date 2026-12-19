Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797714116;
	b=imO7LGxbDEj7zAkyPkepLjzJwmpLUriI+GJfggwwR+duh6JssHvNrqhKkqgqMf5UE+9Q
	 wQ3l9LzwHec5b1hxmRf2Bkkd9SMHPo3hiB4ddQ5hBgLlzbhanbI526Lzn5j3J19rDAeTD
	 1vEHS3PjnIu+1eETl8KYLDe+wxf/T0UKGje/S78+bYgwY133YWo9gXsBig9xFtjr/Z2IQ
	 5NSyJP3vuqm23GrRAkNp78BN6HQhUCxnpJ1m0XW0dZtmdEq0DUyznWgZKK7VCkNB7LvXA
	 TWXlQo6v+iu2oghhWuGLTI1WPhbYJrcIjhSoP4w5Qr1Tv19c9N7dlQjKTYP+Fm2PLQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797714116;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=07ZILco2nUYhu6vgTS2NHowOFrmX7bEJ6IoIgDtC0ys=;
	b=xZSDgX4o9qHZaBOoe2rbO+drYzKpj1OdRs+ZUFiTEanxD4g605rMFIPSZDxNKOOWWnzP
	 DAxqhJK6Wn8EO5mgtYaILtBl/+yp9XM/Z3qw41az5v4yBB7jPJMn5kwsbHDypNdJgEnei
	 1+kxDJCSK6VDIhG4GKabs4xCpososhxOpuuhLdz9EeymbikpOLWL22aQmghVj+sIUrGnR
	 jz5qGL7le6iY4x+gCMUzPE3GmUMneGteevhHlOEla7tXVb1TDZ1SEsP1aUjikdJqzFZvt
	 uw+MaT4zJ/HnK/4qKWR8IbZjrNFWcwUuT3UeW1Xyshserei1Bs7hIXYjZRyUjyP0NqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xo5Eyl5P;
	arc=none smtp.remote-ip=95.215.58.252
Received: from mta1.migadu.com (out-252.mta1.migadu.com [95.215.58.252])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 975B8606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 21:01:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 975B8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xo5Eyl5P
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=m9bmb68TpJ2/e3DVyI0YOJ4xMXoo0B7wbTHdf5wregw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797714113; v=1; x=1798318913;
 b=xo5Eyl5PXK/QKZONf/83ifGvh14OXPiHrXJxx8CXaxRaTuHpRqgID8UEJtTwdmJNbrDUEvuo
 IPVHkWrYPteaAtZDclpgj8cmrq7KKsS8Xssvo323kCvlrtCPVIxofArmI/aJ2jdB8YWQ6ruusak
 5ih54rP3GHqqHmi7vFmW7enc=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 98bcedf5ec93e0ca;
	Sat, 19 Dec 2026 21:01:53 +0000
X-Mizu-Trace-ID: 98bcedf5ec93e0ca
X-Migadu-Flow: FLOW_OUT
Date: Sat, 19 Dec 2026 13:01:48 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Chris Down <chris@chrisdown.name>
Cc: Tejun Heo <tj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>, 
	"T . J . Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>, 
	Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/8] cgroup: don't hold cgroup_mutex for cgroup.kill
 and cgroup.freeze
Message-ID: <aybwpwJBBXba-8TY@linux.dev>
References: <20261209165525.3433580-1-shakeel.butt@linux.dev>
 <axsORlbPDkhOIeNV@chrisdown.name>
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
In-Reply-To: <axsORlbPDkhOIeNV@chrisdown.name>

On Thu, Dec 10, 2026 at 03:40:38PM -0500, Chris Down wrote:
> Hi Shakeel,
> 
> Thanks, this looks good. I've reproduced the issue and stress tested it
> under various sanitisers and things seem quite nice.
> 
> For the series, with the kernel-doc warning from patch 6 fixed:
> 
> Reviewed-by: Chris Down <chris@chrisdown.name>
> 
> And for patches 2-8:
> 
> Tested-by: Chris Down <chris@chrisdown.name>

Thanks a lot Chris for the review and testing.
