Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033559;
	b=XbR6GosUQwLHhSLi0e8oEhmb9BDMmWVB75ACpYnG5pBjMFPtKE5TeYshYvwfeCEHJs2s
	 TFQjxNkOkZa+JaCOVRPI2HQWaRJZuccdw3+S1kPCqbp0RAtYValiG+D2e3RfTdARvhuyA
	 nDUWQ/x2Ta7zLQ1JCoIoc4WBhffErfEUF0KOwGJz6hQXOU/ewEXzkHNOuSiJzlUYXL3Zu
	 V1Ff3biHG89n7zyNDS0mPGeqSrlkwvnhqfpRJBzvwOPN9l0WfCsxcoHtugswTYcQIU0YX
	 gr9Zamc38bl0txnOuiXFdQhoCsUnFb0jMHRmgj5Tgv6tDUYdodhP+n4mdXoXIiIWJqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mV0aPCCs38LQqZAiNU5TqQrzt71oCPCclp+tZQWg8Ug=;
	b=qp/c1UqKzLXYpAohEAiuDaPcNE9Z57qM4l7GDFXidRoSExZUe/WymaxZjZd8dxfqvUA0
	 zGHbI3k9XMaYlNkBCAbCIYvTEMThUru5SB1BMOclCjgy0gA6X+cktYdrYeYXZxVJwcz45
	 GnvV3MU/hcJySSgzjiHlg8R9u+4cHXDb1M4w/svJPd2qvPIVDTo/y4vJM4cM3b01wDRfu
	 /YFJq7qkv2KEt0ILTUfPZrTzfg/H5KpT1JwFP8godRbn0MDZz7yif22kJ5m/h+oakoZvc
	 OHpOg8K1eFOeQdaU/d34Y7tr4f18BoYr5DNP/9sN/EiYe87/6hTjmVbjtJwbg+Xs1OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=SNk28xZx;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0F4F606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:12:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0F4F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=SNk28xZx
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3ae6b4c669fso8541638a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:12:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796033558; x=1796638358; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mV0aPCCs38LQqZAiNU5TqQrzt71oCPCclp+tZQWg8Ug=;
        b=SNk28xZxQhKRCfM6VXeGlHoVA254hilgrMk1Vh9loWdrpwwzdt8+5Xv0qTGzBeFsRv
         Ew188w4VdLlFmVDmJe4QDbqPd0v6GyqDGMfHWfTPdrbTVRv6eugQX+xvUVkHqMLnAMRk
         iBNH3yayoM7pD5LhB4mpnVKM8576159crBeY0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033558; x=1796638358;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mV0aPCCs38LQqZAiNU5TqQrzt71oCPCclp+tZQWg8Ug=;
        b=fqVQk7EfmmNAaxh4CO9dmLVw1IdBFn+kPUlPNkJN8z7RWTN182YVuYtxy0LrZyFhcN
         YjR2oRoo+WLOvGIxlsZqWkoOgRPjAlQpElSLa5fTNr6I7hTLF+oouJq5M6FlsMOaABCY
         pIAILxh6Rie4LB4lD6P5uiJJ8q8xuyxOyYfiewLpL7cg6OejQKMVtvyyVIRudrCK+YrU
         bjx7HCSbAqc7PrBHTqPg1X2DcibKHJFGVbIfDLrKMqTDeGYel41E7gNcXfgkJ5KVhT/O
         6zvmVYoI4OvMvPa3UMbzeXQPtlVbaSl3k7HQsq6SyxU4IDb3uuCIDvOcn8UEkDlIKesp
         wFCg==
X-Forwarded-Encrypted: i=1; AL+hErFvsf5vYQZiljTvMlt66myLchNqA4J3OsLvsF/VSmlLh7zaNDzbgEaQywdVsqEFh4n9oQCVoKZI5wAzPGE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9JAB95SODkvniQP0QoyX0EzjYlqdwanLPmaHKHUL0GyduFjbUD
	clERlSw5NP4aa0LL8z8avhvZc5Fn9bAlpNG4pDy1+TfAHsTOt7H/qVRkXkBr7oZ7JCkPCBag9ir
	wAg5YQIA=
X-Gm-Gg: AZFdTZc0ocv1akn9CMyZWuxum0nJzFnbDY5r4cWuClueYygQTLIbCMM9i9EGzsnh6cH
	v0Oa2gBTM0CUiUqdnPDV1jmuiypMg9A2XQZF6s5gh1Vc0NmjzAb02H/kH0mOG3OrcuBHipeGb8q
	cNvgikEnoSypowhF6DjbTMur/MNq3uFrRoPnSzRowT1Y0J1S1jjD3zNFIXQKq6mludIAs+sioc3
	9fHs8zRHAhU8itAjznmq+T+BjwDJNmJA6sO/AHZzit1RzSHXqXebiwwImpULpXdg+80lSEU+Odo
	/MEnky7WU9wyk12ywt0m+vGwTjqq6Ia5oubADPIJe0w9EiLRBvy4CDWI+BqtPWKrJ+VOMxooCd3
	e5Undx/Ww+lBZ5H/9t8aDWdqsLIjUououhkCBHj1jkZaXisab3wJLL6YOFKLrr1GDXty9voH3yQ
	gLcyAahK1JTpuxaN7NzPviMjHV3P7iK+oLIq86tBhjXTBYEBY/2r/gNd28JfybRGBX++kjeqZjB
	ooZLC6gs5MNdaRQCxFBhU/bMAtaPDvXYwoazB22/dyggvywFp9nwBWM7cm89156Xz10+dnGQm3S
	Guclmxx1pAV/6+VwqgrZmkSupVI5egXnx0Lk2ozs5OYck92Qtohb7CI97rfjQ7tDAF63PcEtOsc
	SSh+pRVtgUPBt43P56MBWhjV6n0jCcpPaIAZU7fDGUyAYrtS7E86HuBmC/ZuW/JJOrOE1Hwdwff
	5kdlVX125m8w==
