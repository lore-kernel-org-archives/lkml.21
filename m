Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726812;
	b=CvARIC09nejfig1e1+74Sef4lt21tSWh0xWys6bUsBRW+oyXiugj6neq3q3n2WecL5zc
	 /pssLpao7IkFOurk0OJlcGV5vu30LAnfg+1qW9mGHlkQ0lOH7X+iz3SPPxuLayBac0xOV
	 nTDaU2uhL3yXq9o5Pa/Vd5YQc65/lGRJhs9e41KvmhvhCPuyq24xr4jWZiZ6vCWS+2lRD
	 jHQ5HShE4iHI8RaInAUqEZyINLwLCc0b0dOdcHYRfaxf7mVzy8hlZ7MLUe+VAfmx+82wq
	 namtPob88jToC1COuVfUBV2a4f6/LBImBpNsIeR6bZSz/qtX39zqG3senIGhm5OY2eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LAB6X2Xqc+K+rIWYu3QRXnQ4czN+zPV/dxpDRPAau1c=;
	b=0hyHTF1N+YO4o9fwU15/K8GpymFY+dXrKN/WByXUjQ4M7RXRHJA6USSiP8BS12VBVU6X
	 R+lrLaeRM0uo0pSvywOprBcmEeY4TpjnVCIrD78Ab0wZvSf2lf/2jvpNJLNWNJ+FXRAgc
	 goQW/yFLPkpmuZnSlsyOOtMVwrBW4kdJWWIrBCycjV6/srSMKQ9HDHDlRfjZl8b1kDKhn
	 /holPtozbW9IpF7nKV8J6om893setXjOef7xktpHjEVLxDAfEW2wDE3YGY0DFbHRLzq6L
	 Pso2zr8i9NtQXOfziCjpsEP+b4cBv0m+CYbOhDmQnpngy4MFhP3R/9LjB4vXkWJV/qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RetFF1dn;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D025606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 10:46:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D025606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RetFF1dn
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc08ef4666so4073525e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 02:46:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796726810; x=1797331610; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LAB6X2Xqc+K+rIWYu3QRXnQ4czN+zPV/dxpDRPAau1c=;
        b=RetFF1dnWo/wwxl7wmqYQK6mQccLuikCEgoOvNA5/fe4w+vn/M7d0Tftl3xphAruIw
         ckHY66Q+KJn+Z7/Wl8InQ+l27mKITR8rW0fgzsb8pB7PV4fasmQvhjy/eWS66l7upM3g
         vNyJldt0iHFpQ3DyvHKbZiv5IQBgwLBVh1XBpM9P5c9rsF1NPDEYCZIRKTtM7sCA3hWR
         xI1e46gwyAwnm0B1mU+3pd14M+IqK5ZKXQjVqsjCo/SzScVjcQgc7akp1teZXGg4l8xh
         GP1cHkZh5Bm8bvPUV/T0lICx69YMy7RQrEsI7MpMbIw4GFYcRJbZ23AVd0xCtyN2qsrB
         5l7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726810; x=1797331610;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LAB6X2Xqc+K+rIWYu3QRXnQ4czN+zPV/dxpDRPAau1c=;
        b=boA//mUHfBPw+EmD/dt+VHMort1YPkOAx84xkp0diqKXPtOpWK+mPBZSfRUD4tkCJ7
         nuoYuBXUDOVXxt+IYxiqXiBWA1Lb3D+ZUHB5OHRlcDCktL0s2rczNzyUiKMO2yKpD+sc
         yaFKcTJl0FpEu6WNVPhcmYwz+gkRMWMDiIcAun/PvEq/Nehn+WxHyU9YXmprFSXyX3OV
         U2hXIwdcHBJHuokXcQMWyNSLi4Aev/JwmsidIu7w3QdENvRJW1oT516j2YhGVc9aq8C5
         ChikXkLTwKantizMjq+X76PdizFrvtWJwK9uIjoMCM3UlMStKean1KOcSGJrlDLLV8hB
         QThg==
X-Forwarded-Encrypted: i=1; AL+hErGeoEpWtjMjHgErFGecuKct3WC+LQWahcE1XE1xETbw/DZR4qpOJCseLiR1qxcf2ARscKyMiSPQaDHdpM8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/X/IDI1kfTLaaxSAvKoRIZjbztTxGxCctP1tmUGQGYw+ufe2U8
	+YpTj/K1IZ87P6o06bjMqRFBhBfXgIFLUEO9x78e60FCwAbZ01lEcsUDQtJx2JjIsq3xzg==
