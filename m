Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839562;
	b=ImtSWIbSyXiTwZZzBlzxeLsKRjO4Mdj0xOJUuXX1zml9yihS/k8Npj4gZ9Ol0blItbQw
	 KzbHQ4Es0mAD5iBZfXAI7ON0smlNEGt0nPwntsi1fTOM13j58n/M0ITHw84Yr1akVwsKU
	 VKedYv+lvrqtoXJhy/AYyC4rI1tMRpv2U3j94XGzN8Ewc7EQGtMn02VnmMbpAXYBz0PbN
	 TVYCEOohq8RXs2MSAZPqyhQcVPLqrZpW0i561MmgcPEfzMhlhBSP/NvwdqmVTLeR0oA+H
	 OILIZso4v+j97en+jVrbMd1d7gLlfJhKsOC/oLmfsBW9nX2WKvqY3zHkCDhqxc69UYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Amoc1F/LwrnxKnSaWjgOUM0CE8cGOtCrJJoR6Ae6OHo=;
	b=y0asCe9TfiFKPNK14yW95yHUfkQToeYh9IqpbXvualhWN5nIUq6ldIHp6jdBq3jaGfQE
	 /iAKJQ16bWhMeCylWO7kRdqYrywtjOd70EMBVjzPTG+ceO9RJeFsBlvjA+VhWe2m9oQzD
	 pZTPExH/Q2N+HcbzV5/U94aSjzJSLvdludgYETPMah/4tranLK5FVYaiHSq4JXHFgJ/mb
	 VeKHdOIqM4DzV9n8qk6UsZ6ic3nFqTVKau+qYfyiIdz+Ydl8Xf5Bfb0anKJW8GzzfxBUl
	 NO5kCl5UnSg5Jl8NrJYR7n4uCcp7MI0GrvzReA5WK69DXM1jy2rAug6Ly1lpP/82i6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="Xq4fAPX/";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87F0F606BD7E
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87F0F606BD7E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Xq4fAPX/
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so39799885e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839560; x=1798444360; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Amoc1F/LwrnxKnSaWjgOUM0CE8cGOtCrJJoR6Ae6OHo=;
        b=Xq4fAPX/993ufnUaLPvgX/RQ/cZnVL50Ab5mR+ugjzHvnSEKDoJ8sh/sZtgJ0yNrYn
         PO8V0DbQ2cFlYHzoYB45C33Q/RwIbdm4Z3z20F/fYrNCo8R09StVYSBq3SRQUT0I6oVo
         wPIxXJJ2OWRX5O7TMvJlTvjo3iNoSku0ivInczpe2v264ZF74izqxs+Z+gzght9F4E1l
         BB/JT41NXbt5ujoC1uJjsXlZjVj+FxzAGmMin/jVDvOSwrIJ6cmP3L5AYia9Wx0Qw/6v
         VD6t6aoONsA18pNhjcCyaaSn6flh2ji5d6jMh3vZbut0kWm0FB2zp7T7b0JA/V90wkyl
         1CKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839560; x=1798444360;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Amoc1F/LwrnxKnSaWjgOUM0CE8cGOtCrJJoR6Ae6OHo=;
        b=0HhzXsFjRTptxbMwT8STIrNjVDHbfUD0ZYWHvjr0Ph7pQPAApMFeujpbKdIXP0uIPr
         lCjYpN6tcmj0L5SsaPzzCDrsavP963GOR8UhrofPP3MjxtN2lhwt6KbcbWcF3YiOXWgK
         csC7BeN7uP2dLty/lxgO6+7mz9Kzy/3Mb8xtge1/1tadj3ICHZs3hwsotkJSMrgeGUdY
         EnYOwuJ3ekVbNFGHdAn/Gk2Vs6QqwVymnEKZYzIN1oVHQJI98vwEY8gi8JLMRV8GtWdi
         SAuukJUFH7DBBgeuQCLbYjNBviNN78WFgp+UVBsCpX4XE9edoyoJIpK1gIotj3qTtF3t
         ZXHg==
