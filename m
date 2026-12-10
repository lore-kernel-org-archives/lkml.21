Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920847;
	b=CuMsgK4pcmMmbsOSQHqnGyZScs1qLQ/V/+1pYhHpymyQrMNmoB+sHbnQdMqyWS12nISj
	 fykDlQtr+hWCTQpCQB15N91tNqw3yJX3on4/J5+ydS/oyWYtrguZz+iqWVd46EIv/7Qy3
	 kCX+9dN9x4byQYM53+1jIkTonDbndKseDrEBCCu6RAqrwhTip5id1pLLJT/kEeuaCIY8S
	 LG5vRE504t63Z+z40Qvg+vMi8yMhPKss14G5Sg+zAHTL2NwMg6SyQSNxRVQhYH9LklK/d
	 1ztwZNqx9gyxkEjcFqFe7v4ZIrn6/fLqfEk4ZrLUPzruhwM5qTA9To/wXRxGe8xGvNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rebCVvsTWLun1tQhIqqgL3zFwEi3jWPO7qSGRpIyPkE=;
	b=RLfe02cR8KzBAaFuXnWG/NQfv3doCNjl1RkB4r1ANtDviL8Qv836a76Nmf6Ig2TUA3Mb
	 sJfj+SrdDiyempPdxKDtoxOvt/tkLNVwbga6B+cOMrYDsas6+VdBv5yubkTr8vVCHXSVj
	 BwOj6v2A0CsLa/lvHIE0+YoOBnOF7OGaYa338uVk6nXzqQeowpwteKD0hQyvRGTpLYDVT
	 +jD268ypuoXCxsnF4s1Z7rtuNaNuVpgUPIo4iKh8EhOMODvb/JJd8wtGHGuGosBDn0NZp
	 VXXVbWXzpCezPSD4Kg7xcnlabrIGccQQIWchh8QNtLksAdyMV5Pw5noO8aGnZd3ezrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=RTEvZZ1X;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 487A9606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:40:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 487A9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=RTEvZZ1X
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so211695e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:40:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796920845; x=1797525645; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rebCVvsTWLun1tQhIqqgL3zFwEi3jWPO7qSGRpIyPkE=;
        b=RTEvZZ1XH45tCTY9wnvI94nsoXO1rEHwX8SXET8JPCvvMZY5pFGD1na/QfY3hrzapK
         tkeDDuhA2JgD90MBIJAaGcWHXn+FnbjOt0ESWcywVZ6k4d4NEaC8f6p8/DJw6KMKURBf
         TMxkRz1vetMIQGF1OsCfbnKnBEj/Ze7MLRpj4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920845; x=1797525645;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rebCVvsTWLun1tQhIqqgL3zFwEi3jWPO7qSGRpIyPkE=;
        b=f/EnY8fmuauggwx5kUK3/D+1wn90MhIv+jTyFTG52GOR1uQmWaV2fVSXz2pP8XQlHR
         CwecrTGjAycs8IXQjqdrtfgF7M6vaZLM7T7XyPay9B+lVL6beE8ybD+htM5aUmz8yxnP
         fdrMOpDRKyP1Bh3TusWmtL/Yxyrcf5VdWXD6g0fCIsV8lYc23/y7jJczQonjW50SBGVx
         +zq/MANytGQK4QK1yqLO0VY4nS2acNr7ye8N0RKE8xy9h0p1J4CMEPHUwQXXZhuWZUFR
         oEndV6YQQ1KB45ipG5nFpJ3i9FS62btwYoOyWZG7W+8BTQqbMHumNAwoq3ZDTg0LuGFJ
         Wi7g==
X-Forwarded-Encrypted: i=1; AL+hErH1N4c5jadPQuoa3HUwQCIKyJEI8baXsl4X25NJ+ixNoefvPUkjsl/UmNxkxE5Af0CGKKDT5BVADksWcL4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8XbfsBRepEvWMX+4THOXlTf+lNNKVK05QOjIYeTde6Z9vl/uwL
	NCgMZOc28/3AVyZ27icH+JgC6eZM7L2PWLshPXxp/HKVYzJEKYo3NenHaH9++ZBiRsk=
