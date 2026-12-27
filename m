Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798391203;
	b=0m/U/DOEYn+Nh/szmX9AQtuRa29Y+eoO87IKtphDLytTOiyUM047tBgF2oYv58XQqjmo
	 OkzGpXFLLBHVc6/hJngtM9qgf5+4Wkst9122r+WH0udsryDAtp92NlnVtG6fPBdl+xPtg
	 ADfZXjKdGvBidHYc2YcPp/CgpfdAbLY1HDZMsXr/xmUsL/PyALLtoZrkgr2ybory1hKOD
	 TsjBPVHmM3t+CGAK1b/H6bBCMTxnA8BM0Tq1puX3iBtVMahQ5B7LvTvU+QaZ1gpCgyNh7
	 y6X3IW4j/tpepPUt+qGmDG9MIqwTkQ7XLXei8APiJrijVk+zYG6iknhw2hrfpbJ1xrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798391203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GqbXOIja7WimaN3BF/pkysILc6DbcjcrIFdjR8Uo/r0=;
	b=GN4h/YQ2UKrs6l1W0RR9y0GPQcoCeHaRB2KLI0Jd55S1QzAOAMVL/A58VCzNVIO0t0ES
	 7R1WzetWVFqsJsNOOI9zMkYWETdF/6KB9sOVfFSh8LF6Z0kMbPmIG7gOoTKqZW0YMa//j
	 qFhun0cxVL4fIH+c9ga50Zb7Du1P/st9lSTclCC/OUThbppKIe7/zYg8n+PWM7mfrnV+G
	 At6XR9naguCJe5A9sOkTzhfRTG0Hzai0t8uSyrELFxWAoX5wlOM9GOiUyF4DSu4dfOz6d
	 ERj1S4/k1uZLjOoDOkrV0ehTHXPe+fjQWZNeksjo7VAj/EAsWTOUoydsqvbk4qR+lAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UStVa1R6;
	arc=none smtp.remote-ip=74.125.225.137
