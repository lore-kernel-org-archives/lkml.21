Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043295;
	b=Z67/Pgt4i6pOyg4MZk4Q7dZukpFc1/IJvwikeO4em0K1UFYPweADNgy/TubIKBMhzHkI
	 J8Rx7itN3XVqxb2PtVQWpOaHCs5h3rOpRU620Cu9F0CgBCuLYSkE54QmdAW5IWELN2fc/
	 U+7yzsJZ6WsTGDgzU9RQ7HEX66nJdUsKywBnf2h2f35POToQCrqDx99a0GJm6JzHUMKik
	 C5uQTp+ua21RMNx/NngR6YOx8qrVT02sveLcjTIlP4hm+BIZN+Y8nRKkh5DHwPZESwRIj
	 JyW2y7VHnGgbSdn6HS2QrwBAW21x9hGPNzbUaHJ6Z/jA0177IoIUzjHiWEc06+w+5Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dc5mkhLUMsWQPff/MF7T70mQJWFqKYFXxsJ/ZOAk4io=;
	b=PN+/OtQ/bBbHc1SSEITCClcIqCXO0TkkNe4iEd/f7KotZ1Gtr0YQep7/pqcuUsr6SIjW
	 4FPd5j6SYeZeM9id/vmTVHeD5OtAGHPlLU3/if5mKgtfWzs7PPt0ud1O+VEgw3y68wYjK
	 iJ8i73FijQrOiVQ6VzHgQ8YOUAiieD8lxLHSuh0F2Absi/j5NoIIaItGuFcHsxRs+tf6h
	 KEdNzbosb2drzvWvIw9yePpl5MCQaFJ6DaeE47NEUCH/2HkeOjYXm+DZl+PfI5UuvOD5O
	 HlJEySA5CiHh3fNQSVJKN1c+jpXfMvetDXpJ7Jzc3KiTnSc6evWtagXRSDgI57Yjedw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="E262fDd/";
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BC37606A327
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:54:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BC37606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E262fDd/
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so1679987a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:54:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796043295; x=1796648095; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dc5mkhLUMsWQPff/MF7T70mQJWFqKYFXxsJ/ZOAk4io=;
        b=E262fDd/ECT2l1idnbHZIJmuAf6RNYpjxUqKUEZtS52vy7KeabqlwEMD9KhW6q6y74
         bX3HjzxOShZYecBaEP8xapAcwYSXqSRt3O/bEpVGg/Kug9FMGYEfVfn48UBqzeDnLRrA
         +o6ADK4AGs35x572CZwYlkyB5xyasUFWsx1GF3b0IRr/2z2GrJwYnUWOgX4e5Gekd3KD
         CdjDFaYm6O3dDoF1C23jSTSvNNwE2frXDQKElBgPNW3f0alE8L0mcRiB47qibQpfqneE
         1WwSQrv+V39QHB9IMTinaq5cerqg8oIFzq/B33Yyv8sCjSsMgxG5XFp/n4qj97wz3kUj
         +NOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043295; x=1796648095;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dc5mkhLUMsWQPff/MF7T70mQJWFqKYFXxsJ/ZOAk4io=;
        b=fMFNkj07PBtyGTQSRtJGp//R3hzRcspmmxYMhzzjYyzp1Z/hZTOf4Y2RKv3r6Tmm15
         AlncWstQu2F/XHKukcEYBXGKlOjQU3S3d7K3JXHSXNX7N/Ee7UnP3cEOeiUKBZW7rHdH
         soTXbGYVtIyw6nH0QFAG/S+3F8cCveifnZlErL4FrKjd2a851rE+TC88gXVTuJBIfe3q
         WBKCuWSrdXJCQ+Ghs2OzsVKdetj3rYSyflKSKJT4A3FIiIPDngqjI4EIHgBPhketXGKl
         k/dGKjpkutA4Wo7OH48WUhGbEYm143ePHYk0dCL8umZ3XC5ar5nr0sabedw/zTMXvqLT
         s2RA==
