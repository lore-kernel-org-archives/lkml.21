Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798650686;
	b=avm0EPCwVJdr9X76M6kJYdSel92SbDqxktPPCLMTsGtfznWqdxE1sX+qDEyiMf9KG9UF
	 7iPrROyZm/63eagawufo0DPJ8N3P5gDvLSohFMZ0WC+EPhv7ySYUm1CsWWJ7O7I9u9ydP
	 SRG4GHLt2aahGuC0A7Vy7PXp6Yf0BV+b2Mln4yIAwijA1LBkx/u90OaxEYEYhbnUG78LX
	 6oe0AbrvAR8cWdySS545BhD+KK/9/BYZLuWyatttjJZ9QHkDMhwNPldnL0+tOY3nejxGX
	 X2WI8SjyxRBHcB+0E963JbtQfThr6OQZtXEKjqVqlV0hJIoS/sQagcDHmUPXjpzYSow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798650686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yQYLw/bCzM3hPlXVGACCQJtJjUJibv45nw+X/XMuJcU=;
	b=FZcqKa+Gbim29KgrMAqIw0GzQ9JFxt2WahSQfXfPiEaAjqbZn9f57UMTkeqMMyxH7CLr
	 rKe1MGFzH/d62rfIh/OWHEQIYzHF/3oBpG3vGF3KM8FOesaqCtp46+saWLNRaxcXC/OLR
	 jP/SeTTN4DSsoPNpuOsFY/5AZF9qfOWeHm6dQtcxt6dwK8ORGFgiTmsOwVSuE81GSscud
	 ccJkqKto44zwdrNx+rLBFH06/IwOiezTqppa1Rba8ujQtnT5IMQtDSNrjY43k0yzfVfHE
	 OkZbkAZGZQazx/SMkZ3oaifa0GwEX1xMY5Md7q18yRWLwtjwkAxr6WOOO17dwifp+PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BAMTS4ez;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6555A606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 17:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6555A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BAMTS4ez
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bf379eea15so19734965e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:11:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798650685; x=1799255485; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yQYLw/bCzM3hPlXVGACCQJtJjUJibv45nw+X/XMuJcU=;
        b=BAMTS4ezULcKvcoC4IqZg9m1IxtWYzNVbBt8xMAFtKKOaIS3UkpKRM3DjPHNyhRrWh
         e/oDh1S0/N0tS22lOPWMHt0nGYWbCMLsClwSfitU8dINR0U12M74eeSozfVIbhTzlCZK
         Po+4eR6vh4Fjetvrc0XcUkl9Goz4g5qbHekS81DK038gUZTI8v5UKHJL599bTQfRZYET
         3x58AJrPmGsE5WAK1S37SGxTVl48BoUdSaqdjEF91+CAM4/BNhsXSWBcjYStB8Ds4xwi
         DOA/+rvJlpL/N4IY1aVkmdulET+HBWycpfiQFWOZXnTnswdTpVM+n3Qvo9JLQzbX6dzE
         le1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798650685; x=1799255485;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yQYLw/bCzM3hPlXVGACCQJtJjUJibv45nw+X/XMuJcU=;
        b=teSjKmDmXedvQhWijaB94eIfqs29HhZsX7pmApnzFzZrIAx2CCim9osnN+xgXK5WDB
         FW8NBB8Vhyj9PgkJsZO5aGhNLhDUeTy61/TCFU4twOBVdEx4H2LAtj55fwnkFKIcW1fF
         VDYmhZ9qxJP91HfipPen8NG/Bw/l2YGMTzdp6li2VdIZfsCxX7ZVm2jfLlxA21I3lqQU
         WGT137q83bNVEb7eDhZdbdhUTwDDgRtCdL8rtyEHs+Qs7BDLH9O6dKtqSqvCtVK2I+KB
         ffWkk8eWOljCk4XHY2p3vsSPO4hIRZqTC88bpUvNVVORKGoMSUyGmx50gfhxtPts2Tdc
         fXfw==
X-Forwarded-Encrypted: i=1; AL+hErGePK9cxYIfhwlY5ZCriW7dzRZ2NFwVKVK5dN2RZ5E2snob+SgCj14I3z8NG/Sx/AAvSQlZMtGeGe2rtIw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwIc9TCnq7EcjISa80CjR6VW/YnmLw3aTx/gxAsAYcTneyls/k
	TFVLBKzdo7rvJDgX3/lc0oYm6mhAPw5HDtkDlX9AiSbzQ2m78uelps80
