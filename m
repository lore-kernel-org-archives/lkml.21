Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407816;
	b=3pDzoccV03NHa4qCNeLVBdRXNjqmaTg/+6oxSAKDZlXImUv6+meMu8EyVJSeYo/Lb1eC
	 CHk6jBkceP0B9G/zKvRUwwpf5IeLUA1b38M96qnyBMOl4f9Rt6iFDSNrFf83zf9JVm7cv
	 mTf1yOmPlCbAksxbrgPQfXonq+c5lBlOFuoorY8XzaDC3XmEI79qQlTzzKzRTjPrkDdn9
	 G0m63qfx0WmNU/PwmqeryhIaW87dSLcsTcee/cboTzDaVxkmIVidOlZcp7zNkRdsRd1Ci
	 1HmhF+KgKH2xUZh4fQvsU6+fr7Kz8K82ZDO5fr3XdveSa4xDtnDTbcVnztimA/rwUwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xCLtaTslrqw5ntrmp7LYaaaT+ZJKEh1oRk1s8vhOcLM=;
	b=mf5xMWw40GoeoFMo5tGbwVpM7BvOiG5B6h4dkc79zODmqv+8Ka7MjCUgLsrQImEIEhkn
	 z1tbVn8U4OM9dEMei8lbWPcZZs4RU2c9zmk1ZwsqleCo2fFmHhok2gdhAqCDvvDk/gbYd
	 rnK1ADn3VRciBCTCUEAEtYn3mKd01DgO07wecc3LvKUPVAy6hkMuk3An0uDfFUtlqma5u
	 DQwSMHE4R+F5eviNjh+iSqpi9gO1rOdauLZCNZRwG1VhagYtdMcgR6YqDyFP8o6XZqieI
	 vQlBO7qfLXHriK2oNWkxUOkP/Q4e7SGVxY2z0AB3j+y/sjdx4TOI/qL/wn3I1TFbHeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yOl4RkgZ;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1436A606AE85
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 18:10:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1436A606AE85
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yOl4RkgZ
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso7786705e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 10:10:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796407814; x=1797012614; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xCLtaTslrqw5ntrmp7LYaaaT+ZJKEh1oRk1s8vhOcLM=;
        b=yOl4RkgZnGYRhQG347w4fB1Lj8/gL+wKVBNyNZo1yRW0XHG4c/5EJNIuoRfXv+rn1v
         OhIq3XEHszvrP8p1SGc/tMr83+FtkxoMaAO4YUR/LMrFZPEowG0sWLVFNFoggPwAjAz0
         uM2KDDtc/5NrrVQ97+azq6d/BxBfefQA0AxhBqTue8uAlmps5oVghVABpPFMDnnvnqCn
         cvOeOenKoA1knrSEtJcBHdj1hFscEz2mKOcV/Wuqa9tt6TDamDU6gL4jN/DmiAQ+kYFR
         KFP9elEe/f+cHt+i2mnrB1SZhNTLLtutL2bVnJg0QuW9i/ZMWCTjhNB1NWA8c01v76xm
         DcLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796407814; x=1797012614;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xCLtaTslrqw5ntrmp7LYaaaT+ZJKEh1oRk1s8vhOcLM=;
        b=exGrXIqvkV1AQDYnlB7R/Nsw1L/HDGBCemEB2lVKH/2bxT/e65I03bNLW1u8F1IKnU
         CElYtj22LE8KMw8MDqc8rr+x+YK3pFYpbaw7ucDh2seK7b3AioMDWl0lXGKYOH0ovEw8
         VniGmTqvnWXmpgl8pPtO5hpYae/knhwnLYCO28ttvvcHQmy4qKeSYiQ9CHf8b8l37euC
         F0QlfabbPa3HTnVsvF/MGKxT3g/+uOWr2AK3mefUiwBME1fTvarNxgPn9Oe8sD6Gww8r
         ObsGSXNEhGRR7HQxr5+1MXKRtISKsw7WD62V9aM0qIYik2ByrSfL84+mQeSjvOcrpmDi
         7H7Q==
