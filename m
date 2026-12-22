Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942840;
	b=iTk6QxQplTzetNOw0FpNQJ3sN6mvA37vgoY73orTgf7/0eepyeH2TTwcDKNxPAv2OPXy
	 D8bHgjWczncN/ry8d9Lqc8Y85mFAbvCAM8ofbxcAjkwVGqTyPAMd0k8sDSEwcDkKQq8yx
	 HblUME6hskeVZSJf0ptJu9RHcUkSqbYQ5NYiTOVBy/U2/2N3zqBjVZU8QvC6qVD9lUzLd
	 neV+ExmPEyE2TLxB7eJ9+Xk6577VT4RRsOEe0hAJZDAX4dMgBvp7Njvp5gBdAprY9878T
	 RMGmZeP4whfuNShkZ6g7LQH2bqIHE+0n3EC7scghvbvhgPpZfufJuFYGWIXO+tEEUiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v0vuG/uq23pmnkTAywnIgzUxjUhj/85E87OU2eN5lOE=;
	b=Vy5my7YCuoTUkuKf8NUc009dAUWvo2F/XBGDETm1aGsdURj44i68Y5lMzyiL3+UrwXRy
	 UL2qAmtcixl0v4R0+SDC1tTiVjOSbUcn8abeoLgSp+pICbryJXcJYsxHdF3fCGDgqyiy+
	 DKOqR8m98mCsI531KAxAxVirARdRN+SfAzvkb/cwL3N3ulqW3Q/blQiSwukQEuYxrBYau
	 JhvY7AvmiVdl1P2RD4mWXWxUZq8cTl7fZzrS6eYhqVbM3rTUXlruf2BsV3YNCuWJbEzoi
	 eRP3hTMm+8bCyiwZ9tnrkCwhRcq1N0M5oEB30jLVOi0toiObCPfq47skSFaeeQVZlIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M0HpYpaM;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC038606A6BB
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:33:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC038606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M0HpYpaM
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so3506685e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:33:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942838; x=1798547638; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v0vuG/uq23pmnkTAywnIgzUxjUhj/85E87OU2eN5lOE=;
        b=M0HpYpaM6dDztoCto5+ESjS9GpYPKTMCngJmZ9811YpApJHDUvpS/tyZAbbEoxxt7e
         CeMx7QdMWVSiaIIslItYbTSgWpiTOH8qjfX8ZZ42T0imcUaWPiNcX6wK+QIRAejACwht
         i2tZlWrE/B1XJuPAigHU2rfmPuoFdSsc9iwnPmcxFiSqajaiYSVpvC/Qnu1LH9CDxDxB
         mX0X4tdsEEkalpxwQ/Q0x32vTgqdHYFixAcxuJps2NvwBtChuDzeyDvz3xgGCob9BGYY
         sOTPv1J1M7uKbMTkqsYKVd0pNDtZ1XyPbEGbelLTQKwFSkaZYiXK6gIQHd9Kc2q3q9RM
         C04g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942838; x=1798547638;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v0vuG/uq23pmnkTAywnIgzUxjUhj/85E87OU2eN5lOE=;
        b=So963LNGN3RQWLvETNH4zE4YnuB6LPW8AHwH8/unI+e4pez+chbA7uDPGbtFN5ba61
         EjUtmQuou/cYf8zgmlCvP7rl6lVDbb2+m63UT+HdMfzu83wuYl7YnYCiPyqHzakU6Fmc
         m7sro/ZogNBomvU4qSKnm6nraBQ3ncoAZimh4lT0K89FFMUbfp6kaEN78Vrk1qMqg6Gk
         A6Nn2pBmXMPMLNdjgCLNDoMihAfmcgzfWPScuzJyi+VaaU40+jMCJhKIgaLnfVnu+VqJ
         YYBRKkfxQE/ENWE8qy8sgb9N3r9Ror0OBSMWLjACXZ8hTXoN7ZB9AuRIFk+iw1f76o6D
         plLA==
