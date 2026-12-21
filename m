Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797863058;
	b=x+qqT3N1lgL8ZlWf+eLDfGEnRw9NtPBK6fnrNs325pNOtwVzGQAGrvv6GiEYqtUrrXBw
	 FwHO38ZIAnpa6pjU8c9n0sLn5rsf4j7/HuYXC0ET5ejfBKqbWl8ocdGpWVxlT3YY4sSLL
	 xbUKWIgamXZCAG8N4OW2WCQFkhdJflVADC40XIzpiPyTyt3GHkRBhAxhICjJbpsJ7aUKo
	 zLerQrzBz8F0asyF1n73XnxZj5bUwvZPitJyAUxESqD8nhZoh3xRv9YZe3erbJnpiFTmi
	 de2U8ValbhqS1tAjoqkcFRUphJIsKzGIi4KgNaIMC6br0ijXHWDwErgLPhqZnMGfrSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797863058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=H0RcXNb/YK8XL+tDnG2vShH+eOfv4hr/SQeAXxIk8fg=;
	b=qKDZUH7b6v60qMkFfUQYCP7Fx/wACnYz+vsDc8manz2+ntrwZ/m7/hm34h9Vs6OLDz66
	 8Ht5d3CnaFZ2SBXClJryi53G9EdQFSbnRCKfMbpMfGe4Gzmcd0gv75ZVY77QBHuohMSA1
	 nWOuLjFvfDvB5yKIY7BneYXrAf9RYUlksXHFE/nw7UOKCxsQgXhVoSILhNwbm7JBPYISo
	 tcCo3rLXE+8lQgv36h0DZEsJAv7xjd0dhDwxjlVAOlMXCXjXZ5P8nVD1n3Jv5cyh0HqqD
	 RKU4H2L2Y+h17J4JqhaVSqazWHsitC97BGD6mj916SXe5mPG9pI0juwp0+3fFjZVi8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="f7jT/pV3";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E867606A335
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:24:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E867606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=f7jT/pV3
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso27220275e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:24:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797863056; x=1798467856; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=H0RcXNb/YK8XL+tDnG2vShH+eOfv4hr/SQeAXxIk8fg=;
        b=f7jT/pV3Q0K2y0KiGDoJ9akZCYZtf2fDyHOgENj7v7S0pzg5Xh++DqCYONf5vhSmj5
         p0lqUSBuVNf2p0+SXwA3qSrsXmC9NaSRZPHMwz4j/rwklZKpqE5l1fNKwULDfU3fbvpq
         WZh/Rx+8OGRIT2Fks05velCu3s5TRHI/z/WoA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797863056; x=1798467856;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H0RcXNb/YK8XL+tDnG2vShH+eOfv4hr/SQeAXxIk8fg=;
        b=o9Qtd249d70VZJ2Mcs81/E8g+7Q/FEwXZu9+DwAdXYsO8iI9pdSS9oChZh1YVLHfZa
         arG+ZU2OaN3tbP/UsUiitAfyntzxZqpnkM4ZSBnFoh77hmp0bmVMcQ/UbNhDCY6tEdCR
         +xcy0iNjRJf2Kpd6HnKm5Vt1f4y/WN1Qd78oskNjxDUK+lbG2bNFR2eGMVnlqNt6Gw0B
         /LtWJgMKYB4Lu/F7CrDdgxXj+HrgmHKaJ5KZdCgYzBo0CSaLAirdcFR/GFsBUjJoCpyN
         kOBQ8sDcOGAsdG2BdhJxCEpd/WeX6o78diL1yuVV27M2rPMKLw8MXlletBqdWoTn2JFI
         mMbw==
X-Forwarded-Encrypted: i=1; AL+hErGh7WDjd1L4f4JOoUD4xidfGt+Zh6f+Kf1prUweQkodKVNr3vMH4wQpJ2+2QxGC22mZngERQomzk7U+Ge4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKlNklajkCiD7vEY0B89JsDWujE4BPZG/0U25g28+xNO++goSO
	X2cE8mEF1ZB9Dmwt0TkB/zs3vwSTj03FKnqVsj+otzSLOllPxi/3gXIKVapxnFnYnWw=
