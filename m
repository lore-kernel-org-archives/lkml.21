Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796106041;
	b=R/z7BPOYCuATvDaPhltDDya2dKbXyGq7w6f/Itdzy7muSck9zPTw5PoJtEuCqIokT+XK
	 PfAdUZV5ekvCl2pdqgoCF5D9RD7sk9z4Cz/5VCx6/xDy2l5FmD99ZdH47gW3LWw8zSaeN
	 wKMCKBEpPFNahka9opQffyV4m6jLBt8alicscQr2d7k5Bw+fuBoPo5bw/O08TwufpwEu4
	 0+FK3xo3ZCUXYpQM7yvul+1e8rCE/vWulBEc8v5rVorEfjieuDJOCsHmAusXLcFrLNF5u
	 MFzISOCaEfumlqi0heGh1VOJ0wmNitNAxgZdFqK6BiGs2Z6G9f5/6Y9qwQM/xTWea9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6zPJe9+bmRjMOmMs4Mj0KGDqJ0Rvtuzuognr9OtCzoE=;
	b=HLCDi+6a7ehU2X68n63ocqfmrPx8wtER6Pf0p6wcSPqbkx2osCq6NGumIoZT372X2qMG
	 4Rf7a2SSJda+B80xC3rfs1woNET8KLqpRBcoVwcEgJbLcT9NAhxuFuV9VegsqEJWviBSi
	 nGhfaYagkw2ai+tUfZ5Xpo0tPil5UvFwVFdy9bemdRYiNodtFOvF2xkdmO5eWosD9K+8i
	 ISl7dV5ZSPhbUOB2CkGslEnrkQMJ8WWajbi1zD/9sSjOxFnzdHTIVfBP0/SGW77G6goqp
	 hyCIP1u6m0yNNkyp0ASQefCqhKmpplkVk28D5Lzqvd2ub2TPlOeq6pPXZHUBYcnpE6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DepwLGY7;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8930D606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 06:20:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8930D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DepwLGY7
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cdb2e0062bbso4193099a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:20:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796106041; x=1796710841; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6zPJe9+bmRjMOmMs4Mj0KGDqJ0Rvtuzuognr9OtCzoE=;
        b=DepwLGY7oXraZrauCc4GGd7akpox+OWQGqBEXdkZ+MOUDpy3shWeDdAFGPPGXcZjOt
         4K+st6EWWlsgI4SqVDm4E93//aVM+AxgPxqeWnoqxCkNNXftbkvTgTgKJ7qiJ1g1+BBK
         nxNbqaXjRsR5gIsUvedblO/wBSjNv5ZLt8do6NcN+sy7Hk3C38rmBiQvJxkNKfJAFS3r
         EOfGtHRF1GmDVpY8oqaRMbCr9cooi1MiauzqJRTCECesOFE1xd2+xyLVeB7zJ/pENK1t
         UMoY5y17ocpSM7F8LbfzizV1MFe7vQF+TR3VciHc8xTPId4zUIYV2rmcSwS7t4eOA7Cx
         43zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796106041; x=1796710841;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6zPJe9+bmRjMOmMs4Mj0KGDqJ0Rvtuzuognr9OtCzoE=;
        b=v5PhaReipr5jC/vpBwjiGFOPEdtFjAP8BvcRF/mwHQvZPvXZ+vaVNtgZ92HYi3LLXW
         szkzpywYfe44RbL4kusG2a9S4nUZiN7Tr24S3a3YS2jztWrw9boEJrDjQB/Kka3J7lQN
         cHTTQm3No3sp/jsElTVSzXyVW89rOzppkqSAn4QNXwyQiitsgidKIgk41y+pPKOEl6G9
         BU2hYS7wGCvFYDjoOlqHYsLuSLwqhiw9EtgNSmjMdeHtLHPDQwK8qKSx0kVr5zfWrn9A
         JM40zPBdyEjTTd+tKVD+hWJX6bGelYRZnBhpuA75dUeFS3eVWZAcswOys+na9PvRcN5z
         fiNw==
X-Forwarded-Encrypted: i=1; AL+hErGeH5mu5DmAAJxGy1oPpDbfXikqRW0O6CYJUZxlk/ymCyudiIp82OGEywWv0HKZKLnPzW5vTiAlLXma4/s=@vger.kernel.org
X-Gm-Message-State: APuU4Z8KDRJffmY6pyKYSKpeCTww+geTksnjTzE3Qne+ygl/91oZ4Vpl
	Njgl0O+9wzgN88sSoitBmsxXtFGJphFSrGBVULXJrZcI0+6l+eIQMloU
