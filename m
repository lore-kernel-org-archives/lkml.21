Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797275569;
	b=Wm7XTKlLEyvBIrj8Mz3B/QWznyyjNIf1UUvAdzXfimIt0N53znwVxyq+Vw8nYywEoulH
	 v/uLK+/o8UcC2tkqBd/lorbYZEPx+3ISAyKV3D9RshqahqK20WE9h8mShdJpMxXjKlBen
	 YXCZtyWbFkkD0ztCtKjbpvkKKO6ZWAVIR3IvJQ3SBbj0wjuMIwRypCn8LaisXo2lV8dS6
	 AGZ/533OCY54+Hct2uknFLBep9IWGow0xn/RWXCOYqKanzW2qLR8E/AgI540JDGvnSgKo
	 UzMIypJRFpGifD0qr2aIuVRYf767DsIBVarh16hfgwC7PIfpdBrMhf3NnX60Yxk1ojg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Ums99SwivOmXLWQw66Bn/TWdz9/LUVxfnyekbmsLktY=;
	b=Oz4GH1huWSYkw8iq5RIk7nWt23c3Lhao1gKJ8H3EAiv4wDmfkVuVBFjLfaSGsf3F+afB
	 8ESm5Pt0RYEWYKlyzv2Gtsm0TCZ68ReoeSlzPQfVtGsGKjQY62ujAVeY8EL6P2qJY/nO+
	 ojlopAIJqq7rDbswKVe7PI0Zvp11PvpQFH8qKD/B/GDQUjIEgh4kpmOxW6AVSm8igCLNG
	 f3lmofWSS1N/4O1x97MjJXdlVkrejwq5KFZt6xP6P9rhZuoED6mE7bxfog8OEvob/Yreh
	 eGi591fxOKsxIy0itm6mP5hRZDZA6n+zGsKQV12ZpO65ykUbaC/8aUS0MrtFYImmmuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hANysNNS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB382606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:12:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB382606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hANysNNS
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55e31e33b00so33579121cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:12:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797275568; cv=none;
        d=google.com; s=arc-20260327;
        b=CPSGfUDZaa4XE7F4rONF4JKSMucXgcCq27m+UCKYF+1nix+6j7YbvcPXpoE1QbBZnw
         ohmguHyi352b/Yv/++mLIh2hDy5MyhtiMLg73ztSvC0aMdbzY78KeJf2KzUduV3f96un
         w5ZitLhnBm+aqk35ueRqgGQKPGG5ZBY0UiCW8t2/j8kP9vsk8RUANEg4ng4jjf8DTbv0
         gJ4jsOBCyE5YV/WMO7Y7VVGKIIWa3bX2oWn/iBIE6VBEmv6LBPDpdnCCR7/4Dn8GxuyW
         HMtSL/uomQRt0AeqXGN9vA68m7EB8TpU4Pa6BVA42gHmLTsb+UEkB/DhGMV8/cm8h5hE
         fhOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Ums99SwivOmXLWQw66Bn/TWdz9/LUVxfnyekbmsLktY=;
        fh=DanxDxvouyLK2xLneaffyetozjsiwO+HD7MJDu2rAiQ=;
        b=ZeraLZw1z3sI9FKdPfon+Hvv/nooLWyjnGfRXSo+9CxAqdhFmA/N/0RFo15L3HTQEu
         sQ3sMMCsICMJka2e4COa89beyVmoycKL+k9mIvwOTcHyMoTkZjQNbDgeaoCODTgVbcvn
         fc5HlgUJ1KuBdCrKpS6LZOa1YSVQYpp9uuiVSXvCxetMpwfiAISkG1GgoUVZPsGbuY2b
         B8BC/gaqo/Y76AoIA5O39ghC0h/Gpn7JWVuWp5mNQ+BFLDjUqXwwRMmaLm0KNRsFv+gY
         mr2+K+iI1+QTlzwCX76uexi/YY/GDDuLamTZe9nWNqGEUGl1otRG22B1K4dyMNqRiNXs
         vsjw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797275568; x=1797880368; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ums99SwivOmXLWQw66Bn/TWdz9/LUVxfnyekbmsLktY=;
        b=hANysNNSkSOu6SHod7wWARC1X/XJUlC0uRphajW1KqC3Zy2O8EgLofHrdGClt/AZqQ
         6qPTaBJuAirEHvIjG7y250f6gTeaPIVyy1q85dE9PZVtSn2jpY8AA0hUfU3V3qFVN8FQ
         WnvAqKSK0OUcNE95yefX3L5J4OKJvcUEIge8rBkUUbRMt5RhTr50fNi49seykEAFSGhz
         rRTSr3Q1lV3o1dyMXgt0BhQW2BdhfTf/O05zH3iJ3E7XOpZGQRVbjPFRPYH2uFynPQT/
         kC/lb6F958S0qDWGsqdFF/JenTHty1Fc55qbVXiVcvXdRKuHfSmqhrmx3/wjJdzgr85b
         eheg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275568; x=1797880368;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ums99SwivOmXLWQw66Bn/TWdz9/LUVxfnyekbmsLktY=;
        b=pjIztXDquGQSC1cl1qPAvg/fZrGJxbWYtLEjuCq+PFEAiMW8McC2z45iJMruBC0Pq9
         Z6iUu0rBbtb7mif4wpixcwRkC+FPiQN/gvDnlW1N32XYRPLaWbCRLiY4WKody6/joXV4
         k5RzsNtdaifxUmyAztqJTVAUjbmFFnvqYfQ6jvT/4CV3jTVIKNTGXj8HT0/NEQJCLHtf
         qHosrTc0qzvxjIm6l/xY7QCvwND/Uary9IN459AeO/WetBuD/Cf8VNkOnyh6oza2hdfC
         h0WekjuGTGWZdtSZnceXecJELWnVSg1ZxA47JQpwwGDTYUrvv3lmR023XphVJ3aR3ITN
         /1dg==
