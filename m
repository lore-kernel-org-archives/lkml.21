Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614012;
	b=WODI3VYxvEn0iRq1cMXOQf0sg5ow9ME035Q85LINY1AmmtqY5MAqGWqJrFNJ+/AaYdPc
	 q2NJVEUeXfUHQROrUUYWCyqOum+w5os4foz1bHh/B7cnfHACCWJBo7u8mMJMNZXXyhiwC
	 9vjgev7hu8jd9y6tYWiyJ5ozqkAcirAvE1LJdtCYURCVWfjy8+v45iReVsoEXgTzSUtne
	 miIQJYNWL9pOXgZr8CWF3LT/gnbgOfB9QUf19ODms9CuB+ONAROBlhiY1Cxcyu2o9SUM/
	 30PsOQypMsEmhsswUC1T0p388dozSUjrah9tADhvQzd8+SpD9hyCMsEib02F3Pc+FDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MqL6yoJgdaT1b9vJ6TN2eo19tLbpXZRM46e5g1M2gUI=;
	b=dBBJEmH11oCal4NqB/oUkH1oBw80qrRlKh6bNlSo6za5nfaBBuD0BiWpo3iIu6Te3wqz
	 snx9hSxDHRgNSySvPZmDWtKPKFxtejxg8TTIB2zbF4cZvW0hxjOs0iHCo1TZHSC37ZM4J
	 +VSPWGGVe8jAowIjrrciZx3B8VYObrKUM1BWJMoFKwpMkYjjs9ZE9hZ7JIprLROXKpf59
	 IdlusBt904maU28Ln1kjsCVS42vVvlz4oQesYt1hwW0POUHV0ZZtYHyuZ1gcTXj9asHT3
	 WLrk7yLGqN/MKb7sVjCGENdzEdpE3hMlIbys+fNP9fo4HXtTuTXub5hFZ/zYKf6Ed6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudlinux.com;
	spf=pass smtp.mailfrom=cloudlinux.com;
	dkim=pass header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=X0zzGDpd;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 792EA606A324
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 03:26:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 792EA606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=X0zzGDpd
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso1821639f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 19:26:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudlinux.com; s=google; t=1796614011; x=1797218811; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MqL6yoJgdaT1b9vJ6TN2eo19tLbpXZRM46e5g1M2gUI=;
        b=X0zzGDpd459zwHNsQwhponKvFOs7Puhm79gyLxnNO3IOeXAol0iv4WD2ycxJvNQ6jJ
         VCF0uBiw94UK5nC0McGvg5ZDL1EyvrB4+g67PtlDwdc4Au+Qe0qGYF5v5t3P12uNLNfi
         R/QB+GwCdH+z2lyVbnDJ+c6gLbfYWIvIDcJYsC87zpwI51RHRwESknOwIFoTCPXIfWHp
         fJbbO9SN6wAnEK0uFEW8SXRmorwb9iGZgl6YIZVAsVqhk8Tm5ADy1LZMEV/mIxbbfJRO
         YUrbRkFNiaUsX5hfnRYasCz/bTzKp3WLdR+mc7aMRsu6i54+uNSci2Fto/Cr49xc4EiK
         T4NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796614011; x=1797218811;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MqL6yoJgdaT1b9vJ6TN2eo19tLbpXZRM46e5g1M2gUI=;
        b=yoTjKcYlIt10b4ZkqbRHkcrF0MhWR76A2JXjr09rRARosr3LMY166JLap2g5/igdzW
         U3LA+YU4CY96OKjGKeSFAo5tQ45uGn7C3A/2ck7ijk5zB52xmAfn4nDsx3etmAoQGMTR
         jUCQdD50YwU2KzLpxS1mWJKm7e6/cJWDK7gaP5DxJGDJVgTw6LWWpKWPZfsl3bFzQUt9
         MyP5msiBbn6b9J7IL3fJ/ehWSXWLaoulQO2ATVf9SKPXybdw0Oq2JxMJIHW2LwQUV5Mh
         xmVOQkxtG5AxR5MgFrqKWgZN8wP9wIkM4A+zMq4eOMr4gB+vMwkxVMh9zdjL0WPHn2XB
         FTiw==
