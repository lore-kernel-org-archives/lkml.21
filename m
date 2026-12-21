Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870108;
	b=GN7280OWvnGHKCAi/KQFuSVaP2faGpXZpDQ7sypCTf2Llqo2RqPUGX9dJyFQMZSCRwkS
	 yVZU+Kie9ovlfMc4srj5xkmpe413E7fj3M6nm0VpqHkTIsh0TurSyDFNXO2uNT3kg01xW
	 +PlhuhUhEWGtpgXNwYUuze8i6IHUCoWW53C7Oe9Q3+SFuhRiMgXJ/L/y/B2FFdq1VWjFb
	 eKI3NTXXgazrvZ/RCt/WMfPUCmZv7EPKZUr8sCzAQyglpyYZOMOlGOKJ8hSbmymTQtx5J
	 DIjVd41EyjXz5jMu4EIZ+86AzhQNW/dlDInTc6zgcp3TiNKd0HingPf5qu/O9oml/jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870108;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WGAQuL3htxrM9SzoplSuecTRQP5j0aR5X95QUgRxbeU=;
	b=YmmtBbcPvVbmMNAVcEYDlyP7IpYecMRXW1GAtIU6JQIqdYwVvOX9099UESYXNuVIaxJq
	 S1yxF++7AnzSo9u4RkbOMojHSlW8ZrfuMav7yZX8ln62wPz2XR9QjgwCYFgW+ysHrxqPS
	 JCCDOBrJ4xOwuFDJBMnZr4pMG/Pqe5Z+imP+hoUr4uyYw9P7ibZZmgvNMfdHHE+vEALJK
	 Ea1dlkjlWxvRA/OPs7c87X53halvDo4lmmLs4qnfLmLlee+eifSlXTjydkoTufNVxbX14
	 Pk8wpV76Uvhj1IEN2IOoeNUow1/muiHKkVemBWG0xtr/4uh4mjJzjMSU0khDPjFqzfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PkVE8KCu;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E106606A337
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 16:21:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E106606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PkVE8KCu
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-95275a6db79so210590185a.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:21:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797870107; x=1798474907; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WGAQuL3htxrM9SzoplSuecTRQP5j0aR5X95QUgRxbeU=;
        b=PkVE8KCu1r7IWNIpzGGcWJ06UKEnACYYEHh4drwAel2tGiCtPYMDviRoCA9l7qTUdp
         PWxE+SLtS/GWZK3QHNCjRKBwc7cy9ouc5f3BTEVYus46cMsOmPVHu8LU+a14Xsx4ix82
         9TGMkn0ewZI6kjSk/ICKeyFE0vgxEONXeW+Yc3gS/jeBFMsH97SjvI43g+s8gdLkKdC6
         kMkwBAqXfGdjfbICNKjstWDOWiitNzmcFFco3TJG+LxLqymWrXuZAaJ6O8gjNogyEr8m
         00RixTBt78Um1J//YVCCAtNIaj+EKoTKx3yG+rexmOUvUb7xVs37C1orA0kjly/4quVX
         OuEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797870107; x=1798474907;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WGAQuL3htxrM9SzoplSuecTRQP5j0aR5X95QUgRxbeU=;
        b=L0ItOnhX37sNzApbLaDjFLOC4MoLn15aHJfrOrLvY0JS5cnstDtwOLfBrlXZJJi+Y+
         NC7Qmbu/Hd6hzWLLt1ahnAKfCOr9tJ4f6gZqaFU8V4UwYDi719+lELHE6vwv+PdSmwxv
         TiU9WfbHhwrbYFQdqlVW7n7T+X/yZsSFYjfnDi61G5ywg8tB/mRvb+9ONC4mcMS0Km4W
         03tWNZmDe+gY+XQFEbIOj9wFIHtMS+4+LaxRY7mgg1R53OgoP79NQZUWtgZ7+7iVb4J+
         S9lAIJMw12xlJ9pwnp2A0ZkxvTACcUKTvBSI1l3B/HcVK0Kpr48IOHPhq3Y8FSiAtD54
         9sNw==
X-Gm-Message-State: AB4q+uHjmgfUOjcspGtC0j770o8Mse2x/Km9UBTM/3Zl3DK4w6kOQ9jD
	yHhvt5PB6OYyROytophFHTBmfWnaycFOQl4Dg3HtdEvp6ro0fKzaKDVU
X-Gm-Gg: AZFdTZe0zqydRuRkm+8JhkCtEC4zMo9KSuHxrD6ndcCEUSUtYZvCumJ1gEetcCl61KQ
	2hN+6aT+1dqy/7txQI8euaw/4Lx8ybq1Qehjxwj34bvf3UzOTsZsHqcrXuNITfrXFLsA/7LOO8f
	Z0NnRChS/L9zfu2bnBFazix3/MSLwa7LhoWnwpUwKaxqNFalXIpmMYIMnOYwzZkzyqq6mQ5ib4/
	9DQd552BeyNYK8ottYNkoM9UL6jFZ19JL3UvNuUUyhv1fUjmj59N8sQar5Z8Ygg13WICYS8+PBh
	bYIUptoce9vBY8274AjcxkufHXlAQSAPB8rgDmOtKHMfNmy+ZHP9Fdv2j8u/tuPqv/okrsMgw0p
	9XeQLM4QqnD0PwHFN6mECw7GfSbEzRew9V6mvCa5EC1gcEUmdTBPsS+eanHvc9ahb4NNcr2FOm4
	+X4kCZl2Hn1o2kDBmtAP3I2Jz1NpkOzlso/CKdosKHFb3eQKgqx1Ok0EuXdP1dXgDl3pIx2aXk0
	j6fNqTk6ZD+8igpa8hTG6xQL3+idoABDuAZ02+7DnOjlJKpPGrH6mwMgJA/f8Vgm1cDmHBduT4+
	ZgK+FyhSdHoIKXGgr9U4z4yQCZOv8jmCMMokLWWhJpO8Sx4v6ieR6/V5j6oN8YFTTMVbfJaPXrJ
	ybNl+IKoQDoIfnEQ3fxU8OdvWb45paQ==
X-Received: by 2002:a05:620a:454a:b0:955:58a1:57f5 with SMTP id af79cd13be357-95558a15992mr230991385a.22.1797870106824;
        Mon, 21 Dec 2026 08:21:46 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951e03c0ac9sm590998085a.43.2026.12.21.08.21.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:21:46 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] HSI: omap_ssi_core: disable runtime PM before removing the controller
Date: Mon, 21 Dec 2026 16:21:38 +0000
Message-ID: <20261221162140.9162-1-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221012032.21172-1-gyf161023@gmail.com>
References: <20261221012032.21172-1-gyf161023@gmail.com>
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

Please do not apply this patch. I submitted it without sufficient testing.

Sorry for the noise.
