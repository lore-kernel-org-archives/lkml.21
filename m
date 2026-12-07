Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=116.50.60.190
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638907;
	b=Mo8n2dSF8F3ddvlttRXBKx5U4ZuinWAmZ7Z6qDxdpjq3sNptuHen3XIWRQMreLOFrpb+
	 e923r4OaetQcHohlvwHHsp5iQPDkxbKphjB4k+xgL/4yR4VSeq1rYQnNEKuzmIzVdMFLP
	 ssNz3RmQndIxa88gbFrcfIQcRUqakvypJU9TvOcJ5dn4a04G7T/p8+Xn90D2jpFm5svTj
	 wyzt/4F4MERA1FjdYGWVqYgGDeuT+xci/ZT9yIfQmJ4Q83wrMn/t0hTY4RLmzbHdk1o7q
	 WPOPh8b5eu4hn/r7mNOecFrn72qQ/4SCy0v07ueozYcpH9TCYkYZ1FVx8SlPAp1kJOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638907;
	h=DMARC-Filter:Received:Received:Received:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-MailControlDKIMCheck:
	 X-Forcepoint-DLP-Email:X-MailControl-OutInfo:X-Scanned-By:
	 X-Mailcontrol-Refers-To:DKIM-Signature;
	bh=PuV9VsS0ed6f9dh+hkRHQh/FQZJE6N/rmal+fjumlTg=;
	b=bJnI2RRUcm6GW3NwLjiSbJUvy8ezI7Mz6Ui7y5q1eCLLlf3M+gWjBHBrQtPjn1Gt5hcy
	 NN3jTpNmU5uwuj0Boc0o9NVpZR3q20c6TpXmCbw9HXH0MzCTHsAAuOqekM85SrgiOVlQi
	 InEMa6RU+kds541UV/dbFp75mk5zKv4i1tSeBn4Zgi0WRqlwAzo8/XUx8MGU3ukswuD0W
	 /RcizGQMBL3TafY0xfgqRV2T7SGM3Cs824UYjSL9A+G5r+cMiA9Jh8maJK0ZqfJ3PNN1r
	 WCp3UKJIlqCe0YRklgjQLbtobnMDrIWzRH+x1/RlXIAZtVkuvI9xkt0DaTibo5flqJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linecorp.com;
	spf=pass smtp.mailfrom=lycorp.co.jp;
	dkim=pass header.d=linecorp.com header.i=@linecorp.com header.a=rsa-sha256 header.s=google header.b=hZmZ3fyH;
	dkim=pass header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=fpkey82084-1 header.b=LXUlLOuG;
	arc=none smtp.remote-ip=116.50.60.190
Received: from cluster-r.mailcontrol.com (cluster-r.mailcontrol.com [116.50.60.190])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06AEF606A32D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 10:21:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06AEF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linecorp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lycorp.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linecorp.com header.i=@linecorp.com header.a=rsa-sha256 header.s=google header.b=hZmZ3fyH;
	dkim=pass (2048-bit key, unprotected) header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=fpkey82084-1 header.b=LXUlLOuG
Received: (from mailcontrol@localhost)
	by rly05r.srv.mailcontrol.com (MailControl) with ESMTP id 6B7ALgMd3177881
	for linux-kernel@vger.kernel.org; Mon, 7 Dec 2026 10:21:42 GMT
