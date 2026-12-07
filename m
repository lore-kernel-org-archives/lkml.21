Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662262;
	b=z2J1LtslZa42qvFz7wNW0iXlkrGBhHUbO3ODpabnujF8T6ZzNua5pXZlg7XqlkQq3J2M
	 6tREPx09OC48NZzfIjFY/0XC/bnwiPy7mtjpR1ivEYc8kxRfsBEAqn332dyhoi7AK7TAV
	 7Jlo96mNVxhMYG/Qyk4gc9KAmMSp5y9gpw8mOFrHTZuC1i77JztRCK3flAKlDE8IqWOGh
	 SladeXylINSXEwsu66P62kGtQKpoUYPv8xYhITgjoTxnBaIBWsbcJeJcxotSvdy2rvY1c
	 +SEqFMioDVKUFOSn0Jo+Fof+RDiNOfoyA3zl1jp16t8hUzqNUUR2I+RzsXT1ce9aRwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Iyz4BybIISGGrGeCMekCyH22Stb4t1Owt39C7OGEmEQ=;
	b=EmySkxhRteMulTU3AonjH8xTpjKpKEkbJC/Z8zGc1f/uy+9R6wafYDdB316yLPjtmI6s
	 Ad0tUkPBGMyeK3HqWxzGjloImitdpVZDPZF42/2RDNdLRaybW1IaHVoHEwzg2bXRrY4ga
	 P9ra0ucHdlJ6Jfnfx4wJHVmk9oxuaAyYifo/BLLPBmZKlw50x3L5I3XIyCCXQEpYPqQKU
	 mbfOElLdabS/Ud7xytndhO6OdFPeZkh7hh1CFuoqO/ticA8/XzV6arbiwZlNuUuJj/ics
	 OcMoP9uGawy0Y9uptZy4pW/uwKDPzF5t41QXgs1uSQ6LDXiUM0jJKSSB4Ixf9BM8J1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dJgseK7Y;
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D047E606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:51:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D047E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dJgseK7Y
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c3a2facce9so624575e87.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:51:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662260; x=1797267060; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Iyz4BybIISGGrGeCMekCyH22Stb4t1Owt39C7OGEmEQ=;
        b=dJgseK7YPtUcI4GHTRlr9HWG1xiD8oogdnQf5tFp0YpgEeQ3nhYVyLM4wVzA95adK8
         bLFVmpnZt2I3Imeg5Y2LBV5XhMuFb3iwS6xkk4G5wUkPcxpUKsS2m+CE0a7H2mSIje3O
         6U1IqfMGKBYvc0mevNIQILjL42UCUop0ndht//jij23yRsCW7Jg+hm0IzPmSEvi3co2/
         vdZIqgsm48ydyf4jAmjr1WyoULq2OWO3CGdPW6sf0fr57wrC6yIdagrvMqNFlwYqnXYe
         KH3ZeJ4I1FiyvfRBsja/x5Za//9rzPf+XAFfNPeK4yLyw+zCIlp5GtU8RFJYCKKCTHJH
         qNKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662260; x=1797267060;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Iyz4BybIISGGrGeCMekCyH22Stb4t1Owt39C7OGEmEQ=;
        b=y/0AaqTrkHbB3GUEuQ1fvCa8/VZNTKahxM5GkF93Zncsf83/Qv/j7QUlxu3EEc7pIE
         Ghk6fq2g9Jkm7iBgEiT7bCyUs+trdu42ydI8kmJS59v67XG7RykYeHuWVSgmdmlAAsKN
         ZEW9OpHRswb279WKBOIrUnaL1b5atVObWTx8iSxcRWgZNsE0ItfpakgWVieNAF4ZQaQG
         j5Nr6Avg2tGVGWsQcP4pEt1t/eSRdcq2026DPTlmVFWgKBnbzQvX3jVO1WFQSiRkthHB
         BxrNj+YwFGYPnvNrNCXECTPpm6gh2+obGFgn7bFohmDlJX8gtuWfzJ2JYTWWl5f/o7PG
         JUaA==
X-Forwarded-Encrypted: i=1; AL+hErEygED5o9yHOV881Q3ApBekZRzQbGxf+tzu4J1rY9QUl/nHJmVq7T+EifnPp+7oCsoV1olbcxpBEhXDMyI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGc53BDjrhqOVtqyE0FTt0DXRoTpLQls7TAbgzwzBDuTniuuV3d
	x4wsnWqGg0yhx4OtryXvlLDO9uaryWWgn8bN+m15mmUD2n50jCvbeqXOOXTbGxZzMYM=
