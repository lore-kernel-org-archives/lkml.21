Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798185351;
	b=Cu2R7aAMmLzw8Ql4osP1cCyZz+fm4b2zlbkGp0id+Qw7fsHDKL8oa975c3vAh7ohdYGp
	 aT3o5ZNcqBqnX6iEGmd6KqSa5HY3OO98A8eF2AfV+u7sxhlUySAPT7ipTxLjct/LHyGuk
	 ifiT6KpItlfws2VbxzmvlSboMtNGFUlulVAqaGJ1Bo9cVfiSoDcL/isi3PeoStmgt5FC2
	 Kd7Hdl+qdOqbkyXX1cSM3cJaXEhM8oqPu3ZAbmvrunipYxdEt6Ln+606NTQLUgBn8Uscj
	 VB9YlYlv1qPRrQlGpRXzI5egLUb2r0Iot0X9ngFeM67c9AzJ6f6U6wJJ7kr4Z000e9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798185351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7rW7E5wRVVaxE0yKLWIDz7FjzQIqnmyLCepvpQ+5gd0=;
	b=2y54fb828zT1dOBstoTJJ9SHWGOlezUNMtImLYApTgMhoC3cQaFUFRcewT7qodDBCgzZ
	 0g+OTMaX384EHf+NPa4JH6W8215//dUP5h9qNbdvxCUDr8JU4ZXNUWzVIBXVAe0Yn9diX
	 NmdnKFe0R4PPemQp1HcG+x7+n0qfYYP9gViuyXRxroFx4Xl6jL6pah7XaO12axAvBw1yb
	 eU070l1asTN4ctxbOGCMtIYNPtdIbLwV6A2hU4dHTeDK5sUATi0OYxTViJ4mFPXs8RGBp
	 uru0URQGQIO+eCqRcRUSHMftXfT+MsomweWJYlSC2QZ4MEnQ60yNNvTj3LDkIVjSY/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=b4GajVXo;
	arc=none smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D028606A320
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:55:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D028606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=b4GajVXo
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-52573bfc96aso620432fac.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:55:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1798185350; x=1798790150; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7rW7E5wRVVaxE0yKLWIDz7FjzQIqnmyLCepvpQ+5gd0=;
        b=b4GajVXo6j5SwDMP6tHRnln0pZdTyPRiRs56YzaUJqNk4Tuy7lI7PhwRd7btuz4uV+
         BOH4JpJAV/V4NrBDa7kQ7dA2EWI0Q42VBs2u1C7vb9GcT7aShYDRlS4r+7Td9nucwBFi
         oMJ7VP3j/mEgzAuv1l9LuktXhQQCrJtpvniqM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798185350; x=1798790150;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7rW7E5wRVVaxE0yKLWIDz7FjzQIqnmyLCepvpQ+5gd0=;
        b=RC5JvzsnBtWufHc8SVrmYZ+TZFQ6UwKbjWi17C96/pu+BxVrHnr7zLilOIF1QyTl6k
         TdooKGI4NYJBxvSphiJxel8QoGIcRztp1v3hWkwwG/lnxJ/d8TjaWBHZ9j03WUpflepP
         A/3Q+1iCcXWo+L/gMMdSGKIQbKKTkkhg9IDo13LLHX08RhTtN8r1B1XBPxVMBkSkMM0+
         3S+sIVKA3pp1gVu9yYsKlki/pUDeXFu+6BDg75V6sQrQLO7KFxjoCvmXnJOFNnR3TrUM
         Sgs8jk1/RQfNjg66+A3ArHkRu0yWIqzgel3jywZmi9dLqSEQ4gYGNbxmYawcvhODuxXp
         vABw==
X-Forwarded-Encrypted: i=1; AL+hErH/xcYthLQ9wciSSSoxTTRxKKIOAPGPK/mrCDRqf3pdwT/Ju2syeIzyTVuCQmXkSeIFiQJU/KKD0i7feik=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6ZjHa7s9Gs/ICQaCIV2JT0tlUtTefkj739Y7FyY39UBdbsoQS
	JPu07TvlF1/LNCB64GLesbjSNnlQPaut0iBCfuZoovRUroM+7l33W9jxXn1jMtyv9A==
