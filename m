Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797915137;
	b=07aDVoM+T+nZeqq3CWwmtTTmr0L63MfzE08aR9CUWS8h575w02bQ7agsFwDAU24YvMKl
	 RdxlMyJKbMsrn5Dla5n19cySDRYUEHBz7mMM+ZdDI4x+1ausKavlOB31ImcKFIgRD/mbq
	 Arx/ZRgErkWxBmiaviM3deR7m90r01sSBzBvzwjNlRQDToO5yg1jsh8oBHaSbDLkK6I78
	 M8z/sBCrNbZ4QT+qLfe8d4kmWslnCaj+WEoZvmT9njVyca0BMBlWRlsEDhWd4FM9opyFt
	 3/5rkdQB/F+IYn1kqoK/s0Cpv11a7+FH9lPDrFvmpKobe36HL1ok9CJPLuXtaMd/j8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797915137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=1d0mm+s+yvIi+Mz9KkyXEhLEeLWkrcfjEcq+QLefGng=;
	b=fkIqQZTOMoynKbJoO2s+8s+IQUB2HdYaZCqL+mVfAHl6+mNOTWt1cMM1LAOrojCxv2vZ
	 PkIaNpVcqz0JCBUGkfOoQZ+0pIRnfRJdAtAHJdcM43M8KXw+rFwQANBZqY6TQJ8tUz7Rj
	 K5q/24WvV8sgiRL/N5vRK9ucTKA9Eiho+6IkEide+bTbbMOVTe7+gzydbT5bgJfsS/i4G
	 0+ect0tioWynIHabb2DUPECE/Jkd32ixVfiJVZH0pK5ZTigZXzJUg+EtQP4M+FO5lv4lj
	 stp/GubW+wzs1ltd2NnBXj6MEgOazYzW9Bl9fIxg+YrvA+Ir1mgRMwD/tI4AFjuUHtw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z8an1zqd;
	arc=fail smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B911D606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:52:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B911D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z8an1zqd
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso371190a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 20:52:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797915135; cv=none;
        d=google.com; s=arc-20260327;
        b=IyXC8nCrtLe4ZQ+0XJ23vkmXZiD0gCfr0/IEcbwdZZ719lxV2PbN9iCCCZwNe9bLSj
         XemoPphQZKUVdimdP1CcLjWVvCF/+uvkJNGjCEKKLXshApRG55lkN9QLGMPqj2FeN4DZ
         Let55ob9XMG+IrNNuLxZfhcujdhh2ltvKVmWsxL2ir2b2hxN70G9T/4/y6Tkbg2jlvwb
         qHh1vfw0/8ac8yUQKOst1Vp+UziI75vCWk0b+fZ1NU2FukciWPAjEiQeustIZ8hA1fl1
         qO2lAOCgDMOaRjupTugFLS+Pnje49A+KIYJsyLT7UJHTEncDrdKhD2HL2aCJ0WQ25EO7
         Efcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=1d0mm+s+yvIi+Mz9KkyXEhLEeLWkrcfjEcq+QLefGng=;
        fh=ezPBr6Os7QiSfYy/zBQ1WXf1/FP6CRpsG49/m8gOtjQ=;
        b=WczJo9QkXBV+hNYclV+O8RqXgAdYVTTiAtDjORozR1kWjO6VirfT0CFsHyfEU5qAj2
         ifWJ0ozQpd8aL6gshcJCRxdQbcBV3RXQqi9T5HZBdJq+NdbNA9JuSJjwKXm30mMqr2YP
         KEgvvdW4gXOr1+gkvyBnbDDZBTQmk07psDYShTeeVT31xYI6C2wj0lsEbzu7IJR6vJW/
         Cwsd9uy5WLDKqUbn79c+3aoi03wMpoxaopXhVwff3CFe3sEaYgYcy0XPundNWOQRmC2f
         RSWYSNTvUCOODcHh/G2U2TYDtAHetK/MIDYVJ+KDcCIJoUXE0xToIQ6aC+tebdFwOa7l
         FD+g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797915135; x=1798519935; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1d0mm+s+yvIi+Mz9KkyXEhLEeLWkrcfjEcq+QLefGng=;
        b=z8an1zqdfuFEPTWxoYk0/I1OMGNOneKVTBo8twoaRkZ3JcWNcAO7uJEYqmrn+w/xhO
         a9bamtQON9lYpIAMTqs39NlPl1iA8iG4LKI6evHDf3qF8P/Y+ha7bs0VfgUV1/i+610M
         9Ete+LrnOPsfsR1JYhiL9J04jyoXvFR5Ej8yDa7eny3EZLq90JrHfarOaly6gTjGqdK4
         zo5jd1LpIWHthixlCHaP9gIl9tFIBn8FyT0GjwKOPH/MQw/0Iwze6cgTXfGng9cBDBoP
         u+hvU3n+1vPDkbddvxMjfIiN20gMai/oM8JC1wFg5FqOZ6FecVSwlUqfcihe9K4Lx6BE
         w3YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797915135; x=1798519935;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1d0mm+s+yvIi+Mz9KkyXEhLEeLWkrcfjEcq+QLefGng=;
        b=HcEgzJXPKtadKiPrDp8GYuLDegLLgampu6RikF9ShChJ5dsfaPljeW7qDf4ik/m18a
         QPttvQYSoiTuqLSxV6ds6tpK3eiH1IQVWs0kZUdXA1NUGW2inA2rxsESN2iUZsWX3T43
         uSYeCb7MglCLDmZDMLzx9cn5S5odrbzXQ0DchWcfP6nEmPO6M7TcCTSyxDbvFngKT2o5
         BphFf6WHQ4b6VG8t6DIJFNfKS0He2K7yE88sUeaKQtP4bNIV/Oen84H0Ut6NSruCCIFj
         srOVbO5F64m1srO2C1JpNi4YbCtZbhuO8wS6f5vZ8/gfBkv8XTyFMZx+N2ekOvPxtqTW
         0tYg==
