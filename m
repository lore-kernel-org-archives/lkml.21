Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796462380;
	b=pY7ifaec9bK0e10HBoUz/+H0pM0siVCnKOHWSSCA0EDUECUNPb/+cEJAXRx00F3zwrZL
	 lk5TD6RzFshlABX+06UjzLD45oweWlfZuxrtsArJS52qcvc3YWFlusIQVm3K53MPPwbmB
	 QChQRX07N9NYh9xaH8QTppSwI9lWu2YME+ALAuZTI+2zirH2u9AhDL4ViEFq3qo+Lbw9x
	 5pChuDqb1ZrT6Fv+r8S5P9dnGGpjOl4cQI1MuDFgwFuaGYtdSlD6sIrZbJIRfBp7kV1Zi
	 cNmK7+Omd6WpXqY3xtGpyco22jD5Cm/CXW0zHpVz1nJ7lM6ETnmxlJSZe5MO+A6XZ3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796462380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bsh30DvD4dl6hdEqW7rttLHSnbuBwkW1mxeTuDyZlIY=;
	b=s98qBRrmjAxSKDC5Y4IMGkXh7/b8tHNYJgVSg5ItBQrkAe0bDGQ/g2+oX1zOXjyT820I
	 7my5Fr/SftMlw+bfCRVWVrB98WBcNp9vcJ2vhr9orEfXGxPOjs+KOG8PPllkRSz9lddFR
	 Jg/D4Hel3M/gIg46W65rQ4vlmnybqeZQMsLSd3NFYMzDNOyi6Pt5WCIyKR9qnM3XR3cxj
	 P3qbqpXExVCjPAJADcoSt4ftYg/8iDJy4cqEHuCsTtdRz7t0R0+rMb1bsZ3XVbcnL5VBf
	 TNGitPlxFUgV+tNSbjG2i4LCJXHj917WJUlM8h9n/rn0hKXN5VCIiWtw0A4kpqDQi0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zQ+lQ04x;
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0E0A606A682
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 09:19:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0E0A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zQ+lQ04x
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c1a3374400so1216875e87.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 01:19:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796462378; x=1797067178; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bsh30DvD4dl6hdEqW7rttLHSnbuBwkW1mxeTuDyZlIY=;
        b=zQ+lQ04xJJft0UvE843cKsvCYfMHXGTL5lHjH5m+Hva1cQwi57LeFDWhNvUQkHJPi5
         3Yiy9iTcGI68ezhI6ktqRXu4/gB+KShjAoco4wYZElQ5P4hvPEukIG+hBbPlc69dWMwg
         rsvsjOrQmVvubKxJiSTUWYfnLtt2K0G+EG7UjRSzTGogh/EvaTHr0jmZ3hcguZF0jQjN
         gmLU9+vmqYGBWHmbTtbKctv+f5h/+zEAwg7Hla6g0jDySfL5Wfza0lNp+Isu+wgYj+E0
         AcXBh8MO/3PuqzCO6J8ZbfsXtVzkTQqJKuZpWnXIhwn3aT2bYMGqE6Wtgl1EtqCn5cHL
         /mlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796462378; x=1797067178;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bsh30DvD4dl6hdEqW7rttLHSnbuBwkW1mxeTuDyZlIY=;
        b=WYdhGWVla7Y3j6dEabDOG+VNbeIFu+iDPJlfcWGL/HEr8DBoZinEqhhpxhXOclnZQ6
         8P60ftEIYB/t4blsyCtx5LC+8dX2/6zLr+NsJAHWVhXUiKrD4zwXrzfXvXXgNCeRmu1i
         xZURDqO+87Gr1HjnDMFoXpdoMHNRtNF68gw98QzfKL87MzgG5ymCNPeBJGxp9XdodTfd
         PPahWv0ZA0GIPKz4NCQGcHH4dzT9qwYe0IMSxnY77sqJ9hRVYSTq+L/Cy4w4jPdtSinB
         1i0Vg9nw92nx4bYstOooohZ7AhkO8Hu3avSTnz0GMeCv22wid29z8xQC2tRj4cW2pSyl
         5ziQ==
X-Forwarded-Encrypted: i=1; AL+hErGC9K1t1VVeKgweEB+1uR1p+yH6f8s1lQAFMSP4VRDasHNobAfExSQ9YRnzsN76sr6oBj8qos+67qazXW0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtxBKwDmHi0wCqQtpvNlcUhAVWfYVcVHrS40NBd+pZISV75Wvc
	2VPdOb0Ck2SzxukK7b5vPzWfSi0FesRqufhVRPTD1+GS0LHOUlFU4C4rxDX2YA==
