Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351061;
	b=KNof+qJZo+x9NR4ouORI2ih3E4eosOxs7hiAF2I/ZLY6RQk6rl42/yqyFpzytsW04jL9
	 xR7gCNYlF9I93k1undRDl2hKzQqbrd/LNqlpXOPZiLdTyL85iZ03ytoLDRMmKJUKSgr7T
	 du+uAb7HMk7vPuycwoYp9+zgHaSZwwVL8EgGeMnZK5F+6TF1lKq0MIdEQHkqwJh4oJ7zz
	 3sUO0rmtB7FqaBADgTx51+ioHB15dG7IZUImtJTeINz5MAynSumKvDedhDaKPYSZpavJi
	 510diuLS6v/uQj+wSUmGSrxoYK3KFGl1FodoU6XYLM5jjrA+aXbMu1jRvO10CnRVNtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W3jfKerRnJTrKX/96NheOQaHsK6WIt54mECVRR/4Q6A=;
	b=L/10LU4xNPPu7MZ53U6dUeTHx2cpMwMxxPP3kAuS/Cbar7W/wi0xJA2rYXGJa+gRTNXa
	 3oXLBRzFus3txPUG7Tk80Bt++XminsbJUHqKXUlRmR4y8OSHF9Yj/TVZmNQFfQgexGAiO
	 1QCWxixtlOzetolEcY4cXnEIYod45zFXvKQP2h00TQuaTRyV0LFnb8YN4OihD7BHQt1gk
	 ZWpTVDdCId0ceXbFLhqkrZ8JS6l+vrp0mVZEo48JlZsj/yNxqh+8ILlr8BEehBMWRdp4f
	 piCNSmdmdZqMJMHOUuCgCxbo1vdgL1cuHOhpApTFgP8lhQNpu+293svLzkZFKo9RFlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mfq2Z+kJ;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AB00606A336
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:11:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AB00606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mfq2Z+kJ
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3874cf7625cso1278918eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:11:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797351060; x=1797955860; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W3jfKerRnJTrKX/96NheOQaHsK6WIt54mECVRR/4Q6A=;
        b=Mfq2Z+kJxtDcd7ZFZU74RFCje5YvHcRiGAaZ2MasQVWD/XwlIphiRTvEt5XvB1l7Pb
         qO1umdTDWMfSmRLKg1OTroouFHNxspfoN744FXrm1D3oUzt94ZT+ECdQR7Mx0jmPQC3X
         8z6KrJzcYafEBg5mZSbFqfzyS7JJ4ikTN/9C+3h4InO8Di5n4IOqQu9k4v/XMTVmlBpe
         9Hd3uFPsIgWa0gsjOxswMjZ1eAJqWG6l5J6qJY3ccTxOaxwv0VgsDU40W6jiwyWu/nfA
         wRWiur37W/jLIrHDfXXdx8aMgvt4PHHQQPbaFZuAr+20ofSLAQRl1NEVvrlRCSkOX6pd
         X/Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351060; x=1797955860;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W3jfKerRnJTrKX/96NheOQaHsK6WIt54mECVRR/4Q6A=;
        b=ooInwgxSb+IKYk/v9Tw4Fwhx+hVbnlUzI3oNqghwMqRFUbfX4GrKVySEXMDJh8EEW4
         2xYwQjJUZVtGtWi3JCAxXkm5PXThyQoVF4XNPuTgXxCW0qBGK8CdODgfeL4osS+nryuv
         VA8mglD6/Xiz7R9UKUowCBdnEe32WwSveM4ctuA0wFHro/5urMpAiaWY/AIajKmymwfO
         CVA6msyjjrpJ9kJv1ebqu6N31mT5h46d9j48AuL8qXi5QJ+EXIyZPDZcpanglJbJP+jL
         tdorybLghjAOrNeNmVENfrWls2o7V4/jifXjLy+sUZyXyssfQXqQY/Hd5ban5fA8olCB
         qHbw==
