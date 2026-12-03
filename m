Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323769;
	b=p6xctow+cZmvYflnYQmKv+5gyjF6VWeX445eoeHCQOdV7OXnFh1En/Sr82krdWpQJHL/
	 4rFJcsW9pKGw6G7LqfQep97mrMAf55lFEXcWlgQYdOctQHjXjfHXl5+3lj/zZ9hyoHb8N
	 LKrKea3Cn4bgXm2H450tkoz2YMHjRprXQ3Rl+3khk8VKQi028ybUnPoFRb94GPLka58Ox
	 uXkkpDk/zOn8lgnsQnTyk9vwhLRELDpk2ePmgVXRMnLGXpo0zE79EkOL98QbH4m297uyn
	 HDcrms8gFppYL0XPJEzQU8R8kNrW7JJ02P8Rdx1YWMNTRTiPFFMNNQGtDTDwnlbZPaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jY7UO492VYhUQK3++eEzpzdzcMUdags3/ROYf5jjyII=;
	b=E9sC6Z0TNRWBiLQzxoo2F33zhT6uCBdU9lKq0KM5QIfne7HcsaRo75anHn/s9QBsRXIb
	 k4f/LMxr8yQCvz5uMIWFP345r2O3wRYVv2Ce5VK9ng08ROMKojrpx1v9TAtkMj0e6uTab
	 9yyIE7mRI2Ly2a9nygwBoUm7BEBGXvBZ3Sk213lNjukZPe/6giIUt9PtgpIh8/333M15s
	 Vp2CjCz2tZWzT3Ud7N3zRnGlvwd6Mp3cHRYIWoK6Q1gLdZOKq72JVgxQWGIXdvdC3AOUV
	 u26Z+8biMb0xE/YH7yt8trjMmR2266KUIM1hLxZer5+icllYKenbrA5dz8CKTtxdIpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=I+1Tt2Bb;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF861606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 18:49:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF861606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=I+1Tt2Bb
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94999a08973so5570085a.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:49:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796323767; x=1796928567; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jY7UO492VYhUQK3++eEzpzdzcMUdags3/ROYf5jjyII=;
        b=I+1Tt2Bb1F/NWEgEkRU6H31liL3K4zEjHGyG651U2E+KdXMXMevV4NdHdkdSceWHSF
         g3p7YQLP7gXmE8zEdDofQSm6h7N2vpTLGG7zv12fxn4DNhTCjwxUfab4YfV+BHn3Bn0F
         EgK/AgOiPZ70CE0n0gaO2GVymUTknM6+4gm8ZJJz44FDE2nc0TJGfqjik6BQ/yAcmtYz
         k0E2ZS+v5vh42kzNVDCvqQr8StKl8c/ek81xedfogQ3a8qHkf99IleFEbKTgW9+xeJ/O
         Xn9JNHVY3heJqe6AoGNgKBgYcyHsu0OhX41jmkod0lVf4t99b9J07ZSru5ng10yKqUKf
         aEww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796323767; x=1796928567;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jY7UO492VYhUQK3++eEzpzdzcMUdags3/ROYf5jjyII=;
        b=RjEO1HuWh8JKFyaIt7zFJSs2T23Ca0fCDGImCwQh/BKU8H+b7efk8d9z8ji77hnFbI
         ie1b2Ik9HAciLYIF5dEu79vnGVWd3cfTzyHYjILqwdxqB7/2mbmwOhA18/2TGcQhW2W6
         sfzXA8R5Q/9TME4nxgirUA+fvTlkx7cahU38pJjMFpfdpbvM4PL/PGW/FYVrJX9lfN/2
         jaZhLOIaKbt1JNAjYbemHmPNR2pPe6yfZgL21ZdiLtW4eo+XtVQszmwoCE0XlXmUBHqw
         7VCQezjM3JZoQXVs2legt+NSTHvWqMqpSwLcMcgb6WFIYO5i0j9xFECQg/n2hf7woAA0
         SL4Q==
X-Forwarded-Encrypted: i=1; AL+hErFvvC0G3ctxKFojlC0sdQBIARKjhExTV/J/4ZlL7fM0BFeNgPzsTUeoOlQbBzMUaEVvL20fs9JK9GNVAlM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/oC6BymcbC+7XwAdGaGdQ+XDS6w2ittOB7P+PBYYvRt9FXfHQv
	zh6IGOuhwYhFvi9DZshMmvXaBZYVx5+WNa6VaWutu6aMKU/yibq0d8tPmh2gJEFP+vQ=
