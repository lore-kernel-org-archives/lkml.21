Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796235190;
	b=ReCbdd1f6P9ybYpBidDLeiGlwkrdqxbbJlViMyYNqQ+FKrBQVSmPCQeTyTX7hswci8TJ
	 SOaQplm+k1QfLXuDnBG7yMje5HZvpSHLfrWiznri5enUmn0QCXb88k5TPh6vePmVX8HOG
	 gOhjoQ3s+3lwAuRMyGRgU9BE+3x79xCL2qsdobrKNti7Eec6gxAXLg2kySKI//Qe/1l2C
	 iwwPX0y4cXBkgDSppA48IE0dbZar4y1fhcULYjWf/T/CncRDD8xvZfr/8AWfgbfYKqf2z
	 HxCakbAKXM800ZkKwUdt5ZA32P1wv+yNQIlP1L0kd2aQs6yLVFbUEpRoKQoJaGoHinA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LMQD2by3qgj3yixivGbA8nBMIKT5HMr9KbRK/PpPOG8=;
	b=TLfY+3XBHxB51IuWRg81VouwiKEcHFXbYLvcR3L+01GbKRUmr+ccrGdXPsxDBdwuhZdU
	 mfP+nRMakqiWwA9n21+Ci9xT+/+QWplrh/RSiKKOG1D94ImndyhBaRyvLhae+djFNPP3x
	 qVAYzEPWu97vceTmiBUPRVlGbQC+JPt1rqv0ugMUYj2DSTPX7ylUigJYxvw5AD9yf/lBa
	 y7E52aedb+HPZkXS36KdXGPHxnbPlpQ8TLFP+Bm7VTp9QBwePNDUvS2L6knnKKl1NQ0Fe
	 QMLvChMZd4dXueP1SesNr0IK7+BZfSm4wLlKxSOgas5xW7ccx5O5ANAxwoRg+4RaDkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iuQIMA7E;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52635606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 18:13:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52635606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iuQIMA7E
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-5569551d19dso1074211cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:13:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796235189; x=1796839989; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LMQD2by3qgj3yixivGbA8nBMIKT5HMr9KbRK/PpPOG8=;
        b=iuQIMA7ESz9Egu6FOxdyGpqj+QWkBLWelm3oTEAB28HlLAjOFkcmPkJg5hniPe66gk
         uttTkrvKCBf1xMfk90DK5+Ul+MG6i3tlQqCZ+rXN+IgNGJ/E3UiTSkz8kZail90Wl0np
         iMiY/y/Qod1IneFDuPkWE4bDAcG5bPDOhhxWCxXK4nwSS8YLGyE+aM0c8YSdU1wm3qUA
         bPE+6ETBxTRe2kxFKY3cjXBvq+rXURFD17PVs8cROLT2B0gJQRS2z9ZqVInkya+rWvr0
         XXFCzXcl8KPxqGpRvrU9DGNKvsDw+BrgCS8v9g52c2dFfxE2+lrN9sGmQc5CDThPnQiN
         46DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235189; x=1796839989;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LMQD2by3qgj3yixivGbA8nBMIKT5HMr9KbRK/PpPOG8=;
        b=INF8B0DD8u6NmVOMInPb+QtvjWMFDn8BwaLcjbnj7EfonZL5eUJqRkOERMGk95YS4g
         N5rH/4vlbLiugdDE7lCuHeH/B5qDfD5ez20s9ZhepMRlGQwy9ADYsJiWqr88HOe1BDVz
         uPhHzllOJhpG7qFQPTUeT4Li/EuAJjnwUR2m1EKCHuDEP8N6vpE0bC589mHS+YL4LNpC
         lzz90JXTFzTf86nSELUGtIilqnZOzgoZ2xX3xdjV5DM7sXyGowG2oXrhdqZt2YCfiSAm
         v7cjRFEBdGl1ZddkIsmCXtlX8X1+FvGgIHiFaENE/AlbCJu97rTadKqRmAOB7DqT4joz
         whmQ==
X-Forwarded-Encrypted: i=1; AL+hErF6oMPVa27SASxXDkDzqti0OlcjkGKFkU6b09LxSOrlDnNHAA4uucf9NzzKGxJc2NyyCK+eYfPP2FLHv7Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z+YJFXblpdEp1AiX9ti3ga1O3wGPfCRzRNFQ4dq047zS0M8/QyO
	FMUxvJ3zDrCgKmGvyT3+634l0Sgs4dsMR94nVsHlKdfAMWotRNEOJ0mBY2VcHofomwQ=
