Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417845;
	b=Rnfe4a5Q5p+9lAMVPbHSgj1+wuK2ClIExYLYgbvwKc1+6mFQMEIi3MZi/eSjGIInL744
	 cX0zecHHnqymhcBB1a8zFqRYhKIaOBsS74t7jYr7we7B1Pt5gU1lyAPFESxt8R7AWL5oH
	 M7CyY5bK3E+/9nkreZH0uMPvPDI1CHRrag24u88MA8HQRx9mIcUDfn1IlqzVnD4JHICRN
	 K5n6NCNaypoTvhyoIVKrQYV6yuqfvd5m/rVlx6i+V5JcH6pkxme/5lSlWZhmDEzUKpysv
	 tccjxeyi14d9BjNoiWGn3lplFIEIDVuuUbjzm+/ubqMUVjZHGSKhoauvsr2RCGtKCJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iQ2LzdwoXaKjKg7nptQMFcroZBZ64+ttqly2ex6e9kQ=;
	b=Rx1GgE4RXlUak4kKOcvXcKzxCbnJ26IYDBlLozB+9UORtnxhBLNoSpUaDM8E7suU/HOv
	 5xp7wC72UeRSdAvhMKsXlhQmFLazhAgvgaHX2/UkhquF7HAj4/QThprJAZ49O0agHKhc0
	 ij1o9hjCgjKIq/VNU3Yd0vgbYVHa76Mu3trnrtVZx+u5zHeZZBazsA7R2gHobysKXcW3K
	 vnFNqauGKnaeeI7eCkhtRMwY86GvdH+BkEN/B8zdOWaDSf3GSGK/sfcUTSXcSsEBxcTpR
	 ThF4n3XbJzZ+hAeXb0UmB3StyPXlOu8cV7nGyTGsMwf7dwOjbwrZQ3KrkwXNtjYHaBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AmIGgsCF;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0DF1606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:44:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0DF1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AmIGgsCF
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b770cad078so11816c88.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:44:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797417844; x=1798022644; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iQ2LzdwoXaKjKg7nptQMFcroZBZ64+ttqly2ex6e9kQ=;
        b=AmIGgsCF3/bm+2yumz1oRLQWM3lC+YfbcaKf+h2JdojNaw6jZ6sg9fgCgpS8borc46
         Zamf87vU+pEk1+FQpGGyUngHvcJH6dX0Upqw2w32+19Bbdw6QydqXGTqQ3NlDC9jTaVN
         tblFq8xLLHnai5Mkssvxifz8NFEY5pH/dr+iarVqYs26KjY611qMCX/U2PTWwTO9ccSW
         sgfiEBNvO6X8G+vYWdckxYIAz47teUNwNNj7SSW/p7GqcNqLq7WOX50Q+c1ZiD/8yZ1P
         G16Te0tW00Dpc+ruKatDsysewlKMHUiksL69MdoqSw3/2ruUJgNFyxKkWefDKutx2/Kl
         Nlhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417844; x=1798022644;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iQ2LzdwoXaKjKg7nptQMFcroZBZ64+ttqly2ex6e9kQ=;
        b=T1G6rFltMY3ldGwGpc5UwcVWT17pkvsnanJSkuodtjqT917sfh4HYbvl5QLPTvTG9J
         YFnPKcl7+YdM3bkiZOZ6k9irqH5rLoIVPLZ0+tV+uTPozWqz3ycfez9ZlvgGfqURJ7xm
         WHFsRK6hZZn31Xo5PziWwyTqkUL/YITcSdUbGUR2FkTgS2a5lmxAnbYu7U4q0kHgOUfs
         XIeqCqo3caNWiMG2lIgxRXlGb16szJFiUhF6Nf9Klj0s8gbB4xyMRW/zg8yFk6Guv/AU
         pz1bHmkpl7PkN/SsKqrlGEnIXBQ9UCqR3qCgd7ihAu2NMc88FuRtmLYIWsHkMpthJ5tw
         pjvA==
