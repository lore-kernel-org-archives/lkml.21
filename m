Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410116;
	b=f1gCI6OJB6y2IKEshfwao7lY7ArRIgZ95v2xHLwt6l34YJf3lu75LwKGpE69sdL/K4EJ
	 EzoAt5Q9F21UYJJQVgW1MWlc/D54hkUlRb71NHmXMR2DybktzrmnLt93r+g0zQSbbt/0S
	 FRRGgVo9Nmg+Y+RL7iM09uBvVsnmD6E7hARRucfAZSSpPZaL2DMcnr8LiMa67klN3bk8r
	 2h1eruh9jH+mhIM7wNwmkcYWMNg+IFENdYQd62CfgWFiX5/4p1z+er0Xa1DYVCNS1LSrY
	 ALqWKywmF5gpOb5jMmxTZP1g/a/LF6bOg6uHxs7BN4xdHTWngb3n1lK5irQL5mHlBTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+nHUqN1mKsxEjRxg9p0xZBPBEXPTFPoca6qT8Uuh/UY=;
	b=w4tgRQzjBe7P31pEHoOVeZLvt4ZFd0CRUlRltkdre4EiYZDi0CpDZPkvKTU6EzwqTHCU
	 gwwTDnp9bjW3kcM6bxBIM5phCvG2JV4avsDkeMaVXtFNvYwVFfW+QrTD88CZTUBlyr+Vn
	 ZTIrDsQfvbRv7wOZCiyyHkRaqOkS7870fIqHualaee/EqrD68RdNMZ9ObYN/9Vh0IhRby
	 rD/y/w/W59Ln3WOmeVcbeR6QIbH6IlOMcOFbInUsN637wXjwzD5XYgjF+Yo6X+Woa78YC
	 TfOKmlB5q8mN6D4tgf0zGS1te1S5W55bkox9GUuNkfbeH7HEQCAsDam/WWY3Lddplfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J5sKbry8;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30578606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 18:48:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30578606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J5sKbry8
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so2247698c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 10:48:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410115; x=1797014915; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+nHUqN1mKsxEjRxg9p0xZBPBEXPTFPoca6qT8Uuh/UY=;
        b=J5sKbry8CjYTot3xCvSCB2mhJkMAYUrFMuWW4US6ZIhaYDxYhx0R5eIYB7WaebjYvI
         iBH0NgkYJrImbpp/Lx9IO6tWCGAN4bzlwveNoGX+PhrMnrC/D4Q1d61G43ylzf7+t6Hi
         srCjYvHlAtGdcF/PCXuuF7xC4VpzyFQFmneR2Z+BTtMiahlN3FUFFkfTJM8LB+JYE6mM
         MLFFdece/kpNrbwRZzb50a/NaAtEJJlNvOcE6lf43nw8Co2jn0TjMs+lNzFZvRaHV/my
         kH250rng5oby66g2gEysgNQueftkveqrlRvOVhUXRG2q8N2E/ibiH+o5VfhpO4gFfbdB
         F2TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410115; x=1797014915;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+nHUqN1mKsxEjRxg9p0xZBPBEXPTFPoca6qT8Uuh/UY=;
        b=svP4hztWJlYolVf+kwTQSBh0mj5LUk+pnQDCq2GDfvh1fCogiQkXVcZMwCRGR2Wrp5
         eRS9ySPhNdYPyznkQGZ/FoOwr7p6g/ZeaAGUlV2HHUyKNfvrj4AmLspLMeAseteEF6e5
         zXvKXq7oG/lDahuG0UFgpszQPzLn2iIqC8KLZMuIGilpkhwOIDkT8O89UV3OsAbYWg7V
         ukKr+JFnl0x8gVCIKypYW/RNo1xe3IAF6ov8j35m3ki+bbdpH12M2+obiJidhsl2kS7m
         yRMx7tfKBBkNtgoJVokNLCczB9nzbqSmZTx5H3ZamiWE3Be09omD1OvWoSmWqAVQdYzK
         cwTA==
X-Forwarded-Encrypted: i=1; AL+hErFcU4d6VYH4gdc4FNmJK/2yeMVimdRVD7Xp9TETQ482uMveT0WNvj0kDqCQtCU5gmElqHeVXIqYyv8rImI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/absHkR/kTWTpesq1DXxeNEagxTBQs2oCnEKu0dbahjpFkpDpj
	SGCNfH7UZD+394RnuC4N4vH8Dx9IdpQvBgUZrohMGwLXLIxzeyNiO7zVYX7zmRIN
