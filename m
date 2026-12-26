Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798277708;
	b=ZnGQZyNhYFd5HhkM3+r81VhVrNA9xCSHgxschjoGKFrDO+op1UK9ZaP/NQ/5IUAg4MJ3
	 ch5EwinPDOkuFaw7b1EkkPaNbL1Uft0nuFNC25QZJia1tB+PPWz8gSV9+RpAzmLEx+z7m
	 ZJzbDoz9OepRdBmzfLzGjG33fTYInZklAah+fuw8DLT6Hx+jvVZJaM6NtCbopn9B/uRmS
	 pkM97eK+glAwZbliuNKw72V13k9hXPW9Ca9k5v+BMK82he4TrxoqNE1yjx2Qm5xfZ+ZzZ
	 Tx19mVqYaUfXrM3OZOpIt9t+Uyln3NqC3nloDgExct/5DWKMBsErqx7Y/y463jk7JRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798277708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wVLLYMo7N9IaM8V7Axhh8DrZLVL5HU9jO39OUrkFHFY=;
	b=TJ84p98paZUhVb+PHE3BuQ4zopyHPmv/It37JXgDfdPMSoUzW9L40+VNM7Mdi2olwh9r
	 N0FTmUP0Cs32u6gg+XDXcbIIjq4ggWJuILf+Ozr1PaJNVFJyKxiS/Wcywzbks1B2FCHqi
	 7nNwoFwSHrOzau6Slwz3oZl2rwwi2q6cNdEJZ0y1sgfJa8c7E1PwzGCZ6mMy7gtTKD6X5
	 5gOVivxbpDoSIGEq64RpFYFllMTWd10QWBgchMvFEZiHZkeURupyv0MGbn19OdAGEMAda
	 aowlnN0VoFzVHp170O5Tb4j44CALfBs5VaQ+MoEPK0+wmvaSXArV4dV1J/sj8zkxIzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=mswin.me;
	spf=none smtp.mailfrom=mswin.me;
	dkim=pass header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=g004+WcS;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EADF606A329
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 09:35:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EADF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=mswin.me
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mswin.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=g004+WcS
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6d30bdc64cdso4482148a12.2
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 01:35:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1798277706; x=1798882506; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wVLLYMo7N9IaM8V7Axhh8DrZLVL5HU9jO39OUrkFHFY=;
        b=g004+WcSeaYfHrHNvWnuFB3lXIdQhHhFVzVOc1srlTzbBH2Zb4RFuPfjCfIleXXoOu
         VJZltjaX0W6GdqhymL14l5HMXkSG+VpsukmFtxP64s/oGFA8fMb+yRhk7JQEnlF6jCwo
         5mHsdej4kv38JheRu8+DKWtkUfSLGDI4Uf0U5XsRSD4nlQok7o+U+vr/c12JaveSxEDQ
         XeLqeP8su0TKdEQqFPCKdOH1Ka4D9SlzPQw1yNI093GAEzyV/c+Oynh4zBRp12mkgY9q
         EkRwElV+Ou90+QGed5BBv+3yj2rO/9hi7iFWxTI7HAMT2LdLYBonH4FMRRAnSn1/O/in
         xmgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798277706; x=1798882506;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wVLLYMo7N9IaM8V7Axhh8DrZLVL5HU9jO39OUrkFHFY=;
        b=EWYrbCP1lzw6cXtUqDEL/ZHi0ieA+zefkOQk6yAJlm6Xg0gok3DX+5OHdD6sG7KVyj
         wSrAkKnxv075juoYtv0zdUMZ3pkVDOPFatqBSAtuKUbxlgMBvVX865CtQQnq/a9Jl2OQ
         Z/++2jDKI2jSm5aTURqoMtr6gQE+aGg6q+UnjP4UEtKh0DRGVjVbKhY3fb/0k1ZMw/EA
         FQVNhA/HcmSU7NzdoEOhYqHWviH3HDONt4Khikd3Pf2oVO3W9IfnlymawmBM49nSxANo
         cF8YKhYB1NJTSI105x0yB0Ryasq41hY5cJpPLrJ2mrjPWquvWUed5Luu3p1l6Ohl0ol5
         +Mig==
