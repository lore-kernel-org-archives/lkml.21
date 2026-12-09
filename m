Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789680;
	b=Vt2ZFbjjyp5urH0McQLa6nP1ROPrwaOvUIZrsP/Vd4OueMEaYgusV7vlqmgIAD0oPXFP
	 Z8UOevoijPYitN3voIX9Zu3b57qqHxi1VjrU4rRAYCiAefkGW6XRD/uBcUgcw0kY/7+iG
	 L30dpQ5Zw9MtP3HDqNQfhO5wvZP20v2ggOXmliFlkGUgdN4uK28qYRPMOWgc5+C5g+wZJ
	 TDQlHrNfP37xP1ekzjEREgvaTicwyYconK4a+IdW1usNkN9YFPLDJsr2PMWklw8k92avl
	 Cnx43BXewSN7wPd+elw8UScAMfUNhEQtOS1C0ORpIAvNzeYE7jl6o0YXKptYyrj/qoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sUYLrElNuE/8i6/NNdq9ZuhoRQoWcIYKFou5C+XztPQ=;
	b=Aa6330+I/uDYv6Fu2a9T7J1ie3hN84AcvCtPs7w40goX53STKvXR59RCrnwEpUx3HU6c
	 5C/DzUsOrYfC9ccdt5YxO+kW3SsTaFFgCWGdEcFY854ylZQlcZRN6l4W+HjoZNgPRu0kW
	 wrR9KIOHgeXDty44WVgVQ7WevED6yWJ7UkhoEETTzCpLceOuSuzS1Vwj7++kRfocDGCyD
	 oGI99KEeqCBiZpKIQB6nePG7kOHmGNz/HS76YbzRsZfholaoECIxiIgnFitj5XBxWTbAS
	 +Ibrwh1QJ0Qfee0i/uOJQ55a4Sr4JI12Y++ziQ4011t1l1Udc3U9J7vrzyNPXOeRkrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZdeTVsI8;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E28FA606A320
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 04:14:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E28FA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZdeTVsI8
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso413458b3a.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 20:14:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796789679; x=1797394479; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sUYLrElNuE/8i6/NNdq9ZuhoRQoWcIYKFou5C+XztPQ=;
        b=ZdeTVsI8RY97WdzP/UHQQV0qmYYOQYWp7YOprrsoGaaiIRxc3FxDOznzjHZq0FIMAr
         ZO7jIyukZ5NriKwRUH/77lSuwbDDtMlIe34N9bXyqNWThiCsy1uC7i58Frac20McFYyu
         CMKtkQZPCAYsgPHPPmmyOcnHQvn9oOxy2UqFrwkHrJubMgaTmx+VDfZivhEBzgqaVUu+
         UtwF9FwqrVgQ5ZvBDgA4VJenl41GzfSHuHjXDfr6objQmM1VQqJvem8EMyHldCaVr+nd
         cda28Ne0rs2uaFJCzbqMZw5ewNJAuU4N+89A19oml383olmHmmlI/6/k3XLIKcFeu1OC
         jIYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796789679; x=1797394479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sUYLrElNuE/8i6/NNdq9ZuhoRQoWcIYKFou5C+XztPQ=;
        b=qgwkwjwebWHjjTH+tabB6ySVh7AJjoDMZ4O9JD2Sw7GZCez/3KrTF6cNTshJklPO09
         ySsuP2xoHPsIjIoGGPtCyoVwUS6C+zMwJdCtvkggOJztYjbhDXzmj2TPuFEQ869NtDd4
         cfmnSwoptpUNGayszBh89YiS4Yb4pe5ecFAtFcNOEq4hP/MJ8OdLZTmWXO744hJRYLAD
         pgx3VFmGy9+v2AI5H4vgrfBEhMeAstAC5qt3q758IvwVZd5hlf9LsLfnbjpa24OBdeP5
         7er39A/CYD/n/nsf+tt0BfilWUu0DBB4Z/ApDp/w6DsYy3EZg154zLnYhQvWmpMOaYEa
         N4Rw==
X-Forwarded-Encrypted: i=1; AL+hErHWIBwjL+uwHJtmcMGld6ev5lRBZgL6etVXYR33yHOaMuNa1HveqPtK5GFUum1h3iM2V73/OGyfalAid1Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwV+7Vuzs9PPDWpNxNcAUKog0SVHsySewNJO2SyL0+ByLg00ro
	aeycukHm/FiRDBjc03PyYgl4HGlEnG1apYLyQ3q8R3Nb/YnFs/QYeKap