X-Forwarded-Encrypted: i=1; AL+hErGCJk49q/3zzKZlYXbw+wQE9sMFzx0tNAe/5pkEcdGmtFXetAAdfwtCEeR3wFRd41fhPfX7aDZPMqEyNQc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/zpa0OleBuZek0A/HqYgXDRnOZNVisrTlZY6Ml8hUCqv9INtuf
	U8sRSZKOt+5HwkuMnFJmtWw6yUQXxr83/BrNQVoZGCpxyRw16N2U0gUulujzbA==
X-Gm-Gg: AZFdTZdR3E6SEHmBvqpfBM5U1pBToxryuqXBt9MbIZcP+C1FlKeNZrru94BndM4NeQJ
	CieKxQTHPdn1whAvjVSWAyANWZ3cxfTnbwx9NymuRw5d5lkgoB6Qq9m9+EvmxpxrqINpbxffAxr
	nT9Zw35FLAX74BMZ/3MnIJZxBw7+oVNCgm1/SPtR+XikS3R+lGr+a4t96lF7ZJnCsI2bKpnxvwt
	ful+W7S5YMA1gCaBhOfsro2Nt3VB6JmqhNgfshxyGvEfERI17aSnEL0A78nO+vZ8zvEL12r/km1
	/vDFbutfi9jCYg4IZXoFOHLEDUSVd74mbT4M6FrmV2WX4gsCOBTrqYlQEcLf70p6jTvRuOf1NVx
	cTGEmz6F/ZeIG59Mq6qWGxYbDWap6E6SgIYtnQkj5BV6elmMkceaLIOYfHNw+/ZamxHKdh/vzuo
	MrMDm/j4pTvdQWAu4Ki4DxZzsjV7FpMONJQxQ64Vi5qocYicZVD1ifwwMIRoY7j90vbVuGHrVJ2
	TvWy+RlbGXFbKn3ODudxG6XY39XpV04bfreHPPgN7TugelYwGxd7GP7FIjnlsuAGhW110IFyUPC
	QJ68gIOKjWl90OJ8QapOPHIZOh2H7W1lR33GFpasYXlkXKImxYEG1bOtC6Gumi746ufn
X-Received: by 2002:a17:90b:35c3:b0:3a8:c0cd:57fb with SMTP id 98e67ed59e1d1-3b41c959689mr33222109a91.42.1796043294952;
        Mon, 30 Nov 2026 04:54:54 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5cc3:11a:1ac0:4dff:fe8b:4a69])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm39458384a91.0.2026.11.30.04.54.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:54:54 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Roger Quadros <rogerq@kernel.org>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] usb: typec: tipd: cancel the poll work on probe error
Date: Mon, 30 Nov 2026 19:54:48 +0700
Message-Id: <20261130125448.2300198-1-congnt264@gmail.com>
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

In polling mode tps6598x_probe() queues wq_poll and then tests ret. If
the connect() callback failed earlier, ret still holds that error, so
probe jumps to err_disconnect with the poll work queued. Nothing cancels
it before the devm-allocated tps is freed.

Cancel the poll work at err_disconnect, as tps6598x_remove() does.

Fixes: 0d6a119cecd7 ("usb: typec: tps6598x: Add support for polling interrupts status")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/usb/typec/tipd/core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/usb/typec/tipd/core.c b/drivers/usb/typec/tipd/core.c
index 02539378ffed..991d42e35777 100644
--- a/drivers/usb/typec/tipd/core.c
+++ b/drivers/usb/typec/tipd/core.c
@@ -1928,6 +1928,8 @@ static int tps6598x_probe(struct i2c_client *client)
 	return 0;
 
 err_disconnect:
+	if (!client->irq)
+		cancel_delayed_work_sync(&tps->wq_poll);
 	tps6598x_disconnect(tps, 0);
 err_unregister_port:
 	tps->data->unregister_port(tps);
-- 
2.25.1

