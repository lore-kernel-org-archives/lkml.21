Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979665;
	b=EzXsfC+64zLU0c/r7FC5tPunvZgv5HEuzBfeD42Vhb4PplU9+0aAu6w9bbs6sEvay7CJ
	 ARqNONXL1BF67mLRor6Oy96IRxSmRzeZZW6AQavtPTOV4NdrYdAd48swYXknRa7MKeGTB
	 +H6DloL0YekJq/YxzZ9oBVF+Fw4y5+UXK2S+fRv8m5FgAyCQARhznZW9Vcf5Xv3rhdw6d
	 QwYkOtG15Jn5QS8/qaJpw28oUSTzHWFS7Ae7+KVqjjfmSRbrqH0MIAcc4zx/Dbn4m6hLf
	 HruTQRcoPyKgUgRL8xk5SEz+AY6/S1hk9AJJvvjhVA11ZGFKBFYfd9ce9tLCI8Epr1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=7TvThrvAxyQBxn4ivjVCCq5iAkt+jUN/xjEr3FF7n7A=;
	b=u2/lKS+Day+/ftAsRPGJe1qo4gvEODxyJ3P+QiS7MrdFbp4NGqFOlptVK0tXuVFQabx7
	 MjPsxSV9vxVXwLPHUXwQa8xDU/sHqEwhdmk2QuNMozhc9HPjPnU5moZ+uKTLSxgCmFAV4
	 uwj5sWUPCjogrE+sR9/V/cIdkYGvbHPHAuly4vOVVKNBl/oIY7pMY+5tZWE5FOorwPYqa
	 184M3Dy9EIFJKhwNH6x9WFnUzkngEQGnCUyQHZGb+pxodN2Q3YJYaJH1i/rjnuDIldrro
	 RCTupFG7fADaGRo7RXSDHajP5olhD1dCokH/wlePACi0wF50PmUuUn9IdjYcf07B0/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z2dq1DRn;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2556C606A684
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:01:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2556C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z2dq1DRn
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f3f8e00920so2500605ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:01:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796979662; x=1797584462; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7TvThrvAxyQBxn4ivjVCCq5iAkt+jUN/xjEr3FF7n7A=;
        b=Z2dq1DRnVgwa8iPqp2YfzdcVJ1qPTaF3wHl5XyDqJIZ2+UK3ADIA9iiVpdaAr//vMd
         ZSxn4RuErYs+p/2vRBXFRUPD5356huRaqdcHv7V0Ft3BXp11WZ7+WSDvA6XqZ+YMuvTi
         H6BZJDC3mMzMPpR4gDPdXW8XC0sKpAeBvs6FkOhPGfbrj4pzzDbW3s0gou0f2cCKDTD1
         m+in5dkVD34t1IfjI6N20cx5gRKOjo6F1aufx2P4ErzPHZA2HeatSpSKOhn22E8/IF3Z
         TQOvFT64ucAPTxASVN1Q4Opjc48wZVQ5r/l8r1kVCn3l3FK0azAPerP4PWbwV5kbk7Ca
         y6xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979662; x=1797584462;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7TvThrvAxyQBxn4ivjVCCq5iAkt+jUN/xjEr3FF7n7A=;
        b=RoZJQ4f7LQ+0qS947Fl3vUe1px+QzS50a8SvnrQZPrIHvoTROrd2ZohEuYEpkc1U/H
         FejfLtdixqtjJbrGddMfRgZfsZ3g9QGoqjB8D25hThqd88LDIQSpwPacDUF+xePAfNKp
         /d193fv6JCa8GmTnQnfCcsg0h3u0uzBKi5lKXuL8kLfv5VwQVDq6DolEFqI4nkKZtGdr
         WLT3Uzf20hpFucUlHG9s2Jrn8kdFBH96mF5sdtHT8uFFfm4IOeJA37us6OpO5TsvSFJk
         no0SOD9IxYspAO1hvW8gROr37Iwtw5LLSylMMxJpC8tLWtUblAS5vlCBcOr+ffmRsSIu
         cymw==
X-Forwarded-Encrypted: i=1; AL+hErFlQQgGMGlmJFKct7aDFbnKwYdr1tkfuRzH2kb14FQAjqE8hLBLXtExQtQ0U950SBgJCnbhvaFFZuTAnxE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuSrb3E6FKk9FmaB+jHRye0C/r4uEL6sPf9Os6Ygs+5K8SmqiG
	/BsqGjgJb5jw1vz/SQjU4d7Ni6SVVdQg3/iR+FGN/fQ1Mte2ATYmP8v8
