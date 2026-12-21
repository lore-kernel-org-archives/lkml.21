Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862804;
	b=lWtf+1/8Bsk6PhjXO/72C/0tr6uxsUvNwthHeK8BthQ5s7gzvNkLxFi8joBPvz1Ceoj/
	 PL9ZDLBhP6thMBHYA566FZ13LzDG9vWMaMoaR0U1hiogwPDTHNsvkvB27NqvpKpwc+2zx
	 CKo/cmsuDz4M+7TVSocxsLh9bakLA+WNbuoxwNp1T4rJST9kzubKUYw8HfIuYn0kF/oIM
	 RHY4VoWO8ZPmBaA7rYQsKc0mCB0x5oBgeyQ8bMgY5+CXo7zNwz7AxrrD+hncAvn+yott5
	 O97VmdfFYd0oKqRR2+AxxO+R6rShVBXG9VXh9UM2MAqeo85KiPQ0w7s8rj/4NN623mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=GR0txqhYQ34VgrjHQxp5MOfdMWwz4wmoz0EvECHWDaU=;
	b=0OEd1QG4uiNjnhCBzXIKK1yfkWmY2nSsXmrfhvYNKQ0dFtThTv+mF50LYpiAf1MzuWUx
	 N5aHv10qcnbilEvhQ3vzIPABfD5iwRU/qLXYf9KNySmoYXn1kksG40AFVJQWMVDaxi8xq
	 TIRj8E/qtHJkzsIPgBGEfpsTW1O+RATQ/0npf23F4IKFg4bNal3PPvxQc8alcAKvzQgaL
	 hD9VUaQPMcZt7nAs3T4v6h+GvjUAwwW/NhqN5bIoJzZWJoTXzESfvVzufbMJxZz0BHmjb
	 VuskdTt4wt8DthUruhGn4bQHc7MbyOiBNlPYZKufTgTOuoSb2zwdcNDBGG4Zm910poQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=krZh6pqz;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C967D606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:20:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C967D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=krZh6pqz
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38abd922fc3so1620297eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:20:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797862803; x=1798467603; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GR0txqhYQ34VgrjHQxp5MOfdMWwz4wmoz0EvECHWDaU=;
        b=krZh6pqzd/2D94+x0LNnHLx8Ebo3FN7qqtSjQOTN5aRM79AxDCM4/8AHaRnybtZglr
         d2cr3Qy0G2eIOmWt+lCpvZD3zvr67u0P+qO3yX+DRxq+xy+54IrFT2WaOU0fQgfu3NuO
         2vdjroQFbb7iOxq3SfN/Rb7mQOeWgbPdzh0nQf6O6sKZ7XAG79HHyhD/jgGFn9Sfe1FG
         y6xjoTJXo1iqEA8whGnNgK1s1FsYPYJcHM5Tm4fZTojTKaMK1gWSZNwGiS41+kuOv1j3
         EDYymg8XrLdJigh0i0Y97ABXaAP2CM3+NXaphCwRgI2cI9JD5Ockj0xSItv5RKQhuwi/
         9u7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797862803; x=1798467603;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GR0txqhYQ34VgrjHQxp5MOfdMWwz4wmoz0EvECHWDaU=;
        b=jz0AWnuwgCdSPI4n/hnpyX6/QladF8GUFzPbrZS8hH0TEgnShSO74hf+sJwXSEgWXd
         HfiVJkTKmsy315dn0N2cS2XTWKH+rkR97mZZM6gSf5LNE5Qadl1Pbk6umOJB856kln2C
         eEorbonXRh5UfL6fQhL6JE/NxIUo5IAZNxoKQ1rCzf1Ole8stwPuKW7CDPW9SNTE1NN+
         lJWj266Qvs29bcStv2VHb0vkUKQ/awniHL9cTDmqdH7BeE6D/LbNihrDG5ikyQOyz8uK
         mpDtefn6gDbgiNEgthYwNpz4qCqIp3882m2dsG+C4rNMzOelTX+rnj8liOgFIrYllNHs
         fJ7g==
