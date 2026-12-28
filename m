Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798416126;
	b=CS4IBSwA5X2JBKQgp45NRoNpcV+FntAcMelB7Z91/NC1U3aNDNqbfo2G8cluoFe5lKFE
	 Bi13iJSQr6HtPJUj2LJhOuOnNxR7qYkvHiP0fQ7cTc/ZTdtMq8Ile1p7ax3/nyxJ3VfjC
	 hvZC64pxnDV/mQORVNBzdqIKfilmk6Y92TjQQ3/1a6FlRv1bKPuc9zw3NTjP92ZAomycH
	 O+Mo8VFWatJdhouIQvJrg07BLHrH+MjsjuQcGFMAxuODNFAxXVEoBD5qBJ/CnqUQ4HnOc
	 GksqZJAgbjm1eLyLj3pt3a2vF66P/P2xgNIdbjJPg09RSieiHIdJhxuYb6q41J2lGyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798416126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q+dyBAKx58idL0BxPQp+qajWulMjYj2LUHAm6RXYDT4=;
	b=fKjqODu6XXP0Tag4akMZ6yz7EmkH/oWFgGXcFf6umjlgmqINacO4oxsiCqkIpt9JXG+/
	 bKlOsk/kf6ioDR2EHfGgcn7XUMc5kgjL7jcxDqTHh7pSGbE3FPB+aN3fgv9yXiGdayNd7
	 rzb1zovydYWh881esUrbfkmVNy31PMmpYntcmGBLz190t7zPjR1wkjl/Qw6Wn0ByI9fkp
	 xh21+icfmPbw4Zx8WEI3k0LXZGw/uct1SrYBLfbhhpBqhUGEhwSihcVUrldVGVFi+tyaf
	 y+64xFXukVmX67tqoUt59hfykzEbK13lS1AyyxbD/fjfPxbc/Ua728gImeDkpEhCoCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MT767+PP;
	arc=none smtp.remote-ip=74.125.225.138
