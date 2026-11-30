Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796077780;
	b=wkp9WBMqJtj1cPNdIE1lBMrRdRDTMT0yKAKfPKH2uaYK3P8Huv/YW+ZzI1Z5kYsdSFYx
	 16EeAAT+jKOHVwUAd1fpZ+inaJqn3zhZyEGSzLZG9bOHghcVlEHVD7aZqTZGqjw9ODNR/
	 cPD3roxFks9f86Ss7unQmq5cpwjr1JRxKdq4dy/4hc2feU6YxqVjw4G98lN7PU/kk3G51
	 +RicXc9rRzrvNk001YT+FXe9Pg55fN/Lsw0DQI2y0Tf10+RFWHS/nS+5X5n2gbElQw4wI
	 5yKZ3Ffpwh3bVqW00Naxixc8ZmRm+7XEPf5iR7ukQPC+XldQaqsLXQyQcD/kX/yiYBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject;
	bh=H4VKmRLKC+F6vvi1CD/rn0mA7+VFl82npy3XQpOnceY=;
	b=SfCcN8Knfy/6/FnLReNRZ07b7Pm5Dbvc8y4i1/4+q8doRRFtkvsqZXNyLWerl35vl4P3
	 9ufvP4Uufe7eqp6tif1BXLZuk1viuvIskY1XFezVMPgA4oo7F6aefT4dPgT99YSk7vXRu
	 pltxv5/1rAhhM+MHfkqn7N3DH8GA5T59YoQc+fdWVfJQfHvIVz8H0EjP4paOQxGAum9fB
	 LzbAaFQBaVEDhBbqFJJG4k9Eqp7Fo6nPmovOTktu9z0tuS0W93ShuPBG0xnFQDvOcDqDt
	 zzTf82SGLfQIChEBWpF8j09UbgPKUFmcg+fvy3SWCs0jGyRlCBdpN1QBppGwG/vt6nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=QX8rJoIb;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C0BB606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:29:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C0BB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=QX8rJoIb
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-921365696d9so78279466d6.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:29:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796077778; x=1796682578; darn=vger.kernel.org;
        h=subject:cc:to:from:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H4VKmRLKC+F6vvi1CD/rn0mA7+VFl82npy3XQpOnceY=;
        b=QX8rJoIbJ79xfdB33FsDEm7QRxxrXiFgXoJ9iMdypCUQ/jV5sGtKMW97k26VBtyIDh
         mgiInHomguGDEfJb2zBHAVaDaNrQ2SNUkeWSLBE/Vym/ARILQTRWeoTw14sEyuT0CAnP
         Z+5iXrMIrIUO0FaH3jlNUAt2Y+sycaOkQX9uFW3R8sqFpQMA0edIU5shqCzRg0/js495
         Q2N0UoQVLfAP2JPl3d7Zrpxr9CCv28C7f1HTXMzhzK8QTnqF1rh6BOHytAYdBUcnzTW3
         97xB6vrzY2nCb5uwLs/U9mub2UX+7kFLET0KbtD9GVPSmlneOQZCziIJYt+euDam4EAM
         UIlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796077778; x=1796682578;
        h=subject:cc:to:from:message-id:date:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H4VKmRLKC+F6vvi1CD/rn0mA7+VFl82npy3XQpOnceY=;
        b=UCUedelB6C807nU0SE+EQ5mbaVOrL5QbR0Bnv9QHEnvL0S/8QEV6mbZP+UzBtEx0k2
         FHeUAsalh/q60U8+wGKy0bGevwoYpomfBodcMF/PxcObdcnYSb0Sx+vXp+TdwcckGvwR
         079KR1RNgqCbT5Pr/wtVIwAMcj+T9U3ZukbesrvqFF7ZNMI9muLb6vtwySuudVZQy6SP
         OsaPYXJiToauZ1qiQBqrkQXW3/xU2M8Y6HVj+09JMM4TFDpjWUoAVp2vyByT2XStd1XE
         gRzgDSjueC0i+cDGgdGa0snSWj4HZivoqgSJ0VMLF4g4GiAtON5dXynAne6tcc8rEO1U
         YHPA==
