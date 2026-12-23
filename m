Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996741;
	b=yT6ncffjIhxAKe7QtK4YcQtrwFtKQACO3JRcsRcBMNpp74f2nLp+2HHnzYv/INvfnbuw
	 VazNo1nEOS3yw8eehlGjn+xRwzVBkxWSdwrkBwS9fN8BALkhrPeKFbDaOzKodYfG/Jn+K
	 vN/nD1R63XJyN0Fh62dNHYr84USOj72sbPNLkNmpp7EYtv78UXd8D6OnSGAvprMI3ALVQ
	 tKvtspJg6/m7QqTBIV6imzM25eu/vZgSP4W3H1dntAKAR0psnJTt2pgOpBBL9LZKTSZuo
	 /wr8pvIj1FNg7LAqT0xc7erhlCt3U1pIky+60O4IiqgXHDxv1dAZRDn2pg02H3+nGfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=OCcfl+ucjNubNBBg3mPnWAzvbFjq8TO40nd+L2W8N1M=;
	b=gj/yecGVUyFyjt4UDaleUzr/8FrFpTSTSP8DLDTMo/jpi3sfjis8n705SqnNWsqrhe2f
	 6DtQYBKgqUS5Nj/rkMI6Ssl1CZcB8uY2QHv3xDBr0PqB+O5PTpsWvrILmIJjFb8sAlovx
	 PRSTiHRWs/nWDQYZw5PCCdU2mMBbqqGjzeCsB8WVH3M4/my450Y1OFvMpjPqzMUgfdwr8
	 wo6kqe89Tgi+ulHyewOGu54Rym2WhsuHl7Or6+cXAEay+J+4hq4O/f5FqzvU+5ypSHG+G
	 yAdu/817aE74ZMgrPQKy6EP/wvk5lFCOWfpCKVlcS3lB8lXmrsoYp/cLQlcA5EIu7sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N98hAmUS;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B361560A3817
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:32:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B361560A3817
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N98hAmUS
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-865be8e64d5so915077a34.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:32:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996740; x=1798601540; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OCcfl+ucjNubNBBg3mPnWAzvbFjq8TO40nd+L2W8N1M=;
        b=N98hAmUSah0MOnH2rS4O7WetvEgx4OlcImcCB7fDOj7y8hOZtUxWw+V8ZpsRlkyCfs
         7zVv23mY2qM8OaJmJlw4EPxrP1MvrqJcQgpUad/9P5HXw8ByxoRXd4Pe+dJiKHrtnEJA
         LRMY/Hcf0B4n95gojxXdRrq4ye9MaQMYEITgJQ0fYN1RhPeFjBF1yZpzbjXpF6TFTl+j
         zs0/oZZBFYQgto/vcQSP7tZYBYd8hQ7QsFIg5nWfG0ko3STVmakaeWDdVz94kcKRq3/9
         GVJMijRBwm9R2x06chxPRAMAMcZQC4LtbmkGW8hfUBiFlCCC0QLferszPPiwbZuCN46i
         MtxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996740; x=1798601540;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OCcfl+ucjNubNBBg3mPnWAzvbFjq8TO40nd+L2W8N1M=;
        b=snbNG9Uj2xzW5eiim1E8+u/nfBc6J5E1p+nB146qgeUGBT0UTSpLV0mAqM2GFI/C2s
         kn9Vpx5zLIAEUrf1yktCOknqlCa2RyeemU/UhIn3tXBdJRs5c3qJ+V5dBgvqeyR9NTxS
         n4pvjGKKEi9fxYvf7DCHA/khuzRruZmLIMfoSijsrvbHTwJCByf9V+hdQs+npMBFfraB
         OsthaWsHtDr9p3KRSLGPRXJ36FND5kXWwIo7Z0br+V7vVlcW9L0bUp25dzYyG0nz3bhn
         Cb9kxpK7eDgZh3Eb1zA8Cm8MH3UN8QqlDzgF/z9j7Lq2D45PMlSfM5IJ0wdvruGP8enL
         qLmQ==
X-Forwarded-Encrypted: i=1; AL+hErG4ANLp2E3HTXq2BQZyjewsFoqHKkl85CVApv10sRL8IxCtvyY8DAqfwKvzEv5kBJX7BAOd9rKTEcYw4SE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFaofDv9w58qRq1oSJPPYmm+uaQ4m9r8PCvdr3/nkYTd/oxy8Up
	BtzH1RfM4YNE+vthgDQVJ6YpkYX0oWiOSIMio8DzpyaS5Rw/kgAqFTsiVLVsQUL37Q4=
