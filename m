Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796573907;
	b=oJtSSQffD3IixKmV1GVi6PWl0zdCxh6fBWrHaloyqYCMGlfpakM/We5+IzNNuirLnIUL
	 p4un6/SzvtJ4ESYVec7rVtb+B1rXGdXp9EixtL+PsGvGA09HWzmEN2gV85azRvFro8xYW
	 8df/kDzqkyN1QMZld3Wdm8dOtb7dOuGnbF0hlzgKgv5M6bzlMWyl9fenslJP8szAPe+lD
	 I0xmXNaA4eLYR54x34KC/nOKqD8G3tXvtlF8Ahcv3IKgWpfurd5jaZWi3vFGtCNLWjWy5
	 KEcWYC11ALzVrkLoiIl3KjCqWH1fF9Hun1QZ3fH6zysUZC+FjyQLuDmCtOSSCVjBgXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796573907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oWeHAQs+2LYsmRYgbGKlwWMYIV0u1bSAc/gHF1QWBH4=;
	b=LD4Uel5yo0aHcqv+fuvkVobfXyvwE6vhLu5uqI7mrvCoHEbiJJCHYZ/97PsvbQuZXLLZ
	 z7fgrUVpkfBwdRk7JB61iXH4rFlmZeUlsFGUX1J/8RNa5jibQJo8zvDDRfvZkg3XjZZ1w
	 GylEuTYeYJwGg1dd10s1szh1ra3KmT1CI4tG2qstamKE/YUIDu89Kqznp2y9AtNAghPJF
	 RN1i9kFQfB47lMkiO6ZxtGGb8KEOeBs7rsSm6pOZpZZeW8en7fiUs/YK12KopA70rnkcA
	 AxtPEGpneA4eVei5np9doowoXimhYN0tVecRmlgjR5EJ4tN+yjF76NGLKr3f+WsxMXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="psbk108/";
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 729C0606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:18:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 729C0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=psbk108/
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso5658385eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:18:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796573906; x=1797178706; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oWeHAQs+2LYsmRYgbGKlwWMYIV0u1bSAc/gHF1QWBH4=;
        b=psbk108/RnyUbTBDHbhPD3KPY49KEdl7BlJjCFtzvpuik6OEEhQ1fe29YQ+qfdynt5
         kKVIYSHKF5Q8G8FtAeYD3j7JAmGCGLklyw1xSalC44NS+saF/itJqGsjABqKX962zgPm
         Ramukh8p6AqHDkgaSzbRMPVPX86qOuwT8qKulIcmzvfE08k1y+yYzGxS8ilqGAaAM5C8
         yFTPO7PBC+ZYEzlboHSvtYIEPsoIpgJMPN5ncWfCMX4Biq8YSbB1ydoZT9GzeWd7cgE5
         VccE/NVYw/taS6wO4hd7+UEokWtQwzQavCV0QFnWYiSLPa78OYvBDMr+h2BgGQPo7XfM
         3oLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796573906; x=1797178706;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oWeHAQs+2LYsmRYgbGKlwWMYIV0u1bSAc/gHF1QWBH4=;
        b=UrjLo+5qsnhR96RuBtpBSOvBSOUWnNBD70vD5tvZ25xyyXt/MoyqedBDH2ShM+a5lH
         JxSGWFUrNEKnH0Tw69xbe3RYaOSZKBdhKenh3hMDb1Cf8+BTFg3OrtmdZyI971MoS0gM
         T+jJkN/ylVqF0Zi6GfiXaNmpmTrrYueRT4NPgAVsrUD47US1hJNrkV/ejZ6lxNy/exov
         PxzGqtQ6kQPzLBe0KWUtBkJZ/JpGKUxD9kGWlEphz5b836iTdA0lVHkRatuZ+6ce38H8
         9Lr1EpGjQCiXnd8cVWKThM2gfVV1dunjVGpS2g7QqRet+s7NvdszY7/pI3P0Ik1mNoRV
         TTXA==
X-Forwarded-Encrypted: i=1; AL+hErGUq6E2k9Fxe1gFRSI+Z7oXbvDAP0ZV6N1qFLpWyZ56X/a841urJckpnW94gEmS1DzHIO9WuPBdZtDAG70=@vger.kernel.org
X-Gm-Message-State: AB4q+uFaVJzQm9//K5u2FdQ45eoimqr0641X0IoDrgBYgfwKSgugdcYp
	ZQoQc8FiIyPq8SaG2Y5KKI6SodE9/uoCdM9KN2U5mjiXqv6D0al+xn37
