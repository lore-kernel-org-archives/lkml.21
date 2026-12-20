Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797808397;
	b=ZYOY4QNK1wCYODDwhd0tz+cc5TqdvXCQo6DWVGZBfFMO7Dkv30TDEeUqcvLvHotyWu37
	 UTqPX/uNRqPz69YX+U7wAMbM0HS57q5WFhFMnffWCtMYhBwAPZfzfjn01P/KEfRe554x4
	 +FWZ2OIH6zDXsl0zS0TsYJmQAlmYFp4o+Jj0uefse7tSzgWV0AH8vFcN5S44e/BkHpyU/
	 jPOJqMvb+5R4lF2ZP+0a6lUF2FCkAr0K3S/znMGcXRF4t4Ta9+/SlviSI+BXfqWAfTrRb
	 S3fVgrxdFXt/lMHZ07hBKSik1nZiAgGG0iBmzGIFgJkGW78OSwvY5BJSB2LdJyb68rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
	b=rBD+ErGgXFuSQPaHjfPpFcNjVa4Vy87IB17wdgX4QlPzPXVQsf7iYm8kyCxcZ1AvTF0T
	 0CmR3rbFjLlnJx4jlrZy4AgFXFfxHZ2SUkkfNOLJx+TyRdrlmr52R1Mkr+VgS6JFWlQBF
	 kKbWWajDNHgae5OThaNjbh5MlXWKSDnQzCKaJP0SdrSsrtOHZ+VMor9WTrNLblj2sTn+o
	 rRkFYuaEMEXZ0RGxzu9FYN/FZvFj2RfzIaVukQ5iBZP77Fu1gb0Z3O00HWFIChzOkpPdX
	 v8zJIrWWSFhChYgqcJEK8HPdV8fhrRJiiHs0YkrSd6S2rpXGbvOIoWp6AZO/+f13q8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P+4IlYQ9;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64982606A6B9
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:13:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64982606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P+4IlYQ9
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso295077f8f.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 15:13:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797808396; x=1798413196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
        b=P+4IlYQ9/Fxn6+nXFYY0iyzt9IwzEoGMewAIIZs1n40luSbfzMdIdOcZOKIGv0QjMk
         CxL15K/R2GuNVVuUYLV69ST6AeCQRH9DWMbj+F74dp5ZvF0h4fyRsP7MYwsVonnE82T8
         ARaB3w8UP1KM8/zddujOxnqRirrr87/bK3BNAuNOiZiGiV26jLLWF5ym7I/08CBC/GGb
         oLW8IGottOl+cPAEEg5rpE/m5IAkvUyt2HRZfYILqBZ1fgGANCMFhZoOvYrwOQVJfgP2
         iGSPFk+IsQvJMYKb1mMQzj/rkefUtiic4PJF0n1bxzlbmaTJ4Ga8U/N8Hfa9nj6Wejcm
         m3jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797808396; x=1798413196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
        b=0pP/4X2+EM1OAemeOekuWg8DteK1sOTOvjtDarGKff5oLWDEZ4IgeZSNbWqRzho17y
         O6gwikK3FH3PSO8zCFCQ46d4URn9eaYeRIAVErXEdEi+hiDK+u21iVBRy3JoBaqyO/1Z
         1e2lxjKwpkW3jJEB/shZVDlTlNeLLS7uZBRKTJdsZO2/xtHr7lzW37MciUYWgEh95Ac8
         Hdcxkh436Lpfj8ONEXYZcLnJgm0Lal5Bto+SLcMUwz68+8hhWB6/hFPQcamrqPT0jx6D
         7s9ysKAwa8FRBeIz3rR+5TIe/CyqQSPc7TVy5AJkYg6vRqvy9o7MpPrJPMo/hPWAnsbW
         b80Q==
X-Gm-Message-State: AB4q+uGeeXb1Hz1lb2wPnHb1npjETabXCMciwUv5w7u20wBpRoz2u6Xn
	qwoyYBAxV56UMzMTsaYFjkgEEsQqZ1iFxUr8qO9Uepxv1HjBYchsc1Dyr0FKrj99
