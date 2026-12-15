Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352198;
	b=qwLEjgRzipzrC6t3nvD0mataXR1NNZGNX9IvuEwKiQN9aW3d0/VjuW1AUFmTOaTeIdZw
	 +e3w8yPf9CUz5/cEclfjDA3+Md9P62n+F+Vt+kEokYKsXyMN8ne0Y30OLpQISqn9aXOif
	 2ROkQyPTsR+8CQBDjwi5ghtrLlg1EwImNlDFNootSJBrsUjM2arJZx3cuGLjuWSxT1hKh
	 VlCKX15GRE0PGy4Nc0Phvzxvh+dS/qpTNr0EztYlrmBRtTS6uYWuM2eAloMbw112JFEgW
	 26F1nyIHovQI8KXXEBhc4OsMCRVi6EanM8naanLgYP0aFQEcg6IrG33l8B7EPzQiq2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=dxZC+9D8mbM0qsmCV0Xnz3of5M06RZrCxSTHMWXl94k=;
	b=wRHSjtHUVhRePlS1zMoh+kQh6o7B2QwjBwZmW7WNhi9Fgtpn3Id+9m1ri7d600H1dmUY
	 h07shMq08c1hzxDCQ014R09Bmzw5jWTZA5Lr701LRRSgLNR8O19LMZGo3a/SI3qnxpm7P
	 l6rg6SytKLFf+v9iMyEU/C4kcpMjip3H+WP0XQVcozRh+rLs2y2jl186NsepoejAsg0CJ
	 eEdALQEXV1VizpjYfgzYzRQd7qciRoFQ0/+rgdUie3vFxS2OlLsyfMJUOsksW6dk0792V
	 o9X9ACdYtgpt8Je+18F5sdCrKlvEkHNJbPxKH8e+B5aLMsS2kPJPBmHI6Iy+oP50Nzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FWwhniiG;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F2E9606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:29:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F2E9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FWwhniiG
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso667080b3a.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:29:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797352197; x=1797956997; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dxZC+9D8mbM0qsmCV0Xnz3of5M06RZrCxSTHMWXl94k=;
        b=FWwhniiGizfPc3gMzrxWKBxsIK4Y+sFucHHDslMz15GLY8/sKHYHT1xE6sgpTKurQw
         im7TrHwdFvhJ9PBJzcYS3O/o6r4KtVJ2CZdAaEtM5ercHgY2KXY3bJaD4NEvElqFP9iP
         lMTuMoqswclK7nm5M0cBUah9fUNehsChEhIKfpBw3dJdgmr8wTzzcyyCj4KN3qGSwQy8
         pO1xuHWF1nq5TaNncHOYr2PLb6HjeB29wv5VIN7b+upV1ePFydbE3UcR7IT1wQC0Vyw1
         QYBMa6urx8Pl8NqfAMx2isuZuuoL8ulX07Ao96LKj8tAdTmE+M9Qk6p/eUdE7zJtNtFl
         +YpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797352197; x=1797956997;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dxZC+9D8mbM0qsmCV0Xnz3of5M06RZrCxSTHMWXl94k=;
        b=Oig+s1YfgbUGrwI0kgNGN87jMSx+rS0RKosrxaD3Emw0PDxm7pYjUBkCiDqA75wHp1
         9y6nvDRdUo4E8Eu/KK+HREqyVJpjzu3d9FqVF9DzLwIUKEZGZHS+0JjzD4ZNwsmwtQRb
         aZX8oaFkIUwSypsduQOEHfAZJPbo7ZC5N+/o+ddz6uMjromqDuLgF8UtOxyVUu+voIDm
         mwAr/xoVJjlYjObUDkR5ZgksGMWbXIL4yQpv3VhyLG2avAXcqJX/uEBt5UaR4xfqS+Qs
         dqEwuK+BUYI8X7NnhyP4GAioZpodmZXqtoXIqsuE7gATxzVZKmzlB9KITVeoGJUmAOOb
         9Zmw==
