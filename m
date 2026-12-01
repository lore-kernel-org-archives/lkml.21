Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796166188;
	b=V8ixnJxYfm1WiQIZdbbSVnyNKp7IJoiqQiN4FAOdQ8fY9SQBOSvXqfFtMHtE/WaT4spl
	 i5o7mmZqbYCAvsY6katgzx2hljbCNW4TkYyQadVOAUU9leva8BwXypbj4KLXwCfxkHSkJ
	 TTnz0PsG11UV8hQ0C/HsqxZs/KMbgiztoQHhG6Qy9AQGqWrF8A1C/wsbrB+oZO4gm4Nhz
	 JYTkV6caV2+s2/bMYA12n5eE1fUCAAWDjhHeR/rBCj5qBpNSx2pPsY96OOze8Cfx+cLex
	 Xo7VL1sjx+2BDTC9oFFnJyQH/yXxW0+jlIxroq51hKkCVaiGJ6DnLEU0je23R7WXPow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796166188;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+QOEom0WjkCsjCCa5IXQX8MGSyJC+f0PbaU/oO3cZ6w=;
	b=pL3Qs6A2+FGGtsycxmiufhCrxNayGCchA6Mj8HhvpznMQXy0/wLMsoQg1JQl2KVxVVkw
	 T0vrTKir2bWx4U8fIKkMqc/pnXNSMQzUDRhFepI4pc3WgeM1LsZVWt6fuv6VcSZJEESyc
	 MRih5VPe/ViDBqF2BZjE9xB5iBIgBTc6zSS2WymfGKKfNoU7DU5wmQ6hKMbA744nSMvA8
	 XoVc28J0DCo50E54G/Fw0Vk8msVSDDrOJ5UlgTOL0hKNAMycpdKAuvUkNjdK4G2HkyU9r
	 TzoKXZl4IUoI5rjZBNEuVSyiDsONcCESjb7+PgcAZHAdJ/Qmlqvyq70jY8HpaG1cKGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yVT2QsKi;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA386606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 23:03:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA386606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yVT2QsKi
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so1029352a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 15:03:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796166187; x=1796770987; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+QOEom0WjkCsjCCa5IXQX8MGSyJC+f0PbaU/oO3cZ6w=;
        b=yVT2QsKip6rlFTTX3i11HctiM4LunPvAU38y3O0O2YFskVKaZWxpikybaK4yjJcbOk
         23qI6i95GhCYZ4M8T0CmbcVYKxmvIFIjQV9kJEyMbPUyUZeii8iSB+hk1FTQnL+lPjlb
         GihXoU463JTH0gpBRVDx2AWIV0n5Z2VmuFot1eMpS6MriXnDlklOf/gBbYFvWj7dgeq8
         lgVFzG4o4BgUBeGAxgCvdrz6tNuRAoS0dHZXLe/hQyT+86IAYRqwonAcleg94sggW5lC
         DBtN6N4LLSwVcEob0f3YJNkmMiouHh/9uNqsREGz9vVARpTlBhz5luYutGGj7+gJqqnV
         WU+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796166187; x=1796770987;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+QOEom0WjkCsjCCa5IXQX8MGSyJC+f0PbaU/oO3cZ6w=;
        b=DVKccOEjKgBKCEABtFjrDV1/ZDd7wNzR3lXeLyGzblcutHBX2HjfaDgFVd2mOzOH1a
         bI299RIx2l3BtRRANkdQ56ZEJRc5WLijcw0z4yGw1QAUXXP/Nd8FPyUZICY/gLcYmf0E
         QMtCviKhqjnP+ta19Fa4byD4POiLoUL5QlTIem6mEnjgOR6blJ6UNoxlZ5NNI5ix2sRH
         HtTkx+kRvebbFCkDSldEXUUdzsHU+tFtIUdHd0Y6mJG4G1PlklX94DMgFcCQwnupWJG3
         M5R+1OPBeBwx5j+XBs920RRLCZMsPcwJtFE8DGACOclKK3ENm+QcXgCJpqEM+KrU68BF
         GwwA==
X-Forwarded-Encrypted: i=1; AL+hErEut6yLh4g0byUp9qPrBeMj8+9H059D3iJLQeQTNkqreF+J0A94t4G5tTiS/+agI9covZYP3g9961gWHBw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9DkU7/yxgE4UHmw5KFxdcIzS9MNhq6IZd6Gvpccl2F/5LVDZDk
	MyPQ9fqS23QaVJjhixEN3+Edwj9lZS2o9i+Hh0JcQN++fryJps8PjywPU7SOSZhwe58=
X-Gm-Gg: AZFdTZf+GLg6j1hP9dDe1dCpQp32nYQig53xsPvIh5Y37+rs6cD8NMyK8q+aV53z9MX
	iBiZhDMb05Wdm75dsXZlzXhaKNsoh3Ugjza0VAD0iaqoPiA59Khkjdsutx8MM707JEFp8JJP9jr
	kTVW3E/I8QJfQU1YuWPldLf6ZRzWf1brMXE4cPiObENPobBKEF7LmANz5AlPQ9zlphsOvNHUa2O
	mK9JI00iF0V2NvnvOCSB5fWi4nqzjqAMIY4RdMQ4g9kjk76z2Sl0693OFS16GdfDg4vHxc3tyCq
	pkeIENpQlcMxFzYwf6KV1ngcG8cI0U/iSsk6eR0+OzA3OYEWVFfPWsVfq9H6+JZ7TAHGhZHwA/A
	nbv8kkcJC70LWBDkSO4vc6ya0NHS8a7ELHFmXEsq1lIVMj05boJULO+FxYNvEYcIIj8c6gIoLDr
	i8Chbn3bzFhrk5BtTiWv2ccuOAhDtfV/OR9Hnxwg0GVySGbShmu1hxAdfRKBvFbB5759wtAumRw
	m8JmOEHZF/6PT6wuoxin9/uKINUXwGV/gx9hTyawD1z3RSjrJeL+AmuyvbpQl6QeFALvYXU2+ql
	aq/GkydooTwtMSfPcAs/14Iop1UV4+P4j7LQ
