Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341619;
	b=QODthgBnjliUUFNziGMW+SI/7SXQ4/gdw9If+M1aXkvhoKy4syCPtuHg2lBcrPi+w/z5
	 oOigKn6Nt7+Za6oj9JdkGnPuiUhAoMYVf4RZZNDw6HpHT8neNqhwY9fVJOeursRnit7Rt
	 +whh5JH6ta+sfFAChfub24eFUKNttCYv18t94iCmEnT5HFEHeyYm+Kmjlr0LoJvt76um0
	 iVoQbw1mq3IdINm4QBCnV59KOR9/oBtv39BffcffeSrXZvTu/WD9iI4CrM0WZz4wtPCXy
	 Y/DlBug5IMVbKcgSTlLbosbjplirWI4Ox4PY19CBnG78f2qVn1dlb3DnUoszyVS24wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=apVCHBFxIIYkcpkkVAfpJIPUbnswquXHpQAJaWvon0E=;
	b=PHLZx9iIhXv4pp7frMLJd5eP6pMt0HiMhMErOP5ErpGpGCGauPK9b+TAlJgu3gOznzmm
	 iiJ4W7kDFutncIB2inJJVjRW6RithtI8VimlwlEa38WxmxXjXyoGLPMM+SWCgqHE+CJlC
	 w6U+nbjq72fcj/wiQM2/rcMmTB7FTqWdVu8OMvkq/0K9Qubah59NRgpSms3mQrZemHIZw
	 UAzC18BLgy1JT4P9sLHUSszJhTn1j/uM5feVw4XMvR4IAOJD4JW3Ud4pqGfVp+4Va+aLm
	 BLcll+WxWtH++eXSMxkqdxeepm8l1eDxiAJ4+IiTLdLZnoEPGMf1rqANtZ8X43XxTXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TkfyKOvu;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EE51606A32F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EE51606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TkfyKOvu
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a7a3b29c11so763215e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:33:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797341617; x=1797946417; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=apVCHBFxIIYkcpkkVAfpJIPUbnswquXHpQAJaWvon0E=;
        b=TkfyKOvuW5jKxABjl/SVQAbXNIn4VXmhX+LYiIQudn8HcK7FtfGRRopm1fJcMmKdFO
         cGniFmWQhYymEPHTyQOMpci/BRdwEZcKWNWVU4RQPSiyYuaAsgCx0TyHr3NG3j3eL/MR
         hV+pY0nhRB8iWDD3LuZhjphDrtITP2ioU+/Ja3d5rx6PfcW7SxMyDoF+IDhCGKFzQJ+1
         LWqjD/XKp+V1f2Jj/VJoDacTCSYO6pfrASiPl6nbJtV+XyVzlffk0iR2Cq/IOcdEYlOr
         fhhlm+QY7V6Sq7fMFDKCPnwOFo1kNta8uxHIeNzcK1wI3SOJBSzmTezwzPCuMBaXIq5r
         SvDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341617; x=1797946417;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=apVCHBFxIIYkcpkkVAfpJIPUbnswquXHpQAJaWvon0E=;
        b=nep7MsoovQNolz4wEsXoUor7jWYHDmTOBnliicEkWhjLiw5lOuSxucAx0Wcxu1O1H9
         PTP9sS5mw2Bc+X4GngVZS51mVgN3CBd3xq2YVf6kmTyDAzz3mhY+jNELpyMOoJwdf0DB
         kOs45xJ619Yd9d9ee+BUTnoD3Jp4mbViMfdTQRLH7EPHXiUXced88vyIUZ0fGr/AuEwy
         q+qY3D5EvK+bm05ZRvwyb0xvBAkM0mLuJFzE3CWhz98meG++dvPeHk6aCxOF9cXHETrx
         6q0D5r28WRHpjtzF/VyUIqX8hvtdBo7voR5jm1U76Il0mlwP71VfvSylmu7IDVGBJCRP
         L2nQ==
X-Forwarded-Encrypted: i=1; AL+hErEx1rEHP6nfCQ+enO/bate+VaswFe4yONkuIYD9OvxYhHhDFujP7eJCqolzjOVQrAhVFg0+xtq8gIPlYNM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEt29BwC+FRdjmb0WBF1e26zvZ9uF1a9w9ZIjv2PXm6egr4G2w1
	HLDoneO5wmNmWAWRDqkrhHBj47n3hZD2/k2pdTwEyWq+onUKfMfaOXNN
