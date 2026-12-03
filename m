Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796301392;
	b=hqLqbBJW1Kg65qJiqPlmbJpzh9PVbHxeUI/kiQUUq6z+fkIA6RbqYlpqXhuHFKLPeAMW
	 yAE6Ua5/PZKuQf6jjHefJRuSzTQu6+b1Rs+Nxs7TBOaHNDBF/IjSHaObUOTt+GAsSYYiG
	 Oj6bZgb/9wsPV2Nq7dglhahVmxBrPV5IdvxutHNMd01iWynB8vGBzRuqfrfjt4cAojEiT
	 9fxRHhHMxFeqKievrhgoSx9ij0GOalz9pjFU2QP0QMqz4sZIdDEYkexGqUZaVRo1J912R
	 eaMD074P2aTLPYCgbR6RxAGUoYz8oxARfhkwWfoT2PD9d1otn3CSBNyTRV2gYLPlyhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=anrsQdXYlfpHh3uRU2Y1pDUdLSX8M+sGWFp31DHrAvw=;
	b=zrnBZoy4qvVoAT4u8RuD66IGMcLfth584sQrIptOcZSnL5uuSMiRaXufqNv/7F6zR9Uv
	 NCyuACwysYBJKP9gGYv4Ots7wzqTWcxyKAp3z7dhQWM5csSZmu125PUhmE6Pg/Bx9dK65
	 rBunThsZRSMPxGhS91O84UFQOti/BYM0kohX2+1vR5tJmKYofj0mlAnFbQOm2iA7S3syJ
	 LGhilGNFT6s1O47/23/Rof7kyKj/kap36QymmD+eEdbaPMJ4/wFbV6UF9Kdg94zdwreHc
	 niyBx+ImkvbjKhk2EHqtMTQrG5sDAxHdPqooVhvRC/AZXSsovDbni1WjUD2VB0NxLng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mUQF0var;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D8F7606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:36:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D8F7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mUQF0var
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f06ff94acfso71799535ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:36:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796301391; x=1796906191; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=anrsQdXYlfpHh3uRU2Y1pDUdLSX8M+sGWFp31DHrAvw=;
        b=mUQF0varVZktJjP6JFVq+TTZIlXS7S7QB8uBXUf0vTiInH3WHVfe5vYma88M5ao5To
         AvzKaKIx+byo4DHveU1psFS7kIVbrwa74W9VZW0uRHuvVMEach2pXSTpqNCIXOyeWTkq
         PsV0Tuy1srSk7W/sMLuzRsQ+Qw6tsWOiwwHTfDbIjR38pUNC6HIv+AMq4QKvO/4j0MIK
         KXOr9SBu9b3nk0dfGbg7XR/fMDaV4rjCquvYXUNJYyY9FIWUGo8wV1YfY2NssSBjhawy
         9fnY7DNGJBcHIPrnKU6b36Lluq+Q2LqFroMmPYapvUZNAiK4LuCPzCkvY1j2XAsANh9w
         C22A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796301391; x=1796906191;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=anrsQdXYlfpHh3uRU2Y1pDUdLSX8M+sGWFp31DHrAvw=;
        b=gg8Utmf0m92LVMuqPbfc6FHHo74Ya5uD0wuIz6E3hnlHmUQUBf+kobCWTSu6tWoXOv
         7vM8bjBPenTZzntf7a6co7dnYsoH1hiwc8p03GFmSc5n91mhrZzk9T23gVGsbTlypk3d
         OYhqL9nUzGviuA3Q5WjxSGOuO+2qY2WSTS3LXflyXc4TIfdtFdhBd3dBE5DQ/pdxK4e+
         C299rlSep5IaVMXpIlLpvYN2yoMtNx3lD+qIFlOawfzxVT/mBVYBmRmvXK2Be316ttOy
         GwWnm6z6QwtFi6yxyK6wA4Mhl0v4zz0YmTlfhfpIMJgXk99O+WfzlvAGIXpwM1LYVd1J
         n2FA==
X-Forwarded-Encrypted: i=1; AL+hErGlFp/IVJ5mHtTYYKg/YWQe389hdwoAZn9v7/hb4moaSVoVrpdils/wWN56ZVVsHZUDydBIq44QbH0tSw4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8YuNTFMD9AUsN2F3Sl7h452pJt5W+qitwMw+k5bEXlYt45R7lr
	vrUyNvn9Ab663Kx1cOUfNemSxkTWqINJXAK6RBy7AHyytJBcDpYsvIoy+e8aKiiYqs4=
