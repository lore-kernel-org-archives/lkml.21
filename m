Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958003;
	b=Jlpg4xychXq3OEcdQlaMXZpv7m7fRxu0KvypvZCerYool2nylbqIJjPqrk3CqG8OE7IB
	 p4fg7/9Rg+8Wv/xm1nK8lvxuHOL62H4Qn5aS6/jjhAnO/haxSKu2oAc4YS8RZMnsD9A1I
	 BmGdyHaTYQSfNIXk3V+akscdzVcZHTX+ZFoXhIpDpaJgo8LounRCw5nWfYYdPpTq6pYlX
	 9ZCPlybQRt6fCQcvC+L9oaLAI1h5Wjcfv+1I16T/YlNTCfUKHwRqXBZkCFqEi72cjLIRC
	 mhJyZyBu6wFJ3F+eg8677HdamVfZdSqxuiBIqF8p1dccEUYSny7uIWGd7gs55CF2TTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=4V4kVglizkCK8CEc0l5tatYdGRKemmkj+4+5Re3HoxQ=;
	b=r9FysrpOF+njNAIpFmO2t30NP3DIfHsVVkYVVMdR72X3CtnXtglF83Er/Or5UVFJOsxT
	 f0bCnyjUGdZchpshKHaVJNt9/PzPEXatxa/sy2ctChZamhj9VVBi4+EKHpXwZBwzUg7si
	 VOaa7KsadgC+vpu5AG0NVTCarVPAmQcKmjOm2WIucnW4cJ40lmxj9WpzQ7kxsh4WqpkNL
	 /K3xN1IpUR8RZwYcuP5RKEK82tAmAPUm2eTLx6oOD9sxmwJZVdrMwsW0vRqPgXFGnsU7c
	 qCzl8qLg/OaQMpwDXNiCg8i0TA3Ly8AhgZA7tXa/jAu3chiXXgBDC6jJM1gCezy4zxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MB9w60NW;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1557D60A6F46
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:00:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1557D60A6F46
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MB9w60NW
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c55870a139cso3666866b.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:00:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958001; x=1797562801; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4V4kVglizkCK8CEc0l5tatYdGRKemmkj+4+5Re3HoxQ=;
        b=MB9w60NWcp1sLN15m5/58SZZYOsDbo8/gQClEF3QJgWzQxDCSezaj3kItj3ZjmeYHf
         bhRL1IanqAIhHZ/1HC3fZ1lSKlKC67GOzJr+445IVq3ZaHqAiT5AH8Gor6WWVtGNPiEE
         H0PkAxQKQGmfrVDHFJu5e8+AHQ4p2rjl71rZwxTkJz43TgRW53u8gYJaaO6pP74agA2P
         srwo8PeYclxnxZrcLrkQBq0/DLF5P/uB9nks6e1sBFx/6U4k/l1FGlho+SCZabGLJQ9T
         Yaq1OaG+2GqhszFKqHv9XMdpdQv4KTtciexjLc5FRsOK8bCX64/3aoQLE41/RV0v1lGW
         GydA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958001; x=1797562801;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4V4kVglizkCK8CEc0l5tatYdGRKemmkj+4+5Re3HoxQ=;
        b=lgD/vZNkifyeYz2yeWWutzLNWTsZk5T1Op7phvSWG0xDxwaQLuIxOOV7RnJjWSvxFh
         FgmE/JgYUJtPd/Qxisqd9OitWX5WgBBWNZ1eRXA/uISOjlIjXFhJho84Cyb8u1M3MM9a
         wctyXZYX6kux98oYDTGhqJQRxSNf1DZC3IAQ09ryNNtpiBqmEm+aV6z01zvvzUac5tzp
         Je4G6vTw33gmOSrzjkR2YAZds39FM/zHvTcg+WnEbFwUIZMgxUGC6MXsuwInRcd7isEY
         sVubBzyAP72maOd5KX9WWNNB59Nl3SC3BT2jFSbKeCJCgPAPoudwgPMvozJ2I8KTV4jR
         +Odg==
X-Forwarded-Encrypted: i=1; AL+hErG8TVc3ld9QGAxoDrpsEf1Syzuqq7hCqHostjiMMQ6dM+QzHLywEc/n0b6rC9uNQYwAmlslL2l9pp6xFp4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpYoeK8PqHJjjVF1p3imGaFbozywUiXD01ykH1xMP5nRSF9hIr
	YDpDuvB3E2c2wboEoHHg/4AHAxiakU+401IeuGkIrXFsEnNZQuT1v3To
