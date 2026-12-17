Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527519;
	b=0v3akglJtB32ef4Imt0VbBM5RQ9l/8BcSXu2p0GpheyjqC63m6G+XhisrYWIg+mzSnFD
	 QBcF3ID5C99rnjBtQfqhioQHuz+IfO6Kt/jUh7BI9xxfMA/XyCgJkBIEzt9bcGIbm47c9
	 Q9yxcaw4jm/ISPEQx+6hTX+38YfQIXAEOJlowLsrQk8qM4jVcWxiLXOOfG3kpuOiUT/6X
	 AUIFGQzYRwQ/rE+X6yzzPuI2l8QPEkRUAgz1WevKHVZOQj8EqdFIVYsYhaq9fK5+3WNAz
	 9rdhfBlPZDSCd9LrbVdaceIvi8mbVpAVDk8lcMcxgl67vpZTx+3T1acz6fWsSVnI4hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Wx7i9kAEZRNEobUwLz/Q+1CO7FYIhUHCnlHV5k5oT3I=;
	b=QyiCHBRWGT52OymNlDziiEFol2TvAhUw6QMLlGANmDqNwizijq/MzSyUglzmCFlp1VF9
	 x/WwELP9vjoY1KJ1VlHPT/6/VIoNd++Afx5y8U0DHQQcuJ4Q0ALK/yiHr8JzMtJyTe+4T
	 UgYLC04tZia3XHtT96yAD4FjaDY3TMpl8R7aVgGd6hzj6WwASrmvhwishZ56sk6IeZxyO
	 rOnNmf2nREmHBf8S19Ta4YdlpWOdciP/MPP1fi3GJIEjXuNDQVlPxivH/PNcyLInHfb5t
	 wOfTvw5hjNV8a8BOvDfl2VSn8uqpEKfCx2b5ODiIJX5zecull+URi9iX9CafQMZUfsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="FK/h/k3g";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7626606B4DC
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:11:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7626606B4DC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FK/h/k3g
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso923815f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:11:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527517; x=1798132317; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wx7i9kAEZRNEobUwLz/Q+1CO7FYIhUHCnlHV5k5oT3I=;
        b=FK/h/k3g14D7Q1o1JnYNhKH8ZT42pYWvhwsVLcPNlmeKheROo1FIqRz9QXvdzvlNwL
         23ucLbPKz6P/iM8evb4QVG0usNLeJU2pAvWLlv9uAAfeDaM+PTdDGGoGP3zNrsJOj8/q
         we3vl2x2HndEzxSS4EYtyPQ9EplpKRF0J4zHkB8ve247CK23HXioBsdYOiNcfyPkACqV
         zZXiPx68ECvgFlftUF2ZaTBfYk+GrdrjobDiJlSjeFZWC9tY2pBgV23BtW3P0GyknxmE
         ratmr7XpH2YYDR/G8S0tzcTWal3zVV1vWFXNwC2S4EtpbisF1J6iODIEYVG1i4e3mh2q
         /auA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527517; x=1798132317;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wx7i9kAEZRNEobUwLz/Q+1CO7FYIhUHCnlHV5k5oT3I=;
        b=FONuLZVdwpoj3OLiDU2wPlbwMFmu1P3jMROPW+FlpNSaDj5lvfgvMl7x7C6FsFoHLD
         xp6Od+Jz/+Gua52ORVc0xfn3BvShB+oOMCTsBXI5Xco8fk0FyCGYA61QQz+kXKuVmfzI
         1RBghR5t74NVg3GW0PxXvPHWIhYaB0JZN0cYKKcysg4eXo4LzOwHIQLJwmmA3VRK/MLL
         JY48iKqFrveOsXPsvr7RRIv024AKKnBx2qVBE0O2Ual7tQtOWhdVX1n6sDePP6ctCjvS
         JbK/UghXlwHCjiN30kHy4zZvB4/AHFixmWRqwwB7e2V6MwYe2ByQ5QCTugP+qvu3dEGI
         suIA==
X-Forwarded-Encrypted: i=1; AL+hErGX7FTUKbtCymF16Gwy0LmIauEQJsEULRacS7hhaHBJXH2GWtBm+p//CveUh8Ycny+JHnSixx0TJsOf2lA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrqp8k1K33aL4UDE8ewMRn6Js2Kt0cImIG5AlPs3reFL3Zx8JU
	XnAjL2U2BVRzYC11bUY0NR+0pYCnLrKiIOsaO8x9zI6PutbjH2SFq47P
X-Gm-Gg: AZFdTZfq18dias77GmjqLwgYFJepVmPbzLFdrvQZJf7uKJWS7OBA2jYfTMrEXhNM4II
	IX5PzIDaVLNV27Kfh82FTm+HRkgsVR/p0IbeYGO01YKFi5uNEHwQdFjgA9qjbRGAk4DzT98msaA
	ayhR+V3ZG0FAGX3cJsoqltOHDGwjNi1NpSYH2TtCGJDPIzGZ7WyS5qmu7Rj9oG1qeCJ4vZR7N1O
	tqDKBkX4BRM4H6VwUlcOb6qYEepyY1qWVHCP9J+g6SvMsnCoKBLFA17j4vHLP+Vx9H4WXifQrCH
	NyFN21IBHUPgvEQv0y8jx3mk566xWABEAUvODB/bVscMjEwBhiHIjXJTACAqtHm/LRb/Uwk0htL
	6iGXSSTNey3oFvhWkam20x/CQF1GI5iLrnr+4gntBrHPavnQB/QKEMejaTN3dJ0VHPop7v+0xXc
	+/JEdWmuHUvC7ms1GHKd6qJhhKkylnzF3Nb+9Ku6vvOEwLmWRrFyb+0UiBjpbWgAA9ojk76lmbn
	69Z3BngDJKaKi/1QibpX0zgPakF8TA7GaQavTvj/U9teZxJZTYjMSGjzDgX0m1wl8AiLRLJk7bX
	7q40pcHDqXW0mVfg/zMg5TORubIZC1L8Ov1uGBn5jrITNRXsL/k/c8d3ayH+egldeKNZK1qS3Q4
	=
X-Received: by 2002:a05:6000:260f:b0:4eb:76c1:6857 with SMTP id ffacd0b85a97d-4eb852d63b4mr8379909f8f.23.1797527516992;
        Thu, 17 Dec 2026 09:11:56 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm15469485f8f.4.2026.12.17.09.11.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:56 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:11:09 +0100
Subject: [PATCH v3 19/27] selftests/landlock: Fix off-by-one in
 regex_escape()
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-selftests-refactor-v3-19-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

The final check in regex_escape() was off by one byte
and should require one byte less to put the NUL byte.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/common.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/landlock/common.h b/tools/testing/selftests/landlock/common.h
index d96c1e2604df..c52bce357afb 100644
--- a/tools/testing/selftests/landlock/common.h
+++ b/tools/testing/selftests/landlock/common.h
@@ -309,7 +309,7 @@ static __maybe_unused ssize_t regex_escape(const char *const src, char *dst,
 			*d++ = *s;
 		}
 	}
-	if (d >= dst + dst_size - 1)
+	if (d >= dst + dst_size)
 		goto err_nomem;
 
 	*d = '\0';

-- 
2.56.1

