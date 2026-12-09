Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786521;
	b=f+lolbHF6ZfBrMNX4kctxJutKsGMICMVidBifSMfL8QjPDqrUV1xHLBPWkLukok9MRJU
	 Y79VP6Mnm/wNTLmo+19eyZ+rBYpEAQZOZlb3kWZT7CsQkLGfiFjIz2yecxfE9KK+qoeo7
	 e/kXdeIN9k6iXRklNVeBUPHCUZG96Ofq9ZJN3K6pmF9+CjW/B+MGi9o57/ogKEsYDSxdX
	 I5IrFyRk9u4ObrkHhImMNICG+oCSLAOJ0SpH1zyafcZfI2vdE3SL0SpFDEB/UPNGRwnU2
	 7aH2Jqsaowbq2/auNl4tG0uBOPJn//oBFBt+rkecWpgJMRh9eZDR8QgNxEvjXy7wucg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=tbuoMMFY2XdqZDwE/NwFXYdwf0kW3VTo3NjOIIsFDyE=;
	b=Z1zSJumvC+Pgbx/3NFwx3ackWkOdPIBcnRiMbcOlno/kVaO3HAqMpb2TQIeck+bI2eKg
	 zkPmfKO+xeTIMdYBn05yT/rj/YNzz7H3BoVeH+Fdo/DJ6KjLhphd16/xFBL0IXBPYw86G
	 AAT0ycgNkHrmLOonsMTspqHG0UGdo9jwwQxodZcgtyKQiNasI9S4sn4NT+/cMdvlytbuK
	 kjIOFE8MGJJTTyO2QXECKuHxcgOvNKBG9/nXtWidP3TuWbd8thXg3aTunReBTAXmSlOIk
	 hRMTGtO5PQP+sGp6AoONm9bd7yA+rW7esVRGTGc5NeaLYmmGUfL/HzhrGjKiSd80t1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=SaS8lEwX;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B667A606A339
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 03:22:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B667A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=SaS8lEwX
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-389abda70cbso585598eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 19:22:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796786520; x=1797391320; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tbuoMMFY2XdqZDwE/NwFXYdwf0kW3VTo3NjOIIsFDyE=;
        b=SaS8lEwXyakOVHSEesSmyK3XEjV/7q6nWN6ENYVcWaxzeMa0jF9KPsj6rzR1CjdFTr
         GKDgG3lh/dQvcoGZoVT0U3FkqJJeJ9+a3E1IyVnsKoLP1tC0zFlQ50b5Ow60s1fAWU/I
         ILEFrMyQZbOdIPc08/QQuAK7JJ/TzNlJ21UeqMqtNPz1KV5L1QOWJfahCtvfPGH+jnb4
         RVeCv0eRKWR4v2dGchYLMluU2cC1v5eEz7LAXEh2eEdgjyeqtf9sez7KBG59sVF9U8hG
         zufjW1/8jn6uJDnpWgyOPwDsQTxFsec4diTY8pSLYZJ4WKeFD2fnjS13e1z76Q4a87iR
         krAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796786520; x=1797391320;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tbuoMMFY2XdqZDwE/NwFXYdwf0kW3VTo3NjOIIsFDyE=;
        b=fYttROjO66XXQpSLujaW3CxYIciYi8bHq6RF9cVxZa8vGcho6qwkeRwrbR5L5RwoV5
         hFuERYkllO/D3eGZrZk4HfcnmbsaswAxTi+mD2OmQUDRNpBO4BMweGOPLzT6+ev35Zck
         EsgwVxks5TgGFbNIAq0zIiTgV7SUPJRqUzjMAXsntO0dJXiMqw1zD6AdcWmAUP481Pfl
         pa/9McNCicP0N4qU3urAPUgM7YfUroBfJVPtDHy4OopafBqyMVaUJAdKMsFYRdRxj8T1
         AUlwRVavmfmkwYh1TwlsYy7z11fksytDWmfR08l3zQhyjPkhFRaM0kD0k8MMYglpwnST
         2Y8Q==
