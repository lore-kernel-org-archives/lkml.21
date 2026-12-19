Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695693;
	b=qY+WfZR27qsuzQCDXQCL/OKXX3JKa9i7+PNh51334BjhYFLSkbtC9p1DaSxMJjKIVw6n
	 hw+J2qoQuWQUzhW0+LHLdN1b8nPVJpnCA0cNMv9zd2VQ2IibX1jN5/jWIO3MWAXudq06i
	 gbPa5Em5ju0usnVEgu49jMOk5aKqEcbV+LkuDZzFQTt8c8tqJq160YPrE3xb3g5WGce8z
	 oleLAXl5CNO2bi257DoZ9gCYoEiO87qHb1gKf9CLcssJTbR4Nppb+rtsGKax0Ac8JjKVd
	 zKMYBiAqf9KFzqfkHoR+hz2Rs64fvAJ+P6+bgs0Bv0RpjbotDd7vsxziqhSj6S68j1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WFL9EC/b1SbaVzGzXAUMbC3UFxwl1zXG4IfiPcxnYAo=;
	b=Sti6i00615WYjZdRw6T/S4tjrQgFK9EfpHodUSC72/Jllc7ZjQBea6dMJJWZ74xGdZIq
	 15dMMalqTf1YnzZu66heTIQ9sNUkXeitAeNiiCPaqymu3j49+PIZFFNv3umkuiz6YGImE
	 Bgg6Sy/QVx8nO1aHy3nHzwh0CQa8QgWojsRoJWmRizhL/8mVN/7Zz3J8EmTuXCFeYJ9YC
	 a4LrBRH+H9VsxnAO3TLWuyl169etRA0pNIWza++yc1jCC1kkt0DUoQAKNR7L/6Pe/GWZF
	 kgwF1DnopHqd9jUoCZZZKGYPAqMr1L1Qlt7a5pqv1rlXdJp3pMFoSJx8aksMaHZUfnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="voUM//mO";
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AA01606A339
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 15:54:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AA01606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=voUM//mO
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso1257690a12.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:54:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695693; x=1798300493; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WFL9EC/b1SbaVzGzXAUMbC3UFxwl1zXG4IfiPcxnYAo=;
        b=voUM//mOXE2bOeXwfo/+fIYUINX3tbb6Ph4rZN0gooH7SvFs/9CWCL1zJIUKuoPJ0/
         iqT68oljt5DiGPNX1LCQJCuA/xqnGe9LiNQqOFr4o0mVr81Fm4j4bm2JIdKeYvzTNdSc
         FvvtvfJADO2AF/Au0vp7W17yQqx+3hfB/lPY4b0EgAnrgiPEbChPnQMh+h3cFZJ3JSZY
         t3WMmftVZbOoQQ4wylV4FXNrHGuU3dDO58loOhKKixd/oXvhTmeomzMsuW7tZ5w/C2U8
         nOzq43zH2tco6aZfuTmAQHf1I2P7QeVezVyqfcKJnGAuJNfPmbw3KxNAXpzA7eAaS+0H
         JqaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695693; x=1798300493;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WFL9EC/b1SbaVzGzXAUMbC3UFxwl1zXG4IfiPcxnYAo=;
        b=JrSJKHBr7gG7EGSQ9z6voOzxu+etPwJIdgXKeHgQL9jHyqvYLgdSEuRwQxGHqkspBm
         bLNZbhctP6cKbELgi+rLZCTm/sF0VY8J2CqfhRSZNOl4bJUXouke8FseGqGdSQD+n0Ms
         voySbPT/wrW3wqYynH8HfXoV/BrUdK6YMDxop1OGGeCmTQjpmbHMy6TJ8Gi5F6bpfV73
         5uv1S/ApjCSNziWhs00JEwzFz2HY63fLIbodkgVvB+kfq5rPt4/2+YWd7o7PO/D7SHYS
         sbdbKrbRDgUX5oMsJL5HTvj32tfiyiAbIYcKumyoChdP3n6PdvX0F+LefcvnAr4+intQ
         Z4KA==
