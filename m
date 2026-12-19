Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695954;
	b=sW74+T3eykkLcgUwaLt6B9+quF9pJYIIN9ojhTTKCXpEvf8Svo4GUagPC5goCRhAV8qe
	 O2lZBtwVne32qMrVUS8xQcKkC7+62pyCL4ZdSdTcieNGSXWi4Aos/SRlqrQuLsVPcuXOg
	 fKyWXc0Z3172+5t4VFOuwtE3OtS0xWLBPBgqVNkKJRlqwHZb0hxamK2JSkpO3MGR6jtU9
	 g1xb7Lg/OAnjAE6Yi00rqfHJHR+koIjwGPMKNH4B5+1jyqvZTyPI/nlaKUZLx5KbP6Oxj
	 Ven8DkaFDDBQi5Z/GKu8hFMOyxgJIxirl5ubEjixsf/rCmM+3lACsXTA8jAY8Y/FUPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CN/Gxpp7kdpxAoRkmOD5zdX+sapIQ3Hx8BAiLV3Qd9I=;
	b=V43J70BBgz6vXl3lmnfuykuLLBZ/io1SgpFbIo39shXp93wsdsURsgZvXxixaRNDqpjP
	 NudqHWEFOdat/lNa61zvy1wNww+NCdsJ/EDeWFXTccc42+j1NlCAtrtjH1qe7VzXMrzqC
	 lUKoHgRpbIXu6pz3nVRAU4HHDsWllUPgeI/KRgmwvRO3WrvGhA0sq52DqsBGB9C/yPsjT
	 vrepIBEI7B3MyDZPbpXjiALgQQsWzFzI/Ht4xkS1GbCscuvsSUarGTrFpeeiE8ZAvQKRU
	 7vInQWlxeNd19P5oaBzpuYboKD9dDfSaeBbux8V2Mp/j1kjVOP9TQWpPUvnh98pin1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p2nSDoQN;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 428DF606A333
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 15:59:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 428DF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p2nSDoQN
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b9c302ec1dso110202a91.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:59:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695953; x=1798300753; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CN/Gxpp7kdpxAoRkmOD5zdX+sapIQ3Hx8BAiLV3Qd9I=;
        b=p2nSDoQN7VULfCe+m0FdkW2Yu9tDBO7+wNzPgan0px4Gd1cp8n5FOOC11HJz224tZr
         9yGvN5QFST6M6MNvCr9OxFE4wJBml4+DXEr6b5TYb8bl1rpMsUx+AN2pnpFQS6LVWDtQ
         xWohNzoBZ0GHCn2vQwkBl9JBHOtH2R/0bQFEqjhsc6rmaNITqKsaNlr37rnnM4Lu8gZn
         blLlWKiSorvTj2qBzCvTaFEP3bGhVjxYgjrUdA8dp4w7e8rCyrd6NoP7ngELb17s6+p3
         xKnX8y5t7u3Uxl2FOTQJ/N/tkTEiB1ygvGdqcD1Gp/fOPxsdISLKvUDy0uLysVfEKAcE
         zeTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695953; x=1798300753;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CN/Gxpp7kdpxAoRkmOD5zdX+sapIQ3Hx8BAiLV3Qd9I=;
        b=2IQnso3atO40lKqNcX4zJI26p2QtzPR9R6dFk4aVnY+ehXlxkvYZ4Q5wmVwPyUvUDY
         xKbZOE8qPDsZm7EftgW+7l5Q+OwJTDBtadYir6dNlSjWb7r1df36uS4ld6g4LLSWopjH
         UdGSkq25xSiUH+7d7JapHc6X+eX0k216N8atVkaPXpvUIKm9lKhGeVz/AK+IgTmePdeI
         yQzzj3yxQPVp4B0FKMD8LobFnZSfytO2DmyzljEhrSr19M1OWLtJczH9olnJRFumFZVf
         Hy3dX2AXzO1b511Eknu50vH9R1qjZRp3GMvCMnOqmbwDOa+2KAy+JPE70n7GcGc8xqBL
         DV6A==
