Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796524245;
	b=YLPE16pXzWkGchcdpZQGWZ4aYtg2oaE1maPtpQbb+NH0lIpqthK9Z20O6lLT1wEYsALT
	 fOY+AxKmmvYxWZWig05bdQIfBDE7b8NfJGIn73iwf1WOgHMEJFUEImU+A4s0WqgHreBIf
	 YDNtAKV5x7rcjx6IZ9A2qlbfwLSQvhNnH7UdqCykddUp/AdlKAaQ8+zablKEbm4E8Xpy5
	 E3ydcgwmA2QK8t/nKFOzNne7LRjaVvLufpM0vbsK8XM94H3KwLKKKIARdIgad1i7BJy+N
	 OKM9+4d1HBtBNISoAcpX8ZAeysJr9kXxONfuZbVA9Rn4tq0I/5XcpT/Ttkq9IHVswbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796524245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iEKpVFQI2JNDFllkulPA8da6eQo09jJz+7OOu9tcXVE=;
	b=lP7W1n8IGIfUpin0mRTOmvUlS37EawrJJb3Xt5wA+4gM76fwdiAyPHmxpFy/YBnoW3qy
	 3YLFxp5ZvqnwZpEHODodiozbtb0Cny405tXJLSAUU0UMBAzRIoqmD2aLY7Chyv+HuY7Cs
	 ubtGnvu9/mDSV95C5puGfm49g6IdgOBUduGvrQsWzDPpdVEaF83zavnvtAEeuHC2R5NFN
	 6YoFjtW2LE6bJMEj8bKRnYP/+9YVi/j385rzNGaD3KX35S2cwjezkrtgENfEWsNa4B6Az
	 C3yGWMlC1hXKvo22hk6tpk8TiHSQldgHM3v21U6wXZEW41RFCQaNueR3gbIQF99hYGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m13xSjNQ;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 996DD606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 02:30:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 996DD606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m13xSjNQ
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8a07078200fso1193044b3a.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 18:30:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796524245; x=1797129045; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iEKpVFQI2JNDFllkulPA8da6eQo09jJz+7OOu9tcXVE=;
        b=m13xSjNQ1oYkpKtLFDowRtZGeDIoIAYttCxe1EzjMNaZFhWtkQdOyZcrAR88C8418q
         SgjEAzAZVwegfZW5q8jZrlJpCBTqiqPpo3ZU9U6JXlFlVHz7HrWpw+O0nd8rikkBF+HR
         JlqQRhesREJ7KxPtyH6Ivkp2hv3BxaH7k33jNIGLIc3wnO1+VWClRiLMq9PcAr+FiOu1
         sxv8A3hJhRFm32bdtWn/zq3PJkrLRmniIueYB+zjI9hS7SZdZSyS6BDxnoPYgXUpzEKD
         3VRbzsqkTK1ICbKTjJKZzRk+zSpQKKKhisx1Y6GynSjae9k9kwSRHzhcqvXfwXhDCC4V
         9pQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796524245; x=1797129045;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iEKpVFQI2JNDFllkulPA8da6eQo09jJz+7OOu9tcXVE=;
        b=rAuT5hYOHsKR4BZlSmJnkiDhEKUTuPd4XVyyqvZhTMFUOhoDZQmPPVo/8wrbt7o7VC
         /HMgPKPPC92gLlIQwkfg8Lb6VS/8zyLNygMD6dwnhhjHuxqzeiLdpP12HLEL1sXbtwWW
         vytA2pMCKEBCgoxSr+xS3axRIrWW5f9KbJYaOqmJWx9W+YMV8JO2W4+rgHaKp559X/d4
         qFEoIP22IKhf+1vsdP0CDi6+OlODDpCjpWgYi6pSGvq0P8pI5/e12meuktMXPaVIxTXc
         w/KjlOXrvq9AaxTyH0sXgaytqoENcLyWmfUkQf4n11raOWVc0Ipxl+xwS2bPvSJEhV3l
         bNyA==
