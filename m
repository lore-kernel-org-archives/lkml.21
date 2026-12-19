Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695993;
	b=Zih13lGITJlIcBk/cSQRkjRupw9e11JraQ4dCK4RVicUVS2vHKY4qL/F6iNSX+KB5J7I
	 8VTGwXuDANmzItlSKGgYs2E+s9JytVxvplQSO6FjKd2GGOm6UKaywApYcgnmbne3unFJx
	 JBFN1r4dzdTIdL9oU3FqavheHMMAx5yiq+ecswTiMN1xcDl7bIqEjjbqkfqRGRfA8rTFQ
	 TFDuffSMQg36MUda2FyaQ3ykKA45IH2K4jPUGijUmHq/dKo3871oa6+i/HcounU/6bnUF
	 TRYZGZOYaWZf/UK1KkpJQ+cY+lV1Ost+ICmVHst1oGOr6eo+13E+EqG/n0ke5lVo9bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=VMZhmLzTXYpJhn2st+fzXbGQCulHTb+j8FpsM3QXcDI=;
	b=MHDrLneBSJLwgdYKvpmJjU31Qmn2UbVCOTpYaZdQpTfFB2XLMk4biyBAvIminScrUmJE
	 R9ym9Klw3HDBA2GwxlXY0yH7RsnJxkhNm6xAjd5YZWXNEdZAwBbmqa14mphGoGEkd3MwA
	 rEsF/Mt5/xrPudZFCbwrGNG89/f+2WwwLps/B2NuQ97C4kcNTjZ8F6eJTU24/kKCjeutd
	 aYCQShQHJ73hwUZprzLAcLv+lh7LBYMirWkdViVdU3Byf12oNt6f+bA6sn2KNDsDFfJ4i
	 JGileekBwZLt+hEA9ZGk0QDMTUNelSdtPr0dGTDiQuupSzBcUUMaQUt5PoMOPX5I2EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kenhou.net;
	spf=none smtp.mailfrom=kenhou.net;
	dkim=pass header.d=kenhou-net.20260707.gappssmtp.com header.i=@kenhou-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WPz7QByr;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01F24606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 15:59:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01F24606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kenhou.net
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=kenhou.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kenhou-net.20260707.gappssmtp.com header.i=@kenhou-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WPz7QByr
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3875618ad88so215800eec.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:59:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kenhou-net.20260707.gappssmtp.com; s=20260707; t=1797695992; x=1798300792; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VMZhmLzTXYpJhn2st+fzXbGQCulHTb+j8FpsM3QXcDI=;
        b=WPz7QByrB6YvVMoW9pVHKfQtCC2Db+TzoP8MNuT0lwCXrQCR9RF67Ui3gcWVbagdUu
         Uum37wsqHaDRGV2JSCmbBLglgnPjblWIduAdvDZq6NKtR0YIXTn1nyF1cX4/DjSrFdsg
         pIUmTOR4iNnj8jFnS5gpUmhCTfJiUKLnrQaNdSiBkiDsRT1byXv5Eauvy9qazHcxl+kG
         nKXaMjw9Krq9ZhwVtc+LCB/VTCzhzdQy2iTPJsKF4SySXEMJB1cqqKCi8lqM8M4kKsVx
         JzVG/UBpQq/FWQujuAygl71qlZTBJCFWY2o+HZnk95gaP+IyxKM64EJjiQ+HmjwDL1yA
         MsXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695992; x=1798300792;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VMZhmLzTXYpJhn2st+fzXbGQCulHTb+j8FpsM3QXcDI=;
        b=ejllWdHn/Dv6sv0R1KXv5zauZvoqX0a9yx0ZvA9nlDKAShoy1U01X/q1a+E68ArDzx
         G1JHoUNeg0i1i+sFzJ/21L0yT6qpQ0rtv+0tZCQoLTeDw4dk8X0Y9Eq/lBQhMARzQ2qp
         oeawHwEzyzTcFOlUXgz7xvLkp/QL8K8nikxR0V1yCESv5yDhu+P2T2Oi5fbBqxGIYnp9
         AVDZjGK/WRWrKicZwvWLfQ8drLCgyvy9pqD5IHN6OTNwd2vT4ike+7T4p1v1VSW7CZEU
         TRD1K9algGG5K4TztrUps5yrIdYRefK52/QJglpMKWgbzf16gU8M9+q9q+OyoH4rAipQ
         wmOQ==
X-Forwarded-Encrypted: i=1; AL+hErGH71spDaDiXduzwUqXzNNd7t+/i/DMSq1PZRMVKrOTjGSJjZsnJ0EL0j3TPNWQBZuq2i5LusLFUqxZBcM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMmtnECKqApVJ6M/z6DOU2z8XsvUlup1WNxnIlVxj1bFZWISQd
	qP+QeU7Slf7hKSHzCGPgIF0nPh8tmpYLsgmDYcr06UFCSrR3gGRSI6+xMC3KE0T1244=
