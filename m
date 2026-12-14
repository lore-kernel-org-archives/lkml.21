Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261793;
	b=MkoWrnPkRUcQh8c0RMlcANHnD3jrVhIuG1ChFVAs1Haqsm9XIX08VV3Ro+hdrf9ucG1R
	 bdY1pzE8IEiEEhBCTCiCiF84g7Pfh1ls7YMx6FEKBB0h7RAAdYp5mJTBhZstyUTxnQ1Vo
	 4bF+H9HuF+5HWJsrtlnx14e59djdrczZXG6mAtE3b3c9dJZEynMXR14K3u0bEPjeGGatR
	 W3+U3/UoxJpPYbinQ8/4FOAagfA9ts7n4e4hWAmyejGj1attVuPjmHuD3XxpqJdlMBuX0
	 /oEt88ecBSAKawsrfuTKy/y5AiQJMEQkxiHV7e+TGkHoFv2UOxknNXTwiyEyyVFjD/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fy4QqwPVF7fnquJ2vrjqrKxkI7g/oVr2yd6mZpmViAI=;
	b=h7XD76FNhJ6wBr4456Ra7m9OOHALRLl44Z+s8w+kX+iMoY3AtPo61otk4STE9nucuiDU
	 WuzXn2aL2y45DfdHPqx5rNuajIHXxbIHyd3Raf/ih3CF4i4ufoB5fJVO+Tb/grnyaoEdS
	 kNVg2TdSM9Al5LHo050mjCrNGO5domdvOcySXhIEXc7icGzDWd4p6cQiOjpFoqVnH+6Yh
	 pbZr7EXqQV1woDgpUUvQaZvzq2zYGjdCC5laQTFJEqrBKe7N07bgjGlg8dvGfypLb2d1A
	 eHRBikPqYd7fhR6uh+qNd7fbYj3EjKN1bSKDYprudfdvRVF0UwZuToAQwXClGVPPqnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+qfMq68;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD026606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:23:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD026606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+qfMq68
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-387609bc451so120744eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:23:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797261792; x=1797866592; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fy4QqwPVF7fnquJ2vrjqrKxkI7g/oVr2yd6mZpmViAI=;
        b=t+qfMq68OezmXFQIFYXOwASMoHYZKjlUxIHuY/T4HJY5LEMjf1DawJsFGIBGchAgI4
         Kh7HZMehQ4mqrDBdPMnIy5jS7FmKBC6viKYozIOuP/nf9sZJd6efhyPvWLrdLX6kAIFq
         hUVv/F6kbVSKl5l9sj1oWEo9Ys731Vv3ScT08RkJxsHWty27HdV7OG7elUWDn8eLIty4
         4LbsK8zFeOvCv09e4y2samn7NbZ0dsa+qcrlMIJNTuZXBOH5//SgFgkZMQNo9w+1C02H
         39dF01IfVACCXafxJ07YlNMnu8k7eTCEnyAyaWW+xVG4Y0woA0JOLK4GFr+cL02J4UGB
         5TUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261792; x=1797866592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fy4QqwPVF7fnquJ2vrjqrKxkI7g/oVr2yd6mZpmViAI=;
        b=tFAvfrEQvF9ZZT7NWLRSAhte9CL/CRAsyD9nIsvXKNT90JQny5u7BRVI18uocZwIoN
         uoY9P2r5YieHLRWLy5a+Et6VVVojndlTu/SI0i3u7p4nD4zrb2ObZzRkfP3e6RmomvwY
         4V71s29k8Yej2Voc2kelj/+MniVIkzRfdxH6vC2tNWErWGNRGTE8OX/12xoeGP8eICIk
         eToW8Tahc9zWKw/8SLGGHlt4QFe3bntHuWlTx9lkFRqt3A/+s6Lc/QD4HZNBiisuelcc
         BBk8uwEmCFyk69VOzlLB5SZr7ESL3zufWefr8B6ZBKeACPmaggxf05gG4DgcdHcsKMJ6
         LLSg==
X-Gm-Message-State: AB4q+uEvLR1bjpQDORCAVAhu8P+b30E+WHsMSUUceo9j4vk3EiV32vP+
	crGUhWVTfZ6UPORfb6Np4/2DqyQRbNvCt2MK48rN84dh7dC42GfiHAmx
X-Gm-Gg: AZFdTZcbqVtWByEK1jMHSmp4j4HpDQJxjW7B9lllMwgzUHEWaRrncOy1E0NUFvnYBUM
	7OLc2fSYuX6WNxdLipyvx0DnJ5L1yvk2+BGl4ZZsIP7vZuUX/OGjPsSoeNjrr9+zFoDSuNmJ2iy
	f2lP1visGpnq739lrBrCao+FoJTlqgHQCSxUtczLYS/UIEjQmhpZpIs4l2rHaipDeK3q7IyA0N8
	gCkLZTZkcm7wF3wx57dd8HZMRNGLLksxxpn+lZwYM6nWWK6frNecCxVGj9PHE8XxLR8QDeFUgbB
	p7Ies1OQWoKJ0tyfvW97ij5oyAdxLXeVuoLc4ii8LLIJ+jo79wH4Ljf21szJDJxGJKSU+0BbJIA
	BSNSUpenyhKPu1zSrXgExrukd9W3VD7VdP4rrtUqmJ62i7YlwiUBa1uTMtZyUMZ40FvmTyGhS9w
	b/TWlHv6kQH9L9WJFevuhFicnBUFMOSBZZL+25QgXNCCQ+ok+B7Tp34tcvbcnCAOS0fg/uCeZip
	ZgCXxASWBGwBB+X0/IgyBEF2iA8Di2xQAq3S132UxRg6KU4Cdxja4YzFaKRxYN7yn1AqWCbzYcl
	VJQ67pyINAu3+2opN2VcoLNqQ8tgYTlKznWtXk9kzbCF+NJuEKUPuH9MDuI0YtduXPgowMIcGw=
	=
