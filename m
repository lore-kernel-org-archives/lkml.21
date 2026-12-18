Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609824;
	b=BRtFVyrgir8wXt1UGqYKqjOpNfnKd+RJiTiYOYQaBv/oSH9Yx1TGsONyC5pbpr9uf+q0
	 52s/X5eGTD5qAWK/xpZfjw52I9yMBiJMw5jrQDv7Bd3PG9OY7JYUiaZv9viZvv7/ySADf
	 yPCeZs06ZLUFSecPpIeEvgdyAdw/SnKia355cP7yS0ucw1ktiAKDNZARwFttiq5BkY35c
	 XrfRoXCN5rFCj3pyAjSn/0mrfsHcR+ZdL6Y/NRWpq9uBtn1I1hfENGM886pQgOCq96dS/
	 vUPzGvV2SHmEkTNagq3n3SHhCmNLQwp8JTl98s6GGXozHlC5GvVMOZ6ROEv3oEzEB2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ya46c1oB8waPgVcaJ11nIKeSFghDyXn3RYig3gGrAWk=;
	b=g6PE0eUq2luqlVNlJeS1Hn4ZRKjwMRxPLlJ5Lmqo1hngopnQ1hJuqp3f7GsCVKLqIMHu
	 Oewm7BQfMD8mdoUP2M9kK0FTMRvXvFec4zcba7tBegrzrflIyI0mmejAqR38jGU7nAnhR
	 OTBHsdT20mgupSZflrOiDUD76HydFZMM239fd9bj4+9UDBiEWPQqV8pKlIrrXcfRWZAg5
	 IBVh6GjaUtkZ1v8yc1v5qP+UPep4ZFATdIiFZTFvC0dedsJ4VJFDyQ3SXkfk5TcrhRYys
	 VJR4vp8/Mdk33YBRsJ+jP9xN3SCNl4+gZdNJHOqTxBCO+aCUBQeY/kZTca1+ET2tUbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uWWvxnqv;
	arc=none smtp.remote-ip=74.125.227.198
