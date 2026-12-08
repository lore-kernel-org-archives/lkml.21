Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703199;
	b=FCk3oaeczpzAU4lPQxpECaYs3OIvqxCb7sUvdlrSIdKz1x4mvheItrLIgrK2JctI8UFo
	 P2QRxOgK2HnOh6oveB3tuu6aIBClK2bwOJmDzP5RUnBVDyHj9SZU4iQSh4snRmzsVW3rj
	 1m1ZrJbIaq2jwmnZB8VtjfC5Q2chnsoVVOih6oLoRpHzhh89gvLNl5fcOZ6Shtu1o8u92
	 GxN+ByzA/5+QdCop+WAKm0pvWlEorOU+yIKEKJ0s2IsqYO4ociWWjc3EqmcWFEcXoLYwj
	 WRLcFHRDVoUxk/DdtQVkR+a1Isi6HwCW7tvlaQNPaopqdeeQAuJywdvqhoo1UGZc3tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=Da8Kr7tshqyIH5YRkLBtPoZZ5DCNduYf82ZY+pZT2no=;
	b=cYqMsx0iF3hJw61nAto/UO7zwQqxEF2cvPORu2f6xSiPW2TnHRwi938xLBoLqVjwNJFx
	 7oJ8rbm3iSDbqx43rXwrJBaNDI+scSva8LQASMjPe8wrbaRA5OMRDok9YUYY59M8wchIz
	 GLgYY9ZwohfiOo381/0zwaii+M0AvBcP7CAW+TFGm+S8dDCp0+FSt1Qz54I/AEigNVD7S
	 E8KvdW7Ydyafm+7zTKZYDk9xvYn8R/Ut5gaJT5EMkEfK74REiR9kN9czOtJKndPL8icNk
	 8O9UqQlgVYzGrFSnR4EGWamAALbu3B3LgOZqPA7OoLU4QXi5Fcj+N6pUI99oFt04f3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ubl6NMlq;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7641606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 04:13:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7641606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ubl6NMlq
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e060f22dc2so1254636b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 20:13:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796703198; x=1797307998; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Da8Kr7tshqyIH5YRkLBtPoZZ5DCNduYf82ZY+pZT2no=;
        b=ubl6NMlqGyxqZyu4yH9eqLbx4HhlabOv2XyBMeI0tspGlAg8GPtOsGtBkthaRq/2GN
         d2zdRI3//r/lzd/o9NrxgYbMcCkWTzGe2xMS1Q8jOCc3qLDjdICOTuKOSvoKFx05BCo8
         I1ve8R77sqHbWgTVdLllZDifacDYem7PT5ITAxlhOXXwwue0LVqKj4G7vDxV6+RyTLXE
         ulcSvq4jSWPOjU576QX3298susq3llcyDwuykjrVRJCyQSZI28qWcJxCMo3F1+gHmuDc
         LU4d0X/TDxXhPFywo1QPOkVfBXmT0IyJYpr8XFD1FhGPBS5NtJoBdsHUTEguweROpfLw
         uiAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796703198; x=1797307998;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Da8Kr7tshqyIH5YRkLBtPoZZ5DCNduYf82ZY+pZT2no=;
        b=Bwzc/JGbh895kxEvyzj6YSKHJGfxAdltXObxgyOut2y/9nHgYp40+X8sC6Yam1i8jN
         ET5ePPbfNaYwHKvEVoC24449Vldzq29EThpLAind+UHauxwBCYtI7EYDNTGQ5gNNkQDD
         pvUqF0BNCMXyFKHmljCBpEW1bw6S5W7ypbuTLNdbMOk9234JH3r52AQEgc8gN9nT+rTE
         JuqAMRueMVhFO24tEWdNFGju0YmQ0Z1RVVVGB7tB/TFcV7aeq/vuKz+mIp9z59oFHWOT
         wdq9LxAEM9Id+nRCPp1U5DfRIrqtZA4vOD0jmaUBUq7l+O4pgmQiHkGMDW9eu6fMdh06
         hmQA==
X-Forwarded-Encrypted: i=1; AL+hErH5qdx5NYiXKzKFqfn7Lbz9OEQJkv3lCwNMBEeIIUB5EkU1lRieirACLN+2I+74t+M0xyk5aJiIKiUMTB8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/f7/7Z7jXdv1IvhcwdP7NhFo9kTnEU7xPsWxCMp+5Dyt1pczu2
	gyFpO0RGLv68VVfeKCQIiWvckLToaj9wYWqaEMWmaEJpGZ9HWs9yedPZ
X-Gm-Gg: AZFdTZfoFNbocppf3PiDYHalzlH+XWgyaPPe0VwPy2YwHS3F7+/30YVteWSk/UhtjgF
	4f4apCW706sMiiZVxuHKU6nn8nynZkQGdYFxQckkebx4Ct1+TxIAOnldC2ylAmTC+4xMsb91SQs
	CslyT5799YLKHYGAVL8RkXWOUxKNWPwT2hvBRLNtn78l0UNZlrlcsj7gIfsyRdNMZwvZOsfPVGu
	rF8a+5xJi01qQOtW8UViM8c+hjMbgFYLebvJ57vUhMD6Xdj4XxNlQhGdBKbStLtB1c5QiSMffhp
	XdVobbv18iEALv4mnnTGCB/RF8onGczD2M9TPhfgbE83xZbX2gi3tU1t2sHcl9cUXUGsSHdebKU
	zi9brlGeG1fbj6U61vaAKOOaqHC/07lEos58t04bUtOAEe/7JRiq7B+zML1mjGTrdwRITI6ZeWB
	P0gi8zrLKRSD7cN+mZ6e4ukA/e/lO3cf+iYQvQC31Tl3yMyGdZd2DfdtNUYjLq5Q10NAtLE59kp
	2MtPtbzQi4t5vHuvUq19esvjgdKr5etBputkVXLcI3C3g43eG3rAkxWmLMKe0L6+klvGBMqL/9U
	sPJ2CwxTW2cPVbfNaQG7FprAMMRejo0N/5RmEW71
