Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513399;
	b=gjR7R7FBYjWFpD4Oymr1Jz4/KK/l62VARVMoR0YwDLXfuu8Xy1/U/5l36JPi7b/0h78h
	 WYCW4dC6E1FArpDL8lt+c/9lP06wCn62U1ul8Hq4eC29tzkn0rLPVEsK4T6o5JQYsQa45
	 3+JICdlVCzRAWpvMnOQU1q/eACuTwWEqkBfGndPDhAzX82pKfyQDUH0jiqWIllHWLVOIR
	 Yfuuvul4DuDvMOIyhojQE+NMUm3lwscEc/CzEchkFEAZUczI0o2a44775upH2E7fMAZGA
	 wfz2l8XcabjkXiqBIsy40ekMkSoP0v0rW0sDBItAA1wiNRW7I56mujyqdHHgxzayEdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y8neeU2NyFZ8REvba0/Xv+z1P6Syz8UeTRkPCbnx29k=;
	b=rs43vrjtEeTBa74vFOqi/T+U8YFfg5iPtd1ogd4RLvJlc6QEIpxzMOE4rFXork/0f5H0
	 M4oMqGYOE3v5HbgAYnvOgLYVxsgYxpJS2Xp3xS8clzkXN7jwWRKL3H4PjHER18zKwIqRz
	 bPjFMy4dwg0MuJBtKHXYYwqOO9rprHWnKYjSYx1WIfYFXDiW1IhEOsF9M/UCMdJmbesg2
	 28f1aDAiIcwcHf13xY4oJTF8thQXUbEaioH6QKrBnHcI523b8We2gvAKiNQaZy+xINEWl
	 U8gr3s1yV9trZdH0FADjUv4Vys7I39mWaylLpEUD5duBky9IBHmej0FUGgXRv8M4ZcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=diA1NqmM;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08C75606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08C75606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=diA1NqmM
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-387486ad5abso1191350eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:16:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797513398; x=1798118198; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y8neeU2NyFZ8REvba0/Xv+z1P6Syz8UeTRkPCbnx29k=;
        b=diA1NqmMu0oaoeOwWscEy73XlbHnTZuH3So0b0wiSUGHPZTysRaB+IzZDuMRUXvCWr
         +RKtRv2EUuDf4F9MJic59oU8Oah3cAuLXS1A603tT+Kfju5d4h0IJNMVHDdX9q0zH6EX
         GcdX/+zj6NStygAw9/H4S6vE/BQoR8cXXgXf0NynDvEx4sAArLPQDKIp7JtwHvtCZyJS
         Yhq9zGq7Y3/Qx1+Q4g+SOp1npkXBQpTB+ZthZWYgk2UWrQxgmwqZ93FTDzhsli+ZpOCZ
         BjNaRg2eJWk5lg/p+0ncLjQUjTOoHNNmTbERDLtjlhkOx8qFRteKWv7xGptxiFN/IHq0
         oXwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513398; x=1798118198;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y8neeU2NyFZ8REvba0/Xv+z1P6Syz8UeTRkPCbnx29k=;
        b=C+I6c/DL7kw4rmb8czEcMTZ86wgIfaLi5/x8cCxJtwn/jD/5yAZzm/w8Z6cjfss1nR
         BXFdKe2PskWBixSqV/0a35YMbKVRnGZA0l6hNTaqepWnHnzxxrHbl0v9FitMyhLMBoKb
         uvh5Edygc4M/ufJwXO+TE1JkYyPcMuVW3Dyahq3iqeXyM8TtJkj8aq4Fk8mmaSzIry+R
         bqHwxPdw73+95cQ7xuqEKVdXBIXh++FWKd3pBHzI6jkHzbsHwKzCeA4lrZ1SpHTWQqfE
         vcfv0dlVKaGH/3LYY7hChk12zqhPTOlFjAIuFn98B4HS6/iRBJxM2WtdOewqACPLazhj
         aObA==
X-Forwarded-Encrypted: i=1; AL+hErFxuVg1e/PJubJJUBieJfHlBXWVim/Bd05AlSgn1kYwK+3PFpa4MTAnIJFHLzFFAiAntcxD+EBygoyvkAk=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3PkqAkNsERAEFusy4JJ2MZ/0us5A0jrOLc/LPmjmzmt02t/6x
	uRLiEYBanMmz85wMJVn+NP2YrIwP5C/3uwhuLNJ3sZzATvbOsIiEEbja
