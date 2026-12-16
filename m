Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391725;
	b=qWT67pJC0p/a+L/qoFLffw1l5bTMBCIUrC4p+8COzm8yZTp4KPk4wYepX40xclkEs/KA
	 iGkCqkbJWE9gGRClTfnTViBboxfN8AbJ0LBSn9+IfJODY4uj7DlJJAIyQ2nKDXIXLxOtG
	 tu3kEhqeQIJnAQVDPoWk42jzrkD2LAQxbm2p8Kl2mAWTK3o4CIafcdC0M5CqsiJ7aVZK+
	 qZXO4FXrDEnvpGslGDeLxq931oZ1DTQLMxX1a47shPZ7ZyT+lDQnudBxTozwDL+SSMH9b
	 aDi8ZB7B4qa2p54ZWc+4D7w4SoG6lJVIWWZiUOvWH1tepQAg0DKG372TksTLgHa+qZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QeOWK4vIPcwlHBemX5voBMiMiWl5E3HikMGiCq9Ndxk=;
	b=LF/cSwroRIlPLGPC8iL/Kl9BX03vSwdxJEaQ8yxYEoigDqmk4m+f+XP8eR96qjrrj6AE
	 3jriqcGpujkfwqNh8LC7ZfUvnC+1epvahr4MzvBbqwHqvPXXI764JnGUoN++WymGxsNJE
	 UY/yiqdCIFUy0R3/tXXJMPSd3pB95SS1eLlAgaVjsYcX2eBjExRV4bdktXkwiGNeh4a7N
	 NAOZy2UlgZNkikkDvrtvkphW+f3hmfFYznsMoZPFZhDMZXeEbEYohotUJMOuulZ79eU99
	 Kv/FSb8n4UV4Dih3b3/+Uv70NKH+832R3EyuuE3kmztNdxjQmvldoATkAMJ/e5El7Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dnk7/xPi";
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 461C3606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:28:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 461C3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dnk7/xPi
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b2f59de176so990493b3a.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:28:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391725; x=1797996525; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QeOWK4vIPcwlHBemX5voBMiMiWl5E3HikMGiCq9Ndxk=;
        b=dnk7/xPiLHO2D+3VphthExYQETJWVQY8wFN1dbZUk2lXM6ROOb/+a4VE6d3+4yYEwv
         5A8vD1U8TWwugcSqYHBUzp9kPgeonwrCv21x2Dt0rxQ15lWsweC7z4ZvuOAdWDSpbVtI
         IcD++USKKRC3/YG/WnYuEF4QAdH4+B+QX7+4nv3Vf1YYiL+NDu75xZHDl2JKu5dUfgYU
         RZ4xUcc2/qKDWcNmn+EeP/fWJUfphcYKuBG/0imygEd9RmF5GVzLz6Vpcq0wRmF5c0sH
         5Rx6bqDAEhb3rTIm3AQGpKgjCklKtdBNBvIGYI7WmmwEPR6dcWZbDDjN9yofTxUBn40y
         Jy1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391725; x=1797996525;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QeOWK4vIPcwlHBemX5voBMiMiWl5E3HikMGiCq9Ndxk=;
        b=QaB4um1VNd8THFiLmvnbiMErfIOR3Zy3bkjq5qEVnnsN6cIxQI0zDuZYdcCbGB2G4v
         19QWVstq/yWZteaBPHeLDFAZ0NZEtw212yxS6t6OaJ3sW4r9ZNltJQAFvpT7S0FFs8aT
         BKG0YCrp186fF9SjEHxO/rFqp6CE2pceQHoYfjCbZynSP9vu+7Zn8FiY1xzI/KiDcHVE
         ZRe480ZlPluf92RyJUVRChwOXzjaaX8/A2HiTfxdRVEeJA+LuQe/ls93hpb2fFJZL5yT
         ms1lGDwJNisITwzscwzfyphFAasIUZTxkusyMedSL8ILK3gMxzjaoh1hBTGh8cAh8H1H
         3new==
