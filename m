Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796162643;
	b=v8c6Jn1mU0+a5l0+NoXWNSXw+4ivydvVN6RtP33rWOyHFChPjgU2H0rMVCvHfrdKPbzd
	 ktUlPDc4C6mHdAuMh6xO1qOcuLgIIlICHpmhw3ZAMLQ40VI6NsWdySQslu10/U8f8reHv
	 Ep6f6t39fUZ2/E24NL1kO3cRyn9yapjmm7K/Dx/r9ANMn8XqnPMPiyuWYOQDIhVPMz08N
	 L7wYRDIx4hHlatRyvHVm2tN9MvS773H/BQRkRcHjbbQzQQUcew8zBCvooyzBxewpYcOOm
	 bLY6Vl9WYXn2rYL8crkT/c4R5RSuEG3/zsWSaAwLw4/iTgeqS2DUt1vUYpKzc6XPEsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=iLJqTZwX27ylKAPHrAPdNRabiA+f7y7a7QTAcIVhzB4=;
	b=kxq3Ovsj/Zj2XXE/FKR46aG5Bc+kfKpkJBVkAcdxfPyeF4kN8Li3UjpqBdwPmxmsxxY2
	 GLkq2z/QZPbJGpIcxl7vGE+wLsN9w+lC44i7z1C39dXXmG0ySNJSa01hCi2UIUnNZ89nZ
	 /DkEs/MFoZyu9gA1WGGk4hwkXZhlq1VzQLZLTfQ8aJiynvF2Of73kRQ8k1xxv/AK9NDnp
	 9BvpUbqCpZYoioCKgBh/lQzNwLTkjoUXmY/hoEKl8TNtUIjZXy8qskHSl+HYHuBQCzC+X
	 N1M4AztaBIUlKBF+sVBQ3gfFv/jiRjMFz+dztKeRM1ha0q1ux4lvrT8QWsTe4hzqy5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ogevcgt1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0C47606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 22:04:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0C47606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ogevcgt1
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b589050416so5848735c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 14:04:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796162642; cv=none;
        d=google.com; s=arc-20260327;
        b=X5yIzynTqQjhmC79gz/2bul6qpFdgS4iCxh4wbQLX7lAxS1xNsA+GesWxLKIMOMmmj
         xkUZ3YeE110et7uCZ0XYyNPqnfwXTYOxgcHOm4Z8j22I6HhgJjWr9wylYWb7LBKOAgGm
         Imjls9XTVSr0lvS9cj9ZeQAK2Co2nOYDqj8IDjXnX8loMr4MypaRYS1E+YsgPN0jAaeP
         OHFh2+oXEiiCVMx8bSzsIp8UOY1zF0TU0vcJfiUnYbXgi0QlWDi5b0egqJdESVQKRzR3
         BBBFf8kB3zU0+mhWfhq5WX6vPqPpZ/r7IWGFI8LAvhE3WqW6vYhsgwAQtsdFE3AyP1RT
         qkOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=iLJqTZwX27ylKAPHrAPdNRabiA+f7y7a7QTAcIVhzB4=;
        fh=R4bwze6k0nDP5uON2L4punFKLQrw0sdIR3bJp2wBAUw=;
        b=e0C7LsRxulsiyQ0kBv9FnOnFpFizyzSb3qpCPROia3+taqGv6WxzHOwdmqovQmwWKP
         rrpCnw/JS+feC4DbKy2mv86a5elzyJdA/XBTer8j6OgyIea3W+x2YSNe/VOIivPSKnen
         NW1oWAbR/eDZbtLhrXb+rOww/NH6/wBXPbE64u6O5EDWlZqb24CLyw4kx6iHcADLyopK
         Cq9OdWXHPoaghgY3xkpMvGUAYnUzeN19bPqsIW68+3BaZ+j+Wh3lzTvRX1QBmYHsw2cf
         4HmeMIYUAbSesB/WfoQdau+WOxdBC9pSP3I+xEP9A9C/mmSH2cQB1HdIVYDL4+CwWGyl
         CDkA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796162642; x=1796767442; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iLJqTZwX27ylKAPHrAPdNRabiA+f7y7a7QTAcIVhzB4=;
        b=Ogevcgt1zAJndKG+PWb7jhJPUCWK1UN/aOODjsYuwG7ZU+YsKCTHE0yLbH6njpAZ+Q
         xWY2cYfJ25vrBHx340DpSC5YBSyrkzxoZx4Wzuyjwu5g6ZbL4Xg/HDE6G3zss0oDwIco
         OCZfypSxQ1XbF63OKZdNhf0zMbrQ54fsGbF7cDvgqF27SHcc04h+PD4nQcyws0gzQPBB
         8Y8kJm5ZRDm7orScvtG2v8+/1N6WzRLcjnwYgbhWAA5gPUiVsEUTsBHtGDJngeG9Wyd8
         QKV9Ut5453xAd03avF0z/Ajvt+rJLiL2FJmbFszZ6swlZXpjRbVWf+WQ50bbIShfFmq1
         6rLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796162642; x=1796767442;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iLJqTZwX27ylKAPHrAPdNRabiA+f7y7a7QTAcIVhzB4=;
        b=DfQFd59MXs/KJa+M5ql6mJOSOCyHIHgecV+zU5EuFQ8DYx5wm7QxAria1zoS2mTtmi
         IjyUj3kMxizVHBwAHko7Nmng9V82uwno7QmPZphRfAtPrqDJgnoZJmdXl5xvuRuy8cC5
         EXYKb7EYot8Plp20LP0V9PTUok89IVynQrYdpXuZavY/eYM7vgOY0R/SxlfU2/ONRVJB
         MFVE6LyezF+C2jWXUJVgCWosL6ltLqKs122a1InhVlNTBJm8b5Qaqlw3QWdm1XiPJeHV
         6lhSBhZQaHSkPjsI11k8DSitlWioaLoM9Gd/OmGiYvc+Cl4GcMK+MfGW1FjceN/6LBQs
         BYmw==
