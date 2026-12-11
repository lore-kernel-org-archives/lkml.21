Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025143;
	b=xu0rEzxvKf9kU/2XdandSB9Uu3pRO0SB/OVELow9hp461rkmmEp2lklzMs5Sg5gCafNm
	 Unv3BpUqMjJXZ6bBSCY7YYxQykdQRdMdZQ87EJjNCAea5mM1WKLu9JgczAGBGBY1q7GGn
	 ehHDB6vMFbks+aHESwkvjNeyfrE9paAiruykCvFh7T3hfns7rWWtT0chIrp7WcC23F3Sz
	 rsrbe/z+GgqCya8jmmQeGY8dYNUYVUkNv890mzCq3W+s/fNVPZowpy8n3+C6PHd1R/Fpm
	 01VxJozp7+jcVy3e0qUCHvrqX/y3SX7oMxxgRpViLKF7rzXI8GtRegw4EstVCovd+aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RsG839mqS+JRuFSaYFC5R5SiHqCUV0uOaHZnJhGgRNQ=;
	b=iROM5ePXAi7DfAgeFtJzZ7vz4+7hi940F2I6OGHTUCcZCCcrmHYv3/eopqFayj3oVaGD
	 jxJHs/H+tjXqwb3KZNihV5JG6z9W28W9ZM4pjxD9MkW2Pa2rbcemFeZYurUyXX48qXgKk
	 XkIWnIvu+lCmifD6WX0BZNvDXhypiae3TXyil0+9z9X+XFm9AUK2lcl0BMQ04YxpCS51n
	 2z+eMjEQbDaUerPu22eAPJ8plKVHpkxCdsTSeEyRISb9mR9lSGymexovGiJE3F141Pgja
	 bC0F2Hy9zNtZeBdBBAQjZhhTpzTQ4ZJJayGh8MVNSBLUvcSp8hHKaD32E/R8rJz1fVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eq69AtFR;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 259F2606A331
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 21:39:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 259F2606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eq69AtFR
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-71c451c1efeso1016702eaf.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:39:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797025142; x=1797629942; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RsG839mqS+JRuFSaYFC5R5SiHqCUV0uOaHZnJhGgRNQ=;
        b=eq69AtFR+832aqCXioByGvh/gJqzL7sWtidvImw6PH+92YWOlkEe+F98BULcSWxUQE
         FzTRUKlrKwoBVDO1HygAG3lc+AjGR5qJRUShDUZ0SAKngpMeIo1yzY01zxRSGvE5rfwv
         2szgglo+/9kB8TESXAkLjJYuVxRrjKZTz3EH/ivkHNayzJx4oa4dQ5yPDq/Ak1MQSxw+
         6AOFyaCyFMesAZP8e7QUQPq6wbltTKc70vnrQGmbMQ+mGaZzdyGQsGgGmKiLvh270TXJ
         tsh1J1+xvso+exAOXZfSCvliCQg+KjFGtxbAVjV9BmnUTYQl8ijT7On0hMXze3fCaykX
         WPrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797025142; x=1797629942;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RsG839mqS+JRuFSaYFC5R5SiHqCUV0uOaHZnJhGgRNQ=;
        b=ESSsm8zZHlg7Ng9AqNrGu5/Qqwzg3kn+4OaHnKmYSZ0Jvlp5ZOw0fLhglJDOCC+y8g
         45mSfFel2Mdd4t3o0Qf8tniK5MZqslgMNl73SRnG+GVqyLRC0ocaXOsyOKLmXoJAPH8x
         QgVxLf+r7E55/YWtUHjwMHPyo1fJi8uZ4LUJ0oy5ej5jil1sXQoNd1XLoVBOj1husdmf
         Vy8kZ/ADobSRteofMYiHKlRTc5SpTmyHV3ZxXLlgyEReumkwsDYQunnSxvEVjXwWAUsZ
         LicTQUPtkLtFANWJ75aa61xqb1jiqx/gUQ05f/I7i4I0faOA86wmyk2J4/kH4Wz88XA8
         Ogug==
X-Forwarded-Encrypted: i=1; AL+hErEBuZ4wvj74j9XI3jln545OgIZhGMPUyQuOzIUCJFSiBDA+1T5zCSNz4ZP4A3Ve7RstytsjVwvM4twI8jY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8f2e/a7dGHhJKikKlcCann61rLQgylPAdIYIXcxWwHz+GARfzY
	+gTPL91vKjUwJRqWCf5ZoQVnU2fIBgRg7K1fTr8saFhmEzzdsw8GNfLC
