Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798379074;
	b=KPf1FhWFnY2Zhh1IOZPSrUFC6JtgZ5LAA1u7yvxjs/L3br3iJYFONCChx1Fg182z3AHY
	 MfQEuF7ghzP8pJDx6Ri1VOORPazaBub9ToCr737PVNoYRbrL4SeMHDmmM4aE+3yqltt71
	 mru58Xz+vX3LxyvKu13fSF/UXM6cxUfvfdf8BfwGkEAaPwSBJylG8IF6xpeyOb5hwFhyo
	 HptrfFu5oqV7/y6GmI7SjuGjJXCw9HNp1hAT1T8XWBtq2g1T8ktiudzn4JstIMx93f//z
	 IFGDOqcvZVt4adbOc8xPWKNQNkw31FZr8fnrOi6fgko2dq3fmjVvV20bT2DyYW8oheA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798379074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qqFqGvqzFncJ1ObQEOKoQeEHOhuy73SYkc1JWaDK21E=;
	b=LF51RFlFTN/GfgNqfs3ASoGj31UakzzEGNXxlnInRU5BlYyWqdEzm6M/g3edloqF0T1p
	 9j6PKeHWj1Z+UuDCgpLGy6C2VoHxNcDJiVN4at9DpG0CoYS6Rv8OJDeTuFsLc1oU9lUEG
	 Jp/46+Rp6oABoQ9QKzDzNK0P/xQP32FsJ/DyzrAAnCl+7QMrGWRcbMBoTun6O2qlEjJaB
	 30ZoWrSm/r7nP5C/LUPtWYgnghu2r3GPpJuBecgtpI158gwI4n7N3b2zI8/n8BtMJi2Pg
	 A+RQWLgC2YSovVD6CdUxDbvxpa5AmOxutWANYEUOJLMM8a/FjG13vBj1ECYR8llqxsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=emU01fsM;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F266606A326
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 13:44:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F266606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=emU01fsM
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so2731682a91.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 05:44:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798379073; x=1798983873; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qqFqGvqzFncJ1ObQEOKoQeEHOhuy73SYkc1JWaDK21E=;
        b=emU01fsMFbypOq02gxs332tLSUPrXmtUeYHKUQWVp0z1OiBpHSrXYeqEVc/vmgz5VA
         AKhVoDmE4Peqk7dObu6AJjPn2DqUkYkWuXmmG1MeSFuV6SFzjxAVRQ04VsdCP+FakASU
         yiIq1Hk1Q9IrobrBKKEDVHSUqAUn4No0Jpg/RSdRlfsKyGspGFrsz0/x+CbfV97DTwi6
         3M5l94hX6FePb14vLOOLhHlE1dW5h76Kz3hYGFzleZoWCmigTx5HYocznjthB5VEJ6No
         0J4i/jRG1IjKzlCsUERwUY67KtY1Rdoj+GviP0q35lUyKcd8DCu4V1UJyHM+0m/DSCEV
         Cq3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798379073; x=1798983873;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qqFqGvqzFncJ1ObQEOKoQeEHOhuy73SYkc1JWaDK21E=;
        b=0mQuK4kYRfej4fB1xzdFYL+CMDT6PrClEQOM4UF3pFCrsbqwOUka/6zkey8JAziq1z
         cv/El6R9Joy+86R93i4FXE/9McD0VOCRo2g8LRntp4gsi/770iXr3UdFzfYghcibw066
         Pwl/NKIFf1dcb9lWwrk85ohjuXr4se5tpcudOAO8r20OvOLlvMHTNvz7hIqkj/3zQN2v
         9pfGW6eT4JzWhBu0bJG1KgEY6xSFy9Ibur8nW2bL0p/92zvhLI3fFLW3KOKxSCX3LxAP
         D67DIZysbbTNKXBJiZHcvZV7cmjqKez7XOjAY7IqI+L94pvmiH0XhponHeQKbfNUrltE
         S/Yw==
