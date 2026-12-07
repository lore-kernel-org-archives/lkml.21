Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630839;
	b=QS80MYO+ytX1TTVZajHiCRwrGNPO4BqJJ+4SODBlcKkxesE8ECAY841vls6MN7D/ueUx
	 5x+SnqPbgiTE1E3AMclBheAerURAOslDc/7N4h0sIbpezZnspWiZoIlFRbDUxNd02IWNt
	 XTW6EQIat0+ona/lX0LQr23c+OB9fFQm0XY3ZsI649JGNaNXoS+QZiimeL+uPqyHDD/Mu
	 ojAI7UiFr2kq21cKz7ko2lsPJJeyIm3ezY9Hpo5NbgKEsVmmqG+c8NUKPDA2c/hYF4uoq
	 g4tL8tDMWaO99CtRAaHznMwQZYiHgjhT8o4S3Ca1Pu+IRKa+CzSiU7/T1fH7rV+yYSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=DUSzJ5DtgBqEou8xUrF7IBH5W07VtlELvPiLxgt5Ztc=;
	b=Cn6TMDvoEF7zkZJUwIG1UCswZCT/6mmHPF1flGAYkiLFQAawJ6pE/SQpBsuyh729dEBZ
	 uU9r5SzKpkPY+JxX1QZMay9ORaRCahKwWftV2qR6WZu/2KU5zFdPerHSb8cW6BXjP+7Du
	 bs+mUYVgePZ6VxCA4SP1iVtfXwp63Al1254ZnMRxpugdMSlnQYGOkutGLpYLOIrouPWfQ
	 ARvs0F+tIIENZBGxAa56KotCgCzYpY4Hm/OlcOKs8uT0WnT5To6mF1ZY8ww3grNKIKSgl
	 75/xZbGTq5SkfJ7rbBWyw3+c58cwxoth5j+TBIMdNDGmtE/uJtFZDLdUgx3hEuEXAyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eq7mBLNK;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 908D5606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 08:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 908D5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eq7mBLNK
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c526cd606f0so308632166b.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 00:07:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796630838; x=1797235638; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DUSzJ5DtgBqEou8xUrF7IBH5W07VtlELvPiLxgt5Ztc=;
        b=Eq7mBLNKYsjktXkDFj7bao0+4mfsB+7OtArtfyrQwzFGOhRKoS9QnKPf7NOO39CKhR
         KyKyNDsUWtEYpWpyV0hbp4GhcuszgLgAjhgbILFjeG3wiy00NdrpztX6suc5R6B5wM0K
         GtktufAloJPb7o/g728h77kcakKQCkCEVYsF9Rt2JP507LC/Adp6O2KJkrmISFexrRa1
         LtKYQ2nZFO2U2Lc3KAlxOoJNF7hZMue5+davdoBtsHv14O6mNrY6L/1vtzwIpwuaYtMm
         0xVBmL3KVBhV5GruELk8YPenqCh9SFZnbXhe5qScT1B51uAn+K9VL3ijPpFD10guxZ6s
         iRdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796630838; x=1797235638;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DUSzJ5DtgBqEou8xUrF7IBH5W07VtlELvPiLxgt5Ztc=;
        b=dwOAZC90RCdAfdwNpTWLLFgZf40Evu/5xCCa0ypaeS+U4E8Sxd+I9aqHtv98pAxTPh
         aJ8EvAloxUCLNxZItia/+HfqTTk6UiYdW40iJwG3NBCJ4GCRyiKEWKv2wzD6n3iiK3Ou
         q+pDASB+lUsnzI/xhK95qiuLPDeiWGUWMN3pWEUkxHguAxjyvNPj5XWTMDJ7w9PfR375
         SvOiKN8c4/Mu6jYZSI3dyUYwHjT0MJ0q6X/7ZbViy80DysYrShjrrQLUv0iADOHDaB09
         LX1Zs2492d5ItCMli8grdws1486JaICVV7E/99izZ3WyMMjl9n5iXs/Wj+vlPdscquSd
         PhGQ==
X-Gm-Message-State: APuU4Z9Emh23GDA+92wJm7PwZXrpeJZIagwA1E53q4j2Rk8JmXKhLdOp
	9fPsQdzzA4y1trhzyoZTgTFd4/dYrofC71+Hx8buNyvl1v52r2Uk2CRz
