Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882770;
	b=qeLidWqYu2SfXZ87KOg14KRc6PLEyDTQCamTwW8ncGmTDhNu2LKvUVzqWAG/W5iCft2d
	 S3DDSUOAV0beWRWmKX8Ekav2j00p5QfGggQQNxJ+CUjtYHbU9ttfAweucXPMEbEo3JJDF
	 DNhFVhQ067JWb6C7EDv6bEdCKUmkxiIqRM+kXEzYsaRkWwHp/CZ3xr3H1AyvLOoQFZsI+
	 3kvuzZWSLKQJY4qQfSjjfFXJonq978TO+ADTX/GBgDwc24SQK6bTTqvSdR1mj3totCM5N
	 8uTYOWsm27vjWIdxDpC2As+/2xuvi2FWShGZUyWuX7IfugctvYOCe9RqQqkGCcI5mWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zCuDXdfHR8mls3FLGsSQ9SgDdEWE40Lk8EXSdGfrSiU=;
	b=eVLNdVe9GYfpVMyjUGhS1WNrq+vaewkCxIwCpOAJWlhu2IdS6FwDyo84CHAQ1fymvkjk
	 Stph5V5zURWahYcTUbfv/FQIzcdTVm8S/BTOlsPCOCVgtmFVrJr/ZSbtueg9fjlVROphX
	 +UADzVGWNZV+yjMZbR/p1fJzJ0CeoZ6thEsatGcq48FeWifqM3C6L9OmC0gI8k5ZAu3S7
	 AgrZhiPerGLab8edVKuSj2exzXN6d2TQj5Me8hOFYdpsa1n8BoYMVBfJgLLYEj1tQWuJ9
	 0YryHy3pZw4lmBRGmiHRJiT6gntYHtlgk+Y7pTIpYvTw9fKuBDueMo0tGHDqvHe1EKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zn38RcNr;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71944606A330
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 19:52:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71944606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zn38RcNr
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3bb812cb6deso6201a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:52:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797882770; x=1798487570; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zCuDXdfHR8mls3FLGsSQ9SgDdEWE40Lk8EXSdGfrSiU=;
        b=zn38RcNraMxKcrKe4AxjAwEDzJfWNFge9axkt/BNc6OIo4QvDRmJaDVbQ+zOkZRyZ9
         WY7zwxfbDIrWxB990UfLuwYN85UXR6moBYKE+H39ZGL3GKL54xYtPDiixrASD1NmAlNl
         RCsVECwImWNQyV4sS6wNxeTXX3Fr7Q7LEMG3oIMcCu9R7p9BdhXPN6ThVJH8kuR/tJv0
         RjhFLq6LnmqNUEDzC3cXlLgIlmLjmANH3Hgq6iTp0/Bvslm1Bmm4faZssLtbMoipwsFN
         ocVyuCJQPVD3xDMu/JLHNrP+vzCXR0XPGxKFFJMYf4pPhM3mkuIt0o50B9HkP8HBP/AB
         vqOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882770; x=1798487570;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zCuDXdfHR8mls3FLGsSQ9SgDdEWE40Lk8EXSdGfrSiU=;
        b=dX0D+8+1uUIubBrGioyeHlaEhloFktXAOhj75bI3x0KV7rxYQQpuJ3E84fCeFTkAsU
         V+W3qMzJOaORNMZd1yX5vr5MiK6Ktkl0iCgiuJ5u1mxyD4gUxCdo10vxL6LNhWC3K/Hl
         5z7sW0se/pHAgoB0PY0h62vAnZFhRCmkRV1fgT3sjg2RAKn4DM7C6v7STpphOkN7tlgk
         KXtaiZ30BcB3PCifxlRpYTD5/T5nOIhP4WYvQFe0OKOFRs/E/RnP7pRbyaF6lTbT5ZXc
         hfF583Sr7abi+E4oODI4yZ6OH3fRVG44S7CvUp/dkO+hWn+N1HX/n1AxSEFAARVsGe+n
         OK9A==
X-Forwarded-Encrypted: i=1; AL+hErHXfzAjFeltBD2nXpBU4csvP48eekz6RxvnVkSgTgxAkU0Zj+zaoh021lNXYfny+bMl34FgCI+JcmjTIPw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4kVwdlvH+SYVzb7k9ttTn9+G8/G7JRaizrhMLRWW74m4L18Ks
	0/jkoIwdZZjbMTaXspMpDobo+GYWOGWFQh02tTKci9Ff7xUn6JwICihA
