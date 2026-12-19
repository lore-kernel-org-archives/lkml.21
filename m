Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655273;
	b=g43p/wVHzwJA2GQ3sq2ak1S5g57hzn/Fr839KE3GdU5+ielPg55BOv+VPyfCoYqgidd6
	 V0veQUskPymooruLEkom0lFtibqdm/CzE94Y77Xn/cMqFD//+J3KoLSLn2oI5mHVw2Bvm
	 sFfi+OPt8kgMMoYbP2t3UmJkiBlsnDsAXQqsCoHEUTrn9xLi7gD/ScvLCBqjJ4Icg8jDL
	 fH3bpv886Kr6VNFKOXXKN/jXSyPBrvxwqiryJ1rbrDjHnTRdy2Dxm8LvJIkFBTOGnDg67
	 5/36mIRaZo3mYL0Zx+W4ts4uj6bsGMuj/vRa4Ci4qfHQg4t4XtkPc1NvL7hV7KsaPJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ocI1bxHx8E/rkHLeTQGTVgA2CMET7FYyKCiegE3cSIU=;
	b=qiNkeikLDOOQDv/n5y2POC08wQeTHuZ3+rwh+egVgbiSYrYlIviBg7KLSOCjXSdAc8c6
	 iz+Fqt50S/AcsSUZq5TjgHmkbo6/6kELQW6z6BWnP1IGHPS8kBlIuPfoJ8UCP8Iq7RoPF
	 7iA03l7iEnpXVeLMZweA2Iq+vzIBYEdI6j5JSiCrnaQ4ilcravRnW4Q22CT0hAv3qzaIO
	 fII8lbPBoG2a8eDyO1P4Pm0XMPkJjIKsNyDihHd/Fv66LcRlvrdxLvx+KJ524X8Gz6OKk
	 NHwZrQzvUsE1eL0Xhis6doxOv4zU2k/BrwqWRWN21qOMsDPXVNSq5Jx8XxXLPSHTn1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gcaRl/00";
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D5C7606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:41:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D5C7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gcaRl/00
Received: by mail-pj2-f10.google.com with SMTP id d9443c01a7336-2f542823243so6640715ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:41:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797655272; x=1798260072; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ocI1bxHx8E/rkHLeTQGTVgA2CMET7FYyKCiegE3cSIU=;
        b=gcaRl/00nKTbqPnOxZ0pgqArEMJOJnO5BFIRHqGakmoGsSiRPy6yPDJ8zMTWQFwL+d
         o42wyKvMq0+jByK6qiTdFn+HoUbjvFh29hfcV0hT/UmasFD7cazw5ImVRDFhYAjtaz2V
         rKHPJzkE7MUZskg9DEUvacggDUQTGeJ14PRu8YWbjjlGO7AI5lMDGHAd6FiNRjbbZx62
         nu2Epxddgc9FDjjsNC0GPSO/zHV8bYtXlj+pyMH1WqVvD37PcmqUMedBfAzTuFbC6Y90
         gFcwVAakveHFK4RPIpxZeyklXNtPIZVKoCkHq6TML+++7fypf88wUhDuEaBXTUeQxIkZ
         4ifw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655272; x=1798260072;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ocI1bxHx8E/rkHLeTQGTVgA2CMET7FYyKCiegE3cSIU=;
        b=z02e/8epUxjXzLNch8bvIH8syqcpbIeYEFtu6nzYe1oSMmRdYV3UCvQsXcankvAUqM
         OH0/nYdhfROg6fGTZ1LCQ2Eq69YAUi2w499UojzQjMN7bgzJ+uq8eRW5usY6z4n1snms
         F7SmWJ707arCbNMk7o/5IMyZiV52mCO4xcqXwk3oe2huuTaKjo9a5GpfZCwj2HvUlN4b
         4BUfCo2mU6///2Bcfey6l+0WAjbFAzMFNcZSYJZvff77ArUI3thLdepGgNwpw3vHw37g
         +L8ENBsg91vf1DpwKjE4OdrGBdupzgLmLtdokHXua+nEH1TmwgnDDKjfMwjyLXv8dw6D
         mTJw==
