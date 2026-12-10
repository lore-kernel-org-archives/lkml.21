Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796880045;
	b=fiiLFNmd4E+tFJstmpl8hnX3kr4ZFJGHbYziwBP0Os2AwDv22nMFzsiJJRAOXTWnXjZI
	 wlYht5vRbrOxFrvg3InTRXOzuNQVHFYrFm3vQhGrhMVF6DXmUowQqjno1cYOBMPYSlqiB
	 xZTsfdh7h/WhKOG8kitPwEpBQn1+i/6UyKDIC8ctBijvc0rlR4aNJ3miJeGbcUwbWqv67
	 qalIoJcWOKgm1yI4qED84uTjJyiggGFGcK7WJlq+UCM9Ex1KAaxwust5OzPfkKWhrpX+8
	 6chg50csKpobCANrFxONwNBOtwv1zVRJz+Szsu4HfsIuf8ygduFOznX5fu/CNa1GHMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ChCBAEAmZibuxnnoVIdE0oFwefGdTgZSuvvb3KIK9CA=;
	b=pTrvdEdtIL53GsYzoJrGcTQIe1lFdc2Guo2H8iutE39y80cru3R0Dqc2x5CCamW5PQ9y
	 EkagaJlsZGprkpNzhZsLROjqjtTU9AmVRdBdGsBI8aydxCjDM/BUc2DKNaDk9Lssv45GR
	 7NFhFynuNGgMO0dZMiYCLvQPdRq83cv1s91cVY1IiFXHC7SotC1gnIFLgKdwY7DeMDGs6
	 AG1QRcLHqwJpIa7yo2fulxw7o/1RcbJUK7aAU0rurNi/poFiXYDc2ulM5WQz4apAUWt8L
	 CE7lNStSJisC04R5ZXU1FVZzC1wWHydmm/QOIqwyVcM7unNVJLK+qew/4dNHV8/NZwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iXJsoHem;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C17F606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:20:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C17F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iXJsoHem
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-33fb4680717so617126eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 21:20:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796880044; x=1797484844; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ChCBAEAmZibuxnnoVIdE0oFwefGdTgZSuvvb3KIK9CA=;
        b=iXJsoHemn6gWze+UnTU3Gh70CLjStE1nQL3IkdHQjEFKGiejl0EIUSEYKefW/KDF2M
         7n1iV+gLaZum+/fZ8fhhHgNi5PtcJzZMYKHmfG90yuPvKBl2gWEu1oehUbxf1jk9tCSt
         wyB9z5gOT2SHqkZHmq6np3Ma5iaEXJMZioB7N/7PaU1YXH31Bvl3WJ4FwIuQwyX9T1oV
         PSuMNE1cGxOjTJwiynaZIh78FwtFP4KyVvI8KhNWrNq3Up58Vhv48Csuir21XQJbpsUs
         uYS98SiOChVSezyWYUV1yxDb1WCbaIBVJfmRmTXZ+z7YKI2TJXk/lwGIKwJClEcc0HS8
         zZeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796880044; x=1797484844;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ChCBAEAmZibuxnnoVIdE0oFwefGdTgZSuvvb3KIK9CA=;
        b=a1efv2zNvP+Ugs4Bg7fxpQFjBIQQK7vKbvtvpYCeTpgCdwUFpso6mVzKQqyUVL3HMA
         w+Vk2f1Vn/X+FIuPbTmBB8lpk0d7baNy4crbmbUzqCYxnnlYVCzC7jw3vr1JY2FnHY9o
         ALUqW85pqxImS6+XDW0puWORNDis78rhK5lt3bYvlklrSuorqnkv26OkjYf83Fd1tNDU
         uxyCaVagR8Jwyckn/KQ2TYbgfVD+MPJlyw+59pTF0zup5HqvZ+Jd6AQqcV+HYW74eQi8
         0+V2DxQbJD3tcDYtGJ7W5qUsTwBGMWeRRik0jo3Tkzo9XOTtVFtWKHTSmHdI36RGrrg6
         osdw==
X-Forwarded-Encrypted: i=1; AL+hErGp0aPPA6rrRTrP95L3JT7CUHVcXob6tZIaDEfL/OIy2UoAkhIZTXtNPTlMzX84FA8lrIAJXd+IcwWWlQQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvcqjf8Lgqy2ak4HWlqrpcdPXkLEm49q/VFClsr2QX9vR0DPDB
	DsedZhTJB6Z7fO57AV2EJoXDQb3BVxhUt/bAEk+YhjIXewK0qzp80fuV
X-Gm-Gg: AZFdTZcK4obg0ZFs2hH5yrhhy3jN/t2bVrLBzZXOZ6LL/jWdfH2yTXg7IjeZXk5Z67+
	M6KOO4SaxWZWvtkCA/1yHfrhzxL9XWNH0eNbGwqQcxVixyaDbazgHNRGACpVQI/lDe+2WeMPSo/
	iHuHL/p/Xu9ALOkbf+CUUZgn6kwz/SKR2KzpLemashM6RFlmFIEEpfpY1TBDu3Eg9nqfufuZryM
	+sAJxtfhv2Casm8EFl+sMbF9VkJD8xNXWDfyhmYBJjn7bfKWczPgd/j9k4kMmyP6fFXj8ugfqO4
	4nR91hHDpqwu38DbyC7SKCFF6Yh4kWzEsumNHHC9VwkGkc/lWxnCzlb43wX2KeufR1eNqAYf1Cc
	1M0EOuwG+uLPRbR02JX/l4vJvg0jGIrw5EvnOAsTgHyZoEJ74D0uUWaJXMSjZG67yh075/wFfH0
	qg6WeO0qPrL0W1ScpA2uZVw0kU1EN3q+SHGDgJSMfMdYZbVTAhoMQnXc+vHT/xUPc/8eXaGpiGm
	OuGjeB6snDSYCxpR4lq08Zl1V+tujEVc2/GMg5F6OJBk1gO8PGx+Wc/aJ3nxZTag9U0fvwOpmUF
	3MIicfo87YydiqRfYtcGqCnonoL1/9A6saNMEWYX5QJTo9Grvl9Y5SqVq9atAng3ru+i/QrlbNs
	iXw==
