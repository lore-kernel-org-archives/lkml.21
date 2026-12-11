Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=1.95.21.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796988398;
	b=BjySZCPlfukGGyGDVn2m720pERPKfv/rbklsudh0EK0BM+VdKThFaP1WvCdNV7DCYNmY
	 X3wOQeqFgZE8zU830aNOvT84DVLyc69ZjOBIPw24ZgAE7nxhlS92r3Hcx22Jd6a6tChRB
	 RPTivl40s9RH5HuTanB5hciJVGMO/26GRErDV5RSsSZJ1pkQ88GEbqQNXekLRWsLYsvFS
	 ISfgOAMwdSGaCUG5y0R678GL9zxwQ5fIkjdL5vzvVSKzksRWndNsX8rXt96k9L/3U/lc1
	 M1B51adcK1qNTSGQkH5fjSyMRuNWi/LszvIn13YpeefWpGh9nalLtkgpTkE3yY58nxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988398;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=WHLBrwPwWhgI6uC9Qm2hFe/uwd0G3GzFrFUX1fnkwCY=;
	b=k9njcd12zFzCzu6n/z6RpzYf6F/4VEpwHYnQ+lP+HOY9TKkqEuqkFEmV27BHOofloDrM
	 GJVrB1m3wpjrJoa7c+fEKJaKrcC4Dr2cDRWtYwGa6EKQ43jI1NUy7hXb7Ui2iiFiAGkvC
	 RPKgsiJ+5s1Zu1+L+Ds4CrY4LpKpt8PwGWrasEsbF+WTeDjh6TgNqvU3Ck877JyVEJG0A
	 5YgrojWPCnP8Ry2GJBOBJ5ahhDybqLjD7DTH0T4SsXzqTxwHYIwxbCTxI3ueSOqo0liE8
	 lMsAU3A25CWDjKsXYl60NdmLZrYUte+1IlsznNzTbkvcbUC5TnjIDqicP5t6NyZjQWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yeah.net;
	spf=pass smtp.mailfrom=yeah.net;
	dkim=pass header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b="Vg936J/3";
	arc=none smtp.remote-ip=1.95.21.15
Received: from mail-m16.yeah.net (mail-m16.yeah.net [1.95.21.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 553C6606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:26:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 553C6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yeah.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yeah.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=Vg936J/3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yeah.net;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=WH
	LBrwPwWhgI6uC9Qm2hFe/uwd0G3GzFrFUX1fnkwCY=; b=Vg936J/34ag9MkjCD4
	883DZ2XvC7LjfsPFYc61AFeUereHQQfUjML42vbzV2Qck6gyoBYbHjx8uea/dOzG
	DKaIEInIoQ8nXS/nfxEBTQs8JUGvNpPW3/FhnXrS0ShRjBDGb/Y2Aw9jfMu4/rrp
	KglqHSOf5+HFZYvnIaur6xDW0=
Received: from deepin (unknown [])
	by gzsmtp3 (Coremail) with UTF8SMTPA id M88vCgDnn5ee3RtrAH7nBQ--.13743S2;
	Fri, 11 Dec 2026 19:25:19 +0800 (CST)
From: Ziran Zhang <zhangcoder@yeah.net>
To: Nilay Shroff <nilay@linux.ibm.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	"Paul E . McKenney" <paulmck@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Jordan R Abrahams-Whitehead <ajordanr@google.com>,
	Marco Elver <elver@google.com>,
	Edward Cree <ecree.xilinx@gmail.com>,
	Simona Vetter <simona.vetter@ffwll.ch>,
	linux-kernel@vger.kernel.org,
	Ziran Zhang <zhangcoder@yeah.net>
Subject: Re: [PATCH] list: Document hlist_move_list() behavior for non-empty new	
Date: Fri, 11 Dec 2026 19:24:53 +0800
Message-ID: <20261211112453.8271-1-zhangcoder@yeah.net>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <d27629ce-f7d8-4421-9323-39e0f6024fab@linux.ibm.com>
References: <d27629ce-f7d8-4421-9323-39e0f6024fab@linux.ibm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:M88vCgDnn5ee3RtrAH7nBQ--.13743S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvj4RJUUUUUUUU
X-CM-SenderInfo: x2kd0wpfrgv2o61htxgoqh3/1tbiNB9AAWsb3Z+fKgAA3t

> Makes sense! However I'd suggest a slightly stronger wording
> like below:
> 
> "The caller must ensure @new is empty; otherwise entries already
>   linked to @new become unreachable from that list head."

Agree!

I checked all references to hlist_move_list(): all pass either an
empty @new or a head whose entries were already freed, so it matches 
reality.

Thanks for the review! I will send v2 patch later.

Regards,
Ziran Zhang

