Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967850;
	b=4mPzo6wmu7Wgy2bHG40rnAg+gAa1SCY2YpdUPBt1mzh1kHggXHDFEuLZZEmp+89iuP4A
	 84yGZkSrYM4VyJA8VhA9pazk+gmgN6rs/YoZEszR76OFGqM/GpR5elUV3jLHyxxpOVvA/
	 auxNBC4J3oUktBd5WjmFHm1AEQkjyxPPrmBKcjYZ+LXPsYTIFcXJOHFXM9Jxf0y1i/pcc
	 Cw6YkeoOuqleLbD/ZHN6HsjJXSaed880MAwG5/ACuUNmVDD8KlVuX65pjj7RQ+LdzpgOG
	 jcNqvKX4MB+QmIvkQ61JQBcGMKXIUjOdHtece3nTLllwjNAYIuUtMlgKfKsS/24KLIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967850;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FNFQ6QprHf3Gtpe94/Nd6JB8/e3iu762bONzC46G8dg=;
	b=z+M7r2vdXQyyq8F/Kx64xaQBKM7v6ZVz8X2yWOqKVPy6Y3LumTu/dGMEI4lz6aMFoVqD
	 b/ElItErsAeK6KPmIDPxuepenlxP9Auy8w5O8wP4WqmAu95tNjUNxdvw/7XTvjDAEW2wu
	 T5PyNWZ5VaXVQy93pqtKnl2k8XbJo46BL/03/BQuELMDjauqel49DLkaCev/wE3JuSiPo
	 6oy+aanWcHoWwjn/aYFtnEIPTOf/hRWMZyjcJbTOKjjD4HKi2gotnOaXl2vfr17VScDQS
	 RaFyZfLYXdio+Fh/zfqvSf86AKlJdujNV4iuZBkrI0Qswviw9bOxDPEkNmvyv0vb99w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BWpls6sw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 822A8606A31A;
	Tue, 22 Dec 2026 19:30:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BWpls6sw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 321FA1F000D9;
	Tue, 22 Dec 2026 19:30:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797967850;
	bh=FNFQ6QprHf3Gtpe94/Nd6JB8/e3iu762bONzC46G8dg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=BWpls6swR42xwiaWyGkwwdIHCh2918EDSmE4L3aAYP97UacsQbGfEZCmRbE3vHAkg
	 ZdrD4iVWDgFzc6D608Pe+Zld+E0qQo/KIAC84y1yBiWeHWvpthKzpYRdEETlN1wyMI
	 w5zrFxrn+BqpmBl75m0Nrtap6v5LhlfxRyc7SFlK7sc+aOAWH7ZiNApWeqDy3cUX8W
	 CO6KOfA3G4PpbG9v91RJX80XxPzDcj10/faEBfjuAKgE5AASJH+F5CPK10juc9LkTm
	 ejvFlSF5YT0IZiD13xnS8GSQX/7Xn+SmXTheBmxRKYiM2bD2AOrRT4DD3guUoLdZ+/
	 4a7f4z18mbjmQ==
Date: Tue, 22 Dec 2026 11:30:49 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
Cc: Francois Romieu <romieu@fr.zoreil.com>, Jedrzej Jagielski
 <jedrzej.jagielski@intel.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] net: sis190: replace smp_rmb() with
 smp_mb__after_atomic()
Message-ID: <20261222113049.30d295ef@kernel.org>
In-Reply-To: <179790806013.1290947.7903106532099804083@otcaix.iscas.ac.cn>
References: <179782946958.3834726.1650924786462437855@otcaix.iscas.ac.cn>
	<PH0PR11MB59027BCD57E54E92FE0BBDD1F0592@PH0PR11MB5902.namprd11.prod.outlook.com>
	<179790806013.1290947.7903106532099804083@otcaix.iscas.ac.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 22 Dec 2026 02:54:20 +0000 Yang Wang wrote:
> Changes in v2:
> - Target net, add Fixes tag, wrap to 72 cols, drop section headers.

Don't repost just for this but in the future don't send new submissions
in reply to old thread. Start a new posting.
