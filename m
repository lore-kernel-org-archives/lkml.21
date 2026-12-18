Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797612727;
	b=Jbar1aAw56dzcGbVPWbrIFjcQuZ1NENgekUQI7sS2u63QDIDdsZPon4NgNsEd3/MvFGq
	 F2MTjgNFuubIT+6Drf3q1UxZFdJ6U4m1Ly/abbjyZRGFM+7GVFM43Gc1mJXPBOQ51jg1W
	 BriFqGuQBaOjs4izhKCyEAEzBfDq9q8mIyBewxawp7JkViSyFdg7NRfNbanpJdbT9Lyj8
	 jwUElcgCty8A+CB1b85vl2Z740qyr42gBQYczDoTkO5QeVnBdfa6yuQAxML69FPiozuGQ
	 kkMoI8pnaaOTS12Lve9cjE4vlGvBSJ+nj5fRS9MNH0eZIy8DL0kl5I36M+ugt4OP2xA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=cxqHycgfO7IECl3w5AK9Q3l5+w2KsVI565EdPSyzMSc=;
	b=fZcY7dy0+GP/H+TVleEUCNwyCLxDStVwwODyH13RxvyUDR6XrjLveoByFegX8jQ8xJK/
	 KE9E/jP0aiNwpJbfI48QB6IcsRZc1+noJ8L5QacyBEHWr9eFxREgyxpeUsSFJe83wyxcL
	 QfsykZ2NG1CKYHN84cDcPfMd26DuoOeO8/aNoyeVGdIMaaSNwADZ54Yh3zpTsZiA3EnJU
	 zyRVx140MH7VoygEZj+EDydUBUEFlDoqmu/jx+FaOprYKAjydyVtuuwrHuwYPleFEJhvX
	 crSA2ZgwIsqUq5dwU7MrBxIa+lu9IQhhujGkpQFu+H1Mc+QeiRkS2hSPDMLoxRUxDCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szeredi.hu;
	spf=pass smtp.mailfrom=szeredi.hu;
	dkim=pass header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=emqpdBsq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E5C0606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:52:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E5C0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=emqpdBsq
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-560203069c7so26102951cf.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:52:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797612725; cv=none;
        d=google.com; s=arc-20260327;
        b=lMPsMl1uhYKYOrd9eNstzvaCCe/IIZQxm8/v13qt+4IivJlk5ECR5wy10uZ9mFAYXD
         E8Wb/WxuJj3Vs5V5rXUbXtjZZkHUXI2bkO1LSBFIEjH/HZlM+LB5zRVZ47LrXgoZ0xvu
         Nh85akr9t7AzarkZR+XThzCv7Ceei71gniQSw1LGQkXp76o2ITZ0+ygVk4juvcogzmZx
         Td7VtGgpLej/sEAcJlLrt16qVDgSzJiCR2bI//ebjukzX96wHQ3CvE/7rWQi1HgnDWcw
         YcT8UGkpKvOX7RVHe2XSwlvTsCjzwBwL47xw2FtCr50FHPQ2kfuPCpmkitHT5T90eApu
         XbJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=cxqHycgfO7IECl3w5AK9Q3l5+w2KsVI565EdPSyzMSc=;
        fh=8IV4ZihFlIwxxDGbZIjSEBLiY5hPO3itoYdPkh/YCWU=;
        b=S9Gdepk+H8raPVUXzxF25mQ3IjMZflMdxu18Nkxy3UtYSR8UJOJneUWSFEhvbc5jD0
         A+HjOuMl6lvwYAY9OhGTe5hme4I7Bs5LqFLQJ6pS79DxmEsmT9H8V86gIq+Wx6fVX14Z
         BVu4DJ24dNjHvM1QTYblipiJonlO7W5SfXkwgshdbWRCAUzyDDAF8HlbOLg7710aaeRD
         mZEJVi8y3jENIu5FKtiYZi7skxzlOa/ikWZT22Yqv9bl5i8vit++L3H4z1mdY+Xoqr3V
         OG9q38F60IEGmfQK6L/hQb9TszxHqyu5SYfQhgdnVHYcpv75aL9hxoxDVImzHoxu6bj2
         layA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=szeredi.hu; s=google; t=1797612725; x=1798217525; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cxqHycgfO7IECl3w5AK9Q3l5+w2KsVI565EdPSyzMSc=;
        b=emqpdBsq5YbHwQKuHBozrEAxiRmUKYy8IQzmLo2Cc+KWG6aFXjnhjgpbaGwhDguh2q
         IwdogivkgwplDDwICJmwalWEZZj8dWIbrSd5k1O1f4SRiWYzOKQHXUbd0+TbOtFW6Ba4
         6+ePt4Z6x5kY1/PgBgw0xZXhhLoHgWzmDT3s4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612725; x=1798217525;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cxqHycgfO7IECl3w5AK9Q3l5+w2KsVI565EdPSyzMSc=;
        b=H1s4lEhsiadFgG9HCP+yx9x58cu2BrdBtxjvDOb/2cQHSPBLXl/Dd2YvR5JeFrq7z6
         dxrSm4DKCeocDvAVBW3DigCLpqYkjozgv1Pdv/UVVT8wPybgUmQGxmtsAXwzTIKjPKTO
         VcxQ9OLfhjKBxXcfgoTCGEVoPB2OgHUPe+XHR9iNV0LU3sarD9yBXME5hCyBiJ7h0PxJ
         CADuOBWHVCGwgEoapgd6cxQP98fw/BOgILEhpH15F5pW9IugQ2KXpMY6EjV0/dhTv1Ti
         WSi4C/4Tre2gmPExg6SpeTXZYoDQp8QJIOj8kLS4u4Jl1s4C+YX4bqrhEPQTEm01WrQW
         Tb2A==
