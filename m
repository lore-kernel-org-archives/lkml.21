Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965385;
	b=P7YWCKNaNSt+AezbSMLLkIh97J6DwIvU9ZaFFvVpUId279XVHbwD+tgJno+vX62VnzU8
	 nCmB37x6Z3p4sMlhGevFzw39uNfYMPGNSZthUyB2fvVJ4gs5R5ROkObF8kuMVsEAY7nrY
	 6nWj6FFs7L0JB6PjgoyLpUWjVge2PSqQjPlBAdnwFLRNJBkTUqAU2E+/07rH5GkOz/9T+
	 x2miIuLLn90rRr9zKKK58+Ffzu9Nr4EmyOFDKPhWVaFmYxNVm1HmfNmAplLg3eTFOWWkx
	 sFuKuVfrvuP6aErC7GSZOx/jo4gYrc8gEtbh4Xdg98vrvN6ETV55H8584BsDgHT3PdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/aLRHH1sbDw1Z7YEAhtlXLhPO8/9x5Nv+Es7YQPyUy0=;
	b=QBbUsXUo01bZB0OgdGDHB5eamfKSrH7H9vYLfX8Xbwwo2ap7DFk2YFEFm5OKNsV4ieRW
	 uribS8oaSPFmlzZI1cq/ln6/zQcsWjooXp/DQw6ol4UXobGz4uC/DDGB6Zc5fWDRjYNXZ
	 6nj1w9SOLJGs67OCBAE0f1UAP5aivus6yIAfmnByxK1zKhlhehJ5d/4+3P7YQ/1u8FO4S
	 qiFwMlB/2VUYj/oJysmgmvzMr05CCZvCthteyOVslI/lXMuYLo3P6nGiMAbtSWUlCjHPk
	 GUrH7dQuRKdGngre7gsz5n7s8f9/MNozMdfzd38BPRPfDaR8YexKLRo4h/rWpLsxycw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NJ7UbsQU;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6229606A33A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:49:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6229606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NJ7UbsQU
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so10278925e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:49:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797965383; x=1798570183; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/aLRHH1sbDw1Z7YEAhtlXLhPO8/9x5Nv+Es7YQPyUy0=;
        b=NJ7UbsQUKTtHhDBu4KKCJf7hD/Wx+zH/dGyqzdypRaJAXuYxBQ37pqlHfZMB2gukKo
         UN/xcXvNEVlQPSU1lDNWSAhYrFnvazKFHK4tTBkKYQHKQlHESJjhn1TafupfWCiIveAh
         8xM5cZeNKHN4L7fXLlrf6J7ijLk+uFNyY+V+QlLJlnZlykYva5ObePahDYiTQXNtIzPO
         /nCNw175+fpJfxMZhJDwW4/OixvgTVsUl47aYDt6aEAXXFeFmMhMZw175Pw8Oazu7mZL
         iRZoUw66ULrho+9xicYucBxTqsGeT8zvt+ahH4SVNVFbzrPFHzTwD+ZUnoJiKD+v2n3A
         Z8ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797965383; x=1798570183;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/aLRHH1sbDw1Z7YEAhtlXLhPO8/9x5Nv+Es7YQPyUy0=;
        b=kQZ+08OwTUxs/i2xIUIXEtNQLH5Jbh7v2TzsU0fWUYEhzrMzdOS79oDOvotb88cyHh
         Ql6KWm2uLW+Twrv9bg38uq6NtSfRiKThxuK4AzSz8mGn7dIpnieoVCILxS0U3cbYqJel
         fsQMksgXmK+oxDSHAFdrdPIm99eV5KZiuOUHd6wPnOClu4DoKWaeAQLnGEMmd6tVZoOb
         t2g3F2/OCkrvSmAEQe/5MhIpelbKDlRAF4EvBMMQMDQz8FO9sNHK+kP6+h4BYH2ZGGiV
         n6mwLQiI63eDAzK/eXh1Q/1ro+wNiGjy87UuCM5C1DCwLQbPShG3TfadmRzYgwjcrLvU
         t7rw==
X-Forwarded-Encrypted: i=1; AL+hErHbbKNOjhqa6FgVqhuMQ7NlnLQDnBWU8k/jTCkzcWLW8cgIFOC1Bc3B28Mbtt8GCcNQ5Y1XebcziCz03ms=@vger.kernel.org
X-Gm-Message-State: AB4q+uHH+xpUuY9i1L8BOEDP6PXI2t0vnUZv3+Swfwrz+bLdGVwy8VeV
	Iv6s+wVuayvB6vhkFKndlodbnlSB7zgXkxBBQ1fFe73bBpHAl7No1UED
