Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612442;
	b=zFowGx1EVeo2hh51wy6mVXwjXq2Qb1T7ahJssg6FSiIFSE3V94L8kc/jhWFZfQgSlptj
	 vMNuZOStvbOSdwjQ0AO1vLDrQEQ+JP9mWRXZik+kty32HMtt+Q+01Ad9kG49Zrt7Wp/Iq
	 npiVf7G5BilGUDvMJF7v9OV+TQTqPPp2oxypEf+oH25mzkN8ey1m1KrJnr84u2PSJyOwW
	 Krr87N95JTZEsB9N6zccjVMaEnGh/YPLZjRbwIh40h3q3y49tjEGSMEYjvNDgMQJ2KhFt
	 AzK5797Vz6XE7R98jOh27OnUoHracBCC/F1fm1PBxwJcZ3xeW9yE+wQ+t39hXu2vtAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SzYelnPzjUWppunZzH2ofOAiYdjM9qaqB+SDg6FtKAw=;
	b=P22eXaFrRAYpNSOoMYBsI0kpIAdS58862XxIK9xC1jq9z/dU98Pnx1CZ5E5IZFYeSu55
	 DGu04YMkvpUpBUm8CgIOmepO1OcsWwhM0KoK5NVBiIArRbt0tJODSUAEjMRm7Fz9EzDfx
	 hGzVuLc4eINAnVUqnZE/H9JlxHOjdfjxifasxiwXzsE5pJAUVR5sypT7LbzQpxFS+0KA0
	 Pzr0BdCeT3eFFcC+VZv2iQRH3emTSvl2QYc55yjRPexL7DCim0f+A7yznNJS8H9cA2Nvt
	 Q3LRAVJo6BMRDroHrI7zkYFPyJf8AzxoXVcXRnJs/4OmXWcytOaQ+HbFNXSPPvXPTfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kBWjSSa5;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F4AE606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 03:00:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F4AE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kBWjSSa5
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4b467581b98so22915815e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 19:00:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796612440; x=1797217240; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SzYelnPzjUWppunZzH2ofOAiYdjM9qaqB+SDg6FtKAw=;
        b=kBWjSSa51eYUBmwTw1asnN26dtYCQj57N2ht/IvhGv9+wVzD9WopPEYi4tHa/RLNKA
         rmri9NbEE303fdqEkrNgX41YBIQYR96Waw+llm945l5YGkgMDJHeYDqLqL8T+eCT1DM/
         oI/5L7/1gYidvxM8on3CTaVA6kq8baKBSuXSd12CKBz92fZghjcVU9Hgph5Vu4378wA9
         FEvG6Vr8oyLcQEohyenXq5TfajtOALQrPXLL3T/Nzrfv10CCavx9FTUHdMeUa9RpSiew
         grL0CUCX09d7A2O/smuEDcEbJyQMBVimnjTkvQoLgV8zJxlPj4VRselKu8IEdY+q4oNk
         yf+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612440; x=1797217240;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SzYelnPzjUWppunZzH2ofOAiYdjM9qaqB+SDg6FtKAw=;
        b=W4eb+ktLDv6FzatmeeSEkMJ/TRd4WdBHDYjS+9Koz7sqYOYUFvdUBDYU537DtTXBPC
         igQ/TnVngSVMajgHM6wHcVGy91WZh+Bgxv0kS48gloIy3Ib1UVIoj+xNPQbn1tp4oEFv
         ymBLJBIjt/LEC2SrQpHiabqFaAIjdgl4lqzA0I8FHc2Q4YlmjwCZIEVX28OwFqyipHOP
         sQ+9PNXbzQtvZWbQP51nUBjv7cIHQ5DBgZPbCijvUDWXITJSqTA2PiZFmPpywPAN5aLR
         LNdHTlepffPCO2b1pKnI9K4C/1KybE5CwGK1r/DcDOxZ/vgITmzmG773g1P6wpmNyLtr
         IaMg==
