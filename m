Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844917;
	b=YXXE7o0XeYAgEVMDsF4mvSHBWhKdk3WKvvgjrP1MzZXvTQaPgcn7SppCa9vXbN+aPJ6B
	 9S34aoQ55et9p74OjXwjDIQp/KyaFAjXlXwS/kVVIdI9o4RzccORtlgj1hadln8TFEtdE
	 b9vjyWg17bZADVDd+HyfBuhZUj5sA2ftm0UTQCB6tN9o6KJ/OAWOORmnS7xDLdLm8prxP
	 3M7p0Giz+BkP6ol+G3PBwN2Ap/67v5UE2NDS6gdHOl7j1BJ6e1EuOg1LOnQGr/dON6BWi
	 AQzO9IYCf2vrSyRj5qwTosLd8RykGHm7Rk+iTB44rEdPzltnEz3NtYPs8kR4UZcY+zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Lk95l/a7rqUJgiCcUh+0HR/KY7IoJFWtaUkqFWmysxE=;
	b=cpGb+0lY7ITSDQ0FeMHmMWwfWsrSPZErtNyotP3ZjQPHJbu4PFYVwBVkyweXFtkkfAh9
	 Af/yZ9mBCJjb+3LgbU8Oe6N4frOOBHgYcM96+vFa4BzJFldEP34P0XafsBenAzqOTkAn1
	 1boZ8OwPEiS0AVousdZcTb4K7+0A2EU0v60JqoX5bnmEkbr+wlDesCI4jmvOZkEbA1G+C
	 2Ce61qPkrjbv2+/b/BR75V2lCefWA0NMUBHUgvqsL8Fik2/3hwejPGmldZ85heEvAb616
	 0KDKYexyNYgpjgcXUCWN1phxn1eApRONPmOGSmAJ7h21CGrjrnWsnWSEOP8P7Cj7ZgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FWBvzy2d;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDED2606A33E
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:21:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDED2606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FWBvzy2d
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e23e2f6fb2so1710982b3a.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:21:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844914; x=1798449714; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Lk95l/a7rqUJgiCcUh+0HR/KY7IoJFWtaUkqFWmysxE=;
        b=FWBvzy2dNSHq/O+3EyykumButTu8/jFoY+0i0WDgIajadPSDpykLZ8dlxmJWrqWBMq
         cCqjtOzgNnJfg8FqpgKdTTFhwRwaTOy5gpwPWPOut939vnil+xGIjeUnpgN01cR704Cl
         WKN6QUZmkaxOA51iEVRi2C3R8N6TfxQtsjFSi/FRdcAkH1mNi6lPWhuqNSs4jZtSPp+e
         PHYiGH0K3Cn6vggqHI3ikxfoh5g0arqHHz2aPgpeJ9kKc5U9dsKwUqOKSUIw+IxVfl43
         yhaHlsazP0WzN7jJhONhmPvR2LEES2+bEOP2QtDtKHLevt6itYp5h0gSGc59KCfPBz3s
         NbPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844914; x=1798449714;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lk95l/a7rqUJgiCcUh+0HR/KY7IoJFWtaUkqFWmysxE=;
        b=sDNDqRNqofe9X0uoqeNazPwuWkwXbsUWiy+mQGbYBgK/3mo5zQTJPBv3Df29q6RE3J
         ocxZO/nwKVkjOyaTMONmj60tBZKfxUqwhSgabcTzPCjzXrnHAc70It2HGG4OQmrHokFa
         KMD1F0mUssKov7ztdeRCe9KGHcF1OFo38NpoNgK//f2/u+vsE5BrEYMHa7UIhTImRdmP
         WiOFdD/80BmkptpKqybmkod/lVdYRLLNIOSO1pAUCRxoT5ppw/TAfOn/jyv89TD682ry
         qlfMPw35LPpx7D6pggY/SX9rSrVtUgIOlT5mnTqzXDXGIBcuDm2CWOka44RCpRFbXc/m
         A6LQ==
X-Forwarded-Encrypted: i=1; AL+hErH+DtG/dwXbOZ7JD+SLKZLqWJwixSl8jZCqr0dlJvdBH8PXbnJaIurKavpHVnXRJkzjnDP6tcEmFDYNUb8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+enam5ybvRyd0nQU7/X0ya88JBJACYi3injFkdcfkL6wB8huL
	RGxVyBGSSRkqIfNXVg+C9Ff401YWvomFJDXMEEz7CqVa+zKKWhhccbwU
X-Gm-Gg: AZFdTZf2avbj/F063116wIhb5XuiYkW3xELWY3WvDtsVU1wmlNYuQcPh9+z1m0kbUNN
	2eViiHcwwUGOTd6hEau88tXvmhvXRE4r3QehKPYdaw8irFUxSV0xwL6bLvZS3peVqvHZ5AxHcC5
	45jqjQJo0GuPCTxdTlxiwL2iJJKlaw5dhCSRO6QgK9U5MAuxWBZHZLj0WahR18s3zBkS3dfdOuf
	XdmmQfBwX27R9iNGfsZPjBRWf3WqfeowKR3usUuKNS50waJ4krZkos6FKSbVU7JI+IO99PLlpFL
	fN/SIJQhFts/ChTjjDDarM1cQvPZXltEKH4dzXGlGQ6VvvmxV5RVmC/7HLRB1WT044toYnkFRcz
	s/QF2BTErJ3PrmDGkPMsn7K4EltLzCL9pQ/uWPvdMQRTs5Sd7a9X529YWmBPJ9m4G5JP/Ga49FG
	cM4ZZJc8q0w28HCSzkxfZeUIc4lqz3VOMAcXREsJ40QgDLDL0xJVbtqySppxNjBT248adAkJSpR
	AzkZE5H/qrTCBfcwzjBYGxaOUpw48hgVrFfaP5e/y1RV3vSqDljqwQe9mbl1TxhBxEq92ruLQ8O
	x7u4bihzFKYvVaks5cJXa1UXvNt61f5PpUpS2D7gIsZ83YkOufVBBh7fPEqrCv1wSkgytB3TRHO
	tp1uc4Q==
X-Received: by 2002:a17:90b:1843:b0:3b9:7539:240c with SMTP id 98e67ed59e1d1-3b9b4174883mr4229861a91.32.1797844914044;
        Mon, 21 Dec 2026 01:21:54 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.8])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462529bbsm5010439b3a.23.2026.12.21.01.21.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 01:21:53 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: Youngjun Park <youngjun.park@lge.com>
Cc: linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Kunwu Chan <kunwu.chan@linux.dev>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] mm/swap: mask the off-list bit when checking whether swap is full
Date: Mon, 21 Dec 2026 17:21:23 +0800
Message-ID: <20261221092136.44915-2-lianux.mm@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <ayiLnOAV/tueUSia@yjaykim-PowerEdge-T330>
References: <20261220142710.2727-1-lianux.mm@gmail.com> <ayiLnOAV/tueUSia@yjaykim-PowerEdge-T330>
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

Hi Youngjun,

On Mon, Dec 21, 2026 at 11:14:52AM +0900, Youngjun Park wrote:
> Reviewed-by: Youngjun Park <youngjun.park@lge.com>

Thanks for the review and for double-checking the swapoff error path!

Wishing you a Merry Christmas and a Happy New Year!

Best,
Lian
