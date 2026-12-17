Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470329;
	b=h+0UTlspUHRS3+SgncZOx7LCTNL0t/jDdJhxsDEA5I99s+gIhAkPoHD7OfhyuCfXRZkZ
	 WWRvWDqvrTqMzBVkBUOtgqbZ92wj9sATL+rQya/2qgmk7uj7BIQV0vNRc+It/6V/kp/6U
	 Eg1wvexrw5+pxK+sE9VXo04tznQ0oE+ySN8xLzXGLPgdFtmBF3Da2IYYLoB7RaINc6CgM
	 xn3xf/659K/BhGFvv7VVWhD4BX5+VVK9C+ocIWq1Zp/xQmsioMC3mz6LKQmbKb47eDQ+F
	 gpp1QaOQN2ONJ9PbRCsBdDnQPdJzXNqMUrJuzNYIGUqfCyuz8PHMfVBxk0TnKRmSP1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470329;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=KmmC5HBIG16B0uO0/7gCiAxkI/TFgPQNOlZrHmwchCQ=;
	b=Z1myTMBzptb888sYpO/aFNUNAXuBQY7oAQ4VkwyU01GxtrkABDfd1Ob03LUr351urEEF
	 1StN7IRAZkL5XssY5YGDWcv9NlgAkRPJ9r/APxe5M5YU51DON6aTZFNkq3eFC8MbfGF6U
	 kOJD+boV/VGdQr3E/3sat0sPTFnUjg1Yoit01Z5+0AhLrUJmG6DV9XVPltn/atPMMRaZH
	 elG0eKZr6pXXgfbNUFc2wwArpiknVBiKMtwkL1h82HJkUcqkxsMF3E+aKrPvyQz2+56sb
	 Qkkxvy0sYfVGWi89QT9rtqwI+FUZPDGmAjjce11teURNJUHkD33DV1gPf6yW+ZSIiLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ZtcritWl;
	arc=none smtp.remote-ip=209.85.160.97
