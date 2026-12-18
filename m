Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596326;
	b=Zp/LFi6+UWKWIOH4Mat+XWMyQXKsc5lxBtM1pPdfQugal9JBbSsicJiAZyWG3K29iWML
	 pg0+3C3zEgMF7CwX9JfY5DBHKQcsRXaa5AW51QD5+IPACo9UUA1WlC1ctru6V2JJQ4k7v
	 e95ldG8yB+X/b1mGgQIMgQWLEKh79LYjVCjVwNbuYN+34eOEgkaMQj2KqsyCsPdK2+Uwx
	 a3KbTAG4O9qnwIX3kJ7Y6AOq9CydS24FGpyxnTt7qNJ1LkoF0hQzUmSxyUR7AhQ9MWRrh
	 3MRVkSvoml/N9KiXX9/HzcWfH4qQtScZfGPBHL/BdCQ3+J33IH5tUP8qoH9/YiZu3xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=U6+EYPmTVUyDluwDyDWb2iyHeZ/J8A+4/5aimZaWRA8=;
	b=iY1e9qTfcWE66BQHNzU4vgEiZgwxlJDFaPFNYgbcSaoBzq3ABPvPVlnLpD0wX5vO/UTJ
	 rl8/RInx6mpa+1wsmKUzlqPhqWbt8bv+NIjCn+X8MVov9RvsDQsC1vWcCyNLvtkwch+Mw
	 aA49g4ZVAGHxnZAnJ0C3Da8LiFumSpdbizYdDIcWoOQJ6Ja6mfymiyHSbk3OXAPLsNZy5
	 YCLstjaJUIdok9VHlRMohnppJVoLtdOH3iSfGbF0nyRznmszdmCl5r0k8mYkWLOrDeTZ3
	 Y/KKHyQQlmhN/jBL1/mEoeLQA31fO0d2fvu1gNgHbx2fgfYMz8s0Q+E3wRmrdTHjs5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jT3EfLq8;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6557F606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:18:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6557F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jT3EfLq8
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so1510299f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:18:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797596325; x=1798201125; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=U6+EYPmTVUyDluwDyDWb2iyHeZ/J8A+4/5aimZaWRA8=;
        b=jT3EfLq81/F6BkqReSrfQ516w1Fwn/bWOthsvrhscEyMcW3H0sWZg/CVOkjT2aKtW/
         wlsPLu2qpKiwpVvvLYDPIXSXt8KzdfQ571TMI8jwKMAogMMfHReqJDGeWobr5JckFltx
         VJRvQT8zKYGTIWUjZZ+ez5aJmHPEwUkLrkcHgasDKcQk4Pg/IddQYeniT/JnDA8mbaMD
         mZw3O9cwoD5PIMwVnp3AVu9qu3ICPLMXir309mP10reTC8wRuBjElfOppj53GAXEa9Np
         AcqCIf5gUUshLzwjwTBIC42CTNWiDKIXLnvIwHbfcx/d3qV2/I4vqxutjYu8jrgQ372b
         M4KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596325; x=1798201125;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U6+EYPmTVUyDluwDyDWb2iyHeZ/J8A+4/5aimZaWRA8=;
        b=Y+cQCFJ6foyTyNUu/H0K20EQm5xn02SDsgBN8i8y8BwyJxvFsogBD3Tpfw4GUhRiUZ
         FV+wPj4fNXVEZ6xXtnnEUSC3h3xlifUXfCjfsDnWcKB6M34AeGy4G7+rkBsJthSv8I3+
         jYqQoLhyEEiRlMj3dkRahy6LqrO7rc4I3ELBUz6T814Tz9Toi17zjETB21BPLPzaCNWu
         aXDIOrHzAPa/g5z8a2SvKwr/9yKvcVTDHyUr7Uvv6vt5eMLyilLYt45cJWCvgNVnPDc2
         4lEJd8X+sf2FoiQOQF/l/54u/laJ0l3lTG5nrUmSYhcCh3blsJTmRCS5ZxE21SyXXbWA
         Tw1A==
X-Forwarded-Encrypted: i=1; AL+hErGHZcfEOWSZDYgd231MpWsv/B8zj3TZjgm2zsQJJ36TIMn85tRSjxRrqRi/AQH6ldShFr5fGtKUnWFUsf4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHB4/C3bUF2hVEO6nwrO5w5KvEj0DUVwEC7XB96Cgxofgr7Kh+
	x9eYts+47tjiJdrMizqrPeqnRVZaD6RuHL501PAi1yzipT97k1ryTcC0
