Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531095;
	b=o3DxeT3VkZr2sBHAmk2swz48aybT8mnUfV1hVfR4Rrz+TyoiFLzIs66Mb32yPxX3XUQp
	 OurroNmHadRlaE5kUl4z2e3dCzKdUb3//7oWtV2GTbl1P/Yu3r+Ih8A2uwoL+ZvCuhJc/
	 llEdOVlYUYw+C25qeRJIZQs+MT7RCalVro7pp1pCynvisvSbRHRmhohLK6KhVzDjJiGVY
	 6rUf/bwJEX+QzRbUYP4p7ZOeaT3tzMLmLR4JeLLGwzycY0jUVpDXEmycP6P+xAAgXSaA8
	 3Nbly0usbW+frsOwet2FP8/za7ESa1tO8L1nCeHYCK26smxkBjOoDOvDjcVYnvBKG1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oJvVJavdaR+s/xWJkdndFwcWoGdoG3GO9g+FqH94dIo=;
	b=G+xDYKhWz/41kFbRsWUYBu44gWCUsQsnDUQREtA7rHQDUeDI5A+pO0c6SjjxyQU1yiFm
	 jdTwc92Gtq57AhJwkNYULFWXTd6Mppn+TNxccSnSG2MU5kLof4HAQs/UaGBMCOubmgg3p
	 ly7NYFi4v9Df6MiKZNFBfARuvVCKNK9pySTh0233vstHWS7gFWZ5LK61XSgR84XxtAUJ5
	 onwaR6EhyiD8SJDrWszPM8IKRoOvKvvWhRdyMk2yt6BpFy9xm2Hc82Ixg0HqWVcZ+6qJb
	 ZV1xQRSLJUXum87tdKrXC9ggx8Z4Ty9aYVyy7JHn6tAuxpDifYHhX6koSKcljD2aYFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="m/qyYA0N";
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 415CE606A680
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:11:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 415CE606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m/qyYA0N
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5f9938cso1199448c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:11:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531094; x=1798135894; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oJvVJavdaR+s/xWJkdndFwcWoGdoG3GO9g+FqH94dIo=;
        b=m/qyYA0N2MCN/Ur1dUTieb3XDWs/3awgvtNeTZ91+gEtZcPELjB6VLR/k4i110ZSyW
         XefOwaGjpKBIRMr6zB7/RcfbdUliw9BviJESt3C0UhDmcsCk7ZmUkyfbFaY8dbPlxq6/
         iJNkMDVDhsRzoy3drRT7LB/O36jXKfT+0hksnKn9iATp5vnnK/TaXTrHiSezsCVG6e55
         fXFSpTJAeYMT0qGZKCso58A/EmcdW+oQZqrvOMS2g+gPq2erBJvLrC4yzF1XpYHFvBmf
         kdjxi/p6ukZRpn0o/mFL/Co2NNfx9K9gh3JAigpzHoINiXHSw7uF/hLvO6QMGPQ3so+l
         9GYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531094; x=1798135894;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oJvVJavdaR+s/xWJkdndFwcWoGdoG3GO9g+FqH94dIo=;
        b=kn8R5seMHJrsfcyZVv9gSE4rKN+vpQCkhAc6aSVZsyIjz9kEZy18dB/mpGuKK/JF0N
         EgKL8/wzZ7cCMGgwMCHK1LAzsGtuPfBT9VujXETzz0xxDIMYrvWejjAaMEmtpxgpbLmk
         wa4RxkckqY5/pKGDp7k9+biilLQqLZzE8OKTBY+fi/yGg8/v293T0y5+tEvhXMm6i7rD
         4lQYmNCGgoBfz9dR82o/1p3TA8kG27WEzdE2/2TxMGGHiBkaVFum80SSNrY8WnaXukDX
         MPPOJGSl5jpIL2Z2iqDr1F8dYjWgwf8v20muMCh0qQsowbJDyC6sGHP1REXdiqXPNT3d
         Q2aw==
