Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795963405;
	b=rOxA0Z6Uo2NwzHkXtqA5i60VuiTHVkPCtBaLYYBQWNA7w8te5xYLMbznYSzAArv2RhmZ
	 3+teHm3ypg22TRkT2Y37tEUu8nGPDnjPlDZPJIxFwhuVsAgdWQGQL1wiMN7cWxB1PKWct
	 zHSskDQ+6AZBj0GguOETP9iAymRzbQMBKRVG7jJ+k3pA9h2NnPA9giqjApUgOaEcqlDVX
	 7oU6A0zx/hWqgHyuhjb4ZCgIYpO0rX/YUbx7fh4NhGkKo/x1QZoGqiEn9OBC7SN6EumAd
	 +kYR3Md0iiEQtAxSuQyc/fEZt/Mg436Q8JjhAsYn/BAGskS4/z7T64EYvNpOXNd71Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795963405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F/lXETsMHWwhL/Se3RBj7YCJPhpcu1kDGvtDS5Jmq2Y=;
	b=N1IGa971YRT0mSK9HgmT1f97okaAFHRi3Rs5XEyEXFbLiX19GDYy1DpTzvY7ZloRttV/
	 O8nynQemb2BM1TfY2ERH2CFxwDwL/RG8M4R5LT/uFOB2mZtVyFLwVQMF7fVu5oD0A07rk
	 p9HcpJSYZPesTEZHTpMPMKkOpr/xLXM0nmfIdiM69ndUn0MT7ystlZBUT5303w/UIJ7sB
	 xhNfLHVjYp37WsSN5aE0LmdT3zRmBJbrd4jtWIEytXEMj3R6nsxyG1GfPWmdymfgHPUmR
	 2TLeGrMPchqgycANAbtdDzdbFZyAD74dS3wklcLLJRHeDdV/Zf9//PWXHAefM2+ny2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=fFL8ZtKm;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C111E606A687
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 14:43:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C111E606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=fFL8ZtKm
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c51bf011392so491940266b.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 06:43:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795963403; x=1796568203; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F/lXETsMHWwhL/Se3RBj7YCJPhpcu1kDGvtDS5Jmq2Y=;
        b=fFL8ZtKm5i6f4AZ+/dh/ncbF7LIK/MDx9kNsK1W0xbKr/jvctpq/jT8fbek3bzg492
         NRndwsOqLoNr7P/WV2klQMXjMVVP5YPf3p8c7xWdV/aISWDphbfzeCTOR6CUIkPys+Hy
         6Irr1UmBHtmDNoq1HMwWJU9bFJ9VqKjuMAxSDG1t0iqKAdw0wtZl+z/zE1Z9/xCMTimp
         4tV5K8JrrIL6iygO8DWB/lMlCKMZZadeq76qGokqoLbyss+z6bN1oSFCs46KzzpWum2J
         cNiaMddRAwvzXbCshBM+kXop1GeU3zw4pFNzsPF5dLB8Ht96SLWRw3Q8iP1vC4+SglBs
         YnSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795963403; x=1796568203;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F/lXETsMHWwhL/Se3RBj7YCJPhpcu1kDGvtDS5Jmq2Y=;
        b=ccw75Z+DsnT5nXH42wpeTKUZeB7qODPFM3DtvLc0cxEAhDC5Dg4i5JKfrXGFWtMTPE
         wvUnOt7o7fFAwJHaADrRHKYgSyXbD57VjgGX1VZX5IVmdPWWhRUgCrigupQQk7c590ay
         whiENzIrMxcTm0fAEpOSAFyW8VQ2dEKJMpBDwUd0/PjHgWUfjGb92NGvxpxuEaibxwW7
         K8af/3w0RfO25ccbLQ628lWUBlpXzs5q0I77JwuL9pHfOuQzMWukp8rezXwaEd9YIEfW
         YRsJwUXXXcOR3kH5WPYyqa1KbayaZ6hMC/1yCmLeWWSBGecnn1pXIRW21wVTZC1B1l6d
         ikjQ==
X-Forwarded-Encrypted: i=1; AL+hErFsyZ77d09TjkJlocRUH4kxfji4E7tdHp8Q5FXMdAcldAJbpkKlHxndBxbcpLhziJ36WKVEc8reLu9FQeo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8o9WkyAq+b+KpNCT3JpwNKrlEC5U+nBsjVGBV12r9ufE5LrWq5
	YHhzhVyupyXBrUUDVs9bnGy/81916ntLbL+QnabPe50DSy626qdmMW0/UQ1NH0Utlg==
X-Gm-Gg: AZFdTZdTvC0WgqOIQrUy2H10g5CUsxGUhyFmFjjn+vpseaK3w9qeRNuPmQDjsVlthza
	dA+Q/2JVUVMzaqK4DM+tsj2mPb+eR024crHvUTl/8qePrs6/RBBlQO8Jx8m3EMVRIbN1Xh0jzMe
	Aib2zy+zVs5AvlgtdRtERB8Ax98m4htYEbaOXBIZmyJ2BQYHnyhgJzUXZ8zbQtuHnqgrYZbDFx5
	9O4HNUlm35tqK9+LeP3xwMnOW2icclWc7PKzBwmnZCFMQCrbD7L0QVCU9fdMnms8qnmD568gPsq
	4SFPzNwA5Y/S7vRvvpOM8fOeNj1Khxs4BfBmn6prhL8YhDOg3bSLZEuk1AA+gd5tGZ2VFbwQEbN
	GnnMMTo1u6/enZWigK30SZkEs9pnkl0kOrIAqwNdPsXsiUqTxARTxHcDsI4TYN2xLRALAS8b0eL
	yJu7G8A7OgG00Z1u7z+wlBvVyYIqLvUSSsRgrZ/wE6f11UdNt/iqvhAWxkAzSsWAAMGmh6eWPrD
	ZjG1wPkP3tCJnFokJ7OJWa2Dwqu6urcgKChWFMDCVcbgI6i5jaQr4a9QO+OwJjyp7CCNFbzxZ0t
	+AVm7HYSyyJNIaKfI1ySmk2C52rb9AFOpklHBawd27wVNb6sFbjb8LyLJm8+FcvhaeHeqay3Nr6
	377T7En33ELfypdCX3Vzwi4q6H7garF1jyRA5HnsF2Ph7NDniJ9sSbUrLPxMKgszK7aOCe84eXJ
	45cigeOhbdY5XD/1W8nvOFwp6pYAdQqhL6wnzcKj5VYa15VooX9gCZqG69/88azGuc1gf4bzlCm
	yUmAUr354p2xAs4pyR/+YRBm43iAZ00Nhcr7WYYpvMu0EilSQ8ZImsN+R9NqpNRbSFL1SSq7Hjx
	Q/0n0mci0m6G
X-Received: by 2002:a17:907:b053:20b0:c46:7645:86c with SMTP id a640c23a62f3a-c513acaf9dbmr1773838866b.47.1795963403232;
        Sun, 29 Nov 2026 06:43:23 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8db37sm1057883266b.35.2026.11.29.06.43.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 06:43:22 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Qingfang Deng <qingfang.deng@linux.dev>,
	Guillaume Nault <gnault@redhat.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Haoli Zhang <26031212468@stu.xidian.edu.cn>,
	linux-ppp@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next 2/3] pppoe: transmit without the PPP channel lock
Date: Sun, 29 Nov 2026 15:43:18 +0100
Message-ID: <20261129144319.1489366-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129144319.1489366-1-julius@bairaktaris.de>
References: <20261129144319.1489366-1-julius@bairaktaris.de>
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

pppoe_xmit() reads the session's device, session ID and peer address,
which are set before the channel is registered and stay valid until
pppox_unbind_sock() has unregistered it, and hands the frame to
dev_queue_xmit(). It never refuses a frame. Set lockless_xmit, so that
ppp_generic calls it from several CPUs at once without the channel lock.

pppoe_release() and pppoe_unbind_sock_work() clear pppoe_dev before
they unbind the socket, while frames may still be sent, so annotate
those stores and load the pointer once with READ_ONCE().

With one iperf3 TCP stream per CPU over PPPoE on a veth in a 4-CPU KVM
guest with lock_stat, ppp->wlock was contended in 805475 of 3245131 and
in 530957 of 2517080 acquisitions before this series (two boots, three
10 s runs each). With it, a kprobe on ppp_push() counted no call while
pppoe_xmit() sent 2684816 and 2316508 frames, and lock_stat lists no
acquisition of ppp->wlock or of the channel's downl.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/ppp/pppoe.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ppp/pppoe.c b/drivers/net/ppp/pppoe.c
index de6edc31790f..f14ed72eb9d5 100644
--- a/drivers/net/ppp/pppoe.c
+++ b/drivers/net/ppp/pppoe.c
@@ -400,7 +400,7 @@ static void pppoe_unbind_sock_work(struct work_struct *work)
 	lock_sock(sk);
 	if (po->pppoe_dev) {
 		dev_put(po->pppoe_dev);
-		po->pppoe_dev = NULL;
+		WRITE_ONCE(po->pppoe_dev, NULL);
 	}
 	pppox_unbind_sock(sk);
 	release_sock(sk);
@@ -523,7 +523,7 @@ static int pppoe_release(struct socket *sock)
 
 	if (po->pppoe_dev) {
 		dev_put(po->pppoe_dev);
-		po->pppoe_dev = NULL;
+		WRITE_ONCE(po->pppoe_dev, NULL);
 	}
 
 	pppox_unbind_sock(sk);
@@ -639,6 +639,7 @@ static int pppoe_connect(struct socket *sock, struct sockaddr_unsized *uservaddr
 		po->chan.ops = &pppoe_chan_ops;
 		po->chan.direct_xmit = true;
 		po->chan.xmit_offload = true;
+		po->chan.lockless_xmit = true;
 
 		error = ppp_register_net_channel(dev_net(dev), &po->chan);
 		if (error) {
@@ -814,7 +815,7 @@ static int pppoe_xmit(struct ppp_channel *chan, struct sk_buff *skb)
 {
 	struct sock *sk = chan->private;
 	struct pppox_sock *po = pppox_sk(sk);
-	struct net_device *dev = po->pppoe_dev;
+	struct net_device *dev = READ_ONCE(po->pppoe_dev);
 	struct pppoe_hdr *ph;
 	int data_len = skb->len;
 
-- 
2.53.0

