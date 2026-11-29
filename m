Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795996379;
	b=XI5sVw5CL969cIhJHRoDyoINfpfeBQWarKs9x8l2vOx7SWkweCB9NRlD4CqR5OKS+tb4
	 mSAEEvi0Y5XDjDWCmnFpvGRT+rdpabvLT2vyZDPKzck7foixfqFv4BtklSbL1dnhOpNF5
	 q2YSDtc0iQiyzpkf91Cz1GkWASZcx5vO4JVk378Kikpuxb/iS2SWVfc6/czW12icVKD28
	 sw4891etYqjmHNKB8tsEgaHK6x383VvT4MQCtOZ9mq7fVATJ81a8iuYyZ6vI2BOFoROPu
	 OR7O7rFe1sS0wmGhn1UNkb5+MG4MXPAi19/vOkAMvEaA00v3wxZRddOuop92FDGlL3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795996379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HKWlEFe1qSqF4zp9cN8cbbxyL9PzRfl+ebrHuhqREjs=;
	b=bxdcq1I3TWvZn/TMY2apvbKts/NYpKD711HuXy8ZwAg7ojJq6qK+BzfwDdWWUpWK747A
	 KXSUMD5Rt9yvCcuR60KdoLokvZCTxYWt4shupS0FgsO/2Uqq3Gg4+YdQtzI6KfF7l963/
	 t4ejyRzLeDUgllZWEZugR6Zf3ZndTZ5U+hGRpJb3KNh3ARLA7tBDb29n6L7cojGWP2Rja
	 KZIjO53yWFKjJOD0bdadV9dP6uxW2vE4sVr+O/ecZ9scL090xzzSaVyxQmh7JJ1QDharV
	 0PLF1MZ9i9ZModOtmhkwCfBzyIuokM2znZf9rJBYOrH1zupeikV5UrLBKPCeLR//lvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lOJ73jK3;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E327F606A325
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:52:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E327F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lOJ73jK3
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1a3c08d6928so14738005c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 15:52:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795996378; x=1796601178; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HKWlEFe1qSqF4zp9cN8cbbxyL9PzRfl+ebrHuhqREjs=;
        b=lOJ73jK3hRFKTThkjY//RZaSQH7oo35mmGRBxi0ipKdElp3iXFFz3/qCGYnzUUZ4mw
         YtLZkaDyfzGldHCPMaMH8zKgk9gNTmYR5byONrFnSEQ9MAbKYeiaJvkdBIRe5XadMNmL
         anuwhhpD7BOKYhJuAtJKJbTamgnPEC0xPhGZZqIuVlI8XZfy7r6WPxGw3uIUgprms9dn
         UBA0coRmxoEohAnF/pBZKy3o01WTeXj3fAYQBhHilCT6VW2HVzRx6E7BNT+RVfr1hHoW
         y7VP6k72xCczNs6POZUtpBbe5VceY15OOoGqKRVTmf79IEkKAQVN1UYI8oxZqPxec8Iy
         UgBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795996378; x=1796601178;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HKWlEFe1qSqF4zp9cN8cbbxyL9PzRfl+ebrHuhqREjs=;
        b=tECU8VoD3WKfkYHIcGnvc4I37SvgipiWPlFTw6vRWAjM6CBkzDBEvDckdOk4psX8vi
         G8o3p+LyvWZhe46IabQ2KKpD5gf3CDu9DbI1FhtHgBW0/e3h3lxb7C46l0CILqLp1tlM
         Xk+psoTrzwZDTjkuGIbfiJU9rRDwR7zDtGvx/XieK1Q2vzW0HVyKHAxfDblX81BnWTyH
         DSi49yt7/qo8BRBuJUXoTMHEipBw7zCM/OzA1RcnXFCV41Y78MOmmd/usZHN6LZUqqko
         06PojGNdJJGZuKSnqvNy1TFKrULcycChUjxn23l/+qPOiNYuD8CBdjoCoGuRd7HAaPp7
         8Y4g==
