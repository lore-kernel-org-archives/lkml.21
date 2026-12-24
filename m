Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075809;
	b=Hhb4k63r+idqgvbFDVP1hsOYofkQGhM+U/pOe8uTeiE0s0cPaUCL62K6oRKTFytkHG73
	 ur9D3c6wDNCp89HyCPi0sLXrWilL3W9dHW9zlzLpxKPr7K4TUfaqMpmOn6gx9Hgd7EHA+
	 t7EdGNtizVce6zkHbOg/zsLFrh3kkJLC1PKj4YuDAh88ec+wNC9Ak72KPPS7nj3Y4Wi+t
	 35uW65hYe7Hn6sA2mPPY4cPu5Pi9eLtNZEdMqAMIh24rqZ2WxhNgXAOwg7YND0i2lPvKl
	 p4M24IlgsO8b2hkPHQTJ3TUvde3PaZCMYL0hNskSs+snPbZoOlX9k1HASU8yr6TJHPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=mMu+ryPCozmgYEngU8z7Jh7wUaGV0teBQzN50J9hUrY=;
	b=ISzAcBD5T+dqnOQVWIOUciKdvZQJl39sEiSxIKyfpbEpIxDYZg3P+CIGcj75/3R58PRi
	 uUPO3oFU8OqRfDHXGHxlk33rnvwQAsDK9wb0oRDBR1DDjswAAltpaWkEkgESwSwTF2sk7
	 UzYspKdUI+PtwQIs+aA8bVJt2UKribb3soNgRP47H/z7Dk4DxAr8ke9kk8MATpe34c4Yo
	 75MiMQ6JCk4+KmlyJTowQ8Du+IUtuFV9B3LyISw3MJT/rL//+Rmfv1kFVXfE0i7zPjZzF
	 jbvPEMQ4kAB1M8stsiGMTIYq1SPQYe6//hUJzT8vtSQTedrYVIASqDrGZtNCVcHT6sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dzSOltsL;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1F59606A337
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1F59606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dzSOltsL
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so22207455e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:30:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075807; x=1798680607; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mMu+ryPCozmgYEngU8z7Jh7wUaGV0teBQzN50J9hUrY=;
        b=dzSOltsL11pLm9M6IzvfGsRQp2SC4lXjLsUdbHchbvbHF+ZOnNhA/MPB28OiZfW4RE
         xl+VWW9Cb1+YpZ6PSt0ofIIOwA1ZFqSnTv3eDzwdOA43t5yUhQq7/c2HfVfZzzv8dD8E
         ESCBuSUvWufzp7J60vjci3go8c89Yc3JWI5aEHLF5M8zfCMzQ9ToAS0BvZKf/1Df08Xk
         6GZXH6DFYLGkOGIbCw+2NSoL/ZIxsdRppk25bjYZ7jJsBQo+IK5iJmUjatxaOl/s52cC
         NlpyrxSWBhm1y2lxiTt5ZYCkX6eLhlaBRnSQE5dfC8+RiJP2pSXpZF3ZSucBGDgCyYj2
         DPzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075807; x=1798680607;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mMu+ryPCozmgYEngU8z7Jh7wUaGV0teBQzN50J9hUrY=;
        b=AzqnlYSYft6nkURk3VCew9AKOTI95MPACVnz085Tk2I9NqZhpNuT1vH9CgRulBv/8E
         3c8gt93RsojohB0IAjLNOt6cAeNSRQElaPI0cXx2nt/08sOqB65dtO7uhNtBq1YrsesR
         5z7y/vFvOHNiaVZ3rReDLMpnkmJ3N1DUdjGnr0JjbxgsYSkRJfEDKv40hX8oM8AckGGF
         6HfdI5uY09c8Cqtaz37HQ4QHnyCFdrRr9C+hBKHfhSwQYwKcTSjrIVe+7ZiEdzKEaFUE
         zeNUb6UP7/RLP31PpURfiQINo3gWKDVBJ8IuWSckRJcIc45eUMwq6r5Zz1TQ0jzqYL6C
         GSGQ==
X-Forwarded-Encrypted: i=1; AL+hErHCduu2N1Y2lPhtlBVmfTT4LXfUwkDQpWym9OSvPlwTVbW/P7c+tlbTd6Rpsls4YanV952F9lRNUJy8c/E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoy9qbjkAdeJWEFj37qluTi4hreQ/Azxv0q4STr7unDfeLRsLi
	ghC3Tr/IVFZ8/SPKCT4Lxpu/B403LrlbyM5wzUWufm/+Ig52heXoL94=
X-Gm-Gg: AZFdTZeW7alESiwj1EMnz9Kg3TlzUGoRD3q2Ax5jErl+B0lqy45V7AoISM/gPdxOAzZ
	NgO/kUfbCyu5fy0sBop8i6F3iXStx5+hGnANAUTrQCvqBDKCxOC4MqEoQb+iS3nA6dI/8bF3NH/
	uCRix1D4iRB6o4bjAPyqTzh/K7OfsOojqXbUD5rftmhPI13UHIkq1A4e6+utkwwxjyBwi+2V2dZ
	TB0+8YznCmxiEVIpLpqGFSYy5WKZ8egMs5WqWFor3ecM07C2CWcEJFNO1p5C1LQtmhm5mraaFgX
	/kq1tcUD2YfMf5D6tcX8i9ey3sLm8gA/yLw46EjoTQM3m4OCZU5Ix1ZqfDwJYcN/Vgyh2QhgmJk
	YndVJnsfuVdKwhvnk0wsB+rdIi5UkUPnlcMQoGhHyrXU7zGiBgpga/2GlMYlXOErOhIH+CIEMIU
	KDSiGKFjkgqPTaAXJIYuT0VJf8EkBPoJk3lWlUgbdiHcWTan6k8Sikjbl3TCa7hbO3eYA2A8vo5
	JJGhFwq2sk1gb8uAu4x4ySq+V/o3Aaqa4JEESTQPRuFrnTrB+rvmdA8Hz1LMnTwDDkeCsup1K7b
	9Yqy6JWXlOdIsjqexVdIZIxzwlOqQYvErUXq
X-Received: by 2002:a05:600c:870e:b0:4bd:8248:bb01 with SMTP id 5b1f17b1804b1-4bdcf8ce606mr118573805e9.20.1798075807097;
        Wed, 23 Dec 2026 17:30:07 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm396382845e9.3.2026.12.23.17.30.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:30:06 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Chanwoo Choi <chanwoo@kernel.org>,
	MyungJoo Ham <myungjoo.ham@samsung.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yaohan Li <shunsheng1218@gmail.com>,
	Tristan Madani <tristan@talencesecurity.com>
Subject: Re: [PATCH 0/5] extcon: cancel wq_detcable delayed work on driver unbind
Date: Thu, 24 Dec 2026 01:29:58 +0000
Message-ID: <20261224012958.2464580-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261020154119.2568395-1-tristmd@gmail.com>
References: <20261020154119.2568395-1-tristmd@gmail.com>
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

From: Tristan Madani <tristan@talencesecurity.com>

Hi Chanwoo, MyungJoo,

Friendly ping on this series from October.

Yaohan Li independently reproduced the max14577 issue on v7.4-rc1 with
KASAN and confirmed the fix (80 slab-use-after-free reports without the
patch, 0 with it applied):

  Tested-by: Yaohan Li <shunsheng1218@gmail.com>

Any feedback or concerns on the remaining 4 patches?

Thanks,
Tristan