X-Forwarded-Encrypted: i=1; AL+hErHfXo5FJQ1p/2riXbWX5bCNuN0cOIx69bgWkzaLhVeC11y8R8LHKphe2okyVcbTVitEkpZiXKSSZLKIiXc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7Rrlp5h4pakMMZxw48REKdFbP/OBtNte+GWZ4BHb8b32WfDzf
	lKcM8T9nKFc8tJlbWObZnnX2YmxSjR9xejFJ2ADDMtm4tOjo2tqlhYZZ1rASXZs016CA7sOgHeN
	Y6hP3wijEog0Fqs/ZDjLIwwNf0H8wQD+F7zlhFDMSug==
X-Gm-Gg: AZFdTZcP8UcwIj59Bxp52ihrZ/oTIlUpzNf+RRoBqhbLaTYMmVx7+BljKXRPDqnQpTx
	0qt6gwgnHwsIiL3V8XUSZN4vUNXOYQQYzhqNnTjpJLkbYS1gIlAvWc0LxikqIZS3ciYpKng9VAS
	46AiHg3CG1A9jtn6JSKNbSHeqgJYUcuV5Gm8FdF1eXLh0yVs8mQJvE8iiouhrpvBlvJofaEK+0g
	c0QaUdFwuQ1/2xnSPofW5eNiGkcYW4LlMmouJ7BksuVc4PPwg3fQi1VIUmXTMd/quAGtrM/TVKL
	U0O8cXnlMJMkg9U/y+wnnKQdj71ZUGJRJ0q5o+4xWDX3bg4O87U5wqDQTKgwHZ+R+XPZcs6aP/w
	OkFNCmgist6nNGP7rjCLZR5iogyMsnHqoEe3t87gAWej+tiwiwhoMSfk51lT7y5LpkJx4OHBPgm
	ihrLcbUtrDT5K8
X-Received: by 2002:a05:622a:872b:b0:560:513b:4550 with SMTP id
 d75a77b69052e-560513b494fmr129712641cf.7.1797612725204; Fri, 18 Dec 2026
 08:52:05 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Miklos Szeredi <miklos@szeredi.hu>
Date: Fri, 18 Dec 2026 17:51:53 +0100
X-Gm-Features: Aa3M54pUzxWByD5-M3YMqeZUWNmpRMtVIMzOnrDYhakee5Ch9CeMP7OBvFTnbB4
Message-ID: <CAJfpegvTnTVFqpPFaQpOQncZy0xcSEK=z9kz-NTWz-cR-f+hPg@mail.gmail.com>
Subject: [GIT PULL] fuse fixes for 7.4-final
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: fuse-devel <fuse-devel@lists.linux.dev>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Linus,

Please pull from:

git://git.kernel.org/pub/scm/linux/kernel/git/mszeredi/fuse.git
tags/fuse-fixes-7.4-final

- Fix bugs introduced in this cycle, all simple few-liners.

Thanks,
Miklos
