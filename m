Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608547;
	b=u29csJc2NffnayyCD07L7FSrznwXBDGMxVYlVaccNVHB1SjtapYjIoFRj3gcC0C5jxkS
	 xJP65AP6K1i9fsfya91E37aOgcKbgsXrpKuk4DuorpPfWuf5xiZck7NgGAHP/mAVg4qrm
	 wrj0nHsqfE8CuVQENy3xIYpF7CsnE3Qy0dW68Vu1tFCCuZOkPfrL70+C+aLNObgAkVm/F
	 USLGiL40MztkxILCmHFpD+Sy36S7TdHscbUCYdTIkhfTovCoKsp5Lc2VVHP6MsEWn+qFn
	 VAI839ybjqcgMrfTZRKj7V1B3R0qqavhh8muzDyc8UXcX+fmIkNc3j697V0D0tqhdYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XrNYUdiYzB+ycdTqj18Fuuu7eLm9A7HHkD1zoBrpdOs=;
	b=PNH8agHRrGV8gWEVtLch2Qz3Dqd5oQke8aMDWDKvuR93TXOJ9Am7GsvW3I+ff+lU/tjD
	 S1NWcIwrUvYuReMVPWEC41oJuM9juho5pLxZqaHD5OMuNmIrX8n0Co0oFSSLugSFu8GAb
	 kxfFHmQhk96298uY9BlOpKajCPg8KPqwASBl7wKkHL7J6IeIPf1mpd++Dxp8D3TdZXDy3
	 P91tCN5rx0+LmyLrIx2cdUh/b/iH+3K5JBtgKNBd6JVCenzwhnNiuh7JYI3vMmRiTz+7t
	 CpUE9JBgoB6v4zuwIg7FEMaC6Jc2eFkvA6SJDZQV77cnmPh//Rt4x7CsxbY/fQmM2PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mkjv6Bq2;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6329606A333
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6329606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mkjv6Bq2
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c55abbe80d3so342165066b.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:42:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797608545; x=1798213345; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XrNYUdiYzB+ycdTqj18Fuuu7eLm9A7HHkD1zoBrpdOs=;
        b=mkjv6Bq25h9XuyIAdykiXyTF2okIyyBRqWObyL+JJ6OYzRVSxN7UwgG9mNLioKCcnh
         MTY7r062VIZagFOaHjxXBR3AOfWsUTpxNbcQZy4bcURlG4sB+Gg/aIXFc9tFbKyQv571
         +8Y4GFZW+PRW1eiU+gfkyfozmNdaD61A39GaK3ud7tmzaMZP9lE2gthw2Vk//ufLYSHR
         NitxPybN14TMHOrKcDbE56aims9TnbKHg7lQggoeP01P9fWykdrwoh2DxrRqhGb9Tn+l
         UR176NQAtwr1XCT807cB97EWAZhQnRt6f9syM0h076HJJBccAFkJaXRL7XIchXmYXDtc
         exng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608545; x=1798213345;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XrNYUdiYzB+ycdTqj18Fuuu7eLm9A7HHkD1zoBrpdOs=;
        b=Wzj88PTiWYjbTkw2gGYUfecdXPPvJAtxy5zGpPfuP3SqcDYAPVe1t6jUWab1MrmtoV
         /iR09ixPEfTj0jOF2Pgfjd2F9UZEps7DwCPQJQIqpNS+nsx/oAX/RWC8TKKewBH/gWa9
         4YZYpn7AfprKD2d+dTbkm7zMMNcvExJU5GhQSGeSfU5b5GwUOtrLpJGN3H8vtv1C0cX0
         FxTURfcaDLYxivQZwrWL0OsIoVZyIpMYLyzcTnRI7ThcIJ2iVQGZfjvzinXmf1xEXbWt
         QZTvZafNsGqRSm87WV+l+iE0zN799OYQdrzy3eeZ9xSWYXnSe8knyytzhCUxNCgQ8Sly
         92Tg==
X-Forwarded-Encrypted: i=1; AL+hErG2bwjmoaqLIUHkWAQd/IlOSLawrMn0eW8u8Febgq4Yg9A50Glbb1+Xtd63CqY+2jGjqf2r1MeuLYa5riw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqNzgpsZ1YBvsYxKxC8ng19jdrramphhZOJ2R4+nlyYcjaFJwY
	lY7faGN4JItsJ/YqWxB1u8kL2PZRb7vSjTTbAuk+rTpfa45i7L4rvNcUPKmmW8kfDCY=
X-Gm-Gg: AZFdTZdtmhItxDR/VXTUFXGtfgpcunR3z5ojt0P+ln3w64IL0SO33OszCdoGfTn3Cgs
	gC5KkzFWtngr4cyeZx+rBNVWYI41SqxR4JLzSn9i/I8kiraDQHEx2a9ev7Y5WApmzbe+lY+FGYB
	yF5ZGuPSt75rctW3Ux5X3upAcpcQ3flgC2iGPot6mbV5VnS663sNrDuYJ5UE2bQ7s380xZN1Icz
	7gW7qGgFIXHt/BTRReKd96ZSyNlSXL/Km8XxghZvRnmwyF8yFrRoMHS0kHOFzf1J8MYcm2oJsLs
	l1HVxEzvoIjGhUe21kltbOiMTxf/NcJvsR/DWDzylgRp+PZtXXd18HHWASfN6J3xeURvsgMNxxJ
	bzw7ECMHI3+jYfWLRLdULV5frmWTuBY/6Qaj6iSNmAuG8xgASwz3Q8e5UabSrgrDm8nZbjTFSN1
	APrdfBXZLpus4d3Ftr7xJQbLSMVxblEin/Lhy4a+Jmj7Hkg8HqMANJPp0owaEdhq4qTxI/Amwzh
	22vsny5Hz8iqDc+H8oNSzVLlZmHB6rs1d15L1S6CQpIIyi+HGuxl6WjUal+fHvy0mlgSTfqFubZ
	guWNsSaO004TPxvL0jHwkvsJAE0NLb/bQRIgL7623KO1D6JhP75JN/7qd/LZb6/imlQMwgK6qbX
	j
X-Received: by 2002:a17:907:e153:b0:c56:b13f:3d83 with SMTP id a640c23a62f3a-c56b13f3f23mr281520166b.38.1797608544988;
        Fri, 18 Dec 2026 07:42:24 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c578e59b47fsm47778066b.32.2026.12.18.07.42.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:42:24 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: arm64: bcmbca: Add TP-Link Archer AX11000 v1 based on BCM4908
Date: Fri, 18 Dec 2026 16:42:16 +0100
Message-ID: <20261218154217.559880-2-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218154217.559880-1-kudzo51@gmail.com>
References: <20261218154217.559880-1-kudzo51@gmail.com>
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

Add the TP-Link Archer AX11000 v1, a router based on the BCM4908.

Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
index c766c16d8975..bc45b899f28f 100644
--- a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
+++ b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
@@ -45,6 +45,7 @@ properties:
               - asus,gt-ac5300
               - brcm,bcm94908
               - netgear,raxe500
+              - tplink,archer-ax11000-v1
               - tplink,archer-ax6000-v1
           - const: brcm,bcm4908
           - const: brcm,bcmbca
-- 
2.56.1

