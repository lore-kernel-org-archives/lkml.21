Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306132;
	b=Go/bMf+fQBIQZXb0lzSK3W0S/YvQ960uJ+gz1pmzFfajwnRWnF4daeC81gMGPrYYnIr1
	 BxKcTxslNEvtaU4yS5EtE6IEmoSBLUFfJEtWYcpHn329Pz8h1jKzz8b9DGDkZ1qghLuPQ
	 JtDyFN/rvyTT/M9oJTOum5Dxe3Oc7CrQH1ie2yNzDTaOflvUE3D4gAQFnXyS6rM514rlF
	 b+kwJppnYz5QLHhzMazhYqfXldy0EsQjevHBnJwAl03NDE1Uy/3s2EvRqqvM6eZMeqvIO
	 eMleuSpjlp4bwaoF7/H0/V5gvJ6JzjyQHNtqvrPWH1793qwQ5B54H3Ka6DqxLOuaDfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VvV/qDQoxgZoRL3Fx97OK+SUW3xjeHw0gODPA8q77pI=;
	b=mYo+IIfMdWxCVVsSf71mZCU1ZcEtWnF/Q86WFTZniyT+pNwiCrLb88ud2IUWSwmji1Lq
	 xwW4Q4ZFfw2PkYV5ZUT14e24C7Fl5W+sc9953z6T3NMfemG+3evQXTuIJCRMSdeKFVGua
	 RqSnlfD/3jZfhyV0zQr5fz4qnI5oZBOsozPWvjswyh8Bj+s3KQSMBdCAzEh9Gi94vsVvT
	 3T3mmnBYB7q7pKNVn2yqy9NIRnwFb7VgOFlxX7v4a4cq8mwh3F6IcgIUmOVaIJouL+gru
	 F/BFQGeUok1/JttJIslakihCDVSQrLeUqLcuhzScy66CfPRJjpuLSoGXdWEIA9sDV3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ZO/qpD+P";
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E234C606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:55:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E234C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZO/qpD+P
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so5131711b3a.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:55:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796306131; x=1796910931; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VvV/qDQoxgZoRL3Fx97OK+SUW3xjeHw0gODPA8q77pI=;
        b=ZO/qpD+PLCfI/z2a96g8ybdQ8P72Cr5M/MdFnpacCfmQpFd3yokmlS256RjsyAUehR
         pZWQbljJR/QSjrayK+nYm6u8Y7BE6csVo/AJ1kwT7vX7GfHtVufAWzaynVHOeXwrwPIv
         92lH23MUI40hTmiF41IqPoJiB7tHVbE7bwdDcSZpQXW8SVAvd7AxlfA4/TMwCozgpKNa
         PyHEHoJjhYa16wmD5LbtHi+PtzlIN/m5h+j27cGMetqnKlJMqiGSo7tX9Ix/YyVbqhqC
         0l7OJTYa/5cHo4ULjKeZ9gJYJiYSEZ85KkG9mysjehRGxD9Tlib/b9PLQYWW1/zufVwp
         kxUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306131; x=1796910931;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VvV/qDQoxgZoRL3Fx97OK+SUW3xjeHw0gODPA8q77pI=;
        b=bRgRloYV/KMhp2exR//n8KK/uv+AXQ7qO6JS+9/HEZsiW2CSNXjvxSegQd9W094H/u
         hYJs1nk8Ti/rhwSTYL5R8HoXREd1Jw/4OfYqGSlfKGcKQMOXVdAs8ytQT2xmh0AfNbCO
         kwVBpKwShDHj+aFVX3JBbraXUA0FwGxML9gTgOpl6I3TMHqkNF9jpVAklbTeaHcwEs58
         mb22SvOLjNWDCbObt8s9V9yWEbJqRKbwMZHWkH0i0Khu8WeMbv8jlrk25O6zQV72Sjl3
         jNY/Ht2hbSkFFZJ5Q2h3pIbQK2nUBltJqpxffxUWfaBeFpcdFMuvL0VMOkFXpLXqLWCt
         yuXg==
