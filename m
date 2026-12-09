Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850992;
	b=oiJRgFiB8YCcfAYgFhftgmX2SgZ6ZGfDCDRsSK8HMZ7rnhh9yj9edrsxzX2PjeEBAZeq
	 x8e6XWc0S7iZJhnI8GyKdL02tCw2Rn7zamOtFwyV4nyeLh/22V4pZ9Ay94U3PzttuW7W8
	 dgvxi+rXs3CNdEHP5eOzqpkcxUTnDPGWbp4+ME9ai/eeN1IDUzH3SdYv+fZyjoQ/GMIgo
	 7nkFN8fZcrvAOyXD1kSdGBT4H43y7XXFAzFsVo87z1NcPM23jy6QCKs37FGBk5aIqhCKf
	 3fNZcQfSe4XHEZSPrKAHcMT+Jy3kbTaoxDRvTwTShNVvg4IuK5xiLxZ+aXp9y5DRsJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=nCKlINStfEqmzV0eKS8C8N2yWwcg6J+QZVr8a0fBgYg=;
	b=hhRfgmanJZcSAG41WpouyhZ8upRtAoCiDvHY79UfBR6JM8K68YxH4b8qS5XP5xLqWx5J
	 d7yMNOfOm7XaGI8HE8GNjqKYffHCOB0vrX/Nvdle/tyYVd78V9EXIDIFUmkwYBLjXIPif
	 TAqpNh5iEabI1fBGrKTbHiW3kcSAXbRXYAE1xnuQP9fcH4uY5ZspsVuR/er1ODldClZMp
	 xxBTLxR5rJhm/EcwfkOXhsvUpKTca3VPjPB3/ojD0zh7OhAegsIdYlS6RCk3xRSxp01YJ
	 5dgrMSHhZT8qQNxCBPGNrxuEblKJ5ZDtNsMP8DM//p3nqmaoaImzs2O52EawS3qx0og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MSwiiQ3P;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 229F1606A325
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 21:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 229F1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MSwiiQ3P
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-33c10faf6easo213330eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 13:16:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796850991; x=1797455791; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nCKlINStfEqmzV0eKS8C8N2yWwcg6J+QZVr8a0fBgYg=;
        b=MSwiiQ3Pd4dRd/FdV3W2fD1OaztkCd1EBwaqDDj+Xpcpe5xAj0N3X4/+ha7cUk/tOi
         ba8t3r4/T/K9/kLLKwAJXXhNJsFEDrqXerxXJXKl0F8Ngr3sTjeFiQzaj4MVvnrWtOP0
         ExVurYulupLrmGNKV+0zs/x9nqHfDFgJxaWdUc7Msk7nje5NJVdIHZ0qhvP80N3ExiqB
         vl2Ei8YibUJW7OKqInIXao6NSJyfUq05LuBwGWZyGWk6L28vAnm/9vPJr/db4MAXNhp2
         bFmitDLC0di40+Xy/2bDkEvzIPtsvGY4fmrXQ7zOZLdyEt8vCL/mEfHAXKbG+ZdLokpr
         VaUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796850991; x=1797455791;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nCKlINStfEqmzV0eKS8C8N2yWwcg6J+QZVr8a0fBgYg=;
        b=mbSrR/kbdP4Zxinxd1riggHHg472nvZ7rklnh9FLhDwNYVXCNTnnJBVO0XhFDwyOS3
         TKO3Dp0FFMrMVGfg/r8FB7VRaYG7aRaqHcYmcnYfjso1h269osJv3fHqXCyxW/o0A/fb
         GyI5PrektyXXMPZbHE/cp+qc07ZS/cuHHaLwjgOfljuYS0K+VBFO2ZmIVPW86YsKIc31
         F+a/wArlHAKOxK6+Q3g8LlmM0AQUHhL4SEhtIzI04BUI+zkYKdKXEUNMJZrAjH/CLJ5w
         kG0dpSsyJQk6hZvhXfSl3E+fRu+5X7UsfnPrgnKFZDEJF4pPBAfVClkGoqmD30MtFGjn
         SEyw==
X-Forwarded-Encrypted: i=1; AL+hErG5XCVm1oiZB5TXKqePPJP4UgZ9fKYJ/O0pX8MHTP+0kZl0MhPION6azX1ppy615Takv1+JkLPvi9ROKY4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEM5jAgBMKPoTEYZyL/d6A2ouJBUYN+xZV327J0PwVsS4a5U3v
	MKm4kGrMNurSCDG/6vbn4YGU6ee93LJOftHqnxQxTTBUdCZQiNk7kyVM