X-Forwarded-Encrypted: i=1; AL+hErG7SEZuMGrGK1nSZm/cSIScGDO4PzZW9VE2GSaw3/0lvWbmz/IeuplDlUkE7s0XgP7FKP8Ag6dX9N5yENY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpsGEF6s1TNfFPJfIzf9Aj5IDzjv52pswBsgQ2ofB7brKLMxGx
	xyhiaQKPksiE53q4ltvYELAHabLgaLuPwP077pKSP7nCcHpJKMNKPQ0M
X-Gm-Gg: AZFdTZepiPwk4WtWvJ9xijNT1dyIPZTlpOiJUF0Rl+oKN7h+CyP5V2FjiJ/+uJcKe/U
	w6oRJOxGzxymVqbYKHFbVwxXorGpI0luCKPYvLC0wr0qtBiuTDdObUAAGTvu/PtdLoZZp2raJky
	6m4sPeSwwgMhqKOD58AcwvI1VuZg73XNUjaBCAm7xLcuIR+or4qduHxI5HzQfU6YMN+1HudeZpE
	B1K9rn6CoV7bJxx18cZpKKRh8YktEN/l6aaaJq7Yh5IPJOW+FiYikDh+7QNYKKllblx5K7AJNke
	pqsw3UmLxJRLWPectulCXQ8fbQ8l90XKp52D/aHfkU/o6kfmTIZR90Ml874vzINeDqQfdJxv+fI
	EsO7dGNsHH6jWh+SaYSxW03Ebx/wLdpHJuTo26sk4q/tByNUK99sAUvSXKDBqExcguSCgafRQhx
	pRWWs9wY/J1fclpBmepuGAhoKg3LUOSuuszR/yoZlyhWjMxYhIBHoHqcpyNy8OlbI/wAOdEbUSe
	9UAsC4hvWVT/kiDsPpiRZFsqF2tgwQ7qg0vbmAlS3LTjNp1H5eBvt6lVPqrih3inoT9vZU61uls
	avBXfd3/Xv6Vkzk3Bfx5xHeKUmcjr8d4RFO1gkgd1elhdZ8i3G2Ni4irBhhAvkMhp8d6
X-Received: by 2002:a05:6a00:194b:b0:8e3:beab:f56e with SMTP id d2e1a72fcca58-8f0a3fc80f8mr752314b3a.37.1797391724600;
        Tue, 15 Dec 2026 19:28:44 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef887666e9sm3570831b3a.22.2026.12.15.19.28.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:28:44 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: Jassi Brar <jassisinghbrar@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Subject: [PATCH v1 0/2] ASPEED AST2600 SWVIC mailbox support
Date: Wed, 16 Dec 2026 08:58:16 +0530
Message-ID: <20261216032818.40643-1-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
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

The AST2600 software interrupt controller (SWVIC) provides fifteen
bidirectional doorbells between the Cortex-A7 and Cortex-M3. It has
no payload buffer or separate transmit-completion interrupt. The
receiver clears the pending bit, which lets the mailbox framework
detect completion by polling. Clients can use the doorbells without
accessing the controller registers directly.

The aspeed-g6.dtsi node and the SSP remoteproc consumer will follow
in a separate series.

On Linux 7.4-rc6, the prior revision passed ARM and ARM64 COMPILE_TEST
driver-object builds with W=1. The binding and compiled example
passed targeted schema validation. The final driver edits are
pending build verification.

A separate B650D4U lab implementation on AST2600 A3 verified both
directions of channels 0 and 1 (GIC SPIs 182 and 183).

AI assisted with driver revisions and patch text. The submitter ran the hardware tests.

Prasanth Kumar Padarthi (2):
  dt-bindings: mailbox: Add ASPEED AST2600 SWVIC
  mailbox: Add ASPEED AST2600 SWVIC driver

 .../mailbox/aspeed,ast2600-swvic.yaml         |  63 +++++++
 drivers/mailbox/Kconfig                       |  12 ++
 drivers/mailbox/Makefile                      |   1 +
 drivers/mailbox/aspeed-swvic.c                | 168 ++++++++++++++++++
 4 files changed, 244 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/mailbox/aspeed,ast2600-swvic.yaml
 create mode 100644 drivers/mailbox/aspeed-swvic.c


base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
-- 
2.47.3