X-Gm-Gg: AZFdTZd9hs7GC4UsBDN2Ygi6IdzDhAIpyWegV7DbQvEqX+mdaGHose39fvlsszYPIYw
	zo5MFnFAknsXPQKMsYHXNvYg7jw9k/Ie0pyNUZ7C9Qp2PvKT6vxC8irnjUdkYXHp4HljXP+zxld
	jrOi6l0OTw/MjIpST44rLgA5s2kgv/kGzNEvPqkdGMlk7PULSt5+/njEB7n7hBdqpEsZJzdJgWG
	9gNr1USlgp8zCYBL9Zb2RCWkSy1WjKcBOgEJEO0SS9MxEakBoYun9jwR7x6ssbQnKfAG1N4CCSY
	tPGH1gEZlgXDAKw8WgCxAtWnTnF1Hu0chx/+hj5ANMtrrLgvcTiKsZ2cn+CTQTWDkXv1beEZ7jQ
	BWDd4jOujkd4BvBqi/y67uI+ZDZlOMzkqpUFXYzXYyPxxS/QWwwLQDb6KlZb5xYKqRfAS3BEWBc
	hYDGcfoTiHZkEv+IfXZnjK0752VVPKMX2rtprHgipRGS9957D0eEqMSSD4TsbJvu1IkwcinVJv6
	Vmvrc2IqyOzdLgGmee3ui4BDKIdlaG2SLkE7OEgVFp9/wItHjHuToTRwimnqvpmMu8ZJ48lTSpp
	I9rj9o3LFGlkBC26yRqoLdmf3vja95gbM1xQdKb5Pdv1BDD5f8z+uXB5TVUg6MiFc5M=
X-Received: by 2002:a05:7022:b191:10b0:19a:20d3:a3d6 with SMTP id a92af1059eb24-1b5d70640fbmr2321429c88.1.1796410115117;
        Fri, 04 Dec 2026 10:48:35 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d04e7sm9090811c88.1.2026.12.04.10.48.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:48:34 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Frank Seidel <frank@f-seidel.de>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Praneeth Balasubramanian <praneethb2002@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] platform/x86: hdaps: Hold hdaps_mtx when changing the axis inversion
Date: Fri,  4 Dec 2026 10:48:25 -0800
Message-Id: <20261204184825.1686301-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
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

hdaps_invert_store() sets hdaps_invert and calls hdaps_calibrate()
without hdaps_mtx. The comment above hdaps_calibrate() says that callers
must hold the mutex, and hdaps_calibrate_store() and
hdaps_mousedev_poll() do. hdaps_calibrate() reads the axes with
__hdaps_read_pair(), which runs a refresh/read/complete sequence on the
embedded controller's I/O ports and then applies hdaps_invert.

A write to the invert attribute can therefore interleave its port
accesses with those of the input poller. The poller can also use
rest_x/rest_y while they are being recalibrated, or together with an
hdaps_invert value they were not measured with. Both lead to wrong
position reports.

Take hdaps_mtx around the update, as hdaps_calibrate_store() does.

The missing lock was found by a static check that turns the locking rule
in a function's comment into a Clang context-analysis requirement on its
callers.

Fixes: 860e1d6b46bd ("[PATCH] updated hdaps driver.")
Cc: stable@vger.kernel.org
Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
---

Notes:
    This was found by a compiler-based check, part of research at UCSB SecLab.
    The locking rule stated in the kernel-doc comment of the called function
    was turned into a Clang context-analysis requirement (__must_hold) on that
    function, and Clang 23 with CONFIG_WARN_CONTEXT_ANALYSIS then checked every
    caller. An LLM was used only to turn the comment into a machine-readable
    rule; the report itself comes from the compiler. The patch and changelog
    were drafted with Claude Opus 5.5. I reviewed the patch and take
    responsibility for it.
    
    Testing: builds without new warnings with W=1 (x86_64, clang 23,
    allmodconfig). Not runtime-tested; I do not have this hardware, and I
    have not observed the race myself.

 drivers/platform/x86/hdaps.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/platform/x86/hdaps.c b/drivers/platform/x86/hdaps.c
index f11f726d2062..993d9889fbf9 100644
--- a/drivers/platform/x86/hdaps.c
+++ b/drivers/platform/x86/hdaps.c
@@ -435,8 +435,10 @@ static ssize_t hdaps_invert_store(struct device *dev,
 	    invert < 0 || invert > HDAPS_BOTH_AXES)
 		return -EINVAL;
 
+	mutex_lock(&hdaps_mtx);
 	hdaps_invert = invert;
 	hdaps_calibrate();
+	mutex_unlock(&hdaps_mtx);
 
 	return count;
 }
-- 
2.25.1

