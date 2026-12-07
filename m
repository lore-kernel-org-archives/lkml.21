Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796663831;
	b=JYQG/0RyPExNuI/GlNvEHePA473aqXSZRCA9c/N5hFBYvZmRh9B8b5gLbeH5FbPQnZ41
	 JOLAYy5rJrxqVhXYhMgLg6hBzwo1l8mf/N/nv2z34ijFhkOHFRV0dJQMfbSSqpG+gd4GH
	 Fke3w9+CO2GUjomy3XDtkrg53VVU4SXsKcJ9nv4fhQL2TWEqPoaqtTcLjlcN8u0kD2hcM
	 SCowX+O+PSQRUoroylmk53gqt0X6AjNEjnkLVRnPwPQZOA0nhOYjBWiy6Oaq5c0X41cAh
	 1yKw6FCeJkMF7yPwtVkDGprf2b7eUPESYX9kBJM3KUXoe0H8In55LV6BSQc5z11LWpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
	b=y3sEgpzTA6tROQARM19v/pFnSAeY9uvQjv0I+At4oCD5b8hNCDNVUmHD7Ae6JIqc299Q
	 Z/gwb5T10j23dcFWZ0CCuTu0iznzUazNegKf9YNMCTcDwwjxIN4jN1TI9dA9xHX2D1BOP
	 qoBPXOyM6qya1JtxX4CGhuBrpCzHaid0gPJpnp5M+fLjexfgGawthF4YJeQM6+0XgUcEy
	 N6WS4LTdGhl59xoqktPJun4Dpu0/RLfkXyT3GdcbA5qeWHEfPO2arYxed6VoNzLoNu8+T
	 CeJsA7HugufMB1l2QCokXAOxRpR+Ws0LhWj4xlM5+jsLnjSX3kjfvyJFICNNODEHeiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="qFz/4w6G";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C232C606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:17:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C232C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qFz/4w6G
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-499f20c7054so1705512fac.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:17:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796663830; cv=none;
        d=google.com; s=arc-20260327;
        b=KJm0kp8gX8sX4APDLgDoha4AtVb97Jke/whdM5S6dA9Uq1P9JEMEx8o0bZ+hxjA9if
         33fOvjNY45IJMROrS2aX0+bVbrw347H/1UEYRK2f9194Zi2nMdBkCknH9kPBsPe44D8x
         B9SFqQ6za0Tn9639dfrz0ywSAGANxhovrC9kc9Y5qZavnOBQpAczutA7t67QWEjBkFzG
         BLgrNUXXTFORokxUzdNsX6gmvdfSWXnOM2DvAFeOBad4V6OXmlNYZ2AyLuEvRItndtw1
         OCVXZVE5iNTIdLQ3rW16B/bgKdlM33WTek/vTxOY5j0OiiWEFrp6OKEYav3dklcH+MNY
         O8ww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
        fh=ZjsDlTfWR4VaXMBLbwupg/to2e7fnaYWljPG+rP6jb8=;
        b=eN2q5hDOZHnEYEm1S3zHBgRPNwCkfgyo/5sbdejm2GWu+zD2nppYG2sebv6Rh9b93P
         7b5JVohQpdr/zuLj1pkQkkqj4doNuldsnK76dPfGP+Pr2xNi+P8o/ujRlm3n315SOZrz
         S3fmIYM9lrSsEqNGljWBvbDepKCviKCeaRrBIaQf/+Xb+NKTgk+nqeUX6qKgBvLoruSD
         X2jLhx5fYRWb3dy7dYRFk4Kn2kR3LmwBtBZZt7S4s5sBa3RkHCaMgNgW/tZuR6G/UkAr
         V1fxZ6dPMx+bW1937Jy611Y//b7pm3rkxcztY/J65LQqKrhMuTSY9sMZoHfYfaR6hJuG
         Ppag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796663830; x=1797268630; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
        b=qFz/4w6GWe7HUp0XwOEjM2G1dtMm8eZ2LdceEyRh+Nh0uTPVtsrc7+6tlR+tEZ5y2a
         Qyi1bhSCYvDAwFHcHTiPGKmWIXhI6zFz//PNHnzRMOzcQ70w9wiIGr4dxL2upeCXKf3q
         MmDPMMoiC5RKY8JzN1NpL9F9cAA+Fd71nvo3SX59TYxe4y0jdSxeMfonjNvVc60Z1hCT
         vfh4jdQzuHaVXvNSyC56JJpzHIg4IN/ZKJ9i06O11xa/dAY5WqnoUbzEjPJM3QmyqfcD
         hjojJteDJndlvtmcktkzGcu8HZpyiyD37FrDfMrv2kbku6dWn0eyp/i5WO1fPNLq8bAo
         dfUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663830; x=1797268630;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
        b=nyBzsXU4pMTbwHutbqpXr5WvkpTuYjAvBWYgKI4avRdn3793YBNag3UjUVdounIg0z
         yEVFiJsdFDnj4h09A7v1L/P9N50hm21v5AjnBUBaKdlAYSXHrOj3s7Nh6bNw9etcaf1e
         CSEdqI8igZJ+RTY1Pipg8xUYjec2ZM+2qBPByj7fwwF3YajzXpAjhjZOSiNU6Yw3D0ep
         TDh2dYfXMIozj0cUtQi50RLpcL0IEdtdwDAM3aShQbtwUuRez1FbM2BbVJx4xT9WZ5e6
         Rl3yvEbWVh880mGIZ+AudmV229Y5Qbj6BZK00k2raYQiODlEqy59jN08xSzZngLQRmPS
         seWA==
