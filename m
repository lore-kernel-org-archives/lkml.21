Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797138279;
	b=1nw043/0d/DBpUK7IPSSWFGAHDHBmA+wF6LPNwrPz+kTcTOem2Z8FwjLTyGxi7XUwtJK
	 CTqw5+D+QwTr9ZZUBt8WJeMClk7se+FJbJOX6MsI72yMcZlAI9C8B8uGJmCokCe5sx6KK
	 7QzhhZdSATjf1zysg5TFsUrh9TZwmSRdNGmPPqAfrYr8vOTO3hEptNJU7c7Ne1oxproJM
	 f5XpMa6oho9ppE6lY0VtPU95kglEjNm/GnEXy8iOf7BaTyX0wOGpFSyFb33J/PEDVKtkF
	 MMhgjuJhQTGGBg++F6CiJkes3qHFoQFICLIj9VuF9NvkdX1Z3t8JFiO8nvAaa8kMjog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797138279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q2AffK9NOIcKDeSRGrZAhEBLMp2aOI6TALpQ40yYFy0=;
	b=0q7WCVR/QKHa3agzXMHylhm00qvqxWGKSOCr4ajLAoIdYdpR7+k4/koW5oY7fJwxK5mp
	 YNnuxnei7CBhPdKGcCPYxSlTe5rRNUmzScIKz/ROkSke2sKQA9CiNm/W1JcHIqf2LQcmg
	 kG1ajh1suj8EvpJjDxH4A4uZAPsdP2tlmjtpgIiI4XCfYIJ5FHTNsdWKjo8+4lr6AurNE
	 F2HgaoeNPNyG/tQpgFcpk4YTtJiL20Oj75X9SyCLAFeLnayhsz6gUZVkbWqQhDLfdg4h9
	 nEKpU2rZtkTAQsQqUpptAcPKBmi9kLyjfX7S82CorOym8Fu5JJToNcbq7r1YYbswrNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gRiwgVbn;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1123606A334
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 05:04:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1123606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gRiwgVbn
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-71bb0f27587so1527148eaf.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 21:04:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797138278; x=1797743078; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q2AffK9NOIcKDeSRGrZAhEBLMp2aOI6TALpQ40yYFy0=;
        b=gRiwgVbnO0NVY+E7tkFIF3+cfkv30vkc6hc7RlOgkiDzX1qY3bhS0YxSNmVW9MDmv5
         DVqdpY8T13yzMD+lp+C9s44CfPLG+LL+C9DrInLQ0lv8jBtlPHB2W2LS6E2ZZO8APE5u
         ktyQLwGMn/Q1ir9P8K0P6j8cAzDLBo3B57/EHSX2rShu8sCvo/xHnnVAN8+sLH+zcdF9
         LaZJc1vFMCTGm72eoaxLaIV8P0mDMZ6FhoJIDSQQJtzLZXwEoZJqjeBo0c+H69BrCL/h
         v0K/f9ptCGyrbtezte+kp0OY4uYoqTsdPjFXPpZu0ILwkrM5m1uwd18qytxzTweU8R3F
         R+3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797138278; x=1797743078;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q2AffK9NOIcKDeSRGrZAhEBLMp2aOI6TALpQ40yYFy0=;
        b=HlWWDMBFUSQ++7ACzNoIfhTcO2os2ywsHK5E6GZnQHlkSMToobevx6DRimcHRld+H+
         zfd9POjS/ZB8MKvgoZH1lieTyQ0V360TXC+f+aAlRN1Si43i21tTc66EcKAq+goXgFSY
         zBH+AoP1g3wN3LwaAwTbpufatPd5imlrIEgvLRL2ZFT9kdv3ddjH2jzoBrpTb3zdJhR+
         l1rftk/HRn6Ivp5Nu/RQBQ3dU/5B8pcGOTG7LYKnfuWIzHKFsdjcWSC6xYI8JhzSD06c
         flVqYFwwZBzWbZRgOmrImfWUcyZHcadlG4qUMf3swgS0XWcuFdDe29+lbIfiIAUw4Xdm
         3Eqg==