X-Gm-Gg: AZFdTZe29V/YjmDw/5kwqW3ZfQsa6JUMWm9ekzMEWEQem3igeNM4VrLLD8VHsq8JuRY
	yrpywP7UsFQCQAqzg6qqdIPb1iyvDfjxn7fx92qI22I1q7j1fLy+sNwK/uSxhXVLA344QZIU2qx
	/0yEZscCrxN+hdUymC04mRPjSNS6JgvyJVvksr2ImdNnSgwWpE0ZoPFWNlBj2RXO6oeqVq0s0UC
	RbMBbf/hQMvi/ycLciDJAFR1GN93IZ2yY3LyjCOpCL3y1+taJc1Mog5AEbWsCWuGGyTFV44O2g0
	W860IEsNZcV/3ZMVgmQBgDPwEE4uwynr01pXIpJdICcAK3z+qitrpYqQ8CvyqpPDEM1ticoZZsN
	WQBJZZUXeTWwnsshSb6VgGzGj5V28s91dMlw/g4HEnT8lMg4nnkrt/+a+nWvxw8ZWGWwwfasyeq
	XxvsaP0MUiEA5i2OwkSyhdBPoUTZd5XBuI029L1aDi/mQ+dYOwOo6wElsLwLtBUtxx0xpMAc88l
	YHwv3YawV8Rak3UwW32uphJqS460ND+DYd29P5xCDchptDt4vVc04GuedZmkx/J2Xbs+resK0W2
	OztS4OJssmG+aT+lKWVuM1ghNRpSWy2iiHkuYiuoTzqiP2o+rC+kvQ3sc6sYw7BEvA50ZuwNWYB
	1mA==
X-Received: by 2002:a05:620a:2702:b0:949:6fd6:d05c with SMTP id af79cd13be357-949ba9acb3fmr7928399585a.42.1796323767516;
        Thu, 03 Dec 2026 10:49:27 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:c810:be07:df67:ac94])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4f52f3sm11266385a.32.2026.12.03.10.49.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 10:49:27 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Stefano Garzarella <sgarzare@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>
Cc: Bobby Eshleman <bobbyeshleman@meta.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2] vsock: wait for EOM before reporting SEQPACKET readable
Date: Thu,  3 Dec 2026 13:49:26 -0500
Message-ID: <20261203184926.10262-1-bugs@stellman-greene.com>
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

From: Andrew Stellman <astellman@stellman-greene.com>

For SOCK_SEQPACKET, virtio_transport_notify_poll_in() and
vsock_data_ready() check the number of queued bytes, so poll reports
the socket readable and blocked poll and epoll waiters are woken before
the packet carrying EOM has arrived, while a nonblocking recv still
fails with -EAGAIN. Check for a complete message instead in both
places. SO_RCVLOWAT then no longer affects SEQPACKET poll results or
data-ready wakeups.

Fixes: 9ac841f5e9f2 ("virtio/vsock: rest of SOCK_SEQPACKET support")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v2: Also skip the data-ready wakeup for an incomplete SEQPACKET
message, as Bobby Eshleman suggested, and drop the comment from v1.
v1: https://lore.kernel.org/all/20261202181307.73934-1-bugs@stellman-greene.com/

Tested on net 90ae4042bd9f (7.4.0-rc4) in an arm64 QEMU guest with KASAN
and vsock loopback: with a test-only three-second gap before EOM, poll
and epoll reported readable while recv failed with EAGAIN in 12/12
samples on plain net and 0/12 with the patch; with SO_RCVLOWAT=4096,
a blocked poll or epoll woke for a complete 26-byte message with the
patch and stayed blocked until the test's timeout on plain net; and
vsock_test ran IDs 0-43 on both local peers, with both exiting 0.

Found with Quality Playbook
(https://github.com/andrewstellman/quality-playbook) running Claude
Opus 5; the fix was drafted with OpenAI GPT-6 (Codex).

A reproducer is available on request.

 net/vmw_vsock/af_vsock.c                | 3 ++-
 net/vmw_vsock/virtio_transport_common.c | 5 ++++-
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
index 1d7d53542724..d403d3226ef8 100644
--- a/net/vmw_vsock/af_vsock.c
+++ b/net/vmw_vsock/af_vsock.c
@@ -1117,9 +1117,10 @@ EXPORT_SYMBOL_GPL(vsock_stream_has_space);
 
 void vsock_data_ready(struct sock *sk)
 {
+	int target = sk->sk_type == SOCK_SEQPACKET ? 1 : sk->sk_rcvlowat;
 	struct vsock_sock *vsk = vsock_sk(sk);
 
-	if (vsock_stream_has_data(vsk) >= sk->sk_rcvlowat ||
+	if (vsock_connectible_has_data(vsk) >= target ||
 	    sock_flag(sk, SOCK_DONE))
 		sk->sk_data_ready(sk);
 }
diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
index 1e762a480df4..7baab79d5808 100644
--- a/net/vmw_vsock/virtio_transport_common.c
+++ b/net/vmw_vsock/virtio_transport_common.c
@@ -1107,7 +1107,10 @@ virtio_transport_notify_poll_in(struct vsock_sock *vsk,
 				size_t target,
 				bool *data_ready_now)
 {
-	*data_ready_now = vsock_stream_has_data(vsk) >= target;
+	if (sk_vsock(vsk)->sk_type == SOCK_SEQPACKET)
+		*data_ready_now = virtio_transport_seqpacket_has_data(vsk) != 0;
+	else
+		*data_ready_now = vsock_stream_has_data(vsk) >= target;
 
 	return 0;
 }
-- 
2.53.0