X-Forwarded-Encrypted: i=1; AL+hErH1S2Grsy0x4oJjFJ2qLnpVw82+4wfABnmODs1CFIoAC4Vk44ksI8V1qH+NL2IaJuzGziZjKVtVXlwakuk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGA02FrvV8PYPf1P8s4ycLsUSYO9HIvbq7e2hhy0ryrnpxNlvjV
	vkDBOdRfHgnwcy+YvsRkv3/OJ9dQ/SL++9865JhO9h1+gLAdAieYDllb
X-Gm-Gg: AZFdTZeS70K9zLKO8UZzz+hp6kqOzs1Hj3H6iJnx6Q+7izhUzkDnFUXsZLU4fpxHo2F
	l8iFVszi2Y3U37E6QNrUbJkoLJnSwTVsetbpvEqr2LkWG2VCiNnbGvHfjvZjEbblmgQlKTy8Qrc
	2OzD6J4sV6ijuvmY1F1eAq/I93YtzV5PZUufK/yRqi9/ZgTeE7BrAGgLQLuXQFVMvB1XlkTt5F9
	T4Tm94F2aul6RxLR7AjelVBXmJQKnBJxnoTDk7oPxSR8nOeWCtizueeI5lJOSJktvOGRlrGeZdv
	gtDrDLJ86DAqIbDXsCsoSxoPrVnim4a5z8K1Gb6h/H2kak6tTxxjOE/mflbPqFB53OW+zyKCFDA
	FB3oyQX9PIou+YBTBwI67L4sUW15NWJETqQBSfx7XM/JBKjg0uHRMPIWxO8dvug3HYdf2oIiiZz
	Y4RFYGKxXkqrh59jntBg7hHZKCtM4a43a+gnJol1fxKymapvbJp3r5JRzYqUFM0XbqEW+Z1+JDB
	s2gm3ZW2hqaWL0tArc5VxmVsi3yEmBXEODLlXPYocW6TDLfq+mW1fzCogG6f54R16Iy7xxn5ikG
	uXFFBQKME84RnGa/4IGM9OANDzs8XOgsGOsB+SmDTBE6KQ==
X-Received: by 2002:a17:90b:1c09:b0:3b9:bda1:a6bb with SMTP id 98e67ed59e1d1-3bbbb7df0a3mr15289903a91.58.1798379073479;
        Sun, 27 Dec 2026 05:44:33 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb75416c47sm37954747a91.13.2026.12.27.05.44.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 05:44:33 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: David Heidelberg <david@ixit.cz>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 3/3] nfc: nci: uart: handle error return from tty->ops->write()
Date: Sun, 27 Dec 2026 20:44:18 +0700
Message-Id: <20261227134418.612271-3-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261227134418.612271-1-congnt264@gmail.com>
References: <20261227134418.612271-1-congnt264@gmail.com>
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

In nci_uart_write_work(), the return value of tty->ops->write() is passed
directly to skb_pull() without checking for negative error codes or
out-of-range lengths. A negative return value is converted to a large
unsigned int in skb_pull(), which leaves skb->len unchanged and causes
the failed skb to be re-queued on nu->tx_skb.

Drop and free the skb when tty->ops->write() returns a negative error or
a length larger than skb->len, matching hci_uart_tx_work().

Fixes: 9961127d4bce ("NFC: nci: add generic uart support")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 net/nfc/nci/uart.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/nfc/nci/uart.c b/net/nfc/nci/uart.c
index aa20e8603f32..249b06d77db9 100644
--- a/net/nfc/nci/uart.c
+++ b/net/nfc/nci/uart.c
@@ -85,6 +85,10 @@ static void nci_uart_write_work(struct work_struct *work)
 
 		set_bit(TTY_DO_WRITE_WAKEUP, &tty->flags);
 		len = tty->ops->write(tty, skb->data, skb->len);
+		if (len < 0 || len > skb->len) {
+			kfree_skb(skb);
+			continue;
+		}
 		skb_pull(skb, len);
 		if (skb->len) {
 			nu->tx_skb = skb;
-- 
2.25.1

