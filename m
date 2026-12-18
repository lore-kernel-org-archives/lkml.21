Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797615227;
	b=vhsUMkfB8WgdKQhqKAKSg4pDdutiTJqjRp50+08oUqBxMjV4MsbQdrKmcC+9fMtlPd7T
	 CmAFnrJO4ZNKa41UcNxfjnahniZCxo1eJy3+dn9WivH/h+smPuX6bt/VlmsD/1vsx9EAB
	 CaI60p1OBdbef2bV5lXPzDFfTMcKiAfVQSwpyVXsVCToDiAJv91RUUZH/0DF5QeyFS5Rh
	 fFzt7BWGVbAyOlbA5BJ1rLzlW6XHxCDisKoB73b2aVrBX4s/mwXXzK23VBP62gPuUgsOv
	 XrmHwacbt3PEaxNE/uoWSbWlpLH1DicvbvfnQ32PzA29Efu9PeY/2D1p8Ro7BGcXUGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=GLF6Y9RlT79x4XCHBTLDXPuGS5M2cgNNX/qQ0NE3F3A=;
	b=G7jGShpg/zd3Ipb6Tu2bRoGL0tHWwFdcK0KvyzPeKMJrGnyDvT/6MKH2nCnPRt5042aS
	 QPyOvjr3yLGzraXm5+ZD2ddi1iGfjcMvcDuhEYbxntedCWRI8uDEA6vBMFgu0ZZOWFDxj
	 HB8kpCZxkSKbTNjor1BL+jy93LkoyVeLEFY03YndImC3+8SZLZvj7ViOh2K28XaxZAOMF
	 FRQnoTJ0CCIGYOY71BZsas5OMEJ3gStdA6bogK22R4FRIYW3Aa7G/xDdSVBpuOYm2IgBj
	 bJwN42rUry86PBM9vhFJRKOVfBCWf6h+4bPyefHHa1+XnXfW9rxxXc1BXobKDnuGlzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pfUFtYOo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC3AA606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:33:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC3AA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pfUFtYOo
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c56c646b924so121172666b.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:33:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797615225; cv=none;
        d=google.com; s=arc-20260327;
        b=MpPcZoYiTrkeCkVPnfCZprxqGyPW/Ir4dLIBencAqEnh991ONpozFmDuJyC8SfuGbs
         K2vNZPZeU2aD677Pwfe09oWrCeWGAseM3XbWeCpfVzbJC95jEwb4J9nLuEW9GPTecQzO
         C/V7zTzm+fWtYfR2CFc+4uEtW7azNQybjYfVWxJ53NPstmPMfNeJ2PlPXEbrRRg7R62J
         n3soSW00QcXYC8v0gye8D1MC3QAwLIdUfAHanb5dJHGwWL8NqHB8WSIWl2AoEAEJBAL+
         w8Kc4iGPSxNg7qN9Du8eAzp25waMGAtxysYlH+O8OGPyEJPMqZgJGf47AAdYzIAx+aHz
         H28g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=GLF6Y9RlT79x4XCHBTLDXPuGS5M2cgNNX/qQ0NE3F3A=;
        fh=3Sm/ObyIQ4mU/af2OYNnbMQSV2eHqn+YYMCf6j4Iw/E=;
        b=P3eQTMxN0ExCimxWarTkUOk7h9GwR88+Kj/Ambg/TSV5Pbw7gbLE2DmhfOJMZITDss
         QGvy23CIiRWTyL0UIgklR62oFymfNpKyAMk6wPO/otlkYpIhRO/7fe8I6kDWEhGKRNIX
         m0Q4vVKsJe5ydiB10bHV8HWAerr7UiC7HP/K3gLrWzxFUcdWC2Bvlz7+L/gGxmCyV6/b
         Cd1c0wHOJz0Q+Z6q/98I4/pdLEN/gzUDxY1H6lKlTz/B9yCUAH6yAaAyu2F2Jc5rnu0v
         FF2xvF8kzWae/705ZnWS3lCpVu3btVBX9k7ujwTIv0zGM/u6e1msg42FLIw8c2vqyH5Q
         ipFg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797615225; x=1798220025; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GLF6Y9RlT79x4XCHBTLDXPuGS5M2cgNNX/qQ0NE3F3A=;
        b=pfUFtYOoTJFxPe3jjBTCoaIQ1tKit7SX83MiicBnDGRJzm707P1dk7Tik6gZwtnFce
         ybTZ9/25/541oTaycolrlffAjKOvoDPTQMvoXUku/D4pZcKWeAU4Q0D/4F3wuYeNM/2Y
         SY8rjT5+aTJyMNmT35k13EnK9F1bn/WMoC0XBYN2hpR/ufgjPdrQzgXr4uDhO+8DHv0V
         tZxyppBfC27gqDcLv0uUOAmc4DQcxlLvHLnYQv3INrmu5XwzDAFjEHG8QK620Who6xCL
         Rg3cb7rZa3Bm7ATGgsG3ikn+lJg9BFhdBXHZLSKWDxSZXTZEgX2hDiSoS55ustMcm3OA
         3boA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797615225; x=1798220025;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GLF6Y9RlT79x4XCHBTLDXPuGS5M2cgNNX/qQ0NE3F3A=;
        b=ZnLAc9P8Ue63Z+O2ZylWf+FpBK9jLTbDX3pxZYLUdIlQ6LZ4G6aXgjKm2aM8apx5gK
         DRXcOcHyrob+YXqg++nvbU+IXyOMF9dFJmLmCaN89hL/GLWmXNSEZRfkcUw7GW+uoweK
         COPmoK7wcnCo6GrqK1cm9OPq7zqWqxo65s8TM6N0bVlQBOM+qAFn9+GTjWFgLCR2tKTY
         pr3FDmQp+4kLbID6Q0YdS0oNq7D/wsOMrePZ9kbWgPClmMxno1wickUg8PVzAk+GI9PS
         P41F/yNOmYTh05wbxVv+AKi/w9T97hEN+ewwkhbvhow4KWEKEC55zHAJUlPuaQd7KI1+
         JBZg==