X-Gm-Gg: AZFdTZd6DO2TzZ4PNo8yayAd4rVc7DHfa/+jSqKk6blq32WkQKvKmHtUnu/1/GHJbWj
	vsinRUb365iBe86dKE2/GC917UDuXdHjtptw5qyuUagsAO3Nd823A8owVIh3TkXBS/ulOkQwhDU
	OHSjwfeo+UyYwTcge+dvluUtik/O3Imv6eJqUElK5hCI+m8e0Oua+DIaoPmn8LV9cpYIdiG5v1I
	QEoz/IamPIUm0QSpTqQtyLg++LYgH0y81Zh8vLiz33q1poFIFPli9y5ScEA81SN8+mUcXeVqCYn
	XgTmW1shJvttXUsIjv4MaOry6rhVfgV8PDvA0QV/7LpEa2DGl+MX7gliSpZpIOhJ/tYzzif9pve
	WkLORP0LlwtqEABLYTBgJPdho/Xsx0id4ko1I1DyB9ykT0U1nZIsOejoUt++BBgZ1AHEWlyWS+C
	GmsAPhUucB1Af9nm+k+5iMKbvdLi4INysye8Vh1A0Ik1DFYA+N/58mMVz2hAayYHg6YZOiPrT/V
	Lc5l3jkC0GRdnmHCQF6CttkXAaOPcu46bhf7qtrslw2vK0rN4j5OI8HwxqAEjLPgd3yKvWYEV6R
	3mzuPIGzJ71XsFQdDYDKuBA5ozziWCgW89vjCjf9hY+t1BBp7Bc1rND/HKTErMhB4icCoM6MzDi
	bTl6fAfA6Upim3vmU06BWdEoDWkBj7ZA+xjjQCl0b2YaVjg8d9tq1e0u+qrGmEAB2D0t74w0KmV
	vtcBlhmFXZc3acY3TViZqXqr0J98v8l9PVCkDNTIH8kmlbgbDe+VnXw1OaPRXNTqpp84SZdvSPu
	QCZz1wD
X-Received: by 2002:a05:600c:19cb:b0:4bd:8449:790b with SMTP id 5b1f17b1804b1-4bdb28a9c0emr131262345e9.5.1797863056423;
        Mon, 21 Dec 2026 06:24:16 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a00::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm219126175e9.11.2026.12.21.06.24.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:24:15 -0800 (PST)
Date: Mon, 21 Dec 2026 14:24:14 +0000
From: Chris Down <chris@chrisdown.name>
To: Mike Rapoport <rppt@kernel.org>
Cc: Mukesh Pilaniya <mpilaniy@redhat.com>, Jonathan Corbet <corbet@lwn.net>,
	Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	Pratyush Yadav <pratyush@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	kexec@lists.infradead.org, kernel-team@meta.com
Subject: Re: [PATCH] mm/memtest: don't overwrite KHO preserved memory
Message-ID: <ayk2jt7v0xBNMyJ5@chrisdown.name>
References: <c703bd46244910a2af6dda58277c4bb101204103.1796785170.git.chris@chrisdown.name>
 <17071821-3202-4010-9e69-11786b35192e@redhat.com>
 <axmSHD658nhKrC8r@chrisdown.name>
 <6ec93cc3-c6a0-42b1-9e01-23526ee7e13a@redhat.com>
 <axxK87BxpolmhEgv@chrisdown.name>
 <ayPnKKOKxFps9886@kernel.org>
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
In-Reply-To: <ayPnKKOKxFps9886@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Mike,

Mike Rapoport writes:
>I don't think it makes sense to memtest KHO bootmem, but OTOH a KHO
>condition in early_memtest goes against David's preferences.

Yeah, that's fair on both counts. I'll drop this patch then, and we can
work out what memtest= should do after a KHO kexec when we get to the
iterator.

>I like the idea to have a free memory iterator that walks the same regions
>as memblock uses for allocation, but I wasn't happy with the proposed
>implementation [1].
>
>Let's revisit it next year :)

Sounds good to me :-)

Thanks!

Chris
