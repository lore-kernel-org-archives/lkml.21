Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798650685;
	b=eF797+90GBJd00kNAZ9g9zv4dzW1xIxRwnTusMLx3m/2zqiwbuN/UfpCvj2mZR4J16VW
	 13/juisGHeeFjJeQgV5eaHkDGaHPPBTpD4KKsRf1ZYWbMeGLcDKz5GSW7SW7RhAEjMt+7
	 S6hrPvn7I0822a8j1xJC3ByXzk5sy3B95Q5gJtkSffGt3pibKHsu+dKVDw2fZNfJmwBXW
	 sizeWO38/DtSlfHYL1lFelkHoAUXUguChkEmTyP/q1z0G4X42NxzErpwCHktvNJGO5xaD
	 R9R7sJXpv3WS2H6UzxIILx3CLp7Zj5PvdG+hV6MsW11U7DFY7aq6kI6Z8Dsi2XsVguA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798650685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UKigpZYc+fgHOqOK54u8zexJQCsgth3Z5FgkUj1pVC0=;
	b=asg/3+741EFG9+nPbaxemqR864hYf61/7CchqI6U1Hxd662C14fggIyT/dvGzc/2HFoa
	 7uJKWf+yWNF4sBe3waBji7lZt89W1svoxySuCPtLXbjDhvm4wOLklbdGQHTJIMzzQIKUv
	 BrVDqU9k/xcLj9KoxdN+xo7Cp6FxR2KTHBgN+E6O7OmaQkRbynYbULAXmNWWkS8ynWm+C
	 OyDyGxgmK9NvJ+QwO8DUUf3aOmESJwKdlKY6EuboA+GmYw+95Vhci1FPHmtf9FFxxfloY
	 VjiIpguYdDrvkd4lBP9HAMtRYVpHJQXfykSwsVD9w6/dufY6Qhgw+vK2Lonhog7qyeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f2nTcCab;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0830B606A690
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 17:11:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0830B606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f2nTcCab
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so43638205e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:11:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798650683; x=1799255483; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UKigpZYc+fgHOqOK54u8zexJQCsgth3Z5FgkUj1pVC0=;
        b=f2nTcCab15bIEMJ+EJMBmdmiCxnR16APil3bzPtz6A4GMuXJpzgrf4A+9bqwCdc2eh
         ZEEBQYkCLF4AWCJMs6wgkhN+xegcGkPU3HoalrWCk80wEcfgcZQHOCp0CqSm0BB2/0Ib
         iGPMid1Clf3GabWsgt4L3Ec5ZlMQG77to9YhwOS8w3anOYpV/RpR4YGlu7FgbRlyFl6E
         pYYEN1r3sarqHK5m0FJd8yPPu1EOSrIgA3B4Uc1KWAHaBa6NnVifQo69aorCg74Kn5E3
         94PgkpNHConXQYyLh+JrVGXruXm4VCZoydQ/jFF3POb/NvnFPUmEGvKbFr5xfhJKxMFH
         1wFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798650683; x=1799255483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UKigpZYc+fgHOqOK54u8zexJQCsgth3Z5FgkUj1pVC0=;
        b=k3k/6jW8WWRP0cwboYsc0gEoArmqhE+Dsf1VkwN7pZK0bAbVtUvO6WitmzxSU9olzP
         wZUya0KaeY39TAk3I4pOYgDhMv8Roz7+kWOrw5zBYeWlJrUPPEWFbA5S4G4qt4FsKFHI
         TIB8PjldhLHddvm9OwkuqK2rxjq425xfmVvxdABtfrHCJiTS/Lzn3UU+DkNjeZNeRlQK
         4Z6TIRgjd0aMTuDz03sH3DB+tMSWPEvrPxTqtlY3L7goKWpdjNrXHr/SdGMK1CxwsXwu
         SghJV0OUnTeAJoTwJ9Zn2BKB4X3aCRfO/Lti1jGc9PeDUd8CR1MmiRxP5uCSgbuXx8yb
         RtoQ==
X-Forwarded-Encrypted: i=1; AL+hErFer3r8O5y0Kyx7iPvtDFEJ5d4HMrS3RaJZpc/LcS7Y5A2Z0LWysB7JKE/DY9dcUta3TTj6sRz16u9rJfA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGoJMK0Rkh8PRigubFNF/FUxoyF64li+py0w8aoPL9Zg6jYHEH
	BRNyeCXFAtesj8bun8vjZJeudNzOF40FPYSYqLiSwB/XzFR+16+UQxRn
