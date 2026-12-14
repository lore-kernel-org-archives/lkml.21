Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270018;
	b=S9s7NNflulaoFJo3nDBRevB/VfiPgHtVQT7PfUxri9rUtY93q6RsJcwV61zZ5dp5utwp
	 sqd3pPwaICUy/9/TIOf5VzBoacKn/SBzKq+TVvBeVqedHgsgLaCOvOalfYUp7KZlPQE/5
	 3SpD452V5K5NYZxg6LlxBlAmYNRApIJyo7cLdrrAI3KK+H+Q0Nf1FcxEMQcgQTnAf1R42
	 jTH0j36sqfpWlCcAYXyL5wKB+0I0REnMe14IXNh1l6EVs/YpoxEwZ3W9zlkadyRgq8mKC
	 VQ0pxGtCD8pQ5Si6sVce2oZOuIOVSlkr1qs4oA0RTIxMtOUg9RI6BV7Y7MbZHjOK58g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LDyknIIPzGmASHhaWPNVq56/G2oLFk2h6jgOKaF+m2w=;
	b=w30GuU9E+XSVPUOSLAn3i8v490P3p4httS0o7LUDQP/i86zBNuG0IuFjy93591VxeEe5
	 Xn5E+soarPigxlv9yd5WvcnbJPobOGiflERv448exoTHZFH011QJk4J2OnFb8SCEeysLq
	 7NgbOa8R2C96R0bskuu7/CDVmOxcKD79ZtbDYw6ikgexkWlfJon0eaSDpQ0R6S/rMm1GG
	 ZRdSyUX0ac42WefVWJ8cpE15mccMKnqL2MommwaS54Ep7HR3RXfNNqCpgqWGLCey8F9Uq
	 N57g2mJZcTl3stBRdtZBLR7aAoVkUwKgxsmd4ybYGE5FD9PjXVpskgRwCwIog3WCMuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6xPiwQi;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8589F606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:40:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8589F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6xPiwQi
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a18d15c4cso1960761eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:40:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797270017; x=1797874817; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LDyknIIPzGmASHhaWPNVq56/G2oLFk2h6jgOKaF+m2w=;
        b=K6xPiwQikVse+dvCZce9E7R05xEjugwPKXATcmnzRr9fXlQAA120iP3jItFsy/4/OA
         bkwr+uMsJQE6gVfHP1lukUHEiov67ki5ISbiZyLu3ar24jdO6w8awI7QsN9+5mYhjILe
         bFjc27zv06rPYLL6gwr51ZK9a15RK+nGPQoqvgLyzhzE77NNSI4Ji04C8UynB3sP+6PE
         DigSAEvxMwa/N7Gh60V/7qYNhBtjThFh6rXvNsKrVuyXEMGX+cS74eZuqU/lWNqamtJ3
         kc1ul2QdxJhB643cqbcWrRM+do+sDa53pPZkxvb+mhKcPCQ2Ckl8myhRbC3ykvEJ8XyT
         yolg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797270017; x=1797874817;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LDyknIIPzGmASHhaWPNVq56/G2oLFk2h6jgOKaF+m2w=;
        b=DqyCQZZuFXGopFJDbRh305Alh5CFqPlhxMTO44k8MBsbwk6hBzDjl/Y4JDUcDHu3eD
         H6q000rP4WEf8l9Q7TVV1VMMCa84H6NRR4aJszEnI91TZBt4QrY+PkegHplE59xv8zMD
         iU4snF+8IZoBMgdx9L/Sxybw3CVj0h4OcU2oiTmYUUGxHlWUDK3KGJrwpBc8Oi6EdJE9
         G5455rhEpDXaqX+FAoprOn10S+W9YfB8qlrOVzGodWXxW4Zm/TNnzCOAqTxaum3jLqyI
         2jX8DDVJo6GEElKSd6uGZ31uC26TEEP79XVRJ9CJ0OWnAaNBSgUqXwjMSAKMlvEmU9Gb
         DLfg==