X-Gm-Gg: AZFdTZc8RK5l1iW2saK+PuNRHFahYyIx6CJxq8UojZ4NUcgcF8EtZqLyRlvQ5z2ffjY
	CPUFn/eUGzdeIOuHXD0ERctnhye/bej2p/zsflOQmcjwoICTcvFvTxG8OGUlHtT4Qdk1ClqZymy
	GZipn6hjQc8GCs6o+63uxvppcMPqeEZzycD+amE0PaTLTSmZ0CkIhgkkaXVXZc59u17fro0UA6+
	3hxGP4/9EyddzM94XsaTRtqOh5ljcV502onyfzi1+QoetlBTHk1OWvbOjylTupZJulT7RnI3iLm
	CCz4ic6fpIuppI4fVuqiwdeW7HvUVfCEv4HFsTTUOK/jD3wVpQz0rFh+nj8qzCcLfcc0Va+DX/0
	zUzKC5TP3XPhXSnNFHOp4pn1vyvRKmTAWmyo1p2e/tqcQkqat7HKfY+vlccVTtZjIlRBAQWJsvR
	Z3kmxKI7AK4I/AF4MIbpDz+DrfIWYskqd1o5KLy7tZmHdfEkQ3mQXOp2heuCYzPc2t0puLW+GBf
	cnHqr0QgoEz5CLKkf5rsdD1rpnWc9q+9GJWzaaavqLod/52j8emYa0YkrtTD+ku3QEjeg+XTN+U
	O6T5P6dhGFGnR9kVlR9oSD2V+t14FfaDEDhdLfLYT11XCfG/+uGU/s0=
X-Received: by 2002:a17:90b:17c3:b0:3b9:b547:abc6 with SMTP id 98e67ed59e1d1-3b9b547b29amr6119592a91.13.1797882769726;
        Mon, 21 Dec 2026 11:52:49 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm5318741a91.4.2026.12.21.11.52.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:52:49 -0800 (PST)
From: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
To: linuxppc-dev@lists.ozlabs.org
Cc: Marco Elver <elver@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Christophe Leroy <chleroy@kernel.org>,
	Venkat Rao Bagalkote <venkat88@linux.ibm.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linux-kernel@vger.kernel.org,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: [RFC 08/10] pseries/papr-hvpipe: Hold the RTAS lock for ibm,receive-hvpipe-msg
Date: Tue, 22 Dec 2026 01:21:18 +0530
Message-Id: <88d36b6933e3439a73421c1c65a4fc3f59c38b89.1797881986.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1797881986.git.ritesh.list@gmail.com>
References: <cover.1797881986.git.ritesh.list@gmail.com>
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

ibm,receive-hvpipe-msg has a lock in the RTAS function table and
rtas.c expects the caller to hold it:

	/*
	 * If there is a per-function lock, it must be held by the
	 * caller.
	 */
	if (func->lock)
		lockdep_assert_held(func->lock);

The driver takes the lock for the send call but not for the receive
call, so every rtas_ibm_receive_hvpipe_msg() can trip this lockdep
assertion.

Fix it by holding rtas_ibm_receive_hvpipe_msg_lock for the receive
call.

Fixes: cebdb522fd3e ("powerpc/pseries: Receive payload with ibm,receive-hvpipe-msg RTAS")
Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 arch/powerpc/include/asm/rtas.h              | 1 +
 arch/powerpc/platforms/pseries/papr-hvpipe.c | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/arch/powerpc/include/asm/rtas.h b/arch/powerpc/include/asm/rtas.h
index d046bbd5017d..3883fcfec2fe 100644
--- a/arch/powerpc/include/asm/rtas.h
+++ b/arch/powerpc/include/asm/rtas.h
@@ -527,6 +527,7 @@ extern struct mutex rtas_ibm_get_indices_lock;
 extern struct mutex rtas_ibm_set_dynamic_indicator_lock;
 extern struct mutex rtas_ibm_get_dynamic_sensor_state_lock;
 extern struct mutex rtas_ibm_physical_attestation_lock;
+extern struct mutex rtas_ibm_receive_hvpipe_msg_lock;
 extern struct mutex rtas_ibm_send_hvpipe_msg_lock;
 
 #define GLOBAL_INTERRUPT_QUEUE 9005
diff --git a/arch/powerpc/platforms/pseries/papr-hvpipe.c b/arch/powerpc/platforms/pseries/papr-hvpipe.c
index 8f9a7c11ae16..4151ca345d6d 100644
--- a/arch/powerpc/platforms/pseries/papr-hvpipe.c
+++ b/arch/powerpc/platforms/pseries/papr-hvpipe.c
@@ -222,7 +222,9 @@ static int hvpipe_rtas_recv_msg(char __user *buf, int size)
 	 * so that pipe is not blocked - this func is called
 	 * with NULL buf.
 	 */
+	mutex_lock(&rtas_ibm_receive_hvpipe_msg_lock);
 	ret = rtas_ibm_receive_hvpipe_msg(work_area, &srcID, &bytes_written);
+	mutex_unlock(&rtas_ibm_receive_hvpipe_msg_lock);
 	if (ret) {
 		pr_err("ibm,receive-hvpipe-msg failed with %d\n", ret);
 		goto out;
-- 
2.39.5

