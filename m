Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790090;
	b=0AfGrZmDaf5hz+Jdob5NSaIvheboH2WW+c6DHC2/UkoLCtE47mXqEFvOwBaJ7/BGUKCu
	 ONI0W/6Cg2p2d3x0GFB6Jd0JhlQJoiTUxTdPzm7Kk7EO2hLyhK5P60IMiBPFH6pC/rXdx
	 p+OEsHgAUzlX6NUJOZ6K3WBY4ISUMXeW3hyxsylqF1x87rQhlp/t+/3fTG9pGGyGy8I2E
	 Hahr4hVrrfU/i2+RbexCoMXvNlxkNbaa4DiiDKkGhoHVk5uMjBQoaFJP5+v527xDAFqMX
	 HZCyb4t7sCU41TILRbWqSD8t8EuggEwLQxlh6StecTii0quLswGdAUp2OYekqlymgqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790090;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WXe2nm2mv+R8mOoootUmjdfkPCwabHQaulYQa8S5jwI=;
	b=TrfhulzC9ZEbgIdpoFEaKQLEdxzryooE0EBuOpO7NT0UUp0X/QPgipfTGajs0CiPbdDy
	 I4Lp1mzAYDhjDI24zshNqfWHQ2fdblk2Gbm8uf9Tcd5moxCU5viYKEkjXLQe2OdcrW1dE
	 lj41gKEHMxs6yJMQUsodfPmBK/gLywMQtrzSweQOgrJY24E2qMFsW9BAlW3lU847Ci/Hf
	 u7p/vWsWkB6cEYoZOX8Pmf+ShyrLC1B3eRUl/8WeaHdEgUwdPhn/BWs/12MwRnvVOFaak
	 kqlVtYPexiSwh5XLUe5/kovGg7f5ek0zIeH/r/mlnf4C5FxkzsUue5VFrfUE14/ZioA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O+aKVVbp;
	arc=none smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62BC6606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 07:54:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62BC6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O+aKVVbp
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c5aefeaf05so7023341e87.3
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 23:54:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790089; x=1799394889; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WXe2nm2mv+R8mOoootUmjdfkPCwabHQaulYQa8S5jwI=;
        b=O+aKVVbpFhS0cOZ/at+/uLBcIPuU7pW7C4/hYU57PIXtYy88WGrd1uFU8aLbDyKZVx
         +Wd+9ljGykYG9yEY+xxIVE0Ab3mJbSEvF5kqsHNnyMUj++dBRCPjK4VIg5IbwNSUs1r2
         zN3hhMqCQpwa5WNM1F2dDzCdqHFcdO9b0rsCuBUwEgv2g8EW+zUUECRM7o1K+1b0ZHMy
         /b3Ue/YemkWPG4wV6KNIxxHD1WhaDWhaE+YsPjgOjHIBe6KEXkSo59yGwDvL0H7YCgOJ
         3/tmCrWvEcynG74pudBd0C8knFqvl9G9TaSNjAtw+3A1K+vimv//r1mfCTKGHKropjP0
         6vnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790089; x=1799394889;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WXe2nm2mv+R8mOoootUmjdfkPCwabHQaulYQa8S5jwI=;
        b=KKSXFM8XKPkdw9kdj35/8n0/uykiTA7Oijrwhl9NfhFP88AfyAD8qZDvFhYdpKujoP
         s49WP6K96nweJ7T+DDL9OTAst8jFZappd2bkrKWLw1D4lijNAES7MwFQp8VbVUADEJJP
         hlWmz1hP08wigAP85bUxxmtTZR38VsUkDB+i5pxyhMMRe2L3hpn/ssP+W23vqYy2n6CF
         QJudqhuTgATNKq2Ti++LeTPtaY4ht3CFiuIoP0oJJdSl32y/IIdvPtq7GNMvQmhd861T
         +HkaDnOljLCR1sCHzBCh8lV8xGBM1+Y/7uXqlsAoFfL29QNS2prvlwBfXU/2XIGJtbIb
         espw==
X-Forwarded-Encrypted: i=1; AL+hErGkPtDSnLTJ7wy9vNn9VN/sOQrGi/PRpXJBrsSj7pO8fgf0XxU7hyvmsXoU8t270nM/taNpwWscyuVA4A4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAWQkNDNkILiltDBXXrAaN5zAKZ87IPujC/o2k4XYVcCoHnTDr
	8ub4uKAc4iyFXohC0pUNkJ6LRbgrVm0QE3x/aH/1VHqnnNaNPsQIOqYTwpAKYCppQ17ISw==
X-Gm-Gg: AZFdTZeqdQPGFQ3j0ceudjiMsYLQfVGYsZ6iXpnx36SmNuTIYYCA9KCFMHIbO/4Y1tE
	1dxNVGvFWe0VTPJxXBBPnCoT5/MzNcgfhMciBtEIGl3hLBPvvxwhdm75wZpHvBA/4vXjyaOm0x2
	5VheoZtA0kwWvCRccVR0olniYZ2BFkDhPdS/NiJOgFhveM9MnRQ/KSp5dIAUNiDxhrsqfG9cB9c
	NX5Wg7YDh6Zy22ZgWgLRU+lc9gyLnzUv10Z6P3O3fxp93oIEvyTtjruYtdlnm20O+LY/p6d/j52
	3teAE9RMtRKeFIKBIJ3fZ0F0Fn61Kffevtv1RYOlBLkpAu01Ywn1OegTHFHm5/tYOHEz4mvP7Zq
	ZsgwVnZwkZk3A86Zca+cPZu+BnwEqvNZn9VbpGdit0GE4h/Lw6kZdmUC6REoQ4/9SpiQ0V+NMIX
	wmbC9t6xvQ0aEHwI2Yg9d9fBIccVMksSenfZ68iaHxFCcSg6KBbUMRvo/bxsTcgtATSvLFRLsRS
	xJ+3lctaxpWw6C7STeDmX9qZNwGbnjmmd+SGgBu3onkeVBkfHkeyZi+kmCop4m5RmO1xEikdrW9
	hg4N2WRq87T0fXudl9CbarSk4H6sUdgm9NNlAHeLJmc0ftmzKzzM
X-Received: by 2002:a05:6512:a352:b0:5c5:dc1c:d4a6 with SMTP id 2adb3069b0e04-5c5dc1cd71fmr2969826e87.11.1798790088481;
        Thu, 31 Dec 2026 23:54:48 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.54.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:54:48 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] regulator: report mode read errors from two PMIC drivers
Date: Fri,  1 Jan 2027 11:45:53 +0400
Message-Id: <20270101074555.88-1-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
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

CPCAP and Hi6421v600 get_mode() can use an uninitialized value after a
failed register read. Both patches return REGULATOR_MODE_INVALID instead.
Hi6421v600 also skips the read for LDOs without an ECO mode bit.

The affected PMICs are enabled on in-tree boards.
AI helped review and draft the changes. QEMU injected read errors; no
PMIC was tested.
---
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7