X-Gm-Gg: AZFdTZdq/4Jp1V+iAgzxd3Xo2rXmj77ImtkuPNvJkiYsafK0sIte4Xome+5SUYqCXqR
	e/KoacN9Ci8A5p68nCmmNmS76SWbWaHPv6MjR/3JzYkbLKLuCeFSQ4EBBMuYmAYSjGnI+JxH7PI
	yWgvwcM8CfCoQ1HG1Rijc8vrketjkipE+LZG/Oi9Qu4UyCm/lOkIluQ8ryonwloPwApSFURJus8
	elhYweHVRjqW+qF6wE8MqmvmXp8yrqJdjnehR53r93ESMR4J1jWOLEN8G0UqOS3NweIjPz9/6VU
	GUh6ecdVXMsaMAuN1XuhxEJVS9/Dkvj5QlDv6FykUKJRCUqYJeVjyvgI6+pBQFDc4649A1cv6sC
	3O5CuC+YAJnqXa7LyAJ49oqb+LJyI0qWscKBbEozcx3Jj/RjabewdL+t0q4l0uXI52m94M7+HPT
	lTmxKqpSz2HWed1XdOrTHwxGOJwDMWh7UksvSIfXHti7OsxRYDiQV4ZyLJdlFJ+6Uthum2qKOpm
	M4f7BGK3/qh8Ir1zVtoY/ICjpcUcqiSdXZH8V3i/2nwxSdMVMeoZk3k5C9Bpjm07WPTO9y+QVCM
	POD+bMrd9jJ461r3CoN9/+H2h/1/SUWQQVaFZYS9bg==
X-Received: by 2002:a05:7300:a94e:b0:36d:cd5d:d809 with SMTP id 5a478bee46e88-389c3a8332amr4982815eec.1.1796850991165;
        Wed, 09 Dec 2026 13:16:31 -0800 (PST)
Received: from [10.176.29.252] ([2409:40c2:5058:c651:76df:dddf:593f:7c65])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6ada5sm11624282eec.10.2026.12.09.13.16.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:16:30 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Thu, 10 Dec 2026 02:45:09 +0530
Subject: [PATCH v2 2/8] dt-bindings: arm: ti: omap: add EETS PDU001 and
 Newflow NanoBone
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-ti-omap-dts-fix-v2-2-4b0904c4688b@gmail.com>
References: <20261210-ti-omap-dts-fix-v2-0-4b0904c4688b@gmail.com>
In-Reply-To: <20261210-ti-omap-dts-fix-v2-0-4b0904c4688b@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Mark Jackson <mpfj@newflow.co.uk>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-omap@vger.kernel.org, Bhargav Joshi <j.bhargav.u@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796850955; l=992;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=5WrVHBzqWY7QDdZBR/faJ9K+walJIwAhIWosDWrRIvA=;
 b=u4xeyEx1P5K7xiimAalse/UoHu/N/NoXXgVA47f6FXJiN73cWTrviG6WtwNLq4NWL8Qzr3f8S
 s1iK/HJF4FnCwcwGWFxeQUn1ttKmxaHnpNjyV0b6iBBGY2LalhFNrwU
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

am335x-pdu001.dts and am335x-nano.dts are in tree, but their root
compatible only lists the SoC compatible "ti,am33xx", so it does not
identify the board. Document "eets,pdu001" and
"newflow,am335x-nanobone".

Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
---
 Documentation/devicetree/bindings/arm/ti/omap.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/ti/omap.yaml b/Documentation/devicetree/bindings/arm/ti/omap.yaml
index f694dcbf23486..80fb9c3a95df5 100644
--- a/Documentation/devicetree/bindings/arm/ti/omap.yaml
+++ b/Documentation/devicetree/bindings/arm/ti/omap.yaml
@@ -105,7 +105,9 @@ properties:
         items:
           - enum:
               - compulab,cm-t335
+              - eets,pdu001
               - moxa,uc-8100-me-t
+              - newflow,am335x-nanobone
               - novatech,am335x-lxm
               - seeed,am335x-bone-green-eco
               - ti,am335x-bone

-- 
2.56.1

