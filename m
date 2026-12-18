Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616132;
	b=ByksHS5+hWUic3rbHfryY4OxevV2rgSDGXlGCHqbJsDkFRj/chOucB3mGX31dyE0Vk0J
	 Nml0IJDNPzvTeqdFy5QYpZIoIvJTnAtD9IzmUr/tNDr/0cmUogLdUhBYVVnBtDNC8V0lo
	 /+42ApO9BnFsGaDcGPIeyjcY1/c0tvgoveWAmFWU/prkf6/bsGtyVvcWt1HXKP53z+B0e
	 T3cuu0j4+XDndxun8xc0wVFqlBbDzr9xpB7hebVybfoAWzAR14+CbxJvMxFQSMWvTZZN0
	 0wVTv1NsDwuDMK4WyBO+Yg6BssQjEn4dHWJAPBRZGbMzve3VbGje3bavG03uqPBsiRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=IRvy7Ddu62uVV7MCgi/EpFP1GybGxWrfKgGtOZAj4G0=;
	b=nV5w0hfVfGFRfPNdSVayGJQrb8zbF8yv/iiVLVoBFcAN2MLm/TAbmczeHEBDsh9/3esA
	 qLjhBte++WE/Nkrj5RDiJcmu5XGMp1DjFxya0ZvY/V8oTQEm5TKlp6tjUb4ob5KPF3AwG
	 VSRWDlElNPg+f45aLusGkIRpXnJTdzpMtTzN+wOn31BeSM9pbWI4kgLCXGjaX4q88mQxn
	 mS3Cls+o4mlIBKQY3lDw+sa4OdgWcvS33enFCxFdtojdJTUTOnW6jSf+OmSBEOONmX7b9
	 JigDlnXZ50z2yA1ek/qQ6Hvb8AIvxFLKn1PVYjGBhgFJNkZfIAscEZDc0ogcAVn2WcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZyE8r3Sa;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11504606A338
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11504606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZyE8r3Sa
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce1bf5f41deso943330a12.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797616130; x=1798220930; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IRvy7Ddu62uVV7MCgi/EpFP1GybGxWrfKgGtOZAj4G0=;
        b=ZyE8r3SavFzKdazlglPimDmlRVam2BOeypUrbFDBQKGbNp1KBEXw95LmjjzJIlkzsT
         c7KlVmQKa9LB8okDH6Jt8KRpfpnvqgpVW7DFkBtmv60F6D8sKUaKc/tYFPPii9xyo9OU
         Vm/wAdiJBQrBWAHY18m/lb6OVUAGlZqjw5R+V6edORuAy0sbyNFvbQlR2EGBbYHYaDMp
         HvCGmoofgMarzhsIYMrG6HUXmJZxQ6CSXShFHMlCrQHl+KZfdPEKniXFI47FU4TCfRKy
         pjV5Mfhf7aT/KT7RdNyL5qlmZ5J2d13nOKBl3cilDtzUp/0/y77MqhYtn4jwSD0DFnwa
         eZ8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616130; x=1798220930;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IRvy7Ddu62uVV7MCgi/EpFP1GybGxWrfKgGtOZAj4G0=;
        b=FgidFIyNHMq3OXxGe0mtxIpCS7+ESeOsT5fn1wX4aItZY6V4Ol27ZbvduEEeTjP82v
         onS1ZEP6wWWJfBZMHG+mBsQihvl0FFm+D2IZ2MLyretKp8rv64xU660tBfonpxLAuzDW
         bCjR75cwkblZNcHzHZevbOww+B3Rkm41Hzac98kqXv+i2cBWp01Uc9LKKJX8eHNelXxI
         xcHAJw8Hv6U3O9ITTJRDR9NRx5CN4iPbIwpxdcNcmV1lrdQV9GRUd9l8qH7gpGQ/FHcF
         F1aGK5BRQY7jKGtj639g6N+jlFHDveqkeJA/UObsclNiMveh03hmuOPjbr3M1n0ucAvc
         Y01A==
X-Forwarded-Encrypted: i=1; AL+hErFDLaG7WhTnLxdFCFlhu7nN9c5IAdp43oCgb8FiGS9kniXKPOkYIARhQRrZ9C2CXkoNa7isUozX/neUfMs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHc/+xAAup9ihu1Rr6OlID47R5787bnGYmsi9eiJgVBTzO41WA8
	LA/OfIzNcYoclkTvfL6JYuD9cie6sYlSBDBienFT83vRuJZf2w7oUe80jbAl4kEppQBfJ8XEabO
	xsu65
