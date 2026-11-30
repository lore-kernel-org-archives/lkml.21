Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796014640;
	b=mkxowoI/M1o190W6H/1tknbhFxEkOPSl7M4yuxLmvX3DmnjUw2Y4FTJ+0ahaOC19hvDH
	 qKrljePJAWH5wOEh7YiOpKSMgzoxZLH9+8JThVdaNJ2e0aTJMBDGIBxs+tUKIfyKc8A27
	 GjS/unlMsBNRzZsCNQ4HbJVUk5GL9fT+bJ7BXnqCNVoaZu/fc2kLzoWN7GOQwQbV+0S5K
	 eWegL3K0H190DrE3M6ct65yA7gq+5o44Dnzi+Ks3Da8Bq7ljZXYBlPFuUw8S0zj1msz2t
	 tddSym9d1GKWywmC1IU2dYSQiB1o5fdaNHOuFrVOeIjR3FwZZqDEck68dMRnD9pxTHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796014640;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=si3oyK58BsyUbuMjHfsB607WTYC2FY5pB85HeIAtZ+Y=;
	b=k+nR9marzFKkQtW8c+pvvpwil/TZPouP5/g8EJ/I8uadTBAbos0j0IV3UFC3M54glnTR
	 qK8qlyxakCaj5TELSsxAPv4Egp9s/78QGh1Bb9SA2yK+KcEUNGzhV/qnzsVPosQkrLpGO
	 RWt90QhafHSUVCMuUpo8CTrDrn0FcNEKyq9EtyafPEqRWORRUKhWsngC28sPeE01kCrvZ
	 UznpnAIaq6/T48Zg65K+0aFHd9e6mJ3nLrLZsXGO9zgvyPkLHP5CuEAomG7PC+7fapE1w
	 zJ5y61JoVaQsK+CttwqGo26iYkVhohEE44Poypur3UNK2KOlJac7STnm/cNNdLglHPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dgOdSZyc;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B2D6606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:57:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B2D6606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dgOdSZyc
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33fb4680717so1396962eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 20:57:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796014640; x=1796619440; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=si3oyK58BsyUbuMjHfsB607WTYC2FY5pB85HeIAtZ+Y=;
        b=dgOdSZycrd9PdTEY3L+GKWgCIAPIYxaO1rlVy7h7zQKNKavlHpExUMhvnyut1yukKW
         synOKZ8jmMQ0uKQR29TkZumrcFFfpopwCa0cbWZR0vXgaNM/wrhRtJ6GSPp1iinyrvwq
         NBsI5Zo0vU0Z7/79bwYdugzvfvH5KReDrafsYfgnE+0UEc0xTArs+vzsArvViKTzBcfW
         2syy+aIKS6H/GrjJDf7gYmftTBnEZnaMe/zvVERKl0qhCSh04LAZVTk3/zvtdOa9OV9h
         IgGrT7R55t85gmFpk3Aoz/zhaa0gVfZYCps7cEsYJouqKvQ13U/78Ccv2CfSi3IL1/Gx
         UiPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796014640; x=1796619440;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=si3oyK58BsyUbuMjHfsB607WTYC2FY5pB85HeIAtZ+Y=;
        b=KOQOdYgb1CmAOMkVmqoiJY4koDRGK95sRA1Q1vkrutxYeS/KhbaDL3ywa7nMpnprra
         J/Ky7hQExnnHiT7MU3yhRB5zT6K9ZZkvWGpx60G0geoyMq5SYn7M+yuTlUKOzfNc6Uph
         qUrQqv6n9YllxEJuVmeQRKAC0GVNpPG/OIHSNNTdoA0IAMgokzEijd9UW/TBcprdyCD8
         81hy4qojrTe2ViR7ByBwxpzMCsI3NVcgMQWr7lLMVSUfzCOP/y/lLpysJJ4HzHXwmA25
         eHOtpkg8c47tFzdVkKD/LRlkBU7RyFoaP+E5wWCuFujYJvtAdZoDL/+UOUHz7/afGsYo
         QjxQ==
