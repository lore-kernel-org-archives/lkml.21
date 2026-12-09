Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786537;
	b=UsL2zHZmwgr+IZ9xuEj876BiJyB+LIq71D1t7yjqGBLw585pSBp17/5i9ln40X3BJ0oJ
	 W8Wn8vUGQXv2Ge7gOKBC4pPBqHpe0dt+PsMRQ7T9B/MlLG/T2lfUMJ6Oea8sa9q5JniXr
	 tj6Zk2aeJ++6Y07KjfkqiyeR4lpdS4cwPSI66QmmJyKXWym8a7t2PB1v6pV29bHEfo1u7
	 iRPL9mWjF9NPNJW0v4xXIsRq3Oak5DRk6BJ2A9dGbpxc4CLVUguymQMBapmq7JKgbETzT
	 MfOu6Cb6BU1woS4ZlXnTwEFo8BERgOJHxhkMH22wvQH89WMtW1AvFH5VrVDXrVXFN5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=HefDIafk5mqCt8i+hjIj6fSDI2C36WskefyYB/Luftg=;
	b=FB7iwtu3o4M/YgMpUoodje7uVyGEwppfoNbP4pMJFLtlBdA0j0rwTw4S1yRc6VxnJ62x
	 VOmB93hXwvCtVy1FtMc8IezeQ++ieDk5MFoxjjl79fKUJ8iU9ekMb4qST8YdUuEzdyChO
	 dwrK/OEjIwFWz1UDKaZASg8G2duQAvad74gUyBp47yBACPf+S4a3zq0gH2deC4auwNgaL
	 3eFbmMewW3aG9/z/WtfGd10fwmNjvD+6UH1xBaZJCRehuoHPHb3W1ErVpL+BmiYGtkU2Z
	 Myy++GUMQa0ef1uzySW/KBY2Z43KzZeBCGNsXm+u+3KzsFsyQ8iHWfxrUtCxgtXZCYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ZBvV9H7r;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43383606A33E
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 03:22:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43383606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ZBvV9H7r
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-389abda70cbso585885eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 19:22:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796786536; x=1797391336; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HefDIafk5mqCt8i+hjIj6fSDI2C36WskefyYB/Luftg=;
        b=ZBvV9H7raL1dq3IoKYeLnfRvMDAWjHPn9fE+q/SdPdOJLc8PMUVUjJGLU37SAmSc4O
         1VbH41OX0he6apFFms6enSGYcXSD11WBYO6uudazrtfs1vDXl4nqn+5toHt9dk/+7j8i
         /1EUWI8nntuSW8Sx1a71kTdW1Hj0ASECQi20XeTj6zNRhIMOFXaJI+6d+58BIyh/RA5V
         JoJMNuQSVNn4N8x/acwxwMbguihPewHYjCxwDbCBvHIhQ4PUqWg7JMURN/uTCDnd4Cuj
         ItdubMyFdy3+7BbZJjq6Vr0V6qtr3lP9qbZxAxwU1bjQELKnIMqO16B2n80BCeFXsAq6
         RZKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796786536; x=1797391336;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HefDIafk5mqCt8i+hjIj6fSDI2C36WskefyYB/Luftg=;
        b=JJ3W0N7sNGWHk20P0M/3KYod4QM8IMNumhV3uOmeVIioldjAXbyq2TtvlGrO1iOUmK
         ZddjKlmgqhnlfr1BIsBbBJlDsdTCgZCfYTChAtheNnT3Y0wG2Ghp0JO2RXsM+tfEwTph
         Y53KnIqLkbidNEZ/fjuYm3/25Ww2JYbhykceJfqBdWTKMtzWOD2qE764d5+pkRMX7Jnp
         rHhPCSmQhWxodi5vuVgiu0S0Ga7bgwMQEGFFZNjtZ0f0vxv4BA0Wuw1j+ESy6U8s0Xzr
         7k5Ey/q1mD18j+uFH0mR9rwFasiST+upGggQSfVLHeaLOtVdwoKp/Aoxh6P1krrzVYQk
         f+gg==