X-Gm-Gg: AZFdTZdsmikeemm5NXt4yNS+dl5gFu4+Z5D+H3egSPmWKakCS/ZE0eIjBbA6Aay54IQ
	4s9HYgWR4tXPCFmtJeAJg3Lr+8E9E8XRv9mJ5Sxtz/P1hWifiM7994ZiUM1G72FlKa71wA9izi3
	CddfwfZLzGlrzw5VevWxT3itqqcSbARZJslU7vdYqYEXGRO7ux93ZZ8+gGDGrulQgNTjdzRV9Xx
	jwdFn3yGOcCLk7d90jPdpnZswyptVPUejJtXOGm9O6Xg8CXtgGHeWFNj68QMWn2/dOcgqS6k7Ae
	QbcRGbTUxpMTk2KsEUUYFxNoXcbLCv4U0lxoHLxz24A8SFdB0BgU5BYmc66mPUIbY9ADEZtQLeZ
	6w5/d2i8z1Lgc0onPSZrAE/cb81OmLu+bRzSoKgv1iNMM4XhNk2xTaBJ0hSFFj1wPNQaKID+Ink
	eQNKCWdZ+z1wo3IxibA3kMiwX3FVVJu/8KpqDnnLVBSH4ejOKEAntJ7b8GzYkAErFWqfN25NcUg
	QOeNxZvVsdZjkiDPH66iyEkrM92d9bF2RCsmxSBgnyoP0fUzuLecnl6jq3ZOV7nmzSA7RlePRZD
	gaofSfWdyvvrK6AytzAWFpkmAye0L90jy9CSZ0naTeYyoRt9RH8j6TcATcqBoM34x02lKjxdDdV
	JMtlcD+jFAfT62zMN6qabo1Vt
X-Received: by 2002:a05:600c:198f:b0:4bb:a602:6c8b with SMTP id 5b1f17b1804b1-4bdb253c88fmr97275555e9.14.1797808395658;
        Sun, 20 Dec 2026 15:13:15 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:13:15 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v9 07/13] accel: rocket: Add RK3568 SoC support
Date: Mon, 21 Dec 2026 00:13:02 +0100
Message-Id: <20261220231308.40951-8-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261220231308.40951-1-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com>
 <20261220231308.40951-1-midgy971@gmail.com>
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

The RK3568 has a single core of the same NVDLA-derived NPU IP as the
RK3588, with a 32-bit AXI master.  Add rk3568_soc_data and its
compatible.

Unlike the RK3588, the RK3568 NPU's compute clock is a PVTPLL managed by
TF-A via SCMI; leave its rate to the device tree (assigned-clocks) and
later to devfreq with an OPP table, as on the other SoCs, instead of
changing it at probe time.  The NPU works correctly at the 200 MHz
assigned in the device tree, with the power domain doing the power-up
and NoC de-idle, so no driver-side clock kick is needed.

Powering on and de-idling the NPU NoC are left to the power domain
(genpd), which performs them when the IOMMU supplier is resumed, so the
driver does not poke the PMU directly.

Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_drv.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index c2de13f6f..ac38dcde7 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -253,12 +253,18 @@ static void rocket_remove(struct platform_device *pdev)
 	}
 }
 
+static const struct rocket_soc_data rk3568_soc_data = {
+	.num_cores = 1,
+	.dma_bits = 32,
+};
+
 static const struct rocket_soc_data rk3588_soc_data = {
 	.num_cores = 3,
 	.dma_bits = 40,
 };
 
 static const struct of_device_id dt_match[] = {
+	{ .compatible = "rockchip,rk3568-rknn-core", .data = &rk3568_soc_data },
 	{ .compatible = "rockchip,rk3588-rknn-core", .data = &rk3588_soc_data },
 	{}
 };
-- 
2.39.5

