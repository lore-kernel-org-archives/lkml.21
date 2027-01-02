Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798894054;
	b=CMywps3Qwt/c0FCm67mOLvZIVfA/nMGf2sa5J+ElSi57iPCOrXj2EKT8a6m6Z/zrasZB
	 x+AWEMDKOHRf7/5ruNMdtvtfSpWB5TgrsTqB4D7Q6ZAf9QW2tsRyI7KWy3DKV1Q6cKvmX
	 sZD2LIm+ov+lENDqtXShzrZz/g+PHZ4oWIPT6fS3KGbiVgDVE384ip0fqfFlTiAQ7ESiJ
	 FiT0mBPciosOhS1daODcLS3xJ+10Io6S4Cq+D7muCF0JdAnURzGjlE1D/GtBt6Bh1etIp
	 ICnNF+vAGZ2eeLVDprwax2AiVSEjttrAkefgyCCVwXT5qUuqQjXFeeAVaIVN9YijdZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798894054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9clbjSSVJgmjMD0KUQSENWxJZ50ZLOtrkEcxummLqyc=;
	b=3NsdfYB2mqmUHjO+QmvR4/AZF1drPXwmGRPOLi0uvvsqchP5yXcUmDN/z7QMxMtQak+u
	 5jQezDK0wxSfwSE32U7hFu9j1F8LyldLfNVZ0vxxWQjotG2sBaQ2sGikKy9DrbUdBASUZ
	 cPofGUW5zoBxVUITVc1KihfvejbNZ+ER/vhX3Jx9yU81p4TZ9g1v7qn5PzvLzn1ItlLMb
	 xOAZt7RFGVaabPueaIbttN8c1ye0AgKsOMgZ5Cbfa3WJdWX9YVuLRmr/jmjFuKlakRAHV
	 gcCtKFLA6GMgYt/wmKNzKdIOBdRUPQaslxYAgHOAjg4wQSZMj8t94NQKNYu/JzTCREA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=furiosa.ai;
	spf=pass smtp.mailfrom=furiosa.ai;
	dkim=pass header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=XisppLjE;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F289606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 12:47:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F289606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=XisppLjE
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38af265f23cso20835707eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 04:47:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1798894053; x=1799498853; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9clbjSSVJgmjMD0KUQSENWxJZ50ZLOtrkEcxummLqyc=;
        b=XisppLjEw0W0v3lv6QSEhZigtS6Tu6Hr3K0XKvhsMZlB4U2UbAlOtOcPfpWTMcIOO7
         zILrJiNm0Q4zDRgi0FsuBDZjUnrpLvhwtW+ESgVhwJDnv9z9OOfkiZC1hvuQop84KH0e
         NVP5DR7CoJP0KH4dfKuH9fjvo3ovMtp3JETVc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798894053; x=1799498853;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9clbjSSVJgmjMD0KUQSENWxJZ50ZLOtrkEcxummLqyc=;
        b=XuVyRnrBlN7qW2Y8ePbP7G3wBmka88NdEJm1SYg2ilRaLM+vJtxyflKg3JcaFzHTdf
         V6zLDOCDj2y1XZXt1k82/qytbKFY3hgdSw+PMB37NZi5PF7aZEmhtzW47KpoHsU/l4cY
         CWYINPCn2a2FcaJhxEiu+VFuRMlVpzdeR0p2nenAiulKSElyDLQJNPwaGOIBOaXOM2NM
         vja935psZUWVvpOBQspX/01ibh1MblTgRjDJG5/IMThB3GZfeQFy8rqgdDbZpbF4cEdW
         DZQWatAju3IQ+TcN1CMF5D4qFrn0+9QWxvkRGSe5iCISV3Or0fmmxqb3NyoUz3ZGzF8O
         BEDA==
X-Forwarded-Encrypted: i=1; AL+hErFBdvVmuYPnjYkOpGEFi++Dn2elvWYAfiLpLABulya8IHVmREd67kP8mhOuplLJg/xFH3dadC5MO1dDfAo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpdcsPX9y/6y88wn2pvCFmDy4N4lR377/V7aKQFlC1Nub3YUGE
	kc/xdNiuDG80au3mrr0PVlEf62sptJkCrEC4Wl3EAgQYDEiSt7rRfAjXOBzU/xIX9cs=
X-Gm-Gg: AZFdTZdfbgr+CJ+N236XCtIPRchk/jaaAKoU7QpCerlf6tUpmiPMjEkIGBHlCbLeqKe
	mnbwedKQxIr4HJCzAkU5otD6HbditnWpiAYtGVgeWxnXMhAmalWHZ4nuF7mBOa+oFmL4EJVjt1i
	LIipYNn312VyyYAHG/y7mNJpZ4+S05tL9p31ZTEgA3xEH1eX5kHFEAQYqvv5lXIgvKsALbevlbE
	q94QQ+BU4+8gHX0vlbYM4TDs4ACl5Y/UiAyh6Ygrx34xp6EUGvABVOvAQRoVUS6W+FOmjlnKshN
	3tl0SxiYrUWc3jxt/LogKz+4tDJRm4qVOqhknYCvPLSv92BvsZ5bMUGnG4uEw2dfjWPh50jHp6y
	r8GKe2l/sdSSuks2txQtEFwq0GzrPCzYeVK5aFjvCeH/ToeDYcvCoFGzOAF4Q2tpRP8UbFWdbol
	pB82anmc7qKhMndmooBclP03gr2oChmk9G73Pn3K2PTd1J6iqVbLVFicMvuhbKJyWmkjjZ4Fbeu
	KCJIL6xUnn83RjAuanJOuKTqr8sPcxAe8UkXb/w7z0cpo5NeovUwANDmWdIWN5kV2bzbJ4wFWyP
	wiks8r46MtHc6rpGOylpiJQ0gb4ypwK846FNPWwj//nQEDm3LSidy4iLnio4DYYCGDpOaMkVMw8
	ca/GZ607MijMYhOFtFc0aSR9rt95dXODlsg==
X-Received: by 2002:a05:7300:80d6:b0:387:474a:c46c with SMTP id 5a478bee46e88-38b1834725fmr50752919eec.12.1798894053343;
        Sat, 02 Jan 2027 04:47:33 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm65470810eec.17.2027.01.02.04.47.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 04:47:33 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Ross Cawston <ross@r-sc.ca>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/5] accel/rocket: Support standalone DPU/PPU tasks and pipelined workloads
Date: Sat,  2 Jan 2027 21:47:11 +0900
Message-ID: <20270102124725.22001-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260217-accel-rocket-clean-base-v1-0-d72354325a25@r-sc.ca>
References: <20260217-accel-rocket-clean-base-v1-0-d72354325a25@r-sc.ca>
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

Hi Ross,

Are you still planning to send a v2 of this series?

I got max pooling running on the PPU from Mesa. For that it was enough to
enable the PPU completion interrupts along with the DPU ones, without
changing the uAPI. If you don't mind, I'd like to send that as a small
patch of its own.

Thanks,
Sidong