X-Forwarded-Encrypted: i=1; AL+hErE2nqIedJYE1TPcKiAsuuO7HSyEDDdpSW+R2tkTTyWC5Z93XJ8IQsT62l78UCztu++9RbPkBx4P66MGLag=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDx+mdE+RpI1/eAwSPqVDKQxEQYC1VOkE25xCDKse2h/BfXWh9
	fuMx1cyCVTLKdpn9sDo0S/RVz7nFR6pQavO4l9WVgAJXpmthTKas3bX1/3MndgE0c9Baq1MRNQ3
	w80M24AB4mwoYDI0PwYpsCfxwuHTBQeKh46CfJQ4=
X-Gm-Gg: AZFdTZd7JP/JKz9s9YcvzFdCSx5FOaqJzvdhACkIB8Zgpsf5gfa7MZvmB96pdAkDvBA
	BKz4tMwJW5zVs/F7KQa26Bj7xtFvjjFRhDBqZO779K/R4HXngvldhsXd+ywS/002JeCGN3XhEi2
	ugenFZzwBDZImpU6/s8JqHJ7g8AgrywGR+BZox8d6qqYuVGkfBQT0xhtl2DOjvgbGl0i4MOZ8uY
	Hbw1UF6hTa9mHFrzOj40WkWBp+Ba+lAHbKVyn51bPQOBuDZ1PBJDe/Rsu9YXaNxrLnuZheqxsqE
	k/KZr0VNHKOkMg3ym06Wvdahu6qxHWAAp97lhOdIJ7RYYQBhJirKXiKsa4kNsIObpbSfrCwtWXm
	C6BiRLzf67Im1mUvKytEr4ixSTDK4NfcwJ5egzM759z0h1ueZJxfvJ6VPqyZMHeF8uqcGg33LgR
	pXcY2sLlCyJu8j
X-Received: by 2002:a17:907:1611:b0:c55:9ab9:970a with SMTP id
 a640c23a62f3a-c56a36e00f7mr490712966b.16.1797615225167; Fri, 18 Dec 2026
 09:33:45 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Serhii Pylypchuk <sergiydjan@gmail.com>
Date: Fri, 18 Dec 2026 18:33:32 +0100
X-Gm-Features: Aa3M54rQzaiwO2-k-8Ssv5QBfck073uITRTr-y2FRf945uYHBKrm_HpAXNmc65A
Message-ID: <CAM6ZSYxGdWmjOnibMf6UyMrPq8oaiERO_zFPd0-L3YMA0k+Agg@mail.gmail.com>
Subject: [PATCH] drivers/usb/gadget/udc/fsl_qe_udc.c
To: Neill Kapron <nkapron@google.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

I hope this one is not a duplicate for you, the first one was rejected
(?) by being a non text only email.

ch9getstatus() allocates a USB request with GFP_KERNEL, which
qe_alloc_request() passes directly to kzalloc_obj().

However, ch9getstatus() runs in hard IRQ context with udc->lock held via
spin_lock_irqsave():

  qe_udc_irq()                     [registered via request_irq()]
    spin_lock_irqsave(&udc->lock, flags)
    -> rx_irq()
      -> qe_ep0_rx()
        -> ep0_setup_handle()
          -> setup_received_handle()
            -> ch9getstatus()
              -> qe_alloc_request(&ep->ep, GFP_KERNEL)

Allocating with GFP_KERNEL in hard IRQ context while holding a spinlock
can sleep and trigger a "sleeping function called from invalid context"
bug under memory pressure. The other IRQ-path allocations in this driver
already use GFP_ATOMIC.

Use GFP_ATOMIC instead of GFP_KERNEL.

Signed-off-by: Serhii Pylypchuk sergiydjan@gmail.com
---
Found via static analysis on mainline 93204efc9; not tested on hardware.