X-Gm-Gg: AZFdTZf8uEk9jLhruATQl2MTL+PTQ/UwjcL9tBlLjSrl8S0dVQ1NFdrrW6ns4+o8Sdh
	6ow/q+m+K0QzevIjYoqrWXLHccSy0hvh6lnwPo7L3JW/3K1n2OG/1qwVWczZ48yrRkEtrlpfeyl
	d2AJuR/XDClkmXE/Sp/VN/asXQEWbS9eex58X158zm+DMCchp4WF9vdgrwFG4ksfzoexyimq1gh
	SNHHrzWQrQobsJ4CuL8rTtc9qI1WKU2k8yEn/XKQ5vT6oZ6XGYqRXPo+ohAsO2FYCcQtDz12BYV
	ety1HbJS2HdlL9u5sb6R5lTGR1xWGbE6p1TTdUHNGUw3vd1UCkA1zSntxLNXZ92Uusp9bzCYqBB
	SygvWezlPmdmgB++N5Kaca6w4CG5Uf/jYvXMpiOeNIYSSgptMe1hy1bpEP6KdfW0ttXpaEpM1Qj
	BGqKVkNfMHkJNa/H2eVTBEuRQjsKBLqBp+EeHBJT/ZgIbaJ3KX9CkaSU1/Ki6NLAXEr2V62m2/d
	ha3EBqs1jHQUj87KcVpLa1QTJkko46zy18IDihxnbOZ2xzkc8ZVY3VwfiAnbopOkby420qo1pRx
	WU/T9fAUPXXTXPcni7chiqCzhmoEniv8II+Bk05Dz2KFrhI=
X-Received: by 2002:a05:6a20:7d99:b0:422:f2a1:eb12 with SMTP id adf61e73a8af0-429e9fa2f78mr6704741637.69.1797616130378;
        Fri, 18 Dec 2026 09:48:50 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 41be03b00d2f7-ce414feb059sm570181a12.10.2026.12.18.09.48.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:48:50 -0800 (PST)
From: "Kevin Hilman (TI)" <khilman@baylibre.com>
Date: Fri, 18 Dec 2026 09:48:40 -0800
Subject: [PATCH 1/2] MAINTAINERS: update the OMAP2+ git tree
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
Message-Id: <20261218-omap-maintainers-v1-1-a422a3e440cc@baylibre.com>
References: <20261218-omap-maintainers-v1-0-a422a3e440cc@baylibre.com>
In-Reply-To: <20261218-omap-maintainers-v1-0-a422a3e440cc@baylibre.com>
To: soc@lists.linux.dev
Cc: Nishanth Menon <nm@ti.com>, Santosh Shilimkar <ssantosh@kernel.org>, 
 Tony Lindgren <tony@atomide.com>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Roger Quadros <rogerq@kernel.org>, 
 linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=791; i=khilman@baylibre.com;
 h=from:subject:message-id; bh=M6fy+lM0nGkxG913jtMqkyQoG8fCO6TCKFvLBC+qexU=;
 b=owEBbQKS/ZANAwAIAVk3GJrT+8ZlAcsmYgBrJXIAFOHmBtSnNVAmMyY54WQOdSDqQCALAbXSw
 dYJZxm7QriJAjMEAAEIAB0WIQR7h0YOFpJ/qfW/8QxZNxia0/vGZQUCayVyAAAKCRBZNxia0/vG
 ZSnEEACSrcpD7NTDwSP22NiMPL7WC5NvhIf3U+0sPExBQBZcKiFIVrn97LPI/52X6zTj584Kp8O
 wKslvYv5z2FClPVoUQukNuf8uv/bJTe4+3UpqNrxk2wCtJcw09DWxugyrVrjITX8Ir6pIBTYQUG
 6OtLssE1MQOFsg/o7q3tg4Rqxl9Kad/vikE54rWyEd4NzOz3Q/LorMgMHuamlVKmvTosXnV0SMM
 SiphJoH9J7fg7/TyBNiJ5tixl0MfmstnStG/ZaOYU5SMapujASly0ubEZ8hVsQ6LcW8H5L3WZlS
 YRLa5710Gj5DciLQJAksJOwz+pJ43cqKabzRl52g3e+8J+M3rtLQnhrf2wn/FDPamzqpJQ0oghb
 vlgydYujr/uyyHwJTzo8yum2WQAMhteh5WwBzy8uo95+AZnnYmPMksWSJNcaqgupUBxuWVgnTzo
 XaP8crGqa252tzgfKF7575fSYJdBdqspGVveOqokJz5LKaQh7uGOeSZoXp7ehjwx/edSfNgiYIU
 I0kd3rKjudvevBkJaA4d+C96m/MJwFTpj6MM3e0pSejOPkXextpV+rxgjNeJ12XWfUwFB6Se1Hi
 5Lpi1NKHQy+GMv3Z3t3pig2TkpcklXJdJWUImE/pS/bGkpY44CdK5qF/uILkfDDx8+GMhrJFvSu
 f7k8M+iN79NsLew==
X-Developer-Key: i=khilman@baylibre.com; a=openpgp;
 fpr=7B87460E16927FA9F5BFF10C5937189AD3FBC665

OMAP2+ patches are now queued in khilman/linux-omap.git, not
tmlind/linux-omap.git.

Signed-off-by: Kevin Hilman (TI) <khilman@baylibre.com>
---
 MAINTAINERS | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 93abbb315065..6e70c18357f1 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -20542,7 +20542,7 @@ L:	linux-omap@vger.kernel.org
 S:	Maintained
 W:	http://linux.omap.com/
 Q:	http://patchwork.kernel.org/project/linux-omap/list/
-T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tmlind/linux-omap.git
+T:	git git://git.kernel.org/pub/scm/linux/kernel/git/khilman/linux-omap.git
 F:	Documentation/devicetree/bindings/arm/ti/omap.yaml
 F:	arch/arm/configs/omap2plus_defconfig
 F:	arch/arm/mach-omap2/

-- 
2.47.3

