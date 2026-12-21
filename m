Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860709;
	b=HKGb2uT7eK+OzfF1XhRuJCBfv4F1VOFrBfVnGVLoiJt8tCszYUiWfnWatCk08Vavabm1
	 fFDlC7JgSjhwdvp3/+8gIRsLAMoDq0sWZFjENlo1a+PzSNq3/DNF67lw18OK5pUjh5Epf
	 rbTfS28Lat6UeLjRVCALRwrIG4dmHC6QdcRWPo0cO9CpyKkAnzVY+QUG8hFjaTncSFsj1
	 1rpCi/Zfo0AVULFoj7C+ANU+iuyBafV3nps9MlGvBnFqRMOHF7ixrsdScmsN7/IpBcpYQ
	 sJ3g+hw7xkbMK9pQfxwhUdjrsb6ld5VQxZg2eMy2TAbM3TDWTGmT1LIqmBZX26TTqLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c1zs1nCd3sE8ky+sZqvJoeU3t8pHZipbZGObAQlV7oA=;
	b=4hTqsVU/4dzvkxB7N4haplhbKEa/2cB9XvXOxYOfJMPSqO78SHsjf4xxCOUqwnHKXuoY
	 I/DLQUu9fMEPFs8jdgH6TMgomGGVVqYwWE8F5XzAgcTXOuiS7xcR10rjVrQbuXiP1TJxL
	 Y7hBdeH/mIFrkH2tbkTP7snA9DncVGJi45uG5FfRT48ftD7jNM+eF4VL18HT4hNTd6Ic3
	 bH381MDkmsnyulj/m3W2rdmde1lP8/0NxvBbImXRo1JQXxCeK3c3tZUj5sUrhFbDkBBgS
	 c/0CqjFUQ026UtpX6extY6u3kSza0eke4FuBfzz2OENOnSrniFRGjeqYGmDLWj2NQhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oX1KZAAU;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85DAC606A68E
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:45:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85DAC606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oX1KZAAU
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-33fb4680717so8965786eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:45:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860709; x=1798465509; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c1zs1nCd3sE8ky+sZqvJoeU3t8pHZipbZGObAQlV7oA=;
        b=oX1KZAAUoXTVxWMfenkCHUPKp2r1aKb+ldcosdXha98qew+zrXWMKJxoOQxBguGxnh
         7fwbEZKEKi3Uq+dUR7xmTU7kimVwW5vEjslVRIEQgE8f9p4/InEr/sbsLs5DLidW+5cS
         Be8z/beX7KHcN/cXk7eQM/WUgr4akbuw4hgkWx8+TkIL4HUbZHcKlOCqISrHa9Q1VcPI
         JwIAeok6/5OD//jrt2F81Z8RT5n5FfBDZulwzs+qjdyerNQ9BTaveP7gXh9l6w3Rz8aw
         OhuZt6yZcKiq+h1X4i7+csg9WSLX4VfO7/Rin690R8Mdfcrbk10c26X0QMVg4czE15um
         Hm+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860709; x=1798465509;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c1zs1nCd3sE8ky+sZqvJoeU3t8pHZipbZGObAQlV7oA=;
        b=TOpWpIZEa8ZgtG77QwEo2B6s3cz2LxxJaMfekw1SEvPPJRUOqrahLLYRliro21EF22
         x9jodfVjnp/2oBuKTBY5fNQ0BkoZVFIL4/zidhsF0SiL14JvpSmc05dKc3szVD1/AE1k
         vMEpKRkBMC4AYd2zDSQp5LTdZI0Qs6x9MrFUZ+qscobR07y47sfz/1vH0FjYfmOa1img
         JWk4H23gprMWKYr/dtPxbzqTi0Akh3qhQIAXnvK0+JHlpQQunlohFw7Cf4tfWYJRdtkJ
         8zn1RVykU20V0fu6UaaOGG+tfGbq3MvVZp48AuYF218ZUMhfRD9YKrN7WwzpPvd//viz
         DcHg==
X-Forwarded-Encrypted: i=1; AL+hErFSX4Ysmlzm6daa91L2siJPLk3hHs+J12LLLYEyy1vGMMOBhExsvh2pR8Io/fXyKI+GmARcpgkqONGDQvk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEE5GC8WBnR7GQM95El1B4zqtta65mCY1MzMNKYxSgKsLhFbBTq
	pKB11dlgClxm/TRIaS9tjxeFxBpCqmB2I4LtfJRX/mMUwq+x/JcSa5y1