X-Gm-Message-State: AB4q+uEwO5pQMJPfVpy+rivLTGjJLtcg+Vs2WF20rat54C90yO0KwNYr
	GGQViZbdRJZBb3Va6rpCFUm+9cG4rQhuXYs3bjq7UMrxYUrxWDGEAB5XRDfFz8p7
X-Gm-Gg: AZFdTZeTi4JCJtnEdYuUylln2IaerFJnbrIuL97qsedtnFPeRSJZfwT5RPhLXBRvV0H
	4eba38FIImQvkKXujbgA/D/q5V60iMvU8u7LJc2uiJXH/IxxFmC9RIgX7prlHwHzZwX6bjwg3Li
	z6+8I+rTC3Yv+JBs+YtZyj4cEd4PpeG6uuNOx83p/s6Y0PaRNAeyiODvIS+dkSGXISzP7HrMlIm
	ggqub3/1+5iZod2Lx+tZRV2fUU7eV9eUsWz+N39BorOyJNKIm1zZyidt77b16fArZNLZUUED+k0
	yNvjkembjxYPCvm+atC9BlAJj9b5P/L52nXppOPnvK8hoBgoN7+gcI4Aq+ECn0dPXjSraMbzTum
	FpCfq5lBuwmv6U8mQUgSPH0irS0EEg7Ew2536TyTJWmuPsER4iy6xeCDlo54R3QhXrX5Oohf2NM
	2yRV6w/dpGOA6cYz+L6DRS+VrdygP+kOccp9aoAxFPQR7Qf3AU9NRof9Adp82w2g8XG7ggI11G+
	BLB6La1ku4INqdHXB/AzQl3Dn8uLbH5TrWAosdODsQUooYMXbS3xOzlRveM32PF2EGRK2eMY4jX
	XwGgph+s1QgrW/W1ocDzEFKZiFbKFsz3/hSA58q9MPHsulpenwdRaksMgm+3Jvhs3PUOey8HXv/
	qiybhzwa6kw2zi4BSLB/P
X-Received: by 2002:a05:600c:4e45:b0:4bd:c09f:8d76 with SMTP id 5b1f17b1804b1-4bdcf8d6febmr37003655e9.24.1797942838231;
        Tue, 22 Dec 2026 04:33:58 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm266809355e9.14.2026.12.22.04.33.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:33:57 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v12 04/05] dt-bindings: iommu: rockchip: Add the rockchip,rk3568-npu-iommu compatible
Date: Tue, 22 Dec 2026 13:33:53 +0100
Message-Id: <20261222123354.89289-5-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222123354.89289-1-midgy971@gmail.com>
References: <20261222123354.89289-1-midgy971@gmail.com>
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

The NPU's MMU is not the same revision as the other RK356x MMUs: per
Jonas Karlman and Chaoyi Chen (Rockchip), only the NPU and ISP MMUs are
an earlier (v1.0) revision whose page walkers fetch the DTE/PT through
a 32-bit bus; the v2 MMUs (VOP, VPU, ...) behind the generic
rockchip,rk3568-iommu compatible support 40-bit DTE/PT addresses and
work fine above 4 GiB (verified with Fluster on an 8 GiB RK3568).

So give the NPU MMU its own compatible, rockchip,rk3568-npu-iommu, and
add it to the rockchip,iommu binding.  Leave rockchip,rk3568-iommu
untouched: RK3576/RK3588 DT nodes list it as a fallback compatible and
must keep the plain v2 behavior.  (The ISP MMU has the same limitation
and can use the new compatible when its DT node is added.)

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
index 6ce41d11f..e8832710d 100644
--- a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
+++ b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
@@ -23,6 +23,9 @@ properties:
       - enum:
           - rockchip,iommu
           - rockchip,rk3568-iommu
+          # NPU/ISP MMUs are an earlier revision whose page walkers fetch
+          # DTE/PT through a 32-bit bus
+          - rockchip,rk3568-npu-iommu
       - items:
           - enum:
               - rockchip,rk3576-iommu
-- 
2.39.5

