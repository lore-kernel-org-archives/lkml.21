Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795911225;
	b=PgJuagVNdj87hbreWpt8U8pOXfYghVkNHCPXoKW4xw8gbIrKq5fFljFoN2dI18X/IQCT
	 SmdWcGSB8HEL9W4c8udn5iEevuYP542+cuSn/uajtmR532pWsT1El1Ce5R0/DCke0yDRP
	 Pg3qrzBtZ6ppnx6XSIascHwt43LDM3jHJsYRhYV3biWf2F0Bd3jhf1MSx1Kl9857OBL4C
	 sbaBKDN4JIkUhgOkpa63W514ip/l0iI+LL21xKL0PGGsByzO5yyTxbXTVYEd98pZwTa5M
	 lkZOebZt1DkNYQOnBRLAuHeN8+5sQcM9uIN2fSpG+YrrRLt+NWhXZ8Pq0hc+6l2qa+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795911225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JzARBBGT7qu02SqrrS73WJA0zKgHi6WmWmKRlVd6YOo=;
	b=Vfqw3PaTyCajwJZxIrWePFC1QSxeTsn+jhJaJRMoh2Z69E2Q6AE/jt7m2Fm543IJTZpk
	 EV8jj8Sczoo2Q1edtJlRxbK6aaFW5aO9E1Qgd6AeroF6e39bwHfp7m+2Qkh+tFC7p+JeS
	 pcxZrr/HKxWbNeGnsSY8o3Zo+feGp7h2ZYl6MJENTNDuEN0hYOpG9hjABjIvSnrNLaPNp
	 CLWzCqM4zcl8gb7Te02mFHJCVQGZFRGjHNVWKuXdOfwsAi90q7fP/HYhUAL/oj2Dl9BDV
	 pHC6GKBg4WPYst5Y5WuuncAdjUpFyA+Nn2FthQYyCSNvxhlL8ZrD1wbjGzkJFzx4oiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bqHJd2ls;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04FF1606A335
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 00:13:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04FF1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bqHJd2ls
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4aa5833c263so8956217f8f.2
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 16:13:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795911223; x=1796516023; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JzARBBGT7qu02SqrrS73WJA0zKgHi6WmWmKRlVd6YOo=;
        b=bqHJd2lscouVG1rB7tza696WqyNF/IgQJfYELbfmZh10FuecxW5yPO0kZ80QWpyfAs
         OxzO7AKTySumCKdyWenvdNZeuZv5hwqYi4NnhDIX0GrxTGYm8ekm18W95PyB23RJ1gjx
         uF1oLOEK4tsHW2W4BCM3V/jUDxwwJjYEip7AWqBRnvvq698CsPjACPtzpIX5bkRGeSIb
         zjoSdQ/2tmqYhiMxrfbcKFBKFHobNbYU/6uj5G3tJO823Tt+eA/Juq7PskUYfSctC07i
         0/bIL1k5nYUpoj5u9HaySKHp0nR748gk0gVtZQox6oN7bu+jApRbEfkmgE1pmbehORUG
         NIqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795911223; x=1796516023;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JzARBBGT7qu02SqrrS73WJA0zKgHi6WmWmKRlVd6YOo=;
        b=Kxwt2LyAe3MNUsIcrz56CVr+EBcPhHBVZztKdiEKKlf4PfN2YEFNT0TOM4kH7spYxr
         pWJ6ra44MsvpjEZyKlEyZUqVfvPDv+QzymzTonrgtKJXDtauGNthKb/3b6dMCCEES7mb
         MEa+xoLFHffH+oSkU2vA5IPYqdIilAJptS1VAspldHIG9QMVc6ql0xy2nW8xi0UZWy+l
         2lHLao9uUYhCLmBSVXzKRC/rHQ01qpB+NIUjvf/AfDdJh/SRC+zN4mhUhh2l4hgNuEG6
         2zdj8VDKFUX/p7P0C2wvqm3Zb8z21Vp6+zSDgQL6JkZAi4T2Zg9I5T4NmFlzlchNN6xW
         JAhw==
X-Forwarded-Encrypted: i=1; AL+hErH2BMafRT8XTzPr/vqptVGWJvJXFP3s5DQ04x8rGfwY2T4xoYLeJbQ/1JXMDQjIsA/coCqqK0DJEHT9o2k=@vger.kernel.org
X-Gm-Message-State: APuU4Z/49Ujdmj/RQr6K5v2ZK3BWUtjQ//TKol+J1q9nQ1q1AtEhQAzz
	Usufcl4YRgxPcaoeehon3Ux/UBdnz9OP5bF/rZWRSHJvT3k86U1SimEd
X-Gm-Gg: AZFdTZdo6euwHeFC/Oyil57+y4ejT0XaJ66iV8smeUtL2Ms5lnEOMzXKpxHVGxLN6xt
	CkQdZFRvnVYFG1CRKKR28IoGKBILcNvkam6NlM6h2W65E0McuWJbAodMwdSKxSR9kOHqscQycsd
	ZQncgwlkTuRYgelqT4G4hMeUQxDt1wll4FE+HEfl9Lc76g83hKEkdwZ1TWatg31XFjLfSnePQwU
	JxTcUPmWIl/vJRh+rID1hyj2HIIG1pCkot0csd2y0gX/hTwp7/jwSKIZapW2R+0avsfHBlhLge0
	G8L6RhO4F9ZjRkOoZzmVQvcXhU6e1acyvhV2lPBWAj9c6ZqUCm/wy9lUNPH7A6+4elc6uaRttfr
	nAZott4K66ZmNOfWG+oafOkSuOrztpzGYGGzNY3AdfUdob90q1YQbN7vbG3lXGgvSSvmunZ2DM/
	1MEow++gx0eBZqs/qpURbx7RFq/hGYOjkss6CV0h+RDNsmJq5lYPibukWtLRa8Qp6eRxgkkLBwm
	PHT3UyF00QwkXHtt9ZmuHj5lFxDnjKXidlKISS7RaXN6mdA5mnJsJbPnsJE7jqtTbAZcea7sLTZ
	TuTE6dFBikKubCqUsffTfBltG3mkxyo70O7xxa/rSAqsWNH6qKCUIf+MJ/KFEq2+vX5UWBvmo+A
	=
X-Received: by 2002:a05:600c:1c08:b0:4bb:7757:fe6d with SMTP id 5b1f17b1804b1-4bb88804c5fmr724753775e9.11.1795911223404;
        Sat, 28 Nov 2026 16:13:43 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d1bsm57854451f8f.8.2026.11.28.16.13.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:13:42 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Stephan Gerhold <stephan.gerhold@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH 2/3] dt-bindings: arm: qcom: Document Samsung Galaxy A3 (SM-A300F)
Date: Sun, 29 Nov 2026 03:13:33 +0300
Message-ID: <20261129001334.988276-3-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129001334.988276-1-vlwwwwww@gmail.com>
References: <20261129001334.988276-1-vlwwwwww@gmail.com>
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

Document the compatible for Samsung Galaxy A3 (2015) LTE variant
(SM-A300F, codename a3lte), which shares its hardware design with
Samsung Galaxy A3U (SM-A300FU, samsung,a3u-eur) except for the modem
firmware memory reservation size.

Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index a71577958..025f5651e 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -310,6 +310,11 @@ properties:
               - yiming,uz801-v3
           - const: qcom,msm8916
 
+      - items:
+          - const: samsung,a3lte
+          - const: samsung,a3u-eur
+          - const: qcom,msm8916
+
       - items:
           - enum:
               - xiaomi,riva
-- 
2.43.0

