Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241967;
	b=CLu4DRgV2WX4Mm9Gz57Htk3UE1Qryeh7318god5PxtwJ+VF4xZhDI2/eFq2fK0U4wuyc
	 jPkRZN5V0ZBcgjIM/t/KHr32r39Lfub73Tj72pTjs6CkAt2y4eJkYDKdTTBZOeEZqsnDz
	 urTbZ59FsYU+jYAQCfRTOip6Nqt6khf2/8YGkzJit649eiTo57msH5SZC3cDDZZfdb7/U
	 PzIkiNF96NM9O4noZTwk9npaENPKg1ZBVLJbYOQRC+Bn8RoUGQ7oFtvaq1RI41y8VWo3V
	 8XdTS8CRwd7bwXmOYJAtCMQL6UsQngRJu7ffCRaEC/wRb7ZleYC3vg6HWfJMyuK39Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HgL9hUzl7H5ZoBaV95gErolebfQvZPpMQ8C+bZ50cBA=;
	b=R1TKqB/YdOC7+/WGEUHDIfvxM0pjnB5uevcH7+9GSunnYdrWvWRSBWd3cH4jWnYo8QQ2
	 CTKtIqzIQ7oRP05Wv0JNOjuhgQ/ZIqSr6oE1/Ex9lIb+TqQAYRzh82srMV19YBIsj4MGy
	 cRyc1VsruZONNzuFukMW1Fr52MFzLe3GSxU3RV7Iysg0PhcabYdVUbSbKbskhU0M1sx0P
	 WsZEs9l+Vl6Oq2x+mlNE8x865wVqUS19Z1+kxjPxUsyOLNtPFfa1wfkk3z0HoenoTjNhN
	 Ms+rdzEwJR96Z9otC4wbnSklr8onljV+0Mgq0pRtZoFAAXw7o0teFBppCAKn2i42/3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=pass smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=BTQWqAvl;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BFBE606A321
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 23:39:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BFBE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=BTQWqAvl
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94b098d8ce5so279281285a.3
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 15:39:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene.com; s=google; t=1798241966; x=1798846766; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HgL9hUzl7H5ZoBaV95gErolebfQvZPpMQ8C+bZ50cBA=;
        b=BTQWqAvl/D/8HZgBlCbmaCO0YqCPz9HFITw6e2nkqH5NuQTqfIrcnLUKGpQOqHpT9O
         +p3Kn5oEnnVndpZwjX8Q5+BuSjBUfgFZKMknTjyaEKQ8Bi6zJ12kjeOWa2k4OjAWGZsK
         I9b8yQIwgK2Uy/e58svvahHAoHLcIAxM+P7v9EPmTedM2YEo+L0KZlEKmjJ5OLlpd6UP
         d71ZKtn2YS8yxfOK1AXKtATJ9D2cDCGA+Ms+SfU9ZnRP5X4TAhR2KoMPLbQ0fFKPbFgw
         D2+vFLMfYiAz/p7HfUUVB+WaUZfYaYBvl1tVbsAo5jFegxSxUCGWddtns76c+2jyjPjz
         N7UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241966; x=1798846766;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HgL9hUzl7H5ZoBaV95gErolebfQvZPpMQ8C+bZ50cBA=;
        b=kC+24ytpEnlvGQAfIekeLDbe6SiCmZMBP/ylWChJUT8hl1MXEhnQVEQ9O9+U2YuZGw
         LV4Be3s2F8pO8P43Jb9tlNGOzXevzdpJjhWhFOIn/tzJcOg7EOuKZox6e+mLXUJaU5zM
         Cl+SBU4XeXlsJKmZrphfW9Y07Er+S648u1H0nQdPRNFg/Jzbr3hzWIHwH+tJlhZ5HE7Q
         3RrF5dsuJxLuhtgZWNQ+UB7GAhm4P9dqA+2HVvSLbXe80QSuWmFUBr4y1II6Yja3b+B4
         MZt77oxnXo/fyyZkTh50btdl66mhRcJ/FfI/NVLnj49+fNnDU9WJs5brpLmiee50wJTo
         lh6Q==
X-Forwarded-Encrypted: i=1; AL+hErG0oTB6vF/lhb7YiT2pOgDmCAdd/BYGzyK5k0GD56bWF6K+LhP3y8eOq4LHl+1XSf51MM2qxvBfOp2E/BA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpghgrFWqxOw8QuRbJJXh07JNn4zHFy+dZlSvzTAWSQRq8edzt
	cdxC/RKEqe2ipTrkVBC4YHs4swKI9GrQz/NJQM2hGzAdm43GSMOvAzbHmcDqcZwVArI=
