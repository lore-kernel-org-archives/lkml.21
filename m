Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895278;
	b=jWxwi4ljeQfRGbsJzprsl3J5jkLve14/B8flqi826/08fx9leqgU6FkQWM9wOh9Yd46D
	 51R6zYg4/if9bVFN0NzyrG5o/l+gWU0nJHk2cV5ClJaxKzpB3MGpj5+C2FrXOdRXDJ0tI
	 ZABzCKaSB+SZwngVPfFy7e4H/ciT5ZaDmdeWHmoKsRWkC4YZm+Yzd77bjjK213wNWP7W8
	 63HJCQC26+HeV9+wpS8rTuhui4uVR/xeuY79QqgiH/GPgWRb0iib3b695y/zA3AtPL5/I
	 VHcKpMVfNaBW15HLLHGICScsu/Wmxk5LaIOjglELy3sc72wBmgBXlv6FyRnhldhDRVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=25DqYxSoZCJk3k26cr452smPNhYNEGU0nvL/fTKi6Lw=;
	b=cotgLJHOKdgis+lYs/O7OQfkdLWepP19G+TnBVegU2om+mLGCRbA6pkuYYwbq9o76wQm
	 jiiaiS/q4IbEqkaxEeg5nLvYHLR9Wz7QEMYW0J3t6fxagsZr08KMZWeDetJyXGkLBu9Em
	 AC4klkKK6EimLRKKqozheRazFUdxAXPlapCzl8jI1TE3Ynwv0zHDHccSVCaZcpTUu3DZk
	 hEGKbQvUDXBBL/+9x8wjltO4pLG34Vn5pnoQW7YiwpSVcyKuAv3SIYcdqRDZOLWJxWTO3
	 knr/piAbXF8fst2/wVpElSLV3bYnlmzFpl4/9SR6Ko8tJpWR2yNLIByCWJ9ItKt4Fgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tle.id.au;
	spf=none smtp.mailfrom=tle.id.au;
	dkim=pass header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=OcY0Pb6u;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DAB3606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 23:21:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DAB3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tle.id.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=OcY0Pb6u
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f596345d15so1467205ad.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:21:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1797895277; x=1798500077; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=25DqYxSoZCJk3k26cr452smPNhYNEGU0nvL/fTKi6Lw=;
        b=OcY0Pb6ucc2YRYcgLhUj/DcVnI5bAayAHrM3QkgHjEozxrwcjOM2GqjAbeHt+Ilpq3
         u5jKOug+U7oLv6ChxZepLP6eG1Cfc+4OrcjS69H31ycUad56aZ1l2x/A7SLeuO+ng9ec
         9rhko3+2uo+nDo4h3hYzSfZ6D2p5Iri6zzt0MkS48TPyaOAyHkPd/pNmFcy/8wyVhKBl
         BClvDTdThI+6oFCP4/y9J6CuHg5H3wFvWLvUHqFUZiRIBHXLhe/7MyQIi966umSwao8V
         07oEz41kQCn/Kb2Zi3FUhVlMF973R/6ILWwBg5nFcwwTQ4bztQRiEbI5TjZW+j3r8cA3
         rJRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797895277; x=1798500077;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=25DqYxSoZCJk3k26cr452smPNhYNEGU0nvL/fTKi6Lw=;
        b=JG17Ajx2evXUPLr6LtZYXrZM++EzlmA3BzI47HIKp6PhnOir1EEYfRZG+iouDmPgSY
         puNqhF3hnCzJke9UL0biJzSZrbQ5jmbVr0LJg9xrZ1i7uabHPlfBRkC5w7I0Qwwo1z+V
         h+5/Is6RayucZraKI+FM1yoUFo3KobSPOvoInl4putdcyGBbu2Ay8NQcDf+rBeBgPLUx
         7W4ThatwQH9EtCn7RPu05sDFXMZAxANDSy2c3G3fkz8HWTHjR05i+b8tjJ1z72gpAeZE
         RLNzyxs8HP8GaU0/sjtsy+lsSfVZ/NDVZLFLYi0E3JOfKBmdH5wU59HUUS2plUz8JMBl
         mT9g==
X-Forwarded-Encrypted: i=1; AL+hErFX7iJfbTzffYTwkkAxAFMZ81ZO+PMQDQa5bTFkOIW+e8AdgprUENTP4JI+rm7ynF7rURVjw0aogvK3+eE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrJA5XTbCHKq6OSoZFugc+Zrfn4JGQayxEaSBppDbctZhcOG6n
	RLZIEoxdRU3yEIjckWL2JGo4xvxc2ysoagZzf1D4F0EwiHtLEzqd4rjUPMo+aEvr2Sw=
