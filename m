Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798139052;
	b=M+MtYsEnUqNGTetqWOyAlHK6Q+2VCCcmji8cfMl63gf6f6Npu1AdY3w34CDgiRKYRIG+
	 YOgrkxux99HaKUjcDeriWwetc2Ry7YQG8XJZjn/JQqQ7igz7svuVyF/YIkiAfzBz9GaVp
	 eClNMauvc5P77fWYvTSD2JFD58aJ6syCsUKtYkKkwUHsGiKfv1RwdT+Djz95IWPonQuDl
	 Zpv1QHrFVs/0DtkJseqtpyAdHvGS7lndXwJLLUlRpo4n02V/JNvcicae6VAFiBM580FjA
	 r3sJorf5UNEMAi7NYC2yZ70rrQUh5khapOU3rEtjqyaZ/yYOcUseziyyX5f1D5/xyaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798139052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RCCp1wZh9qYE3yeJyxNchNlt3nuuIekR7ipUEDVq6bc=;
	b=JnCmkKOf4TR9Xr1jtXsM//UjtOJD232vOgocfSRN+Gp03RRaaSsOTnN0blL4PzHY6IZW
	 OSOHtu8OQMO/3P1t3WuSx7AIVJ5siLWrLsRoRBsio2ogfSB7GkF9DZc12GYMgC0xjzjWz
	 5l7CcVMUJnSXbZXyGwwfu14ClNzEFMQIG6bits29C+UsGTdOP0bof2TuPWnLW/XSN9oVC
	 m/gHy3Pd8e+X+o6hU2ir+NQLFaMz3IWUIxEZ67+jCB16UV0rgybdRdw2t26pt5uf/g1Zp
	 u/5fEXqIM2IOBQ73BgF/F30F0sKJMFndm6Vy5hv/0ef8iZQr0YYDwCJlsjjsThmrU2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cg5JOk7t;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE0D1606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 19:04:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE0D1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cg5JOk7t
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-38ab487eddaso393286eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 11:04:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798139051; x=1798743851; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RCCp1wZh9qYE3yeJyxNchNlt3nuuIekR7ipUEDVq6bc=;
        b=Cg5JOk7tqLZXhhDSaVSkmbGyO+yxXFD1d6wy8BE5TSfgxK0B4cXYmbSsBIS6xWdbMH
         G2yhUn9AEbwodkOXKAjZQft7Rc5SoJ5AdL3gYVvBYmXMbDpRn28T2tSLpmOMO7RMHtkk
         Qc57IwFNJt3EZrsz8p7yS/ICHstykBIWzVdXydMmPNMlYmn3L2pK8YJ0UNoMLudaWw+6
         7ckKvc0oPwrq5lv0dqQZTqAcioUay03MJzNeVDnHd3XzD4hJSfeaYfq4cllVgcAXloro
         7r9kzJY4fTLxR1Vkg47FcOEGtiIrhAGtHQv6JMJ33kfM4ZCWFLzPezjrRAdgVzsgXfAK
         0sXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798139051; x=1798743851;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RCCp1wZh9qYE3yeJyxNchNlt3nuuIekR7ipUEDVq6bc=;
        b=LZF1TAnzFV0hRHiLTgn47jLHYf7smPHVMa/u5qrdVQDxoQG+wzoPn9axPSfMirr4LW
         hu9o2wZg/SI6ppM02GPokJGb72r7N9znJukMnlRW/ytC0Jc6qA72G4LnPk2RhSARoVyd
         ndI8uw0/8Mlc/uwg6tW59MHlRvRLQ+0wgQRax4OGAyrIe9jQTG6MSZoyosIJsiJAbVJ+
         U/39EukzER7pJloSbX2d5b/ZfAaqQ3NtljzbbcH16ZGJKJJneFDOmzgANOGs7pdRNofZ
         DdScRY/1nvdbl9Cz4KERq+slOEgxtSDUNiIW7Aux0zqAHNKoqVbn9Yo4TRLjkR2kd18U
         oTRw==
