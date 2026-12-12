Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797093822;
	b=Qx4MrwjdtPKjBUCQWBnMck13qsgWkVVZrZGM3FFz4KzW6XE/2nUxbr02ahKoN3fT00K3
	 fi1WVtIcATNP0g8KntwY8aCsIs3QU3d8VIyQhg0NT9PZsH+bh8hr3T4dlA2E2qs4ZoGVq
	 f6zOdsz6Q7kkahIzEi8i2MINzH/q5LmcMww67Ph/jiRMuQ0u6PfQs5wr1gzmeTRDnvX1o
	 3JEqE7Ui30XnSn3E7qPyotyKHrl3+t/mDDvZ+pX32KtLhf8s3ns0OxlDxmsjVvDuZ8GvX
	 FKT9bt5Xpqt51vbC9ElW40t66gsO0jdYnLRcN6/6p2YmEdmWoCN/WRtDhLl1W+VVddw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=k9m88bdu2r1XHcv7cdOT8H1J2Af1Ovyu/a+mnQdyn/I=;
	b=4R2FJxNXB3wX1nDtYcdHlrRwha5ihIl+Iihso847DIocAzLSSa8caBT7yI82iT6KTOr8
	 N7y3XnBNMmC3W8MQgzL327aUUXosewcuNGlLNaY+JxfFclk3C2QFbJwnKkC0wW0guxUVy
	 5QGdycKlPYhA6NqMe0A3aOYhSlRV01AX+YHJFUQZRi59azRojyXA0a1gAengEWUu5qZmr
	 zLn9rvewtvnDks9X+8e2xpBdrtbVKGE3jP8GiCux9m6fghm0fqCowJYib+HcSjlYsp+k6
	 6HvEv8cJaRi8fZHH+dGLLqszd1ZhJMymH3p0ap9wz1Fy4wB+kbTP0A+Dmv9Yk//qNkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c5E5f3IQ;
	arc=none smtp.remote-ip=209.85.222.48
