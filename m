Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797176885;
	b=48u7Iw0+0lraW363mTHy4HuJaHOR++00r6B9G9L9a5UAyRVwuwc3RfsXiUNfjW4NFrGs
	 kQt/qdY/r3OhpJVfrRzKAMZI36fCqRAn5mtGivZd1UGWx1rmIEU9MH5qagix3XsbYOS8w
	 hp4HjNk1bGXhIx2j2+eU2Knba8VL41mICSOxhX+tr5BcOlYS8orkWwU7vyh85LlX0M/SG
	 DBElU50eGGBQMGOzDAFG8AaBqd5dSYi23I+DDPJBF8JO/J+po9oyvWYFv/W8SVrOeIArC
	 zJ7drfg2WFMSu+6LjCUz/mCzFIJRCdP/dPeIrurFbMxP6x3JpPv8vntIIV+AST4N4aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797176885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KJxgNdeI1rYW6ZZHoZVHO5ZUm8yvP8wM4boyuRKxUvs=;
	b=Au1C059jlPHJVU9dJ5QWctmHUv8efGA4aQgQJPq5L69U1dFT7zUr7KMnGMaFrj6/dT8v
	 eu09G6CbSgVYtnAoOwLTtOb6rIoWSXCk2r7+Eidtz7bk80fxpg7Lm+fNlHRKjiMH/2foD
	 pdwIR5XCB+wOzcyzZPBEswPKQt9e6uemVwKPuaEfD7aiPSY+b2TYGp46M1MhcZppJh1V0
	 qRtNJQivS+spMuG4qQmWXcTJq6PCdNcEsNjif+iLfrSij8IgRJPA8K8kn4J+NEaAM+BYV
	 +xBiagfBhmiTnkb01zpO9H/tn4rnWnPuGzlVUrCISBA63dVJigbQTLiSax6soapHr1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dbEJejtp;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79A42606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 15:48:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79A42606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dbEJejtp
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b5489c6b26so1066714a91.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:48:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797176885; x=1797781685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KJxgNdeI1rYW6ZZHoZVHO5ZUm8yvP8wM4boyuRKxUvs=;
        b=dbEJejtpONmBe2q69KMFveGBrdrKDsLd1klAkAsdS74o0LpemdfQzRU29Ev1IislId
         9U0daESgEMMc5NHLx7csQtHS+AQXy7jlJf1PX+NTmO4TdIH/vggqQvdrH5ybTQ9xq08v
         E64mCyiifRrjw3a2OxWoletz0EsrW4y0mSTG0+XNAKxgCCkrrVPWSi6Z4G/xCCzUda56
         +oGK0j7rbVCt8fkV1qroZug4sWYZ+gct4qd56IZ69bBkfvbj3LxTllx1A0nsCGihNjBC
         yZKtDcs2ImiUYbLlXOwerCtzpLYskjRupVUOnfoEafsoWpddnQSDzAUmw+6c9YKoqTjM
         F9yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797176885; x=1797781685;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KJxgNdeI1rYW6ZZHoZVHO5ZUm8yvP8wM4boyuRKxUvs=;
        b=d4cx1EF97lww+bzDiT9+y90pgPmGXydt7BtTEfipYahdjM5QdSGqV8NJp7/Pwe30QC
         rzASgogewrNNwL97YCH5pZdEdOpdDsdYXKwmV/u2vncDlPFAEs0axJTOXXBkeLsrX9un
         W0tScRkcu0zju4mtj+KfZD9YWDatjIApKqW3/TKNqXOJVM7dkT3Oog3c8MTf59BcD/U8
         dageLDfTigAj3x4jUVNnNqLJE6D1ignj3e2mst8YS+83dYbMzZ+7m9/heBA/TfXoR3bS
         jZucmQl2sSLjlpjEZl5u88fNv2vIHEobvIzkgLCJIq+6P76DhCuq/0ZrZ8TLn31IH9dz
         PssA==
X-Forwarded-Encrypted: i=1; AL+hErGjr24CIpd2oNl/+gfOLnU/vGzJikbNggjZb7X5qk0rAhZQCThPkxMj+7F3RQNye0uw47xVz4glm7pnAHM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHP8FqL1Mmm7b5ngYdbstZt0d864EZOO9MZh3iClQ/2BJHWQ8RZ
	spMPr2B8b7v8LwJOQWLmNsdOP1Zix/4sXMyynTdu27RoqVZkPuAncjRc