Received: from mail-wm2-f9.google.com (mail-wm2-f9.google.com [74.125.225.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45A15606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 17:06:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45A15606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UStVa1R6
Received: by mail-wm2-f9.google.com with SMTP id 5b1f17b1804b1-4bf2c07f124so6986905e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 09:06:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798391202; x=1798996002; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GqbXOIja7WimaN3BF/pkysILc6DbcjcrIFdjR8Uo/r0=;
        b=UStVa1R6jhqUL4L0TqLdeG0qlJRDipxJkiJVsQgGPmHsAzMohM9xPvI13++Zraknzl
         +p6IXYd3udm339awGiQsr22wxZDbyl1jZ0OVFdcQu6Ccn7oNrxZpFRu2n9e1Tn7PCmL1
         f3MW4W5pnRhSaewjhcczQVgTWHueCbwjE6KTK8lOwIJ+M8gLtgwlskRnNLiR6lnRnwaZ
         BRNqSPo3C67Q5n05NVnrCI23ZjDD9Niflaav3v2RS3d9NNmHirpxMncvK8eZVTDhYGCj
         KrPSZktlMsdciGsYKSqDBqT8n+mArXR0AxiXpuJbNG2CPaS4UUBm3uCV0XvQS7r+Ekh/
         2WOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798391202; x=1798996002;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GqbXOIja7WimaN3BF/pkysILc6DbcjcrIFdjR8Uo/r0=;
        b=Xh7XinnDAur/a2jQIDQ4U5kZWiR5PGcM9ECNxh5uicr7p00kUaKJ4u45lUkQ4pV3Gp
         +VRbcUctaxoh3D7p6iJ1k/ycxVG1uTsxrd/sgHkPNbfCM5GkkMYZVk98DqRF2da48+Qw
         xgpEtNQPxZXS20xddCK0ZS4AV5AL5qptY0qCHjVo+BA2zpIhOuCa0kWKo4VU15LEufqs
         PqfKyQEh90ZnTGmFgBj7XGygx70l/mwavgTRD9gtRYoAQ3MYPDkfBfA1C5OvT71PEXrp
         vErJhd0K+gcUtDbqtEdtc0EUM+DQbQPslvm31B9Y1JwaH7qM8Bq89zXXx13V+MsrloSi
         SsLg==
X-Forwarded-Encrypted: i=1; AL+hErEUGBGiB6GSQ+QQBt45AAWTRqkc1KHAiNpg+vjSvc5sUa1LcENAEA/DFs/uDrvkGHW4OMKGxqgQGDRTnic=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXQ4g3jhmv/7eTve1TfnuzG+2p2mONu1xcT3NjUl/A4pETTZz1
	aq6RPLu6hl8voaksEcCRAKulo/ftrz2KS4bq4FOxCdMcbCR4TJopaNJCU189xaJkYzuv4w==
X-Gm-Gg: AZFdTZcUi1zMt0sTCxtuGUJ7dnXwS7U+Pah3iznmODQgqVSLdKPn8y+XAIYI9mSwd+P
	jamTnBL/Co5vGPIVKZr9ZtxAaX2y9p7NBkA8Er3iZ34j7CT2/zC+ZF+te8Uq7a3ThgGN/RarpXF
	MstnRgmvMVHJIASwbEFhHmybuOJlZ6mydV0XVbOB3FpGXxYfFO3tWffH5XDeWkvxryigISqSpx0
	6Ww8aG0MHCwkqqhf31r1DXrp8AVsVtscdjoNJ26rckcJCd59XzBb79vXoh3DEyQU3Ct1V+wR0BT
	xC8VQEYcjPXjMiCgStcWQyNHjX5hpEeaqRv4+S93AkgdKg9WgyjhRL9/91KX/EutVKdJQG7EEb8
	y1k/d5Ayx/CsMxFUssOZzzvgmlOSlA0KbHPAYFq626VdWiF88FVB6PrWbqpWM2KokXcPB5UKhLa
	gTym5ig/W+/5bxYn6GLltNt8NT+NcLYa301SzhCdDbwGYLR1YPm5rBZlTXxrmKOMTKRTyBfXZdu
	OBYv1MSLQ4GIyjE9+9P+GrJD7PPUXkwC0WTzcmNkBEPuSNH8KXE0C06LRyftDCJQxa1iMth7WSH
	xvewEwdTBqMzy/nbwBctkVFptmPTJd9jJ/XKI0NHznYoMBioHw07fXHhIBQITqlmEUfZtTs5g+o
	Oz70ghgQQVWkdSF5Mbsfr94Yuzc7F4SUqs4k=
X-Received: by 2002:a05:6000:29da:b0:4ac:4592:19ab with SMTP id ffacd0b85a97d-4effbcc91b6mr19629882f8f.18.1798391201482;
        Sun, 27 Dec 2026 09:06:41 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef7e07b22fsm54788123f8f.44.2026.12.27.09.06.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:06:41 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: heikki.krogerus@linux.intel.com,
	gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexander Grec <alex092lap@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] usb: typec: ucsi: acpi: Add quirk for Lenovo Legion 5 Pro 16IAH7H
Date: Sun, 27 Dec 2026 19:06:38 +0200
Message-ID: <20261227170638.2888458-1-alex092lap@gmail.com>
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

On the Lenovo Legion 5 Pro 16IAH7H (82RF, BIOS J2CN61WW) the read
function of the UCSI _DSM copies only MESSAGE_IN and CCI from the
embedded controller to the mailbox. Nothing in the ACPI tables writes the
VERSION field, so it reads zero, ucsi_register() returns -ENODEV and none
of the three Type-C ports is registered.

Reuse the zero version workaround of the Acer Nitro ANV15-41, which
assumes UCSI 1.2. With it all three ports register, and the port with a
USB PD charger reports the partner and a contract of 3.25 A. The firmware
does not support GET_PDOS, so the voltages stay unknown.

Match the product name, because the board name LNVNB161216 does not look
specific to this model.

Tested on this laptop with a 7.3.9 distribution kernel and the ucsi_acpi
module of v7.3.9 with this change: unplugging and replugging the charger
is reported, and a phone in each of the other two ports gets a USB PD
contract and enumerates. Suspend and resume were not tested.

Found, written and tested with an AI coding assistant (Claude), which read
the ACPI tables with iasl.

Fixes: c1b0bc2dabfa ("usb: typec: Add support for UCSI interface")
Cc: stable@vger.kernel.org
Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
Signed-off-by: Alexander Grec <alex092lap@gmail.com>
---

Notes:
    This uses ucsi_acer_ops, which the pending series "Zero version quirk for Lenovo
    ThinkPad T14 Gen 2a" renames to ucsi_zero_version_ops. I can resend after it is
    applied.
    
    Seen once: when the phone was plugged into port 2, GET_CONNECTOR_STATUS for port 1
    changed the power direction to source, although the charger there still ran the
    laptop. It stayed like that until the charger was replugged. The ACPI adapter kept
    the right state. The value comes from the firmware's reply.

 drivers/usb/typec/ucsi/ucsi_acpi.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/usb/typec/ucsi/ucsi_acpi.c b/drivers/usb/typec/ucsi/ucsi_acpi.c
index e685b65d06ab..2070375b8cff 100644
--- a/drivers/usb/typec/ucsi/ucsi_acpi.c
+++ b/drivers/usb/typec/ucsi/ucsi_acpi.c
@@ -271,6 +271,14 @@ static const struct dmi_system_id ucsi_acpi_quirks[] = {
 		},
 		.driver_data = (void *)&ucsi_hp_ops,
 	},
+	{
+		/* Lenovo Legion 5 Pro 16IAH7H */
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "82RF"),
+		},
+		.driver_data = (void *)&ucsi_acer_ops,
+	},
 	{
 		.matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "LG Electronics"),

base-commit: 190437dbf86ed6ae20b8d57d45f9c559c49abfe9
-- 
2.56.1

