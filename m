Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797813975;
	b=OZ0OFQr0EpBosf5NxmuyXhHHvKZiiuF2CbA8PLr/cEFXl48EICO7HdHctJy5xdvpufjO
	 seTcQASLzckRGjXJ9TlIfs5OJox6Na9s5A/8682ubLvoiH2GJe7K90SjXvxr31+YdrIze
	 IdhDdoWPgplCbLn7D+8G5tYMOaKCF0vVs2minNQEzvTilmvM8wB9w2EER8PVNIZxXU1YM
	 gHP46bCo8yqdRfzKN5WU8wkdB84V38jA9Ytm871OS4/uOSjbRAON1uM4NHJ43ftborWAV
	 QrSt+dr4DOxcyHlA6kbU1ESwuie2rF86rBicC6Htt9kxt3Abbp5Njw1ViIWWjpHa4aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LFf42BVAdsYSC8be0j+FgxNDqx45z9AJ6f35uIWhZI8=;
	b=3W1+NeONZBbUmSOjQQVuzX2o8fSpKf71OGmRh+GjAk6lXtoEivpZBb9LTd1R1rgD53YN
	 c5QtIuMrj569eSu1nTFrrS3UR43WNXN8NJu7+UBVdRKr+paK5Eu0oKeEANUNArNdUtLWo
	 l16p+3eVNdjhA3dodET92BqG1C113KHGVZih+CgocJ/hXk/AO8n9Fk55KPGJRyGpCEtFO
	 of6jjofMSYpeIq59X259KyDDwOkqoZO8f/TbnXmY3iEXeKP8PBcqMtRier0Vj5euwCG3z
	 optTD4xniX+vh+hpamFfo8pFJz8Ou2OW81kh3E6N5iQy3+6qyw8HXQEgHzEhj0AVYVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b0O94nhV;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6CC2606A332
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 00:46:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6CC2606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b0O94nhV
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so2560035b3a.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 16:46:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797813974; x=1798418774; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LFf42BVAdsYSC8be0j+FgxNDqx45z9AJ6f35uIWhZI8=;
        b=b0O94nhVWmBuLVWcSvYjOmVOHaZKgxdqie6rrU6mERLOJZuSVzvHQ5iookoHqXQXWz
         6umKaTEUdZD/MDuvvJJWhrCnJXLnE2lPGtfzjcVhVW3H+OVZLQE+W7Q5UCs7sPIxSNR9
         IyKsCstMYhM2HckirB1jFnbOQZM/ypazXlGn1DYUH48udnGMUWjp5C2EhePCYVawXDbT
         PQtiBfvqDcTV9U4KJFr2zRxQ7fID/nxt2Q8TEejSsZbszz1utlM7vRH7jrkUrN52ifag
         xdZ5Z7a3sYWZlLKq7LwdI6FirPACiZWJ508UVVkuky2MMK9BRGqxZLyrDkDSTnZHgf73
         UKhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797813974; x=1798418774;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LFf42BVAdsYSC8be0j+FgxNDqx45z9AJ6f35uIWhZI8=;
        b=xlAlpyiO1Em8VjuG7bE9rTig2M8sc/nYJ3rXCKo3eS8kc/wQE1u+5mdtPgzLsZOFAI
         sXOkJxcGmLxWCfwsnu3eTOV/dCuhoyptUhh1zQHeQhuLaw4nya141Ap3byF52feRQaL1
         csE/DQmTfUXTbC2y6JmHJ7embi9TscdKNhdbDxmCd+oKYJWwoigdyKAQ1QgOP3wU4Car
         18J+w7rkytvVDpeuDAM8IWeU3ItcKhB/tklYCGb6aAHvCQFSO8uw4o+SR5lopatDMDkL
         0MmrxtjNbxzOitcSs6wcxGG0at6M991QDjDT1eeMWLDCy1Tye68nhlmNQc60Fun91GIw
         Wu7Q==