X-Gm-Gg: AZFdTZdQJg87F6PvBzfvULJpKJRwQGoVZc7sAgnFwsU6iM3eky6j8QeHPjpHjuMmxX7
	JGJuz0HHddMOhBqugXz00KGNKQoiDEE454ikYPWbiTpHa6NUF+zdWsgFIaShgVlem2u+m4BsslL
	tVWfuJ58Kncj/MWM20hiaiWHYmFfOIFnAx5JKznXvVzoc5jWzczf+6TSxCi3i5hHSJ1kVRzIZR7
	XHELqtbuPXeREaWcG0LlHyhwCocPGV2ZYvKLQj+DQ+A/XircDndZQ6GkoQ2d/GzZpk1cJAeTDei
	erfUwUelieUi87tmoDfZC7yiCEQ5/rQvG3RZ6hQgOfk32Flh4ahGPWymr0DN+oGF8v4bHu7yFWT
	xlqW3IDb0ueAmMh9WIpZjayy+AL433v1t29OOE3NWljKHhU/MEWUybDLFk5LaMNTFzc6JeGMXFC
	bc9NgCmWJ1bhmkWk/BzE6Yo46/1fKnfqsF4kxzBTZ6GBXVFAvh+O/6qQJZRvhZ54OEzkjgSN3uy
	LlrR562mEiOFkyistgeb3JY85L80HR7sZjr12TZUzJD1zmO3mCqJm6ImJuTfYb1yqOMqj6FpQYp
	DFqIDWOijMokX3Xl99m7X8cHHw==
X-Received: by 2002:a05:600c:4688:b0:49e:65f2:db64 with SMTP id 5b1f17b1804b1-4bc06bae1cdmr46091305e9.5.1796726809844;
        Tue, 08 Dec 2026 02:46:49 -0800 (PST)
Received: from dev1.kernelcare.com ([2a01:4f8:172:1c85::2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07c55014sm44269725e9.2.2026.12.08.02.46.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:46:49 -0800 (PST)
From: Andrey Misiurov <andrey.misyrov@gmail.com>
To: Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Zhi Wang <zhiw@nvidia.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	nouveau@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Andrey Misiurov <andrey.misyrov@gmail.com>
Subject: [PATCH] drm/nouveau: fix a memory leak in r535_gsp_rpc_push()
Date: Tue,  8 Dec 2026 11:46:37 +0100
Message-ID: <20261208104637.792243-1-andrey.misyrov@gmail.com>
X-Mailer: git-send-email 2.43.7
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

Since commit 9802f0a63b64 ("drm/nouveau: fix a use-after-free in
r535_gsp_rpc_push()") every fragment of a large RPC is sent as a copy,
and the caller's message is freed only if the reply is not an error.

The message is leaked if a fragment cannot be allocated or sent, or if
the reply is an error. No caller frees it: r535_gsp_cmdq_push() frees
the message it is given on both success and error, so callers treat a
pushed RPC as consumed.

kmemleak reports it when the first fragment cannot be allocated:

  unreferenced object 0xffff888141940000 (size 163840):
    comm "insmod", pid 4806, jiffies 4294989688
    backtrace (crc f2232866):
      kmemleak_alloc+0x61/0xd0
      ___kmalloc_large_node+0xc0/0x130
      __kmalloc_large_node_noprof+0x25/0x90
      ...
      __kvmalloc_node_noprof+0x54/0x210
      r535_gsp_rpc_get+0x4b/0x260 [nouveau]
      0xffffffffa78de195
      do_one_initcall+0x116/0x6b0
      do_init_module+0x266/0x810

Free the caller's message on every exit of the large RPC path.

Fixes: 9802f0a63b64 ("drm/nouveau: fix a use-after-free in r535_gsp_rpc_push()")
Cc: stable@vger.kernel.org
Signed-off-by: Andrey Misiurov <andrey.misyrov@gmail.com>
---
Found while reviewing a 6.12.y backport of 9802f0a63b64.

I do not have an NVIDIA GPU with GSP, so I tested it with a small test
module that calls r535_gsp_rpc_push() of the loaded nouveau on a fake
GSP in memory (the unnamed frame above is its init function). Tested
on a 6.12.88 debug kernel with KASAN and kmemleak. Without this patch
the message leaks in all five error cases; with it, the message is
freed once in every case and KASAN reports nothing.

 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/rpc.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/rpc.c b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/rpc.c
index 3ca3de8..733e382 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/rpc.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/rpc.c
@@ -685,13 +685,13 @@ r535_gsp_rpc_push(struct nvkm_gsp *gsp, void *payload,
 		/* Wait for reply. */
 		repv = r535_gsp_rpc_handle_reply(gsp, fn, policy, payload_size +
 						 sizeof(*rpc));
-		if (!IS_ERR(repv))
-			kvfree(msg);
 	} else {
 		repv = r535_gsp_rpc_send(gsp, payload, policy, gsp_rpc_len);
 	}
 
 done:
+	if (payload_size > max_payload_size)
+		kvfree(msg);
 	mutex_unlock(&gsp->cmdq.mutex);
 	return repv;
 }
-- 
2.43.7

