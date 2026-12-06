Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796569101;
	b=vMkegyPrU+GSf7d9mPdwUBZ7tWSKmP2TJCzH1XfifsLD0NkLTUGkmsxkFh2M88KhtMpN
	 0+ihdL8dYIRcT49uEHJE7aZuo+iTWccZ6NAFDuTz8bb5yF3zgra8fdGlt4zSHEhqan4FF
	 7tMT6XDQvH537GVox5++yHFmsw8zEqTmhdNjxE5azOid+w8/dXJA6ZWvEREjuWdjtTc9j
	 ZdX/QqVTSiykDhJqLDCziGma8qpKWvCkN2AyvduckxyeRV9mTrBh+Vsk+TcjhkuB7cJ2c
	 3flkfvYl9yP360dF4pst/F60EMC3KQGzA4bvOD+C9EzDMJpmd+b6TLQH4iXOSvbjCtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796569101;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ylL7u9TZgomYVNan7HtzN55dreeXX7S8GNIa+x+Q9TQ=;
	b=jdMGcPHuvjkCXiI4vdAcz9wfJs4Fel3zW8Xfcn1goGnYnRm0nI2aKQ8USQriVrYdiHWD
	 qY3Hy2ur+p/s09qNMkgyemuKot4db7UhXfghbr7evtDirg+xhoDvnqusca8RsCDwo28qB
	 RwErlKrRtF+/GEecZy1CIO6rW9DZtAcINstW5mZrRbfs86x4JJtJUYB5r4jnOCEuHW+BX
	 fID8us10c6B5xAhDB6n7YxyjlDn4d38uvXFgHWd6Ruf+Jt0LDY6oSQN5VUaCdih1302Dk
	 LEuwTmooBHu1G2sdxZtgko7/2lNvuWC0yRBacadGVOTr7Co7E/wqho6b08BDktdemXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fifsjRwe;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EFA2606A334
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 14:58:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EFA2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fifsjRwe
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb61185057so13764625e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 06:58:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796569100; x=1797173900; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ylL7u9TZgomYVNan7HtzN55dreeXX7S8GNIa+x+Q9TQ=;
        b=fifsjRwe+Wf20UDrB8vgal8S1eBgXJkEdgG1behDTk+n5Fkffcq+TpU05UGTdAMJ5p
         HkAWT7N0sMivw+3NyRlZb04RZWduWow0AybltA9gWK/An8wbxhNtQ0kqVCVrHYsLmFtj
         LDmsmafzT7wKc3SpDmj43tLrmA2VWwZkKfBMiBRluo4JZL816slWiZlbJi1TK8Txw/1F
         KwrY2QrlzMQQIEgLMzQvwf8Zc/PenCdyNV93U1xHjbdfFtYp3MF2UTQfunoInZYdnAsb
         aKiCqHV5yCM3bPz6NANHDSOO90R5lLaFlYHb1wF9wt4cCIN/rqskZYlN3r3N/oNSbMaM
         jsQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796569100; x=1797173900;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ylL7u9TZgomYVNan7HtzN55dreeXX7S8GNIa+x+Q9TQ=;
        b=nN1mss/UA9EZ6XbA+bw0uQJe9voakB//cV2pr+FaW54tpqGQgLv/25v8zR2LVCQ3IT
         Y7c30yny2aRPNc4bckMVBlAZ4mY3BDQtgeewH8d4XHU0PBY0eD9b8J8sEeqT/IxGROe4
         LA+ruN92mLMZmUTeqiFDEZ+z+O1+pBB03i/72TPR8wCZ0eFL/1RjvyMk81GgHYJzrsi/
         loYWiSZEO1v21ChF+MhqHx3eBdQYamFE/vLfH12W11BsqH/BFAarZe0Nl5A+7s0p3RAX
         7+t5iVXjc2zHXLK3CeoAQztdAKn1Qwz3E0hqAbnU72iUH2dzv7DdF1EURkEVkZADJcM6
         FfjA==
