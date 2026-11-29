Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980248;
	b=Nf9gDoLdOPUpYbiGkjxenhs0y0afL9/sNEDjRYQ5kWU+K7A0hdE5d0cdg0AeVBKkxFsJ
	 ObA9BUfIsoPWMD6mutFosqMexWzOxXSW75ajk4P97YqUaOcntlWkTAhHoA4tmxjtyFzu1
	 FjjxC56X/ysOVNw6ngizFj5A0tvkk+y/I68gSQBsUjQbbSSmRSY5mHHWXWSKWXTvN4ApT
	 yMHgkcyeLViNd+VIw+TKNMdLQk20j7ttYrA3qCyBQkSIqtMzJE4Q+jbAZyzLURLrrDxZC
	 DazmW/m6kTE5NfSVk7zJk7hJYfJJP8Jdz9YnJweDFD3V2MguuAUodpaU/NYn4e5X8oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2DCuO+1qerjSeWIF08fO95k7chrTh32dlJA9d9fnq7Y=;
	b=GmXJD/OcEVOWsKVNhlAUhFUYKfL6g1kEhlTls7O54b+cxMIFYQ/KRAFz7xX/ZqklK+JJ
	 Rt33MyZYiNPcZHyuM4/AQLt8/ohJT3woINDIze3/p+3y/RyxJ7ztbHvKq9R4ua0ObGZ8+
	 yUofHKpSO98sS7G0200bnnnJsQlk9BCGSlA5FIzmfwcU053Xp23Q8bQcBYWbo0RIfTeqx
	 4D9/xN6CoO2Bb6xtfkkm9z3VssiLT5mhmM1YqT+5jIBiP0B3Pv8v67uZC6qc/z5LapuXk
	 PdzKbFWkw1mQTG2/H+EAmeXWtRMgWUIviuvB05tYIUPKHxk9CrSHTo7WKdEMFtWh1JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rizvi.nu;
	spf=pass smtp.mailfrom=rizvi.nu;
	dkim=pass header.d=rizvi-nu.20260707.gappssmtp.com header.i=@rizvi-nu.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="oUGRl/TW";
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4697606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 19:24:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4697606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rizvi.nu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rizvi.nu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rizvi-nu.20260707.gappssmtp.com header.i=@rizvi-nu.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=oUGRl/TW
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55b8cd4e2abso100582161cf.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 11:24:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rizvi-nu.20260707.gappssmtp.com; s=20260707; t=1795980246; x=1796585046; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2DCuO+1qerjSeWIF08fO95k7chrTh32dlJA9d9fnq7Y=;
        b=oUGRl/TW7NwRVoQA1vUKASsNBfedIJxRv1GqJ+A7uItvGe2CDYUtkM0vdW++xaK0su
         GVr4k0o+1Ctlbq1SZc9VgHzuUjkL0M276lOd83HW8fBw8exvrHYjO4EbQApehpRVAavL
         F2YsjAqXOxLA/pCIzSE6E3E4XqxNDBlk4577YPWUoiP+Jo1jt2TT2WlFe9lkHjak76SD
         YxBvWEvAKLYLAFUx8r5TzthGaCfvqhkjxez2BFCfmusnV3onWrZapCSSJcmIn8fMbs/d
         MER8S4XGvJJqgh9+Ku4t5FbehFl+4FmhQStPhOcP+Njg3U8EI826CKzxUtDqCUYy0CVO
         3GlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980246; x=1796585046;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2DCuO+1qerjSeWIF08fO95k7chrTh32dlJA9d9fnq7Y=;
        b=0GJa/6Wy/r2uccA6G2XdrAVqTLYT5DBPx8sVqcPuIWog2hq5gilGC5ka3OWuhFj3Fe
         LsMMudfGWkSPBoXamoHzx8VZrzl3QU3NVCr/7wrw1Vkux5xntrgBil9jNtKpcNLqGRoq
         OKNIK+Uucp0OqBPD6ThoWlp41LFLAcZYUckB8hZvOAcH0QnbMdQSWvKdGV+B/Rq2K3ZG
         O1UYpsE8DZGXvHLZRPOCtgCWnrY/B+PdA6oOhh7XjyEeIf+mEHpkkj+uaKovSWL6G+EN
         iZAuxNFUvG+tn7/7TlBgNoKbSYDurmXFuQmrwjwpVX3rRGp1s4MCF4MpAEWT/F3ztc8G
         jMIA==
X-Forwarded-Encrypted: i=1; AL+hErHsmuMJMAAC6p3nQII6jUmywcz1UsiUaEYYDZk5Et6M8UYTmMtc38KgsVM3nWLmEa7DqSdCKM7bfGrzlZ0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/dV09M6EcBmtEHXdtBhJzBxZj56y6cOX9esSp5O8Xny5N39QIF
	ZA+67iZ3fry2IjY0ZTpMRDKoxVKeom7qQuS2YAW2ey06RhsV++dB3qUIdwyTqbThpBLAPog6AVZ
	q/YX5cAs=