X-Gm-Gg: AZFdTZe+5SfCaYfDHg1WoPWsmkHMxzVnms1f/Ie5L1Q+vs6aPHSHvgBSrSNtEEQzxzj
	ix4BkJuvO27VrFT9Vxnf0SY0zARWDE8vBkLinxb9lD4eiB62xIB7l/8VFc10f71wMYEvRYUxyuF
	JgZuatDZluAcb5bd2F0wprvcJRtDHAgn3NbIRW0Fi7FcoRWBwWnPdSV22H93DgnljUDhFZ9fDxQ
	CEN+7RZMmE4W8FvIdZAG9w6bFa0Qfth88mgcCCQwyeFCerymhmA7+1HZnU7PZcM+4u1DaeZnzom
	nNse/Puvpy7XZfZHQLQUofIBYsaSpSS30NFMvXRYs1zqGUlACGkMRby3plDz0bBbvlB3x45bDWJ
	tN0SRAnVcZvXpPLDMa13tt/6PUeDcQvDHXgCVgUELeb3FOuASQEAHvWWEba1ypKE1JTqRQb2oyj
	CfmFngHvjVm3euufvtlvJiZM56CM50Qak8xZnk0nO81nSFI/BhTzfN+dTMxStaEsUYC7RsLZU6s
	T0NqYJAB3ykTB7h+BdpiDI9vYSE9HreXspOhWXGx6FraUFezlbwmHAOKi6wMxl5saU/CoBVrJ1D
	smappohOqkELHol24NovC1TcpRa3OsghK1Ow5z+LbHwaBUvfpkXj+tHJV5pm+LYf4S94KU+FTA9
	0/pkUMz/RO1zfhlFBDkSUTPtUe5eazia/iPFc2tnzp1XHYDbkzwjDzZ9+sA==
X-Received: by 2002:a05:7301:619a:10b0:386:a8e0:ac22 with SMTP id 5a478bee46e88-38a999ca2f5mr2818986eec.0.1797695992027;
        Sat, 19 Dec 2026 07:59:52 -0800 (PST)
Received: from kenhou-claw.tailf09bb7.ts.net ([2400:4051:e0c3:e700:a4fe:2e2d:5a6d:e83a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3c3413sm7350793eec.29.2026.12.19.07.59.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:59:51 -0800 (PST)
From: Kenhou Iijima <kenhou@kenhou.net>
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Denis Benato <denis.benato@linux.dev>,
	Zhouwang Huang <honjow311@gmail.com>,
	Ana Veto <green.koala2979@fastmail.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Kenhou Iijima <kenhou@kenhou.net>
Subject: Re: [PATCH v6] HID: hid-msi: Guard against delayed 0x06 MCU ACKs
Date: Sun, 20 Dec 2026 00:59:48 +0900
Message-ID: <20261219155948.21434-1-kenhou@kenhou.net>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <CAFqHKTn5PZ1D1oTKhNGAnVmoE9zi4WSarAEOFKmO4sJTdV2EWg@mail.gmail.com>
References: <20261211082859.97967-1-kenhou@kenhou.net> <20261215182941.774873-1-derekjohn.clark@gmail.com> <20261216104519.1032985-1-kenhou@kenhou.net> <CAFqHKTn5PZ1D1oTKhNGAnVmoE9zi4WSarAEOFKmO4sJTdV2EWg@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Derek,

Thanks for rolling v5. I have rebased the ACK guard onto your v5 series
and sent it as v7, with Ana Cc'd.

The two hunks you flagged moved onto v5 cleanly (__claw_hw_output_report()
below READ_ONCE(drvdata->suspended), and the -ENODEV && claw_removing()
early return in claw_rgb_queue_fn() right after claw_apply_rgb_state(),
ahead of both the -EBUSY re-arm and the retry budget). Two small notes
on how v7 composes with v5:

- Window-wait exhaustion keeps returning -EBUSY as in v6, so on v5 an
  RGB update that hits it takes claw_rgb_queue_fn()'s 500 ms -EBUSY
  deferral rather than burning the 3-retry failure budget. On hardware,
  routing window exhaustion to the failure budget caused a ~5 s burst of
  back-to-back SWITCH_MODE writes to give up and leave the MCU LED color
  stale relative to sysfs, whereas keeping it on the -EBUSY deferral
  applied the pending RGB state cleanly once the stream stopped.
- Since v5 9/9 documents closed errno lists for button_m1/m2 and
  rumble_intensity_*, v7 adds a sentence there noting that writes can
  also return -EBUSY when an earlier command's ACK stream outlasts the
  wait bound (along with two minor commit-message clarifications).

I also tested the v5 + v7 stack on the MSI Claw 8 AI+ A2VM (0db0:1901,
fw 2.30): commit-ACK latency measured 559.6-563.4 ms with subsequent
profile writes held off until the quiet window closed, concurrent reads
during a commit ignored the late 0x06 without completing early, queued
mid-commit SWITCH_MODE ACKs (~16.0 ms burst) drained cleanly before the
next write, unbind during an open window aborted immediately with
-ENODEV, and s2idle suspend/resume replayed deferred RGB updates after
the 500 ms gate.

Thanks,
Kenhou
