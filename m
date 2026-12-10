Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796898072;
	b=KRVBT8Db1OeL0J0ZgHqvkf0MTe4KO7+TWDtEXgRrARmUn4beOgdbQDcXofGdKqnkEP1y
	 nkJ/MHrpRY/Y/g5NnZOCaLSHCoO/rcJRMJiKTBogRv7HAGL9b2BviCcZzoOcIENOLYsGY
	 A9Ru/z56YfrPJ7NtalXarmklGDVnU6MZrA3aq9DBuX9wk+Q8jrMQ+2BivixDOOBgM9oA9
	 o1T4YIMx9qDCNW3dT5ogZvn9YbdB1cZK3tX9iAIi8lLNc0MRtAIkFRlp2Cv9vwCuNWSTM
	 rJbt5Oyjz1Q9lw6ls5hwJGwu6x0P9eGI85UICPR34OifHRo8haoLcyLBuCNaWlP/tow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=7u/XVRrgkFg2gedR0QnrVR0j80Hi5zz/8BnwwaGQOfw=;
	b=LMO9fYegDleaIUQNbSvbZwzjZALXYJMEDrMYbx5coq9YCgEa+y+Tb6OAxZ9dMzKuWn3Z
	 MXp9A7C+oQkUo2Q9bbjsv8+vyImlDwfCeLLTrWeIUBomNkqO3gd8ejcME1R6PpmwPvE8d
	 YhFsbSenp8BOilskrKVDSmb66y6yPDF/mQQ5OgdM/jwFlwjk5u3egHv6rKHNP75DhSqkp
	 P83AiDz+rOeAM5zUsKbaqJayHmsqigjwB/iBfcQFcOqbisFeqZoAeiWszujP10QCchLwz
	 84Ido3Ub43Axm0rF/fH49NVW1cd11t0sEQSDKIBQ7ScTcTsqt6upcrXoeUWITjUiMxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=thingy.jp;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=thingy.jp header.i=@thingy.jp header.a=rsa-sha256 header.s=google header.b=jjyf8Ks+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F153F606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:21:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F153F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thingy.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=thingy.jp header.i=@thingy.jp header.a=rsa-sha256 header.s=google header.b=jjyf8Ks+
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b589050416so669491c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:21:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796898071; cv=none;
        d=google.com; s=arc-20260327;
        b=E4Q1CyQykPxXiQrtvbuqV4MRUYbRG6xiz6MwwCdYlcxxwlnidNmQ876ZrsypRN4TSC
         ye5ftLhGAPClEYDZuZSm3bBMo8oGhbySb3GniHkNjZ4g1KxF/hox+4i6gse6f8dglupJ
         iWzHg2WTfA6QTRK3cj8wfNDs4aw4h4E+OWX1RHXLsKBcsBs/28l6cRVhlvuU56/BcaNo
         GfAB1fUxqxS7jTsDOzHkfc7udTG3gCDwv09BUfuzlDxyzTZoroABepHTWlcbM5LUjqQS
         IIRVTI1cj4VEZpwvYVgCdk+TXTYlxLwAoOIlh0Wp8SS51ucl7L805TdoQ/kgDOL75CYi
         5rGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=7u/XVRrgkFg2gedR0QnrVR0j80Hi5zz/8BnwwaGQOfw=;
        fh=Lq1JuwN1c5RdQojWVK+VayuQWRgVuro3nE2E1w91ERE=;
        b=YNmG1w95ZTfoK9XS3P+QGR8wHzexgAunQ7eih2ttKGHXIpZZHNcUYud7g2HmhkaARF
         aYSjNbDcThHiS92WwMnN7ieHk3YvEll44e4XmIoa/eTQuZ1nbemekeJq0tsqDwzmvDEJ
         dpb55xNdZjYuyGWxI9Xk4wZwHthbB5CbW3yR+fekb1xW6nlr7lsAfg9knFq+eYnvB9Uh
         NhMgybJS7onNu/udWwvoecZDxkfiFhc8lpQXN21XLFiUNjYB7DG32RsYGEtzX1jJpDQ2
         6MMIPu9cUu1sru2qbyEjZjWW1edOuZW2KcKESHgVZHpByBiXhsj8A7x3+FhvkuhhFzTA
         WHDw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thingy.jp; s=google; t=1796898071; x=1797502871; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7u/XVRrgkFg2gedR0QnrVR0j80Hi5zz/8BnwwaGQOfw=;
        b=jjyf8Ks+VwnjXOTNGK97PghL6d1PZgl5tHXdSP7gvg9l+WYMLEqPRDDBDBsf9km6VM
         eMCxS7dJgA/X8ZxnXeaKp3W41qTPNjeLNI/zPRVO1G215vHY/p8MIJsf9JvNpkG2zW7S
         iEwGy4uRN5QOJl9fu0ReauQJ5NaU6jWsDhIOk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898071; x=1797502871;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7u/XVRrgkFg2gedR0QnrVR0j80Hi5zz/8BnwwaGQOfw=;
        b=w9xaARSt2N2VLq3VfV/jGw8LziTQH3gpN+0316Pa79O+uEt0youiHIRCxjjkvj/ar1
         yyv/IUvrG2XfKn+AnkyY/+/JB5Noq1zx8ZDLejlM76rOkWOMCnYp8Gqfz9x0kDwBnyxF
         9hDUVEkEQqm5x8VDZaO5zWijsthT5d3mmsGLGNQ15rf+KYjeBCjrt/g4RXXjXgC0UDHd
         vlZB+zq3sry5fqZ670p4JOLC7fX4ptC8B7j1sDgZPfZnXPRbu8VUa9YeHKKC6KsqUV/g
         rW1wr020oysqRrWQ1uYupzqnl2fxLT5GArW8fuD8vxC3NY0hb7XJSJBnOkS8iDj5/Abg
         RNCg==