X-Forwarded-Encrypted: i=1; AL+hErFk6ipPhn7qa1vnErWJmesdBPghITy3qZMJbw1EulGKTk21kKnEho5n407NFlB5X4v9LG5p7RN/Cp4mI5E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGG4L4U5PIARIWlZvn6W0nmQwgOh9QHs5+In+WmXLaq/pleqpG2
	bp0DiacassStVWOwbeDZHRMgOvie8FdhrkUYcfTzgIFnyK6vDFvzUFBp
X-Gm-Gg: AZFdTZfVBP/QF2Qo3ZLUbHZQbhpzTBmIbGXrXMh0EJAXL3A7q/HE6KrpU+kbne2jZH/
	N719efF+EimWdXbazGXE1BPjpyvUu6gMv59c45yYI578ZwbxQ7GBlqC5LRpcCy78vAaguMhI3in
	9Mq+2cGWLqH0Ayjfn6ywTLubXv8cFZglP4qpBR8j0m80Y68SIkv06XskWf2nw2RTcqXWeDlEYis
	elj8ppfstEM2Pacq2CpUQvI9+mZ13d1AllrmN4dpMwv/vtUEZQpIAGxKrMtfajXg3D85B91L0kl
	3FFXqdHl0M46WnaMGgqRqIR7DlJrvpPo5BvUWzlT4FgttKNVjOhmKuSf7t3mmKs2e7UvF/kLQbP
	oktOsP10NRGf2DWevZM3qhzArzBBmCNBxQ2+OUbQJl8D8QxH+0FVu2QynuL5SKYdk9YHhmWJpGl
	4psZsFwaNEWGM9IvLk2WUHZ/cSn+FyFeiNUWZouUzYi8qaojoatAnjYrrGfdo4xRiDa/eTdV/q+
	pWs1Ge98eDfjWTVlmj5OSNG02LG1Kg7Q2v1Rt2hg5npuoULU8D/+HSiEJQKmHx4HbAzBN0GOfh2
	BcMo/QxU5LWRenOsztiRnfglsnBi/dfmWROg6KO49fH3q775roZkxQ7dNRcWpBGc0BRZuSAuZJg
	jMNfG
X-Received: by 2002:a17:90a:e184:b0:3b3:b858:cc92 with SMTP id 98e67ed59e1d1-3b9b43502f3mr1544235a91.63.1797695692701;
        Sat, 19 Dec 2026 07:54:52 -0800 (PST)
Received: from m3pro ([36.110.14.146])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4f5ffdsm5243464a91.3.2026.12.19.07.54.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 07:54:52 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	soc@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 4/7] arm64: Kconfig.platforms: add ARCH_PHYTIUM platform option
Date: Sat, 19 Dec 2026 23:54:02 +0800
Message-ID: <20261219155405.37268-5-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219155405.37268-1-idleassetsd@gmail.com>
References: <20261219155405.37268-1-idleassetsd@gmail.com>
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

Add the ARCH_PHYTIUM platform configuration symbol for Phytium PE220x
ARMv8.0 SoCs.

Based on original work by Shaojun Yang <yangshaojun@phytium.com.cn>,
Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 arch/arm64/Kconfig.platforms | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/Kconfig.platforms b/arch/arm64/Kconfig.platforms
index c52dc955df5f..db16fe9e67a2 100644
--- a/arch/arm64/Kconfig.platforms
+++ b/arch/arm64/Kconfig.platforms
@@ -332,6 +332,14 @@ config ARCH_PENSANDO
 	  cores for a minimal latency/jitter datapath, and network
 	  interfaces up to 200 Gb/s.
 
+config ARCH_PHYTIUM
+	bool "Phytium Platforms"
+	help
+	  This enables support for Phytium PE220x ARMv8.0 SoCs,
+	  including the Phytium Pi (PE2204) single-board computer
+	  featuring heterogeneous FTC664 and FTC310 cores and
+	  integrated platform peripherals.
+
 config ARCH_QCOM
 	bool "Qualcomm Platforms"
 	select GPIOLIB
-- 
2.54.0 (Apple Git-157)

