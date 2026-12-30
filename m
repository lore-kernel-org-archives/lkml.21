Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643969;
	b=1h68HD3OS3JT5U9z0msLNclxGgeuMPB6u2m8rrG3xdvNYLXa6vOASXg2qLVFffUACS0W
	 EOGLHfTYibFWwzgHyvjh1unhNGVIzCM2haXJx9ZUaEMdOLMpdEfAHIw1QgUunGhBEIT8u
	 PHIsfDEGdYdzDCyBHLEInzBb4vbE35jVAaLxJKdw/2zgIpWQnAjzIamYld9lQMidDsY8T
	 41XboV3a6saPOdmR+WLjRPc7UOZIVDhFY92/0TGymIeYV2Y+9SjeOT7upCeS6XZMAc59P
	 ynEc8XgaHQgANvd4M8HAme01OEMA8vSjAdMc1BJUQhTZyF9y8a/ph0K7DKxD2H5yWeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=PMh5XTs1AH6pEFUK8ABx4TGtUOKb4qKsgVObHRmR1Cg=;
	b=UZDvyFco5nHMjKTt2wGe3lRam/XEWOytS/f8cmfMvfMT+PZUhrsxSlyR/0A1cIFbENgB
	 GgKF2WEiqmWWnkD4NIOrty0njHVz25yBVyIYr56GJDmX44DSknfX1ZdoIwcw9FuYciMFN
	 Gi6UojK+8Rc1+23dDvt0AyDRMjSWiUAt6yRyk766gFRyPUSheHg4EamSQdxfc9oy/B5bW
	 xM68vwHg2XNHxNJPr61XLqp4HcTssc8d376MfkYdir9ZUknIKDeTbGikxD3fJbBpVypcW
	 IQ13vawL4A4Vj8fhGD3b0SUOHbG1U1h/cmQtX3VPnNsvSrTkOnVfXhPZdBvxSAYuqkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cyp912yN;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D91D1606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 15:19:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D91D1606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cyp912yN
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so66115995e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 07:19:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798643967; x=1799248767; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PMh5XTs1AH6pEFUK8ABx4TGtUOKb4qKsgVObHRmR1Cg=;
        b=cyp912yN7NtUaopICx6zsmxhvqZO4vNGbj1oDcPGs42JyI/0snpb4/bgoxDdvOO8sT
         vhu2Z/hLBEZunbKzSQUJPbjelQu9DHoxUAYZSCfRYS1MDG1R8tZrtrvOpA9GQDoZvNEB
         pTkNNgeM47enN4dwggNmMZBs0upcwES/OwzpjklEluEV4MkQsqQbmjRmmTS31SDzv8xb
         Y67n5Zq23uRNLVBCGyVYdwyOEWXn31iq8++KS1Z0Y6kx/f8ORRjSzElbRXNSpdxr8s0T
         L3/k9I6IjJiE8DbijnF95Awe6FcYQfGj4KxvDLWt/5Rac+aD/0cKw2V2isoQxg/ALIJs
         KkeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798643967; x=1799248767;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PMh5XTs1AH6pEFUK8ABx4TGtUOKb4qKsgVObHRmR1Cg=;
        b=n0JviAAntSlrVllfwc15Vygj2K+ea9vmK0b812Z5EucaWk4fbRC2V+He8Tu6oRTrpP
         SaI2flKsi2saP2mS6Iu9iaVg5cdzTxje8st+T/POTweGVzeXroVTkawrj58C2/iGug2U
         HT1ew2n0VMjLndFcPCOetVbuxQOVUmzPakUHeVdqxX5bvKcjxVNUezZ8FWm1GW1NqfwT
         ijV0BpZ4uoB3Q+ayC4RPVGmb80uGhZMM5+SWP93hJF4wwONoilPHP74hMRvd7eoNQwua
         owqLyuBqGP7CHXfTrUzhW8du/Yo7D1hjNF3gfKB2spj1L7Yy9aNT+kljTEyBhMc9N7kw
         amOw==