X-Forwarded-Encrypted: i=1; AL+hErGLmHZD0vUNqQSegYpI5whUgQnAlw/mj+HwZPwL4xGD82R0buWby0VO5GOgr2dGR9wgs8WLCiGpfndppGs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqK4+Q/b882n95RnKnEqVLSIrr0mY6ywLu5AcJpvYxlPn27gm8
	+OSh57H3I2KK0TtzHofDdooYowLigODftfEpRmrjSaYOuSYnMsn5ZD5i
X-Gm-Gg: AZFdTZdLWZ1OHXN1XMH65v7XS97ak3dCczHcicOun1weZ5QBYRf6WVPExebXxzDQJFn
	szAc3NM1NvHGWmmDljmUjM7aFLnQ23ABiz/Zc/jLRGmMhL/dDTshsULZ9rCywgiPyS85Nh46p4S
	5uw2dxj+B+c9XT0EwXrqEt3oNzzheHocxEYkKXf7Ly5VN1mS/2KocGDDgAw8HdZqUlXRjCXnPy0
	QStoT8HDR8sYB2upC/px5IOoIGM2YKbG7Xn+tak3YPb5kfmPEkhQ+LFR/nahgDlKIdcPb9TuyAB
	QF2OhfDGtGPiDgQkmIuWLLXlF/ABBYCvrOCk9KhZBZP2mevsEZyg90ddbOCgTChoIUWNhVmTVB6
	Km5p9LlkXUUQY7IuqdFwmDYsEAo4cFO0al9PhPc/kZ/pGn/j1xkiet44FKWcd75JytE0KhK1rHz
	u5IwCY2EfWYFsjmdu0kQuy+YEc6Nrsg2L0xqLxujM3Jz5z1uLs6Hw8jlU7HXiaCQnv0U1h670zu
	xX729qDWUZTSzHhlHlzMkuCJHCMs6hkBqE9dVDnmzKMvmEGkHV8ycCQ134bK73rKIiJnobxxnD/
	LtSgyXE90l4HhfItxW6pwjA9QMaIbW+CrcCMDg2hqv++LEcAUZyFbCaFx2mQQPN2
X-Received: by 2002:a05:6a00:138b:b0:8e1:4e60:edb3 with SMTP id d2e1a72fcca58-8f2460f875cmr3729013b3a.47.1797813974082;
        Sun, 20 Dec 2026 16:46:14 -0800 (PST)
Received: from archlinux ([212.192.12.80])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm4023698b3a.37.2026.12.20.16.46.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:46:13 -0800 (PST)
From: Mikhail Kalashnikov <iuncuim@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Ripard <mripard@kernel.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/3] dt-bindings: arm: sunxi: Add WalnutPi 2B board
Date: Mon, 21 Dec 2026 08:45:32 +0800
Message-ID: <4cf8c81c4eaf17a4b0ac9b71d485ee3b6be91e65.1797812116.git.iuncuim@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797812116.git.iuncuim@gmail.com>
References: <cover.1797812116.git.iuncuim@gmail.com>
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

Document the compatible for the WalnutPi 2B board, which is based on
the Allwinner T527 SoC.

Assisted-by: OpenCode:DeepSeek-V4.1-Flash
Signed-off-by: Mikhail Kalashnikov <iuncuim@gmail.com>
---
 Documentation/devicetree/bindings/arm/sunxi.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/sunxi.yaml b/Documentation/devicetree/bindings/arm/sunxi.yaml
index 28437c47ac..31bf943596 100644
--- a/Documentation/devicetree/bindings/arm/sunxi.yaml
+++ b/Documentation/devicetree/bindings/arm/sunxi.yaml
@@ -958,6 +958,11 @@ properties:
           - const: utoo,p66
           - const: allwinner,sun5i-a13
 
+      - description: WalnutPi 2B
+        items:
+          - const: walnutpi,walnutpi-2b
+          - const: allwinner,sun55i-t527
+
       - description: Wexler TAB7200
         items:
           - const: wexler,tab7200
-- 
2.56.1

