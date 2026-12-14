Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261778;
	b=CKX2awx6aBxjZsVqWZrpWq3owV9PptcB46u0/bS1qWZZa6HRKUi93ix9g6vn58Z8IhXz
	 OTeEiEPU1Dk+kB4Sc/RNkCZE549lUwHzbWyhFyB3d2dJDr7HhjB8nNzRV4+4ypnYqbOhE
	 I+FiWeegmFIOWzBIjvI2p1OFnVfugJF232TkcLO5Z+TUCWpBwtQnQf1liWa1Oys7s2TGS
	 d4qUUbzMXicf/d2AjdAYShocQcs02e8fFk8hrOGL0edxmhXmSffYlrvuzjtthTiKun00m
	 wG6YyARSGpbyY6t4j8SzhlUoAeo2wrFIZphsd48Ft2cMYt+a9VIgeP6i3jlmcIzU5+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wwAt7bVVBmrQOMW/f682Ncc1uh3wI/9SzEnDKsbJXIg=;
	b=A1gCeyW60CBiPeOIovHvHg+Z/vmqU5l5/JTMSnQ3is6snoWrQ7QzgtREGfbbGhAIe0j8
	 Ud5bQyx4lNCu0rujHuwpUnkkOh9f9OT5M52pZKCUktKzlU1M3GglWV915ueIkvo8QPTjM
	 /a22g+w6Cfe50Vo5xgny5nMEwhTniXaUYKoXnlUGgRuOC17K+OtHEFiRfnw1LSB5UVvxW
	 jugHsQVpeQcxExhgR8emguh3Ha8tJuZgnKZzmOLpO3d/GChwDmgjT+NqZENJvwFNu5AA4
	 mMN7CU8dFC7Wgv0aaoAkaHi4TVtHrZw7xsOItKlB8sC7c1aD+0RKG1XMVWRfsVbVDyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="w9/JHc2/";
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6286606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:22:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6286606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w9/JHc2/
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386ab9ab619so5839329eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:22:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797261777; x=1797866577; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wwAt7bVVBmrQOMW/f682Ncc1uh3wI/9SzEnDKsbJXIg=;
        b=w9/JHc2/TQ+8ATzyM0I1iEPmVSqP5Y+fNOnyMqilcJFQPwYOhQTfjKYybBSOXqHS+O
         3HlmJ2yUnahodxAEE/nHPywbBC+paMKWDmaEAn3X5nxZ9Sgck1cPlDGUFZI5VYmpxWuV
         u/xmRd+NOqHctD+8FU/AF41Gp5QYY23qI/mLoNPF+cq0Mawe4Jo6nHJXJ98a8zyqbFjC
         04fw4wSNEh74sZ9ibhF6ZridnUARUxvk4uz77VbFpjuIcYZkntkWUFf4m73pi0TQCxRq
         jP236kTazX9YuqwBTgJcLaHl7+QyVBS9qpOeoiPMRudfjosoY085ME47Ou9rMcB23jnu
         jyLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261777; x=1797866577;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wwAt7bVVBmrQOMW/f682Ncc1uh3wI/9SzEnDKsbJXIg=;
        b=GQdDtDdF/VzJMvpIoEd1YSPtCYqMTSmb0I/msNKM0z6hbS/ojoXkhc8/5TCnB6IZq0
         wYLz47/x73WUq6uASdD3HQ/7wZCONsmycVOfMc6s80baFzFCS9jY1jPCAn+94EEdu1bv
         q81LZR2qTGfD9t/Mv9TeeQSnAn+uTZD+mtg8O07QdKouNMDVp6Rf5h9EgzLVrl5kjh3j
         dxyyRiwDxMp/2p7JCaY17g3HcJv10gf5fN9UGb20MJaipWIftDqIthD95rrCCqEZ2tmF
         JnpySXtxfY/eiLAIa5iuOJjOvy8cSRku+OnW218jMxzDrLn7Cd2Jz9rIma4ulwL5r+Js
         PRyQ==
X-Gm-Message-State: AB4q+uGW+3b4WJS1wBWWftiZSg8TKBeSL7/KCrBNSaqDCsg1LShHqYmn
	RVBH05M6Vq3Dj1oIL8fiLBprlGoT7Ecl9/AHQFrSQ78YKZJ/lVYtdAKs
X-Gm-Gg: AZFdTZf77KkyzETqySPZRrVhgYNYd2I9r7ZK/FaloE3YJzh00b6Zd3i1IqvSRvWPQ6V
	da3XIGMXS9KGctPHj9T87DY3gLmKJCERfZ2Gb6WcuTAybolTlt01+y6tXhlIxg580Qjw+Ah2PVH
	f0dQao4xMOb5nBqfeTyQP5ALUNN4y0AUnwmfeDKohVMZgD7uEKl0NqYVyghbi2UnU+U/E+0dHDg
	jaW4edy4TNdVWNJOxu+CqDGENU/NUMIbiaNlOe7ypkdgByRx8TJ3PsPrOIdv32YqQq2Aw2R6ayv
	aLwB8D6tQMGkp6BGxtUTrFZQpat1oqnkj2pG2rahjvVayembPcVGDliglGbkz7pef3oCWiwAY3c
	fS3znNypR/FXXVK1iPWHfBUuSze+E8bBWYsVf4Yro7uDsq2tY/cLavAuFUalNGULBfuYt7kP9e+
	jRjaWhnJ9NTV4j7cpSbWBgqbx5KJS/TDw3yYinUu+0COjO1pF4M0DnDrJsjG2AHyb7eoRtotjNR
	rFhqYA0Q1AcKI9fNZRAsLQr6nix3Ktqrlj+AmhiYJx+0EMhH5sXFVlL4pvq4B6dxQSrzLRYHTMa
	qQvll0TPlbLep6jFpa77FaWmN+tofv8dZ9CS+DtEqMFHmEqpdBAk