X-Gm-Gg: AZFdTZflnGvi5Fjn3SC4A7M0tq1zajtnGpz9sFruOXGOv/Sv0xfK6OWtFHct7Xvgl6x
	HFeNxkS+CFDrbKtIPqjvKU0GbgWsvdcwOvD2O/+HCgyYHu8Mc3oP1foJIIbDAFl3mncB9RrGWFF
	K++6E0Fos6vUZM+w4CYtESRpys2LU6IlNIhm2poKSbdJa9oka/6SMtVSjBPIaEp4WVTYvbMR1od
	kCxvLZrU8Jogc6R462Xz6JlIiJpudM3KkCHVNY0GDKONiNGr37xD1CPVkQs57uaoY01zRGdA9BJ
	bxwgpEWQ2lZNJfXoPFeP1r7LVGBoMarzei21PXpWJFBB1AxiImLmR6V74wQPNHhQT6yK+U+C80W
	jPJUuoGr1JEg5F2PQpK0TXDFFEifeQ+lflEGRBki4YLbpnYRoXp0bTTWTCARURmo7TAMm2c2tqg
	w9b/I2vf4xdtL6lXirMUKkGtgxXEcExsH8o6WopGHvyq6WEav6Kki0qBLzNcjUItPhVgvxlQvTz
	YtWqoH1fanJM8qDIXiPaIPZwvNm3em4LBreLOXcMfWmYo3ajLD9oTiee7C5/Y6Jv0lxWifu3aws
	1wWVEp6Bz6Fd4T6RxNp/Aj1DaAp2hJ40tyay8g59aCt/QcumbWC010VSqerQlzp9UiZSPPsK8ZX
	w
X-Received: by 2002:a05:622a:e413:10b0:55c:4ffd:df8b with SMTP id d75a77b69052e-55d6fcabd6bmr530108341cf.8.1796235188990;
        Wed, 02 Dec 2026 10:13:08 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:9fd:9761:5b78:f32c])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a16754sm354817226d6.39.2026.12.02.10.13.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 10:13:08 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Stefan Hajnoczi <stefanha@redhat.com>,
	Stefano Garzarella <sgarzare@redhat.com>
Cc: Bobby Eshleman <bobbyeshleman@meta.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] vsock/virtio: wait for EOM before reporting SEQPACKET readable
Date: Wed,  2 Dec 2026 13:13:07 -0500
Message-ID: <20261202181307.73934-1-bugs@stellman-greene.com>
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

virtio_transport_notify_poll_in() compares queued bytes with the
receive low-water mark for every socket type, but SEQPACKET recv() only
returns a message once its EOM packet has arrived. When only the first
packet of a message larger than 64 KiB is queued, poll() and epoll
report the socket readable and a nonblocking recv() returns EAGAIN.

Use the completed-message count for SEQPACKET, as recv() does. An
incomplete message is no longer reported readable, and SO_RCVLOWAT no
longer affects SEQPACKET poll.

Fixes: 9ac841f5e9f2 ("virtio/vsock: rest of SOCK_SEQPACKET support")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline 693c2e04e3f1 (7.4.0-rc5) in arm64 QEMU with KASAN
over vsock loopback, with a test-only three-second delay after the
first packet: before the fix poll() and epoll reported the socket
readable while recv() returned EAGAIN, and with the fix they didn't.

Found with Quality Playbook
(https://github.com/andrewstellman/quality-playbook) running Claude
Opus 5; the fix was drafted with OpenAI GPT-6 (Codex).

A reproducer is available on request.

 net/vmw_vsock/virtio_transport_common.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
index 1e762a480df4..d659986bb48b 100644
--- a/net/vmw_vsock/virtio_transport_common.c
+++ b/net/vmw_vsock/virtio_transport_common.c
@@ -1107,7 +1107,11 @@ virtio_transport_notify_poll_in(struct vsock_sock *vsk,
 				size_t target,
 				bool *data_ready_now)
 {
-	*data_ready_now = vsock_stream_has_data(vsk) >= target;
+	/* A SEQPACKET message is readable only after its EOM packet arrives. */
+	if (sk_vsock(vsk)->sk_type == SOCK_SEQPACKET)
+		*data_ready_now = virtio_transport_seqpacket_has_data(vsk) != 0;
+	else
+		*data_ready_now = vsock_stream_has_data(vsk) >= target;
 
 	return 0;
 }
-- 
2.53.0