X-Gm-Gg: AZFdTZcSzywZhy1uoLDx0i77kzwnBy/GCHQ6GpeJXKNE0d5e5RsCQWZzBLnqNQ9P3dX
	iEqildr6f/aadpl/LeqkLXR3hxsAtZmUGx//ED6T8jSRu68Sg+youWS+PBHgUkcQ+vyX9kbB+fP
	pc+3kffzTnW1CK981sdizMcPsF5KoHMyjs5zti43an4W3tZ0S2tqZDBZ0o8eqYJTeEdpQ0pgwhT
	maZC9PoEDdP7WfkKXZCbaocmuMWOylQfOpWreZQvuxGQ1QOqHlJqwvZZNhhOE2RVKpMxqZ6tdSN
	XiCPJBo85kLYwuTMWhDwIaMpaYwm7CvFHu8ICrU0gW+z3Llp3BRdhjgoO33I8rhHfMhtVIKTiIz
	HGmSZRvk1OFtcCWg76Fhy4W+bSNkVHlzuOO272yKiRl1wVdAirl+JLn2WgF7UDrje+rbLKYrcRM
	mNWHDCQ3psAQtCpx+LXnH4HANcLviY8N4cEEUM+1YIR5n9J8hjrZD145igWWnzB7oDmHoGp1Dqq
	G8D150Xap0FHoLEHQbOcYWY5clp/DXadHbgmZXgwceMlwOhBer20HL4RhCht1ipV4bXrLxIB66y
	9vARG6HKEOHTgHmR3hH9Am2XygwiHCueHKjY8P1T//4yNfCBUIDQNb3eUErT+lCT1Qy6QrzpnY/
	6Gw==
X-Received: by 2002:a05:7300:cb82:b0:389:cc60:a569 with SMTP id 5a478bee46e88-38a7220ae22mr2254740eec.3.1797513397563;
        Thu, 17 Dec 2026 05:16:37 -0800 (PST)
Received: from arch (2607-8700-5500-81e7-0000-0000-0000-0002.16clouds.com. [2607:8700:5500:81e7::2])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm21285818eec.1.2026.12.17.05.16.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:16:37 -0800 (PST)
From: Zheng Shuyang <yhshzh0@gmail.com>
To: Fuwei Xie <12313607@mail.sustech.edu.cn>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Hans de Goede <hansg@kernel.org>
Cc: Armin Wolf <W_Armin@gmx.de>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Eren=20=C3=96zen?= <erenozen@protonmail.com>,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>,
	Denis Yakovlev <mfthesun@vivaldi.net>,
	Cian Ruane <cian.ruane1@gmail.com>,
	=?UTF-8?q?Ren=C3=A9=20Fritz?= <rf@colorcube.de>
Subject: Re: [PATCH v6 0/6] platform/x86: huawei-wmi: Expose native firmware power profiles
Date: Thu, 17 Dec 2026 21:16:32 +0800
Message-ID: <20261217131632.88526-1-yhshzh0@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <39A69CF5840A09EE+20261217082746.230332-1-12313607@mail.sustech.edu.cn>
References: <39A69CF5840A09EE+20261217082746.230332-1-12313607@mail.sustech.edu.cn>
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

Hi Fuwei,

I tested v6 on an HONOR MagicBook Pro 14 (FMB-P, Core Ultra 5 225H,
BIOS 1.16) running Linux 7.3.8. I built huawei-wmi.c out-of-tree from
pdx86/review-ilpo-next at bc1e05a16227 with v6 patches 1-6 applied; it
built cleanly with W=1 and produced no warnings or errors in dmesg.

Debugfs flat output and honor-fmbp-perf v0.1.4:
/sys/kernel/debug/huawei-wmi/call outputs a flat 260-byte list, for
example:
  0x0e04 (GTUB): {0x00,0x00,0x00,0x00,0x00,0x01,...} / {...,0x00,0x00,...}
  0x1103 (GBTT): {0x00,0x00,0x00,0x00,0x00,0x46,0x5a,...}
  0x1603 (GBCM): {0x00,0x00,0x00,0x00,0x00,0x02,0x00,0x46,0x5a,...}
honor-fmbp-perf v0.1.4 parses this output without any errors in journald.

AC profile switching and power-profiles-daemon:
platform_profile_choices reports "balanced performance" under the
huawei-wmi handler. Direct sysfs writes for balanced, performance, and
repeated writes of either mode all succeed and update GTUB and Intel
DPTF odvp1/odvp2 as expected. Switching from either honor-perf or
powerprofilesctl keeps platform_profile, GTUB, and ODVP in sync without
any feedback loop.

Battery-only behavior at 89% charge:
Repeated writes of "balanced" succeed. Writing "performance" does not
return -EBUSY on FMB-P because STUB returns status 0 and GTUB briefly
reads 1 right after the write. Within ~20 ms, the EC reverts GTUB to 0
and emits a mode event; the driver catches it and syncs both
platform_profile and power-profiles-daemon back to "balanced".

Physical Fn+P and s2idle:
Pressing physical Fn+P on battery and on AC works without logging
unknown 0x02a0, 0x02a1, or 0x02bb keys in dmesg. Across an s2idle
suspend/resume cycle on AC starting in "performance" with honor-perf
stopped, FMB-P preserves GTUB=0x01 and odvp1/odvp2, and both
platform_profile and power-profiles-daemon stay on "performance". An
s2idle cycle starting in "balanced" with honor-perf running also stayed
in sync on "balanced".

Existing sysfs attributes:
charge_control_thresholds, BAT0 charge_control_start/end_threshold, and
fn_lock_state all read back their current values cleanly: 70 90 and 1.
I only checked reads for the charge thresholds in this pass.

Gemini assisted with the test scripts and drafting this report; all
tests were run and verified on hardware.

Tested-by: Zheng Shuyang <yhshzh0@gmail.com>
