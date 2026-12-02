Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228181;
	b=2jsY+VbwAR3Bk0te4XIWEpeaJ8GJEhSo5Z/OVIiOdpz1PYd9StKkSVuF7Lgt3H59J6Cz
	 jyNAUqEpLasnWfXVfhaIlhkas3aPMHMrsuwCRV3vkXh80IK9xtvxtdfIOgBruRqhbrYBg
	 aNmR4m3az8s7P3pCFMK4Z7acxjfcT2XK9lKMdriM0lqXTMEquAj6rdp2Q1yDM9+wMhZJe
	 PmsmUX7WtAtKq+2WsdcRlBHcYgCqIJMDsneJLXQ/y+9jq37zueEOYRjwZMeytcnIYKhLf
	 Tg+vpL9JDsaEoDImKLaF/TecNoMkxJJ4+0HobSfD+edxyEwuDqR1JmInI+5A23K+UVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228181;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=Hq0wkBepZn2m+qk8aRlIrE8MvfbBkauYG51fUOc6NSA=;
	b=N5W057UNiIT9ZyE+nv1WlH0xbZuroHgELqAHuEtuOjBVLS8Dz7XniL+1cdqitCYiTc5d
	 cBzhOWhzXiNOuwtAZaifCop6Br9NXzICGHFmIKBovNDCsERrnXR/5jSAxzBmCa4q6i8lY
	 ZwH8YEulD2rhq7Cew4TsS+/e7Z5CZCEQfVDodMjHJNpItJaxGZThny6JiXNFWLB0mNoLi
	 pbaGcfunAz8VrtJ32SQxOWBn7Vy+f+YgISCptoTr1VelWSAkTMbO9xJu3h+VW/YLM13Dv
	 wmff7kox6VqSwUcMYeJ1Wmx8MQcgVDGcRgmLHoQvXayj+dJEnCtcFraYjP0FI+fJqNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D83E606A333
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:16:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D83E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id B64E368C4E; Wed,  2 Dec 2026 17:16:13 +0100 (CET)
Date: Wed, 2 Dec 2026 17:16:13 +0100
From: Christoph Hellwig <hch@lst.de>
To: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: hch@lst.de, Heming Zhao <heming.zhao@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
	ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v15 03/10] ocfs2: add ocfs2_get_clusters_uncached()
Message-ID: <20261202161613.GA4462@lst.de>
References: <20261202143507.1754776-1-joseph.qi@linux.alibaba.com> <20261202143507.1754776-4-joseph.qi@linux.alibaba.com>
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
In-Reply-To: <20261202143507.1754776-4-joseph.qi@linux.alibaba.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Wed, Dec 02, 2026 at 10:35:00PM +0800, Joseph Qi wrote:
> From: Heming Zhao <heming.zhao@suse.com>
> 
> ocfs2_get_clusters() consults the extent map cache, which merges adjacent
> on-disk records into one.  A caller that needs to operate on one on-disk
> record at a time cannot use it: the returned range may span several
> records, and inserting the lookup result back into the cache is not
> wanted either.
> 
> Factor the lookup into __ocfs2_get_clusters() with a cache flag and add
> ocfs2_get_clusters_uncached(), which reads the extent tree directly and
> leaves the cache alone.  ocfs2_get_clusters() keeps its current behaviour.

A little note why someone might want to bypass the cache might be
useful for the uninitiated reader (i.e., me).

But otherwise this looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