X-Forwarded-Encrypted: i=1; AL+hErGPRJSatk1JryM2FegBQT3qwIKyZK/+yy3IdhGS2eojVOsSWrt70v5zZE/TFUbTSm7ZorI4py5Rm8P4sqs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8M/vr/MOBkdYA0zSOFhcwnm7hX75p3wXHGwbajK6qht9MbQFdP
	uASMKp13sv5sqg/VJTp4UxYcFilDCZFRFwdg6ycA3xePy9pAsdfjfV7a
X-Gm-Gg: AZFdTZeOuWDTNhCezV8WYOJbbnTdsH2RmEL1i/SkzjZSidqOrgncpTX86SiuZtjdo1C
	WWPythMiriwO6rArv/tKXKuqh73XWflyx18EXRxln5FxtjapBnPx35Pf+PM2R+fS4ZM5q+f2WzZ
	ouLlrOZWy+zxBOoKiW3CTeq7VipYL2w1vjIza2HWQgVdUxvfP41z9TRreUibrco9V9hQux4rVqI
	1KBTYqAPL73XuYQolQ1iddj4jq9UEwpot/etOaSkk8sM0oB4oa7Dn+/OAbZi7b39hLqM388JG+6
	psrSgXP0NdjYk4DJMDNDv7/wqsTBtcbUMY0hUiZ3FbEk0HAMKmNICl112RvfC1VJaSKFbQa861F
	IDigOAWOqYIbKGTEvEm4D4gKbszoxf8Z5ogdbJtxHgtXmbzyXh54qT0WSXAkFKd7UyQZODloNlH
	+Dv2PphwO//K4KFVUypQT8ImW3GHsDpttbVsbUksgECHAgswfPDG4VaHYzELco6SGc5qpvEnZnm
	In+yL7p6XRRODJoFLwVjmnKBt71VgddOu9GWKkuDoy56Y4DdDJyZYJtkaRb+tR13XjsZ4SHP4Kl
	dqeAw4byee+kzI6hjcUPeGsGOUCaw/66fB/Sq0mhQEpheS3rAZ5Eu+t+AdSvm+E=
X-Received: by 2002:a05:600c:628b:b0:4bb:6651:9eda with SMTP id 5b1f17b1804b1-4bbeb8dc311mr184683265e9.14.1796612440490;
        Sun, 06 Dec 2026 19:00:40 -0800 (PST)
Received: from cachyos-x8664 ([45.90.55.201])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2d6aa8sm206779525e9.15.2026.12.06.19.00.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:00:40 -0800 (PST)
From: Sergio Garcia Macias <sergious234@gmail.com>
To: tiwai@suse.de
Cc: damien.dagorn29@gmail.com,
	dnaim@cachyos.org,
	habilerenturker@hotmail.com,
	kailang@realtek.com,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	patryk.dankow@protonmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	zhangheng@kylinos.cn
Subject: Re: [PATCH 2/2] ALSA: hda/realtek: Add mute LED support for ASUS PM3406CKA
Date: Mon,  7 Dec 2026 04:00:35 +0100
Message-ID: <20261207030035.10332-1-sergious234@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <8733v9lk3c.wl-tiwai@suse.de>
References: <8733v9lk3c.wl-tiwai@suse.de>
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

    Hi Takashi, Patryk,

    I noticed that patch 1/2 (platform/x86: asus-wmi: Add mute LED support,
    ASUS_WMI_DEVID_MUTE_LED 0x0004001C) is already in mainline, while this
    patch 2/2 does not seem to be in sound/hda/codecs/realtek/alc269.c yet.

    I backported and tested both patches on Linux 7.3.8 on another ASUS
    ExpertBook PM3406CKA (Realtek ALC294, subsystem ID 1043:1454 with
    CS35L41 I2C amps):

    - With only patch 1/2, /sys/class/leds/platform::mute appears with the
      audio-mute trigger, but does not toggle on speaker mute.
    - With patch 2/2 applied as well, both the speaker mute LED (F1) and
      the mic mute LED (F4) toggle in sync with ALSA/PipeWire, and speaker
      playback via CS35L41 continues working properly.

    Could this patch 2/2 be picked up through the sound tree now that
    patch 1/2 is already merged?

    Tested-by: Sergio Garcia Macias <sergious234@gmail.com>