X-Gm-Gg: AZFdTZfud8lYlnYhGoUQyWj5Lz96Vux28z26tZ1t7xkRfZX9tfvYXNQ1/7dmWLhrjG6
	sW0X8Ug6dlWO7P4W4xff9gy005/Q7DmcAIDxukVJpcNP+/kA7TgO2QGHvyZss3jx6AN75Z614oD
	GS0i22ojZj2VEQ1MxnuHHPGyA3Q6CSxgFCYcRZfSTUcHpH374fDrAmVJKxmD7+AglZkuFQsubps
	umeT98pfLO70xZQd1B/mTeqf0bMdPbjcQsh13xMjnGNsyiK3WFGnb6duaFHAWjkbgxyCB5qk5Qu
	N2GmBadFOnPLQ9b1RcrrePDTCMz1L1nbfAtTxUEKLHITVB4rufujW1nYh+goF+jalgpP5eOf8Ip
	MYF+3BxESgwFWxmkp+ozIg+c9TTGBg39Y0p7Sp5lBQPszzHdC6Zk8HQquFvR1tq3LeWZry9xla9
	+Ds1GOgKh+nk1JJQGFgc1OWi7i1WCwpM84vhxiqSGtOVuAncioWQKxi4sK2ef2jRDyNuuvBoCtS
	PPtb5qtoP4fNmAfPp4zs99KLdJx0pBBhK7+FW0WlqxN86MXeCMn2dcn17Lb9v5/rc5kWSwcq/Pl
	NxpFtB7rUR4ndRhxo21IZgteel0izl4m3t9u/O0zikQKIf8w5ZVrijYX2O7MdbEYo5AB3CJQW0G
	ui8tEy6TX8KDLdsUVj7J4DzAK8aIE
X-Received: by 2002:a17:90b:2701:b0:3b4:184c:c20e with SMTP id 98e67ed59e1d1-3b41c7b6809mr32464038a91.4.1796106040780;
        Mon, 30 Nov 2026 22:20:40 -0800 (PST)
Received: from DESKTOP-TPPBPA1 (36-226-254-86.dynamic-ip.hinet.net. [36.226.254.86])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm57913883a91.3.2026.11.30.22.20.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:20:40 -0800 (PST)
From: Lin Tzu Yang <rongh7426@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: Griffin Kroah-Hartman <griffin@kroah.com>,
	linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] leds: trigger: tty: fix overflow in ttyname show
Date: Tue,  1 Dec 2026 14:20:37 +0800
Message-ID: <20261201062037.880601-1-rongh7426@gmail.com>
X-Mailer: git-send-email 2.51.1.windows.1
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

ttyname_store() keeps whatever the user writes, without a length
limit. sysfs passes up to PAGE_SIZE bytes to a store callback, so the
stored name can be 4096 characters long.

ttyname_show() prints it back with sprintf(buf, "%s\n", ...). With a
4095-byte name that is 4097 bytes, with 4096 bytes it is 4098, both
past the PAGE_SIZE sysfs buffer. Reading the attribute after writing
a 4095-byte name gives:

  BUG: KASAN: slab-out-of-bounds in vsnprintf+0xdd8/0xdfc
  Write of size 1 at addr ffff00001281f000 by task cat/114
  ...
   sprintf+0xb0/0xec
   ttyname_show+0xec/0x140
   dev_attr_show+0x48/0xbc
   sysfs_kf_seq_show+0x160/0x314

followed by the "OOB write or bad count" warning
from sysfs_kf_seq_show().

Use sysfs_emit(), which never writes past PAGE_SIZE. The other show
callbacks in this file already use it.

Fixes: fd4a641ac88f ("leds: trigger: implement a tty trigger")
Cc: stable@vger.kernel.org
Signed-off-by: Lin Tzu Yang <rongh7426@gmail.com>
---
The bug was found with a small fuzzing script and the fix was
written with AI assistance (Claude); I reviewed and tested it.
The patch is against leds-next; it was tested in QEMU (arm64, KASAN)
on configfs-next (2e0fad9d2eae), where this file is identical, using
a uleds device with the tty trigger. Before: KASAN reports and the
sysfs warning on reading back a 4095- or 4096-byte ttyname. After:
no reports, the read returns 4095 bytes.

 drivers/leds/trigger/ledtrig-tty.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/leds/trigger/ledtrig-tty.c b/drivers/leds/trigger/ledtrig-tty.c
index 3725571144..3b8b269891 100644
--- a/drivers/leds/trigger/ledtrig-tty.c
+++ b/drivers/leds/trigger/ledtrig-tty.c
@@ -67,7 +67,7 @@ static ssize_t ttyname_show(struct device *dev,
 		return completion;
 
 	if (trigger_data->ttyname)
-		len = sprintf(buf, "%s\n", trigger_data->ttyname);
+		len = sysfs_emit(buf, "%s\n", trigger_data->ttyname);
 
 	return len;
 }
-- 
2.47.3

