Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797957592;
	b=MFQSjVmfxPInRVnnmgjAqnim6eUONBHypD0ii4/HCBYn/I6HqPIEukn+RnFcqXM5nY+o
	 5WdS5IiUlYyYmCGoywfKKz8mJdyrA3hZA4MPlpDUyW1rPvkNsdbMAK4oOeGWSr3km1n1U
	 rthH3HhhAEnrrbqQRR3EpNOIVbymH/w3NPu3ul8vhtC1KYNeWdyDcM243Hsl8vTXAg6m6
	 o7xzMWa7hoEoVGQs0HHUVMwttCI4hyqyPGB/2lnqg8Hs9HkZPknsNQaQfT14TjQdVIppd
	 vbO3WHipfOepwL6ZhL9fbvKWr5Ahl12p55p+PnRbweGHYQlfaCYoQWvUzgc8/UuZ/hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957592;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0brFYLjdOzx9T0wvoPJND8/TDFEsxvUKrMx6kyu0qLU=;
	b=D7TFZdkFmKdmX+Ix8dVrp7U/+qypsx0V9sYu8j1KlFb6u8H7Nv+sgAARR8yuMF530QDN
	 1xE8F2hdxHPJa78Ygvy8SnNIL0if9uwM0IDv5vczEs7wmsixOxpIG69+7qcGkC9uoBgo9
	 ra6gjvuleGZuZ9TEYXDSGlngML8rU7IfDHPzPstEsM7zoSWxv1Z6x+DylsPzuf0sECpos
	 joR8AeO56ljBYDEBXan/8pegl/fvRGjGMFt+sXaR0fxd4aGvglC0NZkiSx9WJo6c73yva
	 3vi5jcScT9hwN58ACc1KM2ujqpaA2QsuKBL8NyQhiFV6Jg7VYPbRCQwX0GOam90jVBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WL8MCote;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49354606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:39:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WL8MCote
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8ACE21F000D9;
	Tue, 22 Dec 2026 16:39:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957591;
	bh=0brFYLjdOzx9T0wvoPJND8/TDFEsxvUKrMx6kyu0qLU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=WL8MCoted8zgKQVIgvhX+6dRRs7EaajuNk6m1UcmAwKrmgGSynRh/U0CktJ8/3xzW
	 vMCW9973oJMQrutABZ4n1CfQYQP49cy1LlIyN+9lQy1k+ZHEnHONcQD1xkPvu5dPUw
	 kq1+2FRhnyigZEVO3nGpPbmPizV9vJ2s5JI3U1a1VrfmOe9WsuaNxAcxovwUqgaSnn
	 wCcen2JjPGnpdG+YylG747PGlYic3twK4GouRfws0I+j5TU/2jv+ZIDZ+G5kXBnkZL
	 b2RCB1PqpW6z+m0qSAnt4nZySWiBtxWpwMrAPCp6Ux4hGXyEw0hZ3SIO76Elt6em3J
	 nSsaUn1uO9JiA==
Date: Tue, 22 Dec 2026 06:39:50 -1000
Message-ID: <ddb9145e615c5a0bfdb2bd75373e05de@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Keisuke Nishimura <keisuke.nishimura@inria.fr>
Cc: Lai Jiangshan <jiangshan.ljs@antgroup.com>, Lai Jiangshan <jiangshanlai@gmail.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] workqueue: Restore worker affinity to wq_unbound_cpumask
In-Reply-To: <20261222143857.389204-2-keisuke.nishimura@inria.fr>
References: <20261222143857.389204-1-keisuke.nishimura@inria.fr> <20261222143857.389204-2-keisuke.nishimura@inria.fr>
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
Content-Transfer-Encoding: 7bit

Applied 2/2 to wq/for-7.5-fixes with a stable tag for v5.19+ added.

Thanks.

--
tejun
