Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207678;
	b=VewajD1AuIcaEo56ziX9zXmf15tOtY3LDZr6YqdOC5dgag4QGfbs6vWUbCCoOo1Uj/WB
	 psywroHanlqlOrz2p9i/O5wCQTbMZBCtPseREI5OL9b7PO6sqk0MIqkwxCyp9dosFNE/Y
	 0GXLLWvln6Gwfqr7030V5438XpMLFWN4gxplwHDFaNnxZrMP44xGIxIVfe2mF/ad0EX/P
	 K95lDwELrRJzae5vW47qQOG6iDN5v3YCcZBBQreLDIFDFLIMtYfEP5E4UKmvZCh2lttVK
	 2K1CuHFJE+EMU3cSLnIdLCQltvS5FLwe5f2edsha8ORYnJ9+hMkMyKoE/CWOllLEfsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=thya1A9sHMffPzq0XRE/GBMycEJumx0u4uG2JSU2Hhg=;
	b=1N8r8XycCqrAwOIiJ3ga0X0bjak/PZalSs81Qre7P5GQfeFaBvZDtysmkX0Gdsu6YMFS
	 KsGUb7VTvLkY4Rmr4ZswbHVxyWocDRVMDBOY9EAbNuQge4VsU89rj26KTqcmTMUj2v/vt
	 LfGw1eUSL8gPltszChTY4lQh3XTdgIcK3iYPS68rBm7PBaoqrJjUvGZP1amTZUKGF12Py
	 GkHtC/KaSR9NHmB39tXZUtNBXloBAfBC4D43g8eDvLjohexaiIDaRCo6gNuStVazYFxZT
	 0Kac75D/vj0IBfaCC6vBDLYbCmQad1qvYo7NInn72xI0A7DRduqBQIEz7aVI2oM8DPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=K2PjqQav;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B59F60A261B
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:34:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B59F60A261B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=K2PjqQav
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so134597585e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:34:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207677; x=1796812477; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=thya1A9sHMffPzq0XRE/GBMycEJumx0u4uG2JSU2Hhg=;
        b=K2PjqQavhhkEk/9JLgDce0lNPtPVc9qQEcj5D6GXrP3+0nwgdYdoBRqULNlTeJ2V6r
         lYOY7MtKDfVeI5tVTJfXJi1OSMFpzdbyUgn6NckY4ultHLugAAys9bTzpKzEg9bdKSgM
         FY9lwOeD2dAQSjUE/gItcZKRmt8XZcp/NAKHs/D4MCtSCZixp0dKFdPqSBi36wtEl4Op
         dB3Qi0TzNTxrRtekvF5hm7F4v0kvrlntOiG44n3JNxYADKU86VMoafPx6vPszrmDtf7g
         BECnnvV3jXrQXc5KxUQcqH7O8shsZ6vq4ApJl5POFeyyaIqGIBbrNQszUF2Z0aXhMrBy
         8k6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207677; x=1796812477;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=thya1A9sHMffPzq0XRE/GBMycEJumx0u4uG2JSU2Hhg=;
        b=zgIv6BZhf3XZaUl4gLBT6CTfdKIBwnLxWflaq0gRkmlhXndlQ/XzXbcnuLhlcFW/kV
         EpQM0cKOhjAPQh+YaaQLMTV2IB6UGHRBlky6YwzsXKVX7BG1yAxyutfNzsDQBPfoRLUa
         2cDwcmullToXOCxofJ5CmJ7HwMYOUdSkQBXEZLpw/QedZP1Hdf5GtJJTMkj9Y5WG6rNq
         kb2ZyF2yX5qNw6wSM07WnnpSWs76Vx9KEGd4sf3BrQqAUQUVIXQeI7/guLdo1rRQwvtw
         zI8KzshQkt7HrTMbwi+yAW/PRSVoqpLm6UpYYQfs47FTEQmFJojd3rJmKYTV2cY2vAo6
         BHyw==
