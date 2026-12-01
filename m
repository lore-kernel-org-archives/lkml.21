Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796157393;
	b=pEWRlAkjAxDOJW2hbLnJlaY/skiTi58fSXbJ4ALlw/m0pn/hvG5pvVJSDdYfaNZ+xVZQ
	 QkBkp42eU7dCMJkAyjJ7F1Ob7bx8hn6cIw1NN21AfOJFcEAZZSQyIseIXNy4MEsgi6ii3
	 pDrTEpxroIpw+SpbHYAFKrv+kJfDOCvwc7gWNaEPqfYXO0/t5624bFBomtjZ26cqoK/nq
	 zRZjajcGukwr5cV8X/rX23Mz4aU3dK53AgrAcV9iBm+NMo/CNrCbmz8jjdHZ4mlRsf7VS
	 vsSY8H8IE+Nto45Os3Uqw6iERaCOGZ/Yrlk+GRNbAvv/MfEsf5vVSwZ8Av7rSK6UXHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796157393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=uZKB9+92J6XLes9W/DM5Ec8KhrAqKkWE6ZPIYMk2DLY=;
	b=mFo7HF5S1363Mhu0i7hqcRu0eKhOdk3PyNt8o3nzLgZe4E4ZMgadTBUVmV8Idk13p36m
	 OF+18gpKOJ/Z+aIrXdnYFvRu1lgrXRnHs71mJtpcg5KQlhXKbBZywBd56cJQivUa8Fp7O
	 M8y+snlDbXGZMv2cdsIUSG2ZSovpD/BvgD1eAjjEYYDAGUWOb9yUC06zK8kgfR9OY/B/O
	 3tgzbemj2hGAelAaJ0OhrLjECVWIxzz1Rrbf+UpNbz5qbmXf/urIhZEv/xC3rbIViXX+T
	 ktHkHFoKIuUm1iLVpooJC+vCjDBAQuRtK6kM00ejlRwHUnGKwXpokE5rZBw+v6o1nBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=berkeley.edu;
	spf=pass smtp.mailfrom=berkeley.edu;
	dkim=pass header.d=berkeley.edu header.i=@berkeley.edu header.a=rsa-sha256 header.s=google header.b=pogH211y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62027606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 20:36:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62027606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=berkeley.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=berkeley.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=berkeley.edu header.i=@berkeley.edu header.a=rsa-sha256 header.s=google header.b=pogH211y
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f066274caeso61927225ad.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 12:36:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796157391; cv=none;
        d=google.com; s=arc-20260327;
        b=XtZMdDHDurEjrF1QgCszKrkn7kApc7Z3uM55eW/z+/FljxTdIlbguGZNVrpx1BvCiI
         O28HkrnN63YeCa+Y7mF+To3asVCPa9VnixHaHYTcDl4/y2WJY3NayRORZXtOow7n1bPL
         OJO6L5ppGHqKzEwlfD6YZB/4D+iyPxt+MDuXyV22VoO/FZrXW106/n9QoJSLw7BovK9j
         1ECtj4ds6n8YqO0Gi2dPgYyCg/k6IShXzqT0SI8Nc2SxqZPoYeLoTkmb7by5IfnzFG5n
         3++U/Y7dq0OesZir5Q3fvzPV6QzNSZ1LoSjqflwGuICc/uPFWFVVRbpqA5RGAQGmAd0e
         H1uQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=uZKB9+92J6XLes9W/DM5Ec8KhrAqKkWE6ZPIYMk2DLY=;
        fh=uQ5LtwzHntH21oP+KBBcgALM58I2+EnPs207SHQDyFw=;
        b=R8xpobAHKuR2zQ4qi/qIR+A8XuHcbxEG0jW+aKEnY0mUuGnccTtw7RO9MHjKnGWwL0
         NiMDkL0P8fdbb05sihmTIY34Kj6HLO8KON7Q5lFiX4pcgqAz3MjOEYvXWOKo+rxDWYal
         jn3wYzYpEMorQUf3T0T9+cp5pYeBWMY6pRfjeEpl3gKVXFiW68PYWidSCf7WcVNSuSOj
         CXmTYpwCl70/P8ob6STuzZXCVg/IZf/J5PtiReNseVIX4/sXBdOwJtzQv2MFFX48LmBp
         4iZYE4ozACH/nUnek2hyHT2u0LSYdLedotBRw1EOXqejEeL6g8yE63Byj1kmnG/J5SUv
         HdmQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=berkeley.edu; s=google; t=1796157391; x=1796762191; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uZKB9+92J6XLes9W/DM5Ec8KhrAqKkWE6ZPIYMk2DLY=;
        b=pogH211yoQcDOAimCx0wkjiA6JW+WJO5d6NRJBThso2AK+r4rGpKE0qDQZ9AW2NTHk
         A2VYhXer067k9/U0fC4+8PyBdEI92jRgmK6Chqp8Z3o3NOPMci98FobxtxvMrX+enznD
         mgx4qlwnr5/62ngggosGkyW3faLC5z0N+MQp/hMAz7HqlNEdAhZkMOsz3QGp0u4CMmib
         IBonT8LuwUl9krA7nd4KsqPpGg55HUTwu+jAvsGlEGdvn+5nhX51IPDxueBTnYe7dJh2
         pfdGE/e5vIUCXQ61NUTssUnqXE8DpeKyj9suTGmp50rYPu8I3Ns1/hfatzvF43aUc/lb
         iZaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796157391; x=1796762191;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uZKB9+92J6XLes9W/DM5Ec8KhrAqKkWE6ZPIYMk2DLY=;
        b=V2MPk06saJOcN5aZtPmDl29BLq6Ox39AUxxhR5GaOCv4HZUywOzNo7Dw3nIarOLbX4
         5ng/ZVgc43H+tJFldIHmMKaR54U54pDry0KkeZhwgd9t0D9kQ9IenONjbNGBcRhK08tv
         vmvvattf8/50/ejxvecPzU7t6cGK3un91jU+wrCpjgsHr74476bifP7/0JY5aBpZ+ZJG
         XmaXMLKDKDnhaovvZJAPUk4lWz4Yt80X71LP7+/y2rC/TpdBnL1r8H4/CGa5KMrv8vj5
         BjEvd/yKUxlfHWs89RuuoGrP1I/G+WCBxwz5rDyCHWgBbQs+whWam5WXn0hJVlWXupjJ
         OZBw==
