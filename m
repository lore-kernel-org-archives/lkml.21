Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967123;
	b=TlpiDF7ml7SjqB5w4SKtwS7EmLt2C7E+DjWqSkMtcglXA+r2FuiujE+jWRaCwCsRKbRR
	 ZX0GLPwBBS5RrOzrvwR5VC2YHWgRk9MBeSzA//ee0PQOad/Ze+QuKuN4DfifdZk+fX8F2
	 iCUZ4iEWnvMFgklr83PxAH7FmG6A4+5mPATx20TC385TqBjtF9ZMUMUCG0yPhmBFwK4yw
	 t/idTRY8ri1kc69J5Gy2WEj5GCyxWwg5KFmLHm3S+SB8vARqRHbDHuarB/EZUmtN0O3lp
	 mBtDuRKcDtyIHPY0d52okz4GepGJtrWMrwhT8C9wTGr67FkIt2J2p/1bbRWnbahxo6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+cV63b7VDABegvMogcha3N98iQxABQMaK3L5UjED3kI=;
	b=mgINr3Gv5TVMUd4f1P2Gpohkqq4nXNU2CPErKA1RbCkVPkUEbw4NE7sNs1pHW432weZR
	 +o6mq7THFFp0vNq3JC5Pj9rd7WlkefWJdAUhnEZy9i8VjaCnyDhUfMw8qi7s/fMerlvIl
	 0ITogYDcTetYfRUQkWjApJ3C6zpe2MhO8vewIsymFaiaLqA0Tj96sKUUFyrbg/nIi0eXr
	 T3fkNJflfxruWjGJC82p3BscPUdgBp4RJlgFJjrW0sPkEwpV2bEwCfc9BJH9+UkwJ5dAI
	 fs+IP+gHzBKGdRCQYpb7wgUrbVOvv8Hu/rZJFM9Kh/utZwuSuNClPEfEDIUcQja570Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pydKeXYy;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F32EC60A2601
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:18:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F32EC60A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pydKeXYy
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so723082f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:18:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797967121; x=1798571921; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+cV63b7VDABegvMogcha3N98iQxABQMaK3L5UjED3kI=;
        b=pydKeXYynRvqURXt/U8GQUfKHwby984B/jUX1iMGAnYUC5h7QFRSJ2oyUuA0xxmx0t
         jBAGPMe7O4bDWEldYTM/WQyvFDgIaYBC5ebWzUu1mgCPKXZg9R3V9rUMDINv1vTWtGQl
         CicD5GdhBbTK1ug4BMzRPv4tECdSu2Vak158aRtIDFSLo2rlCplm46b41vsFyfiBDN3E
         9aSEtvUg1+++EXNjKZLmI6ZaUByeR1tCl/1QxuNldz6jWcGmtVbPkg0Jg6FXoTBj/EFi
         Wulm5l4KB9UC8I/mw4Mwwe5mKUnsXF46HOuY3diJb5wN6GcaB8ajvWTWs8fOKHPfJeVP
         h7JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797967121; x=1798571921;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+cV63b7VDABegvMogcha3N98iQxABQMaK3L5UjED3kI=;
        b=Ci33vImqMj+NE7edqOpFD2v9XiW1rVisKpsd7+emD0vd133kcTd2yBp3M/Y8QH4DfJ
         fwtuzMMuHX0ty9KYH4GejecPReK6CUOhIvlsyPIQa0zktEUjs6qbo8NJTUtxSHzchJil
         zU2tluppAV2Ije2i+1gm6Edm1o4gUIqtUj6SxXQJCz6wYACFFKEK10+pyqMtO6zt2jSB
         UL1oKa1UfCDPJyOKSa7gNQjQ9xggsCpgBBVaeGUiorZ2/s6Z/+Uo4/YSsxSW4L/8HQwx
         OJnUer+cGDeRMqE0Mbq0jmGopLQi/hyq9Pjw5moYzt/z9RfoehNhFRdRwUaZ1z35v0O5
         haMw==