X-Forwarded-Encrypted: i=1; AL+hErEVv2Lc6LzPsNP/kWtMGZ8XKBX56ZwJukFA6uCTG6wcqn2Ef3A3f5LpYMhnzGGZeoxUtyBaV25fUG57UNc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8S94BgQzbqZo6K4hxOY2ttcSAW4vUHM2FveWKvPje1PTcwuMbE
	DOES7xlAgvZKiNwH5YYa0uEPIWyUsQxIvumhS7SpdPAI+Y0Z7OLJI29P
X-Gm-Gg: AZFdTZdO3ohXWyx64KVlcyL608gINKmcKRVazDJKkmjfOmDq54VpfrUCLyzMJXzNba4
	9nCol6V62xjj/x5DSjqKqTvlukhnzOOPnZFYAzIu39LkgaxGFpdtB0mlKl3DofOk2f9atMM45fd
	fWTdxXnudecvGwFf82CY1R/vNGooIlE0HsN+YygBalLGoFVheBsy4G03HyxUL89nIRG69/tD6x2
	l0ak+NVv+gccdQcpqLQY416CwX09/SioSD2gsg7ZP2f0JL1dRC5s8wn9uPMCyQuTZfwWY0Uxpd/
	UhMUEpb7FXA3o/h5WwVsN4pzeoBf10JPFilHQ4lXY6haRXMSrnMuQTy4Zn37NjL2TbRpC58v/rH
	nG/6wxB09KxcvLtwb5hUgfQFJdH1Y6jdGtL2/5c2uGBCqNx+gLebbcchiGU4eHtojww91lsqGa+
	kOlqqVsL0STiFgf4m4/gD6EWXoCYpyGzsyeocYXroPynRLAL6LIVM8tKitO56S8GvZCnk4dYMEW
	Hae8gup6oSGAUhThMhNTODNdeYAnS2/R1IQsqQ2sAJ/SwPYsZ/y+Dp1c7Z/OLYWIrInEEXWcEcQ
	2V0oyfuR7AFc7GnfDbeKhIbhOjggOOd2OT7cgLwuLuOOhg==
X-Received: by 2002:a05:6820:820:b0:71b:cf16:7920 with SMTP id 006d021491bc7-71c621cd67cmr3237618eaf.4.1797138277917;
        Sat, 12 Dec 2026 21:04:37 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5daa0a88sm3766640eaf.3.2026.12.12.21.04.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 21:04:36 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v4 18/22] ALSA: usb-audio: Give the Audient iD14 MkI its own mixer map
Date: Sat, 12 Dec 2026 23:03:30 -0600
Message-ID: <20261213050334.4145299-19-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213050334.4145299-1-mrwillporter@gmail.com>
References: <20261213050334.4145299-1-mrwillporter@gmail.com>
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

The iD14 MkI (2708:0002) and MkII (2708:0008) share audient_id14_map.
Later commits add MkI vendor controls that replace some of the generic
MkI controls. The MkII keeps the generic controls. Give the MkI its own
copy of the map.

No functional change.

Tested-by: Christian Ruppert <arc@gmx.li>
Acked-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_maps.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/sound/usb/mixer_maps.c b/sound/usb/mixer_maps.c
index a34ed97d0f15d..fb659d7601e70 100644
--- a/sound/usb/mixer_maps.c
+++ b/sound/usb/mixer_maps.c
@@ -540,6 +540,12 @@ static const struct usbmix_name_map audient_id14_map[] = {
 	{}
 };
 
+/* Audient iD14 MkI: model-specific control map. */
+static const struct usbmix_name_map audient_id14_mk1_map[] = {
+	{ 12, "Monitor Mix Playback" },	/* FU, partial coverage */
+	{}
+};
+
 /*
  * Audient iD24: feature unit 12 ("Speaker Playback Volume") sits in the
  * monitor-mixer branch and does not apply volume to all of its channels;
@@ -674,7 +680,7 @@ static const struct usbmix_ctl_map usbmix_ctl_maps[] = {
 	{
 		/* Audient iD14 MkI */
 		.id = USB_ID(0x2708, 0x0002),
-		.map = audient_id14_map,
+		.map = audient_id14_mk1_map,
 	},
 	{
 		/* Audient EVO4 MkI */
-- 
2.47.3

