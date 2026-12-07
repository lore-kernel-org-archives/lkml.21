Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639935;
	b=mg/H0NU1hKoMHv5NfC3oVBEnYZtwKpH5+XULk8ywVvSBlRqypcSD79HSV+Bj8vzryjfz
	 CH5rRunNU4+O9OBFF2tVUvGQCsRYlVR59oZYKioB6CqXeOkVGJQocM394pQHjQM2QyHRc
	 Ml3Pq/rpG9pZ0yLcjGyHO3UseDg2KpjpesJ/ZT0C5g+hJeBjaDe26lKkv6W9Dd6KrjPPK
	 5mQzlIJHh0A7Pk3uE6YqufsQLKp97chphmvbQfBQz5nMZjDMQwQ91xRvXduww/hh6wH6I
	 94ZCl82a4/23jfTwE2FSnNxAxyE1pvubYDUe0HW2bonLYB5hwfMUp9V1pgaNp1vukfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jPSnCkiDWfi+uhacHIIsVf7rPpQIaZ6qgQgMcxqTPT0=;
	b=s8l4oYarb21SwjB9rvc0PWnrX6HDmfZaj6HxtjsHA4aYimIbKOIuQAYC8tN7ssYPRxeg
	 a8b6EQGckewyazXcnR4eJauRrGfkR685T1ussmUjqaY0wovws/xSe6y1lPujfejHHItHT
	 uj0fMVL66MHevHwH0mJK3Ard2vEEa75HtP80okE3muF5BN1QsHk6m2EdJZHfVL8+Bwk1m
	 38pSGpVdKLSUwkcPJRooeasge4+n0/g1Qrl7YXc3ECi+LqcT5p+brmU9F6JrQgtgeAoDI
	 5E5VHis+4LvDFcCWm5gXvNDbsFC/7T1VVDbtFIicssK5tHbxZhlJpbfwkoMANkWVHiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AseNZ3+D;
	arc=none smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC45F606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 10:38:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC45F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AseNZ3+D
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3b023d545d6so7260961fa.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 02:38:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796639933; x=1797244733; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jPSnCkiDWfi+uhacHIIsVf7rPpQIaZ6qgQgMcxqTPT0=;
        b=AseNZ3+DPx4bOMgXkL9oIn6vw/NbsC1atwwDqd3ZUvnVvTptVEd1pxI4p1a6ASMzna
         vgizOn6x+F05kLac/suIrLh+by/mIUAKHvctMg0GnvEeBWfGcVEDDneNO4PGyAzhVZb7
         27p3OB91kKoTlleYNZLE6U5B8fZN1t8jsEZOyGUhafDqPTeuZOPUFST3vsjGGXWLeZxf
         /xEnk+0CrjzKHetQUOJTX85wq1kuXQgeP0vDp0AtSrze3nVgIIAwOPkjlmalt4EuxKFb
         dqCBDANqdVD/Zms7Pki2ipmuA8UI0qgJkt+3z58ms2ir1UXnh2HlDkDLlbCPA2A/mmon
         qlfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639933; x=1797244733;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jPSnCkiDWfi+uhacHIIsVf7rPpQIaZ6qgQgMcxqTPT0=;
        b=Ghxztme7MIRADOcY8HuviYbsgHeDsyu9a1ew7/tK7oIZCjIlVwbUvo0gv8g+A0hr81
         uxnIxMZSlQQjUPAfJuR1vyPdOaI27avqv9ZKQ4DqXKEW5ii4DqWbrY5QUrexdzSCbAvj
         MQzekX0LGT/Qyxy7Oi4AHSiL888cI5skvos9ej48vLJWQ+A+KwL3ZNcSgGhF+yG2UrxR
         1UNNGE64mlgJofwi4b7MYlJMasg3OFEfquBhHdaMAQjRvC0TS07E8XV0Cx1SSerdKIRe
         8ylacLr8OiVYKyjzWUMircbeeBVFx7obc7x8VyRLqB/l+wGVfKLIjCh3eIsZ3yur5bSz
         1R/A==
X-Forwarded-Encrypted: i=1; AL+hErFVo+++s7jwF3LheNC/lBlPea31bXRrNNATxmhAxZA9+/o4mpvtaeSKa/SsA4NVV8dlOj/z06g+aueoG4E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGo7Wf/e4kI2bC6U5mwIo0kGIIfhci8ClFZjhskGwhSs9gtZJr8
	2pFD8+ZFhxAfz8DweTxdtJV6x+b9rMJJYXi5jU0ajE0K5cJCIKEXJ7v3