X-Forwarded-Encrypted: i=1; AL+hErGeCPy7r3IuiE3J8kkW1gidWR+hWHWQknOjtyfMjvtL5CcIwl55VHhGuzdBbmEINUYfhZvDIErpmzqxC0A=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4QsgjNv0vDnpOPuiULCxE5fJznpncjpmV+Qu7GnODH4dhkXK9
	b9Eln4r5x/6Fn2RNUj4m9GeACR6IwB3BOUKQd4HSVO6sgogxg+hmVbyH
X-Gm-Gg: AZFdTZcJB8DSoEk2zfW+qD4uIz39c7NBgQoJph4WkqH+lTHcir2XPTg+lhOhESe1vl6
	IN+I0b6LpagLQivm2wNd2YLIjZPZyhBBxUcwrpwS3BWEs++6oja+EzjWF3guXX++d5pRzdaIps3
	A4Cxyw/mw3LE0KLdhyR7pp+3U3zDt+BwctGsQXTQ2K6xXqsfZAAh+WWU3AXKXIGyfX72F4lca9U
	7F5IO1qikke3kss+8Eh6oWYCeAXwyuydWcmNYgeGotA5icKztdCk5LpYMrpBB7P2Atg/Fb57vSZ
	1orDxK11EFr2InZfFH6bEoRzDNYVi3pCt0Z0bw1xcxS4wA0jKpancRMN4qk3qo6hGqFUdB6fk8A
	6F5MQ9cs1VqXgt9Jp2WnEKAz4Qs0UmotdnElbPQaqWO0YvBmHOHByZQFa9kSCG2/RXhv8CI/zP8
	GTm1MpcGXXRtxa3C4Ei67ToXAN/3T1G3T4AzBoxmboplXmTsS+EfzGgJ/K9QJznhtBiKUzSU1IB
	TqMXJbidQnjIgUTAD48mwG+rhNn5csamGDqmyVFOtCzmqDHtvtUtBf5HnM+GZxy0P2uxcoUayuQ
	+Rpd3I012HjTnt8Dd23Pe2IKXBn67kDHUEKTJas4GnKw2HFr/au/76Lrq9oISalMRXxjDRRrBR0
	ngBEhDCSTHqZnMTZNQMPWBmwNw6S2VZ+Y
X-Received: by 2002:a05:701a:ccc5:20b0:1b7:7922:68b8 with SMTP id a92af1059eb24-1bc0a2201ebmr2368824c88.5.1797531094141;
        Thu, 17 Dec 2026 10:11:34 -0800 (PST)
Received: from dev-oss-0.tail8d7c7c.ts.net (c-73-70-201-200.hsd1.ca.comcast.net. [73.70.201.200])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d92absm19416808c88.13.2026.12.17.10.11.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:11:33 -0800 (PST)
From: Qian Xiao <heyheyco@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Matthew Wilcox <willy@infradead.org>,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Krystian Kaniewski <krystianmkaniewski@gmail.com>
Subject: Re: [PATCH v3] xarray: fix index jumping backwards in xas_find_marked()
Date: Thu, 17 Dec 2026 10:11:31 -0800
Message-ID: <20261217181132.2249852-1-heyheyco@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202170644.8b79f3de9e4e9c1df1b85e0f@linux-foundation.org>
References: <20261124213424.2224554-1-heyheyco@gmail.com> <20261126190847.3064508-1-heyheyco@gmail.com> <20261127222110.3755894-1-heyheyco@gmail.com> <20261128191203.6d8a42b8a55809048367f903@linux-foundation.org> <20261129235255.848478-1-heyheyco@gmail.com> <20261202170644.8b79f3de9e4e9c1df1b85e0f@linux-foundation.org>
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

On Wed, 2 Dec 2026 17:06:44 -0800 Andrew Morton wrote:
> I've temporarily turned your patch into a series of three:
>
> 1: add the test
> 2: add your fix
> 3: add a (needed) -fix for the Sashiko thing

I noticed the xas_find_marked() series is no longer in mm-unstable. Is
it on hold, and would you like me to look into the races flagged in the
follow-up review?