X-Forwarded-Encrypted: i=1; AL+hErHiOn+rqdpM6h0bHn1RJrkdL8E1T5Un43mIKD6QO5ySGXMljxjgzjj9vutA1seDlL3KiAfYrKxl6OC5Ubo=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4LDQQCLOYl1slcd6Kre6UpLbP5NIEzyuacPYWQWKyfoSN22pM
	2LreiolOP3gFMyzpOlw4a9JChzGbyEyD6jmLpw9UgNdjdK7GwQ9mEuUM78YGl8QPeYU=
X-Gm-Gg: AZFdTZfsuceKFRSys/eAdyhrTi6kLn5xkrhSAYHIdrV0YYlWDo3BK2JvOJoD1Ptz/I3
	TlPb2ayiJd7acFn1p3lHTx9ynIPI68VbSi+anfkeKDCRxFrYuibH0nEzqtFWX+AG1o/v7LBpChE
	XBeQSGA8wcDfHlwPISK1hGjyD8xjDygKvm8jJDWvGvzn/LjJJOcL1hB9CnbQblbw8N4wvmsrbRY
	Okx226Z+9ADNLGSIWxIPN/DNukbG/90Ij01mudzYtHKlVyx24uTDoqH82j5l/gSmGMBf0J/lXzD
	vhbRcvcVQpxjBrgQKIprucnRFBRG/zVLWe+F4M+trCDI/GY4OUMDOVF8RvsYO+tHTsH6VaFEgnw
	jg9e3emF11w9+xRpS8u/EKoRFPg7iAorh0GCN3iiSffSM5ulIsanblDv9jw9bMd3P4jNZ/j+6pU
	Ll9HfUHrkvfr/aD84IsIFAlOORQdywDDK5TYGke+uxVxZJfUv3O2j5ypaMmWZVaeMmc33BNMjx+
	TPdgtSgjiNjVVllRXnUgEoSP+/TftwXczRJ5PjX1C+QWX4vP3JkN8J0PiM5IeofHPqFgtlTwT8y
	kYuaTK1riKE+MA0EzhmCsTSGUf/VBQs9tq/pmnr2mXpOLQ==
X-Received: by 2002:a05:6402:2b91:b0:6d1:8dc1:740d with SMTP id 4fb4d7f45d1cf-6d2ff7d41eemr6511201a12.18.1798277706175;
        Sat, 26 Dec 2026 01:35:06 -0800 (PST)
Received: from zephyr.int.serkovo.ru ([169.40.129.30])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d0b9893065sm5050568a12.34.2026.12.26.01.35.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:35:05 -0800 (PST)
From: Roman Linev <admin@mswin.me>
To: amitk@kernel.org,
	thara.gopinath@gmail.com,
	andersson@kernel.org,
	konradybcio@kernel.org
Cc: rafael@kernel.org,
	daniel.lezcano@kernel.org,
	rui.zhang@intel.com,
	lukasz.luba@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	abelvesa@kernel.org,
	majidhhdri@gmail.com,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/2] dt-bindings: thermal: qcom-tsens: add qcom,sm6125-tsens
Date: Sat, 26 Dec 2026 12:34:58 +0300
Message-ID: <20261226093459.3957913-2-admin@mswin.me>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226093459.3957913-1-admin@mswin.me>
References: <20261226093459.3957913-1-admin@mswin.me>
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

SM6125 has a TSENS v2 block with 16 sensors. Its register and interrupt
layout is identical to SM6115's, and it needs no calibration cells
because v2 self-calibrates, so it is generic apart from the SoC-specific
compatible.

Document it in the v2 list, bound by the qcom,tsens-v2 fallback.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Roman Linev <admin@mswin.me>
---
v3: Rebased the same compatible addition. No change since v1.

An OpenAI coding assistant recovered the posted patch, rebased it
and ran the host checks.

 Documentation/devicetree/bindings/thermal/qcom-tsens.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
index 3b440f395fe8..2436e51d7e20 100644
--- a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
+++ b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
@@ -81,6 +81,7 @@ properties:
               - qcom,sdm845-tsens
               - qcom,shikra-tsens
               - qcom,sm6115-tsens
+              - qcom,sm6125-tsens
               - qcom,sm6350-tsens
               - qcom,sm6375-tsens
               - qcom,sm8150-tsens