X-Forwarded-Encrypted: i=1; AL+hErFSLqeat8Csp03WzqUv9zJs6ql57leExQPq7j1SmaxQdcyCcfA0r65cRAXWlEeqxiXa62DeGhh0b+2HeHA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8S5Ch+zGasew1w1sLdrWYKGqRUehajpkzeKdwruUYO4nsK/7Z6
	H6r5X6x0GGjW2naEnsBaSg3Sf6D/GJl1b+jZQXPCYPP1Kb72mp4bdgoS
X-Gm-Gg: AZFdTZfMRkuV3iMbjzImToKl7ETsWg9h5A7oKTHIlONVl9Bjs+mWmqyrL3s2MtXxX09
	jsmPgPwHsqh0ERXgAyO4Rhpw/BVVQvbOvFzDPQeeMaL6NkbQ50OIsOG8XDg83D87dBvWsCG2PCo
	RcSCmunj1cA9S8D+zsUI/8qmBc1X8ynz82vrMt6jWuTXFYO+NW/mnMgcgf9j0ePJYr+vuA+goa+
	9UrbXy58z5Mpe5X83C9MTyV50OqFu6IOgVKZ7FruuV/PGV8igfApq+7RBo5QpVOtb7cfL+NdZSa
	ZxhMOTBevDzqhJkALNQqlZfrefxdVU+Hbm4F1F0Vt6oDBgXWJ09NDQuVQ926JzjfDWu4qe7sPtb
	9JIm4bfMDCMX32DKZ2bucpi/Nz2vn/MV8lu3kMi0LcSHx1B+4KuSmupiwKprYfehAQEHEPe7Kk9
	P8g8kpVEVRSrPcRgYfMNcxnSP+p0YhTajrf0Q8+fpHPQRLZyt8z0RMZjaAjtzeytfzyY3ORG8mA
	/IIagEXMVYKGjvh0XoUMiGDXJh57MpD28SW+3hZEpiw9F7jw6/G7xN2BOQch3BZikHR/cutHGod
	IytAyv6ntNlw+xi1yOOw2uQeLIdMlQ8efpMtnvdHBy0kgnF139eWeZ1dPncNaeoqhA5OOPx3rwt
	uOd6ElkGHZQ0=
X-Received: by 2002:a05:701b:4513:20b0:14a:d8fe:3390 with SMTP id a92af1059eb24-1b5568cf65bmr29867803c88.32.1795996377613;
        Sun, 29 Nov 2026 15:52:57 -0800 (PST)
Received: from dev-oss-0.tail8d7c7c.ts.net (c-73-70-201-200.hsd1.ca.comcast.net. [73.70.201.200])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5569bffd2sm68432403c88.0.2026.11.29.15.52.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 15:52:57 -0800 (PST)
From: Qian Xiao <heyheyco@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Matthew Wilcox <willy@infradead.org>,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Krystian Kaniewski <krystianmkaniewski@gmail.com>
Subject: Re: [PATCH v3] xarray: fix index jumping backwards in xas_find_marked()
Date: Sun, 29 Nov 2026 15:52:55 -0800
Message-ID: <20261129235255.848478-1-heyheyco@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128191203.6d8a42b8a55809048367f903@linux-foundation.org>
References: <20261124213424.2224554-1-heyheyco@gmail.com> <20261126190847.3064508-1-heyheyco@gmail.com> <20261127222110.3755894-1-heyheyco@gmail.com> <20261128191203.6d8a42b8a55809048367f903@linux-foundation.org>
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

On Sat, 28 Nov 2026 19:12:03 -0800 Andrew Morton wrote:
> What is the relationship between this and Krystian's identically-named
> patch?

Thanks for taking a look. Krystian's patch is a4e667346a8d. It only
changes xas_find(). This is the same fix for xas_find_marked(), and it
doesn't touch xas_find().

> The kernel was not built.
>
> Well that isn't encouraging :(

Fair point. I've since built an x86_64 defconfig vmlinux
successfully, without errors.