X-Forwarded-Encrypted: i=1; AL+hErHXw12XK0LIk6o5YQmyxBQSC5DRKEBnHPG3/8qzGfxRLeCerRTWFLNg3Idw6tKVGSRQOw+ebCQ9bjI3V14=@vger.kernel.org
X-Gm-Message-State: APuU4Z9pSI1WKp482QXCl2DUAuOgEIJtBO7/DJJqgwoUFyb9JLxrQJon
	T3M+qP12VdPpjlMZ1kiXCuaxSlVSYn3MAs5wWuuFmpH4Y3qLZAerWmWUvzrMtOP3FCuQ8PwpszG
	vajC9JGcSnA0LUewL+HJbNQdBbGg2nVh/f91L697H34ly4nVmGM4burKJ
X-Gm-Gg: AZFdTZfQ8tRtt0YThTzLGp6UuwfpVLoJvNz6wgDjYoe/jqBXrzCXWx7N4NrZySI64uF
	NAalinVTFqg9BZGst/5wN0B7O9V5OKi1CeCaaKp5TdDSj4zDQSGCEQ6ztTohtz4EzFbZ74++Q+S
	o2usf3GbCoNcL4MgVshFdMdvEBirqfA0PU7NTe34nHpsB4jXueKTlzzOrDe6MstWECY4smUh78q
	gf7jzznrW91xoUqCpIf6YUWtAHd4P/ipV42tFXtVNIBjIDbLNjV73KC7oaQGyb5MKiHb5G9VCTa
	IzxZ1kwCVXiYgb1rHZpKiIkg8niWVP3KRjwloHjSui72lBOxJPJEq5scfVdzMVGUrG0STprdGIk
	ZseZPX2tsPaKYXY4ZLzV1uNnL+oeHbAxlBigyihC+BSgsNuTjni91nrTcap/l5gAr5eTC6GEZSC
	ynNpclBWArCl5aYUT/tO8=
X-Received: by 2002:a17:902:d506:b0:2f0:41c7:9a2a with SMTP id
 d9443c01a7336-2f041c7b181mr385202265ad.33.1796157390101; Tue, 01 Dec 2026
 12:36:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Farhad Alemi <farhad.alemi@berkeley.edu>
Date: Tue, 1 Dec 2026 13:36:18 -0700
X-Gm-Features: Aa3M54pnsL5hMe-CUtkUsxrL7QW55Yd13IEiaTP5GPB9LemSxaRtJAYsxpQSKLk
Message-ID: <CA+0ovCgd==7FPfWkG24+rdqw=VVhi0q3tbQvvCThXC39oL_y9Q@mail.gmail.com>
Subject: [BUG] general protection fault in device_create
To: Mike Isely <isely@pobox.com>, Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: multipart/mixed; boundary="0000000000003400910661987b91"

--0000000000003400910661987b91
Content-Type: text/plain; charset="UTF-8"

Hello,

We are reporting the following crash (reproducer attached):
Linux version 7.4.0-rc5-00048-g693c2e04e3f1
Build Config: UpstreamAppArmorKASAN (KASAN + UBSAN, panic_on_warn=1)

