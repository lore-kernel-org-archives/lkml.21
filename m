Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336024;
	b=Zw2MO0C7+29Si2UA0qvexdg9inDEXXhX50mP/y34ypT8XjKwvEaerFu9wp8xcMNBD3oe
	 2seBgN85DJe9zmv10IMeCQp3FOg/C490jV8DIGUkggs5yCAeETJOiHyaX7MZXsUgMfDPR
	 MptCgNQCPrCiuFqqxDxjJaDw5olJhcwTUWLa4aPcuuwZaQFPxELe9DIKKd8W9uwySRS6D
	 UnRWzXbtU3SSNPDHQTQp+JeZcz40T5RRpqZR9jS2JpYqxMV0SWnFSjhWDuTsPTnn3vRaF
	 IaSURvaGr7ZTpHXjdeoFpAvUDkfC2C8adNpv1qnJHXFkUXVuSUkY/0F8+8hHLWeEv0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=X+u87euJWlSCWM04zFig1VN5FJpRiSIprjyXDB2cw6Y=;
	b=Be6KZPqlQybN0m0/eyosEWaZNPRykQM5FHgBwYFoYC9/O3tEawNP3YHCiISIqFeU+PXZ
	 kVIe+DpbNCEdBRfYHF2AwO+Q8w+BnWFVpGhN+QENdcPlP9Va3rvW41Gy3EmLfzihUgpBs
	 PUfQM+sPOHCtuB3RW38YODhm4IZtGlz4bnIsnH/H90gtRZWM9W/m+pE5yKLOfWgozxwnk
	 jHoy0OTb/6nAJos4Rk1T/UDFfXfMvGuLo8K0YBkfiVCAiVc7RmMhxMsFQg+hcoALCqahv
	 Zrv+p5ArKXfDEuGDXMXQWR5jqnu24oPqWWcMep9JNxbv8BN6LhZiRKJD/DaVb7bY0/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=bV3Q5wY2;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A8FF606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:00:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A8FF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=bV3Q5wY2
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso6307975e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:00:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797336022; x=1797940822; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=X+u87euJWlSCWM04zFig1VN5FJpRiSIprjyXDB2cw6Y=;
        b=bV3Q5wY2ocAZtLdsywhtBNC2svfXsHW2K6QEB50+NQrdWVZoLQb6+TTs3c09Wn93af
         +dfBq6tuHyc+xSuLq9MaYHkFsR0af+WGEegXRQAOt5ZgJrB82UjxDcucpgiEa5KG/1fy
         D72cZ6ukWhoQlG1RKQ99bWB/YvWz3YLWlwS7YkiavPgR/9B90w83l7N2U7hl3gNDF8U1
         Ei5Si9ZUjDJAjolkzADaXojna8YOoK0nYNhcC6vZyPRCQMssJnDx8rBVsGgGqZvT0pvF
         /cWBxgoi4wp9NkpT5ebgafsOdcJhWNRu2TkaX8yuJH05m9WQrsJeXFd5cVbNS30CZYlH
         WmmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336022; x=1797940822;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=X+u87euJWlSCWM04zFig1VN5FJpRiSIprjyXDB2cw6Y=;
        b=BwaD9yFI1Q1jdASYp4x+xPF1TMEZLwhSRVz5+MmVE5qMgKMS06ikTMXhQy6mwQnt13
         fW7IznnvY/tWQDjW3DK9Kor1fxfcYUtyR1FTGg8LLJYOy+1BYuEbim6AqHlEpmSMNVKh
         yO1tz2y21Q1j0jF6hiNZ1dwSGbK7pkRLaDgEY/w+OyJDSWVTxMNNpTbbS6k86D0jo9L4
         6uA4S1BVTO4rBFc282vu7sLP7xi2eykD3PuHF1Fo1lM5JxI6FkMp5L1GURxx7+jn1DTi
         vupu8luS2NdkSBPyzvsY8XYc58bj6EwQHXV9Zgirs3hWbUjS9CIGvxNoAjZa57tReR73
         n3Pg==
