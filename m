Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321653;
	b=KUfnoKRKyHE0cVesrD9wLesKZGL15b2R1LmknFyrHVii8hSwB0hal7fmwj7UoJW+T6gM
	 QuAkLi6vZmxU5Ht6q/ZfUJV8CJ/0eAmdTcrOuB+POPYrZViC1qz74HUcgZJa7n0rjT2II
	 txi7cyFZM5bqBKplD8ShN8m0kOKU+kthym8po61HYwbI3CQZ5W9KNTiaHTe1mB6t6MrEx
	 +ZLP9oWRz3jbJzr0boEeOgvrVXp4CEQ077oPcdb+qBK/PSoAicoQ1913naD0O10g1+yUL
	 HW8CgR5GF1rl2i3DhvNoSJbEQMg0q1+S1GnY4eT/bl9BX7hrnDc9wNJK0OqeEpzN82w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=lNEQ38t3+pVWnlqfPDT3BijuBMfEUO/JQwzcP+AjGXU=;
	b=voD3jieNI1rGiZ2ocsx7LU26Kp7tJIUQBgD50ZsUnoeBA4qBkxP9/tMrBd2JrK1aBfRn
	 FB4dSQZ4w++enjSEnAzKxQgZ3gS3hdWjs4GT6l9P4JpdRl4mAg++uJCgvOyuyWBb04RE/
	 /MlTOV+8y8GnVtjCiYmWe1q9X0rsqfX5+81eUhPzF3LhHVimQG5h2MNN4lQ0aSH5RIjd4
	 E1U5hKg3iSDqpQblnb3BKACbNcesBYCdeVXdji8ctEsCWP9vGSu+fMLc8Q83MF4tvNyyl
	 L5ClHaONhBUjCdOLcnXTyMqmkWF9zsu0yXr4048G5sMlEOEFq58syIqoWJ8Hg9Uez9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wJPee5u2;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0948606A686
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:00:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0948606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wJPee5u2
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-71dff013abaso61914eaf.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:00:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797321651; x=1797926451; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lNEQ38t3+pVWnlqfPDT3BijuBMfEUO/JQwzcP+AjGXU=;
        b=wJPee5u2c4GvAJafbJXt9tjzWB0euqbchJfbve3oH/ydSzsuH4HjEcfXJREwS5JyKG
         lPNQyOmLwYVhGSv2UzOfQfLRRff7piYCcyKgO1u/qXaUJKxxzp/7tedTFCmwyEbr7r7r
         z622lpCLDKqA504hWc1SGwkC8i+FRtsMf1mAKLEZGjAlkdNj4V6Vn/0jUiETU9S/s+5u
         HLCywbdeh7WBbtDlUEoBi5c6cLCw31ZlLVpfxpqytwqi+fy1f4TyLJa+W4IG2gsM3q3B
         3sNvRLFBi6mo1NPHjf020R/eYXTOOr0gzVVNioeB9i0fr9eigGG2XJ32hf1VVznUdUTM
         7XMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321651; x=1797926451;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lNEQ38t3+pVWnlqfPDT3BijuBMfEUO/JQwzcP+AjGXU=;
        b=JCVZlIyGQGiop8B8ElRnpPym9/quicQs+t+v8G7pDhsEPvFyvWDnmKBjxb9zowxa7h
         B9yBZXfdCnoPMUtM3K/Bw0ErHfPye9bACBgYZHfuLw8QJsb6nWfdWyFr2lkJ8NUcd+df
         NOHk6gzL48F92Bwi9BKCnPlsjRas6DOMct7yqVuwoZ7wbprR0uNqpC+yUt36g9D6nmNJ
         XINJigkklVpKUg/XNYr5/YyCL5nnREwJfCkYcBSBY3HJCmDg9e4V1kY4r47NnVprZJFO
         7vy5iD+INwB5MDFwpt6iUKe0B0zyWGE0DLt1oQQggBnuFlgOgBerP9bYMvreT58Jh3eG
         J+Ww==
X-Forwarded-Encrypted: i=1; AL+hErFhElUiuPfz5u19YS6d3OVEGNf605UjqKCzOkCH/5IbG370mN8Xh6Sj5Xt+dZwU0qu+yxqdnLrmIRzh/eM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8YoIqaOIQGVOViBXukuNXua3k3QjMELn8x2bPb14bZ2+l5BJqT
	PjMfXzGmMN34sz7IRRXprELAlsG9vY9h5VYh/U45hjwq17pQ7FLjTjWF
