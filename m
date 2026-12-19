Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797668389;
	b=vLsoxXMmrVoiDPhXFi3iY0WINn0fhI0WEvQg4ww3U/sGMQ5h+lGaIAVEpLP9PG+V14is
	 Rg0LVATnCx2s2rw2BY7aK0qQU7yRKzc7xFPXD1I1ZAtVVFBTVbxTKkoCZMS/Kb6N4Nfw6
	 V7VCkxxV1mDhcGC5jwDg1rzYlYFQwVulKZ8M8f2vsQsHtxETDvC3eTsBONQoBi4zleioX
	 nVgRyB7nIrUdmJBuAHnpjPMQWrXLH+6nHIUZxD3vYOVSGZAT7FVKl7Qw8dQNnjJLAlh1W
	 zHBoDPRLBbgLTrJgfOfOOh/nNbyvLi7oLPlpnYdQ31j5TmqO0aLyHnaGLsA19GC3IGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797668389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bachpKpsTlZRp71G3xudYlZ6CQqTCvd9+08XqA89bFM=;
	b=s/lb6PeRdfV/Kyh9LUH8aZ2U9aUDDGwcpq6k6u1LEnqdDhkLY98qMwnnBC5mGODpssI0
	 nHU++c/GkuC7yGjcIMYLF2rJ1fSNMrFNVG0mj7HyJRbViv74yog7JVvMR6thGHIAiIzeY
	 xSZZisaaVbkKYWoz5ebV/1pw9Pqhn2oFxSFYKWqpA3vFir3vOT8knR57+fEHfPEAngv10
	 TtC7F1xOqE9VFt6mCYZdLH9H/JKeEP/htCJIllRlnO0ZUfriq/j8/FEozQaa9L5GGkLJP
	 dlt89N9GpBnFOgletcNmiNmUFkiHcG+vG+Np1rOIz94YsG24WnfUHBNhPVtS6cji/Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=laIVeQ14;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9AA2606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 08:19:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9AA2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=laIVeQ14
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f59daa6f98so311755ad.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 00:19:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797668388; x=1798273188; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bachpKpsTlZRp71G3xudYlZ6CQqTCvd9+08XqA89bFM=;
        b=laIVeQ14xCU7l0jsdgI9WwS6/QiYVVQtFQeg53GrqZdTFXpY+NaQhCb8Pa8WNBiAZ6
         1mDVCeMj62e93Qplu1bdRDd2HfxOOwk1WTWTLF28PnrWLADmD3t5WHy6Ee4AwO0mVAJw
         ShQs2dZA71oU56pbx9aSXGeseTk56HvxTblRHOvQZ/DghicW+2lyaOHrs4OPLFkl07li
         S58hKC+5GJUyww7unwg9MuFcJCN7cUe9AiBcJ8xstL2zba49Bzm7+MAJiBDCoUUtin7R
         3pu8E9euL/WCFF8RD4LkGM4hcmnKKYRPXZKdEzfLcretpCkfAW2D1f2H/wQXY1sPIr3g
         i0jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797668388; x=1798273188;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bachpKpsTlZRp71G3xudYlZ6CQqTCvd9+08XqA89bFM=;
        b=iDeov1eo8G6iI8RHPIT2coJONEqKpJx8WCxud/EktxP7AymJfbNK6s16qlGRsQ1o2t
         aYGCS9ieHNBDUbGryqGTUzEAIEg3TQCT7KwQOLDve7znROB7lp45i+WPi+TZrWc/57Jm
         deinOeLNgS044SRCsR3eVubzVfy3tf93Hll0xUxtYVSOSGLVblnTMsdfPF8jNs8N6ZLA
         755RqqgHKkceTOfdzDlRdwIPXeVbwfq5J8YYvu7ZKT4lqPKH8KL4h7CW4WXz7UmnOkvn
         c6XIBWDkhcq3+O3TXQ1BV0swTBSXIyLXxzb5htFmSjfl1Ab5YSjHloOG9f0G+bcODeak
         SZuA==
