Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797129253;
	b=oRmjfUEdsGqUbSg0J4AWRaW00LhEtWrEA1XJqTf0jMtmtjenVihDUVHkPC/oJb/stq27
	 gdAoY36kwVhBaBCmt4iNWB/0cYj3aYrzWfsiOJiUQartCrR1Ecsc0vY35+iKUoWZj507q
	 LIadvaPMjjHb9n1hXHEG+H0xDBGoiH6AHlU75LC6ctuDHZ0LZpBGTybtfgfUtVWZ3nR7u
	 dQPEszG5baqQ4/7SIPzleydDZrau+Qti4OWiPJ2XFG0T7Bcfy/tmBDI3rb2VukNBwe9uk
	 bY597NkWgpDtyA2WWaXT/nbc4J0IF2pwhljrtDYOfgrJGLxRHH8agrr9QlqhkPu0BCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797129253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6EoS4wK6QJQuNgBWcJ/SxbbTCiDopjOjOsu6QxD3VQs=;
	b=0avwPvvYjaMaPjpufyTBGl0ezTy1RdF8cnr9OEjulOzXxjQlWEZtew3j0gFTgnBz+f6J
	 GZz6uZMXZb5TzWWehjNHBNttrxPBJCKq4QW90e86iDTnLXPmrlKFusoLbBpQzP/VzUpNP
	 KBwduEbOpy53RKpv8FOrDoCcGvNFAoIWKV3NUfz0Yx4UlMm3rPTdfCcx7KnkVSI7hIzjQ
	 UQ0T2nENK4lJqzneWBI5Y6+NuJ76PMfoRvBv+I+KI/QDi3P/THDHiyEHnSYm5xiq65VBG
	 IA76ylEjy4N27TgH2s7a5pBco3RS4K6VW4zUqQ6h0Ry3d/+hlcCRcCTrKXJaRaWbBEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CxU5Oxkf;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A572606A329
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 02:34:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A572606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CxU5Oxkf
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-921cf98f9e4so11880816d6.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 18:34:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797129252; x=1797734052; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6EoS4wK6QJQuNgBWcJ/SxbbTCiDopjOjOsu6QxD3VQs=;
        b=CxU5OxkfPu/+1l31IArnCXkO2ivfM2Qj7NpZhpMubLML5gxcVnXxkUq9E1uIxA/H/o
         oNAQpeUBDu89kyYkqNpd3AegvKFHEN8grTynB6GZI0MsXltfQGdjffVzxgTUQB2Vo3Ne
         XTtnixWLm2O5puXRJPRFNpxmbwdwa+Y4LoELV/OtMfc8Db468+VDX/9Nd6nznt0AfHgs
         cMvD/Zd5tvNdPoFj8GuaHDgXAd0ZJgkVZwx44gVU5TA+qQL8lPE2EO9mwj0DABp6iZP+
         ZxpIrj0E3Kg6FRAjH8irMNSmU6+UQ6yS3gEG9nRtnRhLp1k4HUBeXmEKcr28IrOO+rNu
         2Rzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797129252; x=1797734052;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6EoS4wK6QJQuNgBWcJ/SxbbTCiDopjOjOsu6QxD3VQs=;
        b=2u0VQp+1yYZ93EeuxFPjTAhv0m4IITh8z7J4ipBF7QfbevebKwHC45rlMuySi2KhF9
         OXt92Wf1v257VauQYRBoco7RUZj0WIlP4pm6rmrl4D3rjNh55WMoTo8HNzttz/wOPSYp
         i4liakMsd7cwpWyVrWx7Eh5LPguQ2rQyA4ckyUnt6hIOtApwfTcC1eFiRb3iPFSXtFeH
         H2qU9o4pwj/hRGR34VHJSjsumDQ9nSRRuwrpENyr6Gcj0Z+9BytB4mJ4l50mcvbe3zQh
         qGi1Rp+K/t2ucgJb5RUKT9Hv4uBUgFyDTRiPwqdcHQ4+VjvyIdY1qJjs9Uur/huQTS+0
         wslw==