X-Gm-Gg: AZFdTZeY7MetFxwO2acTp4mhnbQpDS9rfb3YGC/mFrnCm2FFxy88hWtpGdDzC9WHvnk
	aRsPjrIpYe5Qsw0P2Z99xFYpzlDyBrjA/Wdp+85hvy1zmlJcSqvtjkRXLXv1VSGLQqcDjxw/tpj
	Bfd3wCodVeeUt7rra6S5LtE/UKsZNcgFYtD36bZpn18gk2Xb5//k4TihfnPmgsixg0v1UFW+Wc0
	XLhVWGN1wnow1bNm1Fk+QVsu4SBCCI0oyeFcYzPf5Cu27UoJkfNgbm3ffuqEJJl6hJvIl2ocld4
	ANXQtn/1oNXsxD85Sp+hONj30Fw6KLfGQXylrpG6p+yy6YB6WB+HozixGqoQNn21DTQHapB1mM7
	xbowGGNc4r33+YhBUkCopgq/TM754Vhz453GY6gXL4dx0PdBZeV9sXuS7BGHwhpWsf3AWH+X/wt
	aWk0oB16uBg3QeORAfaJgEl3KFUMhM8EsLQLZhWbRbUYxJ+vPgDa1F/hzYClZ/ksaZAXskEZeV9
	B01maqx4BWHbIpq2PXo15WKMyRpQ63wkQRtRT5sK10uJAROyZX2YaEG/wwpcHVhaWT3l7Nt0qmB
	G9frbaYs94g+Yjp45Cb5oaC1Rm2bG0MVkyxGb44P3V2BHyLNGtbqAcd3gB5BBIwvRQxCEA==
X-Received: by 2002:a05:6a00:21cb:b0:89e:b291:89c1 with SMTP id d2e1a72fcca58-8e4fe62a338mr2046858b3a.53.1796789678974;
        Tue, 08 Dec 2026 20:14:38 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fbf8cf25sm807604b3a.33.2026.12.08.20.14.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 20:14:38 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Eric Hagberg <ehagberg@janestreet.com>
Cc: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>,
	Xiao Ni <xiao@kernel.org>,
	Jason Chu <jaschu@janestreet.com>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH RESEND 0/3] md/raid10: fix old data left by skipped and interrupted sync
Date: Wed,  9 Dec 2026 12:14:00 +0800
Message-ID: <20261209041400.1839664-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204174621.3475573-1-ehagberg@janestreet.com>
References: <20261130193139.1401044-1-ehagberg@janestreet.com> <20261204174621.3475573-1-ehagberg@janestreet.com>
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

You asked for a check, so here is an independent run, including ARM32.
I ran your script unchanged on v7.4-rc6 without and with the three
patches, in QEMU (TCG, 2 CPUs) on x86_64 (q35) and on ARM32
(ast2600-evb, Cortex-A7), with mdadm 4.2 and a busybox userspace, loop
devices on tmpfs.

                          x86_64          ARM32
                          base   +1,2,3   base   +1,2,3
  far-recovery            PASS   PASS     PASS   PASS
  recovery-small-chunk    FAIL   PASS     FAIL   PASS
  recovery-abort-far      FAIL   PASS     FAIL   PASS
  recovery-abort-offset   FAIL   PASS     FAIL   PASS
  resync-abort            FAIL   PASS     -      -

The verdicts match your v7.4-rc5 column, and the failure counts on base
are the same on both architectures (small-chunk 8/8, abort-far 2/2,
abort-offset 1/6, as the script prints them: stale regions or copies
found / checked). resync-abort was not run on ARM32 (no dmsetup in
that initramfs). One run per cell, no KASAN or lockdep.

On your first question, one data point for raid1: I added a raid1
version of recovery-abort-far (two members, 256 KiB bitmap chunks,
64 KiB written at the start and at the end of chunk 0 while one member
was removed, then the member re-added; recovery paused at sync_max=256
sectors, mid-chunk, frozen there as in your test, and restarted; the
kernel logged "md: md127: recover interrupted." and later "recover
done."). It passes on base and with the series on both architectures,
one run each. A control run on base (x86_64 and ARM32, once each) that
is frozen at the pause and not restarted finds the end-of-chunk block
still old on the re-added member, so the test does see stale copies;
after the restart it is current. This is one scenario only, and I did
not test raid5. I can send the test if it is useful.

Tested-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com> # x86_64 and ARM32 QEMU; resync-abort not run on ARM32

-- 
This reply was prepared with the help of an AI coding assistant
(Claude); I reviewed it.
