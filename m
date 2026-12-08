Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745995;
	b=WHA0VB69ZBzWGeUuj+/7M2ojaq1qS/ljWSiF5UbgDynnD51jsxSgCS1KFZW8V7zFb4A2
	 3gs30wZj0d34bfccAypkC9MWWA3DOwXhutoY0YdWf2CnUmRzKBsYjJS9PbcqnETydXH9A
	 ndB9NgjZuuEKSTxqoOttSTelw5OAXAAq8xJqr2cEZzPuKTObhjSyzJEX0NIIkYf6bkbye
	 dMWiOnnHRdblSnJVnSHTabKeYKAPyfumdCDms8XneayKaj/HJXVkPXf2ll0VhCEpM8k+t
	 MvIS9vLNJAxF6oK6oKeXUtE3m9ZwAHWzYxRo28wzoxXmmQ6lKjBPzm1uGGfvDbjDaYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yDmP5FsbnlCHt/SNXAYvLntKHpvdhxP1BmoYtc5AkGA=;
	b=An2c5WwbJnjXU1Y0riCxXIilSxw2TSBwmLlzd95rmSqRJEC9E+sTiqbIJyTjhHriaN0G
	 0UqpKtIuCP55Z7yK4eTsti1G/0Zjedj3WHsa9BikPwSiRckFsB3/sqVkN16OfsKGkBfh4
	 3XsCr3O2xs4HKG6Lkprs3kiqNI8ga3x0+fDY919bMWy8rfUJ4HoGv1AVBuzFgk1Lwxomo
	 ibl1fnQaUIZqg5728G/02rBJNjgtmFfMPv3I6pGANiJHsPfdQBwMZ1zfnV+7q6wbhsc0h
	 LSM6CU7YDaELpdQhTxnctDtSiwL6ro+W7VU6aHkJ8ub1JYdlyfBXNT5ACzZXTO6jgAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=amOoiJ0a;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E584E60A260C
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:06:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E584E60A260C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=amOoiJ0a
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so11184f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:06:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796745993; x=1797350793; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yDmP5FsbnlCHt/SNXAYvLntKHpvdhxP1BmoYtc5AkGA=;
        b=amOoiJ0a6EfdWD92mTgrmSOSgRDsgQ+vwPrHtLVg7/cw2jqedY6d+uFgPnShdMIjdj
         priHfcHp+lmT2qRDWnPZac73nwUjHuzSc0XutmNHPbLytviXsw+rCF7G4nKt95YSNpZa
         vRw9AQUp/7GCyeH5a3ygG9OBNRYkL8RinSRR9FOA9xPpErA0OHVXRfY6+ECXjvtdaPBZ
         oQGSh3QG/Hm1C5awzSCznNnI8qHRFdJWgq5l+ZSflYhj/9VfQJClcoB8Lv1CmMuNPCPJ
         vvOt+zJMHT5SYI3rw+ef5az2sa7CUA0On5/yfnmLnF6VkujCP1yNTqEk1403a2FJkEwt
         fZMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796745993; x=1797350793;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yDmP5FsbnlCHt/SNXAYvLntKHpvdhxP1BmoYtc5AkGA=;
        b=WWFmjySNqAIZjPkLvT99h26RLiMujuPVnmuR81yBTIrYwBDPhSSFw48/bgxsFYjCVj
         F3NQ7itLhjBCO8Y/ulz4tRW9H00DIxuVZRP/619CSci/AbAddJo/81htR9d03Mc3Jdva
         v0eiFtNqThfMR4MZrR5OM++CF+Mbhug8dCd9+Yybp5NPwrgNpLE11WBkTKkHani69HN9
         vsrEheA+XmRf0BINlPTfu+B73vTrmSzN1qMvf0HWkO0gu0tUEbGLf4kMos6/XpkwHpbJ
         XAdHcqyEDwW+85ri03iKwBM/42PqRZMFj0iUKnA9KswguSBDfz63rAA5fIT4u6ETxQ3O
         ls9Q==
X-Forwarded-Encrypted: i=1; AL+hErGlpLIGKis2BesUe2WUnPi3SWYb7lMg3MzkKSzevg+8FkyCqfJ4X91J/p0YlzkvJHd7NTp1TMnBMex+u24=@vger.kernel.org
X-Gm-Message-State: APuU4Z8MbAQOG1CP/bJof56eRBONbVmOfy/t/EU78IdMYWSNLsU4bNyF
	RF5JWIUKVoMrt4xbCgcmwYCP28v1cf/QmP4E3yZl5WpG8M3Uid1s2Ve3
X-Gm-Gg: AZFdTZcNXjECqOl+JhNktRv7ZMRiC39ayKQKcIXHG1kUnjDGrWaN8D7aMtjQn+PlOVf
	VmFvbSqDgVbEI6Jy5ZURHZQzN38EUjrXf+X8dSFcZeLE1wQs7MUgbGqd9D0xfp6UgQOMCWgu3CF
	9KfgdvSldDDwe0QVt8I9ImviLT4G9cZinwkGxoN4Uasxjt2n4acBwdo2S6lVLKebovB7R9qnxK9
	bhzWqCEFBxcFCE8HNWdpZqTgkjeku00k4XZ8sGQbnlRccLBdij6nZpyA+gO+KACgtPnA8EiOa5q
	wyOneYhoC63ENodzMaXycBgh7z+8OCvdb09GPxrKRwxHqKorRm55h40jxw1llLnrm+3wLCevkkc
	8+mqvQpZdaCdq3vCdoUJSFBXzx4joM48/c8qu/ESRVMPNVUXf52tgBmZbkiLIMCVayceLoYl3i5
	o3mJhOG4d6+lJAtWdeIstWMSX6lIZIpR8qM/kbkWRL1QgLBFPMTxAfO7fUQws1wvUYBhjbnfaR7
	TgapahRKGAThbT11eA6pZEjcwSnVmXEKdkHKOi+rr67tGXZ2TXC/3XCIFAQ5xcF9bZhoHLy6Lzq
	mSijVci9h8YNEn3Iq5jChnEQjSGY5W14S/oI6ZOWBzYsJHMpcyQ4e/yV/FJ8t7ooUMdWyxieWhs
	LKuI256jWsXGn2G4qZqEMczdf3KquKvaaWja+GKHITPHn2i0vwm99AfsMcQpSviq7pnRAz+WhGc
	J9ZbNEWbVbJgX84vpy4A1+NBiuVjVw4iLcZY127P4=
