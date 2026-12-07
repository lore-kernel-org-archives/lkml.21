Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671103;
	b=sKmV44rMpc1vaX6QvG2pIPCoiCAaX2dPKqw2mYIsI5TdkhXwcuK1ksuWBcxVRYYEfuYm
	 Zk1YswtYVtco9q7Ohyance8+BiuuKq6T+FuD9n9Qovlqk3wbTPirbpEuib4Ps81CTDfUg
	 cZR+3UUMdvq2hMZK5rmSEGxayuMGjqiWl4HAUi2s1eK9hSzJnwCZB6pm72jUsakmPhwPI
	 QxcUKPs/1Ycz1Zn3UTfeVHziRG+q7ExepzytD9NRDDtMKRteof4SH6QqPxxDoXDPr6M0P
	 bjL71KMT+eStSVhMW0rNLCziZt6glegRA31O/Sn2FI0jj2vdssxycRIdEW3vFVFu7Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=e7LIQzyWaY2qSufJP+ZB4coRNYnrWTnWlL2S1n74oCw=;
	b=4UFfed8kJhKUkPschcOpuCJG4wyjWyIIDv6hHwFbDfpO1guMZ2xa/VT97cb66kVuixY0
	 vUUHP5NXyvdQR6z3igl+2k9UfLuS5O9efMTlZ5B6xdrBBQ3WkefZnU6ZwAJL1XwezDrT5
	 T9uSzxILbAO+lYGFrudgU7S7BKXjb5YiCZ/k/YMnudy/h+cnUuoCHy0by1z50aiRIAu/1
	 bQAAXqfPcoUYRHrnpqwtkcanvDx4NqmuqNGJVE0OYRJ6oIKRbVwx3DGU4rP3UcpYf3Z8b
	 3VQScEHSubxSyOIg1dsijv6WTkTpYR2eplAhpvGwEKhrHEFOdaTDexW8MeLrX8lCBRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EsDtx2sO;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3AE5606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:18:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3AE5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EsDtx2sO
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so25942555e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 11:18:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796671101; x=1797275901; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=e7LIQzyWaY2qSufJP+ZB4coRNYnrWTnWlL2S1n74oCw=;
        b=EsDtx2sOx/xBoLRegl9PCZ00GuE07LVoKqc9pdtCkGAe7QLWpJHBDKtq6tXi6vRwR4
         9u3i0j7FTo9szXZK41qCLx7AXBGU02LpTZiJV33on8Aw9HVTLjHph4G0uDdgrZdA6Fa9
         JPw5MHrEUb7EbEgudJaoApRFBgRYNGSwyBm6KLdvcQ+J+MZoPAgrGx2Hy8jOB9gCJ7f5
         X4bTxGJ1gGn4SMQAVWrLn4pgiiB7fDEr+4xCqt5BKSljGO9sjH0kYdfMnXyJWr7FTDmz
         jvAVqmIZhQtI4vEhoQupUg1Ykk4deqgwOtvvALHoDlLt2jmDsAhv4AZKSPxILFbZCuPB
         xltQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671101; x=1797275901;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e7LIQzyWaY2qSufJP+ZB4coRNYnrWTnWlL2S1n74oCw=;
        b=b9qO1xyeUlQ/b87Ld4rwjspWqL0FYQ1mapnPllW6tmUFpLVyTseqeB1bG9u3qeUkn8
         k96As4uxhI/jKlZE9F9umAWhby+Vz2Ia8rFiLloCiID+a37+ITqJjJ4js19+SONLs+MK
         hpFDDwpYACthFPiIJLbp5waF5b56xUczsIG6JR0CkFbwayXVM040sZqGJNkaKQp9X/OJ
         FMrag5Tf60850VGKTvtGPajKjeoqLX6IObo5Vf2/uwEivI3vaBB3BHO8EOo0KJ6vAYfB
         fydMOjfcXLbIhXC4ssC5LC7xqSIvZl5PA/EijFDyU1ASnhLE+PX4HLhAo8PTkasYDluu
         mU7A==
X-Forwarded-Encrypted: i=1; AL+hErEswmIe+jsNzeZxCDQjFHvMxhTml3Y9kWNcZCZA/zPzTWByNwpYRMgeC5WyGBHg+LRwJHFRbc786MFFb1o=@vger.kernel.org
X-Gm-Message-State: APuU4Z/FNFrmZUQRxkJYa1g5l/qc8qje22rB52LxdUYpIJdRb2kexMPZ
	RDIgOsPe7xDbL1OlVb56ozKhQBRxzBJ/YBxg37g17Vl8lFU2U3XA3rvm
