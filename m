Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695680;
	b=QQfpY+090N0nGwm9ju7Kc5jNp3ViTIzallVooQDq18dJsovjFQyaOcqyxq6roUg3tJut
	 K/EK9qGAFnbzSVD5vrkNy/FTkUWpW8hN71WwBSawLwY+EZXqNKDzcpoBY7G55rRIWQ263
	 hfIDRHMxge2RdH9wBiOxYmG6/OlaXrCcsD2ZAYmcU08Y6i66thfRMs+ocuemKtiIPvlac
	 Sxm/ZbOwq8eSY2m5xE+D3RO4WO69qwSP2mDlizP5VPibXGrP3fcqD90fYTbAZD+E9d0jg
	 EBrNZMEZ8EEJm//bXfpWea0iyG7LyMw1qagaBO7lBH5pI7/qXFEgeqz/KVzmZf9uD3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x8egbEyfxPk+wTuwc3XMvmDNllnhJGu93VgV81Ft9OI=;
	b=hDHl2W0rA2sHLRDFdAKJJ7a9sF600fUV+lbhSHABZP9n3pxwHEs7BPMp1EA/viQrhoOM
	 3KjQJeDYWRb2QDH1QGSc4xGTR82R6H5mnAc9NGXLuJfrXLthYaRfpCutr/MXBx0pVCZ88
	 GIWjUJUUug8Ef+YJ0NXUh0jvCWvTeUfDEVRjncEFqVLgWAw3Bm2+ZhTw8kRYfJxWMEiNq
	 +v+TJ9cFXR3YWgVhwCDrQiaPFq3JIv8MQJYRvH8r/tcivOsV79+kkCJAyfhtt+UI/Uz37
	 9z23+3gf6w6eO04mpLk6GP5hJfU82HRffbdCWqlUjIQmpNXlEqdDJJV16eglsf8uC3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L2UytAO5;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC7B3606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 15:54:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC7B3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L2UytAO5
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8f2384e6587so658435b3a.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:54:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695679; x=1798300479; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x8egbEyfxPk+wTuwc3XMvmDNllnhJGu93VgV81Ft9OI=;
        b=L2UytAO5bGVUOGAhryXYcQMMbz0zLHOzCPvCdNw7cFFdSUNrkt4DqjjDaQ4nHfrQEQ
         e+pyTMGVSPA75fvjopTUmc83KZRJjeuWq7TiSgkZXpz/7s1I8CyOfV/ibllpeGP4hOGJ
         /4IyOkOy+QU83ycg6s4NkiSZoJBQ/R8gQOZtW3boswhEdQBJRgkcF6kzMMHXRaT0bfqq
         635DzxJJlUZioL4Ryp1GHq3JBbMgnGulIgxTXdpzObc7XWbHscFACNbrTwJht8IG4LHY
         +ELIvfmjZGsbuxhN1/iWXTwaUhS7eaJVB2y0ilHOr7TVP/q2x4ZojBbyJTB7lYrjxJoJ
         T51w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695679; x=1798300479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x8egbEyfxPk+wTuwc3XMvmDNllnhJGu93VgV81Ft9OI=;
        b=uYzm7dHe8ujquGHAZEWQyZdF1RW9aPIrakfYyyNc53uq/O7nMgy0N4L73TLtWE+OUE
         z/3igUMhpUzKtgDTweYP4aKxIPLO0Hz+TssnZZOO4k+mNrRP2DMRk/s+7hiO1FsXuZF6
         bedhDaDxxp+sQTh/hL7PHZlKi0TyFH1m+i3JP5IqhqMKmIof9nU/TTdzYbh16Nc8nl+p
         axN4+9TnwXCYMSsVjvBnBy+DBUrWRuUZJH9tE2mnsp5rqKLEdvHXDEtkB94uTMBgEQWN
         c78DreC4BnHCISFHWrZkoM2YFggHZQsX/O/ink/VmrZSj3GvBbDAbs8dqKLNG97ioJrs
         8Mog==
X-Forwarded-Encrypted: i=1; AL+hErEJ5w6wsbuhFtKiUPzWZ+1i9HBYcEDcjum7IAwaelEvb6hm6Itdeps7X18eYy67xbJkmPHTKz1vEpeBEfA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF287r5uxZiIeew11FEYA+8gnzJTCznrT98DfsbEPgpGSJsRcSg
	ErpQq0KlF4aHkyCnj8xkltkZO1O7GW0Rwf+wVHX+uEp4AzCRpWAYC842
X-Gm-Gg: AZFdTZeBKze4qNGXOQcTjRB6DyINA4ml2gvOxsaJ6zuOVArkT6Td7m+YR239CYVOR2a
	NP25gqHuD9c8V64HHce3DdYAp3z6Etmz5Ju0osybqFRffAelnggX4jJSu8myhtmehsLKGhCKNvF
	gWoTNl6xyqX0HzAnVGD3qiHpipfuziSC3hKnO5J0TCgRDYSivh5o394Na4eMeNQhicMzPXZ5/9g
	T1Jpbtqjb3A98WlpsLEr5FneVw782SR10L1rLCXzhkS54Q1hU5xVkaR64a0SGEXJ6SfOuKc6e72
	IlW1XY8asvOYoM1o+BMoTBogCoPsnPVdexM46+4pXRmUs76ydkr4SJJKjtmHKe/7Z99eY0dHBpF
	V2GarDRaX97M4URX3Qe7EXxbZcalYpCJpeKCMRae0NJd7lg6L2fqcB6GcZR5+/d4lfbzj97IzaE
	6pGVKGDZp/rLXlqDonymu05CramnnzPkew5omnmyWnerCbEhqxyxH22C6Yt9wL3LIBLi7e+vJui
	BXCd2VNpNe5CJouNAWl/biZeO0ol72aCWSnPVzKdNJZWQbY7lM+K4rypYB/aNsNFGiJ0zhcgDDl
	iw+BfHEb3jjBQVzCoCsTox2qQfxdIVliyPu4a2vGnvvP/82mOkOE+EKggtkhjU/RkejV/LbAIOZ
	muyho
X-Received: by 2002:a17:90b:2643:b0:3b9:59e3:55ad with SMTP id 98e67ed59e1d1-3b9b6a89014mr1562537a91.63.1797695679011;
        Sat, 19 Dec 2026 07:54:39 -0800 (PST)
Received: from m3pro ([36.110.14.146])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4f5ffdsm5243464a91.3.2026.12.19.07.54.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 07:54:38 -0800 (PST)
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
Subject: [PATCH v5 2/7] dt-bindings: arm: cpus: add Phytium FTC310 and FTC664
Date: Sat, 19 Dec 2026 23:54:00 +0800
Message-ID: <20261219155405.37268-3-idleassetsd@gmail.com>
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

Document the CPU compatible strings for Phytium FTC310 and FTC664 ARMv8
cores integrated in PE220x SoCs.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/cpus.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/cpus.yaml b/Documentation/devicetree/bindings/arm/cpus.yaml
index 96136b70dacd..658da1fdc4ff 100644
--- a/Documentation/devicetree/bindings/arm/cpus.yaml
+++ b/Documentation/devicetree/bindings/arm/cpus.yaml
@@ -206,6 +206,8 @@ properties:
           - nvidia,tegra132-denver
           - nvidia,tegra186-denver
           - nvidia,tegra194-carmel
+          - phytium,ftc310
+          - phytium,ftc664
           - qcom,krait
           - qcom,kryo240
           - qcom,kryo250
-- 
2.54.0 (Apple Git-157)