X-Received: by 2002:a17:90b:380f:b0:3b1:bd6d:fcc2 with SMTP id 98e67ed59e1d1-3b41c97c88cmr21257515a91.40.1796033558074;
        Mon, 30 Nov 2026 02:12:38 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5210be133sm20350821a91.11.2026.11.30.02.12.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:12:37 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Robin van der Gracht <robin@protonic.nl>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	linux-can@vger.kernel.org
Cc: kernel@pengutronix.de,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH can v5] can: j1939: do not pass a NULL skb to the socket layer
Date: Mon, 30 Nov 2026 15:42:32 +0530
Message-Id: <20261130101232.2464732-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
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

Check for a NULL skb in j1939_session_completed() and end the session
with EPROTO, so that sockets reading the error queue get an RX abort.
Print a rate-limited warning, because a peer can cause the missing skb.

A peer can send an ETP DPO at or beyond the end of the message.  When
the session completes after that, j1939_session_completed() finds no
skb and passes NULL to j1939_sk_recv(), which dereferences it.  The
dereference happens in the receive softirq, so it is fatal:

  BUG: KASAN: null-ptr-deref in j1939_sk_recv+0xd4/0x3c0
  Read of size 8 at addr 0000000000000018 by task repro/9528
   <IRQ>
   j1939_sk_recv+0xd4/0x3c0
   j1939_xtp_rx_eoma+0x207/0x300
   j1939_tp_recv+0x64c/0xa10
   j1939_can_recv+0x51a/0x640
   can_receive+0x19e/0x2a0
   __netif_receive_skb+0x120/0x270
   process_backlog+0x427/0xd50
   net_rx_action+0x3f7/0x870
   handle_softirqs+0x1e5/0x6a0
   </IRQ>
   netif_rx+0x89/0xa0
   can_send+0x71f/0x7e0
   raw_sendmsg+0x9ed/0xab0
  Kernel panic - not syncing: Fatal exception in interrupt

This is only a mitigation, and it leaves the transport protocol alone
on purpose.  The DPO is still not checked when it arrives, and no abort
frame is sent to the peer.  Those checks need further changes in the
session code, so they follow as their own patch once this one is in.

Found by AI-driven fuzzing built on top of syzkaller; the analysis was
then checked by hand against the code.  Measured on current net.git main
with KASAN and kasan_multi_shot=1, over one vcan pair, with the same
reproducer each time: without this patch the report above and the panic;
with it no report and no panic, and the new warning fires once per round
of the reproducer, so the path is still being reached and is now handled.

Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
Suggested-by: Oleksij Rempel <o.rempel@pengutronix.de>
Acked-by: Oleksij Rempel <o.rempel@pengutronix.de>
Cc: stable@vger.kernel.org
Co-developed-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---

This is 1/2 of the v4 series resent on its own, as asked, with the "can"
subject prefix.  The DPO range check that was 2/2 there will follow as its
own patch once this one lands; it does not apply without this one.

Changes in v5:
 - sent on its own instead of as 1/2 of a series, as asked
 - [PATCH can] rather than [PATCH net], as asked
 - Oleksij's Acked-by added; the paragraph about the protocol fix now says
   it follows after this patch rather than alongside it
 - no other change: the hunk is byte-for-byte v4's 1/2

v4 series: https://lore.kernel.org/all/20261130033422.2143435-1-piyus@iiitd.ac.in/
v4 1/2:    https://lore.kernel.org/all/20261130033422.2143435-2-piyus@iiitd.ac.in/
v3:        https://lore.kernel.org/all/20261124181757.638280-1-piyus@iiitd.ac.in/

 net/can/j1939/transport.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
index 8fcfd13e5e6f..fa30273df326 100644
--- a/net/can/j1939/transport.c
+++ b/net/can/j1939/transport.c
@@ -1243,9 +1243,17 @@ static void j1939_session_completed(struct j1939_session *session)
 
 	if (!session->transmission) {
 		se_skb = j1939_session_skb_get(session);
-		/* distribute among j1939 receivers */
-		j1939_sk_recv(session->priv, se_skb);
-		consume_skb(se_skb);
+		if (!se_skb) {
+			if (net_ratelimit())
+				netdev_warn(session->priv->ndev,
+					    "%s: 0x%p: no skb found for completed session\n",
+					    __func__, session);
+			session->err = EPROTO;
+		} else {
+			/* distribute among j1939 receivers */
+			j1939_sk_recv(session->priv, se_skb);
+			consume_skb(se_skb);
+		}
 	}
 
 	j1939_session_deactivate_activate_next(session);

base-commit: 9437ee8b6cf607e883b36e44bd755968daaebd48
-- 
2.34.1

