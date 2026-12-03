Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298167;
	b=E5/l5jPaMKvi3e+qHpCKEs1TgPtY8sllppLnjM/70eQG9LAYApXGI6ZY+ppQPGCDiNRP
	 muSpafyxYlalKj07CqyFfaqWS2jqBg5bfjrpFFEmpCQ/ujhjOv76JBRmzY7yhE+TQGegb
	 HFwGXyS5+Ov8UYG1MPEhfWdxuGWUsPMnSdoDiXMgXTzyD6k9soL2lS8Locp1qVR3dNufu
	 3NySQfxdRkz59bLMJ0ROQHlESjseqeKVboFTsMgl9LTffSxCetqQhQxF2uvfA0cCTnE0r
	 N1tIOQ+xtP2+QR02T7BgtmpGwGMPRpjhFxVHkeXFDTnN3mVnLQOvexFqOcajhAhJVcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FwvQ0hYQI7Rxb6ETFUeyLCv1fMomZvXoUwIjyC3asIs=;
	b=WeAi546grrXl1aIPw55OT+x/C+5d13xMdATd6tNbNX6YzdMfP/JY36NDQj1Hh+BFjV+Z
	 LeHmCYdng2MGQ/mQ4vBQXYdWNr9YWUbYyzI71s6RzPS3YNgkKBO+J8eNKLOZVtnpzZgjY
	 6lhOgEnpsys0uah7yG6y9YUV5RVV7/mERhFuXdLPD9XN5MlSP3LHNcAFafYCeK/v8S5O7
	 5HpSDIZ0kNV3zGN2bu/v/vYLDf2kSx5S9elCloG6qYBKZvSsYbCfziigh8gVxRX0Msl1V
	 ftqSZpXrndABbC2T55/N33Zan3zudPV07algkdkJEpokYiEx4HUI99JIeA5YkylRVfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dB6dahaQ;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17C6E606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 11:42:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17C6E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dB6dahaQ
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f04b676219so77799805ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 03:42:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796298166; x=1796902966; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FwvQ0hYQI7Rxb6ETFUeyLCv1fMomZvXoUwIjyC3asIs=;
        b=dB6dahaQbI1AHNZuXnHmKVx/5jhUI6dknqCa5wDHiFWFn9nWXwRHW5fm/TvZZSv2GT
         2rQUUi/GEyHh8XfDFQQ/TBPpDk/Y72cwYl6NKLsgBAx4rLoab/BOxB7KA2VJ6d/atNkX
         8hIMfVMu4epFT6XpTJoE2QfmWSkSHwYCBevPqJn7dx5xgHkerszGnZB6bsCqwHtvoWyA
         M114s3q5W3sWZIE9sdOgApoW5aFc0zNUT3ExxEWNIXPi6P3VeNlbcFwDEI0rKNTyQuiZ
         iPGVBYlqvzDgBDg2BfdVngw9DaHUC9nJg5jARJAgoPDODYP+rAh0xTQNn9w+ZVO3d/hc
         R7iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796298166; x=1796902966;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FwvQ0hYQI7Rxb6ETFUeyLCv1fMomZvXoUwIjyC3asIs=;
        b=kd3+KC8tO8zUVrmHZy7v9lkuvyvZVXB0MzYn/xJievWkckVY1qu3uOrh4qWsNRwbn0
         aoEBvAtKueAGHPYqjtr7uiljik7nf797D5+9RkatHoOm+OspbEWsW1bs0fX300lKOdlW
         6/GymfLfbExv2+X63XiY1cAM01fAXVcRFhq9Mm4r5IEpRMlekiXsR7TnvPF3UfROcolM
         rBSq/qg0ISjxyWEl7yGWt1KOEVqLQPcA7IXonNoNCvvRLfSvJZz4ZtDplkYKjaIszFqd
         ug6blEII1pusAqqUFt28Mg0zYNLr0mhzCn/UnEdWu+4GDvc/4g4/20lIgj4mho3zuqQd
         sLSQ==