X-Forwarded-Encrypted: i=1; AL+hErE1Q+8AxCGjxXDniTMZzmSWpMIakpdzbsyNZ3Tj8nMJPN92TT9jZt5nVzus5BLCJ6Et0mjQejDVaJ+Hgok=@vger.kernel.org
X-Gm-Message-State: APuU4Z+5mrfga8dFXmbAQsYwZoEPkByr/y5lgNMLzqPgYbrrMUmxm5SL
	9ytmDbNQ4mS4VF0bFRB25DnSoHVjtqTaovuPwHlUgAGF3l/zdyt17K3tTTsOKFndXiYkK7GUjc9
	wtsqnm61WNRJotl7yEhTb83V3LF0A/Kk=
X-Gm-Gg: AZFdTZf6UrMsrX9BDgGCdFSxz92jPmlC9oI0VpYHuU8/OjEv+6ikIup70Jcer3gJ3RR
	nZbeoXFcC1Ecz7o5uLPKx3zCdR9nrCRjr5QBz8i0PSm4giDaththkOly8Tk8/Q0J3+eZMMyudsi
	tYu+wo7/ZNcOgAd+McBMkZJ2lYkWOd4UNUQBmDWwBUlzgnblZNjBMZxD3bsf/wEnxs5xBfar14U
	ozFicqNwDSe4dkDfLq3N7yo+NQQLf9YGNdWigxWJrgRYRPeoXN5hpp3AVBMCN2pYdUVebyDS+r3
	Uni/3fWlol6pc2VMOIvgjAoRWwA7uLDZVJ6rabTYXwaB3d9kBaDlNenMGN1i4Y+TqH6VCiD8k1d
	LkjGG9CZ6jfx23oIMYH+lxOezuF0ihwru76cP
X-Received: by 2002:a05:701b:4503:10b0:1b5:86ea:6c01 with SMTP id
 a92af1059eb24-1b586ea6dcemr21494526c88.5.1796162641862; Tue, 01 Dec 2026
 14:04:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-legion-lighting-rfc-v3-0-15c55d9f15b7@gmail.com>
 <BYAPR19MB229323713AAFB68EC5D8443EFC402@BYAPR19MB2293.namprd19.prod.outlook.com>
 <CAPKD0HfNGqFcf8CwMDX=XnXRmrpcxM-bfy3n+HHu=3=Dpjjs+A@mail.gmail.com>
In-Reply-To: <CAPKD0HfNGqFcf8CwMDX=XnXRmrpcxM-bfy3n+HHu=3=Dpjjs+A@mail.gmail.com>
From: Ciro Pedrini <ciro.pedrini@gmail.com>
Date: Tue, 1 Dec 2026 19:03:50 -0300
X-Gm-Features: Aa3M54pjbsnyIn_hRhy_HAQ2FzJkflNRbsxfhJiFqXC6rx4AloWKdNYe1tjccB8
Message-ID: <CAPKD0Hdt+VKAM==UJt+3tn8YzSdio7xzdvxCKfnmSq7MgaiZ-w@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] Keyboard backlight for the Lenovo Legion Pro 7 Gen 10
To: Marco Giunta <marco_giunta@outlook.it>
Cc: devnull+ciro.pedrini.gmail.com@kernel.org, aer@tuxedocomputers.com, 
	bentiss@kernel.org, dcemin@nvidia.com, derekjohn.clark@gmail.com, 
	hansg@kernel.org, i@rong.moe, ikepanhc@gmail.com, 
	ilpo.jarvinen@linux.intel.com, jikos@kernel.org, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mpearson-lenovo@squebb.ca, 
	platform-driver-x86@vger.kernel.org, wse@tuxedocomputers.com
Content-Type: text/plain; charset="UTF-8"

Sorry, the v4 link above is wrong. The right one is:
https://lore.kernel.org/r/20261201-legion-lighting-rfc-v4-1-02acc82bc0b6@gmail.com

Ciro