X-Forwarded-Encrypted: i=1; AL+hErGcJuCakhOn4BlUK/d8CUnLAeQuLvDv+1/++rPTeD2WNpOLHKn05cY0+FFM+reExyXf9e7388C1kysPC3A=@vger.kernel.org
X-Gm-Message-State: AB4q+uEad06B9k0bjpSOIzjfLjSXB29yl06bQJi2nhdM791xkfD3ucTy
	agq0FVSxQL3fYPP3rpg3fgtkwMhagi2MImTZHh9NLVKKU73ZrMFo7LCIfB4uXM8kCpv1xpv2vOL
	CJuzL7IEHVH9n4R2EMOgJFppTffGmajWq6ERuK+UVznZKHnjeNWUXAr3Q
X-Gm-Gg: AZFdTZeG1FYz7O6O5Moh8BKyeRx1uSGx46nrCgdZrinBvt74RRZ91WBbQmwyf26fA2q
	ybGKB4/x7/si91c4QDLKMnbsRaxv1egZZmOOhdm8g51MawiWLzQb4Bu+xIZio6j2uuxfUaGuj0G
	LYGCmNyc9cw+bCdcXmXihvnj4OsD4hq9ZSJdgrBETXPTLwMY1ZEviiqi+aEinh1XDk6SGLkv+IH
	yWmVnQ9x894ePFeOpX6cHXR+SF77AyYlpYvy0bEfqkyGOqKdqkpXoDNECck0IvVyXId7ZY1Krny
	i65PyQW1vkzSIiC6hDiAC9QLWYskLZ7vBPkLVsCENH2EUfYcBzKSzRG0Qp2Fkcm5ogQbcRkOLW0
	uJRrbCu26klnfA5n2XtLuvln7XM+86hNqxL+ODDwMMBYYbjPtAbiFsXn3W+DO7T//xYBB8ekG99
	p7OxtXImmNEJntQl+QpXVk3JOzzdc=
X-Received: by 2002:a05:6870:5d8a:b0:4b6:d9cb:d260 with SMTP id
 586e51a60fabf-4e3d7dba12fmr8949342fac.56.1796663829378; Mon, 07 Dec 2026
 09:17:09 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207115153.2995616-1-lee@kernel.org> <20261207115153.2995616-10-lee@kernel.org>
In-Reply-To: <20261207115153.2995616-10-lee@kernel.org>
From: Jacob Moroni <jmoroni@google.com>
Date: Mon, 7 Dec 2026 12:16:57 -0500
X-Gm-Features: Aa3M54p29XPI5uX-iy2dOkekhq9Q-3FrO7MysHTfnrqjjlKgnEyiv-UDT_UfsMY
Message-ID: <CAHYDg1RQuVnXy+UwsqT6fqk8fctT=K2DnZpYqF3cfyqy85=m-g@mail.gmail.com>
Subject: Re: [PATCH 09/10] RDMA/irdma: Clear pbl_allocated after freeing PBLE
 on registration error
To: Lee Jones <lee@kernel.org>
Cc: Tatyana Nikolova <tatyana.e.nikolova@intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Leon Romanovsky <leon@kernel.org>, Shiraz Saleem <shiraz.saleem@intel.com>, 
	Sindhu Devale <sindhu.devale@intel.com>, linux-rdma@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Reviewed-by: Jacob Moroni <jmoroni@google.com>
