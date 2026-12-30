Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798650688;
	b=GiqTHYMJHN8mHjmVwpu4kMDJVkXIuMYZeeCml5Cm/bw1wzkZkLyob4O85FtpYnudVP3l
	 VeXeSRBLILRfkCjrb56Tn94sKjyVGE9Vqe8xMSgiio/i6HnRmUBsFYtv//SA4QwRmAQxH
	 3MaGywVUyZkfirFNxk+VlAqHys7qMNFi3DjohF1xQLHyFvqJYRJ4rf0TNaf6OUEQ+pahW
	 zVY+DmKPvvUdWbiXy1IC7Kj1WlKgOPDLon0QnoqxR98gtZX9iL/giruvwxVorfz4PfywO
	 KEHYmET1SEPWkxPiuNfHqu5MjMoxUTPwhIn8UwYEhM9iERd6BHiwFyA+gONifYLjd7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798650688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pOQrwzfQrthG5/o87JkIy8Ju+m958HrnVhMj411POro=;
	b=J5VftKZOpGdHtB85SHzJZZZUwi51eRIlMgOOALYFayqaPHKqDUw/i75eWfuwLOo4E68v
	 HD08LpLH7nNcWAMXvkOkEDJshf7AdBBdQWSgLmRUVlgwAbnAXZcWFRveaVixZwJ0a2G1T
	 8JiZVlkgSW/v9pWoZB/CtzeYFOcWqqeibCUt5d3jP5uS/5mbd0NebxCEdsicPldIlSBuO
	 fnUuZz8mErpzVW71OhrfFejb1UZJWm3pLcNqdWxFlmBSsYf8BX3deF2MgIxvhyAVeTU3E
	 d9ehGxYePK1fVDdVJGOe761MCl8wNmjgKRbF6QX62WP6Q7/LnaD7v+AweEw1hN3sFAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tCtfUFw5;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6458606A6A8
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 17:11:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6458606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tCtfUFw5
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so59280785e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:11:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798650686; x=1799255486; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pOQrwzfQrthG5/o87JkIy8Ju+m958HrnVhMj411POro=;
        b=tCtfUFw5slJVso5eiSUDtPSwT4oxmhAnq9NwNG1//hLRyE9Oy+LUBAG4cr5AbjqW4M
         6KU9aLxtrXhZv/3cA3Y3QGLIcZJsEYTWgtAbVmFdbmGj0+JLpSnOx1/4JBg4EBJfKV5l
         ymSVUphDHPSI+mSthgTNZhvhOdF2jmpmcjZXPqQ+K6g6s0TH9Ey3jsc7nTe8mLqivT/o
         5rCMfY+9486anWhw51jSYFoKmRbDtjkZ5pgLWzkRDMsE0mbpW488hOo/v718OiSNr7zh
         IWyqWccZMINVd3JMNMM1E6sFFHaOdWzBosf8pqqRkkazRxvvnfiaT5vWxl3GoFXWUjpp
         dvxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798650686; x=1799255486;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pOQrwzfQrthG5/o87JkIy8Ju+m958HrnVhMj411POro=;
        b=Pf4vADfcDoS7TCCK28rSvU317p1oqs7ssEO3rTVbfYwJPlCfVZusu/6okhx2kHurLj
         BtXgFgnWKEG190b1VNyyrZR8cCCoexEFbKSHGz1XEMHB/APUH3dizTWr5k8dQxium6lu
         J39JPpMAFHAbCCB+cICdBZ5WsjoGu2uRG/p9JShq5OJiKv4Cp2jju6YJKSqc2XdOokQj
         9thDKL+jvqWH9cmgQIEAgcbrLVvnKjSB1CVT5oitkATwh7rOjDT6M+kxE/EW6OnLmGsd
         r+c4ldaQ+2IBRD4q8GGxHUdpDHW/OP+GjW5j5prxURlqwpTCZcS1mhpPwzDL4pquDWII
         XCng==
X-Forwarded-Encrypted: i=1; AL+hErF5UbfpHoCWLjLAbp8V8bn+KEL18sn3ZaXV1qu9Iw9Zk1wUyTZzIuD9JsnN8c2HSzug4w5Yf07hSDZHx9g=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6ByWu7x3lo2OmKY+IXRnrR4Qzy2esTe7IgoJcGwU2ekc3ADVO
	pw335kngGQaN+eyFlw9rKb/k1pe8Y5WnyXfE6glbKhR9S9D3qJNxZaPJJKFqHg==
X-Gm-Gg: AZFdTZf6dpoyPRlnwVA2tmgdfTeiuIqN+cwvZyxyslJIo9DuSa+T6btdIEx9RQB5WgB
	7IUox3kPtsl7PyytNkpZulYfpBO7Du3IMkalRUKB5e31lonP0JqAOn6RTl8Rsa4CcbLfdE3j7vF
	sT0TnWiypiTJGjCJZA0GL6q5aXUcW9gH9VcCuQ14htMQwKrUBY+leNvyWYRabA8VCbrxL2wfv0z
	vXSewjYr2PyqsNHQw3cyyZG2FohzJvnB5lF0+Jq7VFVRBWr9vLRTV3zo/6hYfukjCwdgnfS5P9S
	6lPaLARR8u98vsl8/Ib3eq9o6v4RdZMsT54UsHdDIqG7xXzp/SPne3B0bHCBPQBMDoIvS+upca2
	COOBGGjmwayw8w/1zOHAx8uhCj9M5tMezvqO2/dJZQ6FwW6hTM22R7XLELKFr5CUuJYc/L7uTA8
	ya31jWMYu51KHf7GC+u5MbiFBv021kT/L2P0R0CKjRFdPrwBg8zZwWttUK9oCLRLAZF9nNN2t7C
	mxTWN+ESAKF4dqo9lUz4OPHJTK0YZPRP8NkftizaqEpR3WJw23aKPp6G2TFLBvEMk+5GDqHTpr0
	YBudN99z5sWRmCaP/FZEHC839owyLkjbsUyyTrJ2+I4LrKMk8wGzqhs2wL//ARzKTprnZBC5rhw
	axhHVkXSSMOfB0Yvizu8hG8nJLCaMiPFYEJHskoDEuUML/wkQ1oISacZp8XkyzJhhfWpS4jnyHE
	iKhC6apiFKmL5IsPHxLSnC0xIWPZcZynyhGok2rwppc6O/Fgmds94d8TKBq3C7XGiq/HZUYgNGK
	bI0E9xBkZbDck59I1yoigRfsJYhDGg5dcwHCxc=
