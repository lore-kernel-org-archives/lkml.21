Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797170804;
	b=MJuPimu3AIUOrSTSmDavQlHmaoBUYKlzDAdXgI/IxrE+6xd2Xh+9qSAAhLlU40FeFtAo
	 QtkHffvgJn/PRv2cPa0w7fZm75cioaX7Lr1sENbY0TVpG+zypWB7CeG2bGcXMudOk7LXO
	 R3TYz8OMBhe7zNHt86uhPjh+YX4lVh/VpTbFk6RGO8s3vQNeRfkJQnJ+cCU59FPhHoMMH
	 nwin59yHDxOiksOi4B2iOS+jr4SvAyXmeff4iPWfJxJThUx8sb2J6f+Bj1mfFDaX8oOyE
	 F0IwVppupRS5N8vEMf7lkuwKfEbJOg/VKI2JuHa0ApAu+jodKn/rrUxltAKXclHpZkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797170804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=k75x/ajlE8W1JS3PRBAVzTQdJ/6cl97MxEH5RK6ZxHY=;
	b=JtidqnJs0ICGC0fWaUpLE0qJpOizegDwPXI4ZkXlFgM9MC0dwd5iyYl7NbAQ0QdJZSAy
	 XqxHStXVl+zhAkdi0SvUP75lBbM/5ZIxrodR4f7VLDkgG2AMJR98BGEKXmb3+9SGgv3t3
	 1POE/095Kwr3vEP/9e/EAXVS/U1O0AdPax46x2VJsNJGljV1EyNNTLiX8xmu0rdZilA5w
	 TU+O6Hu5HwrYfjC+y232dWm3HK8IPC4rDf2n8AYLobiheMI+5bHF02fSF3pdqa4URIqh7
	 SGhk1f1T6AKJq4n+GMO2Z+LRMPXPyn0KRMygypFgM5KzEK3zV2DhqclaBEWSC9aXVvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kyKmDkIH;
	arc=none smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABA5E606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 14:06:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABA5E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kyKmDkIH
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3ace304021eso20778481fa.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:06:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797170802; x=1797775602; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k75x/ajlE8W1JS3PRBAVzTQdJ/6cl97MxEH5RK6ZxHY=;
        b=kyKmDkIH6cHMzp9ZqrqLYVF2wmoviNNG8JclsRA/YxmPfBLUZZAWp5K2gdXNGh7XgR
         6hziw/WbGWKCdEIoNnVDPkUQYCfXCA2DwqkOssxOWJ/fWg0iSEHKABgRUGLhNu2y/hnj
         WkiDF61a83nvdNq7DE2Gq/cQRkR8mbb3a4qmISzXAC4haoMFZjMusoRP0kdjQMbJPv7d
         5uysS91RZeO+lCGhr2/RDIT1Un3WYeOjgnPeV0YViNc+OIIoXK54LZj2J1d84N/Xno6K
         ceJ3eJRJYEyFd+I6kxUZ+hhgSkPwTdmrpZsX65525IBcyYXoMgN85EJRVtiGaRzRNJyx
         Ae0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797170802; x=1797775602;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k75x/ajlE8W1JS3PRBAVzTQdJ/6cl97MxEH5RK6ZxHY=;
        b=uUrdHTAOL9t0cnkvi1TyB/BSGwE3ma38W8WSvW3SvGL5pNKLtoiLQ/7LlVXjuTyoIl
         uTumyEi8HN/m6MoVNcKDwTPQcZ4f9jnx+suorqJ4kCXJBjCqmLPBGQZ13MzR6NJ8MuIY
         S6muIDYs0gLmZ+lwdTBatayMWpEraUUBmspE/TZSSXYPrnPfG+gP3swc/kImWHMYn+a/
         Lt4/eNKBg1LkTVzrG3Eticaazf0QTvcxCUoZ7LWHHBQLG0ceE8mYb/TFEWuofJYoYtda
         qLB00t+jKJFbZRLKUyUD6+aHVurwvjDve7MZi1rN1Of88638mxVKQpsZmvfBoJZvRRRC
         shtA==
X-Forwarded-Encrypted: i=1; AL+hErHu1FsCMly4rcY5UgtabAW0ywUHom2aTf5SG0s/Tlb6Rp/1VHe8rmvoPY5u80e/Kn7Ti2aYoQcp5lGNepY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHF/nBo5lFgJpYi6VfhHq5ojkGnGstQkUaLAyIaIJD/MKcCStmC
	HfaCyoLQoKxHXgYyW7dOplofNoq4D+w8dWghO7SQV+sBqFFIdZRtIML8