X-Gm-Gg: AZFdTZdXHm0Dd8w5j1gxodQYb8Lg8dk4YzywZLaltj9WF3Evh5wOJjFClDE90X/5RRR
	biVUVZ/DYbGX7iNHnalOmvBNRZOyQhKEvyCj1IVAEpIhpICJHwRmXBIvFjiemDuwuBblJOCRzab
	0MkiBevDOSOPxV+51NcOiSsKzhUHbCh/5L66Tuve9FMFa+U8r96iSGJw+7otxKr+O6TdgJIC1lR
	og8/zKv9dICROyX189sqbr8GLl8NRmeFlH3n2YMa86U+WOPPRfZ7O64jAlBmjHnR1VxOzUw7Mvm
	9SAAH60IEJCNT3sGo24P8DAtcJ9/Hvb+7YJPpqVR3rD3Lq3rkF7CNHN2e+jAU13owNvaNNkH8k4
	qJ1qpoFgH95LuEa8CBrCCzmq9eNWyRQZkxpAZORm4LjHsPPeEnFHJO+LWgk119Ej+/LADUlKNQ+
	1mPh6KcZC+aWqFEmMWKI4qHtkv1zdergD+CjZ6z5rwjILN2ddymV7WD7L12Ip9eTt+0Lhi3Eraa
	IWRB6D+bH5MmbcH49GhCGjJaZocLOl71wf7omM55mvKGDGUBr2mYkdVSqnMR06rO5HJIRxQCtRs
	plJILNBAqV+3KJCqZA==
X-Received: by 2002:a05:6512:4017:b0:5c3:a4ef:df25 with SMTP id 2adb3069b0e04-5c3a4efe30cmr582756e87.32.1796662259720;
        Mon, 07 Dec 2026 08:50:59 -0800 (PST)
Received: from glass ([81.25.57.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa9cc3sm3034081e87.78.2026.12.07.08.50.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:50:58 -0800 (PST)
From: Andrey Starostin <ndrstrstn@gmail.com>
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
Cc: Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
	Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Andrey Starostin <ndrstrstn@gmail.com>
Subject: [PATCH RESEND] ASoC: amd: yc: Add DMI entry for Acer Extensa 215-23
Date: Mon,  7 Dec 2026 19:50:42 +0300
Message-ID: <20261207165042.19853-1-ndrstrstn@gmail.com>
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

The Acer Extensa 215-23 has an internal digital microphone connected to
the AMD ACP6x audio coprocessor, but its BIOS does not expose the DMIC
through ACPI (_WOV / AcpDmicConnected). acp6x_probe() therefore falls
back to the DMI quirk table, finds no match and returns -ENODEV, so no
DMIC sound card is created and the internal microphone is unusable.

Add a DMI entry for this model.

Assisted-by: LLM
Signed-off-by: Andrey Starostin <ndrstrstn@gmail.com>
---
This was applied to broonie/sound.git for-7.3 on 2026-09-15 as commit
581289734a6d ("ASoC: amd: yc: Add DMI entry for Acer Extensa 215-23"),
but it is not in the current for-7.3 history, linux-next or mainline,
so it seems to have been dropped when the branch was rebuilt. I'm not
aware of any report against it. Resending unchanged, rebased on current
mainline.

Link: https://patch.msgid.link/20260914131610.46732-1-ndrstrstn@gmail.com

Tested on the affected machine, running 7.2.3 and 7.3.6 with this change
built as an out-of-tree module. Before: writing to the driver's "bind"
attribute for acp_yc_mach.0 fails with -ENODEV and no DMIC card exists.
After: "acp_yc_mach acp_yc_mach.0: Enabling ACP DMIC support via DMI", a
card "acp6x" with "DMIC capture dmic-hifi-0" appears, and
arecord/PipeWire capture live audio from the internal microphone.
Speaker output via the HDA codec is unaffected.

DMI strings of the machine:
  sys_vendor:      Acer
  product_name:    Extensa 215-23
  product_version: V1.18
  board_vendor:    MDC
  board_name:      HerbagEX_MDU
  bios_version:    V1.18 (06/18/2024)

Per Documentation/process/generated-content.rst: the diagnosis (HDA pin
defaults, acp6x_probe() failure path) and this patch were produced with
the help of an AI coding assistant (Claude); the change was reviewed and
tested by me on the hardware.

 sound/soc/amd/yc/acp6x-mach.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/soc/amd/yc/acp6x-mach.c b/sound/soc/amd/yc/acp6x-mach.c
index 505d481173ce..8a602726a13c 100644
--- a/sound/soc/amd/yc/acp6x-mach.c
+++ b/sound/soc/amd/yc/acp6x-mach.c
@@ -52,6 +52,13 @@ static const struct dmi_system_id yc_acp_quirk_table[] = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "Aspire AG14-22P"),
 		}
 	},
+	{
+		.driver_data = &acp6x_card,
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Extensa 215-23"),
+		}
+	},
 	{
 		.driver_data = &acp6x_card,
 		.matches = {
-- 
2.56.1

