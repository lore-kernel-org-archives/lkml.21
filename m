Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229634;
	b=aGsRuBaCBxu7G+mL4Ih4NxNG4UA2U4RQ1Jfor8rY/XGbrZgy4FlkVK16vCF2Kg9KylqR
	 eGFHCvFYO44Vn8ThhrREWKVsuriAEesk1VLO1cpZiPTjUULcbn2jO/x9yqPtXAdeEtokq
	 mFCCYyvZZK9cEBB1tb6+782QmICV2YWeU5Zd97v27xJB3m9IkmQ0fnjkBpSILJBuz77Ot
	 IHIIq4mYRYfdvDzCSmEDTJJQZjRLWWl0WGFtmJ79P3KqvhjTzbORxc+Jz081OvxseM15c
	 FitS135cd5z+knPWRcub72/hBuWqWRnO7iMXaDxgzbMGeHSDHWQqg6VH1/b32txJifg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GmzECkECEEA47fMoyzaPGyRK4Qh20cYyutjusEDp8sY=;
	b=clt48EMU5qzBvLTHfrf1aKjTxOmPiz2kWsBLin5+u3sUEwESa5YUgkEKSjf+6TxI/3Wj
	 iq7aGBD/TKFKjcdN+8Um0++CGJ/oZ9eaKmMyqnCYnTFcBrW5lUCRdc2u1R+j7VxKxu2l7
	 8/WqrdTrRu4dty/Uwzw94qV4tGwcz3BqYgSh0YfgvD4/eGwZMA6W3E+45EFyX7/TMY1K/
	 m1L/mkQtBJQACYMfNdNg4/LIG1cs6pCkW+BGTQFV01lIdrsQfNqoYO4Td4JaBFF8Y+9MR
	 HkxBohyUMWA8/9UNm2dJ/NZRFf2+5gQ5+uK9utzj3ra/lLuEd0mAN3BQwgSFYiIUvCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a8JLUiqg;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2AAB606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:40:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2AAB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a8JLUiqg
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8a07078200fso7062359b3a.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:40:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796229633; x=1796834433; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GmzECkECEEA47fMoyzaPGyRK4Qh20cYyutjusEDp8sY=;
        b=a8JLUiqgFu7hhMf+yiWIAaPFwOuY+G47wXCGfC1bmDEp6iX1zPKzTDWl9g/bWCqPlF
         HQSDfuLU5SDt3K+E/VHtTTKE0wZmrew4nPxa+FCDC3pCz3D5c+7gJ8s3DbfSAxychhD3
         aUnyyrfQdrbYy5t5cTyGVS9DACqFqUz66mnz+TbUqZJyMRPb1iJqlI88wKPRIsmSMz45
         Cgebw5DgUFXu5Z4iqmqGOzW38qEIAxJjdYWZu939hB5Uqxf7Pz4luOaJgJlvl0hPP3R6
         UESYBYoyiYVAA76ta8t08sq7ZzVJ/OW2H2TzIwF0pv2VI9z+VtKA2/JKU/V4tnOClKX4
         zgHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229633; x=1796834433;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GmzECkECEEA47fMoyzaPGyRK4Qh20cYyutjusEDp8sY=;
        b=XYBxdtQ7FFrJfxKKm0BMQ8DyhRtV13+vlaZvzsjiEyLtLTklwJEHi8Ku+VNBGDgnks
         yfQztVHd8yoVMuwsNzwwEztEYMQQg+2OMmzKEp7M3hp24rrM4fIg0kSyTPTwj1C/smsQ
         n2cCZE6gO6qNIHOQUncHEnVBGNqZryUuFM+lk1eTzHhqpF1cUD0rMKsyX3CCqdACIL1P
         CXa1KM4iWAALJhh2clkiPcYdz3k7fmiTfH5CXjDlZwl27ETqbOHMg0AyJZqjPeXk0mok
         KybfOvPQbT7uxoamIHPMsdRPJPLyQJ2UrifxRkK7et3eVCrdmqsH2rhQ/m5yn2MjUZ6A
         g6hw==