X-Gm-Gg: AZFdTZcqZ8Ms6oh0DvMtqwhDjVN0ps6Adl9s1l/XllCtmsLC220RGe6DMDXC018GdZI
	aPPh8p8bbn1JfXJIkc8lenA3l3JfvW9Lt9jH+r5PJq+XWfQ1YAKQZt4PN3biEY9rGfP6KXrWj+u
	0h/1o2VbYSXYOFDxbj0/ZpFAFzoqbtCv8IU8llgebh7Q4GwoE8MI1KFO6nINw0L+HoqfUu4Z/Oa
	dAGCcFPe7LG56MKgApq8U5L1PbbHV93VYxbfEt0gP/ycEQoAYOd0TyP47zb5u31jxw5jZJrXBk2
	IbFGzdjgd/icnWuv4qZM2lEGgYpz4qpXiMTaNBB9nyJuv8KZjffOQ70X7fS5yT9UKPTeLfX6gfR
	uJh5uftL2WyAFESlXnZehHSsQew/O3kbStWmoAHey8K5IM0fdbJQhr30vc1DpNmegecdFPpuGey
	/nCVXHD7rjmSNIjYhSnYQYsmlN7vhADeHcm4o2LZlpcOw91EPXgYqZzlSnfDgbDvy2f1z6LBA+U
	BNa8Krd+jhmuDg1WHvPynLQe87SKqkH0rQcHFvidISs3nmXPCcyLS31LQwOzNUQX/RjHI7pg+b6
	GkAuUEfMHWWpbsSP12dzLjLRvcBxCAf0HhRqu4u8ipxxex6A
X-Received: by 2002:a05:651c:1b97:b0:3ae:25c8:dc6e with SMTP id 38308e7fff4ca-3b459c8258dmr8603051fa.10.1797170801522;
        Sun, 13 Dec 2026 06:06:41 -0800 (PST)
Received: from omarchy ([85.143.146.216])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b5bfb6bdb5sm3765081fa.35.2026.12.13.06.06.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 06:06:41 -0800 (PST)
From: Fedor Rodichev <fedorrodicev@gmail.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>
Cc: Saranya Gopal <saranya.gopal@intel.com>,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Fedor Rodichev <fedorrodicev@gmail.com>
Subject: [PATCH] ACPI: x86: s2idle: Arm GPE 0x02 for wake on ASUS TUF Gaming F17 FX707VV
Date: Sun, 13 Dec 2026 17:06:33 +0300
Message-ID: <20261213140633.7889-1-fedorrodicev@gmail.com>
X-Mailer: git-send-email 2.56.1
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

On the ASUS TUF Gaming F17 FX707VV (BIOS FX707VV.332, FADT declares
LOW_POWER_S0_IDLE and control-method PWR_BUTTON), both PNP0C09 EC
devices (H_EC and EC0) return _STA() == 0, so Linux has no active ACPI
EC instance (first_ec == NULL).

Instead, the firmware routes all Embedded Controller events through a
single shared level-triggered GPE, \_GPE._L02 -> \_SB.PC00.LPCB.ECLV()
-> LEVN() -> LGPA(), including power button (Notify(PWRB, 0x80)), lid
switch (EC0._Q80() -> Notify(LID0, 0x80)), keyboard wake, battery
(BAT0), thermal (SEN3), and UCSI (UBTC).  Neither LID0 nor PWRB nor any
other device lists GPE 0x02 in _PRW, and no ACPI 6.6 _I02 indicator
exists in the DSDT or any SSDT.

As a result, acpi_s2idle_prepare() disables GPE 0x02 on s2idle entry
and the laptop cannot wake from suspend-to-idle via the power button,
lid, or keyboard, requiring a hard power-off.