X-Gm-Gg: AZFdTZe1mwsMBTK/FbZqeMtWi5EYobdD2sqpWtczzi1LrDEQiyraWHoY91lFQlLU5QE
	Wov2VJ7JCOtWn3KzUv8zVAieqehyrtcIJ253vwcAHHBy/dXnwedXH8jgwu6PbgfVrTlssaIyaoB
	MqU+MpCCybS5+6lwTmTWkNmRjBbky2P25VQVizEk5TEqns+riUB4NUyHTbJ7/wiHwdQZgiQCC98
	trjGsL3frwIfRBDTU4N6Af4TIgMSsz6XsN+9TTQ58Sz6PlEJiUkYcCLlFwLRhccvMiAkN3wnl6W
	vFeVqnz8dVq4ZNb65NbQxI8pnuTJIox6hJhJdgEisHoLSUjL83VsnPlYIH4636jpt8P7upe9rNa
	0eMnfxaoe920mKykk2Bm1NPfUG0daRH8lep0m3StK8xHrcKTtoez0aURT9wSZzkNJXRJg4Z+fTB
	YP/KsNVeWVcjL65ctiRPUTMuP6yL90JFKf1KkOx5jdL2jHi1FA9hwnrrDCEGoQ4vFbmhH48NMQb
	uWFfEaxPdybJme6KU0th3IdQwN6L/4vyjZg1Gpbgm5GwfMDf64PYKxeshJzsiAxK9vm8iVMSGVg
	ecHfcuPtq4v8cMNSQo2n9eqrdscuaELQ3gvWigWkolmqREd5FARZef4rQghVn5D4aQ51RgjijsD
	Sqb6dob9k1Nceo/6WJAAzqMSB5FojHibAr1PgWknqMbOOcI2ypB8NEZDPzEvhtFR1JIguEyHRea
	5qTeNHxbLgoEF8MfOJSYNxk44e3oYl5Obb4qupPkee80zWj7kGCSgnOMdBEXUrOg0+jy7rJwIZy
	Cw+nA==
X-Received: by 2002:a05:6820:16a4:b0:71c:2189:a83 with SMTP id 006d021491bc7-71c62364c0dmr8461962eaf.31.1797321651380;
        Tue, 15 Dec 2026 00:00:51 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa2d0271sm1076671eaf.9.2026.12.15.00.00.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:00:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 01:00:32 -0700
Subject: [PATCH 07/16] serial: 8250: account for partial receive DMA
 delivery to TTY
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
Message-Id: <20261215-submit-serial-8250-fixes-v1-v1-7-3bdc9adf25a1@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>
X-Mailer: b4 0.17-dev

tty_insert_flip_string() can accept fewer bytes than requested when the
flip buffer cannot grow. The DMA receive path advances past the entire
range regardless, but does not record that some bytes were dropped.

Increase buf_overrun by the number of bytes the flip buffer rejected, as
the PIO receive path does for each failed character insertion. Keep rx
accounting for bytes received from hardware and do not retry data after
the DMA buffer has been released.

Fixes: 9ee4b83e51f7 ("serial: 8250: Add support for dmaengine")
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dma.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 1da605cc8601..aadae19f6c1a 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -44,7 +44,7 @@ static void __dma_rx_complete(struct uart_8250_port *p)
 	struct tty_port		*tty_port = &p->port.state->port;
 	struct dma_tx_state	state;
 	enum dma_status		dma_status;
-	int			count;
+	int			count, copied;
 
 	/*
 	 * New DMA Rx can be started during the completion handler before it
@@ -57,7 +57,8 @@ static void __dma_rx_complete(struct uart_8250_port *p)
 
 	count = dma->rx_size - state.residue;
 
-	tty_insert_flip_string(tty_port, dma->rx_buf, count);
+	copied = tty_insert_flip_string(tty_port, dma->rx_buf, count);
+	p->port.icount.buf_overrun += count - copied;
 	p->port.icount.rx += count;
 	dma->rx_running = 0;
 

-- 
2.53.0

