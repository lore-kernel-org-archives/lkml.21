Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797668455;
	b=yDfcUaV0PLlr7X0LmVOXbG+2OOEANzJN1ha3wfSbVmS95dT5H23qV5a21w84s+05MoTU
	 nV9EQ73m1UXXIRCZ5Is8/Q57HY5f7nptda+eW1aHYEsaxB/Cl387ptH3Obj701yAycB+u
	 2EOOWzvDr/qJsS7vFYWYHNm06xYhQMVQg2kWOHg77lj4iMsnEQLh3CWfX5/ZzOflcZlVe
	 cZMyX/JpVryhTC6ouhssjZKLHz7krhHMb21YrUVzAXsmWW+heoOgHJdbpbGn9KjeH7pP8
	 wnYbyRMyV6Py4YgAT5urt/Dhd0sNexOorNOxYDPqbsYQGUlrRUdgbTQlMbdVHmMsjKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797668455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UsORHcCefcHqD/f1BmeQwNdinJWrkQVHtpQuIJjZmYk=;
	b=0hvF+KKUkhGj2hPHI40/UQzYrvtkhxP2r1/UHeS66UXFOjPkSvmgRgfqMcNOsR0UkQ5C
	 L49LTt6yXv7ld0xxzgWbSF4bWcSkrl18ebmdnD0uezGzSKEb/+WFK4yya7sBZCIjMYyjN
	 yJC5Tl4tgXH7Rt7T+W4R7eCQoF4qRljVliU+EFm725vR2lvm8zIjTkHseoh3cabcarmxq
	 b1UNJWSkZZ1LodMJQvPvHijMCJ6DdgXM/+cculOzuhlRW3FYG3W2fAWpjqIAqSFOzslpJ
	 atn+q3Fm8hLOiFwIPyC1jIaLWn+ko/uMJoO9nRMdDbOK4Jymw8HnTxLixF4ghHZ7tXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZlrWUKj5;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 035BB606A333
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 08:20:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 035BB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZlrWUKj5
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b9893509f3so870925a91.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 00:20:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797668454; x=1798273254; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UsORHcCefcHqD/f1BmeQwNdinJWrkQVHtpQuIJjZmYk=;
        b=ZlrWUKj54FgLgVFNJyDSYvWQbz5fZ//FF8b6CMNSImPb67St9qs7Lj03pyhc/Ln5sc
         ACWwhNHK9PX6FH7ICkVjFHOzrK6ia+0x8CER2BHYM9PecTdwlDVlrcp00ACx7Q35yG7Y
         gjB469cAMgevdWQI7p97oHaHKP7Y/6TA+gD8PGI74kxKHA/5b+EUQars4rUjSB5OzKF4
         4xu5Xg/om9UTLgEPwXVzlQBOW7p4PMYJlwfobWt3qm+WmKspFvOOZWq4jrXOFVad5aGY
         HX8k6v5453E66DnihIdfWsC40vBwSQWUBH9kvzy1YEQI7IMTGGr4EpfLy8ST/OVlQfLB
         C3wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797668454; x=1798273254;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UsORHcCefcHqD/f1BmeQwNdinJWrkQVHtpQuIJjZmYk=;
        b=F/z9CPd2WteCOeFml6H2B5/lIySXq6Gn9NblHtaM3TMvBhkPgWLlT62rlOOx8+V9gv
         9BxP7saS5vmJI+X4bEKGurRCMzpEV8mIdi0bRghsnLs8fnSqfwIXGtVb5wpz+bzX3m25
         TUCI1WOKTeFj+Iat9ofBFesnEk1qc0VK2lY1jnHIDMEx49qkxN/52GHcIejTLYB1s0Sr
         WZw3dkh9fQoHuuGIS6Xm388aEQZNOwUIGOH2wIqK5A11ngBodHPMQPar9jMG4ewPyeb7
         arG20ETdjZnqjhXot57Tw5OrWNhUyjRRSN/4NvEnAiY+bfn+f+C3mba8n1QKaqJmsNaA
         VPSQ==