X-Forwarded-Encrypted: i=1; AL+hErHfpw7aROCgnxuQNsjf2qzGUrorwzf6gWfGaCQdDgt/8fxk33nex6F4Cuoex6u2o15gWXE4VpFTJ29Gbms=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyf9OlJmQDHe3+Kkbf6zy5l6e1pE54+XY5uwBOM9EgLf8X7sad
	VR5ZdpmmLCIOTlpYTTsRKlvnbtyreChheLIJjL84jc9sALg3FVq/i3Hf
X-Gm-Gg: AZFdTZe3XJ/KN3CogToBxiFhLxhN3mBvejAQmPU2ur2HkeSOpetI690Pu4UWP+1fOgB
	CklshVn09rzGE7VoehHWXSRcsyitnlPpm5v9OKrQMs/3i7bMhYVV/qrLhpTgMgrYq2i0e+l1UT5
	3kDspP+e8R+74S2P3i3xo40rbNk2/cG78CxNu5pfLDUwzLQ57WhmQxDrQIIM+utcK0bVf84ZzLg
	of1tdWtVuLT5ItR3t5QFwwaJYcByJUd13LYn9/mawRewrW5ImUHTTlilSeohWA/f405ChAZkETT
	FxS5aQQyJEV3scZ1cwNJuDsxADqtaQaD8TDvFYwHu8lLuCuTWgqsXMDLi+Ca/gBFzdYVbtPTw73
	9ON6DLtGqOfXPFQLSomfz4qON7Wa46ocUxqcLZR5evSXTs+t8+NqIKvIzChjfUHm7M9m/luUh69
	IzsX9wnaTC0NhMEcH8+TFAKmx4L86Wtw7fG9Poaoi6p5MVdtsEtraxfNu7x4Jry5d1jmT3H320A
	GQGp4JCxsx3oGJzL1D8g3Kw5EIA17/qu8PJCFcojknIct51dHD6xnFsyPWvj+yA0++TsUd5+rjk
	iCO7Z5WtRUlU3/d9q7KIPWyyHH2BmMDM/d9kvcfdceVV/8y9bPWhOj8dSMqz6F8N7CIpeF/7Iap
	bjVx3/EYJ5jlm/31qgsr2nGdHH7HSMfGkgI+STsSEUB3Uxg==
X-Received: by 2002:a05:7023:e56:10b0:1b5:88a5:80a with SMTP id a92af1059eb24-1b8569ab75dmr3455376c88.2.1797417843843;
        Wed, 16 Dec 2026 02:44:03 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d92absm10117777c88.13.2026.12.16.02.43.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:44:03 -0800 (PST)
From: Jiwoo Kim <arpe1618@gmail.com>
To: Rob Clark <rob.clark@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org,
	linux-arm-msm@vger.kernel.org,
	freedreno@lists.freedesktop.org,
	Connor Abbott <cwabbott0@gmail.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org
Subject: Re: [PATCH 7/7] drm/msm/gem: Add VMA map_fence
Date: Wed, 16 Dec 2026 19:43:55 +0900
Message-ID: <20261216104355.707-1-arpe1618@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CACSVV00Gev-Mp6+2VYYPAaTE5VofL-PA4-gH3EvLRpD8Gd0ZHg@mail.gmail.com>
References: <CACSVV00Gev-Mp6+2VYYPAaTE5VofL-PA4-gH3EvLRpD8Gd0ZHg@mail.gmail.com>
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

On Tue, Dec 15, 2026 at 7:10 PM Rob Clark <rob.clark@oss.qualcomm.com> wrote:
> It would be kinda nice to have a singleton "already signaled fence"
> that we could plug in here instead of using NULL as an "already
> signaled" value..

dma_fence_get_stub() returns one: a reference to a static fence that
is already signaled.

If msm_vma_job_free() put the stub in map_fence instead of NULL, the
remap would copy it to prev/next as it does now, and
vm_bind_job_attach_fences() would leave them alone. Only VMAs created
by the job itself would then have a NULL map_fence. The check in
msm_vma_job_run() needs no change, since the stub is signaled.

Thanks,
Jiwoo Kim