X-Gm-Gg: AZFdTZfy5WbdWfPrQ8Tc17Ll+Bk6DKuR+ULG50nljmG+OP30vnCiBy9Li3StPAj6/5u
	amzJpuKwqHQ+UwdnmsFyINUE7oJuNaXBeyt1/K2SE2DB2OEWCOxdp0iCmyW9xeM38qw8w67851P
	csVrQxYhhRFZ6ezY7o+synLCvq70woOhWHgIIluefzFtuqxZ4BdzqWoz1LNg2WY7K2oLUknbpke
	CNVjRD+vZYI4OyrOGsZW8RsKf6HUFBDmYWzq+7rQAZgaDHJIsmt9saQFd2awupe+6okumOzbHQ2
	7c7+GTbPC2a/6E2E7UqCSBQN0/GmtwpeYNfXimF1klHPl7Ce02m95WLniQhRo5uXl/Suv89GIoo
	Co3BAPFSr/1I4vG+/iARS75alnPLIWtUa47tvgO8YtgSqmaxefAXgdPNhMU/RCQX/U63dN6JIoJ
	g/IF6D8e/53/f/EnBnGnA9JrLcYZLhp+v+nfG9fCjRegkhbPkMasnogfET4lhs0XzDz/MfXt9ar
	92K/CdyOjITP+fLSo8S0I32B2oh2+rh8I5mSlVV8fkyNaDrcDpOwnyTk3relPhCsDOHGKOhlwcr
	D+MXXb1hBJgs8SftSKDVQEWUA3bllCX5/EPZIuNdaQ==
X-Received: by 2002:a05:600c:4f84:b0:4bb:6752:8400 with SMTP id 5b1f17b1804b1-4bbeb8d0df0mr241883875e9.17.1796671101027;
        Mon, 07 Dec 2026 11:18:21 -0800 (PST)
Received: from IsoOmenaM3 ([91.136.216.173])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc074551d8sm3035665e9.4.2026.12.07.11.18.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 11:18:20 -0800 (PST)
From: Mika Tammi <mikatammi@gmail.com>
To: Lucas Stach <l.stach@pengutronix.de>
Cc: Russell King <linux+etnaviv@armlinux.org.uk>,
	Christian Gmeiner <christian.gmeiner@gmail.com>,
	Gert Wollny <gert.wollny@collabora.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	etnaviv@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH RESEND] drm/etnaviv: Run the PPU flop reset on the i.MX 8M Plus NPU
Date: Mon,  7 Dec 2026 20:18:19 +0100
Message-ID: <20261207191819.58264-1-mikatammi@gmail.com>
X-Mailer: git-send-email 2.54.0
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

The vendor driver runs its flop reset every time it initialises a VIP
core that lacks one of three hardware fixes (EVIS2_FLOP_RESET_FIX,
USC_EVICT_CTRL_FIFO_FLOP_RESET_FIX, USC_ASYNC_CP_RTN_FLOP_RESET_FIX in
its feature database). The NPU of the i.MX 8M Plus (model 0x8000,
revision 0x8002) lacks the two USC ones, and is not in etnaviv's
table.

Without the reset, the first job after the NPU has powered up can hang
it, with its memory controller left busy. With the reset, no hang was
seen anymore in extensive testing.

Add the NPU to the table.

Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
Resend: the first copy, of 2026-12-06, did not reach the lists, as I was
not subscribed to them then. No changes.

Claude Fable 5.2 was used in the process.

Tested on an i.MX 8M Plus with v7.4-rc5: jobs that hung the NPU as its
first job after a power-up, about once in a hundred power-ups, did not
in several thousand power-ups with the patch, and Mesa's Teflon tests
run through. Reproducers are available on request.

 drivers/gpu/drm/etnaviv/etnaviv_flop_reset.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_flop_reset.c b/drivers/gpu/drm/etnaviv/etnaviv_flop_reset.c
index eb4b253ff..c15878d9a 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_flop_reset.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_flop_reset.c
@@ -141,6 +141,11 @@ static const struct etnaviv_flop_reset_entry {
 		.chip_model = 0x8000,
 		.revision = 0x6205,
 	},
+	{
+		/* VIPNano-SI+, the NPU of the i.MX 8M Plus */
+		.chip_model = 0x8000,
+		.revision = 0x8002,
+	},
 };
 
 bool etnaviv_flop_reset_ppu_require(const struct etnaviv_chip_identity *chip_id)
-- 
2.54.0