X-Forwarded-Encrypted: i=1; AL+hErGUTi8oVqltHQpxkyiyro68DfWWlprRg3xcys7P6XMe/AFvATZRQlDdyGMgOB2bPhj1rlxkNe0syvP3T8U=@vger.kernel.org
X-Gm-Message-State: APuU4Z+K2eOiu4OgY+xSa5KlC3rpPXijIiobcTgzG3nYUKr8wIwkl6If
	RmktudeIZ6Ccbytccl+PidkTG8+fAuqV6SGLxiJmbWemAAy8lCLdN1MJ
X-Gm-Gg: AZFdTZf0e6zfCC5ojjyrnQfOY6Zg/eVeDfhH0C0N8Skx+OHAFsCsaLU5BceyxhCwNDx
	JHp+5vC4vSucMHfxljEcLyyOYSgdnY7PxRXxGFvV0Cp1c2Ir2sT6cgbetq4YHnR5WJtUPPfaLjt
	o6N6iik+rkQPZGdxtlEH7uXW7ID5rt2zTEdiA8s6Xn33U9ac5GUTuqpHo5kds51hYJ58iEdmQPq
	vbaTfm3HOtZHbsGkheOhQIcb6iWJK3n3uWaQSL43hCdH9iOjb9YZoFx7wr9Rp8xGJQcvSt4NpKt
	OFJhZJFgVnhIlJXvgbc1GM7l2soR83k49orTBuW4qqVLvqItn7c5EnjG4wGuWietQ4jEqoorsnT
	F2T22BtSpgtpaK7lo1I3CqnJPhJz6cfD3YLl0WqlYqJvTaTkLvTkYIaYJOziKxkeK0OINg1qI/p
	bLFETCHUMO+g3ekt7T+gnNYJMoF+OOsoMzbaBZu9c94zqHrZ3nbQSOUdv9PbISzB7vARPndqkc+
	UQq7F+ozbMFMQgLKwzM8Mv4WzYkdHerUOusTE/uaZF0RcpE5Jqc3aWxe9Ku8EcGZDHe/DX4L51H
	aJDgvg==
X-Received: by 2002:a05:6a21:39b:b0:3e8:b7fd:626c with SMTP id adf61e73a8af0-4014ca4523emr42721609637.20.1796229632881;
        Wed, 02 Dec 2026 08:40:32 -0800 (PST)
Received: from wyb-ms7e59 ([2001:df1:7880:4::50a])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4af1fsm22534987b3a.28.2026.12.02.08.40.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 08:40:32 -0800 (PST)
From: wyibo6109@gmail.com
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Yibo Wang <wyibo6109@gmail.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	linux-input@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 1/2] dt-bindings: input: add OnePlus pogo-pin keyboard
Date: Wed,  2 Dec 2026 10:40:27 -0600
Message-ID: <20261202164027.1571792-1-wyibo6109@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cb2c3f10-6073-4b3b-99d6-fe6118695dcd@kernel.org>
References: 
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

From: Yibo Wang <wyibo6109@gmail.com>

Hi Krzysztof, Dmitry,

On 01/12/2026 04:57, Krzysztof Kozlowski wrote:
>> Should it be a supply instead of GPIO? And then use "regulator-gpio".
>
> Indeed, wording is quite confusing. I assumed this is some internal
> XPWRDN pin, but supply suggests, well, supply.

The vendor driver shows it depends on the board: it keys its power
handling on the presence of a pogopin-power-supply property (feeding
the connector from an LDO) and otherwise drives a pinctrl power
enable, see setup_power_config() in
https://github.com/OnePlusOSS/android_kernel_modules_and_devicetree_oneplus_sm8850/tree/oneplus/sm8850_b_16.0.0_oneplus_15/vendor/oplus/kernel/device_info/pogo_keyboard

So v8 describes both, each optional:

- vdd-supply for boards that feed the connector through an LDO;

- enable-gpios for the enable pin, active high, driven high while the
  keyboard is attached.  It is an enable and not a powerdown input:
  the vendor pinctrl states it replaces are named pogo_power_enable /
  pogo_power_disable.

Power-up enables the regulator first and then raises the enable pin;
power-down lowers the enable pin first and then disables the regulator.
A board that provides neither keeps both always-on.

v8 follows as a new thread.

Best regards,
Yibo