X-Received: by 2002:a17:90b:1cc7:b0:3b5:8f72:e476 with SMTP id 98e67ed59e1d1-3b58f72ef79mr4486042a91.15.1796166186864;
        Tue, 01 Dec 2026 15:03:06 -0800 (PST)
Received: from hanzj-mi.. ([157.185.136.247])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f13aa98101sm53685125ad.28.2026.12.01.15.03.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 15:03:06 -0800 (PST)
From: hanzhijian1991@gmail.com
To: andreyknvl@gmail.com,
	gregkh@linuxfoundation.org
Cc: Zhijian Han <hanzhijian1991@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+d83b3c49738aea97c0e5@syzkaller.appspotmail.com
Subject: [PATCH v4] usb: gadget: raw_gadget: fix ep0 request leak on unbind
Date: Wed,  2 Dec 2026 07:03:02 +0800
Message-ID: <20261201173001.3141592-1-hanzhijian1991@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CA+fCnZc1qd7hpgp1sN00CHw3JzhkhBCtHMjQhw_OKbzfVMeEOw@mail.gmail.com>
References: <20261124012837.2071714-1-hanzhijian1991@gmail.com> <CA+fCnZc1qd7hpgp1sN00CHw3JzhkhBCtHMjQhw_OKbzfVMeEOw@mail.gmail.com>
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

From: Zhijian Han <hanzhijian1991@gmail.com>

You're right, thanks. I re-checked the syzbot console log: it never
prints "failed to queue connect event", so the reproducer does not hit
the raw_queue_event() failure path my previous patch targeted. That
path is also effectively unreachable: USB_RAW_EVENT_CONNECT is the
first event ever queued for a freshly bound device, so
raw_event_queue_add() can only fail there under OOM.

The actual leak: the reproducer unbinds and rebinds the dummy_udc
driver through sysfs. When the UDC is bound again, gadget_bind() runs
a second time and overwrites dev->req, leaking the request allocated
by the first bind — gadget_unbind() never releases it.

This patch releases dev->req in gadget_unbind(), while the gadget and
its ep0 are still valid. (A similar fix was previously tested on
syzbot for the same bug report; #syz test is currently disabled
upstream, so I could not attach a fresh result.)

gadget_bind() allocates an ep0 request and stores it in dev->req, but
gadget_unbind() never releases it. The request is only freed by
dev_free(), which runs when the last reference to the raw_gadget device
is dropped. When the UDC is unbound and then bound again (e.g. via
sysfs), gadget_bind() is called a second time and overwrites dev->req
with a newly allocated request, leaking the old one.

syzbot reproduces this by unbinding/rebinding the dummy_udc driver
through sysfs while running a raw-gadget instance: each re-bind leaks
a 128-byte dummy_hcd request.

Free the request in gadget_unbind() instead, while the gadget and its
ep0 are still valid. Dequeue the request first if an ep0 transfer is
still in flight.

Reported-by: syzbot+d83b3c49738aea97c0e5@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=d83b3c49738aea97c0e5
Signed-off-by: Zhijian Han <hanzhijian1991@gmail.com>
---
Changes in v4:
- Drop the raw_queue_event() failure-path fix (that path is not
  reachable for the CONNECT event); release dev->req in
  gadget_unbind() instead, which fixes the actual double-bind leak.

 drivers/usb/gadget/legacy/raw_gadget.c | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/drivers/usb/gadget/legacy/raw_gadget.c b/drivers/usb/gadget/legacy/raw_gadget.c
index 4febf8dac..aedc7a305 100644
--- a/drivers/usb/gadget/legacy/raw_gadget.c
+++ b/drivers/usb/gadget/legacy/raw_gadget.c
@@ -328,8 +328,30 @@ static int gadget_bind(struct usb_gadget *gadget,
 static void gadget_unbind(struct usb_gadget *gadget)
 {
 	struct raw_dev *dev = get_gadget_data(gadget);
+	struct usb_request *req;
+	unsigned long flags;
+	bool queued;
 
 	set_gadget_data(gadget, NULL);
+
+	spin_lock_irqsave(&dev->lock, flags);
+	req = dev->req;
+	dev->req = NULL;
+	queued = dev->ep0_urb_queued;
+	spin_unlock_irqrestore(&dev->lock, flags);
+
+	/*
+	 * Free the ep0 request allocated in gadget_bind(). If the UDC is
+	 * re-bound to this driver, a new gadget_bind() call would otherwise
+	 * overwrite dev->req and leak the previous request. Do it here,
+	 * while the gadget and its ep0 are still valid.
+	 */
+	if (req) {
+		if (queued)
+			usb_ep_dequeue(gadget->ep0, req);
+		usb_ep_free_request(gadget->ep0, req);
+	}
+
 	/* Matches kref_get() in gadget_bind(). */
 	kref_put(&dev->count, dev_free);
 }
-- 
2.43.0

