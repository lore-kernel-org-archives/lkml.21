Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584149;
	b=EU+ftnOwtdzxOKwWhPHpiwwLbcdbbkSD6W/Fbt30QaDuX2NJO9fnOIYqhupxhOqDoJJg
	 i52gh3ePOrfq4e5Gyrlw8Am8Xb0r/kZCVt6xuNBhwPdnuC1Z9f4D2qSHna5DTBk9PmVR+
	 p9m8BzVOnXRi9GAlUZyWBQ8byATJCwHAJ2yrY6yr7TJ6fVF4he8PeiFkse01bcp6SLt57
	 doKGi69t6MIA3MPrB6EQR5K/FgkfOHAgO3k5Q42SMY/6CpUjBUvDVC/ZBtq3vK9MHpO7E
	 yQ9Ru+8jKopv6az7vrKuo5kn3szA/H8fKzWycn2rgcqhtVKswViCMJ9qv9jbnmVuqnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584149;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=yGAnePiedzfJsj3bIK7Sru8x+yLkqK58SYk9f1q5q+c=;
	b=pNtlYdbmWvgA7GolSRnG5/4sKbS31u7uhOrZFyrEwTUi2Ywa/2/Ply2H1VzIghQKlxV2
	 P4SIYpglFQYir709Rdwoe7zZH7wpu44blHfTiWwh5j99X9Jxi9tPtOKWsnPWAIuwY2/s7
	 t42mY/njqHmXCbwlF1+pS7sGvBJ5sc0MmTttap7uQMUOwbkD+CBAQ/BR2pAnoKH5JgCcU
	 4O3EeL+Upxi6TwMC8oxrTg8YbRbOS4RS0lUVN82UKUCDFY79+quSq4FOrE8XkNiDJ883d
	 eleXXQev99MUmWFQY7xfEja7uneye8rqtLpzwPmNDxmmeM+k1bpKcxKD2qWYtal2QNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49398606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:55:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49398606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id E632768D4F; Fri, 18 Dec 2026 09:55:45 +0100 (CET)
Date: Fri, 18 Dec 2026 09:55:45 +0100
From: Christoph Hellwig <hch@lst.de>
To: Andrew Stellman <bugs@stellman-greene.com>
Cc: Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] nvmet: reject nonzero controller log offsets
Message-ID: <20261218085545.GC13020@lst.de>
References: <20261216154339.96508-1-bugs@stellman-greene.com>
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
In-Reply-To: <20261216154339.96508-1-bugs@stellman-greene.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Wed, Dec 16, 2026 at 10:43:39AM -0500, Andrew Stellman wrote:
> From: Andrew Stellman <astellman@stellman-greene.com>
> 
> nvmet_execute_get_log_page() accepts nonzero LPO values, but the log
> page handlers read from offset zero. In testing, a Supported Log Pages
> request at LPO 16 returned duplicate data, and a SMART request at LPO
> 4096 succeeded.
> 
> Reject nonzero LPO before calling the log page handlers and stop
> advertising log page offset support.

As Sashiko explains we need to support this for ANA.  So we'll need
to actually implement the non-zero log offset support where it is
currently missing.