X-Gm-Gg: AZFdTZfEMNGO/1t3wpUTP5FAMNQZsNenMHph0CuEUEeu6J+7ehQ/LlplPNLwHjGkV90
	Iq4RHeJvGFFOikMtIaMGqMcBW4gS7n7Rk5eEphVShWbTdx+7xet/cm9bJL7avYAyqRTJmiACBJo
	9qyVEriSbLNW27ib76Yhkffj0tMFnhV9rReaqycUHhUMnHzmJCdFUCKyySFAKjsh5VmUFvIlWof
	Mas6warJpyGGMoxJVPjTHox/q34DXXxGmHcswDO7a8CaGwLcuVHFatun7GXVRHIXdAXyMQWcIja
	9A3WSSa51ELoU1KdCCGteTvb1RtaYPDP0gOKXdxxVHrbAKQoMo1cP8vd+0NjEwPDdAyhAjir39W
	6eFSnybJeJflb33fe49AQynofOYT3pQ/pr1emIdAUuY6oCAPjkWxWz8aM38Ywa2BLGcuPbXGDLF
	io7KgwFSCJeXnqACz9Itw415rsNwyp8arvjrOTJOopjV1AgfbhA8jwVy4iZeRd+qInAk6RTs49X
	polwmsI0LPSabp4rlea5TAoWFVXmqle5VeTKHIuWNLZDXZY5MlvTBFKqlQrQgBhuIY+lWJkJpNK
	cxiNVtfJZ1jBSaWT8gfOWmP6HJSEzZh5J0c8OMEPHIQUdvxIhDVVefFCIXK+l8wuqSw6jc/3t+1
	RU93LYB9GWIAUIek=
X-Received: by 2002:a05:6871:42cf:b0:4a7:232c:2b67 with SMTP id 586e51a60fabf-519818dbbf8mr8440092fac.22.1798185349977;
        Thu, 24 Dec 2026 23:55:49 -0800 (PST)
Received: from localhost (139.118.171.34.bc.googleusercontent.com. [34.171.118.139])
        by smtp.gmail.com with UTF8SMTPSA id 586e51a60fabf-5142ce364c3sm14045816fac.14.2026.12.24.23.55.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 23:55:49 -0800 (PST)
From: Junichi Uekawa <uekawa@chromium.org>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Michael Tokarev <mjt@tls.msk.ru>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Junichi Uekawa <uekawa@chromium.org>
Subject: [PATCH v2] uapi: virtio_ids: fix comment description for VIRTIO_ID_9P
Date: Fri, 25 Dec 2026 16:55:30 +0900
Message-ID: <20261225075530.3333996-1-uekawa@chromium.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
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

virtio-9p is a file sharing protocol (Plan 9 filesystem transport), not a
console protocol. The "console" comments for VIRTIO_ID_9P and
VIRTIO_TRANS_ID_9P appear to be copy-and-paste artifacts from
VIRTIO_ID_CONSOLE and have caused confusion in downstream databases
such as pci.ids.

Update both comments to describe virtio 9p as a file sharing protocol.

Fixes: 3ca4f5ca7305 ("virtio: add virtio IDs file")
Fixes: d61914ea6ada ("virtio: update virtio id table, add transitional ids")
Signed-off-by: Junichi Uekawa <uekawa@chromium.org>
---

Notes:
    Changes since v1 (https://lore.kernel.org/r/20250527041123.840063-1-dancer@debian.org):
    - Use "virtio 9p file sharing protocol" wording suggested by Michael Tokarev
    - Also update VIRTIO_TRANS_ID_9P and add its Fixes tag
    - Add uapi: virtio_ids: subject prefix and resend with authenticated sender

 include/uapi/linux/virtio_ids.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/uapi/linux/virtio_ids.h b/include/uapi/linux/virtio_ids.h
index f9056af0c622..5f44c4013ec5 100644
--- a/include/uapi/linux/virtio_ids.h
+++ b/include/uapi/linux/virtio_ids.h
@@ -37,7 +37,7 @@
 #define VIRTIO_ID_IOMEM			6 /* virtio ioMemory */
 #define VIRTIO_ID_RPMSG			7 /* virtio remote processor messaging */
 #define VIRTIO_ID_SCSI			8 /* virtio scsi */
-#define VIRTIO_ID_9P			9 /* 9p virtio console */
+#define VIRTIO_ID_9P			9 /* virtio 9p file sharing protocol */
 #define VIRTIO_ID_MAC80211_WLAN		10 /* virtio WLAN MAC */
 #define VIRTIO_ID_RPROC_SERIAL		11 /* virtio remoteproc serial link */
 #define VIRTIO_ID_CAIF			12 /* Virtio caif */
@@ -81,6 +81,6 @@
 #define VIRTIO_TRANS_ID_CONSOLE		0x1003 /* transitional virtio console */
 #define VIRTIO_TRANS_ID_SCSI		0x1004 /* transitional virtio SCSI */
 #define VIRTIO_TRANS_ID_RNG		0x1005 /* transitional virtio rng */
-#define VIRTIO_TRANS_ID_9P		0x1009 /* transitional virtio 9p console */
+#define VIRTIO_TRANS_ID_9P		0x1009 /* transitional virtio 9p file sharing protocol */
 
 #endif /* _LINUX_VIRTIO_IDS_H */

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.98.0.rc2.307.g244b56dba8-goog

