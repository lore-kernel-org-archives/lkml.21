Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797176659;
	b=wzT96+GbRqfG1Yso8iwuY8k4WHRGFhUAUxpI1CpIv44QQ+i9BfUzSMFQywfCXSfeEBUF
	 s71At+2AEIsYCY+YagIEzfeNb8GQ+ZWL1MsyH+vvaRVkTgUlcvueiL6MpzEmIu8Tjm2Ft
	 3FxymuFSRJClFgeEubbJrQ9Qa5mPVqbLEujU4Syw29L3ekyNFLh0H3txMI6iLsMj62DWv
	 0TBxsznTuZg0RAd+4rIEf0kun3f+tAGVtO92hkqFD68QZnRaPBwnGvkOXb0EFFy0QySwE
	 SwpNEDH59Q0uBvCzAm8D7VsOrivZK59CuwrwHhRSx3BPYZhTSqEDAh8HpMm3N1Qjzew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797176659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/JbryfxYfXY7arAwe4u1oR8ZRCZz7g94+1BLgTHTWXQ=;
	b=LLYdxiiEzB0/DJFTGKo79ztKQwpO6X+iBTh0de/hH6Q+bDWj7aXXGLCVsd4JFudAMv/2
	 pLtVC0Shg8JG7rMFtUmFZB0RyW4Fu8k7SIR6A+yIfE8Myexry3i6XnebjdStzLD4yoWhR
	 Z5K9sELgFk1rhSSOxSLxhlVNYgEMBrH6NS3pts8Xrlx+YmHT2FDd3Cro5aVktH/o9K0YJ
	 CrUg1sh11QNfZLE8E9W+oer7V+h+YjvSMs2h8QtzcQay6o0OOUK+zUC3WJG1fOyiiHSV6
	 jQVdRS/I+ev8+juOoE3SopKfdRdbZbuMs6+Q/+XWYewxoDzpgAEyWyQqorA4bbh7zLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IUqDWolj;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D07D606A331
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 15:44:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D07D606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IUqDWolj
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so1611047b3a.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:44:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797176659; x=1797781459; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/JbryfxYfXY7arAwe4u1oR8ZRCZz7g94+1BLgTHTWXQ=;
        b=IUqDWoljJv7IiNcZoJlTmSJ5UQXY8ASxVqJQf/pgbvRc7ecBRwUs/JEzQ0xs5N7EqX
         IScvviI3F7Vsc3kU+l1QpfAc2vzGiXDBZy+xC+AG0jzVcWEz/r8jExEWe1K0A9SxdzAl
         nUEK5eSfLKc/nkP/J4mPrT4FE/RcLJrgtmuaerZ6tiQLWipuUkY7Ea10aEsFIB7qvK4k
         V37lmpBKXQZ0lXoLitoZ3Cv0Ls377Lbzb49k36fsPeaufBrwDGUMDuIsV3PvU4Q224FI
         bXZc+QL3SftQ+wuBXEQzCBXVrSRvrEtTN4/sDdwam1PE/h/gOybIWtggZnWR+nGmfrXV
         +R4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797176659; x=1797781459;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/JbryfxYfXY7arAwe4u1oR8ZRCZz7g94+1BLgTHTWXQ=;
        b=Mlr3k2lrHcMQ54Kb6SXOkhGx2L1rBO9tjSjF4Fb31Y0jsh+eYPiFTOy4DeCHXL0x27
         UR4M9qzcsJyl8ISK65rQ7sJQHOOThpW33ABKKd+g5uBsQlxKK2eCXNBaELGUoTwnyFof
         CuK+tRQIJPXBFk2PJmFvfzlyPhN5aVzYONBVevjmTkXCgL47wMX08WDrS8NImWIJfoXA
         XsDUJinbijO+um29SFdnEdHKNd0NdNvFF6p+fd7a2guw5pAoHbRusGV/IrVQWqxxfZbu
         5yhGldyqmPhxxxfMX0Jw2Prq6BLCv/8PqiWDI5uu/UJLPkvl649vDx/rAD2CgKVPHrYg
         V36w==
X-Forwarded-Encrypted: i=1; AL+hErFDv0Vk+8ubXxvnw3egSeT/FJ1wGfDo7yK6/lsOO5P1z5x/k+6zg7ES3JquBmNs0twB9EYVFsstAyLISbY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+nJaIQ2nasqXnAdQfO0Ij9Jjcr/9JaBDebRyOcfC61FHDmD5Wb
	+iQO/glmHm3QT7CMb0BpEi3Kurne3JWHbRdQrLP/Of/ClVAhXYsa3Bc4
X-Gm-Gg: AZFdTZcPKYrXDGwOx6/E+T2niAZh3OCDGE9i1cNWMp+SHVinxzqRb7X5GRK0WD/gEMu
	mYN2PAb2bZ2poujuyHw+iJH1gfgaAF93P3ELibPt6+KA08pnmz8ugtN4cZwD2bGp7masYmwimh/
	FiN4L02+rFWvMy41U+CANLARgvzSCHEB2YYXLP9fk1LB8QKTEmyWMr76WI9I/LsoI6fAk6m3PSa
	DnTv2P4n2ickuDPW83wttu/f/9ermk9zbTpXXOCJqxwZ23IcNqq5h95M4pjKKV6QHROg0l/1+i5
	jvoXTiOy2D4f+iAgshdwIj9dQVmrg00N7YuCxSn//hixmqucnegBRf6S2ctaCltFQY3d0MKYx0j
	rKZLRYvT1HDVzkIb3ihiEpTFiJYyOk79DXbM9M4QLYSXspAam9rB40GPGV+6giUmpx/jBjoc16+
	/2MWC/RudeRFYDvQ7FU+rISgPZgls2+A0c3eW4X18gDWhGstTN1fs8qijz3r6+q2G3OqgdlSvTs
	C5yXe688Pm5hFllexpZbY50WJSob89AUmAmv+NeByRfm+o6BIeTnOM+BjzOHoyA8uuWr1srNHEf
	Pbj1GXOue/6467/sfYn7D3p2dh8tAeRwlzUukBXL3qM3pDBk3b13xEbTLBJx8d+tmyTp3I1yReC
	/RuJtv6FF1rBwfJ6/q8OEvz55esmRQ5kfziNhNwz/SwSri2NxMckDXNMCYfogL0pU2MEadrbIf+
	RxaA2eNPHgf4DGTNts9KAVxlq2i6GGhWMYRC4hUEiQXbzPyay6GyxTcMPjmv7DvTDPXNw=
X-Received: by 2002:a05:6a00:4613:b0:8e3:a9c5:4877 with SMTP id d2e1a72fcca58-8e9ea5d7673mr2613256b3a.51.1797176658703;
        Sun, 13 Dec 2026 07:44:18 -0800 (PST)
Received: from localhost.localdomain ([2601:600:9200:2059:95c2:7243:fa9d:4cfd])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422ff604sm1603126b3a.6.2026.12.13.07.44.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 07:44:18 -0800 (PST)
From: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
To: Prashant Gaikwad <pgaikwad@nvidia.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>
Cc: linux-clk@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Siddharth Chintamaneni <sidchintamaneni@gmail.com>
Subject: [PATCH 1/2] clk: tegra114: add 564.48 MHz and 552.96 MHz PLL_A table entries
Date: Sun, 13 Dec 2026 07:44:13 -0800
Message-ID: <20261213154414.98684-2-sidchintamaneni@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261213154414.98684-1-sidchintamaneni@gmail.com>
References: <20261213154414.98684-1-sidchintamaneni@gmail.com>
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

The Tegra114 clock init table programs PLL_A to 564480000 Hz, but
pll_a_freq_table has no entry for that rate. clk_set_rate() fails,
tegra_init_from_table() WARNs, PLL_A is never configured, and audio on
Tegra114 boards fails to come up. On a Microsoft Surface 2 this shows up
as:

  clk_pll_wait_for_lock: Timed out waiting for pll pll_a lock

PLL_A on Tegra114 is the same PLL as on Tegra30, whose table already has
the 9.6 MHz-input entries for 564.48 MHz and 552.96 MHz (the 44.1 kHz
and 48 kHz audio families). Add the same entries to Tegra114's
pll_a_freq_table; both stay within the PLL's VCO and comparison
frequency limits.

Tested on a Microsoft Surface 2 (Tegra114): PLL_A locks at 564.48 MHz
and the sound card probes (along with the pll_p_out1 init change that
follows).

Fixes: 2cb5efefd6f7 ("clk: tegra: Implement clocks for Tegra114")
Signed-off-by: Siddharth Chintamaneni <sidchintamaneni@gmail.com>

Fixes: 2cb5efefd6f7 ("clk: tegra: Implement clocks for Tegra114")
---
 drivers/clk/tegra/clk-tegra114.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/clk/tegra/clk-tegra114.c b/drivers/clk/tegra/clk-tegra114.c
index f1bca81b7776c..01c31f62bda16 100644
--- a/drivers/clk/tegra/clk-tegra114.c
+++ b/drivers/clk/tegra/clk-tegra114.c
@@ -357,6 +357,8 @@ static struct tegra_clk_pll_params pll_p_params = {
 };
 
 static struct tegra_clk_pll_freq_table pll_a_freq_table[] = {
+	{  9600000, 564480000, 294,  5, 1, 4 },
+	{  9600000, 552960000, 288,  5, 1, 4 },
 	{  9600000, 282240000, 147,  5, 1, 4 },
 	{  9600000, 368640000, 192,  5, 1, 4 },
 	{  9600000, 240000000, 200,  8, 1, 8 },
-- 
2.50.1 (Apple Git-155)

