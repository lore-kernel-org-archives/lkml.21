Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683212;
	b=DjaEqQFml4GWwstL4ZmpxGHuQClSIhYIUMt2CY/YBUVlV9rfUrchQeMTfr1shGfP+Dg9
	 zha+SPtWgbsA7QxvNYlCgfEl/J1vijiQxeGwWe6GlO7g9ODeZAKj8E97Fy4uvE9vKAtGg
	 Dyzse0ArbGKszxSifBqKmWWZHa6YuTW1SPbj0gPCxUedok3tppnNyFZSSUXBOwQlC48B7
	 Lx3ZGqCbd7F28O3RBWFHOz86/gw8CZNSclyrbla0gqBj7ZntEf8Au7ZEhRT7sJ1pAMZsl
	 UTk5Rw7sumlyOCE1eaXR+BnT3WgqPb7aIFNBP4SYhevXnt1mOJCX3JlbLQ70eqkLQvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+1QbYs4kXJvMe94CJ7fFzNZb7rECWVNzD8oIWbLR8b0=;
	b=RT5+SqX6JvWxiEG6GfMylgjXAsul5hbAoFL+blchOqJWjRlyFHeL8IRzfGJF2oeHgxEu
	 r0Uq6SN/3tsgnzpxBISDDaNxpp0QFq35Yief7gQNqmgaKs9oHPnVsZrlV3XFX9hJBIvsr
	 FQRYbfk6lkiPjmCg63jlUhDYi/6zUAvtu4o98ND8bInPU5sDyEeIHgFx4yZ+SV8Wzw0fw
	 vECx8V4daQL6QMgnp36WWEuJKDFV/ikXrUN1HajClEVPMBbSDLaFTzgqCKzhNNW0hkA2A
	 9VRMgi2O5kFtcvwTipi81sXMdb0XuJ61LT2sGy4V50X972aFIkV2p6vXaCF18WhzjlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qrBtfD/S";
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3AFC606A698
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 02:13:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3AFC606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qrBtfD/S
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-95157d59e0cso828270585a.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:13:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798683210; x=1799288010; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+1QbYs4kXJvMe94CJ7fFzNZb7rECWVNzD8oIWbLR8b0=;
        b=qrBtfD/SPCLUB+ipsLdgV2YvU2mjAVjbHRu3Wp4MpK4dsbk27DBNCYIqYp7Zzl/0Zq
         b+KxMjBtJJxppn+uzVDnWZpIn48813te0DD8Qrhuumk4gnRwMr8C79IOqKA8LHo2j3Ai
         f7WuDECkJI94SAKT0pAvShN1EXYDutyZB8h5DPRZaxZq4BjRrBwXHWnFeqzbAcgLXjoe
         2GoW+9QU8ueanpYa1apIRxN5oPy1JermsP1vpbMX3Y5upZ1aHuc9s+myAGzg8wHzKuhF
         QsKR+CKztfvsqqmibXcP5h+ueSoosEFOFR6nAK2iu6wCX7JIDzfe3/vwtT8dxo4X3iIp
         dzxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798683210; x=1799288010;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+1QbYs4kXJvMe94CJ7fFzNZb7rECWVNzD8oIWbLR8b0=;
        b=KF48rcWb7gKUNQf76OiWXDeb+sWA5g8lcWmzPRoTIVPAcpNRV2C0+X6EnfveV/vZ3D
         203+dRjLC4CkhgC6jJ67Qm5OVQFDlJpLtSip/Gf4elbGQGs/9gOiZUGfd7Zt2Jj7LA3l
         HHxRGVCJtXSQnYwF0XrZ4HF3Un7n/PSlzwK13+YfMsHGJvO6qPHJdn4tKxkFkbI7bLAI
         LA6pbb+JE+RsfKXxDyZcBdDDqQqcxkNf+CaaoMCHAgvYn+MRfy9iJCUeq+bFkuU5QlWn
         N9EQK9bChWTvSGN5tntpEABlKl+4mwKTR/LZ/+QrSfiOTvCFHhym2ZNSv5TT4+Fi/cK6
         O6og==
