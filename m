Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798895885;
	b=uoQCS5CYgr0kkyNPwzbB87yDr/id0ZAiRu/VVDiw3Graf+NiQJ8Fqs1mNdHS4hmKjFxm
	 daYuv8vq7entCKk+TUHDWO1NTw1anomVhdKRke7XDgX4THT6VueIagSaE+d43p5ff69Tu
	 2weTGuXSkG676G+HgD+BQARTjpn8Z5Mo3CuMuFse6dMM2Nt+jNipRgNzZ8KYixr83lfDC
	 /CO+oJ9COrrXds3BVEBdL5648QXNj44DJIwIuSekFoKy6UFtijbgynhByYW/thMkwhn2Z
	 9Athh99KWnWf4T2uNrwDFXmtdgIUO322oudlo9/YIgZJeby6p0zYJ5HzYk13hGzyVOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wjHYrWl7pXfPCGUUTH3rZ4UczlY7VNh91q4KTZrD+Sk=;
	b=vmeUXJ2QMS7kLFXpS5Jz1nd9XCLWTwArIRadBeWSz/UJPsx2LvV+IgnIGYJtuI3jVQjX
	 SYANdJNufU0hhLH6rjvmRt0UE5+MBLgrf4GBFVe9jxw9l034bGryHDHGeZ2tga/2xWjI1
	 OEUrIGccrhAKi5p1sCEwTYYoHaeBEYQX+cj6HMLV2omzbk+fQ0nwipuKh6npTahqoyM1e
	 I9qlW48L5/YpeENvwt1hP0HMvb1Ld4s9H2F+Nt8DJ+c00lhi4bzIkTretFHJMurykbIbJ
	 fdwGM1VQ3lEDwUosMonpE7YnSbfjb3vagRR+GMY/VZHq6WvyBr1q1CaoMsHEaJaNzLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uUonPcfr;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90D7A606A683
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 13:18:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90D7A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uUonPcfr
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1a3c08d6928so11240269c88.0
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 05:18:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798895885; x=1799500685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wjHYrWl7pXfPCGUUTH3rZ4UczlY7VNh91q4KTZrD+Sk=;
        b=uUonPcfrTYePiV7GU8IsmZ0Kb15pU9Yx9Ib2bu8GsllZ3fMS74MjvDYFWAJ4qia6s6
         RFK1FPFH5np0+raAz5xukj2D4Hu6QQwXMU6spEoIhl48Ue4nTBaCtQ1OEQS86ziJsTZQ
         JgWURFOW8Uzwrd7kf3fMLr28v1GUw2or1NU8eZkBNEU0GSVwCTo58HG5TP3badG2BjJG
         0m3bri7AG/H1vW6UqTHEIsGQJX8JCwHSzDRNOHpyasDhHrSHs3AwJLdSvnfy4vrbVgQ8
         ROhmmQ5sGong5VIKkDKK8s2t0jP/0g3CJJC1jna9J+mQfwbbNgolvGk4BTfuDYjlBcxJ
         g7iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798895885; x=1799500685;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wjHYrWl7pXfPCGUUTH3rZ4UczlY7VNh91q4KTZrD+Sk=;
        b=wic+S07jGywUyhNegD3mVJvTtOh9jOK4a9ZARFJiCMr+RBKUfG6b3TxhIOhWbDrGcR
         Zv04FXXwMUxPlzj4yxAcThKIfwq6c7tVWtJl+c2EZiPqYsPnkFyYqJVrl63v+mYf4u/m
         4pa43J4y/VuY49j+UXfxftaVmt7csKvylJp/OIkEFAPAl+7YlePU3B6+PFDDpqNfZQNz
         hworBwdUKBvae/qFvjDLOPsvSBsx+3PFrSdg6fLBAWCZ01YKXElD5ePeB1xWW/RHaz26
         z2u1bmTczd5VnsqeTU7HvP6WRoevwVwYadJilrpE1NY/hUz4kRVIXWMTEaMUsox6xTbv
         xTcw==
