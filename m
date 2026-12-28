Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798445456;
	b=RUpaAXlTb/xvI5RknsgOuU9Irwyf6SWVpKiKvDdSfTyTvb37HR1LkzMr2tx6O/06OdKS
	 dDNwi1EfUFvUeZvmak2NS4/b/CLtngX3L83qk8qKz2s+m9KTkOqR83LYop6HrirXhxNZk
	 zkMJs8aYXU9a7Xg+Uv31g1O6FFziUzcFgo14hFYPyCPIye/vWnMxJjIwnrlpXHYE93egi
	 V7Ky1TyzLoNYfkWq0xgydNOjF3n3Bywq4fb0bPfLfmc1DbConfNlf89UH/JZwMK+exzJx
	 Rn5lA8+4u0ziLPRuWp/oiCk9ljz/qkTnf1gLyN23XDPuHX7YOqRYUfMy4FlmOU5qUhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798445456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7s7uC6fo0I439l1huyidEqDMiJGe6/R7Q02TZN7gXYE=;
	b=GpQE6vqoCyjD+ms7WNJiN9nTt9ek7pK4LYginJ4Y8CzNLSKP6ixtcF8y5teLlh690ABr
	 0ccmcttEpneVlvrWeQKCIEvTQ+0ouRisTksH7LzL1WTwlCNGjnXHvk2OvSSehCeRuyEPx
	 n64eBEQzaARlupcR5nWUgWhBOpwEtdI8NtXWzjVg8R+w5t7sBsDQhBJknidu97sbd7Kbe
	 7XC9wuEPVwWN5iQy3bnpwvoSNnWyNKy2pPH7YNYuaGegTf92YuR8xIPJ74pQQ60pXd7yG
	 kqyUMyuSIJuyJWZShRhP43nDE6E9my6mWb3TOzcvLPe9mpuOepgFABtkiArULtgOvsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SC+S7hQE;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B819606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 08:10:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B819606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SC+S7hQE
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so7248833c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 00:10:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798445455; x=1799050255; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7s7uC6fo0I439l1huyidEqDMiJGe6/R7Q02TZN7gXYE=;
        b=SC+S7hQEDBMPGxXNrkSyGVkLDU/Styzz3z32YG8NNEwSgYxUZOVI0aY/+8rVmhJLsk
         5BYsaxmoZFgsymQNcFmNCIhnWVt7EFKjPuiykXpJEuV6KhX+9nRHzbVkRSz92cIt762T
         nv0HKnPD0A/M5IFJOXXQnuOwmTCtGoH0M8LSibZjMPfkSKYNQ8/wJh7rOYD21eKh1H3h
         zCEXMXzUiIEx8r1W72+J6kYv/Yn/uToKIe6GAukFf5aFzY5yhGRbKe3+/aQ90/dddXAv
         7YHCeOxcCMSGSineeRfJ7PQcfZ1iUJRbz8V0jhsVSJn7CzkaXwoK/rR6105o6AcC7FoW
         wA2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798445455; x=1799050255;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7s7uC6fo0I439l1huyidEqDMiJGe6/R7Q02TZN7gXYE=;
        b=Xu++LX7eP6A1svdtzG958N2dp+Kmj6niOjS4ESt2PtSa+YtfHrmZimpOgwwwQMb667
         M3pwA5IzG6rz0uYWP1AFvDeVFGJWPjpF+z+4FgQ7xJRq+Nrg71XMXCy6GNoWaGTgvYTr
         9SOtxWOflxfK7o1HR77d2Gu6cpM23F12BN3ADHxqzaF3oOAhFPr5V0cN1QL7dyJNg7wJ
         b75mRrHyApIth+neFrObhf+vvejfe5D07Q3WC6Ip2AjwNre7CKH5ORuFjskQB5Bd6i5S
         362EiWhSs5o9ag2LXHWAUKg8oSumdI4eEFTL3lkRcQOzupkAx5b3O79BOidbQ/40VH/f
         nv7w==
X-Forwarded-Encrypted: i=1; AL+hErGmkFu1nSToP6z3ikSYNCI7qn4OHlZ8QO3NqGjnOqEPTTDe7RTQUqv7/jVa1FqKPuc7+NncWmuMYksrarE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDXQj6jWV9+IwBysijUi8u+ou2xkK4wkBlSdwSwcl2WeE+07Iu
	qQTmltFmeIKEV8iUAHJ2rMCPmEoHVOxOHZ9PlFwmShTYuaYSGzbIClLR
