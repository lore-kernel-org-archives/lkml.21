Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798218097;
	b=10H2VGT0UmgWyl8bHL8SuwMUmznYLsT+2jaBDafBsmr1Z7PZimwOVrOmiZNzaWr+22kZ
	 Ebmh/r2o9knTswmeA3BoYpzaV4j9W4ROkMB+7jcS7qhVaRClMTYJQdH25hEu6BsPM7MCN
	 zr7gxwc4LFPXjMSJmgDt8oP5Uz+lEX7xxx1oZ1dV9iTfsGv7SxjzbgnWblKe0NqUFMW2w
	 ukCG8W7cot+libNF7PKsbSoeyoIa0l1hbiegMEbC7kzKfnfrhk449d1LLI3sw/9AtlIzr
	 3K0ez6s8pf1gFAhMevDJk807UJrimdN3wGpgqy4S2wJGwA+NSa1CozrIimf3u1BtGTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EPAUMrLSd5eewHoSv6NEzMBQlVJvlyq2yT6Az06QpCE=;
	b=GUkxZssDzcg0+1m4Npp/fJa9PYHk6n9Gn9Neu/r+QkQW+IuFCA/2FdKPH+jwNX7V/neV
	 lGLlMJg1nIhvA5yl3G7gTu+vZ6/sOsQHte7XlbnSief+hEBkGAfE7HP5IePT+2MJDEi7o
	 nkceilU+UHHdbez8YjVCMY8vR6jRu3OqAOBYvyKVX+hXsMHIGAc9WcTAtZI6nQ+OgWYVx
	 JNeiSY53gJ+ChR7699e2CCAe98rKtNh0WaXGsYGH2sFERUxvdbidjRtMwRXqV5nekMyDA
	 TgHeOD9OUvyZurpvG1WDGUBRD3YerAc3fi3PvCbqQOD+RkidCqws5CiHJCyIZHCx1fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=pass smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XUFjAsRq;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 716E4606A320
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 17:01:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 716E4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XUFjAsRq
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-926613a5cf9so5176476d6.2
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 09:01:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1798218095; x=1798822895; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EPAUMrLSd5eewHoSv6NEzMBQlVJvlyq2yT6Az06QpCE=;
        b=XUFjAsRqKcP+umMB9Rahh/8NUhppANq1XcUV6raZ+YlCOtwjdGaUugH74xpW73rFnV
         GoPuaiX0dPK+HwtLTuSNSOG0WdImwI6bBiWlx+X8HEFwgwwitCMUl2c9q0ZMRIBMyvHt
         udUcP8lHqTqf1oc63tC0eoL6A/O32Ml3EncFZNZJYMxXq0tefxKrePZoBtObrL3NRjrx
         x6rNTNvLiLYflQ2ppcSNj7MFpOkcigxk4iEJl/7wTPFDSOFVW9gDx1YeV8penJoH/ylO
         3oQW0QWasQAph6YUYrw+HUcgOmIXYEoSnTeavpbKTTTgfRBbyZuquPdlMH3UptgZp20E
         ZKLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798218095; x=1798822895;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EPAUMrLSd5eewHoSv6NEzMBQlVJvlyq2yT6Az06QpCE=;
        b=aQ+Ul+RUuFqQMbcyclAbfVlr27K1e8aA6vjfRr8xZCevliOFolvmK/adTTxs3CSn5h
         TzlHVhGfmvU5VSId7jH29oRMEmGvwOlBrw5P6zARdngPPN/DIdwi2lxUB3yaOtP/GGAX
         gM6cLDcRigXwyWv+Og7QXksazE98xah4Cc8ma7ELa4ee9o5F0b12oKjjXIN19Tuge5wh
         Sc5myFBnY9NVZRhNeDtnQkD0XfvBtIbJmM80CZJD/68DnI0HrWlGWUv0g87r1rn/oqiy
         K0HIRSacnx8TNbLKsOvnIloiceqbXS/dB21HdbFqRyPpTxa2CBpAAjLDH4HK6z48HLMh
         eLNg==
X-Forwarded-Encrypted: i=1; AL+hErGi13+YFN9vaL205qz6gZaRDhuYSAXcbHbj6Vq15dGaUQuYgeyZyl1JW7bH9QOQnUvJNQpmth9kO6PaV8c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSBfciOqp8hCXhAyzj4M9NdlK0wA7eH0If62M4qcgAVNYusH4W
	BWwSZ9FqfKxSRFDY18LWp1fMUWL6+1iQ5HFKXbe+T1RYgvbBpy96oS159YmiHkxcdQ55JQ9kJg8
	rK3yLPn4=