X-Gm-Gg: AZFdTZduzuhVW+t7ffazJdsye0YPLWx2cbDp+ykX8HtPgpq659mh5dP27TQgC1th0lW
	f18TBAeTFIIBLvGnRB36A4HCHhPl8T5M23lX6eP5uNfePAD2wv3+ke3XHzEQWiTtkFa1PL+YT0i
	tP/KmgjRDwA0FqqaTqY5l2MojBPVVob2/jO2zRoqvjOSi9u5N7+6SXnikc1oiOQVa7kdlEh2gMV
	0i163EJD1wzQNs7GuDQEnI21FMwprbSVHkEO0q8FfPmfeu7lwG1ZNSXspUT7QlwJ6CidchidkHQ
	wwhuc1etarui7vEc7Em/ooHhUaEDn8Q6NXcNw+LQaVDZC24l+JCrlNpGAgqmal+ACXTYPC4A+Ki
	0yWFED1R9xp05Xa0nFGwLuuufl/xRcloMc/GPb6jmNb2BdfL8PNdo1Ufi9L8HLf/rgWCRiNVjDm
	uT9uxij3FJrEOBVdPBJN6glfcSXjHb6qxOVhFtF34ySooNQFVInt3au1H2WdVf44zbJaoWBzflc
	3WM+M50cnrX7M6ECpdQ1uTKlxb5DJsQ5J0gMSLOzjN0sSjEYh4S7f4YH94k8HPcSSGfO648ftbn
	IybZAd6R4K21ernC28he9VZPyCp+NO8cM0Q55y+QIFvxUtTODs/fOUXN26P3
X-Received: by 2002:a17:902:d54f:b0:2ed:21fb:e762 with SMTP id d9443c01a7336-2f03f118afdmr414305785ad.12.1796301390640;
        Thu, 03 Dec 2026 04:36:30 -0800 (PST)
Received: from HakuH1.localdomain ([113.161.179.122])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03ee84285sm216519685ad.3.2026.12.03.04.36.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:36:30 -0800 (PST)
From: kagaminehaku <blomaway@gmail.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>
Cc: Len Brown <lenb@kernel.org>,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kagaminehaku <blomaway@gmail.com>
Subject: [PATCH] ACPI: resource: Add IRQ1 override quirk for MECHREVO Jiaolong15 GM5RGEE
Date: Thu,  3 Dec 2026 19:36:07 +0700
Message-ID: <20261203123607.10945-1-blomaway@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The MECHREVO Jiaolong15 Series (board name GM5RGEE, AMD Ryzen 5 6600H)
has a DSDT that describes the keyboard IRQ1 as Edge, ActiveLow, Shared.
Since the kernel skips the IRQ1 override on AMD Zen, this setting is
used as-is and the built-in keyboard does not work: atkbd reports
"Failed to deactivate keyboard" / "Failed to enable keyboard" and IRQ1
receives no interrupts.

Add the laptop to irq1_edge_low_force_override, like the similar
MECHREVO Jiaolong17KS and Infinity E15-5A305-1M (GM5RGEE0016COM)
boards. The sys_vendor match keeps the plain "GM5RGEE" substring from
matching other GM5RGEE-based boards.

Tested with a patched DSDT (IRQ1 changed to Edge, ActiveHigh) loaded via
ACPI table upgrade, which makes the internal keyboard work.

DMI info:
  sys_vendor:    MECHREVO
  product_name:  Jiaolong15 Series GM5RGEE
  board_name:    GM5RGEE
  bios_version:  N.1.21MRO18

Signed-off-by: kagaminehaku <blomaway@gmail.com>
---
 drivers/acpi/resource.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/acpi/resource.c b/drivers/acpi/resource.c
index 56df4599d..750571951 100644
--- a/drivers/acpi/resource.c
+++ b/drivers/acpi/resource.c
@@ -640,6 +640,13 @@ static const struct dmi_system_id irq1_edge_low_force_override[] = {
 			DMI_MATCH(DMI_BOARD_NAME, "GM5RGEE0016COM"),
 		},
 	},
+	{
+		/* MECHREVO Jiaolong15 Series GM5RGEE */
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "MECHREVO"),
+			DMI_MATCH(DMI_BOARD_NAME, "GM5RGEE"),
+		},
+	},
 	{
 		/* Lunnen Ground 15 / AMD Ryzen 5 5500U */
 		.matches = {
-- 
2.43.0

