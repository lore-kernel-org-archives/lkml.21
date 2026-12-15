Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334595;
	b=EtiW0WzQ56vmogfn8v2ISsaAdUe5t8NCGlTc7swW+Y5+N3BYKr20pXqStcy3ZobYroUN
	 V18DgPTQyCYFD+I+IJAaA7iKEKB+nlJ5+mShLfVmJR0NdSd5yOYsUmlcBxUkpHL+6+mEs
	 Ep4JjrmWqQdAXI3iYCFu6NkyQSRAkum28Qm7ZrpU+sQKAeLtbcdSHJknUx84TaGkWljpA
	 5qp49xaPgKXNquhdcwc4mhjqgX88bZtAir+TD7gmYwN+Pl8gYRv1Zo/l5A5k623p7bNpB
	 zp4IC1U5p6Fg7QqDZtbf3zK8BaUryNrDBedNx92FL4+z0/yVRw3nVtA4Oy4ii/6+m4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G0CCixaPNUAW39f3tPaAhNpaapo9Cfe12mA+wl4Tf7o=;
	b=PAEjnUyANoiAWQD92fm01IRg9DFRac1G/tV79/7CsixrnbHEMei2CpgAgso80HD7dJv+
	 rJ1U3M1n/uIi0pPTH/wfCTlM660l8nqvSEodWiOO4Z458sq9CG3FR1yofPHQ/EzVxJwXQ
	 IuR6gfgyvHZIfUw5tydP7b+2koNAij8LFKEROtS70EOB3wXald3VTq1aoaQHBAxgKudE/
	 ulP1arlVLbYA21/wtgCP6H1YWEAIwViOwUnoII6agUbmQ6B/IVozrESJy3INZEy6bmld5
	 2FqpkF98GkZPuKpceZvSobPJpEdUCDp6jeIhuvbhG9zXvLDTq8u9gqCBrZBver4lTPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NcBQQD96;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98921606A327
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:36:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98921606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NcBQQD96
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-387486ad5abso1162559eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:36:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797334595; x=1797939395; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G0CCixaPNUAW39f3tPaAhNpaapo9Cfe12mA+wl4Tf7o=;
        b=NcBQQD96569s5pRSCDTerU9LTDuAbaiKO4OG0pP2urgqepKK94teZ98zTkCGO4DSxW
         Nz0ELuJP9pag9AKkovDklxp22Rf/3TeVltFK/DJANyUoOht7EndKmO8V3moOxscr1vS1
         VTOq1HKOlSpmAGTlLWMyVQ6zmo8Nb02574xlx9EVtKrmZ2dM9PBkcaO17g8CHKO2+YMq
         OlS9zuYctRXRjXfuT7CBQzyT03+/AZdA0hjavyoi4YTJLSo2e8rnxUzix8kTuuaPRzqx
         xagVO3GBayeKCL96v/tENLEfZM6lOHMbTtp2p4/OfloufMpQbpoUnqXyWw9mZeQQcWST
         VYiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334595; x=1797939395;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G0CCixaPNUAW39f3tPaAhNpaapo9Cfe12mA+wl4Tf7o=;
        b=mB9x3JfgbzF6Xr8ZxOnC4G0kJUULounHgP/du0A3oi6bc+lwBfQxvzysxtvlkToOkI
         gg9jFf+dcO1AQst58fscP2ybHP6AdIIco2EtpU9psR5KasPWCAwV3XRP6ucGQh/1P7So
         si9+cZvNeIPP+Vyk/qLClIHCE2GcFI41WpT99Yw+aERyx+hD7jUHXro5on92BZMx7aLL
         z51ifeO+fJslUOyx9H3aaz1ue5kadu8HzjNPFLHiek7fbS7nkdzQnfylEjORb5b8Lq96
         Xeyo5iGT4Cbg45DRrO2HrPxZCefSAoP1UfzDpyDwAjFP3Ti9u3ibPV0/sTUr/T1+KIyN
         bvHA==
