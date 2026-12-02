Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796188102;
	b=ohGlQGG7a5RzN9gjeUm/qjca/Uzo3Gt324y16Ls5k6HZZc746w+/2zxZvtT+F0yfVzUk
	 ed7sqy6ykbhJecrOo1v2oWUGUWnrFHEV0xDrjT8qtg+J1SMeVSzK88IDtf0ubmqxTFt9F
	 oSwsrvHBlf6leC64hIQ5K/N+c79ccLHkTMfUP4Tot+pU+6HfQSAj6W7/InyaW93TzTpDA
	 voYHQ/cK5ur6DOHY8mAHv84n2cuO4burxfjoHFfdeA6vjXqh/j+7D4nqFB/JBMb1xqgcC
	 Iw4FzCSO47rmdIucI5WeqzrQXxy1uu1nbXUDnwLjA0rU8nkP9uYuyaOWRayUMFSaoCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796188102;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=BwEhBo9c1Pu+0s2JRHqzCzoprd3LZZO5jmIKqvGIdYE=;
	b=hcIoyztRMKw5u/4GSNgvTiN9mbgFEOiah9AF4Z1Ri1JC6cjaNS0jEd2Mippz+djg4JDh
	 U9dnKaBnIfiHgrrbfVrfCItjflxHROLImUqta3Ep/Z2/3WeXIc5O5Gl54rAkZl1s2bpxI
	 qFHbnn0fuqDqniKGbL1SQpELXGI8LT9YJbJgbnBFCMqgUiGMasxL0O55yxvR8aW6DPvm6
	 AOV8Eilw+gZSL/ssI9sdKaeehaLBUzigaz0jEBNj7xPiV4FtAaxlnIdUtrxA6mzKcCbOA
	 2iOcl6J/sfD58fn9LJVg4gZsnCakJCNwhE2rXWSmfuJebsMhCKYgusOiBiwTcUHZ4Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=KzAKGthI;
	arc=none smtp.remote-ip=74.125.82.227