X-Forwarded-Encrypted: i=1; AL+hErFTVuYZrEGW7MfLVNdoctArGohyL76kPGDDNlSpRjoLkLQPVU5/xHT8BgRx3N3LYiHKG6+xHLMCif+dE2I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtVl9NIGGTMZ1i73WprSbOa7GPZinm5zoqaD1VWHVCA+1YNPyH
	p/xctXwfLtpyZpQm3YjpY8k0PTGcG8cc227HFtPkYo/vr9V7URNvmdL6Xv9OdQyxd8c=
X-Gm-Gg: AZFdTZeWhy0G9AvRw8nO8HBxMqudtD2gzOxP8YvUp6GNjBOAL7erlDePm22LDKVZPHG
	Wt8SGADoYCcZXG7emD+r+7Kfo4hEG68R20XU6cR+Qi2DOn4Ma120SRBLq20KByWC/UIX3otcArc
	Lnj/zajkLGGwL0+VYsNTlhvXcAgdU34w9MMQeNle1rcgtrv3+x6AhadfWVvcEQNNW/tknM7nDOw
	J3DXdjFQGLjaESI9NIxQlba999oOOJd6fJhCr3gMNl3urIgHTf/ypsXwl9RhA2wuRQwR+O1M9c3
	AlBntHYaU5SeZA2Swr7i5ZLD1i9wtHpUUEDXsVTS6s2sp4e5PeFNRSN3w4cyfJzVQzJObRIm1Ss
	BNMFDtLmjinKbl42cu2SRMCxa1YFGuhAgfRuQFziUXWu9oPHoQp5hpp7nPqIA9VSvIlRKnQgX5z
	tWkilD0oXCGu5jy3yBUeMOxJoRoZbnFZ5q6TOd1/S6uLRC7rAA3Q6Z2zQCNEhErFKpXEmTNo58v
	QzDAnXkWIrmTI/HjiKlBj+iNwfb6reTrDdwqvzcJSfJCO+IwCMmTChj9bm5/StDIsGoVb65SgUu
	3R2Rv96wc93CDIQSATy5tkmmxSxF/ayYMJJhbusLwvajvuhKp/o4jRmC0Koi2uF0wZhlGHbM4Mf
	IDRI=
X-Received: by 2002:a05:6214:19c3:b0:921:d246:a90b with SMTP id 6a1803df08f44-923fc061971mr45877916d6.21.1797129252012;
        Sat, 12 Dec 2026 18:34:12 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:296d:bead:b9ad:301b])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924075d65b0sm4214296d6.0.2026.12.12.18.34.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 18:34:11 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K . Petersen" <mkp@kernel.org>
Cc: Gulam Mohamed <gulam.mohamed@oracle.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH scsi-fixes] scsi: target: core: Bound identifying information to Data-In length
Date: Sat, 12 Dec 2026 21:34:10 -0500
Message-ID: <20261213023410.86818-1-bugs@stellman-greene.com>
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

spc_fill_pd_text_id_info() uses the CDB allocation length to determine
how much data to copy, but the iSCSI expected transfer length can be
shorter. This can cause memcpy() to write past cmd->data_length in the
Data-In buffer. Limit the copy to cmd->data_length.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: 7011e8aafe8c ("scsi: target: core: Add emulation for REPORT IDENTIFYING INFORMATION")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on 60a37fefc2cf in arm64 QEMU with KASAN: a test-only probe saw
byte 8 change from 00 to 41 before the fix, not after.
A reproducer is available on request.

 drivers/target/target_core_spc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/target/target_core_spc.c b/drivers/target/target_core_spc.c
index b70e81af867e..4f0a909aa34d 100644
--- a/drivers/target/target_core_spc.c
+++ b/drivers/target/target_core_spc.c
@@ -2361,7 +2361,7 @@ spc_fill_pd_text_id_info(struct se_cmd *cmd, u8 *cdb)
 		return TCM_OUT_OF_RESOURCES;
 	}
 
-	memcpy(rbuf, buf, buf_len);
+	memcpy(rbuf, buf, min_t(u32, buf_len, cmd->data_length));
 	transport_kunmap_data_sg(cmd);
 	kfree(buf);
 
-- 
2.53.0

