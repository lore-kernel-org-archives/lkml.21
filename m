Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534684;
	b=NKRC0XQmLWYQHQDhRBoeVTMzhX3xq2wr4phZxM9b2mNvzoMbHqDyc9D+6qT1jFq09azu
	 NXetxBN2NCmSO5W4x1DxilO7gb55pvvtd0iSsHlF4ctq2khNgykv3zQbCNyVvOlEpS7PN
	 oxfzFd8Jm6Mfzv3+A/zxU14coxIYEyoOh1NqKCMyhrNhJqdIQWnHUFKxTzazP1+UQ9JyS
	 GpoIvvsBR8FR4y5itWafPibeDVKKb1YDnJpfE5jQg0yNPflT+K4DnAyK7GA4d4jsukIIK
	 j456eKaGReIEXIZmKWtkCWNsTtzm1fcz/f3EA7ygOBn9U3frcqo1VnwXWDoE/EakPfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GnYbrzrrEaBaG1ncpwg4UM9WG1c8G2vWyNkv8RjpbUc=;
	b=uQcxwrRaC5+eV5SpQyVWyAus+EmaYmXSRIv3lss4Z5MP8LiY5bg903UgGSPILX2KiRu2
	 XY3O4/WHBYykZfMmHSkd+ZT8tSZN8v2pApF6QOHNjtgO0vpNbgABKLQE+ZZ2fbokc8hZM
	 TaysLISwqHJUkC0F36Az+uOuMA0nJYH/6lW69rP8LDBAaINoSazQoAD+f4lOn1CjpXTh2
	 pX7lTqAQTSQdqL0p2nX8oidTfoCPLScyLDOHn2biVMssOsE8wKNTnNw3mVILvLPxR9cSt
	 hXMYPJMJSSvO+cc+6XzpEtHEOK5aQ1bQlbp9ybj8pjGIw/sN8+08PYc4ZfytZr+gR7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kjs4tzAp;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AD93606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:11:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AD93606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kjs4tzAp
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so512556b3a.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:11:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797534683; x=1798139483; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GnYbrzrrEaBaG1ncpwg4UM9WG1c8G2vWyNkv8RjpbUc=;
        b=kjs4tzApO8vFe+R/UB8U0q27y03LnXr/w79hWvTDFWDdPgV5+gMzOTNviyt0A87k/K
         UyRghsJq9b3FS81DVJMbDEZLddJD3SZf+Fmk3sA4HRDaYf7PC4kj4tFsvYv2zGGgbN5k
         kE7Q/6BqkFUiG16FASPKONVApX5tS+oeT+CN6Ah0pJUk+8Q2OH95tEAJ2GuS3P+T18Us
         qZDVxD5HJKMUXyCIn1hS40QJyBTf5p6b+ThBjIiNh8mbb1XN6sF/CUlIuT1maobbYNvR
         0+OJofs2s38OKU8URHPHSmYVyV6qiOnh6KPn/aUJMr5nyqXTHGuHQCL40/YRRw5o+VVE
         6XYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534683; x=1798139483;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GnYbrzrrEaBaG1ncpwg4UM9WG1c8G2vWyNkv8RjpbUc=;
        b=oiWvJ66iw1DXGe2Jk2kO+bvmLD/0OgVeJOzLVbNtT/2k9YMJ1Cj9e3eJ2s5OfhLkQ+
         Ek7HJ3fF3ysGsRygSL8Sy9nH7Cv6Vmq2B+k101pkPyXD3xy6LyA7dZkNdAnD3SDDuL1e
         imT1xILM5wwcXiJu/JGMFjpeGZvAk2n82drrRV2tl6DIfGy0wEX4jj4MPWoZmFjj20Wt
         q3eK0gFZrre0wULQuySKLqW9OIh9XhlO6XieDzuADdPiWqrLJ6ME7yhy8D30+YD5NBzs
         j+i4D/YvKGM7XXt2ZNbMyV5/CUlQnRApBE89YSEreEg2/t6oabZ8Q5YcIw+Hyr7JYCiL
         iHZg==