[   29.611598][   T10] usb 1-1: new high-speed USB device number 2
using dummy_hcd
[   29.762349][   T10] usb 1-1: New USB device found: idVendor=2040,
idProduct=7510, bcdDevice=0.00
[   29.763520][   T10] usb 1-1: New USB device strings: Mfr=0,
Product=0, SerialNumber=0
[   29.775920][   T10] pvrusb2: Hardware description: WinTV HVR-1975
Model 160000
[   29.781524][ T2418] pvrusb2: Binding ir_z8f0811_haup to i2c address 0x71.
[   29.781694][ T2418] pvr2_hdw_setup_low(): resetting 160xxx demod
[   29.814391][ T2418] cx25840 2-0044: cx25848-4 found @ 0x88 (pvrusb2_a)
[   29.820329][ T2418] pvrusb2: Attached sub-driver cx25840
[   29.828269][   T13] cx25840 2-0044: Direct firmware load for
v4l-cx25840.fw failed with error -2
[   29.828282][   T13] cx25840 2-0044: Falling back to sysfs fallback
for: v4l-cx25840.fw
[   29.831489][   T13] cx25840 2-0044: unable to open firmware v4l-cx25840.fw
[   29.870069][ T2418] tveeprom: Ran out of data!
[   29.870081][ T2418] pvrus
** replaying previous printk message **
[   29.870081][ T2418] pvrusb2: Supported video standard(s) reported
available in hardware:
[   29.870086][ T2418] pvrusb2: Expanding supported video standards to
include: NTSC-M
[   29.870091][ T2418] pvrusb2: Initial video standard (determined by
device type): NTSC-M
[   29.870137][ T2418] pvrusb2: Device initialization completed successfully.
[   29.870969][ T9487] pvrusb2: Device being rendered inoperable
[   29.872036][   T11] usb 1-1: USB disconnect, device number 2
[   29.874425][ T2418] pvrusb2: registered device video103 [mpeg]
[   29.874445][ T2418] dvbdev: DVB: registering new adapter (pvrusb2-dvb)
[   29.875500][ T2418] Oops: general protection fault, probably for
non-canonical address 0xdffffc000000001d: 0000 [#1] SMP KASAN NOPTI
[   29.882667][ T2418] KASAN: null-ptr-deref in range
[0x00000000000000e8-0x00000000000000ef]
[   29.883502][ T2418] CPU: 0 UID: 0 PID: 2418 Comm: pvrusb2-context
Not tainted 7.4.0-rc5-00048-g693c2e04e3f1 #1 PREEMPT(full)
[   29.884613][ T2418] Hardware name: QEMU Standard PC (Q35 + ICH9,
2009), BIOS 1.17.0-debian-1.17.0-1ubuntu1 04/01/2014
[   29.885650][ T2418] RIP: 0010:kobject_get+0x2c/0x120
[   29.886178][ T2418] Code: 1e fa 55 41 57 41 56 53 48 89 fb e8 ee 33
24 f6 48 85 db 74 69 49 bf 00 00 00 00 00 fc ff df 4c 8d 73 3c 4c 89
f0 48 c1 e8 03 <42> 0f b6 04 38 84 c0 0f 85 c3 00 00 00 41 0f b6 2e 89
ee 83 e6 01
[   29.888035][ T2418] RSP: 0018:ffffc900081b7988 EFLAGS: 00010207
[   29.888630][ T2418] RAX: 000000000000001d RBX: 00000000000000b0
RCX: ffff88810b630000
[   29.889415][ T2418] RDX: 0000000000000000 RSI: ffffffff861475d0
RDI: 00000000000000b0
[   29.890198][ T2418] RBP: dffffc0000000000 R08: ffffffff8233fa6f
R09: ffffffff8233fa6f
[   29.891075][ T2418] R10: ffffffff8228e8b4 R11: ffffffff823401c3
R12: 0000000000000000
[   29.892095][ T2418] R13: 1ffff1100494170a R14: 00000000000000ec
R15: dffffc0000000000
[   29.893114][ T2418] FS:  0000000000000000(0000)
GS:ffff8880d898d000(0000) knlGS:0000000000000000
[   29.894220][ T2418] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[   29.895035][ T2418] CR2: 00007f76e399b660 CR3: 00000001126dc000
CR4: 0000000000752ef0
[   29.896025][ T2418] PKRU: 55555554
[   29.896486][ T2418] Call Trace:
[   29.896913][ T2418]  <TASK>
[   29.897304][ T2418]  device_add+0x22d/0xb80
[   29.897861][ T2418]  device_create+0x269/0x300
[   29.898454][ T2418]  ? __pfx_device_create+0x10/0x10
[   29.899106][ T2418]  ? down_write+0xef/0x150
[   29.899666][ T2418]  ? __pfx_down_write+0x10/0x10
[   29.900283][ T2418]  ? dvb_register_device+0x2fb/0x21d0
[   29.900959][ T2418]  ? dvb_register_device+0x2fb/0x21d0
[   29.901725][ T2418]  dvb_register_device+0x13d1/0x21d0
[   29.902433][ T2418]  dvb_dmxdev_init+0x2d0/0x450
[   29.903043][ T2418]  pvr2_dvb_create+0x3b9/0x1310
[   29.903670][ T2418]  pvr_setup_attach+0x1d/0x30
[   29.904274][ T2418]  ? __pfx_pvr_setup_attach+0x10/0x10
[   29.904948][ T2418]  pvr2_context_thread_func+0x502/0xae0
[   29.905653][ T2418]  ? __pfx_pvr2_context_thread_func+0x10/0x10
[   29.906423][ T2418]  ? __pfx_autoremove_wake_function+0x10/0x10
[   29.907196][ T2418]  ? __pfx__raw_spin_lock_irqsave+0x10/0x10
[   29.907937][ T2418]  ? kthread_affine_node+0x2b0/0x360
[   29.908610][ T2418]  ? __pfx_kthread_affine_node+0x10/0x10
[   29.909326][ T2418]  ? __kthread_parkme+0x148/0x1a0
[   29.909961][ T2418]  kthread+0x335/0x420
[   29.910489][ T2418]  ? __pfx_pvr2_context_thread_func+0x10/0x10
[   29.911258][ T2418]  ? __pfx_kthread+0x10/0x10
[   29.911845][ T2418]  ret_from_fork+0x351/0x940
[   29.912468][ T2418]  ? __pfx_ret_from_fork+0x10/0x10
[   29.913123][ T2418]  ? __switch_to+0xbe8/0x11f0
[   29.913721][ T2418]  ? __pfx_kthread+0x10/0x10
[   29.914318][ T2418]  ret_from_fork_asm+0x1a/0x30
[   29.914926][ T2418]  </TASK>
[   29.915333][ T2418] Modules linked in:
[   29.916049][ T2418] ---[ end trace 0000000000000000 ]---
[   29.925821][ T2418] RIP: 0010:kobject_get+0x2c/0x120
[   29.929737][ T2418] Code: 1e fa 55 41 57 41 56 53 48 89 fb e8 ee 33
24 f6 48 85 db 74 69 49 bf 00 00 00 00 00 fc ff df 4c 8d 73 3c 4c 89
f0 48 c1 e8 03 <42> 0f b6 04 38 84 c0 0f 85 c3 00 00 00 41 0f b6 2e 89
ee 83 e6 01
[   29.929748][ T2418] RSP: 0018:ffffc900081b7988 EFLAGS: 00010207
[   29.929768][ T2418] RAX: 000000000000001d RBX: 00000000000000b0
RCX: ffff88810b630000
[   29.929775][ T2418] RDX: 0000000000000000 RSI: ffffffff861475d0
RDI: 00000000000000b0
[   29.929780][ T2418] RBP: dffffc0000000000 R08: ffffffff8233fa6f
R09: ffffffff8233fa6f
[   29.929787][ T2418] R10: ffffffff8228e8b4 R11: ffffffff823401c3
R12: 0000000000000000
[   29.929793][ T2418] R13: 1ffff1100494170a R14: 00000000000000ec
R15: dffffc0000000000
[   29.929799][ T2418] FS:  0000000000000000(0000)
GS:ffff8880d898d000(0000) knlGS:0000000000000000
[   29.929807][ T2418] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[   29.929813][ T2418] CR2: 0000558e8410d6c0 CR3: 00000001126dc000
CR4: 0000000000752ef0
[   29.929822][ T2418] PKRU: 55555554
[   29.929832][ T2418] Kernel panic - not syncing: Fatal exception
[   29.943477][ T2418] Kernel Offset: disabled
[   29.944033][ T2418] Rebooting in 86400 seconds..


Regards,

--0000000000003400910661987b91
Content-Type: application/octet-stream; name="reproducer.c"
Content-Disposition: attachment; filename="reproducer.c"
Content-Transfer-Encoding: base64
Content-ID: <f_mx55pu2p0>
X-Attachment-Id: f_mx55pu2p0

I2RlZmluZSBfR05VX1NPVVJDRQojaW5jbHVkZSA8ZGlyZW50Lmg+CiNpbmNsdWRlIDxmY250bC5o
PgojaW5jbHVkZSA8c2NoZWQuaD4KI2luY2x1ZGUgPHN0ZGlvLmg+CiNpbmNsdWRlIDxzdGRsaWIu
aD4KI2luY2x1ZGUgPHN0cmluZy5oPgojaW5jbHVkZSA8dW5pc3RkLmg+CiNpbmNsdWRlIDxzeXMv
aW9jdGwuaD4KI2luY2x1ZGUgPGxpbnV4L3VzYi9jaDkuaD4KI2luY2x1ZGUgPGxpbnV4L3VzYi9y
YXdfZ2FkZ2V0Lmg+CgojZGVmaW5lIEZYMkNNRF9JMkNfV1JJVEUJCTB4MDgKI2RlZmluZSBGWDJD
TURfSTJDX1JFQUQJCQkweDA5CiNkZWZpbmUgRlgyQ01EX0dFVF9FRVBST01fQUREUgkJMHhlYgoK
I2RlZmluZSBGWDJfQUNLX0FORF9FRVBST01fSTJDX0FERFJFU1MJMHgwOAojZGVmaW5lIENYMjU4
NFhfUkVWSVNJT05fQllURQkJMHg4NAojZGVmaW5lIExBU1RfRUVQUk9NX0NIVU5LX09GRlNFVAkw
eGYwCiNkZWZpbmUgUFZSVVNCMl9JTlRFUkZBQ0VfT05fRFVNTVlfVURDXzAJIjEtMToxLjAiCgpz
dGF0aWMgY29uc3Qgc3RydWN0IHVzYl9kZXZpY2VfZGVzY3JpcHRvciBkZXZpY2VfZGVzY3JpcHRv
ciA9IHsKCS5iTGVuZ3RoID0gVVNCX0RUX0RFVklDRV9TSVpFLAoJLmJEZXNjcmlwdG9yVHlwZSA9
IFVTQl9EVF9ERVZJQ0UsCgkuYmNkVVNCID0gMHgwMjAwLAoJLmJNYXhQYWNrZXRTaXplMCA9IDY0
LAoJLmlkVmVuZG9yID0gMHgyMDQwLAoJLmlkUHJvZHVjdCA9IDB4NzUxMCwKCS5iTnVtQ29uZmln
dXJhdGlvbnMgPSAxLAp9OwoKI2RlZmluZSBGWDJfQ09NTUFORF9FTkRQT0lOVF9ERVNDUklQVE9S
X09GRlNFVAkxOAojZGVmaW5lIEZYMl9SRVBMWV9FTkRQT0lOVF9ERVNDUklQVE9SX09GRlNFVAky
NQojZGVmaW5lIFZJREVPX0VORFBPSU5UX0RFU0NSSVBUT1JfT0ZGU0VUCTMyCiNkZWZpbmUgRVBf
RU5BQkxFX0NPUElFU185X0JZVEVfREVTQ1JJUFRPUl9QQURESU5HCTIKc3RhdGljIGNvbnN0IHVu
c2lnbmVkIGNoYXIgY29uZmlndXJhdGlvbl9kZXNjcmlwdG9yWzkgKyA5ICsgNyArIDcgKyA3ICsK
CQkJCQkJICAgICBFUF9FTkFCTEVfQ09QSUVTXzlfQllURV9ERVNDUklQVE9SX1BBRERJTkddID0g
ewoJOSwgVVNCX0RUX0NPTkZJRywgOSArIDkgKyA3ICsgNyArIDcsIDAsIDEsIDEsIDAsIDB4ODAs
IDB4MzIsCgk5LCBVU0JfRFRfSU5URVJGQUNFLCAwLCAwLCAzLCAweGZmLCAwLCAwLCAwLAoJNywg
VVNCX0RUX0VORFBPSU5ULCAweDAxLCBVU0JfRU5EUE9JTlRfWEZFUl9CVUxLLCAweDAwLCAweDAy
LCAwLAoJNywgVVNCX0RUX0VORFBPSU5ULCAweDgxLCBVU0JfRU5EUE9JTlRfWEZFUl9CVUxLLCAw
eDAwLCAweDAyLCAwLAoJNywgVVNCX0RUX0VORFBPSU5ULCAweDg0LCBVU0JfRU5EUE9JTlRfWEZF
Ul9CVUxLLCAweDAwLCAweDAyLCAwLAp9OwoKc3RydWN0IHRyYW5zZmVyIHsKCXN0cnVjdCB1c2Jf
cmF3X2VwX2lvIGlvOwoJdW5zaWduZWQgY2hhciBkYXRhWzY0XTsKfTsKCnN0YXRpYyBpbnQgcmF3
X2dhZGdldF9mZCwgZngyX2NvbW1hbmRfZW5kcG9pbnQsIGZ4Ml9yZXBseV9lbmRwb2ludDsKCnN0
YXRpYyB2b2lkIHNoYXJlX2NwdTBfd2l0aF9wdnJ1c2IyX2NvbnRleHRfdGhyZWFkKHZvaWQpCnsK
CXN0cnVjdCBzY2hlZF9wYXJhbSBmaWZvID0geyAuc2NoZWRfcHJpb3JpdHkgPSAxIH07CglESVIg
KnByb2MgPSBvcGVuZGlyKCIvcHJvYyIpOwoJc3RydWN0IGRpcmVudCAqcHJvY2VzczsKCWNoYXIg
Y29tbV9wYXRoWzMwMF0sIGNvbW1bMTZdOwoJY3B1X3NldF90IGNwdTA7CgoJQ1BVX1pFUk8oJmNw
dTApOwoJQ1BVX1NFVCgwLCAmY3B1MCk7Cgl3aGlsZSAoKHByb2Nlc3MgPSByZWFkZGlyKHByb2Mp
KSkgewoJCWludCBjb21tX2ZkOwoKCQlzbnByaW50Zihjb21tX3BhdGgsIHNpemVvZihjb21tX3Bh
dGgpLCAiL3Byb2MvJXMvY29tbSIsIHByb2Nlc3MtPmRfbmFtZSk7CgkJY29tbV9mZCA9IG9wZW4o
Y29tbV9wYXRoLCBPX1JET05MWSk7CgkJaWYgKGNvbW1fZmQgPj0gMCAmJiByZWFkKGNvbW1fZmQs
IGNvbW0sIDE2KSA9PSAxNiAmJgoJCSAgICAhbWVtY21wKGNvbW0sICJwdnJ1c2IyLWNvbnRleHRc
biIsIDE2KSkKCQkJc2NoZWRfc2V0YWZmaW5pdHkoYXRvaShwcm9jZXNzLT5kX25hbWUpLCBzaXpl
b2YoY3B1MCksICZjcHUwKTsKCQljbG9zZShjb21tX2ZkKTsKCX0KCXNjaGVkX3NldGFmZmluaXR5
KDAsIHNpemVvZihjcHUwKSwgJmNwdTApOwoJc2NoZWRfc2V0c2NoZWR1bGVyKDAsIFNDSEVEX0ZJ
Rk8sICZmaWZvKTsKfQoKc3RhdGljIHZvaWQgYW5zd2VyX2VudW1lcmF0aW9uKHZvaWQpCnsKCXVu
c2lnbmVkIGNoYXIgZXZlbnRfYnVmZmVyW3NpemVvZihzdHJ1Y3QgdXNiX3Jhd19ldmVudCkgKwoJ
CQkJICAgc2l6ZW9mKHN0cnVjdCB1c2JfY3RybHJlcXVlc3QpXTsKCXN0cnVjdCB1c2JfcmF3X2V2
ZW50ICpldmVudCA9ICh2b2lkICopZXZlbnRfYnVmZmVyOwoJc3RydWN0IHVzYl9jdHJscmVxdWVz
dCAqcmVxdWVzdCA9ICh2b2lkICopZXZlbnQtPmRhdGE7CglzdHJ1Y3QgdHJhbnNmZXIgcmVwbHks
IHJlcXVlc3RfcGFya2VkX2luX2R1bW15X2hjZF9pbl9maWZvID0geyAwIH07CgoJZm9yICg7Oykg
ewoJCWV2ZW50LT50eXBlID0gMDsKCQlldmVudC0+bGVuZ3RoID0gc2l6ZW9mKCpyZXF1ZXN0KTsK
CQlpb2N0bChyYXdfZ2FkZ2V0X2ZkLCBVU0JfUkFXX0lPQ1RMX0VWRU5UX0ZFVENILCBldmVudCk7
CgkJaWYgKGV2ZW50LT50eXBlICE9IFVTQl9SQVdfRVZFTlRfQ09OVFJPTCkKCQkJY29udGludWU7
CgkJcmVwbHkuaW8uZXAgPSAwOwoJCXJlcGx5LmlvLmZsYWdzID0gMDsKCQlyZXBseS5pby5sZW5n
dGggPSAwOwoJCWlmIChyZXF1ZXN0LT5iUmVxdWVzdCA9PSBVU0JfUkVRX0dFVF9ERVNDUklQVE9S
ICYmCgkJICAgIHJlcXVlc3QtPndWYWx1ZSA+PiA4ID09IFVTQl9EVF9ERVZJQ0UpIHsKCQkJcmVw
bHkuaW8ubGVuZ3RoID0gc2l6ZW9mKGRldmljZV9kZXNjcmlwdG9yKTsKCQkJbWVtY3B5KHJlcGx5
LmRhdGEsICZkZXZpY2VfZGVzY3JpcHRvciwgcmVwbHkuaW8ubGVuZ3RoKTsKCQl9IGVsc2UgaWYg
KHJlcXVlc3QtPmJSZXF1ZXN0ID09IFVTQl9SRVFfR0VUX0RFU0NSSVBUT1IgJiYKCQkJICAgcmVx
dWVzdC0+d1ZhbHVlID4+IDggPT0gVVNCX0RUX0NPTkZJRykgewoJCQlyZXBseS5pby5sZW5ndGgg
PSBzaXplb2YoY29uZmlndXJhdGlvbl9kZXNjcmlwdG9yKTsKCQkJbWVtY3B5KHJlcGx5LmRhdGEs
IGNvbmZpZ3VyYXRpb25fZGVzY3JpcHRvciwgcmVwbHkuaW8ubGVuZ3RoKTsKCQl9IGVsc2UgaWYg
KHJlcXVlc3QtPmJSZXF1ZXN0ID09IFVTQl9SRVFfU0VUX0NPTkZJR1VSQVRJT04pIHsKCQkJZngy
X2NvbW1hbmRfZW5kcG9pbnQgPSBpb2N0bChyYXdfZ2FkZ2V0X2ZkLCBVU0JfUkFXX0lPQ1RMX0VQ
X0VOQUJMRSwKCQkJCQkJICAgICBjb25maWd1cmF0aW9uX2Rlc2NyaXB0b3IgKyBGWDJfQ09NTUFO
RF9FTkRQT0lOVF9ERVNDUklQVE9SX09GRlNFVCk7CgkJCWZ4Ml9yZXBseV9lbmRwb2ludCA9IGlv
Y3RsKHJhd19nYWRnZXRfZmQsIFVTQl9SQVdfSU9DVExfRVBfRU5BQkxFLAoJCQkJCQkgICBjb25m
aWd1cmF0aW9uX2Rlc2NyaXB0b3IgKyBGWDJfUkVQTFlfRU5EUE9JTlRfREVTQ1JJUFRPUl9PRkZT
RVQpOwoJCQlyZXF1ZXN0X3BhcmtlZF9pbl9kdW1teV9oY2RfaW5fZmlmby5pby5lcCA9CgkJCQlp
b2N0bChyYXdfZ2FkZ2V0X2ZkLCBVU0JfUkFXX0lPQ1RMX0VQX0VOQUJMRSwKCQkJCSAgICAgIGNv
bmZpZ3VyYXRpb25fZGVzY3JpcHRvciArIFZJREVPX0VORFBPSU5UX0RFU0NSSVBUT1JfT0ZGU0VU
KTsKCQkJcmVxdWVzdF9wYXJrZWRfaW5fZHVtbXlfaGNkX2luX2ZpZm8uaW8ubGVuZ3RoID0gMTsK
CQkJaW9jdGwocmF3X2dhZGdldF9mZCwgVVNCX1JBV19JT0NUTF9FUF9XUklURSwKCQkJICAgICAg
JnJlcXVlc3RfcGFya2VkX2luX2R1bW15X2hjZF9pbl9maWZvKTsKCQkJaW9jdGwocmF3X2dhZGdl
dF9mZCwgVVNCX1JBV19JT0NUTF9DT05GSUdVUkUsIDApOwoJCX0gZWxzZSBpZiAocmVxdWVzdC0+
YlJlcXVlc3QgIT0gVVNCX1JFUV9TRVRfSU5URVJGQUNFKSB7CgkJCWlvY3RsKHJhd19nYWRnZXRf
ZmQsIFVTQl9SQVdfSU9DVExfRVAwX1NUQUxMLCAwKTsKCQkJY29udGludWU7CgkJfQoJCWlmIChy
ZXBseS5pby5sZW5ndGggPiByZXF1ZXN0LT53TGVuZ3RoKQoJCQlyZXBseS5pby5sZW5ndGggPSBy
ZXF1ZXN0LT53TGVuZ3RoOwoJCWlvY3RsKHJhd19nYWRnZXRfZmQsIHJlcXVlc3QtPmJSZXF1ZXN0
VHlwZSAmIFVTQl9ESVJfSU4gPwoJCSAgICAgIFVTQl9SQVdfSU9DVExfRVAwX1dSSVRFIDogVVNC
X1JBV19JT0NUTF9FUDBfUkVBRCwgJnJlcGx5KTsKCQlpZiAocmVxdWVzdC0+YlJlcXVlc3QgPT0g
VVNCX1JFUV9TRVRfSU5URVJGQUNFKQoJCQlyZXR1cm47Cgl9Cn0KCnN0YXRpYyB2b2lkIGFuc3dl
cl9meDJfY29tbWFuZHNfdW50aWxfaW5pdGlhbGl6YXRpb25faXNfZG9uZSh2b2lkKQp7CglzdHJ1
Y3QgdHJhbnNmZXIgY29tbWFuZCwgcmVwbHk7CgoJbWVtc2V0KHJlcGx5LmRhdGEsIENYMjU4NFhf
UkVWSVNJT05fQllURSwgc2l6ZW9mKHJlcGx5LmRhdGEpKTsKCXJlcGx5LmRhdGFbMF0gPSBGWDJf
QUNLX0FORF9FRVBST01fSTJDX0FERFJFU1M7Cglmb3IgKDs7KSB7CgkJY29tbWFuZC5pby5lcCA9
IGZ4Ml9jb21tYW5kX2VuZHBvaW50OwoJCWNvbW1hbmQuaW8uZmxhZ3MgPSAwOwoJCWNvbW1hbmQu
aW8ubGVuZ3RoID0gc2l6ZW9mKGNvbW1hbmQuZGF0YSk7CgkJaW9jdGwocmF3X2dhZGdldF9mZCwg
VVNCX1JBV19JT0NUTF9FUF9SRUFELCAmY29tbWFuZCk7CgkJcmVwbHkuaW8uZXAgPSBmeDJfcmVw
bHlfZW5kcG9pbnQ7CgkJcmVwbHkuaW8uZmxhZ3MgPSAwOwoJCXJlcGx5LmlvLmxlbmd0aCA9IDA7
CgkJaWYgKGNvbW1hbmQuZGF0YVswXSA9PSBGWDJDTURfSTJDX1JFQUQpCgkJCXJlcGx5LmlvLmxl
bmd0aCA9IDEgKyBjb21tYW5kLmRhdGFbMl07CgkJZWxzZSBpZiAoY29tbWFuZC5kYXRhWzBdID09
IEZYMkNNRF9JMkNfV1JJVEUgfHwKCQkJIGNvbW1hbmQuZGF0YVswXSA9PSBGWDJDTURfR0VUX0VF
UFJPTV9BRERSKQoJCQlyZXBseS5pby5sZW5ndGggPSAxOwoJCWlmIChyZXBseS5pby5sZW5ndGgp
CgkJCWlvY3RsKHJhd19nYWRnZXRfZmQsIFVTQl9SQVdfSU9DVExfRVBfV1JJVEUsICZyZXBseSk7
CgkJaWYgKGNvbW1hbmQuZGF0YVswXSA9PSBGWDJDTURfSTJDX1JFQUQgJiYKCQkgICAgY29tbWFu
ZC5kYXRhWzNdID09IEZYMl9BQ0tfQU5EX0VFUFJPTV9JMkNfQUREUkVTUyAmJgoJCSAgICBjb21t
YW5kLmRhdGFbNF0gPT0gTEFTVF9FRVBST01fQ0hVTktfT0ZGU0VUKQoJCQlyZXR1cm47Cgl9Cn0K
CmludCBtYWluKHZvaWQpCnsKCXN0cnVjdCB1c2JfcmF3X2luaXQgaW5pdCA9IHsKCQkuZHJpdmVy
X25hbWUgPSAiZHVtbXlfdWRjIiwKCQkuZGV2aWNlX25hbWUgPSAiZHVtbXlfdWRjLjAiLAoJCS5z
cGVlZCA9IFVTQl9TUEVFRF9ISUdILAoJfTsKCWludCB1bmJpbmRfZmQgPSBvcGVuKCIvc3lzL2J1
cy91c2IvZHJpdmVycy9wdnJ1c2IyL3VuYmluZCIsIE9fV1JPTkxZKTsKCglzaGFyZV9jcHUwX3dp
dGhfcHZydXNiMl9jb250ZXh0X3RocmVhZCgpOwoJcmF3X2dhZGdldF9mZCA9IG9wZW4oIi9kZXYv
cmF3LWdhZGdldCIsIE9fUkRXUik7Cglpb2N0bChyYXdfZ2FkZ2V0X2ZkLCBVU0JfUkFXX0lPQ1RM
X0lOSVQsICZpbml0KTsKCWlvY3RsKHJhd19nYWRnZXRfZmQsIFVTQl9SQVdfSU9DVExfUlVOLCAw
KTsKCWFuc3dlcl9lbnVtZXJhdGlvbigpOwoJYW5zd2VyX2Z4Ml9jb21tYW5kc191bnRpbF9pbml0
aWFsaXphdGlvbl9pc19kb25lKCk7Cgl3cml0ZSh1bmJpbmRfZmQsIFBWUlVTQjJfSU5URVJGQUNF
X09OX0RVTU1ZX1VEQ18wLCBzdHJsZW4oUFZSVVNCMl9JTlRFUkZBQ0VfT05fRFVNTVlfVURDXzAp
KTsKCXJldHVybiAwOwp9Cg==
--0000000000003400910661987b91--
