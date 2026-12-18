Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607244;
	b=Eh/Pnk+RGt5XSaIbIyxqWS+9SS18KemK78FfBKPI/b4ShcR59WgMr7zwcy1lhoXJzFT1
	 rNrV0jMjMvhvBspbbK7G4nMkjt6ss93KNwmxXHCmB1/yJclopf2GDybcZW+1HhZ0ih/5t
	 6f0QK0heTn32srMY2lO0NOyijtHpCyVB5y89wKv5Db6BZpp1pQN81jYTc+i5U7uA9s87X
	 gTSfm6fsjnX29c3eMPaQuyyb3CSF1VWES2VQnA0xGjWIfTeY+SSlp2Ap8Ewq86VOjrP5p
	 GzsYkeZlh58sM9/fH1SofTZdxczHFLnpj8/uqxuI3lXm3RH5pGroD3aLVYLR14bWFtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=du9H4kO01Dt43ABjRckAw2gtAaH9SPWVQLEEoMjHeoA=;
	b=wG/BTio7xaAeS0palSzCCceZcyYR0xrHAZ1llWGCmLN82lcsgK//jUQFFH9KrnbIn6VT
	 EexFddlQacQ4HiXv9XV6iGbyusFSyfmiGhZhYktly7nY5sl0QLf+O5avyqYB383U1lYJ6
	 NknqbY9brzbBD4hrFkXf1PvWVIoT3sktU0UmytlFKA3dwsES5lmEE9WCPd/CZiJvjCo+q
	 L6rXzsqn39ldr1C0B20YziHjFbwBDIYOJ1uaYVKXRBNkF1FzfEuw32jY65NYNN2l7uEFQ
	 vNGisis/zkisA61Z0LunDwlsJth5Um8b8jV4CquYsXaFnrSPrbcxTZgj25VasopYbCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oAc17tOX;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C37C606A6A8
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:20:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C37C606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oAc17tOX
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f53ed6a424so13731255ad.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:20:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607244; x=1798212044; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=du9H4kO01Dt43ABjRckAw2gtAaH9SPWVQLEEoMjHeoA=;
        b=oAc17tOXVa20IN32foKTYHqxOKybaFdcTtMo/SGMRgU6rjR6zc0ZcLNFNCrWqdXqbL
         RQopLCKvio6HA+mBFdpKKUpncIhzFDf8kk735O6CRdsUY7MEHUWCL2Y9xTrv4fCKoq1C
         /1xW9fLYUeJItrYlha0/Qoi69P9yeW9rxe4JS69n83hyRnfEiy6W9rPrNMFCWVfInX7o
         838UzpOL9/J39KL+MF31AO21B9FQY+AkFOxFSvaeipTk9mh8T0xyU9X0MCddnGpM7uyr
         ym9fF17vXHGQkhY+4JmCRqydCZeeE7wmsDY7JCAxb28OXZTHHgzNO+hiaFGqacpBhgiw
         2fKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607244; x=1798212044;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=du9H4kO01Dt43ABjRckAw2gtAaH9SPWVQLEEoMjHeoA=;
        b=0E6bamBMCaE0Au638SEAPgGsX9e/cMkAC51hluddKroYiUyjeDA3eCrvhEeC6UI0YX
         h8Vo4+L8Bon4ToyjIQ0AAW2XSrP6DCSSCiu8dK2Yy5aDiWb9fYYd6SRBpSuwTk/AsgTe
         ICvYZuNdRrYdIvZ4WElaSbj92Z0k6R2E4VumtxFDgRCIhPDiTd3gnZXnT7B1A5tme5+C
         Bzeq263w4hxKWDrPbYUHF6KlDTCejvyGhtNmJfqhXUwqsaDjAa+p+gu6jQlzuR66COpZ
         RSrlMtIregXl+sHK9F0t4vLYbqYRR0RP8v/EnnGN7JbBNItnoPGTpRy5CuOY+O3Ba4yY
         G49g==
X-Forwarded-Encrypted: i=1; AL+hErGD/Xs0n/1I8lTh1WYnroIUtKZbMxGdWus/kt/QW3QfnCFxG6LMUUaUzak1ofzlxaDZ8qUKpTbNSSInYnU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0mOPj2BVdzFX7e1h+CvwvBGjk4WR+HNm0zdycE6fqvbDLEPWP
	9Leded/qoMJ9fbfB/eOBX57c2bLzTQ8fbK8qQkzf6XagBuBUMdqF+6lNaC/jDWIJziYAxQ==
X-Gm-Gg: AZFdTZfhnpYhhYSBkekUocgYStpPIDhJGrWQ/LGMjIHx8YZK0Ba+xlnfo8t70TsANHU
	2+Sakp8A66yckfsW+lolud/ooFS9pVksUlFzh1/rH4+GsKnICniAhLtr3mw3SHyNl7Zd3b+vEmE
	dYeoX4r1QBINg9f6JeQfFk//VuaoDLxVeG4RjOCYVm05yXDL742NI5i2/MXvy4ZJ6OAWZrqkzat
	DaGbLF+0W0NyjjhfBl0k6tQebv7C21FqACFWQWaKSdlxo6msGkRzUjuyGerQYyH6QBB3ZgM02en
	5LYJlBnNUDum7mCnmi1/kIHwIp2esl09cbj3TzBsHVk3ql+DBBuojhKK6BqWN5atigO66lqYF5U
	dgSF5/O+EGpmN6l3bw+DuzUy6ELA2jWcUDz5Npezt9LFFgb6iy0J+6q0B58GfdYbLs7nFlc+YSu
	Any7dhtT1Rb4WKXtzcL2zBs4VpWD31mu7uAx1thm810b6ZP+ksbkbth2qhmHfLG4GsZ8C7UI4lm
	I3pFE9riCT35e7sXtBYhj+r+Tx0iPx/Zl+DKwXPi86ma49L/C7vzEiif6ssIzOy4pPCSOAKJaoq
	E9+XFXaNkv/AIbkwuePF5mHMb9HwMCPISF+AaQy4WH8yc0/ISKD2QVsC1ijyrAjPlfrLQM1wFZc
	os8bHuWJodE/HEKvW/qfymGsOKWYkXgdU+RdJMz4IytEjQEQxDpXlyKjC2gA5MYgq3tJu1yd76f
	M=
X-Received: by 2002:a17:903:2304:b0:2e9:9a19:c43 with SMTP id d9443c01a7336-2f548b4e0cdmr55291255ad.15.1797607243503;
        Fri, 18 Dec 2026 07:20:43 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm99931605ad.39.2026.12.18.07.20.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:20:43 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v4 1/8] dt-bindings: vendor-prefixes: Add Southchip prefix
Date: Fri, 18 Dec 2026 23:20:15 +0800
Message-ID: <20261218152022.13561-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218152022.13561-1-jerrysteve1101@gmail.com>
References: <20261218152022.13561-1-jerrysteve1101@gmail.com>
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

Southchip Semiconductor Technology (Shanghai) Co., Ltd. designs analog
and power management integrated circuits, such as battery chargers and
DC-DC converters (https://www.southchip.com/en).

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index a7d2f773df1a..dd07f2de251a 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1619,6 +1619,8 @@ patternProperties:
     description: Sophos Ltd.
   "^sourceparts,.*":
     description: Source Parts Inc.
+  "^southchip,.*":
+    description: Southchip Semiconductor Technology (Shanghai) Co., Ltd.
   "^spacemit,.*":
     description: SpacemiT (Hangzhou) Technology Co. Ltd
   "^spansion,.*":
