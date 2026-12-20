Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797776540;
	b=ui6nSJvC5OXE8fwOJjHM0/T0aIJZlTqxRbXG4QXE9uMM5kjLDjJ6gJmX69SGu4YsBoXC
	 aOorS2SQABN2YRA/n1BUlW5bSG4HuC+xs3cdz2k7Sw++NGxDNaUce/nrY4/hPvncx+Jwh
	 fXhRZb8gYinGE/857wSb/UgVP0KjimT4SCrRYkrzwnl2k030z/ZoS2qYmB10iQx2uQcaY
	 zw194OvQ9jCWhtn0vE6tVDcAgCZ/AIK+afxx5/GWvbrBDQ08/pd3dpRj28s4pTjH6/+Gi
	 zgl75SoHpu9H2R08pWJXMeUYLbRmnOFUjrhYv0e32Iccm61Sqi0f7dSMuo67xsW4tFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797776540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+u33ePuD+HQLqpw/vB+ffaFvsPvNRnZ6DcYVCtzlTw0=;
	b=o5t6xhf/VfMNPgzOOn7wb8BtTc3KMh/3yhnnnA8AFvKXfjXumsGhQSf177vnDpXTtRnG
	 sngzsvszEs8pqwNb/XKheYHke9ySqQLm2SzsXNewG3PwBmxn04OJKewdeC26aBI7gSIaZ
	 cIroUljtxa00w6tT09fnLNUKhdKGcgiXIXiRzPeQmKMgGQPWHaS1fyTLjwzQdJqYg/zzF
	 rExiVbflfPgrd1GJkUtyZ9WTMSZpCiTTh9xObyR+a81c498Vowirs/GbQXljd2vtF1nhi
	 9ZbcQYx5VL/20kWsTKhYquypsepd4Co7f/rnbT18DETtkPYDRRNzUvZ9zqMTQK4y5lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=VNBL3wIE;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B63A606A338
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 14:22:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B63A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=VNBL3wIE
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-921cf98f9e4so18109636d6.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 06:22:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797776539; x=1798381339; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+u33ePuD+HQLqpw/vB+ffaFvsPvNRnZ6DcYVCtzlTw0=;
        b=VNBL3wIEw5aDK1nQ0DTPFDz586KJTTvIAIl7zlRhVOKGGrp+CfxR06xWjo4Hi5WCQe
         C5p1vsx7GY06BNNUNFcEz0K+GYbhtxhUog20vweMGkgdTbMYoTJ7GqyJs3yTe7BwIJOX
         b43CB/DcNIgO4hmCOczmjEadY979keocddpUyCf+LZL+bBeHHL1siQvNRHSmAx+H94Hc
         9qiUeNHj6FbrurtNllTsSiUdM2wCC4eb5RYw/wpJI2jhtbKz5fmDr13GJLi7NQMhIQev
         TR/e+pCV+WJaUjJk66jUJ8vscUJ9XxziJTiC+APk5qj+UQnQOTE5NsK8Q3u+K0b+DzLf
         Y99Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797776539; x=1798381339;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+u33ePuD+HQLqpw/vB+ffaFvsPvNRnZ6DcYVCtzlTw0=;
        b=xiX5CMGF6hvlv3XjD8EJCqikXo52/NLFJA1Tig/3MVxjusu2EiixRQPNOJZI89ptr8
         CcpyHo1WcTqyLEhXGGu6WVyiVRSTgEa7IfwpTQgbm6GVM8L75+T2RZQY6q5rp+34QNRh
         zygcuXAe2yjEUXsuGF6cWQW2I7XIsL6yPHdJrdycuY0HYuCIBZJS7JMWnIylRKQezYGo
         Df6up7kZBZ0PiZRr7qGhhlyN18AMlr/HeE8QQOnx+opW6PQ0kl5bbdw5YRj8ZIGLy1UW
         oAow7qQ5v2W/a6ot+RWqbIW+9mla9v1BgwJVzgm+fZGUzegcvslxqyKiRq/TLlGOZcWy
         Y54A==
