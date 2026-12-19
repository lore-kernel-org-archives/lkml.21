Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797694706;
	b=IFNlfeEd5fFtphqlsAWTSkAoulmeZj8aO+s0Q8i7E+Tsa+Xd4F2tLLEFq+F5x6TmTrOc
	 1IUVaVjIp7HfAsekh9NQRry5SRKFmV2Ydo1njonoHAQM4blvE17PsZ1KHAAwZ1hgjkgPY
	 RGby5KpJ48OTpTUEdHUHK9YFd+5WEfe8uDlXJ7HFTSkkp5XU7kcvEnzidNdHf85cYkP9E
	 Rmc/tuwzxcvLA/TRp+TVVvXXBSKI3TWfvm0cfX5gR1z6qRnZaMnDvmdbyWZnEJYxuuU9j
	 WrahwXfUFjFXhyPX40rutp13BN0UWuSF4Ya5mA+yPsqwp9c20tIBlJ+2UcwzFODNG/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797694706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=yDBndH3TMMysYy8qI75iSGTR9oENkoftLiTw1b0gsLg=;
	b=AYqGpQnXEFTspwpSUFKV4d0DJZnoH1Wjr1vlwhwnw8ushow9fYrXmGcDVzv9V08c8S2t
	 /bGQBxmS9LlovxHcq61ybJNeAhLMHYNE77k16ZtVx7NCUtqOl782wf2f/iFIbqCJs2xMn
	 O8qcZgq5qNevG/VrgWOHyArymZALl+MmEwLiEYNXeEn/1S+9IipEfeXsDLuKmolxTbH6c
	 l/2YdnEr75lvPTGdUc/bGc3kIClhQF88j35kJcEGm+KhEs/1QURih72zm67WZBZ7V8XWe
	 fzy8xgnqQhyOkrxW1yRQtMvOJ8A/THS0zU/X4F0YwVg7mHI44oSAGLg+WF4zv70fD2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tle.id.au;
	spf=none smtp.mailfrom=tle.id.au;
	dkim=pass header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b="L3H+pc/N";
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BD92606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 15:38:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BD92606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tle.id.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=L3H+pc/N
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso1254889a12.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:38:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1797694705; x=1798299505; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yDBndH3TMMysYy8qI75iSGTR9oENkoftLiTw1b0gsLg=;
        b=L3H+pc/Nd3WV2IvJKKoD43Luxqm27yKFsUsb1PhcU7bDY6inZgonU9pqyGDKAlf81T
         i3zgTreC5Mc3spZEdClZUlPbOP5HZUo4jmbcnOgE98TWQWEYuE9w+Umadol3unbo6//8
         J17UBoVbhD0lH3tFTGFuq0dhfATLU7lgou/mYw8MV4YMX6wRU6u0K7wTf+BtD4GqYSh/
         zxGyfhS7lsLyEOE+QKHkmhzsjr13YUoT31zWc89Q1BozVcLR1XtnxVGb0WiU5edmrpIn
         DDHBwR/qLkgoUWJxeBOi5wYb2r0FBVjLxhmmtNDYMjdT5juWzq7FKwRP/kAfKbyWjO/m
         K8eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797694705; x=1798299505;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yDBndH3TMMysYy8qI75iSGTR9oENkoftLiTw1b0gsLg=;
        b=XXOqQo2Bj3qBMeWP/V72rx2WASXe62BUwndTrRDu3m3AKAcUtWbXDVErOnqFz1C94E
         15aVrP4yrhYBzCKXYCfoj5kBOxnWlOVKU4zvRyaf66SN+GEDru7I7AVGnIp0RpLfFeAs
         TKgBrwO43KJpXIrMWfw9gyPzi8CiRSiLpzEUMR+79CQb4yRaBvoG4dvFK8yCy/DfJkJF
         o39rDskm4LrJ6+pCmph3IbwIM5rRTsryICZBzfoI5cTJrbZppnIg4jN5+UoObw9HEZRk
         kTO5V9j0WFiTby22pq4rB6HZrKw3KgWJiWYUtbJM58yaYoFJxYBX8YWzxYQuwxiEAzaN
         gkAg==
X-Forwarded-Encrypted: i=1; AL+hErF+hy5+eOI3/59rGphk1W8CaZnHm9B4Bq28Ruub5YtcbRLcQMQgO/4PzpxdFqdAiTCqov3TzQTz1nfCliQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6oc+3YzwDTtAw1hqqntn87O0q30N1UHpniK5WGoH/YmShDZPJ
	gxgYma4TYdwF87ka9e1F1ny/OjhjIHLtGVBI2g3LiXkUubYBBLg14LzrRjC2BZ696oc=