X-Gm-Gg: AZFdTZfjJ7PGQ1Z0U1ZGrz0SLNu3YyMvxHxQxOykuSe5Lcz6yDB10zlqlxdU8GkwvA9
	i1QHwnII8RQAXItg7e/Z4nEX8tnOAhtlrUh4nVMUtMkXCBGe989Z6kplejhYsNVOcbQmOA058xI
	zBsL30Qwflb9u1uwzN6SZjF4xaKsE9ZTH/DjOd1mIWFOqDEds4tF8iRi5IKVwlUzrg4PWA9G2Un
	iHcLC7xZFcS76GUJPWHF36qnOqkGnCn9uauAvify+cnaZdcyUhsirkbv/SHrBcIbapflRfkR2dT
	iAS8nnybwXEUt2NjiKjZrb2xLU8w6qKsHHtq8rh6G4iZDet6c2JKwRKQGZdglmacj3EX3tqtNEx
	khlgfNV1w4vpoZj9cIRit6ooMB0+6kZpziiB1Zc9S+068mmB1lm0BLL/8MWAZcuyLIwAuteSlpq
	fnKuhSJcMBT0hpxrjGczWZA3K/kDuy5qgs8PkrkC8fT+Bfkz0DS1iB0rE3EkNLdK8XmG/K7bFkn
	1XLMErczo8t5/LTGfhVsiYk6AJFULXBpopaBemns7w+ftXsNBiQCk5QCeorBS5LyXQK3UgZT08g
	CTV85qFqe578176xeMTEdnODWwg0joOUgNnj/4Mxxnke84VC8CWWjviKzu4ZV1SGNqqzteyx7U8
	I/ScWeY1xz0t9KQ1d4CZn+vbFKgWHrTHtp6a6dpOOQeV2NAIVGYYXbro97b688324xwelqyyUiw
	wxIoT3LDgeOFtqvLHHB/dR3HtKG6KAqgB6YlwAHLxFq7mjOb0XZz1t3J+6ub0hzlaAzH33+V7vx
	QKEZQEcMfOajYuJ7bd7xyxg4xiSIV44kt3obg==
X-Received: by 2002:a05:600c:4f49:b0:4bd:d20f:797c with SMTP id 5b1f17b1804b1-4bdd20f7be9mr391000845e9.3.1798650683316;
        Wed, 30 Dec 2026 09:11:23 -0800 (PST)
Received: from longitude (2a02-8434-fda5-4201-5e05-01f1-fc31-fa3e.rev.sfr.net. [2a02:8434:fda5:4201:5e05:1f1:fc31:fa3e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm61230822f8f.54.2026.12.30.09.11.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:11:23 -0800 (PST)
From: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
To: mhiramat@kernel.org
Cc: linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] tools/bootconfig: Parse the config before resetting tracefs
Date: Wed, 30 Dec 2026 18:10:33 +0100
Message-ID: <4392f432da1dc235673b5ebe2f06a6f7f848c669.1798650634.git.edumucelli@gmail.com>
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

bconf2ftrace.sh --init resets the current tracer, events, filters and
trace buffer before it parses the requested configuration. A syntax
error returns failure after the existing tracing state has been reset.

Parse the bootconfig first so the script leaves the active trace
configuration alone if parsing fails.

Fixes: 5675fd4ef51f ("tools/bootconfig: Add --init option for bconf2ftrace.sh")
Signed-off-by: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
---
 tools/bootconfig/scripts/bconf2ftrace.sh | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/tools/bootconfig/scripts/bconf2ftrace.sh b/tools/bootconfig/scripts/bconf2ftrace.sh
index bf90bc8..290a617 100755
--- a/tools/bootconfig/scripts/bconf2ftrace.sh
+++ b/tools/bootconfig/scripts/bconf2ftrace.sh
@@ -62,11 +62,6 @@ if [ -z "$TRACEFS" ]; then
 	fi
 fi
 
-if [ x"$INIT" != x ]; then
-	. `dirname $0`/ftrace.sh
-	(cd "$TRACEFS" && initialize_ftrace) || exit 1
-fi
-
 . `dirname $0`/xbc.sh
 
 ######## main #########
@@ -74,6 +69,11 @@ set -e
 
 xbc_init $BCONF
 
+if [ x"$INIT" != x ]; then
+	. `dirname $0`/ftrace.sh
+	(cd "$TRACEFS" && initialize_ftrace) || exit 1
+fi
+
 set_value_of() { # key file
 	if xbc_has_key $1; then
 		val=`xbc_get_val $1 1`
-- 
2.53.0