Received: from mail-pi2-f6.google.com (mail-pi2-f6.google.com [74.125.227.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73E55606A685
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:03:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73E55606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uWWvxnqv
Received: by mail-pi2-f6.google.com with SMTP id 41be03b00d2f7-ce3ef833b28so678521a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:03:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797609822; x=1798214622; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ya46c1oB8waPgVcaJ11nIKeSFghDyXn3RYig3gGrAWk=;
        b=uWWvxnqvTozXwZB0vCT7u2EamlwDJDGLjAeXPZ3/JZ6ojHY0LAauoxiqY6lCQbH5R7
         FNXnNiLzejbQO7VlGPCGdBnEMTjOzaVzFOCduOXv6BWsSN4BX1lQe0BeH4Ue79IDIQ9V
         VxFMh7mWSYFRLkVwziRyY2rC7N/T1QaPGqys7qqzyeXz/0itdcF1SECCf+6Ej/mnx6tt
         xgQc51lHdyW/0It7Whx+vNOOW1x/EzlyshbF3e0CmajSEmfMt8I5NNUvfU/b5UVkrQan
         Z3nEvf6RkVYhHmBNDOsL7oG7LokOqM2DrkbTdsuADAYZPbn4IN54XL5+wCXqAPBjGzGB
         FbaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609822; x=1798214622;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ya46c1oB8waPgVcaJ11nIKeSFghDyXn3RYig3gGrAWk=;
        b=1TAfoYAzBE4fKsd8tDiTNMRqc9qTLYvM8My63LhcrmLLafgfQYbCUTgv1UAOGOSc8Y
         EyLH+iMc9zarJAKxcWAsR7scaqzENaUGkzg4EyyObhvEGCF0uiISKLefe7aSKtfTc3ED
         8pldm/sO7+l32DeNSICaq/aY/Wzmw9RYanQGpzBU+lReYykfZrgT7i1+L1sRcCdQcJjM
         L2Golim4vOWOCX4c30TY+m5jTnO01+0Z0A+aUL0YPBCIyeWhw8W8EJziQXReBIruRkv1
         9zWGBQ+qOuNGVB+qqH+j8AgcWsCDBEwu0vvveIiN4JNqHiiH73flUJr5eTJipJEwGu/J
         vuhQ==
X-Forwarded-Encrypted: i=1; AL+hErFpg5xCyodc7zinEQW0XcoBVOMsVO2E3TDmgCW7I4JKXc3Gqr89s6zLqi3q7XDWFkEjkToKWEDXYYoi1d0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKVfqDeZCAAionWhKKuD7Uc7gD6bvbhk+T5izdtS3G7Z7/wx2y
	eiOavD81SgUlApFuPSBgQefjVgpEW4qnOrsjGK8UqQTX6GoCTTvzHgR5
X-Gm-Gg: AZFdTZfvbhgRw+CQ/aWN0mn9SKCfx2SyTt46AFt90yNtBzzD9ZFxERjLO+wCf1KOvW3
	eNsEDIlQj/D1nMIADanGfVfDQYmvlqsfQWQRQvPOt9H7RZFZIryFs/ECZXWE/MoF4MGZTkSf3/s
	sCFh+YZ944BmbjYIi9WePoVtAXi3H9RiYNAH7T6PafEf7RXH9WfSUkzGjzJChcA/1e3mcwCmbLi
	26OZUBiUA5xLkn/GjlXdJyLzplwSinjLjk9M3GopQTbI3uSPVrPdFGx/kh0ZAG1f8qbRVfg32IN
	uH2L8mWej7ZXo2vjkM676j8O71pic5Dlv+7AGxbNFqcvp6TE/aM9EXZmOk52CU7a6YRobQIoU7K
	j0/3o5nE7OvLbOP0vVtjs0AiSDIr14b8RuKaB+nDf+Udl9VOMC5yNAKMmkrRR3odvxuAr8CZqcx
	3IQkRLJ7Kq266xDKm/Hi9iRWvCJn7aEZQ5BLd6GyZZOZeWq91+yYUH2kV7A4u6uL+BLlC2sa494
	kV7Wv+QbcB/TUR/K/Jgf79Uyi0Nyovkpc44t7d6IKubQUxzo7kvq836oJG7tadHQKuKCUQ3cH9g
	aSvrksGBZrvpW2uDqIFEhVoJUaH95kELUHfofhVJIeWL9VnHzy9MCEoFRME=
X-Received: by 2002:a05:6a00:94fb:b0:8e2:37a3:6bcc with SMTP id d2e1a72fcca58-8f210f00aadmr5132939b3a.53.1797609821714;
        Fri, 18 Dec 2026 08:03:41 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f23ae86f76sm1268046b3a.57.2026.12.18.08.03.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:03:41 -0800 (PST)
From: l1za0.sec@gmail.com
To: davem@davemloft.net,
	gregkh@linuxfoundation.org,
	jirislaby@kernel.org
Cc: yiyang13@huawei.com,
	sparclinux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] tty: vcc: release machine description on allocation failure
Date: Sat, 19 Dec 2026 00:03:28 +0800
Message-Id: <20261218160328.3859305-1-l1za0.sec@gmail.com>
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

vcc_probe() holds a machine description reference while looking up the
port's domain name. If kstrdup() fails, the error path unregisters the
TTY but never releases that reference. As a result, the old machine
description can remain allocated after an update.

Release the reference before jumping to the cleanup path, as the other
error paths after mdesc_grab() already do.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: d81ffb87aaa7 ("tty: vcc: Add check for kstrdup() in vcc_probe()")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 drivers/tty/vcc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/tty/vcc.c b/drivers/tty/vcc.c
index 9adb533..49c03ae 100644
--- a/drivers/tty/vcc.c
+++ b/drivers/tty/vcc.c
@@ -630,6 +630,7 @@ static int vcc_probe(struct vio_dev *vdev, const struct vio_device_id *id)
 	port->domain = kstrdup(domain, GFP_KERNEL);
 	if (!port->domain) {
 		rv = -ENOMEM;
+		mdesc_release(hp);
 		goto unreg_tty;
 	}
 
base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