X-Forwarded-Encrypted: i=1; AL+hErEca7UKiq3cnqm/6kHGOSRqVvzSNh2dvUFfCk1wQWCVBN+pPgUjAXgAjhd6laOAEr68VXRTSn4Tzq+NX5I=@vger.kernel.org
X-Gm-Message-State: APuU4Z9B3HQFM6xDatWviceJg7PKm3l/Due4gChegRYBudHRsbE19Zxm
	DxBHeCeORjhIU621AgHh8qncfIC/fP4ewg/2OEUZJKUNkuOw6xL+oGm6WSePBFtD
X-Gm-Gg: AZFdTZfI9GdcQYdKg7F5XwXA/wIA78gsELZvwHf+3qkt/UEVHDCaXOUx2hNKZFvsWdI
	iBH53u1VzZnnaqWvIBEBam2DJrMFmbKVVofGZsDk2MGzzRbdllP0okzQFGarKm4OgCppw09/KVX
	Kh3wOGtDeVcPSCnrzrkKHYgbDtsfF0CUrV+wKGSjiJzLLvC7RM+4NGJsQTHP0/Tw3zG8KT0l/XH
	+zgXpwva5hmGbE5+45ZHRs9ZMtNCZrB2/ZyPDsLbwfLjlCVJdWW6mYPknsTnwe2odzZYCq/RYlR
	dLrTp7ixe2NXf1+scMnwqb/SHAf5oyBlSoP/vrTc/8qMIeidttfWyVAGrHck4ZJA+6Gd5cg9MSY
	m4tRg11Xy9FoIJb+jZa5Hk6HL5OEuE+lBPG+mfHTWui6yHqA1DM4/myYMwrf6VTnftFzUqVTWSg
	QQh8GTVYU8jAwhSK5CZC6nOKzQKqF0xKXUwuf728XCsatWRNaYMCOv/qchPGvWpmtm+zwHNCoJG
	du+Qs0NyHf9RXR1B9LFD4RlZBC0SKEhBAd8g1Z8oLOgBSR65Plhy9r/iaxOyzwhsUFNe+GFEJeM
	RVQXjPe8MWeTS4Qh/jqoy+rZMQqJ1rzpL/0Vso1zYpHfxd43iOhmAzCLNXuilleNd/BWVHoq1Hk
	FpivEbKygn4QeZJ7Gx3z6k1M=
X-Received: by 2002:aa7:8892:0:b0:8e0:91dc:994c with SMTP id d2e1a72fcca58-8e091dc9b1fmr1441276b3a.22.1796524244798;
        Sat, 05 Dec 2026 18:30:44 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad4:154b::21f:db])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128c254asm3911247b3a.23.2026.12.05.18.30.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 18:30:43 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Emil Renner Berthing <kernel@esmil.dk>,
	Hal Feng <hal.feng@starfivetech.com>,
	Drew Fustini <drew@beagleboard.org>,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH v3 0/2] pinctrl: starfive: jh7100: validate pins/pinmux groups
Date: Sun,  6 Dec 2026 10:30:33 +0800
Message-ID: <20261206023035.36598-1-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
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

The JH7100 binding documents each pin group as using exactly one of
"pins" or "pinmux". This series encodes that rule in the schema and
keeps a small driver-side validation helper so unvalidated DTs do not get
silently accepted.

OpenAI Codex helped draft this revision, and I reviewed the result.

Tested with:
- scripts/checkpatch.pl --strict --ignore UNKNOWN_COMMIT_ID --git HEAD~2..HEAD
- gmake DT_SCHEMA_FILES=starfive,jh7100-pinctrl.yaml dt_binding_check

Changes in v3:
- Fix the dt-bindings patch Fixes tag to cite the binding commit.

Changes in v2:
- Add schema validation requiring exactly one of "pins" or "pinmux".
- Factor the driver property presence/count checks into a static helper.

Zhiqi Zhang (2):
  dt-bindings: pinctrl: starfive,jh7100: Require pins or pinmux
  pinctrl: starfive: jh7100: Reject malformed pin properties

 .../pinctrl/starfive,jh7100-pinctrl.yaml      |  6 ++
 .../starfive/pinctrl-starfive-jh7100.c        | 61 +++++++++++++------
 2 files changed, 49 insertions(+), 18 deletions(-)

-- 
2.54.0 (Apple Git-157)