X-Gm-Gg: AZFdTZc/DofVN+0N/uEFNmJNzbRIAaoF/UrK7exSM2IEro1ra9qL99caOZJuRMZZhHN
	51+VRxVnXw/KBLJh125jwXonFVyIvYGyKu4zXG3TRHTi6wTiKDJRnRVGJKVzkk4Eq1gneA2OvMM
	XAHNLkW9u3UoCmBHPReDIKMsB2eYH/QNyZTeOnF/CEvYHaVDGuOKSZdNNkB06OtVmfW3g4b+rYu
	vLkTByL2CsmtE4iItuD33spTeiM5tsKdmoHIem18yKAty0QdTZ64Fr8Dw11h7FNIxjf1UdtmLuf
	kQeZKJaRgkiEeEpvvAnU2JaqVun0SX21cNDGoVE30zP2ISyb75GlQqG1DxHW1elSfpan2z7aum8
	MhJ/EsG6to76lW7pQ9R8JTO/zeggAt6XA7hKElYPANY1Mp5g1Zj2CPSs9LAM7ETmenAcGOPzNZY
	pvJcHwKsns3n1nk/Fi+cVRTbbPrXk6DcqZa5wwAx9YijpA1gs2CdLyu3HGf2eyz7WW6V951nagM
	fjya0iQRtDa0lGk6S0pE+wUU5S23DZrzAXvTQ5GAjnU7pnKBjg3unZfgxbgKMG1q1nsVxDzY/WL
	FcaX3l0gCmwVxu0t5mAnwHFrbBO2Eaa04WUAEJ25xexA6nKiOHzFpuHBWOxb2GcpHgI9e7uEU2U
	YEOHQ3TczntBIdxuJWuI46dIoz+L9ZFrkC8llpG4+XhnNXp9IxuWSzUKFnOAjCY1GjRqW5ETvof
	1uwuyyl7Bkm5FxvcI=
X-Received: by 2002:a17:902:ce01:b0:2f7:6094:2dba with SMTP id d9443c01a7336-2f772373407mr907345ad.57.1797895277223;
        Mon, 21 Dec 2026 15:21:17 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-e096-8d40-4dd5-751d.sta.dodo.net.au. [2403:4800:34cf:9200:e096:8d40:4dd5:751d])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ff7f6sm54448395ad.32.2026.12.21.15.21.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 15:21:16 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>
Cc: linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Segher Boessenkool <segher@kernel.crashing.org>,
	Julian Vetter <julian@outer-limits.org>,
	Madalin Bucur <madalin.bucur@nxp.com>,
	Sean Anderson <sean.anderson@linux.dev>,
	Andrew Donnellan <andrew+kernel@donnellan.id.au>,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: [PATCH 0/2] powerpc/io: Speed up the I/O block operations
Date: Tue, 22 Dec 2026 10:21:03 +1100
Message-ID: <20261221232105.3275-1-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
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

_memcpy_fromio() reads the device four bytes at a time and executes an
eieio after every read. On a POWER9 with a Radeon RX 6600 that makes one
memcpy_fromio() of 32 MiB, which amdgpu does while probing the card,
take 12 seconds of the boot. The same copy takes 58 seconds once the
desktop is running.

Patch 1 makes the three block operations use machine word accesses.
This alone halves the time during probe (12.22 s -> 6.11 s).

Patch 2 removes the eieio after each read in _memcpy_fromio(). It makes
no difference during probe, but once the system is up it takes the copy
from 58 s to 10 s on its own, and to 5 s together with patch 1. I have
not found out why the barrier is so much more expensive at that point;
the numbers and what I ruled out are in the commit message.

Removing the eieio was proposed by Julian Vetter last year [1] and not
merged; the discussion asked what the benefit is. The patches are
independent, so patch 1 can be taken alone if patch 2 is still not
wanted. _insb() and friends are not touched.

With patch 1, callers that use these functions on registers get 8-byte
accesses on 64-bit: fsl_lbc, fman and the ocxl global MMIO sysfs file.
I have no hardware to test those, hence the Cc.

Tested on a Raptor Blackbird (POWER9, PowerNV, little endian) only.

[1] https://lore.kernel.org/linuxppc-dev/20250128135711.1625747-1-julian@outer-limits.org/

Trung Lê (2):
  powerpc/io: Use machine word accesses in the I/O block operations
  powerpc/io: Do not order every read in _memcpy_fromio()

 arch/powerpc/kernel/io.c | 53 +++++++++++++++++++++++-----------------
 1 file changed, 30 insertions(+), 23 deletions(-)

-- 
2.56.1