X-Received: by 2002:a05:600d:8:b0:4bd:cc44:b2c5 with SMTP id 5b1f17b1804b1-4bdcf8aae8cmr330904775e9.16.1798650686158;
        Wed, 30 Dec 2026 09:11:26 -0800 (PST)
Received: from longitude (2a02-8434-fda5-4201-5e05-01f1-fc31-fa3e.rev.sfr.net. [2a02:8434:fda5:4201:5e05:1f1:fc31:fa3e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm61230822f8f.54.2026.12.30.09.11.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:11:25 -0800 (PST)
From: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
To: mhiramat@kernel.org
Cc: linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] tools/bootconfig: Find tracefs and debugfs by mount type
Date: Wed, 30 Dec 2026 18:10:35 +0100
Message-ID: <8959398e4f96613f8df27e36b1e928175a560acb.1798650634.git.edumucelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798650634.git.edumucelli@gmail.com>
References: <cover.1798650634.git.edumucelli@gmail.com>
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

The bootconfig scripts search all of /proc/mounts for the words
tracefs and debugfs. A mount path containing either word can be
selected even when it belongs to a different filesystem. For example,
a tmpfs on /run/tracefs-cache can hide the actual tracefs mount if
it appears first.

Match the filesystem type column so replay and export use the
tracefs mount or the tracing directory under a debugfs mount.

Fixes: 7e66ef0046cc ("tools/bootconfig: Add a script to generate ftrace shell-command from bootconfig")
Fixes: 2b86062a34a8 ("tools/bootconfig: Add a script to generates bootconfig from ftrace")
Signed-off-by: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
---
 tools/bootconfig/scripts/bconf2ftrace.sh | 7 ++++---
 tools/bootconfig/scripts/ftrace2bconf.sh | 7 ++++---
 2 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/tools/bootconfig/scripts/bconf2ftrace.sh b/tools/bootconfig/scripts/bconf2ftrace.sh
index 290a617..f7340ae 100755
--- a/tools/bootconfig/scripts/bconf2ftrace.sh
+++ b/tools/bootconfig/scripts/bconf2ftrace.sh
@@ -49,13 +49,14 @@ if [ x"$DEBUG" != x ]; then
 	set -x
 fi
 
-TRACEFS=`grep -m 1 -w tracefs /proc/mounts | cut -f 2 -d " "`
+TRACEFS=$(awk '$3 == "tracefs" { print $2; exit }' /proc/mounts)
 if [ -z "$TRACEFS" ]; then
-	if ! grep -wq debugfs /proc/mounts; then
+	DEBUGFS=$(awk '$3 == "debugfs" { print $2; exit }' /proc/mounts)
+	if [ -z "$DEBUGFS" ]; then
 		echo "Error: No tracefs/debugfs was mounted." 1>&2
 		exit 1
 	fi
-	TRACEFS=`grep -m 1 -w debugfs /proc/mounts | cut -f 2 -d " "`/tracing
+	TRACEFS=$DEBUGFS/tracing
 	if [ ! -d $TRACEFS ]; then
 		echo "Error: ftrace is not enabled on this kernel." 1>&2
 		exit 1
diff --git a/tools/bootconfig/scripts/ftrace2bconf.sh b/tools/bootconfig/scripts/ftrace2bconf.sh
index 3ed9a80..d82f421 100755
--- a/tools/bootconfig/scripts/ftrace2bconf.sh
+++ b/tools/bootconfig/scripts/ftrace2bconf.sh
@@ -23,13 +23,14 @@ if [ x"$DEBUG" != x ]; then
 	set -x
 fi
 
-TRACEFS=`grep -m 1 -w tracefs /proc/mounts | cut -f 2 -d " "`
+TRACEFS=$(awk '$3 == "tracefs" { print $2; exit }' /proc/mounts)
 if [ -z "$TRACEFS" ]; then
-	if ! grep -wq debugfs /proc/mounts; then
+	DEBUGFS=$(awk '$3 == "debugfs" { print $2; exit }' /proc/mounts)
+	if [ -z "$DEBUGFS" ]; then
 		echo "Error: No tracefs/debugfs was mounted."
 		exit 1
 	fi
-	TRACEFS=`grep -m 1 -w debugfs /proc/mounts | cut -f 2 -d " "`/tracing
+	TRACEFS=$DEBUGFS/tracing
 	if [ ! -d $TRACEFS ]; then
 		echo "Error: ftrace is not enabled on this kernel." 1>&2
 		exit 1
-- 
2.53.0