X-Gm-Message-State: AB4q+uFZauflV79bSo9km5Cuf56k+rpy5YE1gQRTcVqHfDNRnQmZpkY0
	CqskIC5zXFBRQmd2JM+hkdFri18QvE5VZHuqKJo+fjiN4oAqRno1lzjw
X-Gm-Gg: AZFdTZcFgqtalby0Z3lVFTy9NI055s0LfvRnI9FB5F7c0iegaL1wnZFTIrxqGFpQsFK
	92kT6WwgDtWnyRyvsVqMmRK5URwxRm4ab2Y7dpkncJla2VvDf29J+hqmRL8v8WJucCfHudWaI7H
	iNlMIIY2XgGR/zQGjXxtwn9fOdr+MjJZDFEicHFIc2WZmEUc64hs+cFzzQ3OF5ghcq0s70dqCLT
	ORPonW3gHFxxIxcEjymoJzaU5tLgVrhJ5Gn3VgZahSEcyASnAbDwZi8+LGJC+k2EuQjIXWBUJSs
	5+1ZK1Qc5RvDPj9rO7SEL5Q7nuS6a0AYPLYAromGCx9yynOApn9t7rLXp3RjgudrLzv1ttQ4TPy
	wFScg9KyHfwt3X7dSFtpvavbn8eAfmDLc+L8abX8ZBxMue5xqbdBPqOuZvVnYHK8ZGGS3zt6z/1
	Xw3xNrLpWikgN+htmSmMFhOxdPatCmFyzyTK6rYlrh42N7kjG9PriZWmpPPSMOmRORYZGf03imU
	cDK2xPISOq/rJ7RK7836NGo9dcauK9Z6RHMAGIHTwof9i9bh4KRIVMjMR25PRD6mo0WxjecH7Fm
	CK5TXHojrUTIgvMuBItPE470I+j5MyBcQr5k62CHWwDMMm62fLRW9gnUZjPiLNVgU9LybtJ1bja
	RPd5yOeRYAopTSiqTHZ+4DDXnvB000xZ5ZcnZ
X-Received: by 2002:a05:600c:870e:b0:4bd:8248:bb01 with SMTP id 5b1f17b1804b1-4bdcf8ce606mr397703175e9.20.1798643967101;
        Wed, 30 Dec 2026 07:19:27 -0800 (PST)
Received: from JakeStone ([72.251.215.6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm727553375e9.1.2026.12.30.07.19.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:19:26 -0800 (PST)
From: Amit Bashan <bsnmyt594@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Philipp Weber <kernel@phwe.de>,
	Amit Bashan <bsnmyt594@gmail.com>
Subject: [PATCH 0/2] samples: qmi: Fix two sizes in the sample client
Date: Wed, 30 Dec 2026 17:19:01 +0200
Message-ID: <20261230151903.464729-1-bsnmyt594@gmail.com>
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

Two sizes in the QMI sample client are too small. Both have been there
since the sample was added.

Patch 1: the handler entry for the ping response gives the size of the
request structure as its decoded size. A response with a service name
of more than 252 bytes is decoded up to three bytes past the 268 bytes
that were allocated for it.

Patch 2: the receive buffer has the size of the longest data request.
The longest data response is 7 bytes longer, and the decoder reads up
to 7 bytes past the buffer for it.

In both cases the bytes stay inside the memory that the allocator set
aside for that allocation, and no other object is touched; the reason
is in each patch.

Patch 2 matters more once the decoder checks its reads [1]: a response
that the buffer has cut inside the service name is then refused, and
the sample gets an error for it. The description of [1] names this
buffer.

The two patches do not depend on each other, and neither depends on
[1].

The tests are not posted, because the problems were found with AI
assistance (Documentation/process/security-bugs.rst); the maintainers
can have them.

[1] https://lore.kernel.org/r/20261230125328.142311-1-bsnmyt594@gmail.com/

Amit Bashan (2):
  samples: qmi: Fix the decoded size of the ping response
  samples: qmi: Make room for the longest data response

 samples/qmi/qmi_sample_client.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.53.0

