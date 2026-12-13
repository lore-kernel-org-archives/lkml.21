Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797129256;
	b=V9rqN7Qbw4F+leg+hwAf0JWEWImORItkms7lqlz7yqEQOzDwm6SSIg6gKFhG0CRqxLjr
	 6FwdJq8BL7M4UcJnsornNPYW6mJe0Chf328KgQXMbKZP1qPNrO2hukBPTw83xPkAFEF3F
	 GJTlLMCYc7uP/2cGetAkXdanJDo4PFTMcT3007JcZJU3pu2HTb6ygDvyCgRUpmZ2KieHe
	 1Vsyjsrx/3NzfybUlOXfB6rStE3poKS1UABSIDW+GMHfTuQf1dofuvkj0L8m1/OwlCh1P
	 Yys+gGSK87vVFiWvggp+fPSkH0cSWjJmVvs99hLumoutK9cBmJh1lk3zt0DLORmwW/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797129256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BHZhCzt/Sc+KlxVqu7hTMToIlF53u+h/SfKi8SNhZT8=;
	b=AQEeTJ8ONAFONG1TXy2ndO2AcDzLvWlsGlLXoak8BszsElKL2OxGIY/+cEbVomFASyZp
	 GT98otahZWYO35+pY8ipUYumNvr4yQXMt7D0H69m7XJ0mnMaU5NzrFPKmFTi7OgH1YDvy
	 qYHjj97yVFLYvpaa13zhUy2HyyGtpdVfRVfI+QaJ71OPSC5lMFzM6X/6iynHxiauQkzEY
	 Jd8i1AjjOlh4YnkMYX7bDWFSsaFhfnk5eHh8r1DOCRJzEI2A5m5Cv4Szc3ptS31MGrH9r
	 Vohu2KftZqCkbuA5UwtIM+Iezxhq4JvGvXXekeKDq3gek9wvwsB6a4TBPO3LrJpXohQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iAjAhHFU;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 052C3606A686
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 02:34:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 052C3606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iAjAhHFU
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-9213f004a14so29688356d6.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 18:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797129255; x=1797734055; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BHZhCzt/Sc+KlxVqu7hTMToIlF53u+h/SfKi8SNhZT8=;
        b=iAjAhHFUxKv58x9c2UAb2TJm9LH5TGOzHEdXvoHxC6Mal7FyUeVd+BLLK59wHhliYH
         jTndHcHMoS0icsHQqpr9nHyLeJi7rreUF9oggWCOBMIs4C6eQtegqeI2jyrW8nBk2GlK
         MekcrQMIfnpt47gRGO81h6Z0XiiXJ7eEw8BD9SDWmHgJHBH5tKXhYfKRm8CAM4+BGmHK
         XZRijCUgB6ea7eIvOc6ZRmWqFhT5OYzb2IMV+FgMoE40H+XVVtok7horlXOSUWfnQV2K
         D70P3/LSutgp0q5uz4ueRkbQN+GIhG6Vd0e+8plizOi+kG+ZuRrnedy5hEX2OeDhmv+Y
         6vuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797129255; x=1797734055;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BHZhCzt/Sc+KlxVqu7hTMToIlF53u+h/SfKi8SNhZT8=;
        b=jMT9KilEuWKwS8FQmF1ZkLxWhC4nVa4teq11LV6led2+8Sz6NYIUi25LiZsEevNe5r
         ETD+L8blqvp0E4qFGOZLVAaRtBYm2n9ONOZYtiktUhhvD+e1Zwn052cXCb/rNePNZc82
         XIuLbmp9O0zosD5o3nTQ1S2eqlIAcM6/V+bDUuWMPA0DxwVshx7KBI6mV63tvO0lTHja
         +7Jlxfc40nrk7cL/tEE8t85H53FbPE7Cn85E8SxiZTIsLjV+CLQvvAOhy4yt6TipEeQ9
         vQTo9FVmwNxgv96abphjn4vJf6YmW+KTRsWtN5nzshkoWQya5rdjRWeff/OhGv/vKtj0
         Ih3w==