X-Gm-Gg: AZFdTZfpGnJ1uzIR0J9YI+gyQQsUzLtFpdpdoe9si0bX2i4I9+fX5KKffWgLbHXeTYQ
	blxfKNnBaiZHnoy8miav9flOUW0T5ZhvXmriabOPcACmrFfo2QZPP9nAdHPwadaFLoxMHgedznv
	i9JGrrDEtWBs4P4YW6dnTvGoKRuSS/pISpHdggbRQuZ/NeFHJ7tFeFClEJuNwX3IEAJ10vZMW94
	uExfmWhBtAWc7yD6+JNsOV1GymPkIbhUsXIlN5Jojp0zxgY8K/lH11QRmZ12Kx3zuOm8BCryg9t
	LxhFIZs+E/Z8v7yAx4GQJeUjI/PutR1kWf7/y497pks7xS67c2xuP6FT6nKodMKoNkhLlcD+70R
	AP7Di5MRCMIBzz1dUCLdqCjIvUZFyuedB8c/h5f12CNMow+zr35VUpa/Bi4xx6hpbw76938QB9y
	y7NczuqzvDwjtIx3w4x6uPM8tUtEcI8AaHyoFR1j/CX4B0tGo4hGU+rF3xXGCfxqNAxT4cDVD3Y
	v5QZu5UbU/SvlJ2J9hp2He+/k9AC4+LcM0pFoAV/ZkblGDiNacB0qxctjr1KFd69tXjRmzAo6E6
	hj8Q89KB28ON++pmTLUlv8mzbSzLeBrpxsbqIRah+BMnekA=
X-Received: by 2002:a05:6512:a4c8:20b0:5c3:36ac:e0c6 with SMTP id 2adb3069b0e04-5c3861c9e33mr695032e87.54.1796462378041;
        Sat, 05 Dec 2026 01:19:38 -0800 (PST)
Received: from NB-6746.corp.yadro.com ([188.243.183.76])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa29c8sm1290667e87.63.2026.12.05.01.19.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 01:19:37 -0800 (PST)
From: Artem Shimko <a.shimko.dev@gmail.com>
To: andrew@lunn.ch,
	hkallweit1@gmail.com,
	linux@armlinux.org.uk,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	maxime.chevallier@bootlin.com,
	pavel@ucw.cz
Cc: Artem Shimko <a.shimko.dev@gmail.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-leds@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH net-next v10 1/2] net: phy: dap8211r: fix kernel-doc comments for extended register helpers
Date: Sat,  5 Dec 2026 12:19:30 +0300
Message-ID: <20261205091933.3244976-2-a.shimko.dev@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205091933.3244976-1-a.shimko.dev@gmail.com>
References: <20261205091933.3244976-1-a.shimko.dev@gmail.com>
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

The kernel-doc comments for dap8211r_read_ext() and dap8211r_modify_ext()
incorrectly state that the caller must hold the MDIO bus lock.

Remove the misleading sentence from both comments since the functions
lock MDIO internally by themselves.

Fixes: d90265e75584d ("net: phy: add DAPU Telecom DAP8211R(I) Gigabit Ethernet PHY driver")
Signed-off-by: Artem Shimko <a.shimko.dev@gmail.com>
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
---
 drivers/net/phy/dap8211r.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/net/phy/dap8211r.c b/drivers/net/phy/dap8211r.c
index 0bf770f8ebbb..1fe20efd394d 100644
--- a/drivers/net/phy/dap8211r.c
+++ b/drivers/net/phy/dap8211r.c
@@ -69,7 +69,6 @@ static const int dap8211r_internal_delay[] = {0, 150, 300, 450, 600, 750, 900,
  * @reg: Extended register address
  *
  * Reads a PHY extended register using the indirect access method.
- * The caller must hold the MDIO bus lock.
  *
  * Return: Register value on success, or negative error code
  */
@@ -97,7 +96,6 @@ static int dap8211r_read_ext(struct phy_device *phydev, u16 reg)
  *
  * Modifies a PHY extended register using the indirect access method.
  * New value = (old value & ~mask) | set.
- * The caller must hold the MDIO bus lock.
  *
  * Return: 0 on success, or negative error code
  */
-- 
2.43.0

