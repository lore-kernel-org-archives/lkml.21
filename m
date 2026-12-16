Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429508;
	b=VSJ8MojLwDz3yKXOxBHq1unJTdvrPURet9sDoWghLqu4shGAoV9EUjCn9fGUEl5AJPWW
	 Td42bEEWcBoaj4AsUepNqlg99S3NSw5JbAWYN1r9OU8MZpwD3e/zcB7QqHfx22trUfhCG
	 74UNevGKR3xKlFZuq3lsvtBulQw8xxniGwcCCqX6YxviEA+oVI4MS/qWgTckk5Ra+FfiN
	 x4RFCOf7TwSY12M33ujdqXJTPvhW3mUT+36ltZcYCbPuVEVE0IcUKXXpxnxh2UEyVXVYM
	 +tnfm2yt0gcHJRwWJtKMyeitia78L2hDL1A6AVxTzi0rpF5APkx868cO1oIlvaJij0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xGtba9sn49SUFfu+hdhc8gcsHJYsFLVEl48Qb3t9XIw=;
	b=BJprF6rh7QiwxkMO2S5nzd1zDWvprXpXNuM8hg2ep5ipaDekCu++Jb9akt9PSDwte5wX
	 7KSsuBvJbP9fTDLo4hEHggBTFcPqvaOspSpZPCDgaZ5O53zmIe8f5kYlmQ0irslvezlxE
	 TKBdFynB0xZPV8KoZkutBWHRbpexJyeVfmgLiaPjhmka2f2YVrfQzgQMiQcC4f5wrx13h
	 GcISQ5I9cQUU+F5P8e+4ySWMU2NrNb4NVDwxmT4YhKqAqoClsC3xLsmv2pIn4iHvrtcSa
	 VHRIpikl4TrSUCg4WGqKqe/iAWcnwe2VBNQW4MsIWeserSc7ovGkbPRcDk2ZXYxdKaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="w8RjbA/O";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A31E606A33C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:58:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A31E606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w8RjbA/O
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a2dca7d39so3232269eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:58:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429507; x=1798034307; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xGtba9sn49SUFfu+hdhc8gcsHJYsFLVEl48Qb3t9XIw=;
        b=w8RjbA/ONxRhiaVFCwVqdAjQkWvPNV6rog8brOVPLhwTAShyNFKQ1oVLVTx8WqMahR
         ss4cyogJQWoinnjB511NdEh5swDKM/sAqiqHxNUjOHjujZimN0fjhXLSqqqR6GKWEvko
         coHibQjxWgUL3bcWrmfCVLKlIIARyeQfvD5zNX9oJcYdE/ane7POJtH2jgPZWUD///Jq
         kMpWtpH0DC99xFABNmtlEXDlDI9bh41clUQbfyd7/Vl3QLaONVQYGlX48kFTER8un1Kw
         EJ/6YKlL0V8NhookFfBNFHz8sh0mrWRTKsLLU7dr+HnsGBfUB3Jf8VPZobwgXH6BJ4ty
         B5DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429507; x=1798034307;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xGtba9sn49SUFfu+hdhc8gcsHJYsFLVEl48Qb3t9XIw=;
        b=aKkRYK3ynQYgMpaIlCC11yfBjWDM7b01QM2mLILvhCh4Yb2qidhWNeCfj/SrmMEZhi
         JspxhacYZVf4G3r42VBV+21WwCldM2rrBZsu5cECAzwS5jClCFIWBiMeNkZ/MuWfykpO
         Ji//C6u3fPIQPQgzKa2uw5QdvYBSWBZryM7wwvoY6HqcXaIR7vE0od7uyXj1+VmwMVVl
         JI/0ubiL+ZWGGj3LfAdMWA76A+IK2t34ZR7yOXrnE7G0wN7MOSy6g5vEq3zhRFBv4fSb
         SY7+L/bz8UVL59QiX8ndP+h/6tE2B+QKzyVyDNuT26Eq6s5aqLTBAFqA7wimU5fQpE8L
         2SOA==
X-Forwarded-Encrypted: i=1; AL+hErHyoRmkHyNuwBig1fTjWzgtJeCizOTGQMJXqcvulaLwl/Q9V4NRhJ3eRDa9vgS0UbjI6AiCL9vmCjmOuxo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGifdzdIwsFhHp/XqKpFyvt6Pomom36lYC8/4mNJ9nk0oUsuYn2
	sjQKn6BuLs7y4GjZlQfvLo1rb85YkY3WPFP7fPCCSDRAfXljfe/k9Vnf
X-Gm-Gg: AZFdTZdvbtA9qWsKFlhqMr103cjj7YqXW26f1fVYBh/4RWyagbNv0rexLjKYCzl9F0I
	R41rmUv9r7Sk2BggLuDKiCAihoFneBStL9b2eaJZ8BlXMyCvLp7Pzz8SCOi1F2PfEcFgx8kEQbe
	lgpZfg4Xcv5btPPEmsamJEuxUMHqRFNlbSJP72Y8UbHlp/UJcWtiWq6qqYVzv3HQWepzZRkPiIh
	0JISHMuekD9LneANujz5H/SojY1xcVgP4ZcSjvDBoTwhZduCCKVQc3bbsAPtfvcfOZ3qQe0ve18
	/Ja99sRQiaZfWTMGsZQLzkxlFQCDIehlsl4IvEO4bbpLVxWIKy14vQ9wk/eYNqSuZJ3ufhDmexZ
	RycetMXJYJ/AIuxW6PYbY2G5keFkg6Q+sTdYbv1RUOu/QT5e84AmsbzmRSkpJ7lTkW5c1e+SjWY
	OpxT8/hFBgi0zrT1ZY+laG27WCo6owSUiD294XQHqcKim1cl3IVPEm9IavV4chnC6dzjQ4k1RLp
	r5fNa2uvvHrPhU0Vyli+mCMzUIfD4S8RdUxK63Rzt1cFPYRYsyc+EvA+Jt1ruf8WnvKPiA/R76Z
	3sSJ25L7seLskR+cUZVMWeP+Y89BevuHLrEBhhHOR2GLDDszqGNR1NoicR+IOQUoVQElKSl9evO
	ModRjAHuR72EWjG9lseTjfpWxgEG8e+vwnsd7lhL5KA==
X-Received: by 2002:a05:7300:320f:b0:386:ad86:21a9 with SMTP id 5a478bee46e88-38a576580d3mr3082100eec.13.1797429506921;
        Wed, 16 Dec 2026 05:58:26 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm12212946eec.11.2026.12.16.05.58.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:58:26 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Hugo Osvaldo Barrera <hugo@whynothugo.nl>,
	Zhang Yinkui <yinkui.zhang@nanocode.cn>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Weihong Guan <weihong.guan@gmail.com>
Subject: [PATCH 2/4] dt-bindings: arm: rockchip: Add YourLand CodeBook
Date: Wed, 16 Dec 2026 13:57:55 +0000
Message-ID: <20261216135757.2179563-3-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216135757.2179563-1-weihong.guan@gmail.com>
References: <20261216135757.2179563-1-weihong.guan@gmail.com>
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

The YourLand CodeBook is a laptop built around the Rockchip RK3588.

Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index a9f196c26f..93d0a75fb7 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -1483,6 +1483,11 @@ properties:
           - const: xunlong,orangepi-cm5
           - const: rockchip,rk3588s
 
+      - description: YourLand CodeBook
+        items:
+          - const: yourland,codebook
+          - const: rockchip,rk3588
+
       - description: Youyeetoo YY3588
         items:
           - const: youyeetoo,yy3588
-- 
2.47.3