X-Forwarded-Encrypted: i=1; AL+hErFBOSnTGjmkr9s/bND+tRRZaXkLRUhwbVyWQivFVStewMgg7CKrVrXsKOP1QGPKxuTK4ML7Cc3rpvFRQ4U=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Yv0Z1tfBUwHjafwwMsoktRzUxql8688z2maUXzuKi8U/WTizX
	8yP3q/wTm33OUxCLe/r85IKpxuy01F0716PYWhPOpB0+nrTPKKxKFteXxhWNd3Rl
X-Gm-Gg: AZFdTZdNMSulng7LoGILyJ45i6XAFX3rbln2HB3a8jmyX7Uc5F7yeJU49Z6ocxoDLT/
	xr804nbUfU77TmmN61WM0YVSg5cVhrxwIY3gX4MWP2KcBD2XVXN2TVNGRvCofbI1/Pv/KD8Bn+d
	3KKesXav5/3fB4NVGuHaOniMEMHwUlNI0WtIvSKc+Ao6kfGlu8ACAz121wHN+GQ5aKaPv9qvbIr
	Vg4AdwT8pJSaBOzSI7yuk7qMPANl2AOfFyXWscLQDolgLIR9KrbHS57nGW36XUkUhJv/YJ6gIBO
	KW82eIKQWqCdpRHO91KAA3xi3HzOca3aH4XgUqCN5g8qyxviE6x2ChGPQiBAKRlJK1qLnHPxFO3
	kwvjzM/11SbMWF7GHvs+ryCydiWHHfkyYtI0IEopGmFt+tIrMP2I+sFr/vDEjkMqjNbQ/RjuCfa
	m5zM2AjxsKV4ALxzg6SsKaIxlFIDvKgtV1CyZ33bUh8dfydKl08NYdXgMzZIfP5pVWxubVVxKke
	VlO38eSXNDRSf6bq/nWdCKAxQZ04VjVeoHGBhQUAQJ3vHEUSvkwYVGLjr8pcCgdREfBN5IPuR9E
	326GrPAlyOjwY2ywWaqpJbBn1e8E18Z6saBlSbQOls6nHbJItQ==
X-Received: by 2002:a05:6a00:4217:b0:89e:ad95:e01 with SMTP id d2e1a72fcca58-8c87d1254f0mr40259760b3a.46.1796306131058;
        Thu, 03 Dec 2026 05:55:31 -0800 (PST)
Received: from localhost.localdomain ([112.170.44.210])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873b27900sm24044794b3a.47.2026.12.03.05.55.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:55:30 -0800 (PST)
From: Junyoung Jang <graypanda.inzag@gmail.com>
To: Bradley Grove <linuxdrivers@attotech.com>
Cc: Junyoung Jang <graypanda.inzag@gmail.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Gwanhyun Lee <gwanhyunlee@gmail.com>,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] scsi: esas2r: bound binary sysfs reads
Date: Thu,  3 Dec 2026 22:55:22 +0900
Message-ID: <20261203135526.1026638-1-graypanda.inzag@gmail.com>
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

esas2r exposes default_nvram as a mode-0444 binary sysfs attribute. A
1-byte read passes a 1-byte kernfs buffer to read_default_nvram(),
which writes the full 256-byte NVRAM structure into it.

Patch 1 builds the defaults on the stack and uses
memory_read_from_buffer() to honor count and off. Patch 2 bounds the
copies in the mode-0600 live_nvram and hw read callbacks to count while
keeping their offset-ignoring behavior so write-then-read exchanges on
a single fd keep working without a seek.

In separate QEMU KASAN runs, a dummy SCSI host registered
bin_attr_default_nvram or bin_attr_live_nvram. A 1-byte read of each
attribute caused a 256-byte slab-out-of-bounds write before the fix
and returned 1 byte without a KASAN report afterward. Physical ATTO
hardware was unavailable, so read_hw() was only build-tested.

Junyoung Jang (2):
  scsi: esas2r: bound default_nvram reads to the requested count
  scsi: esas2r: bound owner-only binary sysfs reads

 drivers/scsi/esas2r/esas2r_main.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.43.0