X-Forwarded-Encrypted: i=1; AL+hErFsUUyODnqyvdO6xgTBP7InGOIvWhJ3cvfmRf6MueLxAd7dWtxFmQ8JEllegRhEwcc1Om83VxcQqLbbKIw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHt7037rve+TkgfuICPaEIqz1GYbXARpy19Ik0ZrVQCw1rUWlNd
	fl6iHQnfzbC6AeDW1WZS7L7fZdYiuJiO7+ptyhLyhmDuFAPDaOjT6M+V
X-Gm-Gg: AZFdTZcBleMfP9i2C/r9oOHYI1vjI8OCuD4xEExDxnlhPw9sHSM9Xj750DjMwoOj54c
	eYS0wsdSIGkGuEF34703Yp2BL2SaQopdlYcyW2qsIinNFw+3pMWQFc1Gc3ATPoMHjvy1KUAZo95
	YDlGvmmOKYScjK1AT4mZ++kaQtxjfYmTluN0NbRcCWHQPGMrM3f4skoPPYZriNVg2badfE4fjjI
	2oJobX2/pyuko3kkGnAtvUGCcjoXakkbEwolK9WhSVohxwN5WDI+0nNv3TqG1Q8BNHA0EqZz3OI
	4JbioEvPjIDVvkBuLSPfBIcTxL9L1r71mY/xvCOoJjun4k2hNZ7mAK0NEfWhrXNSMdVSgZsA8Bx
	iHZH1fNa6q2MRXiMSmsbIiFp9bgAp5bQc0k8WQpB8tDYIwH6W8+80vuZR0hOaHi1KFNb6QqittY
	SQXHEzVIhLGITMhKkE4QEK5erTI7zGY2eG4zFnqXZeAMQi9Y+9tWraNPkkiPcNaJ9r55r4caCNN
	q2/59ShLTEWtRbjCzCxTWepp24XRrv4ZpGH4RIfxAsKAmA51hvM7jnN+8G3imQ0n9uOA6zTMNpv
	j30GvvifzBV4cTqq8Gkp7McX8QIz4F+DV+p7QbX8m6uArueCxK4bycoT9kSVN1lbFRsYrvPjCDM
	N23tbA9iL1qe/BNpM
X-Received: by 2002:a05:7022:785:b0:1ba:a4:a0a8 with SMTP id a92af1059eb24-1c9b7bc7f14mr59808221c88.27.1798895884462;
        Sat, 02 Jan 2027 05:18:04 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm139453099c88.8.2027.01.02.05.18.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:18:04 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Vincent Cloutier <vincent.cloutier@icloud.com>,
	Yaohan Li <shunsheng1218@gmail.com>,
	Wentao Liang <vulab@iscas.ac.cn>,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] power: supply: bq25890: add the Silergy SY6975
Date: Sat,  2 Jan 2027 18:47:55 +0530
Message-ID: <20270102131748.ced79cbb9093a02e@lapis-mainline>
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

The SY6975 is a single-cell charger with the register map of the BQ25890.
It reports part number 1, so the driver refuses to probe it.

The SY6970 seems to report 1 as well (ESPHome's driver for it checks for
that), so REG14 does not tell the two apart. I only have the SY6975, and
an SY6970 would show up as SY6975 with this. If you would rather have ID 1
accepted only with the silergy,sy6975 compatible, I can change that.

I tested on a PamirAI Lapis One (RK3576) with next-20261229. Without these
patches the probe fails with "Unknown chip ID 1". With them it succeeds,
and the status, the charge and input limits and the ADC values of the
driver match the registers of the chip. The battery voltage is within 6 mV
of what the fuel gauge next to it measures. The input current limit can be
set, and the input can be turned off and on with the HiZ bit.

D+ and D- of the charger are not connected on this board, so the input type
detection is not tested. Boost mode is not tested either, the OTG pin is
not connected.

Utsav Balar (2):
  dt-bindings: power: supply: bq25890: Add Silergy SY6975
  power: supply: bq25890: Add support for Silergy SY6975

 .../devicetree/bindings/power/supply/bq25890.yaml     |  1 +
 drivers/power/supply/bq25890_charger.c                | 11 ++++++++++-
 2 files changed, 11 insertions(+), 1 deletion(-)


base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
-- 
2.98.0