X-Forwarded-Encrypted: i=1; AL+hErHViPlhCD+pwPrlBLfRQSuxRFGbAuSG38EYL0fV5XQFJXfdgMpe1vh+xstXRApHiCbmYA7ygc0z8/x8gxE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZx9PClw400hsnXh7aiL3kIZyN3fOFERxa95SDoUZqYS8KbDVy
	9b5c9wWseQiEDFDegHur0g0fnyCVcuIzSp4jiu8OUHi13f3pHtu9MA260osJj1/lMXY=
X-Gm-Gg: AZFdTZfrtoAdxRqJNHgg/n42GzdnmS+NUo6/D53G18Oe21upSA0uETMqerF1ORcdWqE
	wylLjBWbiZT2XNLZ5lnKC2LRhOLm30NHZ51tXch3yFg3debX8br2EThJNHWglqeXHWikGhTDfJp
	so+RW1kg34viMOdHFCdMBy0hgVmbNb+Zz7y8xs1qF+OKsIbpJPjwg1LQEtXYp+Fr69RrDm7R/hC
	zfi/zeID4xakIB7OJej3KIL+Of+zlzx7IKCFV/ljGGN3UZUgFsxi7Dl650EQyhnmBASq3xnrMfP
	p+ocejHa9buw0wXxCmrug74lOFQUZfdRqaOeGAO1rtZxeQCSwBjjUb/ISWXMSEh+BaLfuy91RSu
	DK0lNRx+mE6SZwYzqMsrdCjyF25cjKcQmDt7yUfczWds1Qq63wMe9/JlBlQ9sJEijBy9TyX/J+Q
	Dks2gLvLbPNlwjX3pNgFkckYe4JDfgOKVzeAmT0xfiW+kd1FgPYmMWWGy0Onb7VPGRCkqStXqPy
	4oyC7q3ZAmzoRLuP8XnZr3Pfk/TTqFcoPCDKJThK58J7HopX4j2e4/Ue23Uq20mwf2lnkiQ8Js2
	yd1NbryY4qlOq8Up6q7ARuppOhqUYaZoPd4cPxQebA==
X-Received: by 2002:a05:600c:c172:b0:4a3:59c9:a756 with SMTP id 5b1f17b1804b1-4bd8c1cf282mr34537525e9.6.1797336021782;
        Tue, 15 Dec 2026 04:00:21 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcaeaasm41227155e9.10.2026.12.15.04.00.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:00:21 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Subject: [PATCH 0/2] KVM: arm64: nv: Fix a race in stage-2 TLBIs
Date: Tue, 15 Dec 2026 15:00:13 +0300
Message-Id: <20261215-s2-fill-race_send_v2-v1-0-0f8d4bef3e4d@pereq.eu>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22MywrCMBBFf6XM2oFmJIr+ikjJY2JHSpRMLULpv
 5vo1uW5nHtWUC7CCuduhcKLqDxyBbPrIIwu3xglVgbq6WCot6iESaYJiws8KOc4LIQhkjN7Ph2
 TtVCvz8JJ3t/s5fpjffk7h7m1muGdMvrichjb9LfaHNi2D4bSw06kAAAA
X-Change-ID: 20261205-s2-fill-race_send_v2-cd2a13e97f55
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Dan Carpenter <dan@pereq.eu>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0

Pereq found a race in nested virt TLBI.  Fix the race and add a selftest.

Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
Dan Carpenter (2):
      KVM: arm64: nv: Make a shadow stage-2 fault retry after a stage-2 TLBI
      KVM: arm64: selftests: Race a stage-2 TLBI with a shadow stage-2 fault

 arch/arm64/kvm/mmu.c                               |  38 +-
 tools/testing/selftests/kvm/Makefile.kvm           |   1 +
 .../selftests/kvm/arm64/nv_s2_fill_race_test.c     | 567 +++++++++++++++++++++
 3 files changed, 593 insertions(+), 13 deletions(-)
---
base-commit: a9c48428cbd8d96b26f92631d0db6f8519c5fcc5
change-id: 20261205-s2-fill-race_send_v2-cd2a13e97f55

Best regards,
--  
Dan Carpenter <dan@pereq.eu>