X-Gm-Gg: AZFdTZejOy369GlkXHqhlNImZ2Vtmz+81RylU9ZxkHKLFIQb5diqlbsr984xl49nOB8
	hoLd3sCH1vISk2z9Dm4eAQUTyYKuxSz2QKbHg43JbfZE7PdsOgoNx7oNReg+7rRyiyg1m6GGpTY
	CU9zTY0vC3BqSK678oZifKJ/NgVfbENLvJodiGp6mBcNmf4M2HCaKuhiwQl8gVmaY5pHvLKFPgR
	0OF3VtBsOJid4+5JsgVP2gH8+IcyB3z/urzCXBgd7fNNMSJHJQ62+0N9ZvsvALykuyTbG5tLaVN
	PufSYCb7hHy1T1WuG+WP1vxaB3cyhMas5NF3ZX/ybl22RBSimw/E/LCEggbVuEmnKrdL0AqoG2a
	9VLobllU+Td49D/w/8Y2XnzYiKzI1pGixt4jK1UiMeGlnf6R7WQXsFwN1RSFngaX6VH3XusPF9C
	5EDOBm/bI0P9ZjvOYquLgmU5IRIgubL+Fc/RXkijlxdiC5eDYC2J++asywms6wHbyCFphJC34QU
	DJjWilJW6V33XRffDcwCHr2c0C6yIXwiyUa5WQ65vQzqXVvMNqAiswpgLZNRgfjO48/kr100ueE
	GpvPNG+VfRQh8vJ8PtsrCs9GrYDPvps3yfhfX9TviysReWhzU5Eg1Wnu1FudL5uecgiR4cU+7lV
	o6Kg/kTI/5nFXDsK+XbOZzU7+1whJFMvnWsVzjlmzBYZgThH4hZZM6lCCE8HDrVUyvzlwbOK9mi
	BiBI8jlyTrP3ITmuYk6fo0jyLI8BUEREIgZSygXC37m1fipOtDIeyvEDZPWpEIPzp6LPmfSDfoW
	wVNFcyodjzj5RnnvUjXY1/L
X-Received: by 2002:a05:6830:925:b0:866:6be3:9d08 with SMTP id 46e09a7af769-8668405b124mr3333152a34.27.1797996739731;
        Tue, 22 Dec 2026 19:32:19 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm12978470a34.4.2026.12.22.19.32.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:32:19 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 22 Dec 2026 20:31:51 -0700
Subject: [PATCH v19 09/26] serial: zs: serialize modem status updates with
 the port lock
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-submit-serial-8250-dma-cancel-v1-v19-9-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 "Maciej W. Rozycki" <macro@orcam.me.uk>
X-Mailer: b4 0.17-dev

Calling uart_handle_cts_change() without the port lock lets a modem
status interrupt race with writes and termios changes and restart TX
using stale flow-control state.

Snapshot the changed modem levels under the SCC lock, release it and
report DCD/CTS changes under the UART port lock.

Fixes: 8b4a40809e53 ("zs: move to the serial subsystem")
Cc: "Maciej W. Rozycki" <macro@orcam.me.uk>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/zs.c | 32 ++++++++++++++++----------------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/drivers/tty/serial/zs.c b/drivers/tty/serial/zs.c
index 8f92b4129a38..7ac694a3ae50 100644
--- a/drivers/tty/serial/zs.c
+++ b/drivers/tty/serial/zs.c
@@ -647,7 +647,7 @@ static void zs_status_handle(struct zs_port *zport, struct zs_port *zport_a)
 {
 	struct uart_port *uport = &zport->port;
 	struct zs_scc *scc = zport->scc;
-	unsigned int delta;
+	unsigned int delta, mctrl;
 	u8 status, brk;
 
 	spin_lock(&scc->zlock);
@@ -668,23 +668,23 @@ static void zs_status_handle(struct zs_port *zport, struct zs_port *zport_a)
 		zport->brk = brk;
 	}
 
-	if (zport != zport_a) {
-		delta = zs_raw_xor_mctrl(zport);
+	delta = zport != zport_a ? zs_raw_xor_mctrl(zport) : 0;
+	if (delta) {
+		mctrl = zport->mctrl;
 		spin_unlock(&scc->zlock);
 
-		if (delta & TIOCM_CTS)
-			uart_handle_cts_change(uport,
-					       zport->mctrl & TIOCM_CTS);
-		if (delta & TIOCM_CAR)
-			uart_handle_dcd_change(uport,
-					       zport->mctrl & TIOCM_CAR);
-		if (delta & TIOCM_RNG)
-			uport->icount.rng++;
-		if (delta & TIOCM_DSR)
-			uport->icount.dsr++;
-
-		if (delta)
-			wake_up_interruptible(&uport->state->port.delta_msr_wait);
+		scoped_guard(uart_port_lock, uport) {
+			if (delta & TIOCM_CTS)
+				uart_handle_cts_change(uport, mctrl & TIOCM_CTS);
+			if (delta & TIOCM_CAR)
+				uart_handle_dcd_change(uport, mctrl & TIOCM_CAR);
+			if (delta & TIOCM_RNG)
+				uport->icount.rng++;
+			if (delta & TIOCM_DSR)
+				uport->icount.dsr++;
+		}
+
+		wake_up_interruptible(&uport->state->port.delta_msr_wait);
 
 		spin_lock(&scc->zlock);
 	}

-- 
2.53.0

