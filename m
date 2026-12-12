Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087282;
	b=cUW7oBZvmgDlGfN6bSNRFKRC4WYoyfUXk5tH9L+Qn63KB3EQUdXh4z+wkJ4gzRlO2nvb
	 Aw3BXZ+ccYHBT26RfesfIgaEvjawQzVwoM6Cro8p0z76nHambphAgEi614Ivg0pFbD/8J
	 ZqgkfU4uEWcXcOhgO+P5yHH0m/L9GZCr7PkTe7CpKtM10Jo1er5j/vmdGox6+908w4DoB
	 kKLxGs/E2TvVWrAbRQDK34+95bkig8/hJTKtz/JBnI2ZqZ//J7dbZxT6Sgn8dOslK9FKS
	 LlmK7TTk7WtD9pZh5BMpv3DeeOTk4bhbvfAVq41CN6Dk9Gb9WqvyE0ch6BC08/ArTlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jhlRBlKXd9v+rjaIIGpZIvA6LrJtWV9FjElVCjPnPbs=;
	b=Tsz3mENELBEGLiUDhMV+epr7j4lK+lCVzf1K+J0gm1g0QkrlmN8tyxxV+hnDTITCrra8
	 NVlseNWJMKgRRT+uCo6SDZlVtVG1ZZqgywZfvxlfdtP11GRJVOKoBUku8r6ZKbz+U7lNw
	 WjEE8toVKrFpKoqxsRj/BxvnxUcIktsn3UIAwDgUMSs9gPx5abNLfQA1IiuUTm85WtwzU
	 XFiBx6IxaPRzkNcujdwgA1ihLB0QRfnvY/M/PmQIsXsfpytSRzuITnakrBjyu7TW8U0Gb
	 t9XubblZTAUbdVUNcvUnsAWie1uWWvkKXq7HEHSveBKweZwAh7OaxI4vC6MWOzfNGjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=NCw4OkE+;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8BFE606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 14:54:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8BFE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=NCw4OkE+
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c526cd606f0so277823166b.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 06:54:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797087280; x=1797692080; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jhlRBlKXd9v+rjaIIGpZIvA6LrJtWV9FjElVCjPnPbs=;
        b=NCw4OkE+d9TV5xFTokXWdKuC72tXBhRqMQojcW+APPZHjQIN+GIBiPUt/ndv3B2Xsa
         obxMFZZoTMC+0j4/IecHAC6I+IW8g5hy/TKWQvlQtlz//s7dH9CAAQfsrWOx62nyc0ty
         dTsNg4ccMwxVj5qXo9Z7JGiQDUI+a7eD9isqyU8MNY4E/YAor2gdLMcECyFSVF0sTJM3
         U+8FJA5eE4CiT7iKgtAo97snMHIgiwXS6oqbzNyDshL9KdyRvG5aeRE7mNGxCJR0TgdE
         d5vhx6ivWOIig7zp68eoEY0fAmycoD2qImz9FT9ujdZxX9YqItXOikAcf9bnJflK9sTG
         SrSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797087280; x=1797692080;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jhlRBlKXd9v+rjaIIGpZIvA6LrJtWV9FjElVCjPnPbs=;
        b=gm4v7VYlA1209EvkRMk91XRcv05gfoAkYR58XKX/630vWZ5iNY/BRolSnl+boBakGP
         Wcy1PQbe7CRHxWpoF7AiECq+8/KdZ8ovePga6IugP0mBoXCtYZlbD+qNe+IqUzjAH9IQ
         0G87txrS2/C0qTpmf6e2Msh3lTtcT3g6RSGuaKXtaweUafpOa5JzDzctgQoK/ztUrkEb
         BmARw2fJAv8+qlLrTVUguqtMpk8gh6DKejy5mgdS/YfiJ9X5QpQxRgSgf1EyERfuDIve
         AXsPcVXXOYKTBfValXRErjxZ1BBbBXaVbPr8lJ0JtuXZnJ9dTUvwVyOHSc61eTMssDzM
         oxeQ==
X-Forwarded-Encrypted: i=1; AL+hErGKVBRPb+rqk/9WrmBHWiMslNA4qUk/mKHBt0Dy4AIDBuQieZTdTfPUt489ntUd8V6KbhYSrwQ6VwoM/pI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2HYEjz3IttHg0+jZk/tMhkZjxo2mBX28z3ttg8vB3SnBkUbLg
	PxMyrkvMCm1CSsrHCRHSU4ctrOLYLuRtSF1JCBjcKAw0pv6IhCBhVV7K9N18021Hy0RmO0kVHDJ
	TwgeClw==