X-Received: by 2002:a05:7301:6506:b0:36a:15ee:c20e with SMTP id 5a478bee46e88-389f63d8430mr8995509eec.33.1797261776607;
        Mon, 14 Dec 2026 07:22:56 -0800 (PST)
Received: from localhost.localdomain ([2409:40e2:1a6:f1b7:68d4:9ba9:241e:fa09])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm29618931eec.25.2026.12.14.07.22.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:22:56 -0800 (PST)
From: Sourav Nayak <nonameblank007@gmail.com>
To: ilpo.jarvinen@linux.intel.com
Cc: linux-kernel@vger.kernel.org,
	nonameblank007@gmail.com,
	platform-driver-x86@vger.kernel.org,
	Alessandro Sangiuliano <alex22_7@hotmail.com>,
	Radhey Kalra <radheykalra901@gmail.com>
Subject: [PATCH v6 0/4] hp-wmi: fix platform profile values, fan freeze, boot initialization profile and s2idle Victus 15-fb0xxx (8A3D)
Date: Mon, 14 Dec 2026 20:50:46 +0530
Message-ID: <20261214152050.31388-1-nonameblank007@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212174803.19785-1-nonameblank007@gmail.com>
References: <20261212174803.19785-1-nonameblank007@gmail.com>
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

changes for v3:
made patches seprate for clean merge (thought it would be better?)

- v3 changes are mainly for fan freeze pointed out by ilpo,
- added a bool in fan profile params struct 'hp_wmi_fan_speed_auto_reapply'
created a new victus_s_ec_fan_profile_prams with new bool. 
- also made that bool a wraper and re-made the 'if' statement with it

changes for v4:
as per feedback from ilpo,

- drop tested-by tags from both commits.
- redo of commit msg for 'fix fan freeze during load for Victus 15-fb0xxx'.
- redo of commit comment added (on check no warnings were produced).

changes for v5:
add two new commits from disscussion on thread related to boot profile
state and s2idle handling.
https://lore.kernel.org/all/GVXPR03MB115256CD467A5B914F417057EB74F2@GVXPR03MB11525.eurprd03.prod.outlook.com/

- add a seprate check for mapping distinct profiles and add fixes tag,
  ("platform/x86: hp-wmi: fix platform profile values for Victus 
  15-fb0xxx (8A3D)")
  - From feedback of Radhey, Fixes: dcabd63cd12c11 ("platform/x86: 
    hp-wmi: Add Victus 15-fb0xxx support")
- add a guard(mutex)(&active_platform_profile_lock) for ("platform/x86:
  hp-wmi: fix fan freeze during load for Victus 15-fb0xxx (8A3D)")

New Patches:
Tested-by: Alessandro Sangiuliano <alex22_7@hotmail.com>
Tested-by: Radhey Kalra <radheykalra901@gmail.com>

Reported-by: Alessandro Sangiuliano <alex22_7@hotmail.com>
Closes: https://lore.kernel.org/all/GVXPR03MB11525569FC01F3EC3F6C4C885B7562@GVXPR03MB11525.eurprd03.prod.outlook.com/
- reorder thermal_profile_setup() to start before hp_wmi_hwmon_init() for 
  ("platform/x86: hp-wmi: fix boot initialization order for Victus 
  15-fb0xxx (8A3D)")
  - expects zero regression

Closes: https://lore.kernel.org/all/GVXPR03MB11525E27F42103778B0DA822CB7562@GVXPR03MB11525.eurprd03.prod.outlook.com/
- handle resume and platform_device -ENVAL in ("platform/x86: hp-wmi: 
  handle active platform profile in s2idle on Victus 15-fb0xxx (8A3D)")

changes for v6:
  - rephrase and fix punctuation on comment for thermal profile modes
  check ("platform/x86: hp-wmi: fix platform profile values for Victus
  15-fb0xxx (8A3D)")
    - On feedback of ilpo
  - commit msg: fix 0x3 -> 0x03 and flow of msg ("platform/x86: hp-wmi:
  fix boot initialization order for Victus 15-fb0xxx (8A3D)")

Sourav Nayak (4):
  platform/x86: hp-wmi: fix platform profile values for Victus 15-fb0xxx
    (8A3D)
  platform/x86: hp-wmi: fix fan freeze during load for Victus 15-fb0xxx
    (8A3D)
  platform/x86: hp-wmi: fix boot initialization order for Victus
    15-fb0xxx (8A3D)
  platform/x86: hp-wmi: handle active platform profile in s2idle on
    Victus 15-fb0xxx (8A3D)

 drivers/platform/x86/hp/hp-wmi.c | 84 ++++++++++++++++++++++++++++++--
 1 file changed, 80 insertions(+), 4 deletions(-)

-- 
2.56.1

