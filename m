Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443236;
	b=K1oZi9oOMrLkXbCkn9CS9CqsgZK34Vbfi1gAjuGrSll8UGps5+Abwt1Zmvf1iBDXtsL1
	 QnAdLv6CXfbilZ7tFrGuNubSFeMiwTtngOKE7rzGtvmLJzjo3zIzyGo8bpYmPYY3Hr1xR
	 6g62HUUWRfJOmltCvyyPGvBqlXSFjqKZFqzeRVb4jM2BFqnbgS/UktLPRfvvtb9HKYb05
	 egfSB4ALXArGK88EksTBn/ycbF7Og0sHb25tdaOfbBs60ERryXgWwZJWi4qRFmFPRcR4I
	 hBEXTtPP3Zc81shLlUSF3mf9aiYzgjib9a/rtiXY2N3KY575JHe4zqIB/o7yknSPtOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=r3zT6xTo38nNod3kZFNj0CEG4xU+eamx6YQpdI4IDiw=;
	b=P0jKWynZKmyehQf2f8OcEUVz178yIFtRW2G6NqVn4UWrtiKH3h4dkkv1iLG5aTYFu9Ml
	 Z4YuFGhtIMXUAAsA/CxbUah88EvaRmDKUotV81Z+UYMH/UT/cxNajsbJfyUSRR/1NyYPy
	 VCyrL68YmP7APw9Z92hgWyI0iKA9meWRrkrrKx4RHbBI6sDOSiO/e97jE2XzmFFgxJaKa
	 p3leKqqrRHh0tt3tXclvqBV2c6cMi7Wsu9PwyZOIMmO/iB3HaubCphiCWnnoCuWyHCXYe
	 psQ3Xl4WVuzvHd1ZS3Gx6xSlp5ZtrWO7Z4yrz01gui4NNFChdVPW6RYYRtKA6wqCXvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rammuthiah.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MPxOfM9l;
	arc=none smtp.remote-ip=209.85.160.199
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9318E606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9318E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rammuthiah.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MPxOfM9l
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-56025714867so9432871cf.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:47:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797443234; x=1798048034; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r3zT6xTo38nNod3kZFNj0CEG4xU+eamx6YQpdI4IDiw=;
        b=MPxOfM9l3No6voWOFevoHA0oWyiP8O8BYI26h+e2r0T11s3NePag2UYQrXoEy09xA+
         wzbnN5WdTSQhg05KEnYYqm1xgvkOB5wFOsFlMOFF+zkFH4hHZ77ZtaDLnCe0M2+FiG5C
         ShtquOfj7tHDpCQuiErvPLjejiMqzuVSAgNZW8RFVGUo1yQ3GSeWNWoaX31clLHWwAuX
         65tzIEEedM6DGLO+1AFaO4g53ThY0D9rrMhcsNWIsht9NJhTFrVot7tnLrEBy3Jz2w+n
         esF2/7XeTwFjhuIK+oL7SIIKhRm6wXuWmyaMvyV9D6jPpxmN8V2VWpTCZCZyPuqhGA9y
         P5LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797443234; x=1798048034;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r3zT6xTo38nNod3kZFNj0CEG4xU+eamx6YQpdI4IDiw=;
        b=K81luM2M9Ha5pJ6c7lsn0997ochmx6JStpKBjPTPP1lLtH7iMG0qtiSSZ5Q/OAjFsd
         CPgAZjsi6JuY9Sb8tET5rpAc30rGnJjaBr64XH31673qRLCCoLHEFJJgrDS1Jd4XXVS4
         F+SeRvOMETNM6iqEBpGu6nXMAE0tTaJDfqywyJkwq3oGtmAlVaT4e4u2lpbYvR3wh6Bb
         5cc557eOW9iEQOUNxr/n34QTzLoJeUK8ClJ9rVwokWMb9w+Sr8HvIGpxxLd0sTfc0lMp
         8Pnm89RDRNy2DpwhZZYJ9kpCecEj9k7R8rL6/PfbPfODFBfw3OgPeH6Aw/V1YzXa3Zhe
         5vVw==
X-Forwarded-Encrypted: i=1; AL+hErHFLpNdMHx0KcAlnj7uhH/DSrijn5dBOPS6Oa/KVqFUvU90hVm3xYHxk6qE5QKMOqpFqY2xJWAEWcxwIAU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/+XNFADkWuwYo2KDuaxtfzaxlcIZv4S1y5DzhgUC6lGBIe8lN
	xisioTtjdffh4fLDoin3F33kv0In2m8WyRhkuLzs0tKCLPXUdGVz8a/sTISvPykqxS/ySvC1dQC
	RdYgShfiU7j+QCJ9fcEm2FA==
X-Received: from qtbf13-n2.prod.google.com ([2002:a05:622a:e18d:20b0:536:546a:eb2c])
 (user=rammuthiah job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:622a:8b17:b0:55f:e4d8:5b32 with SMTP id d75a77b69052e-5603dcd60admr49606241cf.48.1797443234374;
 Wed, 16 Dec 2026 09:47:14 -0800 (PST)
Date: Wed, 16 Dec 2026 17:47:10 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216174710.536504-1-rammuthiah@google.com>
Subject: [PATCH] misc: open-dice: allow building with ACPI or OF_RESERVED_MEM
From: Ram Muthiah <rammuthiah@google.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Arnd Bergmann <arnd@arndb.de>
Cc: Song Guo <songguo@google.com>, linux-kernel@vger.kernel.org, 
	Ram Muthiah <rammuthiah@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Commit deda667260ae ("misc: open-dice: add ACPI device discovery
support") added ACPI support to open-dice, but Kconfig still requires
OF_RESERVED_MEM, blocking ACPI-only builds with CONFIG_OF=n.

Relax the dependency to OF_RESERVED_MEM || ACPI. The driver's only
OF_RESERVED_MEM call (of_reserved_mem_lookup()) is stubbed to NULL
when disabled, and open_dice_of_match still matches via ACPI PRP0001.

Fixes: deda667260ae ("misc: open-dice: add ACPI device discovery support")
Cc: stable@vger.kernel.org
Signed-off-by: Ram Muthiah <rammuthiah@google.com>
---
Compile-tested (W=1) on v7.4-rc6: x86_64/i386 (OF=n, ACPI=y),
arm64 (OF_RESERVED_MEM=y, ACPI=n), and x86_64 (OF=n, ACPI=n).
Runtime ACPI probe was not re-tested. Gemini assisted with drafting
and compile-testing.

 drivers/misc/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/misc/Kconfig b/drivers/misc/Kconfig
index c40e89cc5..dcafb3936 100644
--- a/drivers/misc/Kconfig
+++ b/drivers/misc/Kconfig
@@ -442,7 +442,7 @@ config MISC_RTSX
 
 config OPEN_DICE
 	tristate "Open Profile for DICE driver"
-	depends on OF_RESERVED_MEM
+	depends on OF_RESERVED_MEM || ACPI
 	depends on HAS_IOMEM
 	help
 	  This driver exposes a DICE reserved memory region to userspace via

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