X-Gm-Gg: AZFdTZfQWMKR+rd+GbiCgBzDPIt6zB/VtL4A9EumZ+2qVvrCO+4ZS9EVbdZCMcBhjut
	atzS2DjGCsh4GIBZvGNP2Uo0OSQPiwRoCRxyCYVy+2HW5TZJZxps+s6K+mo8Qd1JSE8fqx4BWoN
	JIYm6mdW+9Lnnp5R6W7pAPCh+2HDXujN3Z6D5HJ3XRtBiVNK8yCcyURXkQoENsWaO1SB98Gm+9o
	S9h7523Ts4EAO5YwsIWFBjLNNnxVFncGWrnsTDoPmeKnAZVoSii1svIfbC8FqnM5TF+nXECL3Sw
	faXmcbYV5K+5UZ80bxSLj+dz2E96jJViF6Ms0GkdbTjBQ3lcpZxGzuwPNrQUmor4O6yoKSQgXLI
	3HnrvHkru9W2BFceYuu4CllgKpFHKXWBHJL/O+wF6fgcgvss8kW5i/ouPx01CR4gyGe3Gz/xq0T
	a5pg2yITZkVywxYTVQtwBoi2fPCd+RwU90+fHKkOt3Bz1sfCL8AFUEqTgtxZepS4vaykI56Nu9t
	qDtlwvUaRgBCylv5YRzcdd8A2pzQ+SB1XoIz1Pz4XDjd+HygkmncaVXbeNW/uXCQpiPxpbmUKO4
	wxtPxqgG8oAZJ9X6vDlZtqcw61eA7b1w69pkSCEv2uKXjabpi0BhauzTHSH1QgRQVzZdTwNUr+5
	LQn6OPT2CKAd3bZsBNkgJ35dh3eGoGR/Ptz7TbnoPye0u4VLbGSxc0BNl4naMCGOmCPNOQ3ZNYW
	bHN/x966EIEBZ3WIQaxAame/jNH+wvXu04fDWT3FsWCvzWkGDcmwOdRSWzd4o6tNIDK3PZtm0Ps
	m+nJ7QPY1FeZO8xo+91rNNXHH19l5rB1mP6m7c0B18QgracxMmhbrXIrxk6VnST7+nsZ8IS/WXC
	ahhvVp2XTpz5Whphe4Vs1mPI9KRxAnIZXJFq584vQw==
X-Received: by 2002:a17:907:9414:b0:c4d:18e2:e66c with SMTP id a640c23a62f3a-c55f396ebc0mr69276166b.18.1797087279856;
        Sat, 12 Dec 2026 06:54:39 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513e7a.dip0.t-ipconnect.de. [217.81.62.122])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40d04b04fsm189184a12.13.2026.12.12.06.54.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:54:38 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: linux-hyperv@vger.kernel.org
Cc: Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	"K. Y. Srinivasan" <kys@microsoft.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Stephen Hemminger <stephen@networkplumber.org>,
	Miaoqian Lin <linmq006@gmail.com>,
	Juan Vazquez <juvazq@linux.microsoft.com>,
	Naman Jain <namjain@linux.microsoft.com>,
	Erni Sri Satya Vennela <ernis@linux.microsoft.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] Drivers: hv: vmbus: channel setup error path fixes
Date: Sat, 12 Dec 2026 15:54:35 +0100
Message-ID: <cover.1797087109.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

When vmbus_add_channel_work() fails to set up a channel, the error path
can free the channel while a vmbus_onoffer_rescind() for the same relid
still uses it, free it twice, or hit BUG_ON(!channel->rescind) in
hv_process_channel_removal() through vmbus_device_release(). Each path
needs an allocation failure in the setup (vmbus_device_create(),
device_register(), kset_create_and_add(), kobject_add() or
sysfs_create_group()) to be reached. I found them while reading the
sub channel offer path for a netvsc fix.

Patch 1 leaves a failed channel to a rescind handler that has claimed
it, for primary channels and sub channels. Patch 2 fixes the kobject
and device lifetimes of a channel whose setup fails.

Erni's series "Hyper-V: VMBus and netvsc hot-remove fixes" [1] touches
the same error path: its patch 1/9 makes the same
vmbus_add_channel_kobj() change as patch 2 here, and its patch 2/9
hands a failed sub channel to the rescind handler as patch 1 here does.
It leaves out the primary channel, the paths where the channel's
kobject was never initialized, and the vmbus_device_register() failure.
The two series conflict in vmbus_add_channel_work() and
vmbus_add_channel_kobj().

Tested on QEMU's VMBus host (KVM, -device vmbus-bridge -device
hv-balloon, KASAN), with a test-only change that fails
vmbus_device_create(), kset_create_and_add() or sysfs_create_group()
for the balloon's primary channel at boot, optionally with a rescind of
its relid queued while the error path sleeps. On hyperv-next the
kset_create_and_add() and sysfs_create_group() cases hit the BUG_ON
at channel_mgmt.c:453 and the vmbus_device_create() case warns about
an uninitialized kobject and leaks the channel; v1 reports a
slab-use-after-free in kobject_get() when the rescind comes in after
either of the latter two failures. With
this series all seven cases (including no failure) free the channel
once and the rescind completes, 3 boots each.

Changes in v2:
- Patch 1 is new: Sashiko found that the error path frees a channel a
  waiting rescind handler goes on to use.
- Patch 2: the device holds a reference on its channel instead of v1's
  clearing of hv_dev->channel, which vmbus_match() can still
  dereference (Sashiko).
- Rebased onto hyperv-next.
- v1: https://lore.kernel.org/all/20261206230514.631151-1-julius@bairaktaris.de/

[1] https://lore.kernel.org/all/20261207060510.511998-1-ernis@linux.microsoft.com/

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (2):
  Drivers: hv: vmbus: leave a failed channel to the rescind that claimed
    it
  Drivers: hv: vmbus: free a channel once when its sysfs setup fails

 drivers/hv/channel_mgmt.c | 73 +++++++++++++++++++++++++++------------
 drivers/hv/hyperv_vmbus.h |  2 ++
 drivers/hv/vmbus_drv.c    | 47 +++++++++++++++++--------
 3 files changed, 85 insertions(+), 37 deletions(-)


base-commit: 5195e9cbd13d14fc0ae29b4ae57399b690caa7fa
-- 
2.53.0

