Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695674;
	b=4CmaINWVUQE+qSz3gpgE+L3tbtXVcTvAyFqKuIjO49P19m1klHWf9wYOSEGPRjF7Rqo+
	 yExQJM/U+whHKYY+YqbmeKCIfTkm/76J5qLYRIZ5b9WcZyJUadfwfeiO8qLzNEi7jrAkk
	 jvv34fqZt3JupUfD05wJIFjuiEOqpjC78BpMVtviAYSJDDvJQxugABDc3Gu4OZkrqsGVI
	 IOkghCR+gKfiGAvEbF3MCFiiyZEooCnA2u6EQzGMgc0RAkPJ6MnAkHOa7KRxsDtz0rwi4
	 RysFADHtRvw7wG1ujYUXrKIwBZyt4l08qKZGnzYNq02x3Q3bYJKbAHLTNZxVSIoy8mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7JEdkCxyc3zomNz36rcMJyw9UoUjsDZ0PSkwYCcMKLs=;
	b=SsNXCUWhv4p/aLT8Yl6VLi2LCuuEojLV1mmu07DZ3CvTkQRMLIgQENJCv/guRyTEPwIw
	 0kSRQ18UZrAXmsRPLXUrEuE741UevjECkdbb0Uql+PAo0F/For9hmobZTMlAGoqVi86pv
	 Y7JqGdTNLTAcGtOII76Jatz4u67eGDsOSO0NfwNtYg9Ho2n8Au8n/sf01foSh1EoGZ0yI
	 5YeSoKdcNySv2SxfJ+HPizbYW6bDtjPktcmNWmmU0DyEdG3X0nHUInOousM96tu2dC9pL
	 awSJ8pyeebtptDJzj9FIoH5lNQyQLQTSVz8Bg4PlaPi1bunq/XqCPWOBPmS7PpvKkrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="oIIvsBC/";
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD242606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 15:54:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD242606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oIIvsBC/
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so1929761b3a.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:54:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695673; x=1798300473; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7JEdkCxyc3zomNz36rcMJyw9UoUjsDZ0PSkwYCcMKLs=;
        b=oIIvsBC/uQzU7aue0y3Sxqz0qEponWCBvzkESYLNkda1KjzW4uA8be/EpQV8xHeGqo
         QEvUnHdyX2MAW7P11od/nbjUTL+Y8bX127os4NRJzsWIazMlnNDqr1eyx61Lw1Qphwf6
         fIdORf9TMNdtiYAEc/hdhYY8pB7MF43lxkXdOXEEefSIzjG5bBq35XcX6VJPV4erbJai
         2sxFsiBPAor63GaZX6BsRzq7GobWpy1bvLYVWvoxw6XcFYDzIxLsXiOF1nw4tJg2icIK
         pzlt0JkG8hh5AarxS7GmN5SjDFwRHCF/xB+GBxlxXebxKkpBptms89eY4ZEgRfN9mjpF
         Tk4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695673; x=1798300473;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7JEdkCxyc3zomNz36rcMJyw9UoUjsDZ0PSkwYCcMKLs=;
        b=qbIg9bmEjcjKsqu6DceXfb5uAfLj25jR3SX6k3WcfUX2G6zzATymN+aJ5p0ap3ga88
         HovqnLoW3iltrgI3JfXVyth4SRFZmWex+m2WCRc5Wa7jEgJoNwzAfb/rm52d4OJ58c/Z
         e7QLMElTldGCs2z0fuUqL+/sc3tSGN9Cr85uul+IJccVFquZUmrpI0myWJIAZrwUfdZK
         4kLBSmxbeMUGkuNzF4TT9YJS3N/Dsm4HJvHSySwqtpVn+x0cefoU5jKP3SPGfvV7ibGB
         kZs19Y6/poJZUAMLTl6uNleeNDPQ0XecD3f6Yy0xn3E1x24iegDeinZbKxKZy+492r0Z
         4rXQ==
X-Forwarded-Encrypted: i=1; AL+hErE2mWlHQpZB6lZPAQo9X7VIm9cbsbEnCs4W1C+Qs2XbSeY+gTYh7GTSpTkgZhedhQ1mOWepIgL1xZvtZP0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7KOxKv30tmaCwbPrQP0qp1qbQ6MsYqiWOgQbiB3eK/yFNDP5/
	aqSW2ByuAiU/Z7zXXTyHOOxzUpHYZYE4SJxk4NyO4WvVzYQV/bZqcXme
X-Gm-Gg: AZFdTZfIRRDVS2OJo6czOmwozaGmb0ijPT7SZbKKNHRdcD1xj3RylTxtKhLtft6hjgi
	9Jfy4XklBYmQj6MV9En2qaGLWfV82aLnrObO6WSb7WptbPJ2P920bAngBFqk2882t7e2lWV+tJA
	svaux7Mf23625Vs3dw4Sc5DZgPw0BPVrTQ38BiVyeGprWOZRAKZvxsDXha4newM2C6ZfeAcuTgj
	JBpi0KoZdrzDCOjhnzYinkDAQO4bYgG6BOTHUGVufWCt7JLwiZyCqMAxhxPrelKlNLdZRIXFWYp
	6r3EiD+/kyLh1svbvTGne0Y/1P0qrnQaa4hi9Jg1yvmQ6v/x+wYgiOkhTJh5t6fw+lqYtecog15
	xjud0eym1y+CTsp2PiA+jMhH/RB/091UywKO2nrI6z4Y4XDnxY+aQVNEyKqABlacmzh+obpE2yU
	nxObnL9BhDVx6KpQdC7jg9QXWvPkUwBqpwiWmKMg40Q3NWhgnouelNQQTkiG/5SAlSXgtQkFIzk
	AE4Q+FxKnesRk1aFUXwwXkZHFEI0vQ3fFPZXAqzGO6feSWOt9RlRvNdgqdXdA1UeSgt7PkGadwe
	VYZqFYoYTLjl1H293phRMaYHNfg4e9ySh4M0XwV5vdsjrCwUexZULYtuA4k=
X-Received: by 2002:a17:90b:510c:b0:3b9:b5cf:2ce0 with SMTP id 98e67ed59e1d1-3b9b690ee01mr1696259a91.36.1797695673189;
        Sat, 19 Dec 2026 07:54:33 -0800 (PST)
Received: from m3pro ([36.110.14.146])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4f5ffdsm5243464a91.3.2026.12.19.07.54.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 07:54:32 -0800 (PST)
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
Subject: [PATCH v5 1/7] dt-bindings: vendor-prefixes: add phytium
Date: Sat, 19 Dec 2026 23:53:59 +0800
Message-ID: <20261219155405.37268-2-idleassetsd@gmail.com>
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

Add the vendor prefix for Phytium Technology Co., Ltd.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..374568acb2c7 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1331,6 +1331,8 @@ patternProperties:
     description: Phontech
   "^phytec,.*":
     description: PHYTEC Messtechnik GmbH
+  "^phytium,.*":
+    description: Phytium Technology Co., Ltd.
   "^picochip,.*":
     description: Picochip Ltd
   "^pine64,.*":
-- 
2.54.0 (Apple Git-157)