X-Gm-Message-State: AB4q+uEulsHexx0X7+dQvdprUkttc0Y3c4LAcA/Avuybr4XUEJ1re/w7
	ZpPrXHWIl5+gIHJlvRIsbd8mfIt+Kg3YP58PM5xwd68wVGncTL10xH/+
X-Gm-Gg: AZFdTZd+K1uyV/yJyhhSR8A/JrM+/2rCoj7Kb0FwX00MXwM3quHc1jiBpBxT0WCBYp4
	fBCR1yQitaic8kMYPAKZQTrap643ktpy+hyog9YXbc5g9PaC2ITY4on5hEGlil0Rh7gvR8c+aLY
	CZZQYcJ1YZoS6/EEj4vdbIpvw3tKl2ASNJX9c50JhbhRzPun4jf9gOZjmmA8W76BqMXaPsHwz54
	WBhABJvQmBmL3uIiQNBiVMDSTUv47Rk0+/sWFRBqy+b/s5plTS2+OH63/QxnR+L3LzBIw5VpAW2
	OvxCHhiw/BNkOqvnEDGQ9W12PsZubmFdgCroxXiyc6lUJeRnFm7ZZAHWzze/O01IOLL72pLW8bm
	dCfxMOO/i06GsfpgPz8beJCrZ49XvfMP4XW84t0s0Y2lMPAy4RcX0zDmZv7371Y8fH5qjATOXuI
	N+McKoZ9jWB91nJHbUYaPXavvw6jiL+5WMwC9jFWDdIFcZ2pPv9dglvDcuSHXPNWg4wreIksZRe
	FMUL0UF3lpxDsV2Dw9i9qUEv92kozRpBFvIo8rfEUseIM3y/2oAqIfa2FnYTe204UjDC9AXtc97
	lG7LbC7kC4j1f0Fo7OMA0NWfvKFUKiV4Oj314FtYa44KRow63p2cK+nZIFqWSVNDteDKyEcBFG9
	XHWs9gHYQ3KRIOrCt4EaJFuDHsw9obVb026+0
X-Received: by 2002:a05:693c:88cc:20b0:386:a193:7eeb with SMTP id 5a478bee46e88-38a9a38f890mr6585114eec.30.1797862802662;
        Mon, 21 Dec 2026 06:20:02 -0800 (PST)
Received: from ub-linux711.fyre.ibm.com ([170.225.223.17])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ad0c3f7e7sm1742942eec.15.2026.12.21.06.20.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:20:02 -0800 (PST)
From: Chelsy Ratnawat <chelsyratnawat2001@gmail.com>
To: luisbg@kernel.org,
	salah.triki@gmail.com
Cc: linux-kernel@vger.kernel.org,
	Chelsy Ratnawat <chelsyratnawat2001@gmail.com>
Subject: [PATCH] befs: fix kernel-doc function name typo in befs_read_lsymlink()
Date: Mon, 21 Dec 2026 06:19:41 -0800
Message-ID: <20261221141941.193105-1-chelsyratnawat2001@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The kernel-doc comment above befs_read_lsymlink() names the function
"befs_read_lsmylink", with the letters "my" transposed. This makes
scripts/kernel-doc emit:

Warning: fs/befs/datastream.c:131 expecting prototype for
befs_read_lsmylink(). Prototype was for befs_read_lsymlink() instead

Correct the name in the comment so it matches the function definition.

No functional change.

Signed-off-by: Chelsy Ratnawat <chelsyratnawat2001@gmail.com>
---
 fs/befs/datastream.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/befs/datastream.c b/fs/befs/datastream.c
index 97719a7c7e40..d4182edfd754 100644
--- a/fs/befs/datastream.c
+++ b/fs/befs/datastream.c
@@ -118,7 +118,7 @@ befs_fblock2brun(struct super_block *sb, const befs_data_stream *data,
 }
 
 /**
- * befs_read_lsmylink - read long symlink from datastream.
+ * befs_read_lsymlink - read long symlink from datastream.
  * @sb: Filesystem superblock
  * @ds: Datastream to read from
  * @buff: Buffer in which to place long symlink data
-- 
2.43.0

