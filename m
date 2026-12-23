Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798038713;
	b=0m7+i73IJJ2bHrymK9mOt1+/NJSgPV1MO/IkOM6vMNF7KBfaH3cTiWRN9qtS2Tedtpkf
	 WHhaUAJ8u4FPJvN9TcKzHMk4xSBu/uDgL/OWWozgGZSUeLWkcqPFcmQ1iKI4qPSCov7Zv
	 3RgZmj7mDppeZZNBhsh6sZGZtpOmS7go3crlhvfaKLX9jdHrVoV3bRuIlMxAhAgi4NwgE
	 wFKWZFEEuKn3B0NZzKMZLkzd62MoUy0l+UaIJFrs1E1e3LgllV31aYuyBHspwToRZFe/4
	 gn1N8GOsT0tyyVCuRNJfnGY9Vb0xklG9ol9vl9EOA/j+H8UG4XH1FApTehxAdfSnfFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798038713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ENuQ4dBVAovi1mzl5hi75Uc80/JlH8FhhbaJIadi+yw=;
	b=hC+Z0p8NobUeyC6xfooQHeZULfep8IlqPM1eftn0SCLpxFpmcNc+sZ9RUewr1UlX1J6B
	 qZbcgo6ncRa3XLj+9UMHUWANVpA9XRZPdSx0Pd+5DxagCg/fE0hy01eWUpkNRTguPm15g
	 UP3Ujmswjf0EsgG5ii1LcRu9w/GPN+zcBhOB/s4fMnL0ndPShdu0N/koffeveHPmvVWkK
	 TI60E5znUdr1s0mb3rJGTD9judOthJK/5n6J+TIy+WLFLSsdzUbGT1FUzAxbXFNf6KaVD
	 +tQG/CpkMWfNFUvfXDqwzLFPIeBEhlt2YAEhjazLua0NxAXvR4aJDI/5BBOlvV9Iq2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NZio+qRa;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A97B2606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 15:11:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A97B2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NZio+qRa
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1c00498b961so3188953c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:11:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798038712; x=1798643512; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ENuQ4dBVAovi1mzl5hi75Uc80/JlH8FhhbaJIadi+yw=;
        b=NZio+qRa0D6GasxiefJGZDEIUoyg8UQL4dgXTEIPVDcfhDKtB//v2q9MbPbjM1DvU1
         8RPGiPbOIdbCzCb7IrTwiDxJBTIG8ofYffSNfk+wwvJyUZvaUuHpfSFoASiwHmmxCw3Q
         lMXuQTTl+cX3Q7jDKWDQjbS9LxfJacRhk7HlNsqEYoIxk3F5zBYwbDMofGHb7oOTed+F
         4IHNAhyqrGNbDG+TJ6CmkhPyADKsVIejomL6tANtr96shfScxE65ZzlV8zl3gqMxsX9E
         0hnFx9T6qphYOx8ZsqW4mmSE/t+yBHsW6vmv3HSbF+ZbJEIHMb8KM2wFLh1H1s/MtWWR
         AJLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798038712; x=1798643512;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ENuQ4dBVAovi1mzl5hi75Uc80/JlH8FhhbaJIadi+yw=;
        b=YTIyJmdhB58x/OJ4kGgOUBxhyd/mjmFw9fsH8MfTGK+kV2C+Cwmg4P069H4sZc9LO1
         nHB7dXFaP3gYWrZn5PxsbZ/CQULfI9NOWvv3JadvvRBgFzxlujG+mOW2zboefTT2FjCD
         gxjLgbmk63B+Hf30BRo21YA3ZLXUqjsD39brmWZDE62nLb1jlEYQ2MDDDD8TbXLAkwTW
         0H9/vFGO1MDBp8bEEUgT5Yn/UVg0jduxRA6OOmULoJne1E8lpgW2gzorhKk1E1KoAPmo
         Pb00uKbB3SRDkBGA4fEueCxbWFSJoy7emUeG3gfi+LNndfppxdQKDpTFyI5jVVsdwdoM
         N70w==
X-Forwarded-Encrypted: i=1; AL+hErGqu24EQzZOFVaoeF69j6P7gPYsH4Va4cksj0F1nJvIwckJK8kfhE177cUanuCu7anwDpdN359hQAEpmq4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZZP+CeK7IDxBF2eFvDLix02b/XZw0HXSBMqwtwORsPSA6vDC4
	JJrJqJidSkZn5bcn3f7yv1pOrv8+7H/sIMI4J1IOhJyohdDO2zeZiLOa