Factor out acpi_s2idle_arm_ixx_gpe() from acpi_setup_ixx_gpes() and,
when firmware does not provide any _Ixx wake indicator, fall back to a
DMI quirk table to arm GPE 0x02 on the FX707VV using the same _Ixx GPE
mechanism introduced by commits 46767b17fda3 ("ACPI: PM: s2idle: Add
_Ixx GPE wake indicator support") and 4fad962a6080 ("ACPI: s2idle:
Handle shared _Ixx GPEs without an EC").  This keeps GPE 0x02 armed for
wake during s2idle while letting acpi_x86_s2idle_check_ixx_gpes()
dispatch _L02 without causing spurious wakeups on background EC events.

Tested on an ASUS TUF Gaming F17 FX707VV (BIOS FX707VV.332) without any
ACPI SSDT override: GPE 0x02 is armed via the DMI quirk at boot, and
waking from s2idle via both the power button and the internal keyboard
now works cleanly via "ACPI _Ixx GPE 0x02 dispatched" followed by
"ACPI: PM: Wakeup after ACPI Notify sync".

The issue was diagnosed and this patch was drafted with the help of an
AI coding assistant (Gemini); I reviewed and tested the result on
hardware.

Signed-off-by: Fedor Rodichev <fedorrodicev@gmail.com>
---
 drivers/acpi/x86/s2idle.c | 69 ++++++++++++++++++++++++++++++---------
 1 file changed, 53 insertions(+), 16 deletions(-)

diff --git a/drivers/acpi/x86/s2idle.c b/drivers/acpi/x86/s2idle.c
index b79bf0fa9..45ccf48f5 100644
--- a/drivers/acpi/x86/s2idle.c
+++ b/drivers/acpi/x86/s2idle.c
@@ -25,14 +25,49 @@
 #ifdef CONFIG_SUSPEND
 
 /*
- * First GPE armed for wake via an _Ixx method, U32_MAX if none.  On
- * platforms without an ACPI-enumerated EC, this GPE plays the role of
+ * First GPE armed for wake via an _Ixx method (or DMI quirk), U32_MAX if none.
+ * On platforms without an ACPI-enumerated EC, this GPE plays the role of
  * the EC GPE in acpi_ec_dispatch_gpe().
  */
 static u32 acpi_s2idle_ixx_gpe = U32_MAX;
 
-static void acpi_setup_ixx_gpes(void)
+static const struct dmi_system_id s2idle_gpe_dmi_table[] __initconst = {
+	{
+		/*
+		 * ASUS TUF Gaming F17 FX707VV: EC events (power button, lid,
+		 * battery, UCSI) are delivered via \_GPE._L02 without an
+		 * active PNP0C09 EC, _PRW on LID0/PWRB, or an _I02 indicator.
+		 */
+		.ident = "ASUS TUF Gaming F17 FX707VV",
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "ASUSTeK COMPUTER INC."),
+			DMI_EXACT_MATCH(DMI_BOARD_NAME, "FX707VV"),
+		},
+		.driver_data = (void *)0x02UL,
+	},
+	{}
+};
+
+static bool __init acpi_s2idle_arm_ixx_gpe(unsigned int gpe)
 {
+	/*
+	 * Enable the GPE if it has a handler method because marking it
+	 * as wake-capable causes acpi_update_all_gpes() to skip it.
+	 */
+	if (ACPI_FAILURE(acpi_enable_gpe_cond(NULL, gpe, ACPI_GPE_DISPATCH_METHOD)))
+		return false;
+
+	acpi_mark_gpe_for_wake(NULL, gpe);
+	acpi_set_gpe_wake_mask(NULL, gpe, ACPI_GPE_ENABLE);
+	if (acpi_s2idle_ixx_gpe == U32_MAX)
+		acpi_s2idle_ixx_gpe = gpe;
+
+	return true;
+}
+
+static void __init acpi_setup_ixx_gpes(void)
+{
+	const struct dmi_system_id *dmi_id;
 	acpi_handle gpe_root;
 	unsigned int i;
 	char gpe_nr_str[5];
@@ -45,20 +80,22 @@ static void acpi_setup_ixx_gpes(void)
 		if (!acpi_has_method(gpe_root, gpe_nr_str))
 			continue;
 
-		/*
-		 * Enable the GPE if it has a handler method because marking it
-		 * as wake-capable causes acpi_update_all_gpes() to skip it.
-		 */
-		if (ACPI_FAILURE(acpi_enable_gpe_cond(NULL, i, ACPI_GPE_DISPATCH_METHOD)))
-			continue;
-
-		acpi_mark_gpe_for_wake(NULL, i);
-		acpi_set_gpe_wake_mask(NULL, i, ACPI_GPE_ENABLE);
-		if (acpi_s2idle_ixx_gpe == U32_MAX)
-			acpi_s2idle_ixx_gpe = i;
-
-		pm_pr_dbg("ACPI: GPE0x%02x armed for wake via %s\n", i, gpe_nr_str);
+		if (acpi_s2idle_arm_ixx_gpe(i))
+			pm_pr_dbg("ACPI: GPE0x%02x armed for wake via %s\n",
+				  i, gpe_nr_str);
 	}
+
+	if (acpi_s2idle_ixx_gpe != U32_MAX)
+		return;
+
+	dmi_id = dmi_first_match(s2idle_gpe_dmi_table);
+	if (!dmi_id)
+		return;
+
+	i = (unsigned long)dmi_id->driver_data;
+	if (acpi_s2idle_arm_ixx_gpe(i))
+		pr_info("ACPI: GPE0x%02x armed for s2idle wake via DMI quirk (%s)\n",
+			i, dmi_id->ident);
 }
 
 /*
-- 
2.56.1

