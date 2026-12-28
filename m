Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467891;
	b=EWuImKwX9l5Xywd++a8s5wo3XyrTmfyzLx5ic9ypkWyEv1bzbPvS4Reml6GWytUymuQd
	 zpPTY1lJeFV+x2kISeS31OzJEI/aWBEqvBej+XSrOazMkd6nuyo0wisXMSH8eOpQk+Fdp
	 2Ccdw/R3MA4N6FUhrufxQnB8zRovU6HFCEL3xHXlYjE6dvlfI6bOEXZIAOvdnyB1RIH0I
	 tOcauJQmaD+MLBvUOAE8V0eE6sS/U1Vd7SQKqINiuSpSUdjtCiqyHnhjuPJiwb09erMN1
	 Cpa8U0XCBDM27TIOTVCYn336bc7VPDXbAYFv0nj0WFnJYc+j2k4oHPY1GAJ/zSHQ3PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vb2LdpHAqBO57dchDavYDE5wZtVj4PQi0bSCsSypgus=;
	b=DUwE5mpKM5E121YMfJFHbAvBnkJCKXGSWu9Y17fMpomKdrxsfRlCDe27soBHUDn6aJt1
	 AbDnTYOKV4e9WDZO2WHtAvdGzYOA+eYQZnt8x692cWfl/8GR0GGUOvNJlffUq66T6iV7r
	 P8FN9dNcoZ76807L2T+7CGA+xqEU6iubt5KEO1iI8wWX9NgfIUFrD2vmAkbZFg9zO1tHN
	 2lMg6JdorKKo2wF6TVem1b45KtFNgHlrXwlxlLgaAA7QFOlTGGcJyKFzhogLUzu18Pc+v
	 UY+7uEGY808oG7f4WF1LAq+OPYbOU4/2sv4tKi0Fl3zdQIM1sK7PJsJhNn57oerQcjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=vuqhyU3H;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59C9F606A6A8
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:24:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59C9F606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=vuqhyU3H
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c55ca0025c1so830906366b.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 06:24:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798467889; x=1799072689; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vb2LdpHAqBO57dchDavYDE5wZtVj4PQi0bSCsSypgus=;
        b=vuqhyU3HM5SZY0VY7b2aZ4JISz1zo2Mo/Fmx5JYq9FDWhpHwuObKvcTAd5s+rF+vqK
         dxji5mA8RCtUd/v15FjPGqHdVUkluIG+EHldL0+ZYKhv/vxwPDAKgcfa1SIx4p76uTdP
         cBe0+U8+3Jr9aqE75MykmdX0owCSjksTW1Y59OqPISVYbPVCXACTWTvnD8ljclW0QGmz
         ijfYaoXyunFPIRtfAXDqHeSdLez4dudR+mFAzvBejEDWfn9T+JnWYbpM/y8OAsk8o7qy
         nFtaHcjTg7o41TLm8HztcWkczzTHnKfGOgPzeRzmwnaCjIsE5E40J/MVsx+kS1AnYqBX
         2ygA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798467889; x=1799072689;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vb2LdpHAqBO57dchDavYDE5wZtVj4PQi0bSCsSypgus=;
        b=kX2SzXa+8Losz3glUAFzGqjBOo2gEup9ja+EfLtny1WlQWGvw/y6txQSJE1VrWx0uB
         5GAmWJLF4b1S6I2UQy9QVPprvgSs+toryZuGRLBkMC7PhQ2XXQhg7AwK8jo3b+b/bj+h
         9puLxBlmYI5RlnbmDPSzEN9oMXENf9MoEo2sRBdBZvIyUdYvhMGJlWSrj7iUz6KUcz4S
         kPoezr1u60ilkFUe+WfQ94MfIRvQwpnlpP6xQccD0jwC04ijHe4IMYp8A6Q03m2prJ/y
         AG6YUIfAT+hIX3hlpOx4mBgZh2XvB4hlxsnC8Qdb/+2CFZ/78CDywiQz+cUT/yVNfB05
         4VIw==
X-Forwarded-Encrypted: i=1; AL+hErFD6DJRkKxF0og+giQGpDugvor23yeeaxrXU5dLXMWD/chn4EYs8pMfN4gc3xTuqOHn/S5TNO7cxsBkKi0=@vger.kernel.org
X-Gm-Message-State: AB4q+uETYQEgyF41WmQi+4946oeYcDiGNELXH+dFbCaRF6qZqtzRfvD4
	w5Xt2MBnvfZotqRRk97GaT6odFCTIoQK2NitvQJBCGOutKeUk2C2uQV1Sr3k9j1Dbz/uWapw5OD
	wup5Znb2+