X-Forwarded-Encrypted: i=1; AL+hErHhJmQo21kDxYiw25uESJkNlU0MAw6A5jkJthNkDEb+t7lWrrOAS3IjM0ML80eFmpC/RjezWJ1YxKBMnug=@vger.kernel.org
X-Gm-Message-State: APuU4Z9riG7c+qPbWzQlM81TeNOU8YPwsU2BB6l4NS5uLQsxehNGFafE
	XSHDNzPweyC3Ff4vFT23WH279rjtzZK93d8Q6ZAwI0PgbrFA1aBDa1UtMsdYJmUa
X-Gm-Gg: AZFdTZel5iJ8mMLVMmgGNcO/CvgFInybSw11k570PAW17J7T5GWRGvzgiL364zVvPG4
	bljyce1wMqaV1iYs3cxp4WQY8SPB9a5wj3W7EcpS9m3J2MlMqNuOv+L60yeb0EnZX2PY6GnWI/o
	dZdiSUCKJDyRQf+QCSRzbbMclGK6uWr6ECMGSvblU+YTTSeWtZDlCqcSz3hJZRCV4o74jK0HAZz
	v52ZxWIepwLJhidANErLRBsBGEOLp58yEC0ULwdOdq+0TqGj97mDLtzIqyb+rHpNawQlCMVn+yY
	FNQLP+zBlqdK4UXJ07RM8rpRm+nPqSq4HhfnzLaZZ39VVJbnuLOoKthCaraJWqz7fed+7ToD8vM
	gAUmruXxC2h/VLdw7rulzahMTBU6/bZpO8HdVOv2fgeRbPMrrk+NeVPVzt25i/FO9l0WE6tdnrY
	GUrzIz9iuA2ZalkiW1Jc+KTnfCt/6ZLfiaAU5Ru9appYzJSIK1InnLbANeoWt2GYwudPqFXlGQy
	9whjUOmBe31ocLPLW4j6407Xz4zuvBLN9MYf/L8pqOCk3oUrRB/tZaeswbX7xyWfDVyhxGrSp7H
	bi0SsZh/Tm4ERcMF5L65pcWGsraTbBay3Szq1z2wj8U=
X-Received: by 2002:a05:600c:3b24:b0:4bb:685e:cc41 with SMTP id 5b1f17b1804b1-4bbeb879732mr170012235e9.8.1796569099755;
        Sun, 06 Dec 2026 06:58:19 -0800 (PST)
Received: from fedora.jkuat.ac.ke ([41.204.187.5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792besm302915015e9.4.2026.12.06.06.58.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:58:19 -0800 (PST)
From: Bramuel Barack <bramwelbarack89@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bramuel Barack <bramwelbarack89@gmail.com>
Subject: [PATCH 4/8] serial: sdio_uart: remove unused linux/circ_buf.h include
Date: Sun,  6 Dec 2026 17:57:41 +0300
Message-ID: <20261206145751.25751-5-bramwelbarack89@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206145751.25751-1-bramwelbarack89@gmail.com>
References: <20261206145751.25751-1-bramwelbarack89@gmail.com>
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

The driver no longer uses struct circ_buf or any CIRC_* helpers,
so the <linux/circ_buf.h> inclusion is unneeded. Remove it.

Signed-off-by: Bramuel Barack <bramwelbarack89@gmail.com>
---
 drivers/tty/serial/sdio_uart.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/tty/serial/sdio_uart.c b/drivers/tty/serial/sdio_uart.c
index 705163c42972..6dc0de962aae 100644
--- a/drivers/tty/serial/sdio_uart.c
+++ b/drivers/tty/serial/sdio_uart.c
@@ -30,7 +30,6 @@
 #include <linux/seq_file.h>
 #include <linux/serial.h>
 #include <linux/serial_reg.h>
-#include <linux/circ_buf.h>
 #include <linux/tty.h>
 #include <linux/tty_flip.h>
 #include <linux/kfifo.h>
-- 
2.56.1

