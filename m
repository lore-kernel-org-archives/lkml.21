Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315118;
	b=BU0+/7EdYUoJoJWZ6Q8s9OQgYkE5ZU2By3rZn3pgRUrX2q0Jdwm19PTxjtLPFsaO4kB4
	 xZ1MVeNESn0Cii8zzYwD67XKyQrYps1pkk+pCaOxAFS9ljh7ItMVs/0LUu+ONeRuGexud
	 Dx7Nh1JDVmjhdTzuRoE1DrJNLPwOFGCVgyt7eh9L+m16E9aYlFEdkwHd19vmpTb14P4nh
	 bbVYvMOyxsYEE4ppH3JeNbr+wM8eImyd2JDMmCUhWWggtFuK78rX9rvCL89Koh8jdPO6f
	 5/jOS/HWclq+qZTA/Dqpux5MDXGEggzv065qf5skAiOWG6H+2YX6V/jLC2zcCXFJzmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=ZUesBoVbpeQldSA4uYXlwHLuLUf230sPKJckk0WOtkI=;
	b=Gt9fbFfgiwhOxBfXuk/RapeBaXASnUz0sMeR3NIfEffd3AtddthvMQjWm835YJnCi2pX
	 CEUIgDDuQrBEpx3pINhZuCsgbLPQMnt5Gx0bvl5cesQ1yc10UvHWYizYjT3rZm2ZG2QuF
	 4W19hl6wPmpwAKECkmGRxRdpzUnKI7if1Pa1AgQ8iIIg9Q17IjZKAZDjoHci/EqDBnhzC
	 eVduT14r7/Xy7o7FWO0myluAF0qoFqUZrXuC4abOzRsyYAoTwCJH4xwJTo8t4dat/IQtu
	 Ve6y2neJCoOcOmV+yCOgzgE2qfY5WfP6EwMjIOMI0JGXczSAqXKFQdsHVXeWjPgwF0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DSDp+us4;
	arc=none smtp.remote-ip=209.85.221.174
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com [209.85.221.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ACE4606A332
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:25:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ACE4606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DSDp+us4
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5eac01ff101so5482500e0c.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:25:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796315116; x=1796919916; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZUesBoVbpeQldSA4uYXlwHLuLUf230sPKJckk0WOtkI=;
        b=DSDp+us4/ZgQsHt3Xc92r665AP8ahLxh94MhhyDaD3rPX1RbKrGCtYPQw0Ppjx50Mv
         I58ezlSSxVdUZneYdw444AVD97S0OPiYnkZaHVGgMLRnWygtjTCxX6LUYRJ/Rcht5IZk
         XseswqB3AfEk8kN9JGf1fIznata6mFjt6daQEZtnw6Bg0r37DDcJHuk7ILPOPfBAOZXS
         y3XxHMVp6oxp1bkxzqQFl8AcVoi4bdC7yvcXGXzLtrZT7DTwfPB9F7HPWcnZuH2IPh0h
         Gcmq3s8kJ2n+Et2mw1SZ/9lYa7TKYpuRTCv/QarwCkq1HgaOUP/X9Ww8JzVhIpRZbQps
         Sjmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315116; x=1796919916;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZUesBoVbpeQldSA4uYXlwHLuLUf230sPKJckk0WOtkI=;
        b=VoXALQM2eknmv+LFDybE/2ZcQ9xDA9+CRr/NcgWlOVx2o+7U/swFzKxTPUpu/ZI9un
         FPFmg2LgCb4AijZkArJiHPdGynjZGCyVKKLITWLgeq7fd9MNprqac5DhG5ISumRZcw0v
         Ws3V43vbALKYEEOlp1Eb1Tc52LdzQ7n1g36jWOOgtm9hBGazMP/EEFpFPAHJNfocxuUl
         R/BzuejHqbp+iz7mXnpeYGAwdrllGDdLEzkRWjoZBmAc/SWv7B7zh22h8q5KFNL4DBO+
         pknG4qZVlazsVMKbNl4xG0yiIzLIOBoLppd8gr7z2k4tSgoHEpNwf1grjyC+FG0IHfjf
         Tp5A==
X-Forwarded-Encrypted: i=1; AL+hErFz7dhER/uyx06MBnDoPeyQgccGscYD+1essQBSZuuU4A2z/z8eZA3vlMFSYn2mkSIpxYNWmzVzpOt2KWM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9V1kgTBwZ8Ov8fiXs2yhEUDtVFdJA64wp9btmlhF2AKvRT0WbY
	NWHMKcYQR+fdp2grI6LcH5Uw/hDGVrhyeXB7P4uEn6Z1xUXzsaDT7D0Z
X-Gm-Gg: AZFdTZf0wCdqHcs6iX/1ysbXP2cWA5kbcFr5DTAw7cLcPztVPoMAYzKYVwfXM3toLET
	XIme5mqVgoYiXU+ayMfaY0f2kA4QtxAzZOceujJGmBXt8zenpYYkDAmn2d0segwBifSzPdfCG9P
	QwAfjkYqjneDPHryFVUhIVvUeyyJElAOBduvXuZr5EXoBVGV7luRAUKdgVK1FNLcqrEy/cI3vzC
	LFsluLq4WmS796FZzgN7iFQ3JMOJK1aBo9pswztRqYjU6TRdqXJt4zUFuiwicfvuPKziyX0ILRw
	5FRnkgQw34ehDAe7scnt13tEDLgDCazekKCfx3Su8dkZcViTWJN8Ok5OMZK0MaNocNsNFCLuM6h
	KNn9Q7PONOeETISTc0hkeSHeSlrdynnN2Knp3hc016GM9IqNX6PLOoVg5G6eFC+4jWS6aznCBB9
	kMlPCN+GDEfGNREhcBFRe8zIwMT3S7XaAF1kFE+ggD62sgodt/MU7d6KUW9psOdJw+qbIaI/6wH
	apeg9v85aVTeZ2BFA3fHfr/8k9djBdI/oHjJV4E+TBln1HG3fZsAnJ7Bf9KIOgE8LCfx5ZDT70B
	SJOEV0WvJSp23veWdpQ2nDBqoFEbo8Es+EJsEeATpHTf7gEHqAtb2/wfRXdzohFKAkIr9JyWUre
	tPShF
X-Received: by 2002:a05:6122:4686:b0:5da:9b81:1aa4 with SMTP id 71dfb90a1353d-5ee8ae8f5d3mr26736936e0c.5.1796315116559;
        Thu, 03 Dec 2026 08:25:16 -0800 (PST)
Received: from AMD.home.internal (dhcp-9-244-10-60.gobrightspeed.net. [9.244.10.60])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5ee8b4335e1sm43471540e0c.1.2026.12.03.08.25.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:25:16 -0800 (PST)
From: Enzo Adriano <enzo.adriano.code@gmail.com>
To: wens@kernel.org
Cc: andre.przywara@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	Maxime Ripard <mripard@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Pablo Mazzini <pmazzini@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	Alexander Sverdlin <alex@sverdlin.org>,
	Jun Yan <jerrysteve1101@gmail.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Cristian Filipescu <filipescu.cristian@gmail.com>,
	Norman Herms <dockseed@proton.me>
Subject: Re: [PATCH v6 3/5] arm64: dts: allwinner: add Radxa Cubie A7S board
Date: Thu,  3 Dec 2026 11:25:13 -0500
Message-ID: <20261203-a733-dt-v6-10-reply@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAGb2v64Z4ScPVdZD-tpQLUaPHDXo0yYSAmQ76eeb9gfQ2B-1Jw@mail.gmail.com>
References: <20261126-a733-cubie-a7s-dt-v6-0@gmail.com> <20261126-a733-cubie-a7s-dt-v6-3@gmail.com> <CAGb2v64Z4ScPVdZD-tpQLUaPHDXo0yYSAmQ76eeb9gfQ2B-1Jw@mail.gmail.com>
Content-Type: text/plain; charset="us-ascii"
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

> > +                     reg_swout2: swout2 {
> > +                             /* VCC-IO to the console and microSD. */
> > +                             regulator-name = "vcc-io-card";
> > +                             regulator-always-on;
>
> Shouldn't the pin supplies handle the dependency though?

They do. The PB, PF and PH bank supplies and vmmc point at SWOUT2,
and sunxi_pmx_request() enables the bank supply. v7 drops
regulator-always-on from SWOUT2 on all three boards, and applies your
other comments.

Enzo