X-Forwarded-Encrypted: i=1; AL+hErENsWzb19lZv7s7wrGfFlW8TGPfExNezgvVrhLCMeR1xvfvWufgswSvXcGZs8EK67VTbLFYmWBOznjIphs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxhlSGV7YHLI99JKWAfNEn65FPFNac/zNIJSKq1rsBC2WchfRz
	7aqHSyuYECHZSmMhb9Rv2HqGyo0U+K49TvcnbZ8OBBboGX3hE/4FROI9
X-Gm-Gg: AZFdTZeXlp2yB3Fmlc+kFcC1peX3/2bH67aMF0uEUhmYswDDjjtHZSiUhZW4loncYVq
	qD/l6Wm/xTdoUAt8XLmH5w+qOw9W3YQzGifN2DFiAppDSjIZmHiMBUbU8Ipj8WRAHMU58RVdwKu
	U9BfjIY8aPmSZmFcG3fonG2aFFV3J8WDEq6Vfs1R0gOAWHFdvvgEuqCAy7HihiH5T7qRhNGRF6W
	uXtE4dr4blMyVJxb6v8SLIZsikWKiCA5XfPKSRf1ZKvdsZMEJ8v52TxwSm2Tq4Vhgc/0TsCjcgo
	Ge8a/0/viF7WDj3M5rRMnfg1nQRQxbF/8DXgSUZ267tageYD13gAwLEw2teiDff9fTbwq1MVaQ0
	DPyuzSdOP4DpU26ZVKwHgzB9D41p/Dg64rZiYdLz8U7M5kfzL2u6c13DZUCHv9t5aenm8+JChzj
	nWL8OP8TaA/BNMqFiZdhKGwUjMpGCE5G4pqsHl/cV3KurmXnP90ONocM79iDOe4YHK5o5cSvOzL
	xtLthfCny3usm/Z3pAgubSGe+faqKJ023P3pbptNkP8W62XeYWmGNQno4gLFaXuoSwA9tl1XavG
	i3ElCZDFhCOYuT8jmwmxfl2L7oz11wepN415+MJMZFqYZ2vLMtvF/7rALog=
X-Received: by 2002:a17:903:3905:b0:2f1:9311:2da6 with SMTP id d9443c01a7336-2f5910594e5mr3618695ad.59.1797655271538;
        Fri, 18 Dec 2026 20:41:11 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50f456sm3487325ad.49.2026.12.18.20.41.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:41:10 -0800 (PST)
From: l1za0.sec@gmail.com
To: akiyano@amazon.com,
	darinzon@amazon.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: vadim.fedorenko@linux.dev,
	horms@kernel.org,
	itzko@amazon.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] net: ena: report a generic reason for unencodable resets
Date: Sat, 19 Dec 2026 12:40:56 +0800
Message-Id: <20261219044056.3893997-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

The device control register has only four bits for a reset reason, but
RX_DESCRIPTOR_MALFORMED is 16. Shifting and masking that value reports a
normal reset to the device instead of an error.

Map reasons that do not fit the device field to the existing generic
reset reason. This retains a distinct driver-side reason while avoiding
an incorrect normal reset report, without inventing a device protocol
value.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: b37b98a3a0c1 ("net: ena: Add validation for completion descriptors consistency")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---

diff --git a/drivers/net/ethernet/amazon/ena/ena_com.c b/drivers/net/ethernet/amazon/ena/ena_com.c
index 9b14cddf4432..9f644f29fe66 100644
--- a/drivers/net/ethernet/amazon/ena/ena_com.c
+++ b/drivers/net/ethernet/amazon/ena/ena_com.c
@@ -2381,6 +2381,11 @@
 		return -EINVAL;
 	}
 
+	/* The device reset reason field is only four bits wide. */
+	if (reset_reason > (ENA_REGS_DEV_CTL_RESET_REASON_MASK >>
+			    ENA_REGS_DEV_CTL_RESET_REASON_SHIFT))
+		reset_reason = ENA_REGS_RESET_GENERIC;
+
 	/* start reset */
 	reset_val = ENA_REGS_DEV_CTL_DEV_RESET_MASK;
 	reset_val |= (reset_reason << ENA_REGS_DEV_CTL_RESET_REASON_SHIFT) &
base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
