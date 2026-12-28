Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469691;
	b=OQ/u8QfBgcuEl4hDN7pCaSskVDhXUQB646INyv1FFHH2THbfGe6QCpU++IuXyx31iLic
	 7G3QAmTIT7trie7mMbrYFT61CY9t5V0KOnkhY1ECkzcJz5H0Few7H9h90o/0mKHpVdwM2
	 HiyHiiBFcNQt8FHW5WruqCgtb9ZyXKwJ3+AmSH59rX7u/TcOnkTDPEW1McJ/nXorLtKAP
	 Ntu8f+jmUxAgbNKqCQlc0VLPjX86xXfC21/PgXJ0etiZGozRdOUsTlVgEnU7oS9mpZjHT
	 TA2IaQ59gKRx0X3rgAGGJ78UkTqYg3VKVQ179QO/llXvkImHIcX6YWO/qYiKpTuCWgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=P8E/v+GVc9evwaIn94OH17j1arV4vMVr1mnCiX5RsQ4=;
	b=rZJoVLT/vQ2bU3j5wRY4bdWoAwt4/AjhXrbgtvrMO3H9jNjBkp1dNOTJpDraSl3Zi3Gu
	 IsoGsRTeVbkJgZ6tansRdGS3hpwb8p8GyfLBuSEDBIkMPCyoDq3tR/okOWK+CJ1ZDdYst
	 olZtJd07s3v4REpQNjwfXb6FiPwnfgJlNDRJoyzGOeMY/Ti/lCOV4txZGC55/3sIKkccE
	 yZZX/1MUGk70y135axasbAtkAyvBsdZa5zq2vB7yHXZXsC8TJ5U4wa3H8LELZlf47/nMC
	 9qhfE7ELO5kaYiYX59VovHIgzhWJXWThrll4doo/k6KAVd6yfEnf1ZOa3mTgi4g6TCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mbiU2fYp;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5342A606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:54:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5342A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mbiU2fYp
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3bc87b5e9dbso350988a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 06:54:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798469691; x=1799074491; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=P8E/v+GVc9evwaIn94OH17j1arV4vMVr1mnCiX5RsQ4=;
        b=mbiU2fYpS6EQZUvfbN8pCch4QEM3FFxF1qUMSAALyas9pGO8BxcC5IdqsE78BpiTy3
         4HOhx8iRggNQqTn6GVkwykNcmdKyPITYMVMPiKeIfG9XQlDN30Kzul56uPe/BGf0MwGK
         kbO0SgZAWayBeHArFN29Jys4sJJdheIzsBW+OvrjTCrNqz2/+j5LOWxjOxCT5BmYGLKy
         z2emAXHE7HV7ocVqbDCKKlNq/f/2ITPApWNL0BU7FFrCT8bQw/EQJ1UjfiFRn9NsX/YS
         2AbbgwJzVIhZiLxB6Fbz2Oa/glvi2SRCL+ARPC/308rsGekTBQIwzEREctJ1JlvQT/S7
         lpiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469691; x=1799074491;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P8E/v+GVc9evwaIn94OH17j1arV4vMVr1mnCiX5RsQ4=;
        b=Ei4i4ovBVWziQNR0JKFcR0frd4sG08twlMubzz6fxTyLcjpJgtlTF6OanUMi3tIOi+
         Xs9yU1Bcc52DGfbP+4y9uQAojzE6YdAwhiHarT3k4d6A51j4a4jSCf4qAR3UIEpDzXfE
         VBKj49DYpDyDoHlZLMOQYDlIyULgA7Co6Zh7mAyPNOjmnHquHiycjP2XeZezCtACzqv1
         0OV/AZBlgdllQebX+LjSDllGkAk+XwARFlPxf0m77oCjW2MmEftzEmb/FZWuZlUbFt+4
         FGo9pWDFlNr3H2OVDUZBu9lh/9JB5tNx0js1J+47MqErwR6hz4ZT67UJOqDPU5qP0Pxt
         D0ww==
X-Forwarded-Encrypted: i=1; AL+hErGCvqZOeEn084u6qPEUrZoqJHMndyktnGzOWmM7wFb3SeCqEFoZ1T7uq4J9kiiwzcpaXw+Ptwt9agXWlR8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgGLOyOcVINPaOTy5Oqz5kR0Jd0TfwZTByur7i9PghWtd9c9Wp
	/tN+9FgncGcwAsm92eyRcc7PhqEv687SVDJitYN39P5N1pOZImTaWTvw