X-Forwarded-Encrypted: i=1; AL+hErEatsV43cJ8MPvm/DBTeG1yhPzq/tpAM3JbKVEq2Op0bRvMvxHZbEHDVtWZ/i8xv2LMnASqRruNeORJXEc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTsSMqcp8obmy9sHsVyYXvRYOdePTquTXJffM7AGnDOabAuPFd
	9tftowq5QIM71m57S9XlOu4699dTMdpYxEZKIyDVEiV1pjrm5rFualqC
X-Gm-Gg: AZFdTZePPvfJOowTzVA7JtL5pvyHHX0xFAaUBs+ui0sb3lXUMhHhkgctB4AWQGqsriW
	BmnjhFhVHuWiHzQ1yUzovjoZIrZa+Jx4RSuQgCNBZUEB934ijRsbRr3Oa42IaxBFjzv69co787O
	WrgKrA+Dg3NMizPokVR/ptmemyHWI7T11KU7bna6J+hVna5ujfmIvTgTEC7M86SFtk9zIsoODIW
	As0HN4GgzoILLA+BD5hIhx4ncsCOZ3cSzZvPMYYPhJf1YoxEqogFKN5p0r8ZPLnY4UvHXuWcsfn
	mOTbkHKN1I1S1h6ZDXxADIjIm5uPJG0NsF/IeBX6/snuniDr+DY7jDpnxs/sT6TaG19QoRxqQ0q
	quiQQY3J8Y98srujVj9pN9UvMbpDrOwJWVBoYluJfc8/LJSf2eSN1bnZpaw0FgeghtxvK4IRy+8
	xP5QXMp+VfJwdyy/2QmtzmOVCBfWogEnPe2itWk9WKUUiHT9SzRwidTE+daQ4xA71I6fMKlvPot
	AWL24Gab212ED0XXhFswF0dXyZWiOMqz1Q4vGJMbKvko5flMcR6jDqtxKs4cxB1DNjByS6eAyK7
	kftirB8rsiCTH/M+0xILR7SQgalqwi07Fknv+aL3n9VC3cc+asegFCYIY/k8ZS7UA1rE7t+ARe6
	Iilvv
X-Received: by 2002:a05:6a20:7490:b0:428:34f8:a58 with SMTP id adf61e73a8af0-42cb3a93921mr1221343637.2.1797668454302;
        Sat, 19 Dec 2026 00:20:54 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d142a3dsm942042a12.12.2026.12.19.00.20.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 00:20:54 -0800 (PST)
From: l1za0.sec@gmail.com
To: joshwash@google.com,
	hramamurthy@google.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com
Cc: sdf@fomichev.me,
	jordanrhee@google.com,
	nktgrg@google.com,
	kees@kernel.org,
	eddiephillips@google.com,
	maolson@google.com,
	jeroendb@google.com,
	willemb@google.com,
	pkaligineedi@google.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] gve: free XSK buffer when DQO redirect fails
Date: Sat, 19 Dec 2026 16:20:30 +0800
Message-Id: <20261219082030.725312-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

A failed redirect leaves ownership of the XSK buffer with the driver.
Returning only the buffer-state descriptor leaks the UMEM frame and
eventually starves the receive queue. Free the frame on redirect failure.
Keep XDP_TX error handling unchanged because it has separate ownership
and conversion failure cleanup.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: c1fffc5d66a7 ("gve: implement DQO RX datapath and control path for AF_XDP zero-copy")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 drivers/net/ethernet/google/gve/gve_rx_dqo.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
--- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
+++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
@@ -687,8 +687,10 @@
 			goto err;
 		break;
 	case XDP_REDIRECT:
-		if (unlikely(xdp_do_redirect(priv->dev, xdp, xprog)))
+		if (unlikely(xdp_do_redirect(priv->dev, xdp, xprog))) {
+			xsk_buff_free(xdp);
 			goto err;
+		}
 		break;
 	}
 

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