X-Gm-Gg: AZFdTZd4Qs4jpP0H9aeTMT/jxGaTICjAqtDBBxwLuH+/7V0qI3jw0oyB6NDDdNmwmEh
	ZIrM8YH4OWfhwMbmQeSFWFMd/njT+os9FxMqvQvW29RK8NTEWqw2AHoVlc003Dx2osr4E+jvLdC
	G81eShsEhu/G5OxG4kCS559QRGrssp3yVflEwBSUFr0Yi7/RGEQAQxbF1nk3jFkk4BQtmXe5mqN
	9oMdd5HNQzJwC/BvngUDjOvJN4aZXv0aTMvJvwlPNzMc+ddPXHH5AEan2B03uR1WN/e9y/E1h2W
	rXCPAGPNcVanT2879P0wsa/uXYLxHeELDR1RzdZfIP2nFuzXxaKPUOmrwTogCp2OYp9KaX53eVH
	vwcPgFuzbE6t+vuyokUyIZXbRSf217ewtM/Ruy2MLMu/Fj1jRK0rhVFfGjczB3Q0vS8Y1/NeLcB
	BoznQ7r8uRGRWjiIEYcSPbOH1juaFkllHixo07p7zgRImyeOx/mO6g1Xwfq4ZG6rM3ERPkex/rF
	++DppPoiexQSVLznn1iByrSKXlJAHE0cCUbgTth9PxOusSKKgFz82qj8Kh1VlYErkazio80D6GI
	VbGaiAWwzFoo1NL/ZlQZb1ZxbSzMdlaIJLcQxA6lko1Nbx7DLO4Mk4JrmGpFJwZpw9nnoa+OqHw
	sdWbMWwH7RxKzrkOnZ52z29M=
X-Received: by 2002:a05:620a:aa01:b0:954:19b4:48c9 with SMTP id af79cd13be357-9562d278f5amr1902362485a.13.1798241965885;
        Fri, 25 Dec 2026 15:39:25 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:6ccf:d817:a75d:c8ae])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-952b4454d0fsm1501255685a.22.2026.12.25.15.39.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 15:39:25 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Konstantin Shkolnyy <kshk@linux.ibm.com>
Subject: [PATCH v2 1/2] vhost: log all IOTLB segments of used-ring writes
Date: Fri, 25 Dec 2026 18:39:23 -0500
Message-ID: <20261225233924.76890-1-bugs@stellman-greene.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Andrew Stellman <astellman@stellman-greene.com>

With a device IOTLB, log_used() stores the segment count from
translate_desc() in ret and then reuses ret for each log_write_hva()
result. The first successful call sets ret to 0 and ends the loop, so
when dirty logging is on and a used-ring write spans more than one
device-IOTLB mapping, only the first segment is marked in the dirty log.

Keep the segment count in a separate variable.

The issue was found by Claude Opus 5.5, Claude Sonnet 5.5 and Claude
Haiku 5.5 running Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
OpenAI GPT-6 (Codex) and Claude Sonnet 5.5; I reviewed both of them.

Fixes: cc5e71075947 ("vhost: log dirty page correctly")
Acked-by: Eugenio Pérez <eperezma@redhat.com>
Reviewed-by: Konstantin Shkolnyy <kshk@linux.ibm.com>
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v2: add the test Eugenio asked for as patch 2; this patch's code is unchanged.
v1: https://lore.kernel.org/r/20261211142519.94248-1-bugs@stellman-greene.com

Tested with patch 2 on mainline a79543c10b20 in arm64 QEMU/HVF with
KASAN: the split case failed without this patch and passed with it.

 drivers/vhost/vhost.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
index 241a2e2a6e24..2fa4e8a46a41 100644
--- a/drivers/vhost/vhost.c
+++ b/drivers/vhost/vhost.c
@@ -2625,17 +2625,17 @@ static int log_write_hva(struct vhost_virtqueue *vq, u64 hva, u64 len)
 static int log_used(struct vhost_virtqueue *vq, u64 used_offset, u64 len)
 {
 	struct iovec *iov = vq->log_iov;
-	int i, ret;
+	int i, n, ret;
 
 	if (!vq->iotlb)
 		return log_write(vq->log_base, vq->log_addr + used_offset, len);
 
-	ret = translate_desc(vq, (uintptr_t)vq->used + used_offset,
-			     len, iov, 64, VHOST_ACCESS_WO);
-	if (ret < 0)
-		return ret;
+	n = translate_desc(vq, (uintptr_t)vq->used + used_offset,
+			   len, iov, 64, VHOST_ACCESS_WO);
+	if (n < 0)
+		return n;
 
-	for (i = 0; i < ret; i++) {
+	for (i = 0; i < n; i++) {
 		ret = log_write_hva(vq,	(uintptr_t)iov[i].iov_base,
 				    iov[i].iov_len);
 		if (ret)
-- 
2.53.0