X-Gm-Gg: AZFdTZe4G5F2igaSOL5enQyWakH7/jQ4yncs7a46efyPIeAYCrdBn+KBSn7c2oDkKqZ
	+OvcDjwaseVtWsNWGSul7crRrK9/PgBawhbqx+cqlriWBBTJQfoa6fsQ9lyHzA0JlV6Fniucwai
	2XIA52GqgTsUaWjZcG/gdH2Nz7fs6usEscM1bxSVfIve5wtS4VCeEd5bZkqn8pR8eDeLfRjknL+
	JsMuXM+G/Z45gC0Kuh36CAPvSyr5seTfsYSxB7v0F4FEhfztpbMv4GFldDSHqkecwQUBOKfkWTN
	bIveH6hKm357lBpjGKl910W2hG9Gpn2sb+sjKAELEgFL58qIUO4xE2GNy1tWfvV2qhdI+dzK9q5
	YebjG0BvLaJEFEWuRp8ky1NaYhpLUWBf0OgL6HDCoc8KIeX/weTSipoT+8RqCsjFALMjTrjlAif
	TTrRYwdB4hTKHug3+yX7nMY8B9ECtvJaSOflb+LsblayuDz+CiN8GnwpuH2WzwdG2J7s85lTKij
	OSHwpxm9sNf1tUXAv6YcOo3z5G4ofl4hBBKxNkbf/BxjSmXzaa62vft1MP6Y0m9IbTTSiWhd7Ow
	R36uS0imfIh5YN6l78NJOR6JGN0h2A4W83tvPYo8twx9rLt4aTdJsKVjTLxHGz3FB8aJ07mhJtd
	GNiMIeMkn2kCMPZ1HcUNsTc9z4nNpBoPfjONHs+43Z3Shn/rY0buwY5TaPirPexDakw2/jmnBNS
	6LH+rVrhoXbo7/KPAw4gDkpMuKG6xMSBLrcyOnweMRTJtEKx2oUYLTK4gqOY1naGRYuwmeNyBEc
	tmFm4hm62A3EsarsVbG8brmB2TanyhHfq0E5IErXgP9qSOBSlJXaYF1oR66IwtvAh3f2K562pJA
	psRkly7lOCeQBiVhDDdOScU9c4pRnxlmhp7WbilkdN8ganlfcUvWYTYNN4CSrUg=
X-Received: by 2002:a17:907:3fa6:b0:c55:71c3:b7a5 with SMTP id a640c23a62f3a-c59ea81af16mr1354853866b.32.1798467888669;
        Mon, 28 Dec 2026 06:24:48 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff347.dip0.t-ipconnect.de. [84.175.243.71])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm5725027a12.18.2026.12.28.06.24.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:24:47 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Sanghyun Park <z2ad0nam@gmail.com>,
	Antony Antony <antony@phenome.org>,
	Xin Long <lucien.xin@gmail.com>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ipsec-next v4 2/3] xfrm: do not take a decapsulated packet for an encapsulated one
Date: Mon, 28 Dec 2026 15:24:40 +0100
Message-ID: <fd6a8d88ffa3fd810e4d8df31b6edb3ea8930e54.1798466595.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798466594.git.julius@bairaktaris.de>
References: <cover.1798466594.git.julius@bairaktaris.de>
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

A tunnel that decapsulates a packet clears skb->encapsulation and leaves
skb->inner_protocol set. When a GSO packet is then forwarded into a
tunnel mode SA with ESP offload, xfrm_output() takes it for a packet that
is still encapsulated and segments it before ESP. Each segment then goes
through the transform and the stack on its own.

Clear inner_protocol of a packet that is not encapsulated.

The bug was found by an AI code review agent and confirmed in QEMU on an
unmodified kernel with the VXLAN cases of the selftest that this series
extends, with which the fix was tested as well.

Fixes: a204aef9fd77 ("xfrm: call xfrm_output_gso when inner_protocol is set in xfrm_output")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v4: new in this series, before part of
https://lore.kernel.org/netdev/20261218102241.3268842-3-julius@bairaktaris.de/

 net/xfrm/xfrm_output.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
index 3a0e8ab44b388..2a5c3a853c8a8 100644
--- a/net/xfrm/xfrm_output.c
+++ b/net/xfrm/xfrm_output.c
@@ -812,6 +812,9 @@ int xfrm_output(struct sock *sk, struct sk_buff *skb)
 		sp->xvec[sp->len++] = x;
 		xfrm_state_hold(x);
 
+		/* A removed tunnel leaves inner_protocol set. */
+		if (!skb->encapsulation)
+			skb->inner_protocol = 0;
 		xfrm_get_inner_ipproto(skb, x);
 		skb->encapsulation = 1;
 
-- 
2.53.0