X-Gm-Gg: AZFdTZdd90gbxyTmOoRdPfiq/lvVRcBdPa0vuzXHc0DXNL0iBFMCjv0rd6JCCs3dLLd
	T52zk6E42j/e6wnqVujNOr6yjMJxCno0uqfNpIeQ/6d2WNLpFwlGeLuWJPQlDsYR5z9KfFF2H/p
	jl/hzRPJQP23JyMZaAgCcBE97amCfWsdsRV5vZEF90B0j9R0davpbbL5mVIeonMps8AkVvot11p
	lidezDxr62dB64ICZD1yv5mESZoPsch9oYe42v/YUfPrVoyCYvvZvKgi7IV4DWCdWtz9Hbz8/l8
	lFurUzGt+6lpD2jVv5HOPubI9tMoQ0w9f32fzdH9gJF54D+vpHQyV9GjoxFsaZ1maSMz93As8V6
	rRAUu8lWnxoAOq8YFmXMIXBpzAOiqk+Kk/TaDF79KOr4bsNPgtjVqZqcp+BW4nxKtBf992bcrga
	R7EhhrP5od5yGye3xTDjUyeZBuDjhpMwUFtW/4ZhqmVV6YXZMZK9a9vJc8QK229NU7VO7Yd4WI+
	m+apXEXjhkyXuvBecNETPCuiCXwWvZSH29CMKMdEdk9fWf2qYb+evQ67BhYWOOGwSLPNl6VA8fM
	kf99BVD3Dt0L1VS1sOX6slSFiXJY/Dgpviqt3WHvbXaI6/4qEc6KyJr6c6xf3/GxyJekxp4=
X-Received: by 2002:a17:90b:3b87:b0:3bb:cdfa:169d with SMTP id 98e67ed59e1d1-3bbcdfa16d1mr15003933a91.43.1798469690575;
        Mon, 28 Dec 2026 06:54:50 -0800 (PST)
Received: from duge-G3-3500.taila331c7.ts.net ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcad1da1bfsm259912a91.3.2026.12.28.06.54.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:54:50 -0800 (PST)
From: Jiayu Du <duge1256@gmail.com>
To: daniel.lezcano@kernel.org,
	rafael@kernel.org
Cc: rui.zhang@intel.com,
	lukasz.luba@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	dlan@kernel.org,
	troy.mitchell@linux.spacemit.com,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	p.zabel@pengutronix.de,
	me@ziyao.cc,
	linux.amoon@gmail.com,
	shuwei.wu@mailbox.org,
	ipedrosa@redhat.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Jiayu Du <duge1256@gmail.com>
Subject: [PATCH 0/3] Add polling temperature monitoring for SpacemiT K3
Date: Mon, 28 Dec 2026 22:54:31 +0800
Message-ID: <20261228145434.47765-1-duge1256@gmail.com>
X-Mailer: git-send-email 2.43.0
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

This series adds polling temperature monitoring for the SpacemiT K3 SoC.
The thermal and hwmon interfaces report temperatures for the SoC, VPU,
GPU and four CPU clusters.

The series depends on the K3 eFuse v4 series [1] for the primary and
backup voltage reference calibration cells.

I tested this series on a K3 COM260 Kit with the SoC information
patches applied. Both trim cells read as zero, so the driver used the
default calibration. All seven channels reported temperatures through
thermal and hwmon. Temperatures rose under CPU load and fell after
the load stopped.

Changes since the RFC [2]:
- Enable auto-zero and select temperature output before enabling TSEN.
- Explain the interrupt mask polarity, how to clear pending interrupts
  and why the driver waits after switching channels.
- Specify the interrupt trigger type in the binding example.
- Match the binding property order to k3.dtsi.
- Inherit the interrupt parent from the SoC node in k3.dtsi.
- Carry over the RFC Tested-by tags for the DTS patch only, as the
  driver initialization sequence has changed.

[1] https://lore.kernel.org/all/20261129144250.3212056-1-duge1256@gmail.com/
[2] https://lore.kernel.org/all/20261204142313.137015-1-duge1256@gmail.com/

Jiayu Du (3):
  dt-bindings: thermal: Add SpacemiT K3 temperature sensor
  thermal/drivers/spacemit/k3: Add temperature sensor support
  riscv: dts: spacemit: Describe K3 temperature monitoring

 .../bindings/thermal/spacemit,k3-tsensor.yaml |  83 +++++++
 MAINTAINERS                                   |   6 +
 arch/riscv/boot/dts/spacemit/k3.dtsi          |  50 ++++
 drivers/thermal/spacemit/Kconfig              |  11 +
 drivers/thermal/spacemit/Makefile             |   1 +
 drivers/thermal/spacemit/k3_tsensor.c         | 234 ++++++++++++++++++
 6 files changed, 385 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml
 create mode 100644 drivers/thermal/spacemit/k3_tsensor.c


base-commit: d6bcfc94eb4da6e089c5473970cd96727292fd97
prerequisite-patch-id: 46efc135593cf02c0fe0e4ecee64414c6a0bf4ae
prerequisite-patch-id: 90781adce6b9f5e27c5460e3e49b0fa28455fcd9
prerequisite-patch-id: 54588ceef7a5671170d430e464d41ea2cb1cca01
-- 
2.43.0