X-Gm-Gg: AZFdTZfb8ssrCDsNzmmFFxah74EHMuKfKH7qC2Np7Rlc9F0nb5labjVdVhK5Dm9FkdA
	hBuR2rFwL+gDKihBmks7jZTk4VUBs395vxP6xe/8uMzzNcb8jnPTxlK8ofFhhpfoAR+fO4dHzVk
	89ItL4IRTUrd5vNxPPb7oPFtaylbQKOrBJPJdlP6bkJjkXuHb65rF+s9BZI5YOfHAlD1GvayBPJ
	IsxFcib9zCbZPX1hAGN04zHKvrBCM5avV8zdY4rvGLcp1xTC9I9EOsOxHGV2N8q5tBdbQj5Q8GR
	ACJ3BtB+foMbR7wqRYiGAFkAo5ioHAHeFJ701X/R3CpT80cUMqNxVGSRt/JdD7AJ88mFYmC6/QN
	dOSe7g0F0/AjrYNmD0lsynYz2LMI0nIvVw70iGVaw6eYydBmCzSv1MwJT770yIUvaqOhyD8amnf
	pwA8lSu1liMvEcDX9bBT5V3jBqnTRj0GCJHeWbeay1fqx3VhCVEDRUtZQ0rXYgnVG91mOgQZvE1
	OcxiN1Ss/8kfhnIt9TqPIDtTvqwDBdBEgE3Q88/AgiWmcblWgn6JWpwBuH267WTcgO+RCMt+nN7
	DfW0AhkYgC1eQFOl7/xu9sruoEcgjV1xWkDKx6RKGWkvVCM5q4Q2FHKphy14d1s=
X-Received: by 2002:a5d:5f88:0:b0:4e4:93e9:6bbe with SMTP id ffacd0b85a97d-4ec2001aa02mr10115353f8f.33.1797596324635;
        Fri, 18 Dec 2026 04:18:44 -0800 (PST)
Received: from fedora ([5.131.7.59])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm19502399f8f.58.2026.12.18.04.18.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:18:44 -0800 (PST)
From: Petr Vaganov <petrvaganoff@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	ipsec@lists.linux.dev,
	netdev@vger.kernel.org
Cc: Petr Vaganov <petrvaganoff@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Christian Hopps <chopps@labn.net>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] xfrm: reject IPTFS SA creation when xfrm_iptfs module is unavailable
Date: Fri, 18 Dec 2026 19:18:33 +0700
Message-ID: <20261218121834.157491-1-petrvaganoff@gmail.com>
X-Mailer: git-send-email 2.56.1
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

__xfrm_init_state() silently succeeds when XFRM_MODE_IPTFS is requested
but the xfrm_iptfs module cannot be loaded, leaving x->mode_cbs as NULL.
Subsequently, xfrm_state_mtu() triggers WARN_ON_ONCE(1) in its default
branch when processing an IPTFS SA during bundle creation:

  WARNING: CPU: 0 PID: 61268 at net/xfrm/xfrm_state.c:3362 xfrm_state_mtu+0x513/0x6d0
  Call Trace:
   xfrm_init_pmtu net/xfrm/xfrm_policy.c:4018 [inline]
   xfrm_bundle_create net/xfrm/xfrm_policy.c:2785 [inline]
   xfrm_resolve_and_create_bundle+0x4e59/0x5e20
   xfrm_bundle_lookup net/xfrm/xfrm_policy.c:3114 [inline]
   xfrm_lookup_with_ifid+0xe78/0x4820
   xfrm_lookup net/xfrm/xfrm_policy.c:3344 [inline]
   xfrm_lookup_route+0x63/0x350
   ip_route_output_flow+0x239/0x2e0
   udp_sendmsg+0x2557/0x30a0

Return -EPROTONOSUPPORT early in __xfrm_init_state() to prevent creating
an SA in an inconsistent state.

Found by fuzzing with Syzkaller.

Fixes: 7ac64f4598b4 ("xfrm: add mode_cbs module functionality")
Cc: stable@vger.kernel.org
Signed-off-by: Petr Vaganov <petrvaganoff@gmail.com>
---
 net/xfrm/xfrm_state.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/xfrm/xfrm_state.c b/net/xfrm/xfrm_state.c
index d7b00be32203..4f015d413417 100644
--- a/net/xfrm/xfrm_state.c
+++ b/net/xfrm/xfrm_state.c
@@ -3467,6 +3467,9 @@ int __xfrm_init_state(struct xfrm_state *x, struct netlink_ext_ack *extack)
 		module_put(x->mode_cbs->owner);
 		if (err && !x->mode_data)
 			x->mode_cbs = NULL;
+	} else if (x->props.mode == XFRM_MODE_IPTFS) {
+		NL_SET_ERR_MSG(extack, "IPTFS mode requires xfrm_iptfs module");
+		err = -EPROTONOSUPPORT;
 	}
 error:
 	return err;
-- 
2.56.1