X-Forwarded-Encrypted: i=1; AL+hErF/WBfBN7+Dr5m56AaRWi35Sb1Xlb393dxkRnxVrhPUpI/8tjz79442M5ZS1Ifo+g1SjEvxJV9sE5WIAwI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDjL9Y5h/uYFA/jKe1e94Y9xUe/NNLeksok62TJAytouF9OXlA
	DYV8D7crYXUiyXXcWIYeiMbh2WaF5FDjyRv5f0C6Lq4oc7qL+stKTI86ME6ZCvLs
X-Gm-Gg: AZFdTZcgl85kUtfUElGP0V9NTFZkUQdkOUUrmzbGHaHi8qAoyXJNOTGAkBkb1aCtFZD
	+A4JRGh7ax1ANTXlwhuPCaedVKCB1aPb/7GQeo84Z+qVoFQ55K5SqI0UaWkPACVFrUU61f7I/LU
	utfhrHFGWqTQ12xye9GcGGUpXK9oOhAOlqL5UxZvY3uf3t0XKL2SV8w5qkkOx6eHUeK8yHXMyJ5
	lRmOaBbzKJ9VZ7+BZYnJXlGAnH++1yPrivk3mhhWDVz/jI/dOnzYWk0RXP5APk/Kkoy76Sdvkdv
	8v2UaW6bYdEa4tbj7KjI3qzFVLVdKrUl/sjI5+eR3afupEeOQwWIhTD2Owe19kOB7rblVr1DRIB
	IRaBF1u95U+tkIwP+f9aNeeQ2rwvFwPyBokKmYtCbSLtSdCr8z2ffhjUlI3AS0/7Z6/HZEhlyeD
	Zel04PZ3l5Tf20uJY/totvXPXQ/3d42fuZB3ARBn/zDPyPrJFRFGsyr90FX+Nofn7ZiYJn6W3Kz
	N6u9EcUadt80zTaw2eUvecFvSSUyxcmzU8CQcGXYLG2lF55qI7X6syTjkrzTNYHGIdWjm3UVdwY
	Mr8objAhpAadcqzfo1pVAGK0XDbcbN6fElkXJjcAWRJXhScOnebmpISrls+4ibiMWmto0L5O
X-Received: by 2002:a05:7300:7256:b0:38a:44df:5d19 with SMTP id 5a478bee46e88-38b277eaaa9mr11540716eec.19.1798139050924;
        Thu, 24 Dec 2026 11:04:10 -0800 (PST)
Received: from kablaze-pc.localdomain ([223.233.81.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm55369228eec.19.2026.12.24.11.04.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 11:04:10 -0800 (PST)
From: Bhushan B <sinofsovereignty@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bhushan B <sinofsovereignty@gmail.com>
Subject: [PATCH 1/2] dt-bindings: arm: qcom: Document OnePlus Nord CE 5G (ebba)
Date: Thu, 24 Dec 2026 19:03:35 +0000
Message-ID: <20261224190336.1439-2-sinofsovereignty@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224190336.1439-1-sinofsovereignty@gmail.com>
References: <20261224190336.1439-1-sinofsovereignty@gmail.com>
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

Add compatible entry for the OnePlus Nord CE 5G (ebba), based on the
Qualcomm Snapdragon 750G (SM7225) SoC.

Tool-assisted-content disclosure (per generated-content.rst):
- Drafted with assistance from an AI coding assistant during an
  interactive bring-up session on the device.
- Validated locally with dt_binding_check and checkpatch.pl --strict.

Signed-off-by: Bhushan B <sinofsovereignty@gmail.com>

---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index d659fb000..44242f6e1 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -1160,6 +1160,7 @@ properties:
       - items:
           - enum:
               - fairphone,fp4
+              - oneplus,ebba
               - samsung,gts7xllite
           - const: qcom,sm7225
 
-- 
2.53.0

