Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695708;
	b=nFW+qLPZ1qA2oxEq9HQViMn9cgtpl+vGfYltMg7dAtUWsoW9wE1D62mkWXZVlPHrXIAd
	 hH9nosA6GZyujTrutsiHiOSpouOQwDSHVA6iQJMQB4OGRCQ1heND58f7vz2uk/X0FlND8
	 i2PQTQh+23HP8nj1NhQlUDSsE/9KUS2ef5o4nIkSjA1K9D5cRxo1F9O7NaGi0jKP8eFg+
	 aQev2WdFVmu4P2cMz8Ifi5S1BB+l93NcxkLbwW0BlEArYvx1ad7EwLp6ZciOtQ86Y/sps
	 bbN1XALTiel1Z+hu37Vrg1xTUkgy/ZwRqOqK3NgUqSJxQ31QvIxwU/Mjem7ylQDMR5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MHRUmL/CAVeJERkO4iY0bl6IsPDN3hy04zgIH9NkaPg=;
	b=A1bZwYhSESoQ8C9i3WqBStt5NGHyXkkcd6oAzJaZ0FQLmQjYuleN3tFKbWX8c9qQ8+gk
	 W2U4z5jcAjZpHVIeXe9O6HSx5psk9feg8hajsyE5lhW7I8OsKLTWrtt/65Dw5oQc5fGt+
	 sbxLWI5LbjrX+6JsBWlqJjqU5uXUUYxr/3Yx8xwWuXeZU3bMpILezudyhMGa5KXCCPUlY
	 GtSOWODzTcwzd1IvhBHoHyqFAZpet7mZyv9K3HYFTxJjzWORfyCMAkUtnKbwuNBCejMra
	 7wHPVzwtOOzz1arn+jTWoB8Wvy/dB+TkWVKqajIC/y7DkfBf7h4zwWYpVLXYLMki3iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KESbHGdH;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A993D606A334
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 15:55:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A993D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KESbHGdH
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so1832255a91.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:55:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695707; x=1798300507; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MHRUmL/CAVeJERkO4iY0bl6IsPDN3hy04zgIH9NkaPg=;
        b=KESbHGdHDueOT1pSOHgdZqfZe0QnXbkc8BE5dMEhQh5FIO+fkqYCwL4iXq5DD7r6Yb
         jiXllpnYWMDfWZe04FLvNRoBnDpSvX63qdIxdrEm0nf6aXNl0wV6M6JoC7cFEY2S9ST3
         3tYbIbiTVbKn4LrfzeAc3YRvjOcwHH6wVGwLuO+Tp96wTWp8BDMeBTr+U50hRly/fvRL
         mHJQStXb8uS8FN05/kaoG7c2SrXRllkwmdfGqP/QCoU7jNv0T/8vdoyCYHZcngLx1hbd
         ZWOJLgfZaTCA/4Ce4LNezIGZG/fot7qDpWjG+rxA6JotJL9P597nla9a13U4NdH/UjJr
         4rIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695707; x=1798300507;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MHRUmL/CAVeJERkO4iY0bl6IsPDN3hy04zgIH9NkaPg=;
        b=h4lSNxaNxWzJIF05naamX2+QltO3ljuf40RPjL/NFLhN+m6/FjNgHv9bq4GKUivf/+
         jxEc7NPeAJxJsUFPjnDSdQuA2a5slrOsrQ6s1VSg00SdDeW4kQAdDC0+NIkvLkbJZxOV
         R6NvZFOcdG3uncwyZkg5ZSRGsVnZ5Bda6mQqVU4V3nhylWPJwl610JZ3R29T7c1P6Rqr
         cf5270x9wXxU/lCLB2msmZak1lysP6rsQlAOlM2qcPdnOnafVf2MoadVGo5CnVKllCNa
         etvmqKQXTQ0+oC0B15RkkmsDQSz+D2Mlb1R43xE3TULSqBkFGAX29V1QEUaJBbvLt6bA
         Zwhw==
X-Forwarded-Encrypted: i=1; AL+hErGeTYoEpEnzOWXljBXvhA1b/R+RMxq2giNyHs76TdG4vRJ6xlqRfs4mgYD/inSreExlflloC2hPTS/CD9w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmcis0xfmeL6JNEgux9TpUGZUpk6mLaW8241Owp+OOdkD3vN3/
	MbZVMOEMluBDm3lsWJfSCUgzRbkiT3fUDOVXrsCO3yZllj+s4/IS0xRy
X-Gm-Gg: AZFdTZdMAy9iODeLgeREyhxnCT0DGuw15x8UqeEzrvEs5v1xxNWuSz9inOT/6VjjJi4
	nDti1BSZh7stOeQDaIpUp/3XgWKXwn2EZVXm/RUk/1EDyARxL0YaJslzscsUCZ/U93cgGkjYshc
	6/KZotv4cYSyxF4gNZuKeSdTLUAmaGWkZUaYnQzaH3XG9roSNv6SxqrG3KLdQDjHg50kDZJMOZc
	Kbd3RXXvB30Ni1GXsgyaAS+s5J04ecYu6CxAPurgcWL8TXLhBetyuJ+BPxBoOArLY4kpplS9trg
	ftZuNnwiuO3aUrd0cM43EyDQ5ovHo6ECN+VeAKS4XiJzkdasdQbMI9/x/ibTqoHcxcuzStuXGGt
	BL2J1kI4XqfY+8EyMfRvtCckwIhNBeCT2lv7ald3+EkES4dx9KfiigN9lhhBPWKE8sA/OsLEcjd
	ZBd7ovIf4rLzMwbAWRM+eakLKVmFZhwvFHZizT6r5PJyQSDC3JwrC+BL5MbXVGGXXktoWwM5AcY
	4Zq79+/uPLtcrLSaEJzldnTWbRPNzG3hkJSpCLZwbmgKfY/MW6CpBrxJrr3cFAvRYjR3COgf/ja
	E1nHR951mWFr0yK9QrITYMYt+payJErcl3nYSPAM+P4zf3p0V+v5zaS2cnk=
X-Received: by 2002:a17:90b:4fc6:b0:3b9:c279:8b64 with SMTP id 98e67ed59e1d1-3b9c2798d6emr1095463a91.50.1797695707142;
        Sat, 19 Dec 2026 07:55:07 -0800 (PST)
Received: from m3pro ([36.110.14.146])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4f5ffdsm5243464a91.3.2026.12.19.07.54.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 07:55:06 -0800 (PST)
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
Subject: [PATCH v5 6/7] arm64: defconfig: enable ARCH_PHYTIUM
Date: Sat, 19 Dec 2026 23:54:04 +0800
Message-ID: <20261219155405.37268-7-idleassetsd@gmail.com>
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

Enable CONFIG_ARCH_PHYTIUM in arm64 defconfig so Phytium PE2204 Device
Trees are built by default.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 7b4985b29b21..704713ad9645 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -67,6 +67,7 @@ CONFIG_ARCH_MXC=y
 CONFIG_ARCH_S32=y
 CONFIG_ARCH_MA35=y
 CONFIG_ARCH_NPCM=y
+CONFIG_ARCH_PHYTIUM=y
 CONFIG_ARCH_QCOM=y
 CONFIG_ARCH_REALTEK=y
 CONFIG_ARCH_RENESAS=y
-- 
2.54.0 (Apple Git-157)