X-Gm-Gg: AZFdTZdXJVMzlfueoygFHukUiQ/lO9sm5P0XGJ+gjGtcDPyZOJcM0fBrke0oWyBcfMK
	JzaIJtwAcXm23ManXhPMOrMXdrtZzzqlXmPQiK7f0wWq6PcLKMl9NC8y9ZfKd4wRx+xngQcyFwq
	mMgkBYeXRnq6ACT4mYdT2gPOLFxFkr1sLJ7DAkZ6e6pHbUMlq/rFQNypAJSAJ/ysZiRC+4xrwFe
	QJG9jreXkgbArb+CP1sXzQoOs7wBCe7kg7D82pb5276WSWG2dLh80aotPLl5ZDAAX4xAqeacRWv
	+ZM2hu7W1J5/zUqd3sbsTtCNoic3cPs/rIAjjqKMGgs1aSwkWq+Rdo/DiqqClejgoKsJpOGEU5o
	/AoVjM4fRrhZ5dO3xqNkFRZHPcBcNoIYFh7Nr7vBDYr0DiYQQ5K1PSQ8+Z+Ifbqoo7zfsvddfmw
	cT11NmnvaqM0YUbMypl8hYSm8pMj/r9zKWpPEaodtuEOO+w4bT/r13EB/sn5Fj7XrMaZnDScsMe
	Ebly0EsLzjHFyPQc8ipu76E8VV8T0c1nXHSfwKkSNQBVeogAoqD8t4MgcIU9mEJi31/4fpZLNuh
	33tgtPMIcAa00GoBua88bq467pyptw6Fml7wuxqjaWQZ6UUhm6mTQlrJTd1qYogrPKPpghgP9D7
	dQVcgfAcLMBOnpg5i8cMCyCLD7h8Xi7svStWc5Aicxg3489sDJRk5zcndcCgNfxJqrJzElEiLVU
	m6EffNqyVScNVVobGj53ZSh0ySMTkkvLY=
X-Received: by 2002:a2e:a108:0:b0:3ac:e25f:3082 with SMTP id 38308e7fff4ca-3b0044a6e20mr23884541fa.23.1796639932815;
        Mon, 07 Dec 2026 02:38:52 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b00376fcb5sm36476491fa.12.2026.12.07.02.38.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:38:52 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
	Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
	Fenglin Wu <fenglin.wu@oss.qualcomm.com>,
	Casey Connolly <casey@connolly.tech>,
	Alexey Minnekhanov <alexeymin@minlexx.ru>,
	linux-arm-msm@vger.kernel.org,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH v9 03/10] Input: qcom-pmi8998-haptics - Add Qualcomm PMI8998 / PM660 haptics driver
Date: Mon,  7 Dec 2026 12:38:45 +0200
Message-ID: <20261207103845.2548058-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207-qcom-pmi8998-haptics-v9-3-96f5d7ab4ee9@ixit.cz>
References: <20261207-qcom-pmi8998-haptics-v9-0-96f5d7ab4ee9@ixit.cz> <20261207-qcom-pmi8998-haptics-v9-3-96f5d7ab4ee9@ixit.cz>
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

On Mon, 07 Dec 2026 00:12:54 +0100, David Heidelberg wrote:
> Input: qcom-pmi8998-haptics - Add Qualcomm PMI8998 / PM660 haptics driver

I tested this on two more PM660 phones, using your codeberg branch from
just before the posting (754bfbc91644). The only difference from this
patch is the old name of the ERM property (qcom,play-rate-us instead of
qcom,drive-period-us). The driver was built out of tree for 7.3, with
devm_kzalloc() in place of devm_kzalloc_obj().

- Xiaomi Redmi Note 5 Pro (whyred), ERM: ILIM reads back 800 mA, the
  first play after boot works, and so do rumble, gain, 10 ms pulses and
  unloading the module while it plays.
- Xiaomi Mi 9 SE (grus), LRA: the same, in both auto-resonance modes.
  Auto-resonance locks within about 30 ms and never sets the error bit,
  and 10 ms and 15 ms pulses work.

Tested-by: Andrey Derkach <gabin278@gmail.com> # on PM660 (Xiaomi Redmi Note 5 Pro ERM, Xiaomi Mi 9 SE LRA)
