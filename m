Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374866;
	b=ugeuyEXWRamxmTxNlqwn8J6aRfh5gTlXf8f8YozyaBV6rK15EZfWLc45qYvSbXGrfIfx
	 l2VtRCOcyNdQTfL4+K4uTHsGnXhSFL1qSUe/L0RFve42pJf6SZWXESvEO15kWr/OgLN3K
	 ei1EenD4SfHRiQZpkp4wKD8BNnhtkYAqasnTNbhk6nMbXpgAePA2yjjseqWxKG3rsRIic
	 IksJZ4hMfJUnAUVX84VtEQYSZgQfj3PGnOxcFqW5+2K4y+8KLJCadikVlhZKTWuXm3h6i
	 OA+3Ys1gdKvh2SRlQLSG3sm68tibgAPpqknc1k5jlom5q+CSyQ39yjA/5WwlyC6YK2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rFTwnksXfddA1EAefR9pEhi2v9GKXlx8eALvqdPEiwQ=;
	b=Wra8Lp3q29IZbPoqacJzxTdaWcG9S0sJb/59WLxI1+ipdJbze4Yko6MmwGgPEhDcY85y
	 WXSjeBrN4BsPSXiRH+QkrdGPaWl0GOwHmhPeIjPdH+CK97MeBGJ9zqZXFAnIUMsSfZfkZ
	 4+Sa7Ysuax5qOQYp1ngv/uwWMET69cAlIOa/D7ffToOfxkMyuv8nEzZJVN6IsRCORtG7M
	 WkY5Knmtg0mQegCHls6PR1l85NqQ7dyoVIgT5wFydmsflN00MAUyb2LUUnK9RMoHvHVdG
	 tPuxbbEAoP87RVttwejgCODGh73o41UAVMF0sq8ZrzGObCOS9jqRmvCiJQYiFkja06A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yVq+jNUS;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA899606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:47:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA899606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yVq+jNUS
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so799226f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:47:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374864; x=1797979664; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rFTwnksXfddA1EAefR9pEhi2v9GKXlx8eALvqdPEiwQ=;
        b=yVq+jNUSxJWeAHI6uNpCyjgf3/L1lhTuhsnHenc8OaVX4wZbmsNKXxigcmYNH+HoiX
         FejRaAutugJWrE5DdF/N1MzbIal4WJpi5x4mZDkSvhgN7sd6Ns1nQ//AZf4gqLnmB4fs
         9GFBQLKQDkgo1MjEaJxKbLB2alRe5rXFT3S11bId8LCATx133PIR7JVnvyvSdR0A+N/A
         83O+FFmwGOfi0Qo1sy0USmW8KdponKoSkIz/svBUozf7Z9bH/dEFc2Zfm5RpiDw1YxbE
         gfuudAK+i2Hrst8C/fOoJma3QcgtcMru+E8i0wbJbYS8vHxlLotJxV1BcEYpymD/K5N/
         FFJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374864; x=1797979664;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rFTwnksXfddA1EAefR9pEhi2v9GKXlx8eALvqdPEiwQ=;
        b=Q8GZsZGZK7E7NVtevkrRsO+XfQqLa8ZrOeSyE0iecy5HHihwUKUG6y5VgNjX3ls0fi
         RFce69Y0mWRiFzAjfF9zwtXDD3W3ett6HpE70n8V0Hkwubjfk5Tl4CFPxzp9R9WbVaQA
         TQtrKua1QgtF58wL3dlKVYaXeVSyahvrvej4rDzFMdqXdPwGsROXo8WziJBFlNcrKj3q
         fZrTiyLpSYHY0uzNJK1cY+3kC4MNK3aNSJuU2GPsAr74tm7W7a1cbTMdFgxXSxtkrjBD
         77+avQYov6Uyzog+zLsOwPXIli07MLm9ckjTI2kMZL6RtBIC3hmwYsum8ySLWltRaYR/
         CBrA==
X-Forwarded-Encrypted: i=1; AL+hErHo9fUm90XDjNGCjcaITA9kSICo6uRYxJGST4S+v2phyKPdoq/4SHR5nZ56nP/ZdnQ0dMTJwa+ru4WkQb4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSACBAK0CUqdGrFijgZub3+h7pAijgztWonhySw2w/CSkmUtkN
	mdmlANe7jZEzrqNz8dC2Zbo05hGUxrQIAmOngVa2ISiW3U9NzoU4c7nq
X-Gm-Gg: AZFdTZc1UZrNMv7wVHtAArWiezeDnY2JJcaMqqHngD31vKsv4r7TIaAyHFZURL0xtyc
	dUx0U0bR3iKPgPqhN4rKgK1JwFsy3DMK1Bg5MSI/En1MnpjTQuyh0gEiKjtE8sAFgHPCcfkjJgP
	dT/x9TFEzmROtR8LgPbsC0vTQ9w+iRmZVOcYjhVIxUYZRsh5Lh8bNsLf+7OL4BzU4m8J6iErTFA
	q3/G8/ZTFDFkc+4TB2w+60FMzzCkds0a6cBLjoN269wEMIiUNyFk5mUtu1bWAL4G3Ue8xi+QukU
	3bjyE1SPuhlb4ruLQ1+jU7OoiLNEoE2SDJuF0ILwfCuczAAQwlsq8dEpjNFaxuH0Pf0QewDB1DW
	SjHVyhJajw8ti4A3NlcloTidS2MlvnQE9uEspH4Maxow+fNcKGOssNQodmEbtI0nxfAn2dypid4
	2ZDB3yftsBUjaMxX4bDDTED/gWLz6cqZBo+G1kwi9qpqOp6aNIU7W7WNZPz27VCEaCiTugCCF49
	cB4tOaDwQkEgvZJAZAbd+AuLtwiLDGm+E6zY34zMZiUaBhz4M2C0pq3yxaUxuh5eO56CerH2COG
	lac8zzBOtsg+mzymUY4IQuLOQN0=
X-Received: by 2002:a05:600c:64c7:b0:4bb:76d9:f81a with SMTP id 5b1f17b1804b1-4bd92e5213fmr14019205e9.34.1797374864134;
        Tue, 15 Dec 2026 14:47:44 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd92876c72sm17961425e9.2.2026.12.15.14.47.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:47:43 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH v5 1/3] dt-bindings: arm: bcmbca: Add BCM6755 and ASUS RT-AX56U
Date: Tue, 15 Dec 2026 23:47:36 +0100
Message-ID: <20261215224738.191955-2-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215224738.191955-1-wafgo01@gmail.com>
References: <20261215224738.191955-1-wafgo01@gmail.com>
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

BCM6755 is a SoC of the BCM47622 family. Add an own entry for BCM6755
based boards, like for the other BCMBCA SoCs, and add the ASUS RT-AX56U
to it.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
index 354bb1420cdd..54f248a5e845 100644
--- a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
+++ b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
@@ -98,6 +98,13 @@ properties:
           - const: brcm,bcm63178
           - const: brcm,bcmbca
 
+      - description: BCM6755 based boards
+        items:
+          - enum:
+              - asus,rt-ax56u
+          - const: brcm,bcm6755
+          - const: brcm,bcmbca
+
       - description: BCM6756 based boards
         items:
           - enum:
-- 
2.56.1