X-Forwarded-Encrypted: i=1; AL+hErHtDKydaHrXqM3dLpGC5PZuE1VfN/biH/QPfwuyRvrpC/l6aujHl7YCEbPmU81Xla0TwFfXM+leN4qRnBY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBqvHOU5nJtzeYW8bjSztYq07N7UDc/9roaC5C8QOoy46hXijh
	iUW3iGZ5VjOmnH/3LbR5J9JDKlNd64iOgsR94eYzmoDOO+BvKBZv+KcykN2S08G4a04=
X-Gm-Gg: AZFdTZfx261WyoBSrgl+GXO7mGnioHr2F3tdHu0pndrHE4EJZtd6Z7A4WIFi3x3nBuy
	JkxfhRqPYVLkePjT0MH8kSpVK57zoKn4jNEJ33JuXTtoRla6BgIOALj2sB3SHS409w7mC4NqCtf
	Si16KyQe+uzw5MpKsVlKuQtC/zQ4ggLVf/gKK2yMq18krtzt4BeMwcYO/qdWuvuZnPER81T2fGT
	s0SsmZjIWNBX7VfwfOmDDsbMDnDPzWHtCch5Jz7siYF927NIcim/1whWNY69Rzx/Fd76uN9fhjn
	CbeZRmx0Ex1EW/9uTMDZiRimTSFPHQtLWY6jOBatgis5xbKwU462ha0dq498C+1l0bAoe/abBQP
	GavGCHG+y36aTl0RB3bsi/MpFUBIOJZK4adrhcyddrMQppUlmsZjNzmJoF6hCdELfq5csjFPpPc
	T7iiv9IKZvjY8FZDy+D5l26hdgMueciOQrQcwF2ANLRaonoeYXDUV7R3kbq0U6hwVEfOYMKf15i
	8JbwUah01/WrZupbHj84t2LzQHuFgeV6/BHF/nSF37r1zA+HEB0GTesCWncwFkMb6W9xzNN81NG
	8Aa5NMRfJx/1IrK31e2U2yo1uKMPuYPcd+93vlpKZ/yYuAQQrmCGQNaWifENrMbULBH3lELErmi
	CgNVZYDnWSvVt0iVydV8l8xARvEzkN4bLWQNPTI6Q4Xk2Wk62W0Y=
X-Received: by 2002:a05:600c:4ec7:b0:4bc:3a74:5ccf with SMTP id 5b1f17b1804b1-4bdb28c1f52mr100501305e9.17.1797839559880;
        Sun, 20 Dec 2026 23:52:39 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:39 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 20/64] ceph: don't replay aborted requests
Date: Mon, 21 Dec 2026 08:51:25 +0100
Message-ID: <20261221075220.308494-21-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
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

When an MDS reconnects, replay_unsafe_requests() also resends the
requests that were sent but got no reply, and rebuilds their messages.
An aborted request may be among them, whose caller has already
returned and released the parent directory lock.  With
CEPH_MDS_R_PARENT_LOCKED still set, build_dentry_path() and
ceph_encode_dentry_release() then use the dentry name without that
lock, and a concurrent rename may change or free it.

Unregister aborted requests instead, as __do_request() does.

Fixes: 3de22be67713 ("ceph: re-send requests when MDS enters reconnecting stage")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 489cdc3d1ad6..5a0ccfe6f802 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4930,6 +4930,11 @@ static void replay_unsafe_requests(struct ceph_mds_client *mdsc,
 			continue;
 		if (req->r_session->s_mds != session->s_mds)
 			continue;
+		/* its caller may no longer lock the names in the message */
+		if (test_bit(CEPH_MDS_R_ABORTED, &req->r_req_flags)) {
+			__unregister_request(mdsc, req);
+			continue;
+		}
 
 		ceph_mdsc_release_dir_caps_async(req);
 
-- 
2.53.0