X-Forwarded-Encrypted: i=1; AL+hErGUSJx8Wf5hdgD6ya51/mlqr+VgFW+VTcuNE8RciZ5gvqqebFcynUtFX6274TBre1ob61M++f8ry7pgd/U=@vger.kernel.org
X-Gm-Message-State: APuU4Z+GqUbnACJX2PMP2zr14oGcJjLNEv0QxmyzGQaCwfwwngkt2KVK
	fj9Bj+AuVUMvZW47281vlMO2FqJjQrU9LgIDNkbSowWfYCIAnVgAXMedNkwePATVOd444+nl05g
	7yXlAqWM=
X-Gm-Gg: AZFdTZeqUozlWAgJvjiylPfmUXf57IRrJg2ek6wb/qerFqIhVF4DMEBm0wol8MyTV3r
	0mxzclETsbaGb+sgdkyseDQhu5RPO07NkQizgxWNWYSU+qhQEkJ6ycOh4gg38btTjSO2CkknPUT
	bLux04LdiVlj6pMCOSQIe7iprxMx3PePfYisZHxT3iM2HemXZq5g4hiK/6NbgfU8YT/4wc55+VK
	++5x+QGpqajHkD9gUPxc04Db7HpmhZIAYsSR4vWVCLglI2BuplPZ0pEQf/vlcuY93kBVQDU+7wM
	5wxOdmxG2FKRA6Urhrl+SvG4RpB+JSTuxyad4kfCBWyaZo3KO26AGM/4yNcIP+1Y3A9MUNsTCeu
	ktkpzQ41snjl5JYUpGTI8Kd7Kd5JtOAc84I5069eqaKx8fh0cdoAigRVOkH4DUbGoqL9oabzz1m
	0EjDOLpHd9HlWWY8bDK9OiNOrO5TWOXZqTeSLqWLEc4BPzQLzQhd6doyTJ0dB/JFWsolDrYkbsr
	KY0Y38eu8Iy6PrthaPeIh92/eaYazEYjkhlhU+1LuXvxOxRisJBfZU5dENBJTL12qgAt0KkDGWz
	azNY0RdI99vv+ZUUsVn4SINzWkEAx0gy0Bt/3QgOQlw82eDUCpV3uJgiEBSVFJO9kYwsr3ghdDf
	IJGVHvQ4T+v1uk/jzL3JAn8s=
X-Received: by 2002:ac8:6190:0:b0:55e:ada1:bf17 with SMTP id d75a77b69052e-55eada1bfe1mr25958281cf.6.1797129255018;
        Sat, 12 Dec 2026 18:34:15 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:296d:bead:b9ad:301b])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2fd7a40bsm4598211cf.24.2026.12.12.18.34.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 18:34:14 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K . Petersen" <mkp@kernel.org>
Cc: target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 7.5/scsi-staging] scsi: target: core: Fix the MODE SENSE long block descriptor length
Date: Sat, 12 Dec 2026 21:34:13 -0500
Message-ID: <20261213023413.86839-1-bugs@stellman-greene.com>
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

spc_modesense_long_blockdesc() writes a 20-byte header and block
descriptor but returns 17. When LLBAA is set on a LUN with 2^32 or more
blocks, MODE SENSE(10) overwrites the last three bytes of BLOCK LENGTH
with the first mode page and reports a MODE DATA LENGTH that's three
bytes too short. Return 20 instead of 17.

The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: d4b2b867193c ("target: Refactor MODE SENSE emulation")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on 368c8aaaef5e in arm64 QEMU with KASAN: LLBAA=1 on a 2^32+11
block LUN gave length 39 and block size 528900 before, 42 and 512 after.
A reproducer is available on request.

 drivers/target/target_core_spc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/target/target_core_spc.c b/drivers/target/target_core_spc.c
index 904e9a6b0a1e..e56d3b980dc5 100644
--- a/drivers/target/target_core_spc.c
+++ b/drivers/target/target_core_spc.c
@@ -1045,7 +1045,7 @@ static int spc_modesense_long_blockdesc(unsigned char *buf, u64 blocks, u32 bloc
 	buf += 12;
 	put_unaligned_be32(block_size, buf);
 
-	return 17;
+	return 20;
 }
 
 static sense_reason_t spc_emulate_modesense(struct se_cmd *cmd)
-- 
2.53.0