X-Gm-Gg: AZFdTZdOyEgq29GGuG3+08LsNtA7p14lgyrXF/hChNJl32o0HK2TEaggkpHAPtP5Vy3
	LMfJ2st7e6YxNSxFYVksy6/AQ5bz6kbIOW9JJjtAoiWISJUHfSVAcBQcAVRxLVAo7E2SyY6vydH
	0wSmpv4ylH/Lamele2QRkKOKZkGRZ4OWoLkAsaaOdDZurMGWBgApO/vBBpUXG3daqyQ1ecg5n6C
	x4Zt96TB2/lJah21GSYq5gSAk5ENWAHntC6Hv7WHsx68zTaTE/Ga2H/utm+34tfnj1qOZrE8c5W
	8dQgHgEizwb8J9TAfR5YxGeDswv+c331YA6rVMqoOYSsQfVUSfRV7R7p1yRS+lezkZTKPQRz6w+
	E2JANRi3kTgIoo4D5kXI41k6oT7+Eys69VYkSH2eb5W3bAW8OT1WhWClevflOMd6tTiIbA/6tD9
	XfU5F5F2kP3MXbRL4GqMuva2VCFFhw+ci3OHUS4PdHi8j2nKu96rQZZp+BfSjZ01hQx0ybwoYZx
	cS0AugRiqvfLLGP4kQ42aRSoiTVW68aA7oBGT95llGbOO2G9jHr+OfYJQfPzsHZagQbJP7SgUER
	iqBbWqcadIcqq57vpB5+FY0FM9fBdCr9puKTlCKT43uUrR+LOXtXdc4tQOL2c9/FWKFFnITY4MX
	QmTgTebYNIjSVOYjTuLqnsurqklw7+vNDnSXPwOMINK8h
X-Received: by 2002:a05:6214:2b8b:b0:924:6ef2:3358 with SMTP id 6a1803df08f44-9249fe87ce7mr215311856d6.52.1798218095305;
        Fri, 25 Dec 2026 09:01:35 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:6ccf:d817:a75d:c8ae])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247821802fsm157105446d6.9.2026.12.25.09.01.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 09:01:35 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: Stjepan Poljak <stjepan.poljak@gmail.com>,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] vhost: reject NEXT on indirect descriptors
Date: Fri, 25 Dec 2026 12:01:33 -0500
Message-ID: <20261225170133.6282-1-bugs@stellman-greene.com>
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

From: Andrew Stellman <astellman@stellman-greene.com>

vhost_get_vq_desc_n() follows NEXT on an indirect descriptor, so a guest
can chain up to vq->num indirect tables with a large len, and
get_indirect() translates each whole table.  Fail the chain if a
descriptor has both INDIRECT and NEXT.  vhost used to accept such chains.

The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
OpenAI GPT-6 (Codex) and Claude Sonnet 5.6; I reviewed both of them.

Fixes: 3a4d5c94e959 ("vhost_net: a kernel-level virtio server")
Suggested-by: Stjepan Poljak <stjepan.poljak@gmail.com>
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v2: reject INDIRECT|NEXT, as Stjepan Poljak and the Sashiko review
suggested, since v1's entry count could be bypassed.

Tested on mainline a3e4404bbb72 (arm64 QEMU, KASAN, preempt=none): a
32768-descriptor INDIRECT|NEXT chain completed before and failed after.

A reproducer is available on request.

v1: https://lore.kernel.org/r/20261211142516.94046-1-bugs@stellman-greene.com

 drivers/vhost/vhost.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
index a00151932e4e..bf2f0e8e155f 100644
--- a/drivers/vhost/vhost.c
+++ b/drivers/vhost/vhost.c
@@ -3012,6 +3012,10 @@ int vhost_get_vq_desc_n(struct vhost_virtqueue *vq,
 			return -EFAULT;
 		}
 		if (desc.flags & cpu_to_vhost16(vq, VRING_DESC_F_INDIRECT)) {
+			if (unlikely(desc.flags & cpu_to_vhost16(vq, VRING_DESC_F_NEXT))) {
+				vq_err(vq, "Indirect descriptor has NEXT flag: idx %d\n", i);
+				return -EINVAL;
+			}
 			ret = get_indirect(vq, iov, iov_size,
 					   out_num, in_num,
 					   log, log_num, &desc);
-- 
2.53.0