X-Gm-Gg: AZFdTZfONicn5nQ0G7nH+m7DUFplpWbpMarn6rXfJ3y24+JDzo6ViaEQouGMC64ujk3
	v3DFGRhXBg7DGg5RUOwzI63trIqDJrTGoBmyuyRkih74UprCI+da+XEbjqkZxMVL4xbaYchytMc
	svjeizLOI5nbujmZ6s17UdYvzuVm/qQjytiGm3ULVutn/IXOu/Lsanim45kl4aXZy50Idhooted
	buKFZL14zLxewtzweuseOpg49TAdS5MLOng8OwqEc96r1ye2eWJ5FyZfU+zwFSoOgWXe72rfh+0
	ehJIkcAmKibILNoeBG8RwaPUowkwnDgsOaaWACCa+YcetrNRL0YGbgwHQmMMlLK+pmFuqSVN/Fc
	ruBba2OcTA4/k1hiz3R+rJUiZFDYb0uG+oX7Q/ZCaFV5OfsiZPDL165PmzyEtA2hh/l+l/0+grr
	rkAODrTt2oFZrc253CWDpLgV80LxDlJDkLrgkqf18oFXjQAnYJQ1RSDdMzg8+cOi0Ypj7z6OFOt
	rqydw4Un9I2UwcrGAmwhU8jzDY6XI6fU5/kKeQo/j0MpXxKrcbn2zlv+SSL0KWKCDvNNFctWJL4
	M1Z2nqnwVrUzFqG927zw83D/XGvVsgeo5ixoevoQ6BHScHLWao3UBqsQmTUKYm/TvBZ77xY4vas
	3EcoP1cqee/3N1ntT+fsUqY7H+t84RKHJ3/y4Pe3wbC798L6mhYoRnaXqyryaxC1cTYgikHPO0N
	pO/i/KGHcOVKxcs0cM1g1wnQSZAfG5tBGp5w==
X-Received: by 2002:a05:600d:11:b0:4bd:8192:6e4c with SMTP id 5b1f17b1804b1-4bdcf8976abmr46995605e9.13.1797965383184;
        Tue, 22 Dec 2026 10:49:43 -0800 (PST)
Received: from kali (adsl-218.176.58.241.tellas.gr. [176.58.241.218])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb734a072sm236573835e9.8.2026.12.22.10.49.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:49:42 -0800 (PST)
From: Lefteris Koutrakis <lefteris.koutrakis@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org
Cc: Rosen Penev <rosenp@gmail.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Lefteris Koutrakis <lefteris.koutrakis@gmail.com>
Subject: [PATCH] usb: fsl-mph-dr-of: don't fail probe without a vbus-supply
Date: Tue, 22 Dec 2026 13:49:37 -0500
Message-ID: <20261222184937.70785-1-lefteris.koutrakis@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Since commit babf965320a6 ("usb: fsl-mph-dr-of: add regulator support")
the probe calls devm_regulator_get_enable_optional() and gives up on any
error. That function returns -ENODEV when the device tree has no
vbus-supply, and none of the PowerPC device trees in the kernel have
one. So with CONFIG_REGULATOR=y, USB stops working on these boards:

  fsl-usb2-mph-dr ffe22000.usb: error -ENODEV: failed to get vbus regulator

Use devm_regulator_get_enable() instead. Without a vbus-supply it just
gets a dummy regulator and the probe carries on as before. Boards that
do have one still get it enabled.

I ran into this on a WatchGuard Firebox T30 running OpenWrt, which
carries the same regulator patch on 6.18. This change fixed USB there.

Fixes: babf965320a6 ("usb: fsl-mph-dr-of: add regulator support")
Cc: stable@vger.kernel.org
Suggested-by: Rosen Penev <rosenp@gmail.com>
Signed-off-by: Lefteris Koutrakis <lefteris.koutrakis@gmail.com>
---
 drivers/usb/host/fsl-mph-dr-of.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/host/fsl-mph-dr-of.c b/drivers/usb/host/fsl-mph-dr-of.c
index 7d46586e2e21..f2bfbcde1881 100644
--- a/drivers/usb/host/fsl-mph-dr-of.c
+++ b/drivers/usb/host/fsl-mph-dr-of.c
@@ -247,7 +247,7 @@ static int fsl_usb2_mph_dr_of_probe(struct platform_device *ofdev)
 		}
 	}
 
-	err = devm_regulator_get_enable_optional(&ofdev->dev, "vbus");
+	err = devm_regulator_get_enable(&ofdev->dev, "vbus");
 	if (err)
 		return dev_err_probe(&ofdev->dev, err, "failed to get vbus regulator\n");
 
-- 
2.53.0