Received: from mail-oa1-f97.google.com (mail-oa1-f97.google.com [209.85.160.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33BE1606A680
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:18:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33BE1606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ZtcritWl
Received: by mail-oa1-f97.google.com with SMTP id 586e51a60fabf-50b4d20c635so150069fac.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:18:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470328; x=1798075128;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KmmC5HBIG16B0uO0/7gCiAxkI/TFgPQNOlZrHmwchCQ=;
        b=GdNTyXvvKAesDtEZ/7LgdNBH7pvYO7qavANxtmfo1bODZD1NX9PXogWMBw8nrlzGN5
         QiyGMN31YL7RkzbHSoYrrjLMI0PaMFgLjIjiWGsCUrBEmt0ApaoGzSlQ3E2OH1dQXTiH
         khY4O4KmW8VGT3FtCWlkG9PLe7F4j/C2x8H53nmLRKNzqwrH43nAZoIz1O9aDFefgqe2
         DhnBhnt4z8dAIjr3r3WkwMBDqXuhrJvBqSzqFnw+oN0pAZhkcz2BoaT67CARa1wQDGoR
         UGqumlbpZJZ0wfza8H5p+CLuEf0dVQ787STK9y4kkZBjD5a7Pu9rvsCQVVuXD+52OHL/
         HDCQ==
X-Forwarded-Encrypted: i=1; AL+hErHzJQ9xp5s/lwthmAtmcTm1ple/sv07kMpuGwB9tLrHwoEHxhi8GHPcsqP2tjjUJEeVBbnlSspI3G9C528=@vger.kernel.org
X-Gm-Message-State: AB4q+uEx05hX3jbkj8CEGI/9wvtrdDct7YMyB1VDongiznCzgcn8m3OC
	spevj/l+i6inQtjw2pEAmsizozjMgokOelffTr15p4Za7c84Xq8z2Hy5YSV436tJJ2VWMioIPKN
	tMfx+/PRvCGYTGi5x2TnJgW0JqGjjkjZ7tuGd4AlGtxv2gynoe/f2UGFqnJp0wHd7EpyAIEjZ2O
	0xpQufwBlkoJ8fLPb6hyXZd623d5Qt5iDiPY9aLNUm/dJJPpwJQsdXQd7maCQJjZu1pIEGS4Mpx
	dYEv8MB53qtq1BpXhZlEcV2
X-Gm-Gg: AZFdTZetOFb0mr39s4AcXcAIguptUlhCniWQhXnQRZ9L7/b9FBFSLx2DY+6CLR/QJVM
	M6WIjf2wgHFSS9Zq5uv0XN235fWS3CnAIaK7AWF4ryhvtRetaFvdNzJStRkdeqdZAOliY+47+/X
	gV8QDVbq8WLLI5Nzb9hXmkMDE/zOde2yE7h9fNT9dQ1HZhMP0EymLaWbF2D85cMW4coprA/33XU
	5aGlgp9wa35y+1eDSI5iE5K/6vyNgxBEPrMxRpeD6tbIhvjV5pjeR61TcMLSMLxa8Gctu8d5sjM
	fKgXnxD/6CDIRA9lde1frxrocnvoiHAqjdEKySnR54kIjPxikZlmuImjQ87Qcl6GIJIhqFxyOSZ
	3aycDyZF2Jf8gOZhMAZy49Qna0y78OPwXYw7pZY7wOa83K+ykP1HkyPkdSHsS3BifS0BI4ovlj3
	Cj9uT5STpmHJLllrsI5ZUfAeVQeOGZSyFc4dFZGT9k7p/4Zv/v
X-Received: by 2002:a05:6870:8108:b0:4b9:e469:23a8 with SMTP id 586e51a60fabf-50c903675b0mr130856fac.52.1797470328059;
        Wed, 16 Dec 2026 17:18:48 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 586e51a60fabf-50936d7db74sm73596fac.26.2026.12.16.17.18.46
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 17:18:48 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b03c45677so53875085a.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:18:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797470326; x=1798075126; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KmmC5HBIG16B0uO0/7gCiAxkI/TFgPQNOlZrHmwchCQ=;
        b=ZtcritWlStVikRdF2zi4RItRt431qQy6ROb9UB+NFalcVOFNnPHgaUed0nP/HiAT74
         ToPSmKkfLy9FQADq7tW948tJzaeVt+Tm8STW7BEvzNFfRf8KMJT/zKXYohX3K62qgs5w
         XYIC+pomNvKTkrASoERD/YPpOwoP4r4+gDPhg=
X-Forwarded-Encrypted: i=1; AL+hErFIMQD8cdcFe9Ur6Hza1f+yyy+5AHYY6X/eDSX4i/tafvZ+6qBT3su/QHubEOBatVhtONvafZeRp9e5+f4=@vger.kernel.org
X-Received: by 2002:a05:620a:2802:b0:94c:96cb:96d6 with SMTP id af79cd13be357-94f0e9791aemr34255385a.11.1797470326295;
        Wed, 16 Dec 2026 17:18:46 -0800 (PST)
X-Received: by 2002:a05:620a:2802:b0:94c:96cb:96d6 with SMTP id af79cd13be357-94f0e9791aemr34250685a.11.1797470325761;
        Wed, 16 Dec 2026 17:18:45 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94dfe81f958sm193215885a.15.2026.12.16.17.18.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:18:44 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: stable@vger.kernel.org
Cc: Eric Dumazet <edumazet@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	"David S. Miller" <davem@davemloft.net>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	linux-kernel@vger.kernel.org (open list),
	netdev@vger.kernel.org (open list:NETWORKING [GENERAL])
Subject: [PATCH stable 6.18 2/2] net: get rid of net/core/request_sock.c
Date: Wed, 16 Dec 2026 17:18:35 -0800
Message-ID: <20261217011835.3171692-3-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217011835.3171692-1-florian.fainelli@broadcom.com>
References: <20261217011835.3171692-1-florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Eric Dumazet <edumazet@google.com>

commit 7d2064eb731716f34677fb2627a4a1b5cd1f14ce upstream.

After DCCP removal, this file was not needed any more.

Signed-off-by: Eric Dumazet <edumazet@google.com>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20260204055147.1682705-4-edumazet@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 net/core/Makefile       |  2 +-
 net/core/request_sock.c | 18 ------------------
 2 files changed, 1 insertion(+), 19 deletions(-)
 delete mode 100644 net/core/request_sock.c

diff --git a/net/core/Makefile b/net/core/Makefile
index 9ef2099c5426..ea1d8f1bdb98 100644
--- a/net/core/Makefile
+++ b/net/core/Makefile
@@ -3,7 +3,7 @@
 # Makefile for the Linux networking core.
 #
 
-obj-y := sock.o request_sock.o skbuff.o datagram.o stream.o scm.o \
+obj-y := sock.o skbuff.o datagram.o stream.o scm.o \
 	 gen_stats.o gen_estimator.o net_namespace.o secure_seq.o \
 	 flow_dissector.o
 
diff --git a/net/core/request_sock.c b/net/core/request_sock.c
deleted file mode 100644
index e6c451e549ce..000000000000
--- a/net/core/request_sock.c
+++ /dev/null
@@ -1,18 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-or-later
-/*
- * NET		Generic infrastructure for Network protocols.
- *
- * Authors:	Arnaldo Carvalho de Melo <acme@conectiva.com.br>
- *
- * 		From code originally in include/net/tcp.h
- */
-
-#include <linux/module.h>
-#include <linux/random.h>
-#include <linux/slab.h>
-#include <linux/string.h>
-#include <linux/tcp.h>
-#include <linux/vmalloc.h>
-
-#include <net/request_sock.h>
-
-- 
2.56.1