X-Gm-Gg: AZFdTZfyrR66kF69Lfwi+GgFmafk3QU9zGDNZLB4keHSuZ6euNc3KKaEhJnOfTAH1qs
	SnyMET9O0CCrPrNsG/kOoIQGSgYJGqBwUzEDxt4t+pc9+fYrxEIbYE3/CTcGRt9CfKopBRUV3v7
	heiHGXgUfYMlGp6G9nL+iASG8qZXPZ1uOTkrIBreKn/1OjNiBi3ULGXViEZYCs4mkq5dCwfIcnm
	pNzWq7NErteoTFCPuUvl1t/HdO73xdFmKFvIw0zZa5hqaOaZhs2AYjvyDEeE1nl06DO/1TxeEEl
	5L6tvQ6LPXxDy28Z1emOCSBo96wxGBkn8PVM0mOEYo9HwdJ0q5rPRdahOV6+qiTn+0wHAK2G8Vr
	GRI9UBoccDxh+iQeST7/wtVjnYiIr9RVyKLU6USyCdXd/C9spTsuLIGyB20vNrvetfksa3BrQO5
	HMIJN04pWC+7OZrU1VltrcPiu24riwt0ngtVqL/wOCyPBAnaYRRDFCbD0SXZ3NLax9mMkbsxKCI
	rLbNPC+jmkIAlviV/XOYvOFdEbsswYqbKz7u5Zcsh7pDNW3yG/SIj0FCxVtEFYLP0jUVVI/hv5G
	HwaG7sK3pGWzU8tDXAx+aW4KTn6T3JHOh9lltwyI5s8mgvRBQMbZf+vNfw==
X-Received: by 2002:a17:907:9618:b0:c2e:40a0:7978 with SMTP id a640c23a62f3a-c52621da5admr546683766b.9.1796630837715;
        Mon, 07 Dec 2026 00:07:17 -0800 (PST)
Received: from localhost ([188.146.172.182])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b433f23sm399492466b.69.2026.12.07.00.07.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:07:17 -0800 (PST)
Date: Mon, 7 Dec 2026 09:07:11 +0100
From: Bart Chronowski <immersa.bartosz.chronowski@gmail.com>
To: linux-media@vger.kernel.org, mchehab@kernel.org, mkrufky@linuxtv.org
Cc: linux-kernel@vger.kernel.org, stoth@kernellabs.com, 
	syzkaller-bugs@googlegroups.com, stable@vger.kernel.org, media-ci@linuxtv.org, 
	patchwork@media-ci.org
Subject: [PATCH v4] media: dvb-usb-v2: initialize mxl111sf device pointer
 earlier
Message-ID: <iirq3owt3lznduvrqfaq7fkogfssb7lpcchkxyjtwpvnsnc6y7@lkmv2rvbgqoi>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Userspace that can access a newly registered MxL111SF I2C adapter can
trigger a NULL pointer dereference while the USB device is probing. The
resulting general protection fault can crash the kernel.

dvb_usbv2_i2c_init() publishes the I2C adapter before frontend
attachment. However, the frontend-attach callbacks are the first places
that initialize mxl111sf_state::d. An I2C transfer in this window reaches
mxl111sf_ctrl_msg() with state->d still NULL, and
dvb_usbv2_generic_write() dereferences it while taking usb_mutex.

Initialize state->d in mxl111sf_probe(), which runs before the adapter is
published. This closes the exposure window without changing the I2C
transfer path or generic DVB USB ordering.

The same probe-time assignment was present in the linked syzbot AI patch
job, which used Gemini:gemini-3.8-flash. Separate validation narrowed the
fix to this assignment.

Fixes: 4c66c9205c07 ("[media] dvb-usb: add ATSC support for the Hauppauge WinTV-Aero-M")
Reported-by: syzbot <syzbot+f9f5333782a854509322@syzkaller.appspotmail.com>
Closes: https://syzkaller.appspot.com/bug?extid=f9f5333782a854509322
Link: https://syzkaller.appspot.com/ai_job?id=c5284b5c-3f14-4e95-a4b7-6ee38f0d2e1f
Cc: stable@vger.kernel.org
Signed-off-by: Bart Chronowski <immersa.bartosz.chronowski@gmail.com>
---
Changes since v3:
- Keep v3's probe-time state->d assignment and narrow the patch to that
  one line.
- Leave fe_lock initialization and the later state->d assignments
  unchanged because neither change is needed for the reported crash.
- Validation used mainline commit 007722b8211f. The target crash occurred
  in 4/4 unpatched test VMs and did not occur in 4/4 patched test VMs
  during 300-second runs. A separate diagnostic run reached the same
  I2C/control path in 4/4 patched test VMs without the target GPF.
- Rebase onto v7.4-rc5; the relevant source files are identical between
  the tested commit and this submission base.

 drivers/media/usb/dvb-usb-v2/mxl111sf.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/usb/dvb-usb-v2/mxl111sf.c b/drivers/media/usb/dvb-usb-v2/mxl111sf.c
index 6404eb74db32..7a060361b3f6 100644
--- a/drivers/media/usb/dvb-usb-v2/mxl111sf.c
+++ b/drivers/media/usb/dvb-usb-v2/mxl111sf.c
@@ -1068,6 +1068,7 @@ static int mxl111sf_probe(struct dvb_usb_device *dev)
 {
 	struct mxl111sf_state *state = d_to_priv(dev);
 
+	state->d = dev;
 	mutex_init(&state->msg_lock);
 	return 0;
 }

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.43.0