X-Forwarded-Encrypted: i=1; AL+hErEZkTZlTtKybWHZdgCSEx1rym9iULZARSluyJCPwmdkYTIh3fTNit99okd7FZ0ZaBlRFlLlQBHc022aD2Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uE36LHeegLeJvqBAluORsQ02fjcjNSgRwFjeikHbapuDb5RpkE5
	uycVkNyzDJGNKVmRjGsKC1HBwmdTErUbm0N3y/Qu+dcBcdjKmddVfo4wzrsJSceaqaE=
X-Gm-Gg: AZFdTZfMu6U3GAlLL2/rDf/SSvksKYcfSjTtZeDsEzS+ZOLleGpEgQabGJHK66Dgjun
	LbruILuSIxjR8osd8GyifLNuXQkexgsCnGwsapEFbz9vNR2O1SSHVnmwUI4aKSx0DMHqCJK8I5Y
	Fn9rtgKtqRKyfdiKSRNVMWoa8jmrmpZI2bWgTaSoUV/ShjAM1RIYVJ1rRFR0GuYuKqbFXLo6LmB
	e5px6/mnlgqEXAyhQb67l/2jz+km+i6ZmmaTKms/YiDZR73kI+0mfC5VFi3zfskeLa64Sl37MKQ
	eGEVKkhYbFWkMLZfVoNlxXgm5W5qItWu2FF8mzefEogSAQ/YcZrdPKmrvuj53bbSNKzAETeIETZ
	EbJBloSxQNbuw/2Thq7YSaKlMJgSXp+OtuImBSuCFsFVLyNaRpyMlz+grMb0xxw5db+h/Ch2mZk
	88mIjyKGMfIZGUTEZEOnuUWn2ZCFIX1PMqY13JD7dD8XIswYQy6u62rnGsiUKsMAsngkTeb76aL
	7856PwM3xxpk2/9Uu/3luSS6RFvjz+P6SOqEnrEue7IoAWsFHT6UME8pmOuVFHA02QMv3mOwRTm
	Y2phgmnI9CbWWKkV+M+I5MIm8KNdhg9Fsv/XllopH4Mw8kS0V77GOzGAiPOMQI7h8O+XtWTKtS9
	Sb/OSUIDSMc+0JC21S+8jXKntjqHThzoqWSG4ot/68eVBNuar
X-Received: by 2002:a05:7301:6190:10b0:389:9758:295f with SMTP id 5a478bee46e88-389bc61d205mr1239211eec.29.1796786519579;
        Tue, 08 Dec 2026 19:21:59 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm6626247eec.3.2026.12.08.19.21.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:21:59 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Bart Van Assche <bvanassche@acm.org>, Tao Cui <cui.tao@linux.dev>
Cc: hch@lst.de, Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>, 
 cuitao@kylinos.cn, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
In-Reply-To: <20261208092202.618500-1-cui.tao@linux.dev>
References: <20261208092202.618500-1-cui.tao@linux.dev>
Subject: Re: [PATCH v12 0/2] loop: defer the queue limits clear to a
 workqueue
Message-Id: <179678651875.15559.10607655893228849950.b4-ty@b4>
Date: Tue, 08 Dec 2026 20:21:58 -0700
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


On Tue, 08 Dec 2026 17:22:00 +0800, Tao Cui wrote:
> The loop driver clears discard and write zeroes queue limits straight from
> the workqueue that processes requests: a non-atomic struct assignment
> to q->limits without freezing the queue, so lockless readers such as
> bio splitting can observe torn values.  This series fixes the race
> that the in-tree XXX comment has been warning about.
> 
> Patch 1/2 defers the clear to a dynamically allocated work item on a
> workqueue shared by all loop devices; the work item holds lo->lo_mutex
> while it updates, so unbind, rebind and removal can not race with it.
> 
> [...]

Applied, thanks!

[1/2] loop: defer the queue limits clear to a workqueue
      commit: f0b1c786ef500e6d9f9a3085ef9850d75a54ea58
[2/2] loop: report only the first unsupported-fallocate failure of each mode
      commit: bad44bb1d8f5df8198abeaa054f47ac6b75080fb

Best regards,
-- 
Jens Axboe



