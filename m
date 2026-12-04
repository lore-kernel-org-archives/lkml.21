Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796419218;
	b=Ar1oK1LMSGDT18TjIT51PWqHtOSqzM6R+nyR/mlsu19/6UtY2lrQAXp2+1E9vRrrJ6GU
	 oHjgXbYS4oRxSataNBlCdZ9OUKL5eeOadybZZ8FtHpRb+taU0JVvt6w+C0Dw1zUn3VqxI
	 tWh6ysTGwNu1Cc3al6Nmvvfz933m2R2WgEZjZNSpnDOYHEGVqWl947dEbb4OhuOuZtBt4
	 ascrX/0EQtZ4r8jwLs4VHvi3PBVBjNnkm9ZpBbI3Bf9OVXE17dPgTpkLloROna3z43NKq
	 SH4AGQw57T5gKBhiyAQglaXHjcSjSfsoRGm7V0BV11Z3RwFlPd8wXLnZj847OX0HIVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9WCWC3qFSt2V3nGcMUDlJYb+Xi5EIovDELu8giOdmeU=;
	b=TrE6zfsC8zOE+Sp88slz3kT5Jqr4WIO2rkxEVefIRtTkn/zTuQt1j0UvCvtj60BS1g4Y
	 HUZsB2hxvrRUX+tGvxnh9hUWisfrHfP1/QHJM2y4urCrqrnN1S1PlOfeEptwuyHcvOwm4
	 m06H81IaoF2D1peXSrSLfYPiit1Eb8pXSVp7sIyfAFvz1aXux7EdWL+1W3xOKD+TNdlpo
	 Dxsmr7F4RWAXEtRPixAQd8XfYlKy1Lq7tk4P0WRDl6XlVENmdQ39ysFrI8mwm4416YP0L
	 Oamvg62ZQOupfllj9eMSZMOZRfxgrFxdCKKiHIU6jeADKQPUow1wI/DqkdRM+yAhFGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVrcHTfg;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0000606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 21:20:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0000606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVrcHTfg
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f048476ab9so11627215ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 13:20:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796419217; x=1797024017; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9WCWC3qFSt2V3nGcMUDlJYb+Xi5EIovDELu8giOdmeU=;
        b=GVrcHTfg3NbRcpUTemojsyOR9ennv+rkXAFpf/7PiP6LjTN83W69ELiKJYGFL1NWdq
         Zj+Qg5D+8E+Wq+v67DwsurdKJTe2JBPXAPU5qJSvpjWu3acEYFJJg4H6mck9uETyAH+B
         dPcj1tj4pjZC7kCIOzF1ZqFy+CDy2UdSdiBtFVPDTl8rPHiJ6yxno4ueY/3CBrxIUoJ7
         691YHSSv8xQs3Yzb+Ot8zUM8JEm2WtcecnsDI2sMEW+kTpjBaAk4I79d5Y9B0+HB5UU5
         zwaQjt6JMSa8wpQvNiEgfbTmOphTaFpkGdLq1PjW0umCM+XAcsPNNzXKOVxMZiIpf6dt
         aJtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796419217; x=1797024017;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9WCWC3qFSt2V3nGcMUDlJYb+Xi5EIovDELu8giOdmeU=;
        b=bUqb+e2BIStxK9hpegJzbQfMdrfdM5lMrG60DqV3xDdvosN7CKOxmEiLLZxKjr4RT8
         QAzFVOO7X4RU4pOKrKFFaAmk2GIReDdiNVzcS/RKwulwwoH3hvKbIocs3JbiC54EQ5sh
         2rW6PM6n+uFs/jYVvpKJ0QMd0YiT1wRCvVSe/iXnmHfCOFjOFq24lp8q9MSvVn9tndKQ
         PyhVD60dwK6P5ziZZJ+KmkMHmFna+sfrOa2cUT/bVQyX1qFiQjlxj5xr9eePB43HkIj2
         QgsZ6hnnVNqqA0x+bMpQT13xZc62wcNQ/eGT8XxSjmmpaPVX8jpzQgunsRF5AhjEfHit
         HGPg==