X-Forwarded-Encrypted: i=1; AL+hErFhy26PCCLk2KU8kLqFBDzHq88W7U+1hsrPEs82lWHFct9Mr4PKaQRhm0K6nKJFF+RNTMuLCxk30Utq/38=@vger.kernel.org
X-Gm-Message-State: APuU4Z9LSBo0e+ay6gJR2CHGT3EJ1Zf2CGT0IpDWSplRKronPbvIDBxx
	OqzSSQ72LJhScrSC1Fnt3MN92WBw8Bb1AtEm1JqEAIX/fnJCcalIX/1F
X-Gm-Gg: AZFdTZdf+V1YMIZmBCntkv8TUgRgKofdSYhD4MhsdHSLzs7phZ80MTlH/0FnHdqg7mZ
	etS7pP6p0BRCZNesyeIKfiRjhyiY5czebBsrlgOh3YPhwfgR5QXNghRuz5ms/bZ6imLm/S289M0
	55xgyh8OHA9FkAV815A7WjQspmK5lLzhy7pGvTTLvziY3LAIPEX9TlICnNJ0BLCldNWDqnIEUYx
	6ZrvaL3jzar7aSqcYtuWt6vdjDmrsh2lAlzaIErRu8ZrF/oUOjHQyjTBOK4F0VJZC04LtmcTGJb
	ckG6ZTN1PZNT/W/to7SooTjSSaxM8KGxYWeFafPAxP6wxbaCq9av+fL1FbSgxmJWy5BjsPFe98T
	b96adhrOpfXPDjxmB4DelzspQEW+vhwGHvwr2UvkL9rnaFIitJKocCrsGe96Szj2jovzmItG0x1
	C5USgXMlTnpFViKhd+sRUyp2DDN5ATXGC7gyePOQELnlvcsZxcAcsam5V9wSczmVzAoL9X/Y+3v
	6aaCUVK9fBMaT8HlRfJ/TNAXL+DCjMjbMuGH9TEHQXPJtswjCEIy22UJasPH8m0tGWGXFAc4HM2
	yhR61EwWv/R+a6fo/nfrcF+izSFAdKfdkqhpJ40E2Cy+RVpkG8BDUqPxCziNJZ/0KI6PTuIo26n
	DG90knb2n9WVcffUemvYA6A==
X-Received: by 2002:a05:600c:800e:b0:4bb:6118:4f57 with SMTP id 5b1f17b1804b1-4bbeb8cb1f3mr52967305e9.18.1796407814292;
        Fri, 04 Dec 2026 10:10:14 -0800 (PST)
Received: from andreayoga.wind3.hub ([31.189.39.21])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea29f8casm73670705e9.9.2026.12.04.10.10.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:10:13 -0800 (PST)
From: Andrea Parri <parri.andrea@gmail.com>
To: Vincent Donnefort <vdonnefort@google.com>
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	kvmarm@lists.linux.dev
Subject: Re: [PATCH] tracing: Fix simple_ring_buffer writer moving onto the reader page
Date: Fri,  4 Dec 2026 19:10:01 +0100
Message-ID: <20261204181002.139529-1-parri.andrea@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axL-tr9eWxTJAV_0@google.com>
References: <20261204164610.37936-1-parri.andrea@gmail.com> <axL-tr9eWxTJAV_0@google.com>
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

On Fri, Dec 04, 2026 at 05:56:06PM +0000, Vincent Donnefort wrote:
> On Fri, Dec 04, 2026 at 05:46:08PM +0100, Andrea Parri wrote:
> > simple_rb_move_tail() loads the page after the tail and, if it is the
> > head, moves the HEAD flag past it with a cmpxchg() on tail->link.next.

[...]

> Could you replace this with a concise, human-readable commit message without all
> the unnecessary churn, so this is actually reviewable?

Sure, I'll send a v2 with a short changelog.

> > C simple-rb-move-tail-reload-once
>
> Why do we need this if remote_test is enough to reproduce the issue?

We don't.  It only modelled why the READ_ONCE() reload needs no extra
barrier; I'll drop it from v2.

Thanks,
Andrea