X-Gm-Gg: AZFdTZfUiAEBcba95G5mceijFcb5prIJK9jGGt1GDedAPyhutq9SV9zTJB47sU6STsA
	GFRaoQGyH8wA7Gr7CFbqBWS3Po9p7HN5suB+F1OXC7r8wi3f398+CILWHqI+wb0J5z1OM1mU/2k
	cCpiglvfSTylukrTm3AWxR4cv5fMzo/zUcArYVcQ+eP1Eoz3IHc8h1AkNJJ+HrN8Pbotwf+h6Ee
	HFPFhUEFKtmn4xnFcf1M6/0+yi9224Fi/cj8AeuR5PxcTMregfwYF5RyuErUHcN85bXYcqU9n4B
	Z6HRnj7f3OuURE5ER/5hJqAqgjXxuaAtne7Sq0+BBY/LlgNA9DGPdpcmGpuAZ5v6ejCb/vg9nz/
	XnqMhsMl7koXl0BSkAV+YyXohxus8xInJ7oCziRuTrmsMfoUOL8HN1bxAKF0e/9Osw6ApZdgQO+
	B/DNTAy6EOqryPeFs4AgBwm9mEgt4EQytYBMkXQ5d6t8hUB8PpKf/VbM4bB42I64GwFoBnCKzkj
	mk/m/It1nSX/AlktNYeP1Rce/5e+bSlldcvQwVIh1pO8xVIDn6z/wUYh7JSB1VP6v0qRNOcUL/g
	g2SxIXbKlGEOFi9PUbAkyNk=
X-Received: by 2002:a17:903:124f:b0:2f3:eff1:1e1b with SMTP id d9443c01a7336-2f486bd256amr5934575ad.43.1796979662407;
        Fri, 11 Dec 2026 01:01:02 -0800 (PST)
Received: from surface-pro-9 ([1.232.94.44])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9909f2sm12205435ad.28.2026.12.11.01.00.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:01:02 -0800 (PST)
From: Joonhoe Kim <26rote@gmail.com>
To: Sergey Lebedev <lsa.uz@pm.me>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Benjamin Mugnier <benjamin.mugnier@foss.st.com>,
	Sylvain Petinot <sylvain.petinot@foss.st.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Dan Scally <dan.scally@ideasonboard.com>,
	Hans de Goede <hansg@kernel.org>,
	Ilpo =?utf-8?q?J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Peter Marshall <pm@petermarshall.ca>,
	George Neacsu <geocausa@gmail.com>,
	Hao Yao <hao.yao@intel.com>,
	Fernando Rimoli <fernandorimoli11@gmail.com>,
	Emfox Zhou <emfox@debian.org>,
	"D. Manresa" <dmanresa@gmail.com>,
	Jizhou Tong <fqwqf@fqwqf.xyz>,
	linux-media@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 0/6] media: Add the ST VD55G0 global shutter sensor
Date: Fri, 11 Dec 2026 18:00:51 +0900
Message-ID: <20261211090053.12788-1-26rote@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261114095815.74012-1-lsa.uz@pm.me>
References: <20261114095815.74012-1-lsa.uz@pm.me>
Content-Type: text/plain; charset="utf-8"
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

Hi Sergey,

> 3/6 matches SMO55F0, which is also the Surface Pro 9's IR camera, and
> v4 and v5 have not run there.

I ran v5, with your fixup for 2/6, on a Surface Pro 9 on top of
next-20261210. 3/6 works as it is:

- the sensor is found and probes, with vddio and vana from INT3472,
  vcore as a dummy, and the clock at 24 MHz;
- Y10 644x604 streams at 59.14 fps, 120 frames without errors;
- led_mode turns the illuminator on and off (frame mean 65.8 off, 98.3
  on, including a black level of about 64, at exposure 600 and analogue
  gain 8);
- v4l2-compliance: 46 of 46;
- the sensor is runtime suspended after streaming.

Y8 does not work here, unlike in Fernando's test of v2: 779 of 882
buffers had errors, with "too many consecutive IRQs" and "Transfer FIFO
overflow" from the IPU6. It may be the receive FIFO problem Emfox
mentioned on the Surface Pro 8, so I do not count it against this
series.

For 2/6 to 6/6:

Tested-by: Joonhoe Kim <26rote@gmail.com> # Surface Pro 9

The kernel also had Hans' runtime PM series and Robert's ov13858 gain
patch from the list, and a local ipu-bridge change that adds the rear
camera's VCM type.

With Hans' series the privacy LED stays on after vd55g0 stops streaming.
That comes from its 1/5, and I have reported it there.

Claude Code ran the tests and helped write this mail.

Thanks,
Joonhoe