X-Forwarded-Encrypted: i=1; AL+hErF8ldXDGl2G4sYbhdzQ8DIzKf8GuNKmhGkRubRaGYp7De8i48oQOOfz3Y9LAIRnEPp/KQnhgGxAqmDJJgE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbcsdVH2OEao/4YoJKc5MeB9h8GPI87gXhQlyVJQT2/7sHP2q/
	O03P1TfPzcGk3szZM+okCVP429058A72LFBnokRzRD/GbMoKnvyZJl1uANtxoea0IqPAGOFI4AG
	O4Uhy0tI=
X-Gm-Gg: AZFdTZcj96smqlAS3IboGzOCxFYp31ymSk0/O+azbJg+brl0JTYqEMfTTdskz9PC2OE
	5PQ6BKh6xvk/sDUuw+U7EEU0T4Jnx4tuS61TttW9UFFkSxg84W+KWXedXME97jB5Ugj8yAOVt+9
	UPtFuMpPIaMsYYliNiUCb/ROzyfAooat6Uo7xYG5vJozfQamtNFtJ3IBRhbvBqJnPLpD2NYj77y
	1xUg3IsL2GbRx8P2I58XF132vosuzPeUJu2iBN2d3bHpUzKPB4kx3XsYvJXkgW/WId7FdDXsqCn
	CO+Ajl2EMdMgIzW7sbOMY009WWrFVMMRvsqWZXKk7dztuJP2/oK3yTuF4nVbAHv7svKWwsJQwUQ
	7GnhD407Hq3updTeAGhli+87SkT9WRDFsmJX68aOsPig/DVEAyP1GI8ml9RcvSpDyZ1MFPAJSDA
	H9u/jxug1WP5GZkzI7fGIKF73/Xpqoz6ztpkI8RxD3aVS6kkCWI3+cPOkxJcHARkbRNVON0Opb4
	rtxHcjDdAPVwc+NMOotK9R56HdsRcMHJ5nSaskSFfI5G2fKlk2P+p0U9+BBhrD7pPFMHdJbHz/l
	gqAhTH6LCPT3MVCOOtT3VBAsnCUhSKskQ8bbYUoLDbGT9jY6I1DF5PwJOZPe3pt1zbEduyi/z7U
	7QvAG1KZWq4A3gI4Ue2seMrQ=
X-Received: by 2002:a05:6214:29c3:b0:924:7c40:d5eb with SMTP id 6a1803df08f44-9247c40d68amr59868296d6.57.1797776539214;
        Sun, 20 Dec 2026 06:22:19 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:ec24:7c0c:7828:2fe9])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef160c6sm34118296d6.15.2026.12.20.06.22.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 06:22:18 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Keith Busch <kbusch@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: Jens Axboe <axboe@kernel.dk>,
	Martin George <marting@netapp.com>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvme-fabrics: remove stale keep_alive_tmo=0 warning
Date: Sun, 20 Dec 2026 09:22:18 -0500
Message-ID: <20261220142218.17779-1-bugs@stellman-greene.com>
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

nvmf_parse_options() warns that setting keep_alive_tmo to 0 disables
keep alives on an I/O controller, but it subsequently replaces the zero
with NVME_DEFAULT_KATO. kato isn't 0, so remove the warning.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with Claude Sonnet 5.5; I wrote this changelog.

Fixes: 32feb6de4724 ("nvme-fabrics: fix kato initialization")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline 741be8d29b7e in arm64 QEMU with KASAN, nvme-tcp loopback:
the warning printed before the patch, not after; sysfs kato was 5 both times.
A reproducer is available on request.

 drivers/nvme/host/fabrics.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/nvme/host/fabrics.c b/drivers/nvme/host/fabrics.c
index 5aaf8fd13d8f..247f064b0978 100644
--- a/drivers/nvme/host/fabrics.c
+++ b/drivers/nvme/host/fabrics.c
@@ -841,9 +841,6 @@ static int nvmf_parse_options(struct nvmf_ctrl_options *opts,
 				pr_err("Invalid keep_alive_tmo %d\n", token);
 				ret = -EINVAL;
 				goto out;
-			} else if (token == 0 && !opts->discovery_nqn) {
-				/* Allowed for debug */
-				pr_warn("keep_alive_tmo 0 won't execute keep alives!!!\n");
 			}
 			opts->kato = token;
 			break;
-- 
2.53.0