X-Forwarded-Encrypted: i=1; AL+hErHj85jmEkf1TXTark95qejbmIlE7BYnBXFXB7y8lt8/QxlVdQvuopeL0xnwbnRNOXupyjmEv5FlSeYJvBo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEp4jyrpun4dOq8KNbCTvkPW9DNhHMhvipmmQqhM2C3Zd5pwZPK
	llH/nxjUQKajzU5X+JmCAt6CHfbU9KDbHaCNrWJPZDuUVkge1bpWW0Nx
X-Gm-Gg: AZFdTZdbRs0PkjDh8uLb3kPPOmZkL28hbqlKVcPfrIubSNkQeE4yy958tUjHciAR9Ew
	kEgA31t+fyTGSyLvGi+FwlVWwQstmK6pyOHEP3h2ZWntQODa4rImxMj6WrkQV7SxaU6eHRzRKBv
	eeeH/pRNirMZ8ZElpdOl8lVL6v2c/O9mCnBHD5o4ahYAdA5FLytGXHkE7U6kJZcVZbdqEkhoFtA
	xEMtVrYxi3agw1Bxc7pB9o3E6MvAnX47AgWmu9IAVotMUo+xD4MtSugWQ9QWJ6W7HpKzJLL/D/e
	YiUM0CYDHsqK+5ZRoe9W4fKUNe9vo18jaJpkwV2rH3Jh3VOg3c1A5Vlj+9RfN1ae/gLTVq/ogr0
	sR1oSKm+eQpr5+pSElCJXbmbnLZaQq2GOK4wnfmIIDscRLgHuyxKXf1rUfAMHLMUfPag4482p0L
	s6eOONCgIljnEtX+HybdXgtfg0kBodfwRp2hJTq8zl+rwzb2hNpIsUTUPNF981hgiw5lsyRD6+Y
	L8dkc/fIVPqWgkZRPaO85RDWg6qu6z7peTHFc8AQ+UzL/NyLC5vwgaQVOvsiKgK0SVFThi7nA6p
	x0+P0MyfKP9pTRPYylRP/B9la5FSeUOBz1yocPl8Tw8GE97ixJQswqUxYQYyx8xCyzv3dw8njsT
	Mt3O8psDtgOcVoAm6cT/z+TY7WcL4SbAaUG9RK1UdgH8xtpVDJVEQA7Nb6yfBWZU+6A6ZsXq8Yh
	Y9cYugwQ==
X-Received: by 2002:a05:620a:1a23:b0:952:3d23:56dc with SMTP id af79cd13be357-9562b268fcemr5074279485a.14.1798683209685;
        Wed, 30 Dec 2026 18:13:29 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df42b27csm2681632085a.20.2026.12.30.18.13.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 18:13:29 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: sboyd@kernel.org,
	abelvesa@kernel.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	luka.gejak@linux.dev,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH 0/3] spmi: Add a GPIO bus controller
Date: Wed, 30 Dec 2026 21:13:22 -0500
Message-ID: <20261231021325.365078-1-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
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

This series adds an SPMI controller that drives its two lines through
GPIOs. The Google Pixel 8 and Pixel 9 use such a bus for the clock
buffer of the cellular modem, and the power sequencing driver of the
modem will use it.

Testing: Pixel 8 and Pixel 9 Pro XL, with the clock buffer of the modem.

Trijal Saha (3):
  dt-bindings: spmi: Describe an SPMI bus on GPIOs
  spmi: Add a GPIO bus controller
  MAINTAINERS: Add an entry for the SPMI GPIO bus driver

 .../devicetree/bindings/spmi/spmi-gpio.yaml   |  76 ++++
 MAINTAINERS                                   |   8 +
 drivers/spmi/Kconfig                          |  16 +
 drivers/spmi/Makefile                         |   1 +
 drivers/spmi/spmi-gpio.c                      | 368 ++++++++++++++++++
 5 files changed, 469 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/spmi/spmi-gpio.yaml
 create mode 100644 drivers/spmi/spmi-gpio.c


base-commit: 82b2a2eebcde98efd5791b269cb9b037b57da4f9
-- 
2.98.0