X-Forwarded-Encrypted: i=1; AL+hErHvcj7POHqAFYVC5WkMB2EQdWeG9Lj2Q4+mWmwnJs706mTxaaWjpz2gL0SUDibdkDFDXL92N6DEEU7kzHM=@vger.kernel.org
X-Gm-Message-State: APuU4Z++nii2plXarWZSyqHUIqrUql0oW+aRAWo3yBahy5TDorJHSMdW
	DbSyLY+2QNTWdZIDxvzgPxv2IhMFfkV6dG63/Qdg+pUFzY3qLi7g1rqU22JaTwpgvg==
X-Gm-Gg: AZFdTZdAntwgB76bmk2sX+O91HwN7sAlqOHwoG2A01XJuD/wafg3ZzcOZ5++NQ5Ddg7
	nyBqAFsHFeDS534Uj7WCm3ZEGdxC2StgkVO4rCzTTpqcgXD9KuxffN5/ZomvsqApzaYUJX0pugO
	aGhYp4WgjhBod+XgQ7m4pJDbIP53IO7OvyfVilUgLEkGr4RwD5hsQ1yqCbTNexB51kgcoIqcWaa
	KF8GT6LL1BEhSTkfK6Bzs2gQomAFs3Lb/g6MHsfoiHcNhv1/OWrzBfXtECV/TmrCCIkapnEkUp8
	GysLqzZpZ4hhSXECp+FZzVxUhVKwaZJ9Pv6sXnNNZKuuGHZ9s8u7fBHP8qSEzz1F9A3DIv6FG0h
	EHIcluMdxCKH9/tM4EJn/apApz5LfBcjB59Obkfj785YPpLnWHuNOE+FxN5iJOBHAjWhqTUQ3L8
	UmMv7UvtuYbmrZCnIlYLvYDXBwV0JaAkZrFGdsBSx0X/e8lAxvwbmSvLohEcbT3XaQ773MFUu2y
	5ca7tvgobOn9+jnyh2SZN/egKkITIdeagwCO0GdbHRqBIQ2fDh9bQ7KR48MEUIFxAO9YzdwCPd9
	ND7aAgzqlsbkzteqtnBGWMKFEtRlt5/yJ+WMRui8SDpTFrYIJqSifVw06cKDjXd4lvDKlYMt0l5
	/d2UVQiCs8bppmlC3duWjI32JFPfddA==
X-Received: by 2002:ad4:5ae1:0:b0:921:55b1:8b37 with SMTP id 6a1803df08f44-92155b19119mr536998336d6.11.1796077778318;
        Mon, 30 Nov 2026 14:29:38 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a1d948sm305710606d6.40.2026.11.30.14.29.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:29:37 -0800 (PST)
Date: Mon, 30 Nov 2026 17:29:37 -0500
Message-ID: <13945934a668581f5cbe71802d2ffbb2@paul-moore.com>
From: Paul Moore <paul@paul-moore.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: selinux@vger.kernel.org, linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [GIT PULL] selinux/selinux-pr-20261130
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Linus,

Two SELinux fixes for the next v7.4-rc release: one tightens a size check
in SELinux's labeled IPsec code, the other ensures that the source and
destination port of network related SELinux audit denial records
(commonly known as "AVC" records) are properly initialized.  Please merge.

Paul

--
The following changes since commit b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f:

  Linux 7.4-rc4 (2026-11-22 14:57:40 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/pcmoore/selinux.git
    tags/selinux-pr-20261130

for you to fetch changes up to ccdf17db1bca87a0a8cce47d51a3cb21290b8536:

  selinux: reject a 65535-byte xfrm context that ctx_len cannot hold
    (2026-11-23 21:19:45 -0500)

----------------------------------------------------------------
selinux/stable-7.4 PR 20261130
----------------------------------------------------------------

Arina Kharlamova (1):
      selinux: reject a 65535-byte xfrm context that ctx_len cannot hold

Eduard Orehov (1):
      selinux: initialize sport/dport in __ad_net_init()

 security/selinux/hooks.c |    2 ++
 security/selinux/xfrm.c  |    3 ++-
 2 files changed, 4 insertions(+), 1 deletion(-)

--
paul-moore.com