X-Forwarded-Encrypted: i=1; AL+hErFLOvbtwa3RUVwQjs47RFtyioUcAEQGl6SFWw/qfvyxMFOfqHNIqDxFRfKaThrVgFwhILRq6tfB/HbGCeU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGl4EyKsfiSqtWtZQr9yxStXTQcnmCQR31y41EcpPoNMv5YoAnH
	xTg7VUdcmoav6ZiNEWrxTU32WnZPpLSRzKCJ7GcwqdhdXNtqfKyDe/mXyvKo3xXYfdg=
X-Gm-Gg: AZFdTZdbBefQFMOJxGRm6RS4R9xOrkUJgSJEUwoe9szl7fNsflg6uW7CHZxhiDzhupS
	0qVqVGc8TPTyMYLG5Q8+A+maYVcEQYtiCi6jBs5IX2MBpzNjkMobiFy4IOYPes6sjIfMyCIBb5I
	Uxm56VT1wBZSlSIUQpuTVmHIHWHrhTWrW4YUls9WJrXZqnOkpi/dpidX9LsYf9WiA/DnfZbawVG
	vIC2AfpBXAIy+7lkTumiy5wy7ZwwA1NxnStj2k/2nLvkiKUii4+9iN4NjH0ovB4ZWGfQJqgy33s
	D6qjhCweZKCOjtQbKgSX6QGSqocyDtt8F+W2zfZVuJFDSKzKpqKkt12lPMiImZY6mfoXNSdY45y
	3HfagCcCMWEBfjXVUgps+CJGzV22X1V34Iotm+eWViuoh33/KVmxX2YE5Y8k0YvrMnUZ9+GYPJp
	xZUPPNzNbiCSNYPer2n7wNX8dWu7rJacq75qt/+s6J8YNg7UnW8Ny4S02ayZMl4jMQJDQdfq+G8
	tRTYhgRNYgJ/aa0qHHzoLOTuR9lp1JdvfZuqZIyzNxYFg8RJkw2RUhrkQHoK7iZz/QDM+SBWD+C
	LL9kCUOMRB7j5RAFlxxhmiFn
X-Received: by 2002:a05:6000:184f:b0:48d:f470:6b3e with SMTP id ffacd0b85a97d-4d1e8dbd2efmr17399708f8f.13.1796614011117;
        Sun, 06 Dec 2026 19:26:51 -0800 (PST)
Received: from dev1.kernelcare.com ([2a01:4f8:172:1c85::2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8b6fsm22184819f8f.10.2026.12.06.19.26.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:26:50 -0800 (PST)
From: Andrey Misiurov <amisiurov@cloudlinux.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
	ZhengYuan Huang <gality369@gmail.com>,
	linux-kernel@vger.kernel.org,
	Andrey Misiurov <amisiurov@cloudlinux.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] fs/ntfs3: check the next index entry header in check_index_header()
Date: Mon,  7 Dec 2026 04:26:24 +0100
Message-ID: <20261207032624.2697939-3-amisiurov@cloudlinux.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261207032624.2697939-1-amisiurov@cloudlinux.com>
References: <20261207032624.2697939-1-amisiurov@cloudlinux.com>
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

check_index_header() walks the index entries and checks that the
current entry ends inside hdr->used. After moving to the next entry it
reads that header without checking that it fits. If a non-last entry
ends exactly at hdr->used and hdr->used equals bytes, the next
iteration reads past the end of the buffer.

Check that the next entry header fits inside hdr->used before reading
it.

Fixes: b46acd6a6a62 ("fs/ntfs3: Add NTFS journal")
Cc: stable@vger.kernel.org
Signed-off-by: Andrey Misiurov <amisiurov@cloudlinux.com>
---
Found by code inspection next to patch 1. Not reproduced: this path
runs only during journal replay. Build-tested only.

 fs/ntfs3/fslog.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/ntfs3/fslog.c b/fs/ntfs3/fslog.c
index bb8d40b..80af6e3 100644
--- a/fs/ntfs3/fslog.c
+++ b/fs/ntfs3/fslog.c
@@ -2692,6 +2692,8 @@ bool check_index_header(const struct INDEX_HDR *hdr, size_t bytes)
 			return false;
 
 		de_off += esize;
+		if (size_add(de_off, min_de) > used)
+			return false;
 	}
 
 	return true;
-- 
2.43.7