X-Forwarded-Encrypted: i=1; AL+hErGgMU+FaU3NF2rNdsnSO5UtXTqbiJdBkzbzeh8SzZiZRUBAhLPopkH0Ykr8z2gr+FgpoKpW+PRId2uns1k=@vger.kernel.org
X-Gm-Message-State: AB4q+uFb0DASVGi3mUbMhnJRSYOr1oX4lFQrx6YSQjmP6mj25TtN3+NZ
	BWXLNsz3/UWsUWLGlxAoCVnO4NBAPqdUcLDiEalaCJu216F2+Ez8Q1/f
X-Gm-Gg: AZFdTZfhIkj2K7BwCWiDS+a2zIddPUpoMjhJgMdiczk6l93EXjg+kVleVUmFtOV/1uq
	SfDscwmMjMgbef9tCC+KZiFtRdRfOjMj+gbawOpoXXVRhtGdSdu1sFhxX+BwiKN7E330GWc+RQm
	zMA8tlB5gI8BK6BUE0gnb0Xv9sbYEQkajFqyNcKVCqE5786Dks01ASUcZuBi0w+PkEeiLoCHpsI
	CCGiOqueLsgEAlunHoadehM+z7l/lpFRHaBoHPyqcnGy6gTpzhm+BDtkMbla7HOhHLUa7SvT/TI
	af2/GGxd9VVe1ejyrJOeVmrLrGTJ4MskQsuGHWa2cOCTVUIPAP2y78S7WBsyPEu7vZ6y034srUT
	XxMbJtbFr6MKChnKlIMYG0koELsYgl35MTSNI0W8xAqFFdIrPNR3BKA869OtnOd52bxeZNnuGQf
	btSyP8+511tQGpKr/n9+SndBKGaDLtCfGZ9mq2wHJigRBgxG+1KCDOVUcL15m8TbNwUji6gLIEC
	VoTTjF0LTFW8XuO9gtZTeCAZJpBqTbPODI3o7mAP9rY5pSWWDcq5mBAAoqR5tleVfEJj6EfvRYS
	I+EeBmn9qBnCgXbZ9YHK24VDfkjRLHvvNjxJ/RnOnJ6cS9pNZRQ87/ciekBUUM8DRAYeRqQfDcA
	=
X-Received: by 2002:a05:7300:ec0c:b0:389:ad60:9c8e with SMTP id 5a478bee46e88-38a40adea6emr2771551eec.9.1797334594585;
        Tue, 15 Dec 2026 03:36:34 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4d8e370csm376429eec.24.2026.12.15.03.36.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:36:34 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Sidong Yang <sidong.yang@furiosa.ai>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	Gyeyoung Baek <gye976@gmail.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] accel/rocket: Count a core only after it is initialized
Date: Tue, 15 Dec 2026 11:36:13 +0000
Message-ID: <20261215113615.2018174-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206025407.560876-1-sidong.yang@furiosa.ai>
References: <20261206025407.560876-1-sidong.yang@furiosa.ai>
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

Hi Sidong,

The rocket_drv.c hunk doesn't apply to v7.4-rc6 or linux-next. There,
rocket_probe() already has these two, which drm-misc-next doesn't have
yet, so this will conflict with mainline:

  97e48904cbdb ("accel/rocket: number the cores by devicetree position, not bind order")
  349a91af66d6 ("accel/rocket: release the shared device's devres on teardown")

For a test I redid that hunk by hand on rc6 (the same change, keeping
rc6's cores[core].index = index and devres_release_group() in the error
path); the rocket_job.c half applied as is. On an RK3588 laptop, three
rmmod/insmod cycles of rocket.ko: all three cores probed each time,
three Teflon processes at once ran jobs on all three cores, and there
were no errors or warnings in the kernel log. I didn't try to hit the
race itself.