Received: from mail-wm2-f10.google.com (mail-wm2-f10.google.com [74.125.225.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12CB8606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 00:02:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12CB8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MT767+PP
Received: by mail-wm2-f10.google.com with SMTP id 5b1f17b1804b1-4bc0a1df570so11463105e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 16:02:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798416124; x=1799020924; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q+dyBAKx58idL0BxPQp+qajWulMjYj2LUHAm6RXYDT4=;
        b=MT767+PPVYDfaR5oQyRXHpovKv8BQHJTSVF7fMjxsRltloccmsaU9fsrzPnoHlfldg
         rg5X0ejuMqePDLAl4WN1IwL+x7bHanF9sC1NOwOfGeXH0PBAkXABXiP3qigmrob4VQKM
         LaLUMek1kuUZH+EFt86Sl0IZdbkMGl5MY/d48BBuKEWLJEo8mh2Y4ak/cqKJ8IO7KTeG
         JUtlunQ09ectE13l2ev3cGydmdcHc4iQY1KrzvBc6DPpjJ58t2x3lFtIXGMZJrfiIimA
         Kh7lzCtmsxrCKDpAOEBByWCCdBGjO6b3zqiMOFHwHuTYiuKmZjFxX42OLskyjnjrCtFE
         M4Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798416124; x=1799020924;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q+dyBAKx58idL0BxPQp+qajWulMjYj2LUHAm6RXYDT4=;
        b=1duC6GJvfvBAilBrS4N22LNdrk+hbdK8RXhrZaCVfvktIirLLv3WtJ16gmnYaaNnjt
         o/jGkT7zSUiRFIT/j4dL2bjCuCPCUrXbjJ8M+JFMySeHPCBUDGI+nuqJrhEgqizr/fjB
         n/DdPIBnJNfOv9h6TWUhqmaj6/tSTsAaO+q6j/hEL+39WAlBA481dlkc7Dt7dvINdh9H
         ZnJLs8QU1fTUfLlIAeCDHy0ZlAAuhUM+erf+evYOl1mEmx3EOsSGYetKTUPQGGrrlbzn
         c1yIYqhRL+fPTcijgflcQhF84ZVMWahCXv196nN3/ya0pPQu/AqR49mgnpF1wKCn5k2g
         S2EA==
X-Forwarded-Encrypted: i=1; AL+hErGKCGyiL9p1KFJo77XPYS2cTdc0/cgBatgB1mwVBkqs22ViBn2KpaiQFtHZptMqMPL+WxgtU206qSOUWwk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE43CzL9MO2EL0tPDK8C5/eTHlWtlNcV/7eOoYZixhq/PcGo6Df
	0RH2qtkYZCHfggvfuHvhWhUvHFL2KSxS2+meKEGCKWUcrUYzxHHG+ctU
X-Gm-Gg: AZFdTZeB+4DM0G8VStMgcY3QMqY3+3+EyssCUjgu7e6S7X4S6uaH9KoTUg46s+pQ9TF
	fpnakFWprHiAGuiDMfg5VDT116TCESlvY6oUVX9StAIgR6tAVlOgL+KCe5Lbb8RbSa7zTf0EzaO
	yaI1fKqABZkK45WtmPVPctiyqcMQ03mn/0vwTHbSEKmuPNHCdx/JRMLvlHa7wymLBWK42VFED8K
	RWgurAK5v00mIMGv/YEto1TL6Ynd8TDju9G7K8BoatQyfR6K25BPEbhv0PM18FeS8LO394Ah4J3
	m/TZPoLGdKozwAtUVPBL5KffCMmm5aQ+Cf8qVDQi8YKQFd1bCZAmOYMYukZrN7Nvu9S2oNsz3qx
	ejNS8ec0iNOkiR9PWb4LHt+kpUpnHeGvLRDKjRrOzGudjtG3BcBHO9Z5u4AWOdE2jBRL06THEld
	N24i7uPvViq3Pffdlj0eISriK+u7i7DZDDM72CaZr/zPracIkvFxaMlah5fHRd4oLsaFqTTy7K4
	FRPUHHA8sWtsBZm1tQgP1UwAjQ4UgbhV8y/zmWuuXoIxSPbL4HKWljbrSPdQeF7cmsNZ37ggmlI
	FbA8WlyfduqWl3GSJlKzoWewSDFA9PudLPvpkE73vqiT+VDjLKI0D3RYEcMdpx5lLGj93iwq6qE
	03yF6CdIw381cSQ2L0f0LsSzU/haVI5F6lQ==
X-Received: by 2002:a05:600c:a00f:b0:4bd:c852:6e34 with SMTP id 5b1f17b1804b1-4bdcf8c1cf5mr303168655e9.17.1798416124147;
        Sun, 27 Dec 2026 16:02:04 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef7e07b22fsm56396817f8f.44.2026.12.27.16.02.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 16:02:03 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: alastair@d-silva.org,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	gregkh@linuxfoundation.org,
	stern@rowland.harvard.edu,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: vinicius.eduardo.pedrosa@gmail.com,
	paulojjj@gmail.com,
	arnd@arndb.de,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 5/8] arm64: dts: allwinner: sun60i-a733-orangepi-4-pro: Enable USB 2.0 host
Date: Mon, 28 Dec 2026 02:01:47 +0200
Message-ID: <20261228000147.3435458-1-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220223254.3478569-6-alastair@d-silva.org>
References: <20261220223254.3478569-6-alastair@d-silva.org>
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

On Mon, 21 Dec 2026 09:32:51 +1100, Alastair D'Silva wrote:
> arm64: dts: allwinner: sun60i-a733-orangepi-4-pro: Enable USB 2.0 host

I tried this series on an Orange Pi 4 Pro (8 GB, Rev B) and USB 2.0 works.

Tested on next-20261218 with, in this order:

  - "arm64: dts: allwinner: Add Xunlong OrangePi 4 Pro support" v4
  - "phy: sun4i-usb: A733 USB PHY binding and OTG bus clock" v4
  - "Allwinner A733 AHB clock hierarchy and MSI-Lite MBUS power domains"
  - this series

The onboard hub (1a40:0101) comes up at 480 Mbit/s behind ehci1, and so
does a Kingston DataTraveler plugged into it. Six reads of the first
128 MiB, one every five seconds, gave 38.7 to 38.9 MB/s without errors.
The MSI-Lite domain at 4400000 was on while ehci1 was in use, and
nothing was left in devices_deferred.

What I did not test: ohci1 only probed, as I had no low or full speed
device connected. This was one warm boot, with the drivers built in and
regulator_ignore_unused on the command line, so it doesn't show whether
USB survives unused supplies being switched off. ehci0 and ohci0 are not
enabled on this board.

For patches 2 to 5:

Tested-by: Alexander Grec <alex092lap@gmail.com> # Orange Pi 4 Pro

I saw that v5 will go back to the generic compatibles and drop patches 2
and 3. I have not tried that, but I can test v5 on this board.

The test program and this mail were written with the help of Claude Code.

Alexander
