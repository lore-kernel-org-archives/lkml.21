Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461163;
	b=P/Qz+qCmmY4K602sqzezCjmvEkpYBMPuUHhYb1bcRdmDMZYpyXFLw+ujb/c3DE8fEChJ
	 na7X3hkFnfw8/eqRSIwlUMZyS43Bp6LE2amIE0ofdBtXiPl/VIiteA/G+8dzU1togAa2n
	 O233tyavKvXwrMjw9VkWF27BJkcLUW5JXO5QdV+e9xLelc6ZvKJleBxtzawefJGrcwVer
	 Dn0SyU+v+U7BVIsSPZmTOAssIpyZzKjZiX4a61LZ8pt+eKt8sc9dnKUGJhHx559S/HMX2
	 j6BXoaiQhzUrdwh3n2qK8S2QEQFHCWC8cQLrfhzBrnuPUo12LS1ie1PBcnETB+gmoug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461163;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=pv348pw85Lty5Ge63DXvEehduXPs9TKDYZMbzvCJMy0=;
	b=RG4qOmTx8NnAa58y/6lXxO5XNurGOmZNNOjgSTYGJ7NHX4yMHlZ7ym22Bsl3BPCdYzsK
	 X92yLaCeX5MqxcF5khx4lCqPGdGKJDsZH1kX22A9+PwJzHCGKA1qfnsZpYOd8vcB5ARnf
	 J5R2xVfG+ozkLcNWN+WleVeNnFC9WXFinVd0Nybbjl9YhP2pq8fzO1K9hafjYlDal9gwL
	 dW+2nT1FCByYyaocxc+sgGxntXqwKJ35jlHga2sUxVHbWgsxCdXlt6xwD7Y53yFlzDz1e
	 2M7+snzPRk/2CDPkED3mE0BI4eCqcB9Awce5JGuLBa5UopcpTmJ93XkCNDVikk1xKOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=J8aSeHfh;
	arc=none smtp.remote-ip=209.85.210.228
