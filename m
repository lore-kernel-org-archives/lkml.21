Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798217664;
	b=44hKKycudygQ+IzqefG2027gzz/CY3J77E8P7rYb2DYRyeoKIJVSAdbCr9HIyl9bx89R
	 HnqMTd/5eqgra5rEsSPit7ZdktitpxE/GNRthbVSSmU6YUB+UaZRHnRmIKP3njaqlavPU
	 JIma0063drXvBM/k7StgHdie0y9ed/RrP3ltSof7j4NfOsdXJNMpy86ldvPSVDDRQGyGc
	 269B6BGlWGTQnIHE8uaFvGZ1yxlLm9Mss0Z2ATyQmMImxls/ka0SZ0XtWyktigazoUe04
	 mMLayoVjiYtREoBcuugTipk1qBR+lNm1LaD+N3csk+l6jqQSSyXCEcK2D99EnqswONg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798217664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ewkUC6g5sd+nQioZ3O1NwnwL/QDPCaQYUBBsJJZF/RQ=;
	b=KxleZY3v2w/8M6f0npHdzJulE6G/tn5nuEEqvOaadcBVpvNvsLk7hC5ns3DaBz7cjdPA
	 HakNToq7Ibr/QsYzL9c1SKMgQ2T1DeMDMsc+d9DAKtHGIhjOkxPAt4gSyB+Ab44sS9FNK
	 4zQtd90TVsS6F+bXrwNk4LuJVXKHeyQEy80F/o9ePu3c64r1fcg/2DdgPcnnD+tLjEgG1
	 xo9JfNnbN6N6rUYcsqJeTPr6+gj9Gr3Nursl7Nz0UBuuCeixV8LrvXz+Dw0wAH9Jzcm6e
	 6XKjn/yyczDg6ywWv2FD1dPu4Cr7wF0nYn91NTzEMqffkYQUc2M+ZiHwbSjVhXg+PFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=J6v9vvhH;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 179DF606A322
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 16:54:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 179DF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=J6v9vvhH
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-56026665960so54349191cf.2
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 08:54:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1798217663; x=1798822463; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ewkUC6g5sd+nQioZ3O1NwnwL/QDPCaQYUBBsJJZF/RQ=;
        b=J6v9vvhHzl1eIG6MEJGlwp58wfjAZfjjNUEYX0bG56CCNqulHKg6pYL50a/5/JG7nh
         L4BnFqjqButnANbQGMYyk/GCslqnaI30fqgof3oj4ZfnxsNgVYiOkdsgW8ErdjlhC+rI
         xu0AJFwtCaLH9T4ZgInJbTCIY2AjcBZWg1cvunk5SEgeyYkNtUe6Q6hWxx1wKIIpxEzb
         HcKlzSJGNrK121In8GKk7O+U9pJIOQPP1NT2j23X8YduAUs+Z9E7HbdjXobDXN/4B4WN
         BbUOTBS8biRy49Xt6Wk2QG5tt/OfdSNCA+Fru3Jb9BLLf1yJ3SCYm7KbK00F4rkm/98W
         cNpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798217663; x=1798822463;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ewkUC6g5sd+nQioZ3O1NwnwL/QDPCaQYUBBsJJZF/RQ=;
        b=XCnkPJnmSsD0qdCYz55X8XeRVFIbHQkieCL1Ydzr0XipLf+zZ4W3QwQOaBjMs72p42
         +7QV32HO56RwVpwORok20YoyDSbq6UuyM3sRRqXfScu0WGJvkY0dkL4a25rdQb/SkFtv
         Hu5ZH3iMC3qegClU/HMqvQ/PGnctBWlkGqBxVNh4lbl4q5zzAG53bon+16pnLPGxpZBh
         tjveB7izLnqLA1PQfxtjtZZeEYRTDt+mTs9xH1tyW+TyOslaiObH9LC9tM4j6bnpQRM9
         k5Id8ZwcnV8cp6gwlIOqVjZL4I1KdWngajw1NV0Bu3Fc9QD2sC8EDf1xeQMvEpwm0q2t
         UNgw==
X-Forwarded-Encrypted: i=1; AL+hErEnjS0GbDfr6DMNHKCdDYQpZP4IQ2mwqeKoWPL75B6eN6zgta4o3qpEaZTzYTl4mPDWTq3FtvUmGZC9ETw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLfT+CjxQqRJ+8QT6lPYKLQp6NwKEBuECnp7GRf4BKTYSha7y4
	QtBfeoX/tcbsHnb2ktFk5c3AWCAgcP2aucsBkY/A98WRNwo1JCwCTQZ633WvJyje4EE=