X-Forwarded-Encrypted: i=1; AL+hErHkge6LdqJhoYsrwE7qR1Kzh6+BupTO+Ac5A3I63Hh9Pap5ENU+xFpTwb98F4A90jf/iNoS5wxcnoPL8Kc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHRBaAQjCt6ljPj9gJlKYAKY8L/FdK6gbySzKzkQKZxHbmivt9
	IuPcXdLpkReYhHR4DQg7PQTrMfTvoPfKoxNCmEA3Vy6xuAZF7Iqyq6Ou
X-Gm-Gg: AZFdTZfLDrAY2KwvaV+eXmGY+01WQAJRwDSob327wKg91EC9CjFZQHMVyOECO4yjEs9
	KZWlnHhJF13yKzZs4GXoFFyn95fckggnd7R3mEtBYN2keYeiPfK78Fy6ZQ1u5f45zx+kUwC6R+S
	39ki+2S3IFJUB0ByqG2p15yQP7wJ8MlTQuCe2CZu4PDkfDWAe4ZnyHTSH+Fpi3apNULjq6BMLtM
	vlR6X3bFpMfa2o4Ab7q2XpWwphvmkKP3EaG/CtPzI9MAtzUPxgz186Hgc6hq232KN8JFaL32K4T
	6hnSK3KCcwGWkjK+be9233jYsvTWUIULFdos1kRKCT3+F5kD+7wL6iY3/srI+6CHQA6F2OY7yzJ
	wFM8AdTydrkyHH0dGcWtkR2gOUvQEieySCMBO4LzBTYG8FvTv8LYEgN8q9LKsAL/Alzll5eG0oL
	YEQ7IBDzIfeYkPqlLd1NTamqYHUQTOHFOgWUP39os/9Rvxdy7DD56Uv26ZXcCAjFPMvg2NlJ4oa
	FdBFo4E3h+djnDlrHYbASpUpaUF8x9PP83wZH2AKsiePSl3CyWg9Zsnlu3NP4YaMzd8agBP69ZK
	v2S2l0XngnRN89pY50fuKP06H1Q2Rq6hWV1KMbeMEcbMFowVYcfRmbBGkSUcXprWfo4fpDuo1ko
	qxp/PhK4gbLLHxqoqzD8PfOOxBoJRjH7oxATPrLrJFXPZFb+VF4VXvojxvQtcEHrq3mbUt0dESW
	yzC22sdiG2wtvnYAV6rSJGmLF+W3ShO4OVklbC9OvIPVWTaHyL+817AOVFY+EhoYqsG1xFTcWYX
	A==
X-Received: by 2002:a5d:64c9:0:b0:4f0:42fa:8b5a with SMTP id ffacd0b85a97d-4f042fa8e31mr5416122f8f.3.1797967121392;
        Tue, 22 Dec 2026 11:18:41 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-83-32.zg3.cable.xnet.hr. [109.60.83.32])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff5baad8fsm9947526f8f.34.2026.12.22.11.18.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:18:41 -0800 (PST)
From: Robert Marko <robimarko@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	zhongqiu.han@oss.qualcomm.com,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH v2 5/6] arm64: dts: qcom: ipq8074-hk10: include PMP8074 PMIC
Date: Tue, 22 Dec 2026 20:17:08 +0100
Message-ID: <20261222191825.1086039-6-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222191825.1086039-1-robimarko@gmail.com>
References: <20261222191825.1086039-1-robimarko@gmail.com>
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

Include the PMP8074 companion PMIC description on HK10 boards. This
provides the S3 regulator referenced by the APSS CPRv4 controller and
allows the HK10-C1 and HK10-C2 device trees to compile.

Signed-off-by: Robert Marko <robimarko@gmail.com>
---
 arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi b/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
index f5c125e20ada..2d8d773216b0 100644
--- a/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
@@ -5,6 +5,7 @@
 /dts-v1/;
 
 #include "ipq8074.dtsi"
+#include "pmp8074.dtsi"
 #include <dt-bindings/gpio/gpio.h>
 
 / {
-- 
2.56.1