X-Forwarded-Encrypted: i=1; AL+hErHy+hr+OlFBd+pWPCED48Rf210unM8DXyfq6N/MbB4KCG4+DXyMZj2Py0oTF+QPnCxWPx1yecZxHK3ztKM=@vger.kernel.org
X-Gm-Message-State: APuU4Z98oa6lpYncid6Cn10tPAeFXJm/uc10XHqVA/fklB2nxcz1Opgf
	qMbq25G8EbfNDioZ+JEHii38eRsUbpfl6Zz8csflOKxfuMGNsO21jAdvZG58xrg+CDY=
X-Gm-Gg: AZFdTZe5WWcSmDglxfmMdgBlSq5VpukRIFLYGI2r9Lfu89YKsnqGKwYLpsDEQahF102
	6JZk9pEV162UJyyqfF9rJhUcrWejcBVxDonETTJDCOMyQSzHf0UGRs1Q07JUR999HZFrUJ2B2j+
	QRXZHXxQyQAAFYtNQdrmovDpDfRNyY+vM+ddOlSiD+Di/pCGPGh4ZT7DUxxvycpkNdeZIDRVdCK
	yX3vqY/O9pgqKRk0m6Gbh/3FPpW14xxvFV9lnnPNYkZNCzYXDlXXtBrbNktoeVy1LLYotMZJRNe
	XJFPVINXNKvNy3TnJ4Ejw4QWO4qPIh35D4Q3n6crpiOgWl+v6cW+M/8nceVXTB29t072R4ESlin
	E91TrCk+6K7pYDq3VMIM88GOUW+pgrbOIXVFqT7j/OJOyKO02U87fbkwd84m2HoJr4Q+N60Cvrf
	vgrhMyYS37Cvs+J4InTiWIur8b0n95WkxALiMIK2CtT6HtDIh3KC41qZeg4ZOvQ054N67F4o/Yr
	puiBAFLgCJHO37okEo1UmtHIiRN6FTNIWD0i45WYMf4m7wcX1mHwRdNdRfbrRZ+QvJ8YWTiycVo
	Lk9c6pahSPTNzT60hd0h0GFIwTfkFjMg8h121abX7SPJC8VjjJMXeMSKUF6DozIKjMTmKLc6XvG
	fO3nDaP53ri4vo57klvu3EpLiyZqfAwZ0aM5VgsygMhL2KM9rKdobV5sUNuLLb2uHWLSvrBSHSn
	O/XAyUJ85wk8jPwkdnXC5olVFvEnFwAGnKIMRY+LqIDgvgWJdX1LSJzkMwacMNSBwZJG3INHClj
	QYVLmP8ADdkdhk=
X-Received: by 2002:a05:600c:468b:b0:4ab:cc03:7f60 with SMTP id 5b1f17b1804b1-4bb8881b511mr814485625e9.18.1796207676862;
        Wed, 02 Dec 2026 02:34:36 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1713304525e9.14.2026.12.02.02.34.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:36 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	Pablo Mazzini <pmazzini@gmail.com>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v3 06/12] dt-bindings: vendor-prefixes: add XRadio
Date: Wed,  2 Dec 2026 11:34:25 +0100
Message-ID: <20261202103431.3727508-7-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202103431.3727508-1-arthur@aheymans.xyz>
References: <20261202103431.3727508-1-arthur@aheymans.xyz>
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

Add the vendor prefix for XRadio Wi-Fi chips.

Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..8311091bdfaa 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1959,6 +1959,8 @@ patternProperties:
     description: Xilinx
   "^xnano,.*":
     description: Xnano
+  "^xradio,.*":
+    description: Guangzhou Xradio Technology Co., Ltd.
   "^xunlong,.*":
     description: Shenzhen Xunlong Software CO.,Limited
   "^xylon,.*":
-- 
2.56.1