Received: from rly05r.srv.mailcontrol.com (localhost [127.0.0.1])
	by localhost (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B7ALYn93176556
	(TLS bits=256 verify=OK)
	for linux-kernel@vger.kernel.org; Mon, 07 Dec 2026 10:21:42 +0000 (UTC)
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by rly05r.srv.mailcontrol.com (MailControl) id 6B7ALY7l3176551
	for linux-kernel@vger.kernel.org; Mon, 7 Dec 2026 10:21:34 GMT
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by [10.82.0.115] (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B7ALWho3176437
	(TLS bits=256 verify=OK)
	for linux-kernel@vger.kernel.org; Mon, 07 Dec 2026 10:21:34 +0000 (UTC)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38531c1a566so9201347eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 02:21:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linecorp.com; s=google; t=1796638892; x=1797243692; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PuV9VsS0ed6f9dh+hkRHQh/FQZJE6N/rmal+fjumlTg=;
        b=hZmZ3fyHUxg+snGDNgtwaAVaMiodEw5hisiv8xrUbYrdgeehLUgOy/p0ZaZuLSKp7g
         NLC3u+zL9iMZEceXFZ0GdAfi6hN1Pw55tJGnRnLKQYKI+AtUtqCAC2KAy0KRGOi0ZVaT
         HCco8jXqQwlpJUuS5iOa1P8Llbk4sMQe5OP4Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796638892; x=1797243692;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PuV9VsS0ed6f9dh+hkRHQh/FQZJE6N/rmal+fjumlTg=;
        b=rN/Y3/ZZVGIWPoM4T4qkNMjpcFpTwkeQ5YL8fnNZc3aBJ+nZ6mh8I8mljdKq0canFj
         /Obp2RMd6MDJiT0H979jQGZ3yRibTd/cZ2vMQ/88AtX4p2vfnYAcXhiKUvRk7qqYSsKk
         hFT/Uo5oTlD90Wvxhm/Ql6x7TJPOpUoGcSmv3t8+xb72iya2SsXpUA7oUyjv2LlWQxkx
         /N8PQlApUrpDmtma2obqzltp7RaIQZy0H3cpEzdhC7Y0rC8olrYJ8HXTO0qbC6J7XLXL
         1aJYagAiEYniprehlVVIJ3ittwOM4B+fN+GOPZ3aUVxQ7W+a9AIIffXQ4IqxLFPUwtFt
         fLng==
X-Forwarded-Encrypted: i=1; AL+hErExW1PWMWVsUGv7lz0lmAuUFoLizTkFVzzqaCHELjQiobgaq//tJk4+GsyuO7XWXf9ahTal8wFfpnfQrPo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvxOAAZ6msWE5IYA42ImSk0/sW8eGbkeKMEHYeI9xXxZrGNI3l
	D//AYUaMrBqb4lgL4Z6vq2DKWvS4VuykfO45q5aenVb0xDA6dWXcG4yZ8qXZWBocxNf6vdlLjYx
	XutBhX1EYa4w6Vxx7kUNyk5qWxPH5gxS61oJMI6SHVYIO5H46Fen+JWAsQ+Gv2Mb+6bpsAPVG0d
	O5pcF1+3yLD+NeH8iz
X-Gm-Gg: AZFdTZfUF4udv9K47ydToyeTWZFhcIsTh0MVvp0namsUSCkCw4OkR5IyFFDngi30xBE
	Dk8MFTe6GTUNvbVaqzQToeYL5dzzBY9BOGJNlr9t1ZkMMnQv3N8GY9ikan1OKxxjfKImr50vE8L
	B4ttD14WnC5bzWDymy2epWvX3oLQR4uCNVkf823HtMALAk7wQz2ArDcLOo3jZdX2UXoMYfhwmXV
	jeEIx7PSh65LV5Wal8gJosg0niKOTqnYegO7qC6u6DfVoeISpGYqmSJMjjUbguIt8FQJf+2TSjK
	3HpTHCNTnf4fbOLEAJo/kwJXOq44Q/HONCFhUnlOJ26KpYpZ3vDvburJ43SKz5e0kSKqmOsNi/C
	tW44Pr90EZ7V78/c373MsdnX6jkADieZMfzzBctMMg5/RPhdW1jv4shPVCe/DhnY=
X-Received: by 2002:a05:7301:a28:b0:386:9d4b:9403 with SMTP id 5a478bee46e88-38752126cb5mr10321221eec.19.1796638891880;
        Mon, 07 Dec 2026 02:21:31 -0800 (PST)
X-Received: by 2002:a05:7301:a28:b0:386:9d4b:9403 with SMTP id 5a478bee46e88-38752126cb5mr10321193eec.19.1796638891129;
        Mon, 07 Dec 2026 02:21:31 -0800 (PST)
Received: from [127.0.0.1] ([103.2.246.228])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd32sm39036027eec.9.2026.12.07.02.21.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:21:30 -0800 (PST)
From: Kenta Akagi <kenta.akagi@linecorp.com>
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>,
        Ibrahim Hashimov <security@auditcode.ai>,
        Keith Busch <kbusch@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
        gerencia@idkmanager.com, mlombard@arkamax.eu,
        Kenta Akagi <kenta.akagi@linecorp.com>, stable@vger.kernel.org
Subject: [PATCH v2 1/2] nvmet-tcp: fix stale comment on NVMET_TCP_MAXH2CDATA
Date: Mon,  7 Dec 2026 19:21:15 +0900
Message-ID: <20261207102116.70518-1-kenta.akagi@linecorp.com>
X-Mailer: git-send-email 2.51.2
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
X-MailControlDKIMCheck: cGFzcyBsaW5lY29ycC5jb20gW3Bhc3Nd
X-Forcepoint-DLP-Email: DLP-Accept
X-MailControl-OutInfo: MTc5NjYzODkwMTpGUEtleTEucHJpdjrekJsYwX4dvJRegeDoaah4k9SreCUAmwNS5nD9x+/PHd2pN0pBuD0PjxiZVlTEFMLO2BD8jJNKUyF/2IgjpKO0TWKpHH1GIBF0Honu0sjHuCAyNq6lGPIKBwfI/FG+XVO0EjpQm4xuglpu7vioZXAMBluvst/uNg5UPvUbuZr0JnFPEhIK+THd1l1KEjW/dRI8mjFB/pYTxim0vlL+n6fE9oIpvJKvK8jDxFtXbK9HgN7uL4IpL5AG9PGvAkI2GVVu7LsDp1XGH3YYMQBdzUvITgwBOfTzaffqhwbvY6z82dmfQZ60HHITZFAwe8eIA/0Liih1+hpQtwzz5OnnPIBX
X-Scanned-By: MailControl 20261030100711 (www.mailcontrol.com) on 74.125.82.198
X-Mailcontrol-Refers-To: 6B7ALYn93176556
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lycorp.co.jp; h=from:to:cc:subject:date:message-id:mime-version:content-transfer-encoding; s=fpkey82084-1; bh=PuV9VsS0ed6f9dh+hkRHQh/FQZJE6N/rmal+fjumlTg=; b=LXUlLOuGMLApRvmXMWX74Xxhu7aLEhXOBlAONn/FIR6K+OY6iJ7CmVCXo/LK7y6IGuWvLA2ocSB+yJaqFJfrm+uKvVbQ3ip5tqrOe8evrh9ak3ZCm0j+Q7vZvg3LfmdpPsW1svaqhrA28/yCsW38QiKBzI4HrEHhQO01lBvZ/cgoVSsoDKCbqdjqH13vCJDTEq1ns/R4FwlaDUhD+XVeLmRXa+UHbPzN8V3KK/x3oxmLbQ8c2yK1Bkqy9KgUKZoMTZxgMKIK6WfVaBVyxSPWTKOTy894TjnbJ2+v0aqYVafRASUjP5SRq3jzlM+/XISvbJTEJsG8wRpGBYy8er0meQ==

The constant is 0x400000, 4 MiB, but the comment next to it said 16M.
Use SZ_4M instead of a value and a comment that can drift out of sync
with each other.

The limit is unchanged at 4 MiB.

Cc: stable@vger.kernel.org
Link: http://patch.msgid.link/179013720383.9364.11263428288753603011@idkmanager.com
Suggested-by: Alfonso Kuen <gerencia@idkmanager.com>
Signed-off-by: Kenta Akagi <kenta.akagi@linecorp.com>
---
v1: https://lore.kernel.org/linux-nvme/CAHAfc0cDXFSNcm-ekhMLjw6VfCV+3P_MfmxEFSXGvByjdMyrvQ@mail.gmail.com/
Changes from v1:
- Use SZ_4M based on review comments.
  - This is mostly a resend of Alfonso's work, except the include placement has
    been adjusted so it can be backported cleanly to v6.12 and earlier.
- Cc'ing stable for context on the subsequent commit.
---
 drivers/nvme/target/tcp.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
index 8a2e0e056131..b649eb61cb7b 100644
--- a/drivers/nvme/target/tcp.c
+++ b/drivers/nvme/target/tcp.c
@@ -5,6 +5,7 @@
  */
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 #include <linux/module.h>
+#include <linux/sizes.h>
 #include <linux/init.h>
 #include <linux/jiffies.h>
 #include <linux/slab.h>
@@ -24,7 +25,7 @@
 #include "nvmet.h"
 
 #define NVMET_TCP_DEF_INLINE_DATA_SIZE	(4 * PAGE_SIZE)
-#define NVMET_TCP_MAXH2CDATA		0x400000 /* 16M arbitrary limit */
+#define NVMET_TCP_MAXH2CDATA		SZ_4M
 #define NVMET_TCP_BACKLOG 128
 
 static int param_store_val(const char *str, int *val, int min, int max)
-- 
2.51.2