X-Gm-Gg: AZFdTZdrW1wXf4/ULZ4YgNSlqVFvYy8IYSk3oSclyuTl58eLoPegGy/kbzveihAWSAW
	w6Uc2XiAzbDeQ1u72ifhiBKj9yJNViEYGdefGctV8G4Tt3YABaYmxPZWMUiuZJPw1Ea56Lpj66x
	NA1jvMDQOujUxhTcsWpCxWon4fDGEmZzbTKMmEYKkZmE/Chb1eMacP+qPB6kXePIK4hLcA+/yRs
	5Na1ZXSkIAf02U/GH/IKtA7uJOhJ8Sog/wtGahYC0+5A9INeuQiFHIPD7sHZr/+h4s4SIpvt/MF
	TzCrBHZocKptri3loB4XDjJkAdiS4mH+H9izI3ysu9L3aspY4wIZjRQ3uBJghQFLLBiDKBdRh9R
	JdVc32etoClAWcp506OF+UAJjZSY/jvpn2f9Es6kN5NSShMESqa6Nvh6vml5KMoAyadtYH3cM09
	xPevdtin3wh8WD9gfTNcPmD5y0ta9Fs6/aADQbetPdW8q8okU8DPEd+iGw1b1ZiPvF7v3X//LtA
	mHbKprpOYiM5qDbiJt5MZp9jvbkW5q4at4RkU153a8UuX8MWXZb4P62T899xmxtVvQzlzJhywLQ
	dzKT9NkVemoLr9jxxVsQu9Tg5dOUI966k0jCy7dlLpAnr16gmhl6kNev4iOgrag=
X-Received: by 2002:a05:600c:c167:b0:4bc:4de:39bf with SMTP id 5b1f17b1804b1-4bc0ed48430mr115311085e9.14.1796920844728;
        Thu, 10 Dec 2026 08:40:44 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2729944dsm1124515e9.5.2026.12.10.08.40.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:40:44 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Herve Codina <herve.codina@bootlin.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	l.rinaldi@arduino.cc,
	David Gibson <david@gibson.dropbear.id.au>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	David Lechner <dlechner@baylibre.com>,
	Ayush Singh <ayush@beagleboard.org>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Hui Pu <hui.pu@gehealthcare.com>,
	Ian Ray <ian.ray@gehealthcare.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	devicetree-compiler@vger.kernel.org,
	devicetree@vger.kernel.org,
	devicetree-spec@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v2 00/74] Add support for dtb metadata and addon device-trees
Date: Thu, 10 Dec 2026 17:40:31 +0100
Message-ID: <20261210164033.645863-1-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260826094950.1088288-1-herve.codina@bootlin.com>
References: <20260826094950.1088288-1-herve.codina@bootlin.com>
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

Hi Herve, all,

A data point from a user of this series.

We use addons for camera modules on two Arduino boards, the UNO Q
(QRB2210) and the VENTUNO Q (Monaco). Each board gets a small overlay
that adds its camera connectors to the stock mainline dtb and exports
the same symbols for every connector: connector, conn_i2c, conn_csi,
conn_pwr and conn_clk. One addon per camera module (IMX219, OV5647,
IMX577, IMX296, OV9281) then applies to any connector of either board
with fdtaddon -t /<connector>. This works on both boards.

The one piece missing was carrying /export/ symbols through
fdtoverlay: fdt_overlay_apply() did not handle the export symbol tags,
so the exports of the connectors overlay never reached the merged
tree. I added that on top of RFC v2 (2 commits, with a test that runs
fdtoverlay and then fdtaddon):

  https://github.com/SuMere/dtc/commit/73d316776d9fceb2804bcad15e4409157b08d883

I know v3 will change the implementation a lot; I'm happy to port this
on top of it and to test v3 on these boards.

Thanks,
Riccardo