X-Received: by 2002:a05:600c:3113:b0:4bb:5e6b:49e with SMTP id 5b1f17b1804b1-4bbeb87716bmr293689685e9.6.1796745993246;
        Tue, 08 Dec 2026 08:06:33 -0800 (PST)
Received: from Mac.localdomain ([188.121.20.5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3c0sm32739960f8f.11.2026.12.08.08.06.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 08:06:32 -0800 (PST)
From: Mateusz Sikora <ms1qaz@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Oliver Neukum <oneukum@suse.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mateusz Sikora <ms1qaz@gmail.com>,
	Willy Tarreau <w@1wt.eu>
Subject: [PATCH v3 5/5] USB: serial: ch341: use more read urbs
Date: Tue,  8 Dec 2026 17:06:26 +0100
Message-ID: <20261208160626.17200-6-ms1qaz@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208160626.17200-1-ms1qaz@gmail.com>
References: <20261208160626.17200-1-ms1qaz@gmail.com>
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

The CH340 has 32-byte bulk endpoints so with two read urbs only 64
bytes can be in flight, which is less than 0.7 ms worth of data at
921600 baud. Characters are lost whenever the completion of a read urb
is delayed for longer than that.

This was first observed on a Raspberry Pi 4 where heavy network traffic
through a Docker bridge delayed the softirq that gives back completed
bulk-in urbs, on the CPU handling the xHCI interrupt, by up to 1.1 ms.
With six devices receiving at 921600 baud while Docker networks and
containers were created and removed in a loop for 150 seconds, the two
CH340 devices lost 392 and 398 lines of output in about 220 seconds of
recording, while a CH343 (cdc-acm) and three USB-Serial/JTAG devices on
the same hub lost nothing.

It can also be reproduced on x86 (Intel Sunrise Point xHCI) with the
same kind of load during 135 seconds of a 180 second recording. A CH340
receiving 24-byte lines then lost 335 to 436 lines per run at 921600
baud, and 681 to 703 lines at 1500000 baud. The largest gaps there
correspond to about 7 ms of data.

Using 512-byte buffers instead also avoids the loss but had to be
reverted as these devices do not send a zero-length packet when a
transfer is a multiple of the endpoint size, which could leave received
data stuck until more data arrived. See commit df7b16d1c00e ("Revert
"USB: serial: ch341: fix character loss at high transfer rates"").

Use 32 endpoint-sized read urbs instead, which gives 1 KiB of buffering
(about 11 ms at 921600 baud and 7 ms at 1500000 baud) without waiting
for short packets. This is what cdc-acm keeps queued for a device with
32-byte endpoints, 16 urbs of twice the endpoint size.

With bursts of 32 to 128 bytes followed by a pause, 512-byte buffers
held the data back for 200 to 800 ms, until a burst ended with a short
packet, while endpoint-sized urbs delivered every burst as quickly as
the stock driver.

With this, nothing was lost in the setups above, in two runs on the
Raspberry Pi and in five runs on x86 (two at 921600 baud and three at
1500000 baud), nor in three x86 runs with continuous traffic through the
bridge at 1500000 baud. With 16 urbs the x86 setup still lost 6 to 13
lines at 921600 baud and 237 to 279 lines at 1500000 baud. Note that at
1500000 baud the buffering is about the same as the largest gaps seen,
so there is little margin left at that rate.

On OHCI the host controller gives back completed urbs once per 1 ms
frame, so two 32-byte urbs limit the stock driver to 64 kB/s, less than
a continuous stream at 921600 baud. Reading such a stream from an ESP32
on an idle Allwinner A20 for 0.3 s at a time, the stock driver received
19.3 kB and this patch 27.0 kB, close to the 27.6 kB sent at that rate.

This patch and its description were drafted with an AI assistant
(Claude) and reviewed and tested by me.

Cc: Willy Tarreau <w@1wt.eu>
Signed-off-by: Mateusz Sikora <ms1qaz@gmail.com>
---
 drivers/usb/serial/ch341.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/serial/ch341.c b/drivers/usb/serial/ch341.c
index 569f4aede..c9ac114b8 100644
--- a/drivers/usb/serial/ch341.c
+++ b/drivers/usb/serial/ch341.c
@@ -868,6 +868,7 @@ static struct usb_serial_driver ch341_device = {
 	},
 	.id_table          = id_table,
 	.num_ports         = 1,
+	.num_read_urbs     = 32,
 	.open              = ch341_open,
 	.dtr_rts	   = ch341_dtr_rts,
 	.carrier_raised	   = ch341_carrier_raised,
-- 
2.54.0 (Apple Git-157)

