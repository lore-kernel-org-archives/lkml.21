Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054083;
	b=tMZCrZa3KraipOizBixsD0LVSyeUPDf0yNPbVXi8aBQOfpeYRxoEcFoD0W25nJIooCOv
	 7erhrEYme40cmKmEE+RmRNuOZ9U6/TXoAzPIqcsxC+O+FO5CZL75eHl+TJPJoAEXEsLtb
	 4hImYw2xXKCzFx6/G56hvZRGf7+qxoH2osSLKew0envzVdkjPIYC1LdwF2AaRcyWKMv7j
	 wXeAKt+Ug3DNnrG3owsSPglI7xG4EA7WoLtFv1wHY9lf1B0z+4MgB8zxH/85TWUQAv8fb
	 Bjs46su1qvY3LgeJJYCcya9+mbDm/JOMh5YMszzuPMX3LiHC8Ue9v5vOSAD8Iy1Ibhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054083;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=UW0KDBAba7N/MChgbk/89j8wYxfOlS58gz82yYm6ZEw=;
	b=hZZ6GUbMrf0xB9g8G0Bta2sy+mn1K4L/V7K3VDsgbsHytW+gNmdL8AMrT0MeVamNREht
	 7MRb5nLgzSqeJ2nnJhgqcU6y3Vsrv+E9n17NkrUd3GbeuGT0vTKFWSM8xlL2wPhimMUnQ
	 +57esBf2PUf43HewNyiCoFXkVFZ/oiOrZwhHZtbVkfFdsecMgUrEqeYPVHYVF9hrj8NtL
	 KWgN7HGVgAJ+1jOapp5Ew1oRHty0esdF7a+H98fPECCIoX5e2q1P+qAll9bdIf8GlHeEK
	 PDv7qpqbLIGdiLis+vSpIK+vEpzRxK+2UrhcEvVsImDV7DscTagDBXnw/T9BGXA742g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hLccLRYS;
	arc=none smtp.remote-ip=209.85.128.71
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8028606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:54:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8028606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hLccLRYS
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4a1f03f2e8aso93726075e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:54:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796054081; x=1796658881; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UW0KDBAba7N/MChgbk/89j8wYxfOlS58gz82yYm6ZEw=;
        b=hLccLRYSiP262frlgKNgYzwaKcIY//AVMhHPgABZZ2KWUj+DwO0C+SyE/4+GcKQ3Qj
         NrTxmnm9h5cDvxJqxvxljqqxf+VihYCA++0CY77IVwRx5trXRX87PyPAt7EG10CpOOcN
         t9VGhLFWWqt3kPWbe6K6G68YeRTgVG/HWlKW3lDWTCdfxpG/cbI4WxWM+DZfwXCHVYlX
         sN4qXOCTnKWHuM5XJM+rnT4eUz3Wsj7Kk4KWpO8xWXO0iihn+lQtec5XF+rb27ACzqD8
         BSdHkSWbQRiKrCAPtXQIAdfbcgjLV8gb6oR7zhWj7qVwxs+u25K2Gq0OKhZ0qckQl/cW
         9Rnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054081; x=1796658881;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UW0KDBAba7N/MChgbk/89j8wYxfOlS58gz82yYm6ZEw=;
        b=sIM7Tv1IZHmQ2H2omwByp3tQm0brJSN4QzzJFt5ZZ72YSO01AzA7GX4og0GzVtmIRe
         DPu0vGHbFcWA2a1jxIrnM8MsJH8KqY8xijEUoA92naiXKpZRY651nzxNkv7RR3NrjgsV
         lwFA7ZdArdWhVwVmgSKAJto7VlwHy9eoaSUGoLp7VdD1B9jHL0mVbW4nUI1V4Z5FZMcB
         acSkhgZR5p3sWMk0x14CVI6hW1DoIYTmJyZIMHEMKVvqy15x1ylrfA/STG8NbJdIwiN1
         N1o00HrW2U7CjMP7vu5aPlDAIQ2kkmwU+ujbxwexdkcVGMGgp4r+cciDeBY3CGRmO4cR
         AJKA==
X-Forwarded-Encrypted: i=1; AL+hErFxzn4orFqkF1aGIZrvQCo1OB7aF+ja9cjKP0ryRNxpMHfT0rswkwnNWzR4FV6BwOqgTL0aHwLQWFeuoEA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8d3WQ3doFsphmkBIEVgiMhBlA3bRIqH3yyKW6NGhud6IDGTZ8j
	s6bk5vbQsP1yB8fAqp5/QdJ5UaetF/bOXFLYU2vN0F+QLERdKXhReSHWRQxjSHD/OJa7MNOf6Xc
	Kdc2nZeqq323drw==
X-Received: from wmg12.prod.google.com ([2002:a05:600c:22cc:b0:4a1:8e4a:36d3])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:3b1a:b0:4bb:875b:3d91 with SMTP id 5b1f17b1804b1-4bb88820bfamr737285315e9.30.1796054080755;
 Mon, 30 Nov 2026 07:54:40 -0800 (PST)
Date: Mon, 30 Nov 2026 15:54:40 +0000
In-Reply-To: <aw2KiAUML23tN-L3@slm.duckdns.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261125153353.1364467-1-jpiecuch@google.com> <8e4043f995e96c0d4642287bc5009000@kernel.org>
 <20261130125254.1864040-1-jpiecuch@google.com> <aw2KiAUML23tN-L3@slm.duckdns.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130155432.3270436-1-jpiecuch@google.com>
Subject: Re: [RFC PATCHSET sched_ext/for-7.4-fixes] sched_ext: sub: Don't run
 ops.sub_caps_updated() in an SCX op context
From: Kuba Piecuch <jpiecuch@google.com>
To: Tejun Heo <tj@kernel.org>
Cc: David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 30 Nov 2026 14:39, Tejun Heo wrote:
> Oh yeah, if we can reject them, that'd be better.

Patches out for review:
https://lore.kernel.org/all/20261130155148.2948874-1-jpiecuch@google.com/

Thanks,
Kuba