X-Forwarded-Encrypted: i=1; AL+hErEWI+ZdCTdN+4nyfSQCRn98lc27IeiyDs3Qh0cnck39RIn6x8x01aFBgA+xdzMvW8OK4JHzLlDLvDTgoVs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIyqbbrr1SkqHuiKoGCPqwokatzbqroFatoj7QPyOcGqO0CyO1
	TXPsGMoVpxhLRP/SeaRb2d8mMA/fol6ItVonbpHKnaBwJ/sNB3cIZkqr
X-Gm-Gg: AZFdTZfTkKihNNIRNPFzjEJtzNgmJ2d2X6BR16NkyNcXFqFa1x9eyC423a+QWWbCB1w
	Vn94oOXt7axuagaTMbcgDRAWToyAF5xXrFXAIYR9tI4A9caP5Xw/5Gn04WaboVusn0gKQ7oFgIG
	ltqzH38Nx6VrqVh3X78IO84rPNuHmBck2uRrWsO+QIx5/GBPlT7/31TWfre3Eo+lNMKHutdC7Ei
	KFY8A8iiH614mm1l2/4oB45+FEBoc2w3WRooMn5JRXvOItKQ8Q7byNwD5V+G2QfqezubdOMGjf4
	p/pYk+2ScF56mXpIdZ1bKwxjPukJwpSx7wYEuCdt3fpeKttXiEvY5F3j04QIXE2FXKhL7xg73Gc
	Wk4AJadZQxgu0dhzzwMHz/G317jB+8eJgX6wRaGFNRd7l+2TNtrzyJYbsrtsfdyoU885LxGSOeD
	t9vL7gp7e/nSiul0+2vMZvVISEBtw5cQ+Yp80zNKsZmFymkgsTxMtRoI7gLWFTNBFqHKuXFXH/E
	JZhUjKJqgzuZbuwMtV83Aid4n7b7roSUBqyZzHzEx5Uvzj1ll6nBF5sR6Dxx14N/f30viz6RU0L
	Os1GHCIr7jv374/4ZFpO7otN7E77tLy3kbhyBbYgnazofOi1xjusg7vfukMzJwArjzNyDkLX5BM
	=
X-Received: by 2002:a05:7300:6da0:b0:389:abd8:9f74 with SMTP id 5a478bee46e88-389fc946b20mr14019120eec.21.1797351060483;
        Tue, 15 Dec 2026 08:11:00 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4bf343b5sm2060113eec.15.2026.12.15.08.10.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:10:57 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 6/8] mfd: bq257xx: Add support for Southchip SC8886/SC8886S
Date: Tue, 15 Dec 2026 16:10:18 +0000
Message-ID: <20261215161023.2055073-4-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215141210.617139-7-jerrysteve1101@gmail.com>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com> <20261215141210.617139-7-jerrysteve1101@gmail.com>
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

Hi Jun,

Tested v3 on the RK3588 laptop with the SC8886 (manufacturer ID 0x01,
device ID 0x66), on 7.4-rc6 plus the laptop's own patches. 6/8 needed
its context fixed by hand: 7.4-rc6 still has positional i2c_device_id
entries and {} terminators in both tables, where your base has
designated initializers and { }. Your + lines applied unchanged.
Our own module-alias patch for bq257xx_charger, which 7/8 replaces, was
reverted. REGULATOR_BQ257XX built as a module; the devicetree has no
regulators node.

With "southchip,sc8886":
- The new ID check passes (0x01/0x66), bq257xx binds, and the charger
  reports "Southchip Semiconductor".
- Charging works as before. Power came from a 5 V USB-C port (no PD
  contract) with the DC jack unplugged: online, Charging, 0.19-0.26 A
  into the battery. The limits read as before (2.496 A charge, 3 A
  input), but charging at those currents was not tried.
- The charge voltage register went from 0x21f0 to 0x21f8: 8696 mV,
  the nearest step below the battery's 8.70 V, where the bq25703a
  layout stopped at 8688 mV.
- The charger and regulator modules autoload.

With "ti,bq25703a" the charger reads the same values as before the
series (Texas Instruments, 8688 mV).

Tested-by: Weihong Guan <weihong.guan@gmail.com> # SC8886, RK3588 laptop

Thanks,
Weihong