X-Received: by 2002:a05:7300:c4c1:b0:387:4fda:8134 with SMTP id 5a478bee46e88-389bc3b8ed4mr5121388eec.39.1796880044342;
        Wed, 09 Dec 2026 21:20:44 -0800 (PST)
Received: from omen ([2402:a00:152:504f:2f3b:f6ca:4963:58d6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef98d97sm15735279eec.18.2026.12.09.21.20.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:20:43 -0800 (PST)
From: Megh Rana <meghrana2007@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Krishna Chomal <krishna.chomal108@gmail.com>,
	David William Richmond Davies-Jones <david@exultantmonkey.co.uk>,
	Megh Rana <meghrana2007@gmail.com>
Subject: [PATCH 2/4] platform/x86: hp-wmi: Allow boards to override automatic fan target
Date: Thu, 10 Dec 2026 10:49:41 +0530
Message-ID: <20261210051943.20472-3-meghrana2007@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210051943.20472-1-meghrana2007@gmail.com>
References: <20261210051943.20472-1-meghrana2007@gmail.com>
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

When returning hwmon fan control to automatic mode via
hp_wmi_fan_speed_reset(), hp_wmi_fan_speed_set() passes
HP_FAN_SPEED_AUTOMATIC (0x00) to HPWMI_VICTUS_S_FAN_SPEED_SET_QUERY
(0x2E).

On newer HP OMEN hardware such as board 8D2F (BIOS F.13, EC 75.54),
firmware handler GM2E writes the raw bytes directly to EC registers
SRP1 (0x34) and SRP2 (0x35). While the userdefine timer (EC 0x63)
is armed by HPWMI_FAN_COUNT_GET_QUERY (0x10), writing 0x00 locks both
fans at 0 RPM even under heavy CPU load up to 102 C, whereas omitting
0x2E leaves the previous manual RPM target latched. Firmware instead
expects 0xff in SRP1 and SRP2 to hand control back to the EC thermal
fan curve.

Add an optional fan_auto_speed field to struct hp_wmi_fan_profile_params
and look it up through hp_wmi_fan_auto_speed() in
hp_wmi_fan_speed_set(), defaulting to HP_FAN_SPEED_AUTOMATIC when zero.

The firmware analysis and this change were prepared with assistance from
an AI coding assistant, and tested on affected hardware by the author.

Signed-off-by: Megh Rana <meghrana2007@gmail.com>
---
 drivers/platform/x86/hp/hp-wmi.c | 24 ++++++++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index 784395c97..be5d13169 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -148,6 +148,11 @@ static const struct thermal_profile_params omen_v1_no_ec_thermal_params = {
 
 struct hp_wmi_fan_profile_params {
 	int (*get_fan_speed)(int fan);
+	/*
+	 * Target passed to SET_FAN_SPEED (0x2E) when returning to automatic
+	 * fan control. Zero uses HP_FAN_SPEED_AUTOMATIC (0x00).
+	 */
+	u8 fan_auto_speed;
 	bool fan_table;
 };
 
@@ -199,6 +204,20 @@ static const struct thermal_profile_params *hp_wmi_thermal_profile(void)
 	return active_board_params->thermal_profile;
 }
 
+static u8 hp_wmi_fan_auto_speed(void)
+{
+	const struct hp_wmi_fan_profile_params *params;
+
+	if (!active_board_params)
+		return HP_FAN_SPEED_AUTOMATIC;
+
+	params = active_board_params->fan_profile;
+	if (!params || !params->fan_auto_speed)
+		return HP_FAN_SPEED_AUTOMATIC;
+
+	return params->fan_auto_speed;
+}
+
 /* DMI board names of devices that should use the omen specific path for
  * thermal profiles.
  * This was obtained by taking a look in the windows omen command center
@@ -1197,16 +1216,17 @@ static int hp_wmi_fan_speed_max_set(int enabled)
 
 static int hp_wmi_fan_speed_set(struct hp_wmi_hwmon_priv *priv)
 {
+	u8 auto_speed = hp_wmi_fan_auto_speed();
 	u8 fan_speed[2];
 	int ret;
 
 	if (priv->cpu_pwm == HP_FAN_SPEED_AUTOMATIC)
-		fan_speed[CPU_FAN] = HP_FAN_SPEED_AUTOMATIC;
+		fan_speed[CPU_FAN] = auto_speed;
 	else
 		fan_speed[CPU_FAN] = pwm_to_rpm(priv->cpu_pwm, priv);
 
 	if (priv->gpu_pwm == HP_FAN_SPEED_AUTOMATIC)
-		fan_speed[GPU_FAN] = HP_FAN_SPEED_AUTOMATIC;
+		fan_speed[GPU_FAN] = auto_speed;
 	else
 		fan_speed[GPU_FAN] = pwm_to_rpm(priv->gpu_pwm, priv);
 
-- 
2.56.1