X-Gm-Gg: AZFdTZdmwjX1Jwib4ngKL6Z+h7AL7FqiGquh29ZNqGTr9HdgVD9KRsXORbMmhSdYt/p
	h5yQktjLbQqBn/bNpuVSqfN2g8siNI/V5x9A4BHp37GVETSIELtEWRU2WQ275PduvjpPTLjsfQx
	Vrq/V56uxCZHyF4PwZBB+GYGCClL7pThlS7XvuQFOL08nC1LqyfpH22gCJ1IW6fpmJneaWrcsxf
	EkAzPvgejGEnffzdSVi30ekDLh1OoUUUiAI4UfCV1ag78XL1HVbKu6hPso3hPwhSxgnE2QeDPFm
	1/g6NBoiYzGOz4dFkaePLfXkKa/7jcC+z805lRbU4ndF1Qbf4wYhUsZNwiLqsVBJpeVdgi4d+RK
	morVlcYwO3MiqlYmiQAGeMqCFZ5O9R8tJmY9bYs0MxbqlrUjaohX/KlKMYfiZXJv/GrZ+lsr+vq
	e7Mll76wQ4nynQAbOwdFVTo3fWC8jGUQ2TH+5fyESnYZsbScz9XB8bqPgXx4HqcUHGPddZcAbhc
	Y7MnlMr/2/SFr2uoXDrl/raGtlWDTBbERoznlrJt5rZfhum1/C4AwDquKq3OmDKR07mUD4c4Kky
	JmlZGEq/1WhaY38XtV6utYkTtS4swYoA/WfnvHW6huZuMbOBGHF74ox2X5GPeVFTnV2MoR5TLul
	4NkyMOkeLnUwB7nBgtC4qlQ7/3MPyOAPi2C7pmTi/Ya7vhw8G/nYZRDPHbhgLaKLo/lOMYbnB9y
	l5uJS2kUYabJbuYVAJQIhvbyBHz2GpEa9iMJbQZb2oZA==
X-Received: by 2002:a05:7301:6185:10b0:389:9cff:a14 with SMTP id 5a478bee46e88-3899cff1a82mr470901eec.0.1796573906412;
        Sun, 06 Dec 2026 08:18:26 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207adecsm35902339eec.3.2026.12.06.08.18.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:18:25 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Gwendal Grignou <gwendal@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/3] iio: proximity: sx93xx: reject fractional event values
Date: Sun,  6 Dec 2026 21:47:47 +0530
Message-ID: <20261206161819.300987-1-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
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

sx9310, sx9324 and sx9360 ignore val2 in write_event_val(). All their
event values (threshold, period, hysteresis) are integers and read back
as IIO_VAL_INT, but writes are parsed as IIO_VAL_INT_PLUS_MICRO, so 1.5
is stored as 1 and -0.999999 is accepted as 0. Each patch returns
-ERANGE for a non-zero val2, once at the top of the callback, so it
covers every event value and not only the hysteresis.

This is the follow-up Jonathan suggested on v3 of the gain/threshold
series:
https://lore.kernel.org/all/20261128115534.558478-1-kapoorarnav43@gmail.com/

Changes in v2:
- Return -ERANGE instead of -EINVAL, and test val2 != 0 (Andy)
- Rebase on the current iio testing branch
- Link to v1: https://lore.kernel.org/all/20261204163201.924347-1-kapoorarnav43@gmail.com/

Compile-tested only (W=1 for every patch, checkpatch --strict clean); I
don't have SX93xx hardware.

Arnav Kapoor (3):
  iio: proximity: sx9310: reject fractional event values
  iio: proximity: sx9324: reject fractional event values
  iio: proximity: sx9360: reject fractional event values

 drivers/iio/proximity/sx9310.c | 4 ++++
 drivers/iio/proximity/sx9324.c | 4 ++++
 drivers/iio/proximity/sx9360.c | 4 ++++
 3 files changed, 12 insertions(+)


base-commit: 27bae9cc834c13108eb5f362da8f3fa5904a4955
-- 
2.53.0