X-Forwarded-Encrypted: i=1; AL+hErHhdtDWcq3XA2lwLwqAXzGnKfmlf4jaTtMcPBx3F65RLS/xVf9HiPmtvHja+u4qD6qno6Phoxrb4AUc79A=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmIunwYOnWCrhS4lDsi3FT+P6GWdQNi5n+8WOsxYvmG4Qg6cIC
	oJsA/IVf/o1kMY2ahsmh/ZYj8g1inIlCz/ua+kO5PRhOnKlmQVaEeTyH
X-Gm-Gg: AZFdTZf1T/JShpaHi/YsXJz1ccLic8Yz5vcqnax8TphYeo/CvJpkRkQndHJCtFE4A/x
	fbD9NtetOmRdW7C3Yf0CqRpYXZHQMTRlIpo6u0OV1Xca0iwJm8Q4sNvJKnu9GniZbjysZUlJ5xs
	GFf8v4Lmv5ucgYESP0DLu90lDqkGG2ol4TJ8vBD9gjwhzwtNbpu3exHuTwCNmEe6+vXyOS2p21Q
	4E99jxnsnte+yO2FfGyC4QIf2MIoEC3DEqMceVnFl6CtOEm4+up5gYtaernDywHsIQSBBf8cW9y
	r11nvC4pxFoyc61Fi1k0Ncz1oAu/7KSWpoelbt4BfBL/+eBFE70qzxlx0b2awgtN7EdhuOoHvnN
	62snzmOETJZBBko3AK4EJ2qroR2RAgBMjBfNUgO/D43Pq7hConwGx+UmEY6SbJ+q7lsscqr8pD4
	m3HgZ7lbmbJID0MrF75hkTE8yVawuKXu57LGqu98IYW4qAYoqoUouxjJubpJUGozSc8KO6BlKcE
	ZzdvgA/zN8+JDjT7K+aYrHsSEVpY9AIWJGbVdor0Z9f5Wt1D4IJsXhTtSOZRHiFPam52fEdZsia
	MXIvLgqLMxVkKO7SK0eWo79nXf7O6KM3MUCVGMV3w1WVrggsdV14uM1QFUh9nvdNvCC7jOa3u45
	p61STdDkGaDT2a1QbkXS/a7f2p52W6zDBzQ==
X-Received: by 2002:a05:7300:3b28:b0:386:9ba8:2864 with SMTP id 5a478bee46e88-389f5fd6772mr9642163eec.0.1797270017329;
        Mon, 14 Dec 2026 09:40:17 -0800 (PST)
Received: from ubuntu ([110.9.142.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76dcca8sm26716819eec.20.2026.12.14.09.40.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:40:16 -0800 (PST)
From: Sang-Heon Jeon <ekffu200098@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Frank van der Linden <fvdl@google.com>,
	Jiri Bohac <jbohac@suse.cz>,
	kexec@lists.infradead.org,
	"Liam R. Howlett" <liam@infradead.org>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Michal Hocko <mhocko@suse.com>,
	Vlastimil Babka <vbabka@kernel.org>
Subject: [PATCH 0/2] mm/cma, crash: fix wrong reserved CMA size in log messages
Date: Tue, 15 Dec 2026 02:39:00 +0900
Message-ID: <20261214174009.95841-1-ekffu200098@gmail.com>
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
Content-Transfer-Encoding: 8bit

Hello,

cma_declare_contiguous_nid() and reserve_crashkernel_cma() print the
requested size, but the reserved area is rounded up to
CMA_MIN_ALIGNMENT_BYTES. This series makes them print the size of the
reserved area instead.

Patch 1 fixes the message in cma_declare_contiguous_nid().

Patch 2 fixes the message in reserve_crashkernel_cma().

Sang-Heon Jeon (2):
  mm/cma: fix wrong reserved CMA size in log message
  crash: fix wrong reserved CMA size in log message

 kernel/crash_reserve.c | 2 +-
 mm/cma.c               | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)


base-commit: d0d65ff2e433e741c23715e8359c4a248d432179
-- 
2.53.0