Received: from mail-pf1-f228.google.com (mail-pf1-f228.google.com [209.85.210.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80144606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:46:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80144606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=J8aSeHfh
Received: by mail-pf1-f228.google.com with SMTP id d2e1a72fcca58-8dfd7870927so56225b3a.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:46:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797461163; x=1798065963;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:dkim-signature:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pv348pw85Lty5Ge63DXvEehduXPs9TKDYZMbzvCJMy0=;
        b=kIhsLTAccFpEYa2xKfgm7dQR2++nMWxl8EBp0wHikNuLZ+36vkUXdmxgLfCe6+I/EM
         +fRXfAkUmc9/k6cOy729Hharq84zdSbPeozTD6UhaAleiU1bIAeZU0rYcFultL3nsTE3
         dm7h0utkDjJeSA+SdcRWIO6WH0AE9NWAq3bQqcCEEIb12L4VAidPLhN1B6h2mtUgAy1u
         ZZieC8c6TNtxzv6/7gCBGN2iiC/qHoNLO+JVTg0Ed9EzLmb5leTUVcOza7P6yGYZu3xs
         1N2AVn33eICck4j0T/NGrlX5pkBK2Urs4MLcsG9p4+OOOFQG0KmHascDcw+K7ozoSGd+
         56pQ==
X-Forwarded-Encrypted: i=1; AL+hErEvHOOmOI+SRTZ+6F+GS0RB0zHh3m+RwR5TC/F74Ecavnhrf4UjSgBbZRKIeHsU+svC7nKiYXj3BIzSNVY=@vger.kernel.org
X-Gm-Message-State: AB4q+uETMnhip1n8Wo48ycXepUsx1cWSmHcX9oG9SypwRsQ9dtOXFxZB
	JDdCkUnyWPPyudhlKzfJsSyNQnx4KivCxQ8CcNIIkhyj2cUH8pbJlZ1qsjy23a8lcvyehkF0zBX
	3VbIS/DrLWh+DNpFyugcKrks7cP8c4cQLAC3LSjgxANeyZLVyCwytexS2kQGZ7QgJNqPdDzuYsG
	bFR97EWf3fMbpD+bYO8okBAoZTcC7esYNMTIkqGJ32epiYo4lI4JZOhlWUGSuQM+rHaXjsvN2d0
	8YIOwrcZtJXMkvT1Vy4KGnb
X-Gm-Gg: AZFdTZd84p+VhEC15PIQWAE0P1vEdoRTohw8ELP0Szll+W4PjK7NoSYjhfykl2ErXRi
	W2llz4ZsuotnLuFu63+9FqtCGyE1G6aCksKZ9uawKc/bosvzB24bO+wItlYlSURy9eBngD/kteU
	Rc7mI42vTrcwrEVd3leYOaEhvfTAXWWz8uYBrQWfX4m94fBJb5A3jilBN7+46oI62ZadDIl/rGm
	cmHC/cr5Vo3R3bI94ifNe/m8h+Xh7f/jsrRYK/6ugOxfM4o6239P2Szvl6cJNXx5wuI8oaHy8/u
	hZq3C/qiYZ8INiBzA0Qa4VfXGiczvx198bn3wUcrgEgQT4mcMXYK7pw1k3xLpovFBOwhs7Scqmt
	lMlgWSU8TZ1Vofx2rfxUF1bQOB/2QUlpRYXcvQtclvmRqHiEXtYRs/zE4U7Jf+r6Y40cqilRRvI
	ic8nFGAJbyQiCVtmcN31usjp9EOCP7A9pYhCTC/q0Kr6AVzYgvkQI=
X-Received: by 2002:a17:90b:394c:b0:3b5:728d:2d27 with SMTP id 98e67ed59e1d1-3b94606408dmr3630969a91.38.1797461162718;
        Wed, 16 Dec 2026 14:46:02 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b934ba3558sm2722849a91.5.2026.12.16.14.46.01
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 14:46:02 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b77be1cc6dso99792c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:46:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797461160; x=1798065960; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pv348pw85Lty5Ge63DXvEehduXPs9TKDYZMbzvCJMy0=;
        b=J8aSeHfh0JDgcCmZ1CyAOX8pJm9r5nM6+eUpFJV1TinAtjh8UuW1ImNvPDxCCXKfLg
         T6DoN7nLk8z71yxwMiLFE4lftMpwGLVw3JQIBab1NwiQx1hDJkkJOYvXzJfDr1dZz0iS
         EfUQUqaAnJsHuLPP5XtsQACwYXdU6L3ACihYY=
X-Forwarded-Encrypted: i=1; AL+hErEP6UAcMW8ecB2RwmLrq1ZCP1UCtErWdlYD5i2PzQ7jhj7uD7MVom1O2vqaP6fi5WmoRRqAlF9BrenKVMg=@vger.kernel.org
X-Received: by 2002:a05:701a:cc9b:20b0:1b2:3b5b:b80b with SMTP id a92af1059eb24-1b85744c026mr4068961c88.8.1797461160020;
        Wed, 16 Dec 2026 14:46:00 -0800 (PST)
X-Received: by 2002:a05:701a:cc9b:20b0:1b2:3b5b:b80b with SMTP id a92af1059eb24-1b85744c026mr4068941c88.8.1797461159339;
        Wed, 16 Dec 2026 14:45:59 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a92e5sm13464440c88.8.2026.12.16.14.45.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:45:58 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: linux-wireless@vger.kernel.org
Cc: zajec5@gmail.com,
	arend.vanspriel@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	wafgo01@gmail.com,
	hjf3108@gmail.com,
	negrusti@gmail.com,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Alessio Ferri <alessio.ferri@mythread.it>,
	linux-kernel@vger.kernel.org (open list)
Subject: [PATCH] MAINTAINERS: Take on the BCMA subsystem maintenance
Date: Wed, 16 Dec 2026 14:45:53 -0800
Message-ID: <20261216224554.1984110-1-florian.fainelli@broadcom.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

There has been a surge of contributions to BCMA in order to support both
newer and older devices. Make sure these patches land in the Broadcom
SoC tree where all of the development activity happens.

Suggested-by: Alessio Ferri <alessio.ferri@mythread.it>
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 MAINTAINERS | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index adb803905dee..8bab8e46c929 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -5714,7 +5714,10 @@ F:	drivers/pmdomain/bcm/bcm-pmb.c
 F:	include/dt-bindings/soc/bcm-pmb.h
 
 BROADCOM SPECIFIC AMBA DRIVER (BCMA)
+M:	Florian Fainelli <florian.fainelli@broadcom.com>
 M:	Rafał Miłecki <zajec5@gmail.com>
+R:	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
+T:	git https://github.com/broadcom/stblinux.git
 L:	linux-wireless@vger.kernel.org
 S:	Maintained
 F:	drivers/bcma/
-- 
2.53.0