X-Gm-Gg: AZFdTZfR93AXEzNHNkLj0usfLntNgEf+3PNJfWDGzepPMYpdTY0Bfw2yTcDx3IASQH/
	W+R2Lt88lVekj258P5yu+IDZZcXFF2jdnpGtR/1cIR3j4rfIjiuvXoBX1KjirHh5tgvmTEX5W/x
	KP5es4a76/5SMkaebo3eRs7ChXlUntFb2Cn4xS4XAfoW0Z3D7XvnWGAJDt2TeFXLafv63UpTK+N
	K2GmbDPDd7KS+igWHu7z6y2chMig5uv6dzpvkxolasRNwZkfeX9kehcpTuVFu9Q2r6qkpxX0kwP
	HAyfWmMkOQBDaiwdQTytTgV4VlrOkSnhhtGClJq4acVyHaCHsnREljmQ+WP6S3cvKUv8jJSQrTE
	CexksSHio/IgcFsI+INcpwlnYf1nQm/FwdFtXuAGCFIGNkXteBIW86SkyCzq9aOh03/rWahBfDM
	cijNc2k1KsFXhE26b2q1Ecp52QR1Fx/dbil3u0H4SP+M7AAL3u/fCkOA43hSGCVbswCP/f9+H26
	SzkRaBqg6LIV8oz+BIauPiJjPj95bMJ9K7gmOYfOst35gNhWPwgN/4hiuUIUJS5hbMvc/IT6djs
	gJnBq1WjYuv3zhWwLT752iKSrN0BnyuxmKqdfGu/iOHgxs6JG/0M6Q+a5mKMfwjPJWngjY6bNk+
	ST0D31TKzz7xxX8kXozkT2bL8tID09U5zykKh0zQm1gu/U9cNVOQYBTwIP9i71p4tZBw=
X-Received: by 2002:a05:6820:80c6:b0:6e4:1587:d2b9 with SMTP id 006d021491bc7-71c4cf2594emr3205722eaf.35.1797025142061;
        Fri, 11 Dec 2026 13:39:02 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5aae08d3sm517988eaf.4.2026.12.11.13.39.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:39:01 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	Jan Beulich <jbeulich@suse.com>,
	xen-devel@lists.xenproject.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH net 1/2] xen-netfront: don't free a TX skb whose grant is still in use
Date: Fri, 11 Dec 2026 21:38:31 +0000
Message-ID: <20261211213852.642577-5-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211213852.642577-4-oss.patchbox@gmail.com>
References: <20261211213852.642577-4-oss.patchbox@gmail.com>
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

xennet_release_tx_bufs() takes a page reference and hands the page to
gnttab_end_foreign_access(), so that the page outlives a grant the
backend still uses. But the first slot of a packet grants the skb head,
which is usually slab memory: get_page() cannot pin it (and warns since
v6.14), and pinning the page would not keep the object from being
reused. So if the backend still maps the grant on disconnect, the head is
freed and reused under it. End the grant first and free the skb only when
that worked; otherwise leak it, as xennet_tx_buf_gc() already does.

Fixes: cefe0078eea5 ("xen-netfront: fix resource leak in netfront")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/net/xen-netfront.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/net/xen-netfront.c b/drivers/net/xen-netfront.c
index b82b3bdb2fb3..18e71ffc4193 100644
--- a/drivers/net/xen-netfront.c
+++ b/drivers/net/xen-netfront.c
@@ -1442,13 +1442,18 @@ static void xennet_release_tx_bufs(struct netfront_queue *queue)
 
 		skb = queue->tx_skbs[i];
 		queue->tx_skbs[i] = NULL;
-		get_page(queue->grant_tx_page[i]);
-		gnttab_end_foreign_access(queue->grant_tx_ref[i],
-					  queue->grant_tx_page[i]);
+		/*
+		 * The skb head is usually slab memory, which get_page() cannot
+		 * pin, so leak the skb if the backend still uses the grant.
+		 */
+		if (gnttab_try_end_foreign_access(queue->grant_tx_ref[i]))
+			dev_kfree_skb_irq(skb);
+		else
+			dev_alert_once(&queue->info->netdev->dev,
+				       "Grant still in use by backend domain, leaking skb\n");
 		queue->grant_tx_page[i] = NULL;
 		queue->grant_tx_ref[i] = INVALID_GRANT_REF;
 		add_id_to_list(&queue->tx_skb_freelist, queue->tx_link, i);
-		dev_kfree_skb_irq(skb);
 	}
 }
 
-- 
2.56.1