Received: from mail-ua1-f48.google.com (mail-ua1-f48.google.com [209.85.222.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5E32606A327
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 16:43:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5E32606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c5E5f3IQ
Received: by mail-ua1-f48.google.com with SMTP id a1e0cc1a2514c-99e81f5ec91so1284039241.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 08:43:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797093821; x=1797698621; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k9m88bdu2r1XHcv7cdOT8H1J2Af1Ovyu/a+mnQdyn/I=;
        b=c5E5f3IQozndtxJ006XDPL1SLb+H8If9t19fSJx1Kg99ixcvELq9PV4Mh2YPl6sFus
         K/quVS9mqiJ05/DoGoHzzPNFetNXzUudScbXqjuYID1m4G+jVOnfGxEAmSQ3mYgiJVcN
         GSunjpEwa5zSX4/003Pv0ujvKql24UVSX/LHporNQuCCfxFbiMcNBK1C6qVWHUJRhvJF
         ZxGcyxTS1v0XPbiQiTQ7HTVvleG6DJeJTR41h/XSmy6+VxSW4h6875Aqg4lQCHPbytk3
         ZM1cGGDbFdJStxtT6Bcqx2alhiNmHsAakvXlqjNLX0Gn6EBKpx11shQrPk3ffARVc/Hb
         zKww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797093821; x=1797698621;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k9m88bdu2r1XHcv7cdOT8H1J2Af1Ovyu/a+mnQdyn/I=;
        b=CL0kFGbqou6lZQL/cUQ3//0nzkeh3q1F0PvTkrnodcr9I5RyNHFOP47kWmGfl67rLx
         +s1TVoiASHgQjdn8VAK5PmmwW0D597IdxN8GUWw3X7rs8+IrMJsG9GqIEAmQW0pY2Oq0
         nuyLvWT3MP1ztIbFQuWimwo+M/PQ+A0UB3o/hTmTKe+JA064KSZk/RbOOjh40M4zXqLI
         vmWJm/X9d4QwTarCnoIolSkKwbAt/OYiiejlgn+i1CRbwdBKT8bPM/b9MxrmdPq3/Nt0
         dghyqY5ebwB7yJPD3AAs+JXC7S0yiAoZq5zWEdL1W4MG9CA3Wh6eVM7IqFEfJ6uoST/L
         eWsg==
X-Forwarded-Encrypted: i=1; AL+hErHaHNU5Y6yRz3hXuy0jaceFKfznF79HQg2+C8zuofeO80eSh2l/i7dWu53Ff/ZHiByXwDSuftxfJenaFmA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOcftMu4Rsk+47uXWbipZNnvoF7t1vtbK/7nUQEvps3fQQX7Hs
	AOtAoNuf49jvD/Q9N1Qz/+Si2PkI6GoQRAmkXC/pD6N5ZAzTwBNwADSgHtOaqg==
X-Gm-Gg: AZFdTZe/LE/rE0vuJJrIbLfpKUev5tQV8mEyDbO4rskqI1YOC3la32il8xz7tubuz/z
	Y2zyTZ67cD2tnXIiKUcactu/dhWa07TJnzsWxgciYlFiAC7/oKhsgC01NiyuSLH5uv+hr9lhMxy
	pfgq5mDdcoTDvYYynl+0z4Cu06QmXtdTWDRtMIcld+isiVszwaPZ9qhlmJNBLrEMXqndc7XRKbO
	uds1PRTi5MzCFGFeg8oroXsQw6DYeHdWjFKyHSn/Sbbng02h6ddReOtTULi9ruzODhzuvg7GZt9
	/Dgfe/2DjOJnnYqGTJiiwkiHO4CSiQ0eCdvKuGsrkxlVh0fXdCXnbuAAI1CwU88CgkH22oPWOQE
	c9ClY3JfmaW3h3zHUdOSajoV8ZeHNyi4m1MQPxK8q0IS+KO8/5H6iuVa55JCN/p58UDw/oaJDmd
	AfQhm0gGJAyWnf3j3jE1aaV/p05ENh1nEZujC+TjavXuhVD2vnOt3bkKRAJ2Z4QuGXI7J1JZJXh
	wHMTm3O5T3Ypz4fyWdXOBBx9MVO60L+0B6R/7nT7uM1m++lbiRQCGJKgQks3zpnkbg3OOKjwjAY
	1G6MxL31FiJy27iD3kBEfxLR015Zy5LWeIcgLqI48JGx0QrfSRVkEvrY4Am+yqt4PSiUXVOOa7u
	+X1K1ECUvbRCCOLkGwrt94lcEhtQ7OEGDIw==
X-Received: by 2002:a05:6102:4485:b0:7db:12b3:1ec1 with SMTP id ada2fe7eead31-7db8e14511bmr1375168137.16.1797093820439;
        Sat, 12 Dec 2026 08:43:40 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a147993d8esm358239241.5.2026.12.12.08.43.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:43:39 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 12 Dec 2026 08:43:37 -0800
Message-Id: <DNIWLAOJNZ58.2JUA8Q6WI2WKF@gmail.com>
Cc: <linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>,
 <stable@vger.kernel.org>
Subject: Re: [PATCH] mm/slab: always queue irq_work in defer_free() and
 defer_kfree_rcu()
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: <pavee.zheng@gmail.com>, "Pavee Zheng via B4 Relay"
 <devnull+pavee.zheng.gmail.com@kernel.org>, "Vlastimil Babka"
 <vbabka@kernel.org>, "Harry Yoo" <harry@kernel.org>, "Hao Li"
 <hao.li@linux.dev>, "Christoph Lameter" <cl@gentwo.org>, "David Rientjes"
 <rientjes@google.com>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Andrew
 Morton" <akpm@linux-foundation.org>
In-Reply-To: <20261212-patch-fix-mm3-slub-defer-free-irqwork-v1-1-2ee9185b0454@gmail.com>
References: <20261212-patch-fix-mm3-slub-defer-free-irqwork-v1-1-2ee9185b0454@gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sat, Dec 12, 2026 at 02:37 AM Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org> wrote:
> dpw->objects or dpw->objects_by_rcu. During kmem_cache_destroy(),
> __kmem_cache_shutdown() then detects remaining objects, causing
> kmem_cache_destroy() to emit a WARN and leak the cache.

Nack.
Nothing in the tree can hit this.

pw-bot: cr