X-Forwarded-Encrypted: i=1; AL+hErHqmJwLypzcgLh0hGyw5pfOYeub5qPnKsVq+ley/ZqWPZDPff/RUoNOCu7D+VW8oGvFbgcNn3TqCD8by0g=@vger.kernel.org
X-Gm-Message-State: AB4q+uEW9nd+2pVEnhyYj2EWWVDYqSEd363oFRZjRpM5guMuMrncQwjc
	ClmBSY82A6F6P1FQ1mOTKvjNwMGlcL2ykLn65x9j0yZQ1dvt0QBfTJYy
X-Gm-Gg: AZFdTZfe6YLEnjl1leoNvH8kmUiHStUnCC1CZEMGwCyl0JyYpcWJYyPxsdKNWbkhuxG
	edFCGi+hAtxo9F/0/KHvAKcBjjURfIQ6NbweMajYEiSlh/rmapbEb39H+umfqfhKgTFdAVG5Fu3
	XWOkaqMjULAR/J9LabFUbcHcZEs2zm3OQFy3kDLAei075FHBYOZIu3XZGfig8603yUt4/NAZmC/
	qxOAC0IjyOfaGCWq47zaR67D52piIrE2v7lujj2hbfYqw8AoquGdkgr8Q782LfrRXZdjpKqNtph
	Kbl3wKb4SEeWLL1x5BoZfJGyFCql1I1HrL1bJK78FoOws3wO3UsUd46p/0TNdfPQmOtBeZTuH3K
	lTFYKtihNF060aEKubOh/5ke5O3jmf+72ybgAIDCcrQjlWYn52vdFJYC2pvKYFgTw6tVjEm+SfF
	DdhsXgIKH5kxrJFJNGV1mOmJLalBWGioILxSkSVf7XbVNYwTfn7fhLo1e6pjYUpnNvWVsvnmlXf
	VOYoQ7iFI4t7fLrudPIAdQLHAferKLJeE7jLQoIpD+W0qv7jXrm+rkItp0v2h4BFmCYO3/qjTed
	q5NEgAmKaaZhy3fH00gyYwTkRrlc/Pmy6f+hDRheMhw2AMMzVYRwDSuHVlM=
X-Received: by 2002:a17:903:3d05:b0:2ed:352d:c619 with SMTP id d9443c01a7336-2f590dc57a1mr8162255ad.46.1797668388221;
        Sat, 19 Dec 2026 00:19:48 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212a6dsm6934095ad.16.2026.12.19.00.19.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 00:19:47 -0800 (PST)
From: l1za0.sec@gmail.com
To: peterhuewe@gmx.de,
	jarkko@kernel.org
Cc: jgg@ziepe.ca,
	ae878000@gmail.com,
	mhun512@gmail.com,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] tpm: nuvoton: balance IRQ disable after a raced interrupt
Date: Sat, 19 Dec 2026 16:19:37 +0800
Message-Id: <20261219081937.720847-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

An interrupt can arrive after the wait expires but before disable_irq().
The handler also disables the IRQ, leaving its disable depth at two.
After synchronizing with the handler, detect this race and balance the
extra disable so future commands can enable interrupts.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: 705c4ed06433 ("tpm: tpm_i2c_nuvoton: disable IRQ on wait timeout")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
diff --git a/drivers/char/tpm/tpm_i2c_nuvoton.c b/drivers/char/tpm/tpm_i2c_nuvoton.c
--- a/drivers/char/tpm/tpm_i2c_nuvoton.c
+++ b/drivers/char/tpm/tpm_i2c_nuvoton.c
@@ -184,6 +184,10 @@
 			return 0;
 
 		disable_irq(priv->irq);
+		if (priv->intrs != cur_intrs) {
+			enable_irq(priv->irq);
+			return 0;
+		}
 		if (rc < 0)
 			return rc;
 	} else {

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
