Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796090035;
	b=XyzEvqjy3VMB/nhsTkf9DrCICMs6sxxfS8wS40Wue+g/IuQBGSvb7npfsMU6VUzbM3cz
	 urXpsazIsGv04swlqPm2rgUtMpe4rRn6Q5rwPWy69OOYewDkpRZUOnfIyBPg1gaLi+nCZ
	 cKjt/V4SeK5hUjHcCye5FTslRVunwcnbjXMEcCkwDeJZfaY13D2dm5bbLsCpZvCJUq6U7
	 P8YANaHVsWs3PmOf8Us8n7PqjYPAiEpTKECc1MW/jUkMMBXt+NePFpPWpP0fIjrKgaga8
	 04whJGsE3ljVNwWmhQYGrjDxKZyLtqdm4dqWEc7UQ7zpIvUX1FUuQJUeyPAwr0CS3LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qHC834fL4PwkvRMmGlM9nuJiFAPatOvqkIRbRD+E5GY=;
	b=EBpFN7sy+rt7ZJgR4frcTT2MMBAAnmh59dVlHWoei6IUCAroVVErboyVhzTydZzy1NPo
	 KImv4LQUJwvaSD1acCEj79ZUqUUY0SH23Xz2sjC78XquH/uD8xf/LRxtMap9RbMzNydFZ
	 o4NFFUch1HeVqnB2E2R3Y3AXYakk+Lp4tN7/usFCJx09+3dQOCABwtYefeWH5B2eNVn/l
	 QZbYFDEhqdnUWp/XJal+qMZdj2o9gUQ0aSVxwBVBdbQdVSTse4+fdHPVtoChodPeKKCL5
	 LZ/MXC+3KFHdJDKuPj+WGYYshb2JDjR7439CZjxtuXbQrrz+kXFgNoZ6/WuDgldfxJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="T/wCtmy7";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BB98606A329
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 01:53:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BB98606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T/wCtmy7
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so115015895e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:53:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090033; x=1796694833; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qHC834fL4PwkvRMmGlM9nuJiFAPatOvqkIRbRD+E5GY=;
        b=T/wCtmy7byzr0keuf6zwx6hpUhOBJ9hqAhM7F+cTp0M5+3fp34pCPNRBe5IFS71fX9
         q5ZQadNy1JYkEXI4YQmPmiTna7xdNFWIjaUSWsybaD4T9BZKTsNuKJOWrKuTw3Co+CHj
         p0pAEaX5oVyXeC33PqAi1XLYnev9chq+hVd5uj1VqJwGv+sN4gtcTW3rDA4Woiyp0lD1
         e4lE9X2QIl31KTXmofGYbcl9+zPtud7qCXPtsElY33WitTReGY8ojxq2BkI4AAD6GO2/
         LZkzL1b4hu3yZajk9cC107UvDMcaNoOkTCb9C11lZm5SJF6BjliK9t5Ey9TY7kbcf5ud
         yRVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090033; x=1796694833;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qHC834fL4PwkvRMmGlM9nuJiFAPatOvqkIRbRD+E5GY=;
        b=gK8cjd4u9Bla1nk+W2lEqhhOZYK5dYcSxVKrYnH1Yk5mz+1m7uXNgauDo+XxsZlMte
         dwOQDsvgWRRcwLIy34M0UXOolFXN8Ii5SIS6AKFZntlHBgTFDsTQL21c4OL9KYUBUb3r
         LLAmeGaJaBQNizhLa//dNcqSNpuabVaqyQZ+pD1WM0Dd/MoqB44n0wdYTDVG3wsBXzKc
         g4LiTZ54RfrlUAJCHsAqaa0FSDQxJvWMPfseQ2tbIxXF8PNpXoty16iM84moB4KJJ49x
         aP5rJ0QmyTZR+faMnCi5RgRB623ZlTizkhPBQMAZ5UkdMKvRkBYIoB+nE/I7ykd3LSM4
         lobQ==
X-Forwarded-Encrypted: i=1; AL+hErHjKdtlujBP7AjlPs/8mS+bMZfewiudPo5h747patJGlAO4IhMr6ByR4em+/s0kt0IR2HJAtfMB/Q17sfk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/BlGj8UZjitrvbxSXl7QKmw9EvqAWAzJRWZSlZjgeyaPRwcne2
	MFCRYcgU+3pd3TmFDv2O7aa092mPBvY5vH1OEjPxeNlepoA+UfIhIngx1IJHiHdbIhYTshC9
X-Gm-Gg: AZFdTZfaFCtxtXZpbt//ApUjOEs3vdZrz7qlkWbLK6BGQLS513Mkg1XP5pozxn/T276
	fz7CfoljEZjCBO1MmUUscLGgcfyDuc+P7J/jsdL0CWwNninCSASGkZkvk++nHUWTVjgEJAVxA9/
	ffkE1Dr5LIrV2w3QKjBgm6UE51xdMvCyJuEpvwDFTzRwqWYQua061rjipZLpcxfAkGd7RaNtN62
	mT2x1ObIDztW7qKb6l5iXTasrOJfnXS7w8AHtFO3odJigmNHOXkoL12vA7zymXwFHsXcKUOm2Df
	Sc5mAsN3EsRAMuK2R5nmuhgPlmNOOtH84/eF2gWcIxLC1aXQgv2X4vmdEVjjuEMqMTcLu5LDhaG
	Edje8hZ8TMEz55oOHQfDS9kiqYbxw8XBIFthNhJZt6o9fUu1jdocDi1RkmvBQsAxNnIQ4SxuVER
	0pXC3OG9dtz6zPKw88FulbkWdcZOpckYKr7zJk6I1AgIH3ARGSZA76l98Dm6oMlcmUCeh3eqviY
	XSoX0jTR1eoMVJgQAw4Zxva//f0UHVcfKIT1z02zgZZ/iJRHAQpMxO6CVNG/Oqg9SLtRm48iS+F
	L/87lLdnNlLWetXVztEI5DVYrJaTQjmXrWWImw==
X-Received: by 2002:a05:600c:5303:b0:4a2:fe11:9a8a with SMTP id 5b1f17b1804b1-4bb88786cfamr688768295e9.0.1796090033560;
        Mon, 30 Nov 2026 17:53:53 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.53.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:53:53 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v2 41/43] exit: Use THREAD_SIZE_MAX for lowest_to_date
Date: Tue,  1 Dec 2026 01:52:13 +0000
Message-ID: <20261201015240.1017259-42-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection THREAD_SIZE may depend on the
page size and is not a compile-time constant, so it cannot initialise
the static lowest_to_date in check_stack_usage().

Use THREAD_SIZE_MAX, which is an upper bound on the stack size and so a
valid initial value for the lowest free stack seen so far.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit e4b475ad2b5c70b4fa666356ca309ed3ec0528ed)
---
 kernel/exit.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/exit.c b/kernel/exit.c
index a8453363d1fd..4a7d792f69ed 100644
--- a/kernel/exit.c
+++ b/kernel/exit.c
@@ -847,7 +847,7 @@ static inline void kstack_histogram(unsigned long used_stack)
 static void check_stack_usage(void)
 {
 	static DEFINE_SPINLOCK(low_water_lock);
-	static int lowest_to_date = THREAD_SIZE;
+	static int lowest_to_date = THREAD_SIZE_MAX;
 	unsigned long free;
 
 	free = stack_not_used(current);