X-Forwarded-Encrypted: i=1; AL+hErFX+gymhkNiZechD6/OHMPOkybQPJUA/AFaqZue4IbUNRH5NFYuUg474AgKdT1yQ73wfPgUMpQpx/OvlvU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHX6J3PHL/tQ6e+8QJkIZ1MA1dlik0cbu37a5oqvyS7QS+uHAwa
	WXfQsGcudPoXUa++L/4Rhq7BnJacsbPFSbRE9KImTgE3LwWqsg8kSDS7
X-Gm-Gg: AZFdTZe3ZNr5zM8+Dw/jq1uVi3G2TIL433viIoJkq9g5IthvKACBacgI5LEODtJhqNX
	BLFHY4RwmNSXBGgQnvvDvXtxqlq9OqehcrdrHAJk8A6MGuFc+abkppBA9pXDuP/0HsJop55fsKS
	PnZwQs4cvfgeiUmTK8Sfv7jaI03ufQ/IV304oqhtGYsTTWcLMoV0I+JkzYQ3B6rwJKkatgYMbgK
	gzfLwJSJz4y4qXVacu/PmwpO4d6CFSpJoYPSSQxZ51gK3NUTT6TsL6W4o9nkLDkCWuGopvwaZsO
	gSxZgsw8UP9Dif/kOThAtAHA+Q/pAfMhum2GoHEdq64XCcDXoX/zEEINUw8zGF7zCGrfv618S2k
	Ptz/BWM4jjLs6ebYw4bDcEhrPcxdOXjv1I2de59mZBAuSUiEBpoAytyn45iWSjcgIt0jw5/+18s
	OvzoVMV12FvcDw1hAe9ErYcC5AyxPpzw0U53T890w2dV15cxcJcSJDHVhhuHMRQi6V0mHlUIGZE
	HAHju/ujbbOhwg/jnp70Af5yrS1OFLlu0fUCgDonAJY0MLakuNCvioOh1e9APj327bFjX1Xi0Jn
	oEGOFMYguUJZG6x75G82NMS0yGoUo29LEKj8
X-Received: by 2002:a17:903:908:b0:2e9:8505:5471 with SMTP id d9443c01a7336-2f1b9eabbcbmr32135065ad.7.1796419217243;
        Fri, 04 Dec 2026 13:20:17 -0800 (PST)
Received: from DESKTOP-NM9EKIA ([2001:e60:8509:32cb:87b:3644:198f:9c15])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7967a2bsm18102185ad.68.2026.12.04.13.20.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 13:20:16 -0800 (PST)
From: Joonhoe Kim <26rote@gmail.com>
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 6/6] Input: aw86927 - stop playback over suspend, close and shutdown
Date: Sat,  5 Dec 2026 06:20:14 +0900
Message-ID: <20261204212014.1760-1-26rote@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261124045040.559317-7-xiaqinghuan@mail.ustc.edu.cn>
References: <20261124045040.559317-1-xiaqinghuan@mail.ustc.edu.cn> <20261124045040.559317-7-xiaqinghuan@mail.ustc.edu.cn>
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

On Tue, 24 Nov 2026 12:50:40 +0800, Qianhui Xu wrote:
> Park the chip in standby on suspend, refuse new effects while the device
> is closed or suspended, and assert reset on shutdown.

Tested v4 on a Lenovo Y700 Gen 5 (TB323FU, Kaanapali) with two AW86937,
on v7.3 with the whole series applied:

- a 5 s rumble on both motors stops when the device is closed after 1 s;
- a 10 s rumble stops when the system enters s2idle and does not come
  back after resume;
- short rumbles work on both motors before and after s2idle.

Tested-by: Joonhoe Kim <26rote@gmail.com> # Lenovo Y700 Gen 5 (TB323FU)