X-Gm-Gg: AZFdTZeuD0LjFBR5h2RsrhYZPFoNSz4sJ6qo/eqY7p8/Zz0Kx2FOXwZgXRSIvy5atId
	igJMa5tHtjSpuPneIs9yqbJJPt3uEJXUVv2RvWpVI7m4x/PcCCOXKwXWuswmplkT4uybRyS0507
	EKth/Ua90medVsgJAJn/3hhxZttBh9dCd0/BCV7wqJnwF9VaUZnQ/rx0ODX3Dk5UImR04KyaeKy
	BJ4Tnmrq68hKWdNp9v+gz6aCoenNyOe4Q1srLYYwekKvmTGTfoM1RYwmjxMjYgvaztYt1rPN7cJ
	uDq7Qxe1Gt8cdVLXAYkj5oept/a2OmXE2jpWbqT08x1rOovTZuovY2aXC+dDc6MODehxNgD1jQd
	2CHtHxRTduZ8moW+R2hMlM4aoh9sUbRGsuXcfnMOCRYGRVQw8hGGU3PTJYpUD9D+myhsjsaHvrP
	vc5Qgv5e2VNvKork4MNrHJLyyXslADulReIIhmfA2NcbL0maHDqet9/dY86dakWVA6iSXSMJK7X
	NDaZ2G3doBzQFw4brnS5k6Y4Vx7uTy9HG6XDpn0Gs7vhaSe8DUiuK6dVpd4fFrvx1pVVW3XKdBa
	jfUt4LGkvVNDzdKd5kN4zEGVN71Q8BpxW9R8NnZGCalJauMgkx8IvOJBRVeX8w==
X-Received: by 2002:ac8:5a0a:0:b0:55c:7541:8db1 with SMTP id d75a77b69052e-55d76aa5cf0mr549195351cf.32.1795980246635;
        Sun, 29 Nov 2026 11:24:06 -0800 (PST)
Received: from localhost (pool-100-38-3-176.nycmny.fios.verizon.net. [100.38.3.176])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7c654585sm256556721cf.5.2026.11.29.11.24.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:24:06 -0800 (PST)
From: Shan Rizvi <shan@rizvi.nu>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] platform/x86: hp-wmi: Ignore Dynamic SAR event (0x24)
Date: Sun, 29 Nov 2026 14:24:05 -0500
Message-ID: <20261129192405.1658129-1-shan@rizvi.nu>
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

On the HP OmniBook X Flip Laptop 16-cc0xxx (board HP 8EA2, BIOS Insyde
F.07), hp-wmi floods the kernel log during normal operation with over a
thousand messages per boot such as:

  hp_wmi: Unknown event_id - 36 - 0x4
  hp_wmi: Unknown event_id - 36 - 0x3
  hp_wmi: Unknown event_id - 36 - 0x2
  hp_wmi: Unknown event_id - 36 - 0x0
  hp_wmi: Unknown event_id - 36 - 0x8

Disassembling the ACPI DSDT shows EC query _Q80 invokes WPMF() and
DSAR(), and DSAR() notifies WMID via WMID.GWET(0x24, RDMB(0x3D))
whenever the EC updates the device posture / Dynamic SAR state (values
0x0..0x5 and 0x8, also consumed by WLAN.RWSI and WFTE.WMDE/MTKW for
Wi-Fi RF power backoff).

Add HPWMI_DYNAMIC_SAR (0x24) to enum hp_wmi_event_ids and ignore it in
hp_wmi_notify(), matching the other informational firmware events such
as HPWMI_PROXIMITY_SENSOR and HPWMI_SMART_EXPERIENCE_APP.

Tested on HP OmniBook X Flip Laptop 16-cc0xxx (board HP 8EA2, BIOS
Insyde F.07, kernel 7.2.15): live 0x24 posture/SAR events are handled
silently and no longer flood the kernel log with "Unknown event_id - 36".

This patch was prepared with an AI coding assistant (Google Antigravity),
which helped analyze the disassembled ACPI DSDT, draft the patch and
changelog, and write the module test script. I reviewed the change and
ran the live hardware tests on my laptop.

Signed-off-by: Shan Rizvi <shan@rizvi.nu>
---
 drivers/platform/x86/hp/hp-wmi.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -410,6 +410,7 @@ enum hp_wmi_event_ids {
 	HPWMI_FN_P_HOTKEY		= 0x1B,
 	HPWMI_OMEN_KEY			= 0x1D,
 	HPWMI_SMART_EXPERIENCE_APP	= 0x21,
+	HPWMI_DYNAMIC_SAR		= 0x24,
 };
 
 /*
@@ -1735,6 +1736,8 @@ static void hp_wmi_notify(union acpi_obj
 		break;
 	case HPWMI_SMART_EXPERIENCE_APP:
 		break;
+	case HPWMI_DYNAMIC_SAR:
+		break;
 	default:
 		pr_info("Unknown event_id - %d - 0x%x\n", event_id, event_data);
 		break;
-- 
2.52.0