X-Gm-Gg: AZFdTZdMWZP2ZOMDxORcRCoAPxIVKJMIz3HzwXzzgWRgedv2SusJPcXTh2tj2GzCc+V
	NCGM3J0cJbU1O9likv3PuVk29cdA5zVB5OrjZ8nCyPIp3Bu3oNzk22+C45b8aUdw5zqjp9NWIXD
	00XK5oyrzlGY4WeI9plMtiu36dtEVkdNS176L86m24JR8bnHrVqBEIvQqK5res4YXC6cD6eF3OB
	W8hiGJWjWA1jpz+u0e1/2mTKdp0GnFPP7cjoM/9lYtPd0l1c7Zr4cEHBlC75fAgzPrs86dRgvb4
	1Oh7nLHKBO20+HDduSdRgyxKcdniPS1Zy/TrkqNNmLUfQxtkxqtkm3MzRSWgLzQhlqgUHw7T2Mz
	ChnkjTkVR3W0e/nzTC35Tf+vmY5xX11Z0Xwo93Bqwb7Bu9H6X+eFU46//e2eKCOlqD0QdchrFRJ
	Kc83wblACpGg8l6HuYbaDzVe6MSooq/UYYDUylJoU+SnmhJ9hebEpVBQrNicp/ZwnWy1RwrgHcn
	1MUjwD35OP98BIvm5P1ljLOyxsx9FPRx9xpKXZLZkc5911dq0fn+3byPBTkZiP3YuFGxsqa9xGZ
	6zwpW44oDYpLTBcpQiCyeh/p4qJml3Zq/VIaMw13zYU92Fcq9FCtKrrRU3HYsLEbcfJJxPuqoIH
	O4RHHdNLiSrv2Oei8mKdMNjgRVRcUwdWJc4uaMmvuBHMM9W0/bU8vpEGF4/4MALJBPuNqykXne5
	ZQ07u+1RwWLXvyGMLixIdzuvIJzq8P8kJ7DSQs
X-Received: by 2002:a17:90b:2885:b0:3b3:a421:7e00 with SMTP id 98e67ed59e1d1-3b9b41851f6mr1654903a91.16.1797694704548;
        Sat, 19 Dec 2026 07:38:24 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-6d56-c0c9-4f18-45ac.sta.dodo.net.au. [2403:4800:34cf:9200:6d56:c0c9:4f18:45ac])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097ed7sm1512881b3a.7.2026.12.19.07.38.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 07:38:24 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: Dave Airlie <airlied@redhat.com>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Jocelyn Falempe <jfalempe@redhat.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: [PATCH 0/2] drm/ast: EDID and hotplug for the IT66121 on the Raptor Blackbird
Date: Sun, 20 Dec 2026 02:38:13 +1100
Message-ID: <20261219153815.78015-1-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Raptor Blackbird has an HDMI connector that is driven by the
AST2500 through an ITE IT66121 transmitter. The monitor's DDC lines end
at the transmitter, so ast never sees an EDID and the output is stuck at
1024x768. Patch 2 reads the EDID and the hotplug state through the
transmitter, which sits on the DDC bus at 0x4c.

Patch 1 is a fix I ran into on the way. With an EDID, the monitor's
1920x1080 mode at 120 Hz ended up first in the mode list and was
displayed at 60 Hz, because the CRTC picks a slower mode-table entry for
refresh rates it does not have. Patch 2 relies on it to keep the 120 Hz
mode out of the list.

Patch 1 affects all outputs. Besides 1920x1080 at 100 and 120 Hz, it
drops 640x480 at 67 Hz, the DMT modes at 75 and 85 Hz for 1280x800,
1440x900 and 1680x1050, and the ones from 65 to 85 Hz for 1600x1200.
All of these were displayed at 60 Hz so far. The mode list without a
monitor does not change, as it only has modes up to 61 Hz.

A few things I'm not sure about and would like opinions on:

 - The probe for the transmitter runs on every device with a VGA
   output. It is a single read from address 0x4c and the result has to
   match the chip's four ID bytes. I did not find anything that
   identifies the board from the driver's side.

 - The connector is still a VGA connector with a DAC encoder, although
   it carries a digital signal. I kept it so that existing setups with
   video=VGA-1:... keep working. I can change it to HDMI-A or DVI-D and
   move the code into its own file with a transmitter type, like
   sil164 and dp501, if that is preferred.

 - The driver still prints "Using analog VGA" before it finds the
   transmitter.

 - I don't know what configures the transmitter before Linux starts.
   Neither the BMC's nor the host's device tree mentions it. The patch
   does not depend on it, but it leaves the configuration untouched.

Tested on a Blackbird with a 4K monitor: all modes, cable unplug and
replug, cold boot, reboot and boot without a monitor. The retry and
recovery paths were tested by making transfers fail on purpose.

Trung Lê (2):
  drm/ast: Do not use a slower mode-table entry than the display mode
  drm/ast: Read EDID and hotplug state from IT66121 HDMI transmitter

 drivers/gpu/drm/ast/ast_drv.h   |   3 +
 drivers/gpu/drm/ast/ast_vbios.c |  11 ++
 drivers/gpu/drm/ast/ast_vga.c   | 251 +++++++++++++++++++++++++++++++-
 3 files changed, 263 insertions(+), 2 deletions(-)


base-commit: 078561e859fc2ad49dd792a5e8a96606664dd236
-- 
2.56.1