X-Forwarded-Encrypted: i=1; AL+hErExcEgU5vDcypYlpPw0pXIt7rXEk2+mYDFNZgdi9K525TlFwx4MJVHKy42MTSn36TPKc4ZfZaYO6zpVJ8I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCuxgMjkLURNOSM7mssQ8fsyqs+5jrYWzHUUEqDZcVrk8V8NaT
	m7+h648FdaC7DKqM3OMdMViVgW3vcwhFFI06Erkz6SNEbOg6AaE5VjnZ
X-Gm-Gg: AZFdTZeQ8xzwmn1xVoj5ezhuMjGY6hDp71t0IXz4rKlFojz/ru3+1L2GzJ1lqX0LU7d
	UZEz7YSL4ZAbQVkliqKlQqzKkNfwc0O+TzytAveDywhLYU8KBu4V3cLBFG00Zx4xuMnB2QLBXp2
	YUQtHYgdx8yAB6m/g1/lGnVUcGrOfeQFVZxeu5fWPzXgdQRnc8A5VSiLGwiLxALdTnZ3QiYZ+DE
	YGDnr8y7ZQaqifYKGu/169aYMbM8TlvXyPU29r5lslB96DxvITiuVeh5LIjGA64WQrn6b4FbQQA
	/LBBqhj2QLpjPFmRrtrmNb6WforEiSPN6ZRyiCx2hXg5UgkUDZVnOFATrOcYZD9fXOzuwkmYIqR
	pjbnPqfO4bMMSQ1PVEngxUYgIYszKc38W8LJfmY8osrCOfcNVw4YK5Mu6acBe853iThc/dhSgEr
	8wOPq6KOwflM6brch7AmQWZjcNEaVHeIjpnJ0oQQiUaT6+zXyLMao53dr4wDZQHBtqWL9pDHNd1
	GOGNY6neDE7yJlFFUwDqEZzwYEFJoZ/TzLhDEwm/vIXcY3w4MCM4VFvujEOrHfMslCuxPdQaChc
	804S91biI964eu6kJAG87CpyLsoBA7GttpZ4U5jR0NNMqNEdYoFAXBe/p/ldG3+m24PnGAZj+k1
	yMfVjkUt+jBwrxCviKzvBasA2+1jD
X-Received: by 2002:a05:6a00:4fc8:b0:8e4:dc51:fbe6 with SMTP id d2e1a72fcca58-8f210636f51mr2305261b3a.37.1797534683315;
        Thu, 17 Dec 2026 11:11:23 -0800 (PST)
Received: from localhost.localdomain ([112.158.192.173])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970363csm9143442b3a.10.2026.12.17.11.11.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:11:22 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 2/2] media: rcar-isp: Fail buffer preparation if the ConfigDMA buffer is full
Date: Fri, 18 Dec 2026 04:10:56 +0900
Message-Id: <20261217191056.3522347-1-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202170606.GL3157946@ragnatech.se>
References: <20261202170606.GL3157946@ragnatech.se>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Niklas,

Sorry for the slow reply.

On 2026-12-02 18:06:06 +0100, Niklas Söderlund wrote:
> If we can't think of something smarter I think this. Or do option (a)
> and switch the writer callback to void to make it clear the return value
> is not used.

I'll go with option (a) and make the write() callback return void.

v2 will be three patches:

1/3 account for the header in the bounds check, with named constants
2/3 use the same constants in core.c (a pair is 8 bytes)
3/3 keep counting in the writer once the buffer is full, fail
    risp_io_params_buffer_prepare() with -ENOMEM if the count is above
    the maximum, and change rppx1_reg_write to return void

I don't have a board. 3/3 is build tested and checked with a userspace
model of the writer and prepare path only, and I'll say so in the
patch.

If you think of something smarter for the handlers, I'm happy to rework
3/3.

Thanks,
Hyeonjun