X-Gm-Gg: AZFdTZckMwB60rx5GM5lIoxIXy5Qs4pfBzdgn+LNG7MX3OK/+21bGHr+E3PKu1TDD2t
	yF7gMEbzIfhejMZL7faQssi7qsyW14Dru25B1LwHz29YFiHjNXv45pSVCbiA3URPS5Ecpn7Vbbb
	MuTRTt9B7nN3psaiWjkddAzDmseWb8uWrfrTXZh1SovRucSSekTgA+eswuKwJqtV5Vq+hicbQY3
	RqKTuzlfC+dUFQLGXq1FeoCSgApFgeyN8DJlNMu/2YwwUrX/8kzFuBwlzNHTIaiiVqO/tDM1OqO
	U/H59xhnTu8Ns+GhT0o+0MnDc7Ke+aVKo8WSHx/H5vIAsvM2HyUQNKyNQHEE19FaQOR+Ai/kcHy
	oLIH7XBVIfJm9l9eRgiJd+GOrvHUKeTw115lWGcqW8ojA31HlLjXhe2iZ/ZaBDsMhfBdLkTeLLB
	RbGuxA8kvEEo57Ngy9jNuAifd97p3HkqSau2klfaGPyzxWwg2rm3eBOjRy0tr4Yias3ZkzZ4ANM
	LsHwN7czthy3D9EqVuyqrkpD0+7gDV75AiXSR0adZMTL5ws751jx2APViUGWlSYbsP/8cV3D0Vz
	Oj5tR14/fWu57BFibIN4s51m4D+uRo7pb63C+o6i2S6VrRx3en2PshFM4gSqjdp+63ZFKr86uIa
	qoqgG/tQ+k1asmNovlnKTCJHEsJkR
X-Received: by 2002:a17:907:cb87:b0:c55:8120:fe58 with SMTP id a640c23a62f3a-c55d0cd1094mr80743566b.1.1796958001438;
        Thu, 10 Dec 2026 19:00:01 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.19.00.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:00:01 -0800 (PST)
From: =?UTF-8?q?Tomasz=20Paku=C5=82a?= <tomasz.pakula.oficjalny@gmail.com>
To: jikos@kernel.org
Cc: oleg@makarenk.ooo,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tomasz.pakula.oficjalny@gmail.com,
	yfzhang23@stu.pku.edu.cn,
	me@cherr.cc,
	info@w-valzelli.dev,
	alessandroturnaturi@libero.it,
	lemon.xah@gmail.com
Subject: [PATCH 31/44] HID: pidff: Refactor fetch_pool
Date: Fri, 11 Dec 2026 03:59:04 +0100
Message-ID: <20261211025917.2662277-32-tomasz.pakula.oficjalny@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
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

Use helpers to clean up the code.

There was never any reason to check if the value field of the
pool[PID_SIMULTANEOUS_MAX] (pointer) usage was assigned. If it isn't
available after all the assignments, it's not going to magically show up
or remove itself from existence.

I remember when this was even scarier to touch.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index ec6cb5cb7db0..c089e69ace12 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -930,21 +930,19 @@ static void pidff_reset(struct pidff_device *pidff)
  */
 static void pidff_fetch_pool(struct pidff_device *pidff)
 {
-	int i;
-	struct hid_device *hid = pidff->hid;
+	struct pidff_usage *psm = &pidff->pool[PID_SIMULTANEOUS_MAX];
+
+	if (!pidff_check(psm))
+		return;
 
 	/* Repeat if PID_SIMULTANEOUS_MAX < 2 to make sure it's correct */
-	for (i = 0; i < 20; i++) {
-		hid_hw_request(hid, pidff->reports[PID_POOL], HID_REQ_GET_REPORT);
-		hid_hw_wait(hid);
-
-		if (!pidff->pool[PID_SIMULTANEOUS_MAX].value)
-			return;
-		if (pidff->pool[PID_SIMULTANEOUS_MAX].value[0] >= 2)
+	for (int i = 0; i < PIDFF_FETCH_POOL_RETRIES; i++) {
+		pidff_hw_get(pidff, PID_POOL, true);
+		if (pidff_get_safe(psm, 0) >= 2)
 			return;
 	}
-	hid_warn(hid, "device reports %d simultaneous effects\n",
-		 pidff->pool[PID_SIMULTANEOUS_MAX].value[0]);
+	hid_warn(pidff->hid, "device reports %d simultaneous effects\n",
+		 pidff_get_safe(psm, 0));
 }
 
 /*
-- 
2.56.1