X-Forwarded-Encrypted: i=1; AL+hErHdap0bu89PVZY7lIQxVcboTfmffsnFH0OcEVcYear8yMiuyzstV34CeiwSx4Nwc8L9ht03OF76qle7oZA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/5ejSCjkwQyKNWPWDX0QwIIqVHdVHqDnLSEyZYYAnSmHozmY4W
	JEW97dDA8JiSfkXX442EjrD6zu5rPsH1Oxz7Eq0z230mkfMuYkWjqQ5PP27E3jwJAAinon6sW8R
	FXJDgPIhXUbLemDP4eMaRdTGgn30N5Cw=
X-Gm-Gg: AZFdTZf09Vwya7++aShbJ0xV7O1SI84mV3s3MN4DupjuXo0VO8Ib1Bln05/6U/AGmOs
	VFHM88fKQhWDRjhPtOWuMDvMxUHuI1zsDcc+bG4sQkBeFi2T+csaJ0SJGWEsBdbmLvnpCORkB/J
	iS9376o4QBw6084NiCZeq9HYpZJiJGE+j6spRYG2NhRGjASafamDz7EJmO4VjNv7GvTUeFc0V6O
	EXmqnsdvCyt33WmKI5cLWblltRrxSNHoQlAH3D1t4jTRPKpS0ZJfXnch/vjgZsUtqwMtwxuk5pM
	rMVaeHpqxwfe2ZxITSqEGK7oiLJ0JigROquggftziyRWuQPlUDhrnHjJ4NOnhPgndgJF2Ih34uj
	eNyy45rdG4nbPtYIMMnhVDH2FQ0CSwdtkYIlD2x0y72JlYtI6nUbMzWz+ns3aEgstSQMFbzocOw
	==
X-Received: by 2002:a05:620a:370b:b0:93f:57c5:3e38 with SMTP id
 af79cd13be357-94afdf073eemr1541821085a.65.1797275567700; Mon, 14 Dec 2026
 11:12:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-iris-pm-irq-fixes-v1-0-f056af12509f@gmail.com>
 <cqJ7WiBeRvWjRYLwGdIA0qDGq1RTPaWvYO1E9RRwErbk-FA2z7AoYIfG621GUiq4jAOQ8BOSRob_SREUGusL6g==@protonmail.internalid>
 <20261213-iris-pm-irq-fixes-v1-3-f056af12509f@gmail.com> <9b4c91fb-84b7-43ca-9fa8-8d33db306468@kernel.org>
In-Reply-To: <9b4c91fb-84b7-43ca-9fa8-8d33db306468@kernel.org>
From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Date: Mon, 14 Dec 2026 20:12:36 +0100
X-Gm-Features: Aa3M54pGttlsdMrYSjP7iKj3L4ntAGBY9VxQ_4zcSDgobAoRvQikuxHtSQrrlpM
Message-ID: <CALemegFWE6V6vb9QS=iF2BS46eyZjSAAVTxS4xOwruH1x4cSbA@mail.gmail.com>
Subject: Re: [PATCH 3/4] media: qcom: iris: Fix IRQ deadlock and race with VPU power-off
To: "Bryan O'Donoghue" <bod@kernel.org>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, Abhinav Kumar <abhinav.kumar@linux.dev>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Dmitry Baryshkov <lumag@kernel.org>, Hungyu Lin <dennylin0707@gmail.com>, linux-media@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Bryan,

Appreciate the pointer. I'll drop 3/4 and rework the locking separately.

Patches 1, 2 and 4 apply cleanly without 3. I'm happy to resend
them as a v2 with the collected Reviewed-by tags if preferred.

Thanks,
Lorenzo