X-Received: by 2002:a05:6a00:391d:b0:874:705d:f640 with SMTP id d2e1a72fcca58-8de2e0efe06mr10292719b3a.34.1796703198197;
        Mon, 07 Dec 2026 20:13:18 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e0c77eab9esm3581806b3a.11.2026.12.07.20.13.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:13:17 -0800 (PST)
Subject: [PATCH iwl-net v2] ice: handle 200G PHY types in media type and PHY
 type dump
From: Alex Guo <alexguo1023@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Tue, 08 Dec 2026 04:13:11 +0000
Message-ID: <179670319189.1332326.8872307673988752534@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

ice_get_media_type() translates the PHY type reported by firmware into
pi->phy.media_type. Commit 24407a01e57c ("ice: Add 200G speed/phy type
use") added the 200G phy_type_high bits (ICE_PHY_TYPE_HIGH_200G_*), but
did not add them to the phy_type_high switch here, so every 200G PHY
type falls through to ICE_MEDIA_UNKNOWN.

On an E830 port with a 200G link, phy_type_low is 0 and phy_type_high
holds one of the 200G bits, so the media type becomes unknown. As a
result ice_get_link_ksettings() reports PORT_OTHER without a media link
mode, and ice_set_link_ksettings() returns -EOPNOTSUPP while the link is
up, so the speed and advertised modes cannot be changed.

Map the 200G PHY types the same way as their 100G counterparts: CR4 as
DA, KR4 as backplane, SR4/FR4/LR4/DR4 and AUI4 AOC/ACC as fiber, and
AUI4 as DA or backplane depending on whether a cage is present. This is
the same omission that commit 2a6d8f2de222 ("ice: fix 200G PHY types to
link speed mapping") fixed for the link speed translation.

The same commit also did not extend ice_link_mode_str_high[], which
still ends at bit 4. ice_dump_phy_type() walks all 64 bits of
phy_type_high and indexes that array with every set bit, so with
ICE_DBG_PHY enabled a 200G PHY type reads past the end of the array.
Add the names of the 200G PHY types (bits 5 to 12).

Fixes: 24407a01e57c ("ice: Add 200G speed/phy type use")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v2:
    - Also add the 200G PHY types to ice_link_mode_str_high[] (Tony Nguyen).
    - Drop Alice Michael from Cc; the address bounces.
    - v1: https://lore.kernel.org/r/179665804477.1184304.5098156870738807181@gmail.com
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on E830
    hardware.

 drivers/net/ethernet/intel/ice/ice_common.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/net/ethernet/intel/ice/ice_common.c b/drivers/net/ethernet/intel/ice/ice_common.c
index 90e01eb49ea2..f49197a3b7ba 100644
--- a/drivers/net/ethernet/intel/ice/ice_common.c
+++ b/drivers/net/ethernet/intel/ice/ice_common.c
@@ -84,6 +84,14 @@ static const char * const ice_link_mode_str_high[] = {
 	[2] = "100G_CAUI2",
 	[3] = "100G_AUI2_AOC_ACC",
 	[4] = "100G_AUI2",
+	[5] = "200GBASE_CR4_PAM4",
+	[6] = "200GBASE_SR4",
+	[7] = "200GBASE_FR4",
+	[8] = "200GBASE_LR4",
+	[9] = "200GBASE_DR4",
+	[10] = "200GBASE_KR4_PAM4",
+	[11] = "200G_AUI4_AOC_ACC",
+	[12] = "200G_AUI4",
 };
 
 /**
@@ -605,14 +613,23 @@ static enum ice_media_type ice_get_media_type(struct ice_port_info *pi)
 		switch (hw_link_info->phy_type_high) {
 		case ICE_PHY_TYPE_HIGH_100G_AUI2:
 		case ICE_PHY_TYPE_HIGH_100G_CAUI2:
+		case ICE_PHY_TYPE_HIGH_200G_AUI4:
 			if (ice_is_media_cage_present(pi))
 				return ICE_MEDIA_DA;
 			fallthrough;
 		case ICE_PHY_TYPE_HIGH_100GBASE_KR2_PAM4:
+		case ICE_PHY_TYPE_HIGH_200G_KR4_PAM4:
 			return ICE_MEDIA_BACKPLANE;
 		case ICE_PHY_TYPE_HIGH_100G_CAUI2_AOC_ACC:
 		case ICE_PHY_TYPE_HIGH_100G_AUI2_AOC_ACC:
+		case ICE_PHY_TYPE_HIGH_200G_SR4:
+		case ICE_PHY_TYPE_HIGH_200G_FR4:
+		case ICE_PHY_TYPE_HIGH_200G_LR4:
+		case ICE_PHY_TYPE_HIGH_200G_DR4:
+		case ICE_PHY_TYPE_HIGH_200G_AUI4_AOC_ACC:
 			return ICE_MEDIA_FIBER;
+		case ICE_PHY_TYPE_HIGH_200G_CR4_PAM4:
+			return ICE_MEDIA_DA;
 		}
 	}
 	return ICE_MEDIA_UNKNOWN;
-- 
2.43.0