X-Forwarded-Encrypted: i=1; AL+hErEyYgs8IUKPZ7HznEY8mE7EjRluZ08H+fTWBVCGa9B/sOmUyev0zco8vTohGGp6mzJX16ffpgMHckZvGto=@vger.kernel.org
X-Gm-Message-State: APuU4Z+dwv30NRJTNJ4xuuuif4S6biAvtcJJgEU7UyHwmcFhNe19AqwR
	U8BvvacCBQwGA6SvzvREmhjpPI2oidgTqin/6nGNgwR6qT/Ei60VEdkbIsoA25D4gvnucjF3suk
	rclnbtcdq8lsUtbLZtmV8uKe0AzApUuzNQXyjm+MMBQ==
X-Gm-Gg: AZFdTZdat5ZctRsesL7A6J3gWViYFNMFuE793/4P+KM4dEtBy6gC9nmK+f3DKhxs3zk
	o2GVby/j5EDCdMz2iyTuTIw/09Wg5QZ7Rh6xZ2b07H5Z07heBGXV8w2KXhL8VrpWWzJpWqpkUSP
	Ix8xiICCNgMaFbnz9CvveUdS27WLpAZapvKgbFKo1xUopoEkAVrfi6AIGxYJLSjRfAYUouBHCRO
	lyDUt9+ccWY7yZYSy0U0BMBwXkcKfdvuCl2rkFN17BmFIy+FWqvV688Qf/Ao5znJHvyqKVa9OpW
	s8nuC8R+chCGtufa3kfVkfC02mj/kwK82Xo+8XAqj6voiU/OeFoTIp+2+KPV+YctcQgZiic4pk0
	93oGIfz/GqcqGXM8E9nRCimnQZaEyMbJF5etBCw==
X-Received: by 2002:a05:7022:1309:b0:1b5:2988:eba7 with SMTP id
 a92af1059eb24-1b5fe895817mr4427789c88.41.1796898070762; Thu, 10 Dec 2026
 02:21:10 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210085155.7-1-emfox@debian.org> <20261210085155.7-3-emfox@debian.org>
 <CAFr9PXn_ofCNYdMWqA731izLX4KmJH7i-yFSiZSxot2qRj_Jcg@mail.gmail.com> <0ba9bac6e03da2006cec7bc55a10f510@debian.org>
In-Reply-To: <0ba9bac6e03da2006cec7bc55a10f510@debian.org>
From: Daniel Palmer <daniel@thingy.jp>
Date: Thu, 10 Dec 2026 19:20:58 +0900
X-Gm-Features: Aa3M54oygJN5X1EpADft9yb1bEHgF3URkEOLXxdu7H_fWH8pURnnHem7rbTcsBo
Message-ID: <CAFr9PXnyeZ5fb_jjP--6XTSK7ut6M3D5KWjMUSAcqb22sQ8aEg@mail.gmail.com>
Subject: Re: [PATCH 2/2] watchdog: mstar: add the M7642 watchdog
To: emfox@debian.org
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	Romain Perier <romain.perier@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-watchdog@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Emfox,

On Thu, 10 Dec 2026 at 18:16, <emfox@debian.org> wrote:
>So it is the same watchdog rather than a second one.

I have a feeling you'll have a few things that are the same in the
same block as the uart, wdt etc.
It seems like they took the same template for that block of "low speed
peripherals" and copy and pasted into multiple generations.
The weird register spacing seems to be because it originally comes
from an 8051 design. You might even have an 8051 in there :).

Cheers,

Daniel