X-Gm-Gg: AZFdTZe36OKkLIniL3b1anZPFT0ErVGFR3dmycTakUW9Fc4KN9OG3YEukrxoHZTCzgo
	augKPt6oBnLhKjKfuix1eC4lc1JHXjmhF0INw5azyyoDMETmB1d19lnb3um1XhEP08ESOT7SqJy
	6db0AvJPbWY8X9d0MY+HOcs5JrfE1gy7cWJ+UzBGo/eCZXVU0AJflv9Qhv4HcaodY7Q9X+bNHX8
	WO/ubtLZUsD24Fx726QB+wX99l9b1o3tSDWhfkQtHV3GREA65RdZ71CfMY2e5RacL2SZP8bcceY
	eWzxQHRKR5TuxqA7uN4+yQYPXkEtFIGhsUyo7MGIyv07SbGUEVCsP6Hp0r/3+V1wNrkA0/urgB6
	rdUoC10WKMD0Ou+4sywPcl7TgXIcPdSt5GOXR7+7LhnfcjoRvGdwlVGh5wnk3aVD5pk1TO18lza
	E2MTpMJa53TBmF6i+tqoNvLiXT9rYWCnOCI4rAjd6sMLCx/ienn6wC9GboCppfWlIPLwNi65qrD
	CCbmJsgo8CeLfDyqDqfpCWCPlhUjOG/nZ5ZxHtC6xjSEyCTw/IYX6Tu09F03u2v0rfIsmFmz1kB
	SFdAuAFbQ7VO5qkZ7vyZWRk4lViuGahQrbUwrD72iPs059x9RvMvpg1J5BdXvIHtm790i6FdqN6
	Xioo=
X-Received: by 2002:a05:600c:2d81:b0:4bc:a43:762 with SMTP id 5b1f17b1804b1-4bc2e5c2de0mr162167205e9.1.1797341617375;
        Tue, 15 Dec 2026 05:33:37 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:389a:990e:90c6:ae0e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd030cesm56272175e9.0.2026.12.15.05.33.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 05:33:37 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: Sean Young <sean@mess.org>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] media: lirc: drop the lirc_dev reference in lirc_unregister()
Date: Tue, 15 Dec 2026 16:33:33 +0300
Message-ID: <20261215133333.66860-1-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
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

lirc_register() initializes dev->lirc_dev and takes a reference on
dev->dev, which is dropped by lirc_release_device(). However,
lirc_unregister() calls cdev_device_del() without dropping the
reference from device_initialize().

This prevents both lirc_release_device() and rc_dev_release() from
being called, leaking the rc_dev structure, raw event state, device
names and the raw event thread's task_struct.

Restore the put_device() after cdev_device_del(). It was removed by
commit 7e45d660e4d4 ("media: lirc: allow lirc device to be opened more
than once"). Open files keep the lirc device alive through the cdev,
and lirc_open() holds a separate reference on dev->dev, so the device
is not released prematurely.

I found the leak with kmemleak during repeated unbind/bind cycles of an
RTL2832U USB stick (dvb_usb_rtl28xxu), using tests scripted with the
help of Claude Code.

Tested on media-next with KASAN, kmemleak and kprobes. Before the
fix, five unbind/bind cycles resulted in five calls to
lirc_unregister() and rc_free_device(), but no calls to
lirc_release_device(), rc_dev_release() or ir_raw_event_free().
With the fix, all three release functions were called five times.

Also tested unbinding with /dev/lirc0 held open and ir-ctl blocked
in read(). The reader was woken with ENODEV, subsequent read() and
ioctl() calls on the stale fd returned ENODEV, and the release
occurred on close. No KASAN reports were observed.

Fixes: 7e45d660e4d4 ("media: lirc: allow lirc device to be opened more than once")
Cc: stable@vger.kernel.org
Signed-off-by: Bilal Yazıcıoğlu <ahmetbilalyazicioglu@gmail.com>
---
v2: use the full commit description style for 7e45d660e4d4 (Media CI)
v1: https://lore.kernel.org/linux-media/20261215120845.56327-1-ahmetbilalyazicioglu@gmail.com/

 drivers/media/rc/lirc_dev.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/rc/lirc_dev.c b/drivers/media/rc/lirc_dev.c
index f7b8f1f66d9b..34f0dfec2ae1 100644
--- a/drivers/media/rc/lirc_dev.c
+++ b/drivers/media/rc/lirc_dev.c
@@ -790,6 +790,7 @@ void lirc_unregister(struct rc_dev *dev)
 
 	cdev_device_del(&dev->lirc_cdev, &dev->lirc_dev);
 	ida_free(&lirc_ida, MINOR(dev->lirc_dev.devt));
+	put_device(&dev->lirc_dev);
 }
 
 int __init lirc_dev_init(void)
-- 
2.56.0