X-Gm-Gg: AZFdTZdvZ0AOU0hCQxNBA1bHKCj6ftM3yau2YxHSsMY/IZiHGSQ/ZKQ8q3KMmnbf8c4
	icIk2aRc4TdYBJHeEZZI02e2EAfNia/SD4nsYVI8ZaOO+JKFg5qP6HoGHIJGMYi+JOaM1vLK4z0
	ia6TQ0WttrhWam99tAx9N6qYD/HGxisFi6rvhSD2F97NtVBpyGGao1Py8ipoZWtAkYG3lqGl7rj
	01zjNOtWVLj8+iC4k1p7lTwcX1fnAR6mIhFolD0vv3SbACHWaU2IKXjXG14eES8O2fxDjFtKFHj
	aU9hdgi2FVwOGpdeA0eF+80JvOtPX/7j8pm1seJpxTDUwTvSBhhrh/UZ8S24H1BTlCCpeyUQe6A
	hf/aAKspnj9QIurVVUSYduXfYd/7sHmEciSjz9ZXahGlUGVHqdr758Yo2azNORqXX136JibflQk
	LuOFW7YdMCRDdEUAakVQibYmUK47+WysGwvCgDQUCRiYn/pqCcg0LoUFNAPLUigPn5wSfYNbNQy
	ZSlJRhH7rXncrPXrVrU+h0I/7uaY1elFn4ZCdpTcPQDk+Hm1xip9TYS8VV1+bmR51arFtglBMpO
	TZJU0EUQAFAkkbtTwOwnhRFxKXgAMbGC8qx2UUayjY5AWRC/J7qLzsjfcOT5gag=
X-Received: by 2002:a05:7300:2d06:b0:38a:bcd5:59d with SMTP id 5a478bee46e88-38abcd506acmr4861904eec.20.1797860708652;
        Mon, 21 Dec 2026 05:45:08 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.45.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:45:08 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Ryan Brue <ryanbrue.dev@gmail.com>,
	Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Jianhui Zhao <zhaojh329@gmail.com>,
	Ryder Lee <ryder.lee@kernel.org>,
	Sam Shih <sam.shih@mediatek.com>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH v2 12/18] clk: mediatek: Reserve missing MT2701 audsys clock IDs
Date: Mon, 21 Dec 2026 22:43:56 +0900
Message-ID: <20261221134402.3672780-13-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221134402.3672780-1-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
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

Migrating the MT2701 audsys clock driver to the common probe/remove
helpers stopped using CLK_AUD_NR for onecell data allocation, causing
out-of-bounds registrations due to missing dummy slots for
unimplemented CLK_AUD_ASRC11 and CLK_AUD_ASRC12 clock IDs.

Reserve their IDs with dummy clocks in the MT2701 audsys clock driver.

Fixes: 0f69a423c458 ("clk: mediatek: Switch to mtk_clk_simple_probe() where possible")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt2701-aud.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/clk/mediatek/clk-mt2701-aud.c b/drivers/clk/mediatek/clk-mt2701-aud.c
index 533d35614661..54659bc2e3d6 100644
--- a/drivers/clk/mediatek/clk-mt2701-aud.c
+++ b/drivers/clk/mediatek/clk-mt2701-aud.c
@@ -82,6 +82,8 @@ static const struct mtk_gate audio_clks[] = {
 	GATE_AUDIO1(CLK_AUD_ASRCI2, "audio_asrci2", "asm_h_sel", 13),
 	GATE_AUDIO1(CLK_AUD_ASRCO1, "audio_asrco1", "asm_h_sel", 14),
 	GATE_AUDIO1(CLK_AUD_ASRCO2, "audio_asrco2", "asm_h_sel", 15),
+	GATE_DUMMY(CLK_AUD_ASRC11, "audio_asrc11_dummy"),
+	GATE_DUMMY(CLK_AUD_ASRC12, "audio_asrc12_dummy"),
 	GATE_DUMMY(CLK_AUD_HDMIRX, "audio_hdmirx_dummy"),
 	GATE_AUDIO1(CLK_AUD_INTDIR, "audio_intdir", "intdir_sel", 20),
 	GATE_AUDIO1(CLK_AUD_A1SYS, "audio_a1sys", "aud_mux1_sel", 21),
-- 
2.56.1