X-Forwarded-Encrypted: i=1; AL+hErF4ATX2OlUQD9KgX7tt5zg6KQGAmQPEMPqPDMAfSZ7/g74Oywc61VUkGjNMSge7YX6Z4/zohGUj3YZaojk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+w/Q4DlbjlMaEeBWd6cAr5TrOjOfl1nMpNIgLALj+m6u2CV4o/
	XlcsFWgjyfzvlq9zlOFwtAOU2owzvlucoTrYFeLQ/4bZfxTZMIv3pNAm
X-Gm-Gg: AZFdTZdeyXynKhGAgQx3xi0/JZ0YbpjoaM4RY0Z/wjwAn/sRzTT4jwdwIzPChkcNtTv
	rtVqdO/58rlx6iH6U6/MQcD5x1jIKHtW7HYz/Mjxc3MNyEUlSPAeO79gfiSeQddfofQNjVXFhD2
	BuTXrBGg7LF2XU8RuPK5gr17y7F8GocOhnyyKb7GS2q0zbSyBv8urIQnrnDxKDPpj5W6q+zkF6a
	3ox6BYPBx8lrRC79uovtvZmwcRT8Fho6oWFoFLY+j+noLcy5I+IKJ8I0TbcOJbLCTVbyPQ6Y6p4
	a6j4q+vxq0M2e5+4pq3DZ8LovI1liA34+Q5jsFrpv+xmwUG9hBWB9KTfyf3z7rsWMR0AyYJlFFv
	heTrSPzy4R8CR/W1QmvAr4elGoiAlWjE5AXD/kk5fsV/iRyW8y72SxzCtpcwXxGoXcEwYC/u406
	RcH71eCSoqQgVdbiXZO7P2oUzJlQNKmmdY0bznjkEmLdeZWzlu6gmUp1PXtjAtf7ITcNXayOy6Q
	hqZFJDyyIT/ZzHR+ESN5ARuAqKmmpFSYQiwZY9AJLbwYD+9G2keUZK7uozctBSNPWf4vsBpplAu
	BwW35H/NYc+9Btvc/hsRbYU6FNZUg6CqgHdTEJM=
X-Received: by 2002:a17:903:b4f:b0:2ef:e680:4a02 with SMTP id d9443c01a7336-2f03f1d188bmr459850505ad.61.1796298166255;
        Thu, 03 Dec 2026 03:42:46 -0800 (PST)
Received: from mei_v1_final.eml ([177.2.22.201])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f15663fsm217854035ad.76.2026.12.03.03.42.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:42:45 -0800 (PST)
From: Haoran Wang <haoranwangsec@gmail.com>
To: Alexander Usyskin <alexander.usyskin@intel.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Arnd Bergmann <arnd@arndb.de>, linux-kernel@vger.kernel.org
Subject: [PATCH] mei: bus-fixup: fix data_size in NFC interface version request
Date: Thu, 03 Dec 2026 19:42:27 +0800
Message-ID: <179629814789.16896.11637331982626645638@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

mei_nfc_if_version() sets .data_size = 1 but sends the command with
sizeof(cmd), which excludes the flexible array member data[], so the
firmware is told to consume a payload byte that the kernel never sends.
IF_VERSION carries no payload, so set data_size to 0 to match the
actual message length, as the reply side already treats data[] as the
payload.

This was found by static analysis and the trigger is theoretical,
since the kernel never sends the declared payload byte.

Fixes: b39910c2e0ac ("mei: bus: simplify how we build nfc bus name")
Signed-off-by: Haoran Wang <haoranwangsec@gmail.com>
---
 drivers/misc/mei/bus-fixup.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/misc/mei/bus-fixup.c b/drivers/misc/mei/bus-fixup.c
index bea7a47d216e..59daeddeab55 100644
--- a/drivers/misc/mei/bus-fixup.c
+++ b/drivers/misc/mei/bus-fixup.c
@@ -371,7 +371,7 @@ static int mei_nfc_if_version(struct mei_cl *cl,
 	struct mei_device *bus;
 	struct mei_nfc_cmd cmd = {
 		.command = MEI_NFC_CMD_MAINTENANCE,
-		.data_size = 1,
+		.data_size = 0,
 		.sub_command = MEI_NFC_SUBCMD_IF_VERSION,
 	};
 	struct mei_nfc_reply *reply = NULL;