X-Gm-Gg: AZFdTZdXGudzoT/KBaC2vxCJ2vTUJMyYLN0VXBq0qlPRcgcc4hOp8d17EYu0xxUIRLx
	ve9dUJHtkApPxenWOVAvmOt66o5Rdvtvg1gqPVloxSIsoRH8OBpaePf37/D25vxqsKkbKTzpd7o
	t7mwXMBAhf8n9LKfKrJcyrOFRqJrVTRY72Sxuqm/cLfj6wr2liLP01rHbm3IeDpD0iQiJBbOVYD
	hurhMRabSB4zcT35u6Ldq8skZZDGsRoGIfAUCmI8/eu5qJMVVNC2Vu6vQzoH0XSLrHGLIiFDXpi
	soyTquT4d0Jx1vemdNQCwDdU3vKOAkmS/O3vGDQopwF1LEpwSJ7lnVKIPv+15U4GH3AMRpCRgkG
	yJyNCHW79S6tO8EJB1+6dMJWsfdUDY8wxyg6SpETmP3f9DGFaMSlTixbMickH7NVV9KsL11grnA
	jw+QsDXI7UwpsExKUui10jvIOhJemjipY2b5mlWSbnhjflWFdKNiUwqKfLLo+vk+23WH9HB7KHz
	iW1ZJ1G/XpFT3UnrOLjdW+3VzF/XpXqlB0NKZGh5T7KImUVp1f83I0q5Oinm8OmnUVLeEktvjjX
	AgO8eznIfBPgdhJKlqr4hRrQjlHpNrKbgDXrIwJAR9AilAHoI9q50+d6sBT0IIkFCypsbrMPmwD
	zsrRH6l3t+EBNkI7FPZzNTx5mZGeGG9KVfbKco7zLDAOmmgyeLEMVRXPRZESn4srRPkjRbsJtTO
	9p+Zk3xh0YlBwp83hSYzsI93zFR2AcqRyJFb7QQLjVnw/i/7ZN2zZaKiWtIRfy4jD8P5TS
X-Received: by 2002:a17:90b:3e85:b0:3b4:916d:a141 with SMTP id 98e67ed59e1d1-3b8ea024a3fmr2925969a91.67.1797176884734;
        Sun, 13 Dec 2026 07:48:04 -0800 (PST)
Received: from localhost.localdomain ([2601:600:9200:2059:885a:5268:156d:4d83])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0024c1sm12273558a91.3.2026.12.13.07.48.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 07:48:04 -0800 (PST)
From: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
To: Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Svyatoslav Ryhel <clamor95@gmail.com>,
	Mikko Perttunen <mperttunen@nvidia.com>,
	linux-tegra@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Siddharth Chintamaneni <sidchintamaneni@gmail.com>
Subject: [PATCH] ARM: tegra: tegra114: add missing nvidia,sample-rate to the DFLL node
Date: Sun, 13 Dec 2026 07:48:02 -0800
Message-ID: <20261213154802.5990-1-sidchintamaneni@gmail.com>
X-Mailer: git-send-email 2.50.1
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

The nvidia,tegra124-dfll binding requires nvidia,sample-rate, and the
clk-dfll driver fails probe with -EINVAL in dfll_fetch_common_params()
if it is missing. The Tegra114 DFLL node in tegra114.dtsi omits this
property, so any Tegra114 board DT that enables the DFLL without
providing its own nvidia,sample-rate fails to probe it and gets no
DFLL-backed CPU DVFS.

Add nvidia,sample-rate = <12500> to tegra114.dtsi, matching
tegra124.dtsi. Existing boards that already specify a board-specific
value (such as tegra114-asus-tf701t.dts) continue to override it.

Tested on a Microsoft Surface 2 (Tegra114) with the DFLL enabled in the
board DT: clk-dfll probes, cpufreq-dt registers 17 OPPs, and the CPUs
scale up to 1.9125 GHz.

Fixes: 93ff9ffaf343 ("ARM: tegra: Add DFLL clock support for Tegra114")
Signed-off-by: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
---
 arch/arm/boot/dts/nvidia/tegra114.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/boot/dts/nvidia/tegra114.dtsi b/arch/arm/boot/dts/nvidia/tegra114.dtsi
index a5958f3a965b2..74c35fa3a4187 100644
--- a/arch/arm/boot/dts/nvidia/tegra114.dtsi
+++ b/arch/arm/boot/dts/nvidia/tegra114.dtsi
@@ -987,6 +987,7 @@ dfll: clock@70110000 {
 		reset-names = "dvco";
 		#clock-cells = <0>;
 		clock-output-names = "dfllCPU_out";
+		nvidia,sample-rate = <12500>;
 		nvidia,droop-ctrl = <0x00000f00>;
 		nvidia,force-mode = <1>;
 		nvidia,cf = <10>;
-- 
2.50.1 (Apple Git-155)