Received: from mail-dy1-f227.google.com (mail-dy1-f227.google.com [74.125.82.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42513606A68A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 05:08:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42513606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=KzAKGthI
Received: by mail-dy1-f227.google.com with SMTP id 5a478bee46e88-3282db206d3so449934eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 21:08:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796188100; x=1796792900;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BwEhBo9c1Pu+0s2JRHqzCzoprd3LZZO5jmIKqvGIdYE=;
        b=uE/kgy9tFgEGOB44uZCjPOMdP3d7rv4s9EBPi9FNyVjZe6w0fNwAE1MdPiCq1++mpB
         DcrctqpXc+jr2n5pZ7u675/Kxwc47i8r9Be7AdgsAN8z/7YYIUu3j1NE5s++VNhuKe41
         YC2e5i7rv0p/VT3xqWNA7wOTrck7roSRP0qn2sdoxRu+8VWVWkHI2k+mdeTIx4XFeCsP
         umk1mYqTCKhZRUpKmhFyEAbPV+RtOaf8BSO16YegvSEWO7+9slSVjRi19kP299Ffz2Oj
         65Em4GNAdtmdj96wtX9htrqG8VLWVm9UfeY4+iYU6L8L+7ZX3lADYcMn4shja1EYvjo8
         5EXA==
X-Forwarded-Encrypted: i=1; AL+hErGp7HYKC+K4j2OMm89yWqyKk/MEmC4g45E/vzQD7La0AdrY7PbTx25BewYRL5WzdszuaoeYZQ6DD72vuL0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+EhIj6w/z5iF0HiMU/uHC32+EAYYK2Es7MT6Xaa1paguYC7N1U
	eKXVYDn8neSlxAR/qnYS3d4oTg3s0BwQ5TcOmSp1hxgKrlyK4r3Dc+ziL4C3b1UfB3TjTf5fYUJ
	psOSzn9QQqPNCLO9vDEcdl+/izN/+UkJp52ECXKtF85OVuNagT3qeUuIgDX19hzJIIZNNromBFN
	0bgD0HbuspMpFM+9dbls5IM65grXaukbyJVZrBEbei6YcC1wLtcMvl9zkMxhfTGZ2PdmX5HeoUP
	SFjQdkd4Zg0N6gEdck+6Omd
X-Gm-Gg: AZFdTZcmjc1WH1ipnfAE4zNPgcefCkHObq+OkLHB2PoWx0p5SGCUDZwWAEXhb1X4LEV
	518VvlO+neYxPG/GF9zoIGCXbt3Koq6t4pPdShTphknNXXcugPOcWfYuLfYGoQ8RFH1b0kTD28V
	ZvOwek19Y3VbTPigjjN+xcbEFzOSSKK6aPZMjVHfxGKxo0qW7SKJsuUdqYB6HB2Qcp231TZ86jx
	Gux/EagJZtWxM/VmP2nXyW1bdFebAI6ZfNHeJRZ5eiVZh1pSXAOxfdsO0baaGbhCW69X4RsU1TO
	CEl+4yhNXDwXUGFOLORB+k0vYdfRCpec5yI36hbJaOuF87hC8QhA7un4uZLu6yCa5jZAQAbo0fZ
	xvHQH/mwiknRKhAzO7QwkPiIMjvsBZWUp1r4P0B35/d6ySKihKs+fO2awOEYhSi9olO9URK5eo9
	k47ZU2UZ6n5/vecNjirsuSt8LO8OcHV4+Z7sGS1e/m87o=
X-Received: by 2002:a05:693c:80ce:b0:36a:12c1:3adb with SMTP id 5a478bee46e88-3856f254a24mr40394033eec.20.1796188100046;
        Tue, 01 Dec 2026 21:08:20 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-385677c01dcsm6436223eec.20.2026.12.01.21.08.19
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:08:20 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so5437677a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 21:08:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796188098; x=1796792898; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BwEhBo9c1Pu+0s2JRHqzCzoprd3LZZO5jmIKqvGIdYE=;
        b=KzAKGthIs+TZS+G2DqEy1myx/zorENBnABU3ZFmn/ujT4PN0ZiLU6Kfq/GA1e8hxqe
         IyFZAlXYeayniuKuwTEotUVbLRsv6tk4RVlf0zEz9aO8iq8Fo6pCcdiXyloAfrZsmkUb
         XelIiPR5qUpX4Jky4OKOcAeKYCeWvbKudS/gA=
X-Forwarded-Encrypted: i=1; AL+hErF7kLPX/bdb1HJQERHlVPTqpIO8P2IT+ayw7YwoMyGo56EUXiWC1cJpJZR3Bcf0H8Z8P/4ofKpzSYLNmB0=@vger.kernel.org
X-Received: by 2002:a17:90b:1dcd:b0:3b0:9e2c:9b57 with SMTP id 98e67ed59e1d1-3b41c7c7a57mr43022924a91.4.1796188098289;
        Tue, 01 Dec 2026 21:08:18 -0800 (PST)
X-Received: by 2002:a17:90b:1dcd:b0:3b0:9e2c:9b57 with SMTP id 98e67ed59e1d1-3b41c7c7a57mr43022873a91.4.1796188097796;
        Tue, 01 Dec 2026 21:08:17 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad0a34asm60546372a91.3.2026.12.01.21.08.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:08:17 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Artem Novak <artem122novak@gmail.com>,
	florian.fainelli@broadcom.com
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	krzk+dt@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	robh@kernel.org
Subject: Re: [PATCH v2 2/2] ARM: dts: bcm2835: replace deprecated LED fragment on Raspberry Pi Model B
Date: Tue,  1 Dec 2026 21:08:15 -0800
Message-ID: <20261202050815.4066105-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261122101759.206056-3-artem122novak@gmail.com>
References: <20261122095225.200916-1-artem122novak@gmail.com> <20261122101759.206056-1-artem122novak@gmail.com> <20261122101759.206056-3-artem122novak@gmail.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Florian Fainelli <f.fainelli@gmail.com>

On Sun, 22 Nov 2026 04:17:59 -0600, Artem Novak <artem122novak@gmail.com> wrote:
> Preserve the leds and led_act labels when replacing the deprecated
> LED fragment with a board-local gpio-leds node.
> 
> These labels are exported as device tree symbols and may be referenced
> by overlays.
> 
> Signed-off-by: Artem Novak <artem122novak@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian
