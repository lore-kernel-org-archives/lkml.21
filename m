Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916877;
	b=quADPmQw84WHhefWO0J8V4J9E/KGcEUSNKn922An3wGzJR4/XqZXEu9U1Nf/wgCV6CdH
	 EQIwOtkKmuywA91GfzJS2p3sdCXe5O9G/AwQ4GfaJDAPSC5wf9rn5I0CTP3JlUl+iONqR
	 MuzKG+U3YCzpVkWEM/vr+wi0N8GzxAFbGikegioNzQO9AziX7l5I9mBEBqtglyQmFsHVf
	 kB+JvPmuLg2EoNqHkb8W4YZNnKywkJeKsGCAw9XoxTw9UBH8nryvEEKAyLu/OFvqLkHtA
	 zn+Y2T0ozdjnwNJQ2kH8NMgRz5cNl7yPPYpcJN3L0so2tj+aE6m/IlkR/TqT2nXzhGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BhIiGoNsmbPnxwcNpeJkWMxot0DjA/c5P01ozL8Wc0o=;
	b=T73MOCeduX1LX7yzVHQwcdTQcJYgT+Qz3rmjIeQq7q+MxC/LZBtTQ8hhqsItwAWNAg4U
	 mW7ps3+iq4NGcS/oSWeX/LY0GksyYC8fMZI/vISrNyQDPAnW3sRGFiMzuRZTOeLGyOJqa
	 uM5y0Z238T1NIPVTdfEjmzc8YMD2n0Xgihaym/xftRwZdAHrDsx864X/OrMcflks8nzcj
	 oXbnNJ/8DWTigQUHnNmoQrszmI8XbHxblOhPofm0789+nAHkF6oKRA/ymCovPSzT5OapI
	 TsFKFDx8yvrt9RGoIX1dn3LTPNVh7wx3hLzthrMMzDdrzv0MYJTPMp3o3XR9i7/GeVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r6a1A8P2;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5E78606A327
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:47:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5E78606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r6a1A8P2
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-15ea896ddc8so15237855c88.0
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:47:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916876; x=1796521676; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BhIiGoNsmbPnxwcNpeJkWMxot0DjA/c5P01ozL8Wc0o=;
        b=r6a1A8P2oluFrCjZx4/FVcjBbdQ9Sp4CM3wogNmMPzFurP1lzP7REDv+7R8na9uR0G
         R15fg6vGZqvipgggthip+EY2j+/qt8Hwc1LXY7foMZ+kt61jwAL79mMSwtaj2lygX4kD
         wJMWaS4vJ9ag+LAsuMn1+1YQZ8U2LF/xfnKkBaY7GxIedRDVMU33FzzFIEwfJeY+wFvL
         AkMI9VOrN8CC4dYKFmPKCxeVEMRf4SwSA/j97npPdVoRqHNk5R7tojjhvgAFWFbyqCks
         rnObPK789wn0wlt1lyYEpfpjf4PXTBvohcpBxBYqmMUXNCv0in2EMKd/2vpewT4jkJio
         CRXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916876; x=1796521676;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BhIiGoNsmbPnxwcNpeJkWMxot0DjA/c5P01ozL8Wc0o=;
        b=O1Abl4R4RJ/i5azmanffGS/T1wJRf36CNwXyM4BhzzZ41K55c4REDPKlxS+tppEi1o
         SLpADCKZhw8FhzyhNCr32ch88ul62ku+ErPEL8OEny8vmhjviqyjDg3P0nfTpBX3eY90
         KZiVkOl7Qmc5liTQdkt1xIfMmIEhZbvb/Rdw34KztnyEEDmUbVs6iJpG6HijR/onNN/9
         Ex5lnImxpVpsgx+MdSRcj+16wHIMofFbleKLVOjKpSO4EZ06xI0cI6xszP0okuliY5le
         E0p+kqhRv8NTCbWlKh1mkpzPUF+EHNE4hcwxsZXznC/jchseK+qzKbDwd27mzf/8G6Wy
         GnKQ==
X-Forwarded-Encrypted: i=1; AL+hErGQpRQgPIgUboBn11BayjG/qOFKJWWk0a/+WAA59vPsS2I6YKkfRpuBSgcVUjM89DVv8qaA8Jl5mnmWRnU=@vger.kernel.org
X-Gm-Message-State: APuU4Z92lcbuPvp9vmzELXTvh+sVfyDvJi6urIVc0Q8jE/5t2EgUiZs9
	SZy24vkrpSfX/9XJG/kMgPU7BgJ7iNNFizoUukg0vhYN1H6sS4KJNIFS
X-Gm-Gg: AZFdTZfLNyk1ZTJ5DgPV3s0AOInCyQbgPdHlLbvoVUH7SrP1pR/n9oWPhM7j6ahdEKm
	g2hV2pMhhnrw/KtVg6aBg/yCFTM6gQ4662YFuXHGxRsLCYYaYxYujL2OwEDt/3Bj+yHJ5tYZN1Q
	1qFQNurx9BkkDnqRFHww3fX/tlo7ggVNS15WEI4VnuJeq1Ssj86cdhheBRa7Z+Fz0KugLiq5S4S
	pbbhg5K1LPiYRh7Xec+qxZ9bFyfm8toA5Bz7kH6nG8KcP9hzjZR8KP/YIGWjuHiRs8oOkzraw7n
	DqRiSMJZm6etarnpA7Rug0oq3SelLu7FIaO9x04eCLs4/znBMU7P/ShKHfnfCj0pz6y8uEN+krJ
	UaGdWoTSHL+GcqtE+P/TZNnTLK5J/YRdRq2tjDdUmVCNAZnywdwZ4HIyc3gH0t99e4vGy4xN/qj
	BWh3UYGdgSfdphoZL8SDV5feBv/nfFq+58aDWzC321PWbMm1XbrsfstTyx50G4PwoIuZjA1b0ZT
	y0KW3bU1lSQBmnc9kFJJqNFfXTmwrTQvyXQPRlnKHHBA/CyyJ7OeSVqjE0Wt4G8VP5UVkEgSrdW
	/K94H5Lso3tRjrq1wM48xKL0ZcquvJxuQEYmag/pzS1KeSog2wLJpvSmLK+JTDo=
X-Received: by 2002:a05:693c:60d7:b0:386:a01f:a31e with SMTP id 5a478bee46e88-386a01fa8a5mr26425876eec.29.1795916875787;
        Sat, 28 Nov 2026 17:47:55 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.47.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:47:55 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH linux-next 06/33] clk: mediatek: mt2701: Keep CPU mux descriptors alive
Date: Sun, 29 Nov 2026 10:47:18 +0900
Message-ID: <20261129014745.3375923-7-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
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

The infracfg clock descriptor retains a pointer to cpu_muxes
for clock registration and unregistration.

Do not mark the array as __initconst, as it must remain
available after init memory has been freed.

Fixes: ecc3a07f599f ("clk: mediatek: mt2701: Switch to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt2701.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/clk-mt2701.c b/drivers/clk/mediatek/clk-mt2701.c
index 5ea0c4acaf1b..73df452e1cfb 100644
--- a/drivers/clk/mediatek/clk-mt2701.c
+++ b/drivers/clk/mediatek/clk-mt2701.c
@@ -479,7 +479,7 @@ static const char * const cpu_parents[] = {
 	"mmpll"
 };
 
-static const struct mtk_composite cpu_muxes[] __initconst = {
+static const struct mtk_composite cpu_muxes[] = {
 	MUX(CLK_INFRA_CPUSEL, "infra_cpu_sel", cpu_parents, 0x0000, 2, 2),
 };
 
-- 
2.56.0

