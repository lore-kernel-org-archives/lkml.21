Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197376;
	b=CwLYABQKoK84fLoJJx334oAdmJHah71WQUegdqfnpY7tUKk9rylPnvTm4+l4/HQrQOf7
	 jKu860UqaFYyIV1BOGxBLD1y2emrMnl9y2qakBSMalSF+m/4qaDwEJhPNvH1tBaUTx/EF
	 3GuJJiG23/RpujwLpXEJO6QLAcg1YupLH+NHIwwRNOhJNMz09OnjcL5qaz0UI13iRB7HO
	 cPX3PGlkkKvfv+Ut/T+t4k/F8NAd2DFaIrWTLtqszqv3W5zMEVgQZ7f1WHzL4+5kd5X1B
	 +wfjX8Gg8lb1BlkdO8Hg871wH5Bf1j5afjmfxcXLXyJApkeuJOyQRVZqkF+/Ykk9y/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197376;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Bxjnu0DvkfTNtamo3xCPoFP+cJlrBGWyGkKHu7fGJdg=;
	b=rAuy6FL9pNrM9JWLWezcddGVDJRgmY6v4E3d63+Ja+QGTszezWK7+RCzwFwohdK/Ib1F
	 kY5ygoj9lx8bHqgzjesiuGdpoYz4xKD8IN9uueZrPLQHeR1ev8vfGgaFRRHL1RDDPrB3A
	 ECZFVxav9t0kwQdbCIwOmUg+3RiCkbfK15z02mKp8cVwozijYVMbmvAw5DB+mdTuZnHsB
	 bPEKiDcHLQwAcbxXUKeb/92OoXT99nX49enVWULH1RTtaEDDl4E6EMIgxlLnCTyr9/koE
	 xOXS+3NEiLBpfkFYKbZWxRIFY7PFt6pQcNJY5/lxtgC+9wPVxa0gjpA2prI5tjb1VqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="g6S/QNGK";
	arc=none smtp.remote-ip=95.215.58.5
Received: from mta1.migadu.com (out-5.mta1.migadu.com [95.215.58.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C19D2606A32D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 21:29:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C19D2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=g6S/QNGK
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=cJbN3OjVRaZZu3wUQFZUySwdKheEQXDB5pk+UkJLTvM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797197373; v=1; x=1797802173;
 b=g6S/QNGKJrMBHU3AN5rGjuJswfIyRDajq54FAoAgRv6oMTlu4fuhc4ozGZDKDx+4cPOF1VA5
 432d+C86RvwJX5O8CryzPYGEuTz/NJ2RJ3s8347+Gw2GA7mnxAoO/Sw9dBwAcWtqFtFnzbI4QE9
 WwZF+8cujZGMECIsyP83+jVM=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id bbd723d75c734b06;
	Sun, 13 Dec 2026 21:29:33 +0000
X-Mizu-Trace-ID: bbd723d75c734b06
X-Migadu-Flow: FLOW_OUT
From: Denis Benato <denis.benato@linux.dev>
To: linux-kernel@vger.kernel.org
Cc: platform-driver-x86@vger.kernel.org,
	linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	"Benjamin Tissoires" <bentiss@kernel.org>,
	"Jiri Kosina" <jikos@kernel.org>,
	"Luke D . Jones" <luke@ljones.dev>,
	"Mateusz Schwartz" <matthew.schwartz@linux.dev>,
	"Denis Benato" <benato.denis96@gmail.com>,
	"Jonathan LoBue" <jlobue10@gmail.com>,
	"Khamunetri Clark" <khamunetriclark@gmail.com>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	"Joshua Leivenzon" <hacker1024@users.sourceforge.net>,
	"Nathan Chancellor" <nathan@kernel.org>,
	=?UTF-8?q?Rebecca=20Mara=20M=C3=BCller?= <rebecca.mara@posteo.de>,
	"Ivan Levchenko" <me@livan.pro>,
	"Corentin Chary" <corentin.chary@gmail.com>,
	"Hans de Goede" <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Denis Benato <denis.benato@linux.dev>
Subject: [PATCH v18 01/20] HID: asus: fix stale CONFIG_ACPI_PLATFORM_PROFILE reference
Date: Sun, 13 Dec 2026 21:29:03 +0000
Message-ID: <20261213212922.68817-2-denis.benato@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213212922.68817-1-denis.benato@linux.dev>
References: <20261213212922.68817-1-denis.benato@linux.dev>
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

Commit 699041135f75b ("platform profile: Extract the core from ACPI")
replaced CONFIG_ACPI_PLATFORM_PROFILE with the firmware-independent
CONFIG_PLATFORM_PROFILE but missed hid-asus.c. With the old symbol
undefined, the IS_REACHABLE() guards always evaluate to false, so the
Zenbook Duo Fn+F platform-profile cycling silently regressed.

Use the correct config name fixing the regression.

Fixes: 699041135f75b13af046e6d847d98f28a3311aae ("platform profile: Extract the core from ACPI")
Signed-off-by: Denis Benato <denis.benato@linux.dev>
---
 drivers/hid/hid-asus.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
index ec08b3908465..e41874df5400 100644
--- a/drivers/hid/hid-asus.c
+++ b/drivers/hid/hid-asus.c
@@ -438,7 +438,7 @@ static int asus_platform_profile_cycle(struct asus_drvdata *drvdata)
 	struct asus_worker *worker = drvdata->worker;
 	struct asus_work_action *action, *pending;
 
-	if (!IS_REACHABLE(CONFIG_ACPI_PLATFORM_PROFILE))
+	if (!IS_REACHABLE(CONFIG_PLATFORM_PROFILE))
 		return 0;
 
 	guard(spinlock_irqsave)(&worker->lock);
@@ -870,7 +870,7 @@ static void asus_work(struct work_struct *work)
 		asus_kbd_wmi_fan(worker->hdev, &action->data.fan_hid_data);
 		break;
 	case PLATFORM_PROFILE_CYCLE:
-		if (!IS_REACHABLE(CONFIG_ACPI_PLATFORM_PROFILE))
+		if (!IS_REACHABLE(CONFIG_PLATFORM_PROFILE))
 			break;
 		ret = platform_profile_cycle();
 		if (ret)
-- 
2.47.3