X-Forwarded-Encrypted: i=1; AL+hErERbkzILrmm6I6c252O03huxEPfz7LsvIJOKzCuNwuF+6RVQfeC83c4FiHXZSkrGvv81emdJmNu8ZNph4g=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfUJbrFMXHkWcOuNhenxp3U0ovG0iHBARPQnukX2rvl/faqZRl
	kmZx1AybqbMEFWdowUhL/IhIV+TJ0NpcaW1jZv6UwX58UjeKaUBUK6fx
X-Gm-Gg: AZFdTZe4RWEzXRs+krJEL6EeOYrO2itSLVc7WtLvEOskQ9w6Sgc2Bqp0zurYN24nHAQ
	hCAq9v2eSTU8h3F9j/+CAWFK0xFPk/tfYUMVxg8vvAC7ZyhZpXwMHPLMSKYVJH3keetlvkpjWdB
	jB3syRZ82T1ifhPaMVE1QO6p3ctiuL5IgUyzv6jKXP+XsdNfvUDGqgxopG8OaBe2NtZ2H+Q2rdn
	IKl6/08LxmYJiTIuZi4DsvjOjUO33efunFte0wvtGLXqXyxrj10DcqIsfP4ilh2elEtCMfpwaw9
	ocoEGHA8/+GaMpFb518Zc/sl3x+ui+QpYsf4EIAW6Qp45VLEGwOnn+Eg1Kjwh+iGIvLoPi5BCL9
	D5OfQpGks9mot6BZpQBgCXojmuQ7QxtuIcaUSNwnWNolauUbDT2vfQKbEQiDYnRPS2csARwgUUk
	gNvRRjanulUK2FoWbUWP2luX5I6NyENXDgx342O77BPjoEfqpS/yDN6e15h1YIe65exY7mTwsYF
	nOa78h2JSZ6FELA/AbOdSLmzWKOrQtvWfl9icBYPg66rpFpPeLxFiahicFQD3Ngo+kNzOuY7ctF
	Ro2k+dPVIiteUhW4fwdiPHhROrffEgy5k6J2hpLAQpG/+wKW8l9T
X-Received: by 2002:a17:90b:5287:b0:3b4:a63:d56d with SMTP id 98e67ed59e1d1-3b945e6770cmr113592a91.1.1797352196629;
        Tue, 15 Dec 2026 08:29:56 -0800 (PST)
Received: from fedora ([2409:40f0:5426:e4bd:7bc2:e007:2da1:94f])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4acesm4867797a91.7.2026.12.15.08.29.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:29:56 -0800 (PST)
From: Prabhakar Reddy K <k.prabhakarr84@gmail.com>
X-Google-Original-From: Prabhakar Reddy K <K.Prabhakarr84@gmail.com>
To: kerem300yt@gmail.com
Cc: andrew+netdev@lunn.ch,
	anna-maria@linutronix.de,
	davem@davemloft.net,
	edumazet@kernel.org,
	frederic@kernel.org,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	richardcochran@gmail.com,
	syzbot+8814eb62f4237492f201@syzkaller.appspotmail.com,
	tglx@kernel.org,
	yangbo.lu@nxp.com,
	Prabhakar Reddy K <k.prabhakarr84@gmail.com>
Subject: Re: [PATCH] ptp: Fix lockdep circular locking dependency in posix_clock_register()
Date: Tue, 15 Dec 2026 21:58:45 +0530
Message-ID: <20261215162845.114574-1-K.Prabhakarr84@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213145847.1992-1-kerem300yt@gmail.com>
References: <20261213145847.1992-1-kerem300yt@gmail.com>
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

Hi Kerem,

I tested this patch on linux-next (7.4.0-rc7-next-20261215) in QEMU/KVM
with CONFIG_PROVE_LOCKING=y, CONFIG_FAILSLAB=y, and
CONFIG_PTP_1588_CLOCK_KVM=y using the syzbot fault-injection reproducer.

Verified:
- 27 cdev_device_add() error paths triggered with zero lockdep warnings
  (debug_locks stayed 1)
- Both &clk->rwsem and &clk->rwsem/1 classes appear in /proc/lockdep
- Virtual clock creation/teardown via n_vclocks works cleanly
- W=1 builds pass with CONFIG_LOCKDEP=n and modular CONFIG_PTP_1588_CLOCK=m

Tested-by: Prabhakar Reddy K <k.prabhakarr84@gmail.com>