X-Gm-Gg: AZFdTZdM7nIWGAnd15KhOOhvslXTbanmBM7+gUeso4+3GSHGe4iCmb+tg5WPPMSw0D3
	oVD7ZKb47pe3jPD7UdXxchZtuUWiLQo6fM90ImxBMpGvH+mpjZ79ODydHF+685kjYq+H+VTTgZI
	Ba5+wVcsMCtGR5icwdld+B0TYQciDuurmpCyzIRlAU/KfMxYMYNqNNz28NpvVWSBu0YKyHeQzvJ
	5ltwMTjxsiNQxW9BCO3vhvAqxqRSiibDGubh7ZEVyIDAF4UQAjFs3ArO2/bKaHpf4tQ8bBNP7fS
	OyCQLc5c0e357jeV0zq0gsfDAzMJmVJtn8uGw/1TM2BCbzRF5Cba4y1SHJp4Z2QaawKaCAgrd0V
	oCw8MZp8g1kgcedyefaXtbxJZSfuWPBGxZ+8C/uOSdYzeUWiZyZC188c3U6hYIP2n1Y7wbr6Rj7
	DLueyL2w1cFETaoyifgV1Q+HoZOV1uTzg2IzkIzk5Va836QEFk1qvPAEQegI13OZ3aC42i2GBS3
	C/GoWfCFZ/pFrk/oTA3MQYnzlNJP/eVVyNYuHCZ9lkJFCz/nqxUgygou2zclJvFApdxQ40q4ov5
	64DL/X8RvfU+3Jl8Wg9mnrkCoko=
X-Received: by 2002:ac8:5a43:0:b0:560:2e99:1d92 with SMTP id d75a77b69052e-5608f42f2bemr221489581cf.1.1798217663013;
        Fri, 25 Dec 2026 08:54:23 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::9])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a4cfcdbsm168273171cf.2.2026.12.25.08.54.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 08:54:22 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	linux-phy@lists.infradead.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] phy: qcom: qmp-combo: read DP_TUNNELING_CLOCK_GEN_EN from DP_COM_PHY_MODE_CTRL
Date: Fri, 25 Dec 2026 11:54:17 -0500
Message-ID: <20261225165417.14840-1-lnicoara@thinkoid.org>
X-Mailer: git-send-email 2.56.1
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

DP_TUNNELING_CLOCK_GEN_EN (BIT(3)) is a bit of
QPHY_V3_DP_COM_PHY_MODE_CTRL, not QPHY_V3_DP_COM_RESET_OVRD_CTRL (where
BIT(3) is SW_USB3PHY_RESET_MUX).

Read QPHY_V3_DP_COM_PHY_MODE_CTRL when checking for an active DP tunnel
in qmp_combo_com_init().

Fixes: 89563a152973 ("phy: qualcomm: qmp-combo: Add preliminary USB4 support")
Assisted-by: LLM
Signed-off-by: Liviu Nicoara <lnicoara@thinkoid.org>
---
Apologies for sending a compile-tested-only patch -- I do not have a
USB4 host-router setup here (nor is there an upstream QMP_USB43DP_USB4_PHY
consumer in next/master yet to exercise QMPPHY_MODE_USB4), and I only
spotted this by inspection while chasing an unrelated Type-C mode-switch
issue.  Since the register mismatch is clear from the bit definitions, I
figured it was better to send the one-liner than sit on it; please feel
free to drop or fold it if it is already fixed in an out-of-tree USB4
branch.

While looking at the same QMPPHY_MODE_USB4 block, two other things caught
my eye that I deliberately left alone without hardware to test:
1. Both the pcs_aon clamp write and this DP_COM read happen before
   regulator_bulk_enable() / clk_bulk_prepare_enable() in
   qmp_combo_com_init().
2. When DP_TUNNELING_CLOCK_GEN_EN is set, clearing SW_DPPHY_RESET_MUX
   leaves SW_DPPHY_RESET set (hardware-controlled rather than held out
   of reset), and the subsequent writel(USB4_MODE, ...) overwrites
   DP_TUNNELING_CLOCK_GEN_EN.

 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index cd3b30b99335..25020d853a6e 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -4113,7 +4113,7 @@ static int qmp_combo_com_init(struct qmp_combo *qmp, bool force)
 		qphy_setbits(pcs_aon, cfg->regs[QPHY_PCS_USB4_CLAMP_ENABLE], CLAMP_EN);
 
 		/* Do not disturb the DP PLL in case there's an active DP tunnel */
-		if (readl(com + QPHY_V3_DP_COM_RESET_OVRD_CTRL) & DP_TUNNELING_CLOCK_GEN_EN)
+		if (readl(com + QPHY_V3_DP_COM_PHY_MODE_CTRL) & DP_TUNNELING_CLOCK_GEN_EN)
 			dp_reset_val &= ~SW_DPPHY_RESET_MUX;
 	}
 
-- 
2.56.1