X-Received: by 2002:a05:7300:dd45:b0:386:d9ab:5cf4 with SMTP id 5a478bee46e88-38a3705c27cmr231488eec.3.1797261791677;
        Mon, 14 Dec 2026 07:23:11 -0800 (PST)
Received: from localhost.localdomain ([2409:40e2:1a6:f1b7:68d4:9ba9:241e:fa09])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm29618931eec.25.2026.12.14.07.23.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:23:11 -0800 (PST)
From: Sourav Nayak <nonameblank007@gmail.com>
To: ilpo.jarvinen@linux.intel.com
Cc: linux-kernel@vger.kernel.org,
	nonameblank007@gmail.com,
	platform-driver-x86@vger.kernel.org,
	Alessandro Sangiuliano <alex22_7@hotmail.com>,
	Radhey Kalra <radheykalra901@gmail.com>
Subject: [PATCH v6 4/4] platform/x86: hp-wmi: handle active platform profile in s2idle on Victus 15-fb0xxx (8A3D)
Date: Mon, 14 Dec 2026 20:50:50 +0530
Message-ID: <20261214152050.31388-5-nonameblank007@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214152050.31388-1-nonameblank007@gmail.com>
References: <20261212174803.19785-1-nonameblank007@gmail.com>
 <20261214152050.31388-1-nonameblank007@gmail.com>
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

Victus 15-fb00xxx (8A3D) model when put in s2idle state, It dosn't
handle restoration of pre-suspend active platform profile readback on
resume.

The EC offset: 0x95 reads back 0x00 (balanced) while platform_profile
reports pre-suspended state, e.g., 0x01 (performance)

This breaks platform_profile to unregister by -ENVAL via
platform_profile_victus_s_get_ec() being called by thermal_profile() in
state of 0x00 readback of EC offset 0x95 when GPU CTGP/PPAB values are
mismatched for pre-suspended profile.

Fix this by flag in thermal_profile_params, set true for affected board
params (victus_s_ec_thermal_params) and in hp_wmi_resume_handler() call
helper with !IS_ERR_OR_NULL(platform_profile_device) for safer check to
not run on error or stale value by thermal_profile_setup() failing early
and leaves active_platform_profile uninitialized and reactivate profile
via platform_profile_victus_s_set_ec().

Reported-by: Alessandro Sangiuliano <alex22_7@hotmail.com>
Closes: https://lore.kernel.org/all/GVXPR03MB11525E27F42103778B0DA822CB7562@GVXPR03MB11525.eurprd03.prod.outlook.com/
Tested-by: Radhey Kalra <radheykalra901@gmail.com>
Tested-by: Alessandro Sangiuliano <alex22_7@hotmail.com>
Signed-off-by: Sourav Nayak <nonameblank007@gmail.com>
---
 drivers/platform/x86/hp/hp-wmi.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index cf39cd99138b..eeaba33ad329 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -116,6 +116,7 @@ struct thermal_profile_params {
 	u8 balanced;
 	u8 low_power;
 	u8 ec_tp_offset;
+	bool restore_on_resume;
 };
 
 static const struct thermal_profile_params victus_s_thermal_params = {
@@ -130,6 +131,7 @@ static const struct thermal_profile_params victus_s_ec_thermal_params = {
 	.balanced	= HP_VICTUS_THERMAL_PROFILE_DEFAULT,
 	.low_power	= HP_VICTUS_THERMAL_PROFILE_QUIET,
 	.ec_tp_offset	= HP_OMEN_EC_THERMAL_PROFILE_OFFSET,
+	.restore_on_resume = true,
 };
 
 static const struct thermal_profile_params omen_v1_thermal_params = {
@@ -212,6 +214,13 @@ static const struct thermal_profile_params *hp_wmi_thermal_profile(void)
 	return active_board_params->thermal_profile;
 }
 
+static bool hp_wmi_thermal_profile_restore_on_resume(void)
+{
+	const struct thermal_profile_params *params = hp_wmi_thermal_profile();
+
+	return params && params->restore_on_resume;
+}
+
 /* DMI board names of devices that should use the omen specific path for
  * thermal profiles.
  * This was obtained by taking a look in the windows omen command center
@@ -2923,6 +2932,16 @@ static int hp_wmi_resume_handler(struct device *device)
 				  hp_wmi_get_sw_state(HPWMI_WWAN),
 				  hp_wmi_get_hw_state(HPWMI_WWAN));
 
+	if (!IS_ERR_OR_NULL(platform_profile_device) &&
+	    hp_wmi_thermal_profile_restore_on_resume()) {
+		int err;
+
+		guard(mutex)(&active_platform_profile_lock);
+		err = platform_profile_victus_s_set_ec(active_platform_profile);
+		if (err < 0)
+			dev_warn(device, "Failed to restore platform profile (%d)\n", err);
+	}
+
 	return 0;
 }
 
-- 
2.56.1