X-Gm-Gg: AZFdTZfSSfnHQgZoijwRqGAjyt+iD7AIMvS7hMxgMV5+Yt6hSAv8Xr6OQnSuERy8l15
	AaWjBu+1eADhHlyfCCxfOFo3dH2EbvCZTO9XsbvGSlmvK1KL0mqNnVFCC4eDooGPuUmw/BMhw1b
	7i5cnzFQbwMxZr4ttRRvdfjQzpG056auEbkYuqxCoqczinm9ZkJSeuej1r0W1O4nGWmFu2StFQP
	ZZ+N80wwwuNMCQ+OqGl9yZOEo/SPanwiOf/qaFVUxyG02r0wtMfOlA+QgxjODRPVXJ6NRbbNPpY
	4Hk4Mt9D7WHkUNu7u/sxO7YTCxihxMDOucfZO1rhB9osa4k4/EcrukHDHP0CHeQr/9wMDR54jqa
	AmLgLeysRiWWmyxpM+ubBx2mANjdpt1eQpfngZpBypXRyBvlYTpimU/Q1YP8iPS64p+MVLscVa3
	SPd4fSk1KOYbFywWupYCDBZMM2VHj+LuTeSf2CXs2F6pO9SVEfDeZvlxiV8ZlxDMUVJbVwwHWNT
	L5oitTYryjOofHnjKbvPdhsaOU+uMIsc91h2XSWMKbOVuns1KPRsj36brfmRQhVzrh84j+2EDUV
	7GC5XXUU2N7IvgiCpdd3YHVXCik3+e6aNYQHoPjs5oZTwKVQyN+EqTYXfyvaY0NTR/n89OYwCoo
	PbpRavn2+xJT6eVVGQKmhpRcmf/2vvA==
X-Received: by 2002:a05:7300:3241:b0:386:c960:278 with SMTP id 5a478bee46e88-38b182ab6e1mr29923376eec.17.1798445455291;
        Mon, 28 Dec 2026 00:10:55 -0800 (PST)
Received: from tofu.. ([2407:8700:0:53ab:15a4:6025:1837:c459])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm33588029eec.13.2026.12.28.00.10.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:10:54 -0800 (PST)
From: Alan Almeida <alan241093@gmail.com>
To: Oliver Neukum <oneukum@suse.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] USB: cdc-acm: send ZLP to Uno R3 clones with a fake 16U2
Date: Mon, 28 Dec 2026 13:40:24 +0530
Message-ID: <20261228081024.3703-1-alan241093@gmail.com>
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

Some Arduino Uno R3 clones have a USB chip that is marked ATmega16U2 but
is a different part with its own firmware. It uses the VID and PID of the
genuine board (2341:0043).

Its firmware passes data from the host on only after a short packet or
after 1024 bytes. A write whose length is a multiple of 64 bytes gets
stuck until a shorter one follows.

Set SEND_ZERO_PACKET for it, so that such writes end with a zero-length
packet. Match on bcdDevice, which is 1.00 on the clone and 0.01 in the
genuine firmware.

This does not help with another bug of the chip: it stops accepting data
when a single write is longer than 1024 bytes by a full packet or more.

Tested with v7.0 on such a clone (marked MEGA16U2 2248 PH M3E28Q): 64 byte
writes to the Uno bootloader get 32 of 32 replies in three runs, and none
without this change until a shorter write follows.

Link: https://github.com/iwtga/uno-r3-fake-16u2
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Alan Almeida <alan241093@gmail.com>
---
Changes in v2:
- fix the indentation
- move the entry next to the other SEND_ZERO_PACKET devices

 drivers/usb/class/cdc-acm.c | 3 +++
 1 file changed, 3 insertions(+)

--- a/drivers/usb/class/cdc-acm.c
+++ b/drivers/usb/class/cdc-acm.c
@@ -2071,6 +2071,9 @@
 	.driver_info = IGNORE_DEVICE,
 	},
 
+	/* Arduino Uno R3 clones with a fake ATmega16U2 (genuine: bcdDevice 0.01) */
+	{ USB_DEVICE_VER(0x2341, 0x0043, 0x0100, 0x0100),
+	  .driver_info = SEND_ZERO_PACKET, },
 	{ USB_DEVICE(0x1bc7, 0x0021), /* Telit 3G ACM only composition */
 	.driver_info = SEND_ZERO_PACKET,
 	},