X-Gm-Gg: AZFdTZfgLiJvM1F3H/BHOsA2dwgzb3+nkiLnWCO5S0KgyE7tIaevHBooP5adfEysZkQ
	FZae8hOaWcX2h6a8uuguX0XLTwgrrc6b6diJiYX406qfI1VwvFIcMhOdGn+/NGaYVnMaYttMH6P
	benAem0tGQBcBUHtyxllsqofzycnQvXIcUDn+m/8ciPfYj6dp9ci8kK9ULB6FyYpsy1NM7tObWM
	NiNpfly8sfW2vsVG/d7vz/s5wIMuTDX29CIfjQYOdcdajja1QW3WIM6hXhamH2znrMyVTZXqzQ1
	LefzVQ28alWr+lNxU1Z28cF2Wy0wRHMgMgVcuYN3nx5id2txeygFv9T8/E2n6RVJqUHOnn+PpnE
	9gfUXNmbDkdwN8G4xKqCYS1qUORMVkvf+vzG5ax359KL+ES8kYLEO2xb4wX18F3Dj58uHcIpmHB
	xzuQ027tTwLgp5XcKZFh/YdHtt3CBka8eT4+LBYMkBXveKCaIWQ+gBER5tRZXeVSv2BK5YyTW59
	7j/ZOr2nQ0vqE4xrIMw5TAU8e2oN8SPQD0u2GaeY2zIYP7ih3TYV/sVyEe6ubx7RXjxZsKmu8GL
	DkijAICM8U0WHE7AYOeX1r5Fwmi2FmdFzp0FcToIkr8jy9Wd3TlAmY8INSsgjf3VCOc=
X-Received: by 2002:a05:7300:7309:b0:386:c4f1:bbdb with SMTP id 5a478bee46e88-38b278cfd7emr7909882eec.21.1798038711601;
        Wed, 23 Dec 2026 07:11:51 -0800 (PST)
Received: from nixos ([171.239.163.10])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm38353347eec.4.2026.12.23.07.11.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 07:11:51 -0800 (PST)
From: Bui Nguyen Nhu Quynh <kaylovefoss@gmail.com>
To: mpe@kernel.org,
	maddy@linux.ibm.com
Cc: pengpeng@iscas.ac.cn,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com
Subject: [PATCH v2] powerpc/rtas-proc: reject oversized sensor properties
Date: Wed, 23 Dec 2026 22:11:46 +0700
Message-ID: <20261223151146.12001-1-kaylovefoss@gmail.com>
X-Mailer: git-send-email 2.56.0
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

From: Pengpeng Hou <pengpeng@iscas.ac.cn>

ppc_rtas_find_all_sensors() uses the length of the rtas-sensors
property to determine how many descriptors to copy into a fixed array
of 17 entries. A longer property causes a write past the end of the
array when a user reads /proc/powerpc/rtas/sensors.

In QEMU with an 18-descriptor (144-byte) property and CONFIG_KASAN=y,
an unprivileged read triggered a global-out-of-bounds
write in ppc_rtas_sensors_show(). It is unknown whether shipping
PowerVM firmware supplies more than 17 descriptors.

Reject the property before copying any descriptors if the count
exceeds the capacity of the array.

Signed-off-by: Pengpeng Hou <pengpeng@iscas.ac.cn>
[Bui Nguyen Nhu Quynh: expand the commit message with test results]
Signed-off-by: Bui Nguyen Nhu Quynh <kaylovefoss@gmail.com>
---
Michael, as discussed in November, I'm picking up Pengpeng's April
patch. I tested on cbbddb6b08cc in QEMU as uid 65534. With the same
18 descriptors, the patched kernel logged "too many sensors reported: 18"
and the read returned "No sensors are available" without a KASAN
report. Allocating the table dynamically can be a follow-up.

Changes in v2:
  - Expand the commit message with the QEMU results. No code changes.

v1: https://lore.kernel.org/linuxppc-dev/20260401160317.88585-1-pengpeng@iscas.ac.cn/
Discussion: https://lore.kernel.org/all/5d7c5630-2834-4320-9b53-01bf8624527e@kernel.org/

 arch/powerpc/kernel/rtas-proc.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/powerpc/kernel/rtas-proc.c b/arch/powerpc/kernel/rtas-proc.c
index f38df72e64b8..97a7d76ecf77 100644
--- a/arch/powerpc/kernel/rtas-proc.c
+++ b/arch/powerpc/kernel/rtas-proc.c
@@ -437,6 +437,10 @@ static int ppc_rtas_find_all_sensors(void)
 	}
 
 	sensors.quant = len / 8;      /* int + int */
+	if (sensors.quant > ARRAY_SIZE(sensors.sensor)) {
+		pr_err("too many sensors reported: %u\n", sensors.quant);
+		return 1;
+	}
 
 	for (i=0; i<sensors.quant; i++) {
 		sensors.sensor[i].token = *utmp++;