X-Forwarded-Encrypted: i=1; AL+hErGzKXP1vRrrSserj4lft8MpUDMCWuz2tgDN+mEIqLaSLyzzC9tls9cPu1Vua8SnbjWv5sVqwvhk5iFCJag=@vger.kernel.org
X-Gm-Message-State: AB4q+uGS7leuNfqKMD3Lrl8fk6LHmB6ZeFO/6mj8ZK/mJbg0Ze2zNx6H
	wEI0dJjwRae4izsPaGH+u+jRivkx+jTCykTEb7lx5jfkK5I45vNjW+TMNeE1+KcpFPsHVWYvKHx
	dXbNbkkH8fDtjC6Z853w3cOjalkIJk5E=
X-Gm-Gg: AZFdTZfhNgK3LYqw5JH8vMN4e2QFYyn8CwLTSn9C8l9fHBIm3Sxbklui3TGypBEG8t5
	G3VJACmO1jElyGBGpPkbtgXK8+VtmrYsXs4J6WEIZMk6B+UlsawYVrw9ASXoCizOwgTuShu4rqN
	XAdZNN4I3eHaFuxZEnUDqHoNpQKsE0jLRU8toaQj9O2L+8JZAzOSt2DQntmXR9MAWcwjH5ltRha
	xOE8j2J2EEUNYPadWNE6SAIU92bNsi+96ndQA9eeh+twGosWDQSI45ahr6xfestVAqNOWye9vWK
	U2bOddeeXDBSLGS3M+zV9Xi/91JNTsHGGzNxqCMo5DwWXVwPzqvOzNDSBcFulwCHN4e/v6uOjCi
	I9CSmgTf4x2EMIht3GRFLmXLyhqKEhc6OomHfqLJGyz2WoDkvRSOcxDU+jFSpKyMnn3LqfNDxQ2
	kFzH5XURn+MWZhxXycBXtuJG0PgGbiomBHvIV+Q/iX3XgqWrDdXbYmBqH2bYucEcqbj5Swftv8P
	F/P/8csBCIaCJqeTOROgcJcoGb1OnUkuXKrlqSS51YdNQ+XmjcBY78lAJIiR4NO7KDP5Rbzz/gF
	gqqzGbAKwoDjUom95tE5cOjSN4I=
X-Received: by 2002:a05:6402:42d5:b0:6b8:7e86:3eb0 with SMTP id
 4fb4d7f45d1cf-6d30083c55amr407575a12.40.1797915134960; Mon, 21 Dec 2026
 20:52:14 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 21 Dec 2026 20:52:14 -0800
From: Coldboot48 <fpestudios48@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 20:52:14 -0800
X-Gm-Features: Aa3M54qEARq-S_GsbLB95anEvIJjfaD-KXSdYQnZp1pxWk6FvgmIn743cEcTRUM
Message-ID: <CAKtGcbnYUDf-4CTXs--XD-bOLEf_Rfszgg1kHAN27LXOYn+tJg@mail.gmail.com>
Subject: [PATCH 0/2] Add OPLUS OTG VBUS quirk support
To: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sebastian Reichel <sre@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The charger firmware on OnePlus/OPLUS SM8550 boards requires the AP to
set vendor USB properties 17 (OTG AP enable) and 24 (VBUS regulator
enable) before OTG host mode works.

Property 17 is set when the charger service comes up. Property 24 follows
the charger firmware's BC_OTG_ENABLE/BC_OTG_DISABLE notifications, and
its last requested state is replayed after service_up so an early
notification is not lost.

The requirement was verified on a OnePlus 11 (SM8550, salami): after the
AP sets properties 17 and 24 and the port is in host mode, a USB mass
storage device (058f:6387) enumerates; without the VBUS property, UCSI
reports host/source but no device enumerates.

The sequence is board-specific, so the first patch documents a boolean
qcom,oplus-otg-properties property on the pmic-glink device and the
second patch implements the quirk in qcom_battmgr. Boards that do not
declare the property are unaffected.

Coldboot48 (2):
  dt-bindings: soc: qcom: pmic-glink: document OPLUS OTG quirk
  power: supply: qcom_battmgr: add OPLUS OTG VBUS quirk

 .../bindings/soc/qcom/qcom,pmic-glink.yaml    |  6 ++
 drivers/power/supply/qcom_battmgr.c           | 94 ++++++++++++++++++-
 2 files changed, 98 insertions(+), 2 deletions(-)

-- 
2.56.1