X-Forwarded-Encrypted: i=1; AL+hErESTX9fpltq5WBwAGQllhivUNtNLriaZfoF5iwu+cC/5huN3IilLDXd71mSKxjUR6Z6ao7x/QYSXJ6Igtc=@vger.kernel.org
X-Gm-Message-State: APuU4Z95Wv1KQBERWF7E1VxTMBwwb6GXxZ12J+gw3EGy98E/j4BKWW56
	nRLjRR8mJpkkYFm2Rr17vzgK32iUrlUN1LckyDODEFC1nGm0ctIpB9L7
X-Gm-Gg: AZFdTZdhEHP9LuYScXKqnSvIVygdwfAwSy/SSMhaUmsFIN+aRW+8PSnk3HVMwXgZBzd
	bxtXRvnbms04CpvZr3T96jJWB5TDsM1R7pts0UyIwK0QARZCdjmpMUtclY2zIcBEnwNfGLXT8G1
	PjyU6aJ290Opl9GEmCHBR9C9SJdSajvEUXB5NyBrlJS1Y08+u8ma80TuZQjo16os0tsiL2xeeH1
	CAWO8EX1uxeADnDSvevi657eLsENkTvNlNjls7LSUAxaZF5SbjlS+c6WNvPKOeMSPWE3wqNVff6
	hWvqiE9uRJzcW2W7/SHV06OC8pzqLwueTeYcfLOWuc5368lPsT4vHhv6iJZ1hy38+jaWdPv49sx
	0YWTcJtoR1dLxTWhFGknSPWKWdcZ677ljGoandpielJaJn9Mta+400SCx2tx8BNy6ZuvIC3slwW
	0g2kVPsgSp9LDCzVvg4Te9hfI27MA9Rb0Us4H9jOsXuMmfacLWU8ZVP2pvHEJqSoh7XiRTk78va
	vg5MiorkkJgiAVnH8Z2kCSUUYPV1A8ZtLenoUQrFp+9nYiM/LVeBj7mvz9DNYjgIDzNIDqxwD0m
	NTxiZno8UOk2EAlr+pfL4OMn9ALt2AKXdokUV9UcIsFFllE=
X-Received: by 2002:a05:7301:f10:b0:386:3817:354e with SMTP id 5a478bee46e88-386381738e6mr28013746eec.9.1796014639629;
        Sun, 29 Nov 2026 20:57:19 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5cc3:11a:1ac0:4dff:fe8b:4a69])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm19992727eec.12.2026.11.29.20.57.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:57:19 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] Input: psxpad-spi - use devm_pm_runtime_enable()
Date: Mon, 30 Nov 2026 11:57:14 +0700
Message-Id: <20261130045714.654571-1-congnt264@gmail.com>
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

psxpad_spi_probe() calls pm_runtime_enable(), but the driver has no
remove callback and nothing disables runtime PM on unbind. A later
probe of the same device then calls pm_runtime_enable() with the
disable depth already zero and warns about an unbalanced enable.

Use devm_pm_runtime_enable() so runtime PM is disabled on unbind.

Fixes: 8be193c7b1f4 ("Input: add support for PlayStation 1/2 joypads connected via SPI")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/input/joystick/psxpad-spi.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/input/joystick/psxpad-spi.c b/drivers/input/joystick/psxpad-spi.c
index a2b00e420e38..3f3c2e27f099 100644
--- a/drivers/input/joystick/psxpad-spi.c
+++ b/drivers/input/joystick/psxpad-spi.c
@@ -374,7 +374,9 @@ static int psxpad_spi_probe(struct spi_device *spi)
 	}
 
 	spi_set_drvdata(spi, pad);
-	pm_runtime_enable(&spi->dev);
+	err = devm_pm_runtime_enable(&spi->dev);
+	if (err)
+		return err;
 
 	return 0;
 }
-- 
2.25.1