X-Gm-Gg: AZFdTZevB9UpLribmD3balkTN4DCz7bowqM/dC8yerXDPyy+FbW/4IuzJqQzbQF9I7I
	hhGOoRPW9kFulFIe7TKrFANzqXU2YeqvrAzLSdvISpdEEJORk9qa5gpECqOWhvxe/xlNlTIVP2I
	1InawrEySK2zVBJ3VwDO0klGKInPpFvZuId6J+m5IUi4CqrQqMDOlobynaOeur/i8gXvva+r/l0
	1YmeCTtkvaS4WVn3iDBLErVnZaF/6S4BMKBMpiQUyOguiqTmFQsLaYYT7XYfqJQE6Kpt2T5F+vp
	DQCdrUFjm1yrmSz7XB/xolPUQJtbD15Fha7yj5uMSwEsYuMxufSKtEX64H7Ts58Z8iRekoNKdta
	/dcogOu/L/OzhRCjVd4cL0dzMh97ejv5PcUcz47XMxivcUAaRmJrl+b+y+7KNInDm/1nJYNho23
	Auv2Z2Fu2mXiTff/vBcfwpRRC7+IrqL8WvNce48FztnC7DEdP+dSzBBHKjWbY+7uSwON3BHxqv2
	lMh2pKVss1hFQqQ/Xg9+gf9/9OZp6y0Nevhiz8bIVin/V52KBTfRZjVtPMIB0ndgUMSVall+OQX
	04YDZUJYxW3Rak15PhK5z6b/tizlEpKLILz2jfjgcL53qDLirK69WaPJzlm8G+csAeTGOdb4cUn
	1wSUFBV9SBQCrirg6xfGhAyqrO5aLO9RRGQo2P6boVZuJuDTwDesPyolWbPZGvUQqBsNNPx9a2n
	QzfJMaXbsAhD1PHydmfy71KEiA2qxicMg+iAakF20NprdVfz4g/xKH6iDEydK3t/sH4ChjiYMCK
	ZMf7z+99MqwTazNcWPkndR3RHk9OmJgPPiAN51n718ilz5u6iK/q3egc/Q=
X-Received: by 2002:a05:600c:8b6e:b0:4bf:47a0:a121 with SMTP id 5b1f17b1804b1-4bf47a0a3e0mr2655565e9.26.1798650684773;
        Wed, 30 Dec 2026 09:11:24 -0800 (PST)
Received: from longitude (2a02-8434-fda5-4201-5e05-01f1-fc31-fa3e.rev.sfr.net. [2a02:8434:fda5:4201:5e05:1f1:fc31:fa3e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm61230822f8f.54.2026.12.30.09.11.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:11:24 -0800 (PST)
From: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
To: mhiramat@kernel.org
Cc: linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/3] tools/bootconfig: Skip unequal per-CPU buffer sizes on export
Date: Wed, 30 Dec 2026 18:10:34 +0100
Message-ID: <524be3cd2e29e8a26c55ccd989f39d6fd59e6e7a.1798650634.git.edumucelli@gmail.com>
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

When per-CPU trace buffer sizes differ, tracefs reports X in the
instance-wide buffer_size_kb file. ftrace2bconf.sh exports XKB as
the buffer size. bconf2ftrace.sh then produces an invalid write to
buffer_size_kb when replaying the configuration.

A bootconfig can set one buffer size per trace instance. Warn and
omit the unsupported setting so the other trace settings can
still be replayed.

Fixes: 2b86062a34a8 ("tools/bootconfig: Add a script to generates bootconfig from ftrace")
Signed-off-by: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
---
 tools/bootconfig/scripts/ftrace2bconf.sh | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/tools/bootconfig/scripts/ftrace2bconf.sh b/tools/bootconfig/scripts/ftrace2bconf.sh
index 72a4e7e..3ed9a80 100755
--- a/tools/bootconfig/scripts/ftrace2bconf.sh
+++ b/tools/bootconfig/scripts/ftrace2bconf.sh
@@ -281,10 +281,14 @@ instance_options() { # [instance-name]
 		i=${i%]}; val=${i#[}
 	done
 	[ $val != "local" ] && emit_kv $PREFIX.trace_clock = $val
-	val=`cat $INSTANCE/buffer_size_kb`
-	if echo $val | grep -vq "expanded" ; then
-		emit_kv $PREFIX.buffer_size = $val"KB"
-	fi
+	val=$(cat "$INSTANCE/buffer_size_kb")
+	case "$val" in
+	X)
+		echo "# WARN: $PREFIX.buffer_size needs equal per-CPU buffer sizes." >&2;;
+	*"expanded"*) ;;
+	*)
+		emit_kv $PREFIX.buffer_size = "${val}KB";;
+	esac
 	if grep -q "is allocated" $INSTANCE/snapshot ; then
 		emit_kv $PREFIX.alloc_snapshot
 	fi
-- 
2.53.0