X-Forwarded-Encrypted: i=1; AL+hErEpjj8RKFuLuFMEFeiogEZ9Fvhx1nsBkaZAp0aCboRkr60+VZDrW4mLTIhbCwpdMOLRqxa+1UXI6cEWYXs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfXYVLCreZlLwnkeqSL4lffauS0Xk0sUrZ/ic3yzDyMxm0T1in
	mXjUpwK61o+edxAqU50j/k+W+o22iA1rbmCkZzIUhmqtoutuabLMDrzozT1QvgN9Ba0=
X-Gm-Gg: AZFdTZdVJkdTs1hfrnHfzaGTUOaRe4Xpr4GmXPwk+bnELvcoBycehQAAFow35AxDtux
	Kz53FotQ9apBjHtyFVF5gIDFoiOLImv28PhkrwforIdLhuyEwf5DjqAKSj3wyEf1CaGEr+ygKFZ
	EQmmlubv1MBhOQYGV6hwbDjL7OMb1LVNHK63c08RKfCCWJhIgimra8UqDfnWZa8+V/bGe/PUe05
	5IR4X6yCzWgkQmegNW8kn6lcyLT4asyl5WKJnxHf751rq8K7iJqEFr5C/VoIUv7zs+YRa9q2asg
	zuSwcM84+GcL5M1Hgw8/CMIxtuCLWJwpjtp43DgPdKGN/Tm/+6zYUvZRdYpaoNRGX7fWut+JdKK
	elKfJH9/LfKNcm0cuWypAYPn2Nq4AKHokn9OqAYLElnEXxo/W50CaIoIL+bCgGF5metnp2mBFx0
	roZWAJ+oGIA+w/0AjUFOF1Z0HhuvzB5WT4KY8Q//RVgEyFzGc5oJ3aUOV+DsoyBBi9CrfvbUqof
	TpldzgVb8rNizlN7N1WEDBz+wgIHLAa3/XVe3mDb5hKyrgoy3ccd3Oymxm2rBbmIMS3aVXEwZl0
	cQLLhmxGvmlqa09jBr3eELe3ya1kIoQMtEX8b0Lk5/0Oq0i94KpFShFPocCCc9QYmwmotgPMTYe
	ySYvvfByzq0oNUfhwj2WcxRPY0vNKmRiG9oHjX6adFFKBXki4
X-Received: by 2002:a05:7301:d89:b0:385:8851:fa4a with SMTP id 5a478bee46e88-389bc5ab316mr1678034eec.6.1796786536165;
        Tue, 08 Dec 2026 19:22:16 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm6626247eec.3.2026.12.08.19.22.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:22:15 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Josef Bacik <josef@toxicpanda.com>, 
 Anh Nguyen Hoang <anhnh.4work@gmail.com>
Cc: Prasanna Kumar Kalever <prasanna.kalever@redhat.com>, 
 Xiubo Li <xiubli@redhat.com>, Ming Lei <ming.lei@redhat.com>, 
 linux-block@vger.kernel.org, nbd@other.debian.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261201-kbug-l951-v1-1-dd4985088130@gmail.com>
References: <20261201-kbug-l951-v1-1-dd4985088130@gmail.com>
Subject: Re: [PATCH] nbd: use sysfs_emit() in backend_show()
Message-Id: <179678653506.15559.15868327590403583516.b4-ty@b4>
Date: Tue, 08 Dec 2026 20:22:15 -0700
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2


On Tue, 01 Dec 2026 21:41:14 -0600, Anh Nguyen Hoang wrote:
> backend_show() prints nbd->backend into the sysfs buffer with
> sprintf(). The string is the NBD_ATTR_BACKEND_IDENTIFIER attribute
> that nbd_genl_connect() stores with nla_strdup(), and the netlink
> policy for that attribute is NLA_STRING without a maximum length, so
> it can be much longer than a page. The sysfs buffer is only PAGE_SIZE
> bytes. If a device was connected with an identifier longer than
> PAGE_SIZE - 2 bytes, reading /sys/block/nbdX/backend writes past the
> end of the buffer.
> 
> [...]

Applied, thanks!

[1/1] nbd: use sysfs_emit() in backend_show()
      commit: c47a6596d8be8f6e79418d7fdd37510a1540cfa2

Best regards,
-- 
Jens Axboe



