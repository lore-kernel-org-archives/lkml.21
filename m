Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747572;
	b=wTpEUXUbRjtW90v//ZephM4fnACXR6WFFKIt/8ON+HJUo5JrozlO6OZos4yL6T60vrlN
	 P7cWgUx+8I1VYNB5+Hf9E0zn5VD3COlPSJA2gKAta/j7WFLbLxMxkv3jQoRl5C3B1rHkW
	 wymI+H25FXTEZOp+uCoR4x2wo2MD/h4Du4qh8fkk373ceLohAJyazHL+b+LTXJHI4Yq9s
	 bRn3JG96JXciWyc6qw3I9XKiebU0z4fozXUtRAwb3RphOqb52Z1DDvsWdapU9JdpZqNkA
	 JHw9Huoy2ffsnhTLqW6Kvop2shcoAbtqAy1Tp71CvGEpRxz3Lfbp2v8EIfoTu5xAADw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747572;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fGHz6ZyjnGcX7P2EWqBsFJ1OvHyN1OWferU0J218iTA=;
	b=xquAMiurgbfuGGHc3SQcts+IVopVt5rjekdtsPH+YcmATnxhkCX+iQfQK+KJmAQGNcf2
	 AM4lmt8L1FoY8VRS8bifquZNrGRlm++Q16PBQGRX5Xg7HSaFAKg/OoXT04p4S7D4xWTo4
	 Y8S5BEbOaQCxsAQ8jS1WQ8lNXhjhEB1VbgoEHrT5l9ZIjETuLM5rrrK187iEouP2GH/DH
	 ldss/8mz44lHfl3pimfeWit/Sg5dJl+9vKA7Wx+yb9mXaFtiD0kHAJjDqZLD6O8mrkiUK
	 +A7NZkMMwl5erqXpO//dLuG8TrmjLl3u3pzSD9ggCt+nwrEEIyE5lomQGUtPFjVSnJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z8CKYTAa;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50206606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:32:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50206606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z8CKYTAa
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so12118a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:32:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747571; x=1797352371; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fGHz6ZyjnGcX7P2EWqBsFJ1OvHyN1OWferU0J218iTA=;
        b=z8CKYTAaxBGF4ro1Wb5eRT9D6RAW7DYZWrNBaLFkTfhs1JHzKyYkpveMVSPREg3zUl
         NqfG/OBt9PH4HxVROF8lZXzIocB/oUDzQErfSpg4jRj8ylQQgai2cu199+53xcw6uxLz
         rvUdgLOdc//3zYiRI/uiBUbiwkGAFB3oMxQ3ruQsYJxkgzldYKX9VMfOzmbUPZwwMXc/
         73bfcscMMRnbV5L+bxAHj4YJMDA4wMhg/r1+4XXMYN81hs62f0lozqVN+u4bgmrpPrEh
         vmzoZ7FyjGRv2TlyIYXZmuV0zFp30Fl3J/2dFxGtDydf/51DjCymqWo4YENmMQPNmyjZ
         jP1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747571; x=1797352371;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fGHz6ZyjnGcX7P2EWqBsFJ1OvHyN1OWferU0J218iTA=;
        b=YmAQVLXWX9Gr0mr6QvHlSTbdFLi1WL7th2DvplJGaagDFxXDbA8gES4ob4Kw0cfM9i
         0xYXstKrr8O3vSrATVLsFhi5RGnBEiDTSkkYjOZew26efcQeCy4274f4kCRcPU9s9K9q
         DvmBXYj0s1uwn+b+dOqy5y6waf49pkI0ET5OPFHq6oriM/vY3pfXrgTw7FYYTtd3cbsV
         NEwq1aRzzTItOdKTqdutzdN1Jvjq5ypsG4QabiGOwVetS00dJrll1wjntE41Q4/ghK5i
         DiqsUyve/6rL6k5vKTU27zdtt7P6RQkoyzIzoxUsSJJGL6GNInvhHqyW7p7cKmshrUge
         xs1w==
X-Forwarded-Encrypted: i=1; AL+hErFg/rje0x6z3DhG4rC56wWOht/SZZ71wxOYyGhQ0dctc2n+twfA0FWgEAOJYgqoJCMefRNu2RwnOblQcY0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkYEu+RgWCt2yakpvlT9D7fig1Nn5L65tsf7w/8Brv1DJeLhyW
	H/YEhuMBMR9hg+E8ykqEfLy9Kd8xZ5qqxb6bE+xOS9ZB7s3Yfwp25Pbp
X-Gm-Gg: AZFdTZfVGf3Q8NgHbJOBqaFCOCutJraoy/R/Edgj1IPXVTFe1SgIMssiM4eXWdGESxX
	7ftmaUwFi3lulxpnliCez7JbgMCfXdpbQoeiDf1rQC6MN1BxBDyAHSDX1tC3kp6HvcOppQDqudy
	/u5eQEuCwGQgmez/XyH8ZLtU1von9VfjlyECs9xrEd3qDcCfOhnC6HR/rm76OuteHTaYfOzoxEs
	b827ZpWCLJmlIxmp+8fxqpDruLKt/UNd57Ue4Ie/qFyQzQ766sVK23wCpXYAr67d6OjO6pY9o/9
	pGbNojBk8NQF7yxHVO6hPHPGSvYtGMW25yiJOPNU00EpJ7355plAKaagzbWyPllHc/SMzx3mFzW
	kumx/qAXoD8AC4fjy/X+bX56urnGm52LmcG6Bmrr9aeovd3znba8sqRhNqly9DYsIp1CFB6Y2Ah
	J3DfoG30Fg1sUVcVneImG69XuXsvotQGsODJbrDxyh8LE7nU5kW7ymxCXxyHE1sOwb9QzHUvotP
	Jn3bid72pc1FT+vRrlst1JPuy9rPzubvun7Pru9hPJaFYBiqTki+lofbRLWxZjbQcJ1Vslmtpj2
	Dn0XvUuV9Et7f+MWgvVsmYcNzUwWLTJ4XdHHci3ihfjbw3dCqe4XW2QFmIoJ8yyn8vz6e/I=
X-Received: by 2002:a17:90b:3d8e:b0:3b4:127a:2bc2 with SMTP id 98e67ed59e1d1-3b86f3cccb6mr72246a91.14.1796747571349;
        Tue, 08 Dec 2026 08:32:51 -0800 (PST)
Received: from G7XWH7K1F3.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f7e1ea3sm2036779a91.3.2026.12.08.08.32.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 08:32:51 -0800 (PST)
From: Zhao Li <enderaoelyther@gmail.com>
To: Russell King <linux@armlinux.org.uk>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v2 0/2] net: sfp: fix work and hwmon teardown
Date: Wed,  9 Dec 2026 00:32:27 +0800
Message-ID: <20261208163229.47942-1-enderaoelyther@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Stop SFP work before releasing GPIOs on unbind or returning from
shutdown. On probe failure, stop the work and unregister hwmon before
freeing struct sfp.

Tested in QEMU on net and net-next. The mock SFP had no GPIOs, so
the unbind ordering was checked by inspection.

---
v2:
  - retarget to net-next, drop the Fixes: and Cc: stable tags (Andrew Lunn)
  - describe the trigger conditions and the test hooks
v1: https://lore.kernel.org/netdev/20261208040011.12500-1-enderaoelyther@gmail.com/

Zhao Li (2):
  net: sfp: disable state-machine work before releasing GPIOs
  net: sfp: remove hwmon device during SFP teardown

 drivers/net/phy/sfp.c | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)


base-commit: 32f501970f1d0449b2f30e037de77afc8adc0689
-- 
2.56.1