X-Forwarded-Encrypted: i=1; AL+hErEo8UWSs4Oo40b/NwxBqSd511TYbbkNbyJt6Jzgb2ITcZhkjC4E7q62PkUahj8NzwYh4QuLCD2HBvKxhKI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwW9gYB26u4m2aN77cdV+WP4c0EXbDR3p/gTgRolOPAYHaaM7U
	dVzZ79Xxax0eRcIqgeKY1Mh09Wcu2VUCR+BrggJ59HBrWVec2rb7L/2zpNg/ZJcAOpk=
X-Gm-Gg: AZFdTZdQC90QrSsX8wsn0Dw4SfflsOiLHBzS10koEowaCc/nRakM96LnccjKgkH79X2
	Lg55UTb2ZxC13MKiuU3cEMnQyopWSa7nl4iu05slToGqQ/9tYRtQsfezCCn7o2VyPe26o7CD6EL
	heRBcVO/GG6wKTO4pMb3zvCkUtCe904qY5Iqg7if2+OgVKEZw1v9rsgthIRM6C9rtECibshu1kX
	qFOC1ie9/QFjqhwX4bimf+MsB7XPsM+r2Va0DZ/tLWgrmVacrsBBzR/gaSbVN3/bRhCWcKFzC+F
	JivGxqnDcAwhvfjxgf6+LloFhtemJQBmlOY7Hf0jMahpX37bUtQX2k9HpczS1hTdIdQS9cONZDW
	VJyUSv2uQLPC1wKWF+xmYeyPBMW0IwPZre4S4vQaPrVrPZWfB2Q4OUawicVUKv1TZ+WIfeXDWaG
	u3Ikouv4owfeXmmlHJCWBuWqIWi7WrSgVyPho3e8kctwg549fZYYSgwyEKj4lxSuDFiBXJ+4xWx
	OVb2T+K96h3NLVbzXd0Ob9LQWABHoeZ6n+RCcxOX3xKM7YL5Z5x8qQivLCBhh1rEvXr/9Q6rU4Y
	pTJXTJr8kFBVAM/6yLV9cKA/V2RPp3I7PMsHJUt0J0qP
X-Received: by 2002:a17:90b:5650:b0:3b9:75e6:b9ef with SMTP id 98e67ed59e1d1-3b9b68fe816mr1747461a91.19.1797695953516;
        Sat, 19 Dec 2026 07:59:13 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b08dd528sm3816566a91.14.2026.12.19.07.59.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 07:59:13 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	soc@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 7/7] MAINTAINERS: add ARM/PHYTIUM ARCHITECTURE entry
Date: Sat, 19 Dec 2026 23:59:04 +0800
Message-ID: <20261219155904.38646-1-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219155405.37268-1-idleassetsd@gmail.com>
References: <20261219155405.37268-1-idleassetsd@gmail.com>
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

Add MAINTAINERS entry for Phytium ARM64 platforms covering the platform
Device Tree binding and Device Tree sources.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 MAINTAINERS | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 38fdab4554c6..04a94916036e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3463,6 +3463,14 @@ S:	Maintained
 W:	http://www.digriz.org.uk/ts78xx/kernel
 F:	arch/arm/mach-orion5x/ts78xx-*
 
+ARM/PHYTIUM ARCHITECTURE
+M:	Harry Bit <idleassetsd@gmail.com>
+L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
+S:	Maintained
+F:	Documentation/devicetree/bindings/arm/phytium.yaml
+F:	arch/arm64/boot/dts/phytium/
+N:	phytium
+
 ARM/QUALCOMM CHROMEBOOK SUPPORT
 R:	cros-qcom-dts-watchers@chromium.org
 F:	arch/arm64/boot/dts/qcom/sc7180*
-- 
2.54.0 (Apple Git-157)

