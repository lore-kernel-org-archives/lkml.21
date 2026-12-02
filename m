Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796255213;
	b=K/jXhck9Nq9sRLkPzXeLc6wsD9PAvosI3TjP8P5pwXYAY4LvGKghKdF3CRTY6x6Cj3xz
	 BHzaz6Fnbi2S25crm2Vl/hX5rTgTPkeDk6eJSiAdkDkWyfKBdQ79GDm6zLG0haRnue2eg
	 BtJ9pxBQIWjQt+WYMIgFnWGDcaFj5zV2E96weLkwr97MD+TdK2isSuGhiVCyW6fTsiihq
	 uqP4DwbCSeQWL+c0F9/pE/v3aqhJ2GlQmHI47XRX4utLfApSQL1Dry2zj0ebEXPtm8akk
	 ft7/OVFBx1bEx2G4n/3XG/IdEmxfqAm91Jr1wOlvEJSodFycjpE/nBPErtKbXLbgTww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796255213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K+81Uiocp4dxkgsx2JTIwt2UK6FDgoo8FjodVxd3QpA=;
	b=3nOEChRjmIYnbmF+fjzxbjyFFxVWW2hWDp/rvp26bLgcmhGaocV6KCZwy4nBKcEWLxUo
	 5VswKbbU41zefGuKyRuKagfO+IIzDCXPJVq7ds+Kqwnb3SXQCye3ixKZ5zhTwbrIm3sAo
	 L1ziFRlmmecXcuRc9dKIbHjZydih2XJ9ie7aJXhHuSrelJu3vLyILfuBVMPnY33yX3WNd
	 lLZNaF5F3lS8Q+mklx5D8CquXvIaJKxGO7llXArkzWoBNxIpNveYKnawi0znXVcisUBWv
	 JldUuCBTGjNCMhWa9NaBX1BNdn5hhaEwgqm/fKdS/JQtDsbe4FVipj8qBLg/TB5R2ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=txG1n0sK;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56DE8606A338
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 23:46:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56DE8606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=txG1n0sK
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so105644685e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 15:46:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796255212; x=1796860012; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K+81Uiocp4dxkgsx2JTIwt2UK6FDgoo8FjodVxd3QpA=;
        b=txG1n0sKjnA3oyandcL2srd49hXxxDlfa45ANstCtYMvW8yFFYTXJKEWa3QdBnS7jh
         p2NOMb0KpZ9oHLbG7z1Eou1wcWnpBoCeM4k96moCxOiLiiLZfGRD62cLlOyar9OMtf1k
         zxFtdDKpBbqzGS1rDTlfhgLVIfh6351ajbp+zZH64rQ7UeTSyKehWf4c2EV3USgqrsO1
         QSCvcLOqG1F9ZQOk9xtoEuQmn8hNFjjRBtyrzpQG0ZBBnboSJOtXyWS7vI0Ksg4qSpVA
         qL3dVq/NwAme31z1VuKiYj2JZKWZWMLHbdyrXajgS81Q/qYlowDJkl93PKRIRF/sFWhf
         pz9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796255212; x=1796860012;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K+81Uiocp4dxkgsx2JTIwt2UK6FDgoo8FjodVxd3QpA=;
        b=PXhoBCJlpPoGqKYYWxNqQxUm3d743u5yDZNU1127zu6ahPf1gkvQa2AWrEtKjcC8zS
         XvLd9b1VHefRkjws+nV1lSfhnXjwcpKI7X5zHnulpVbO6RKtmrbu9ccffi6K9je14R3l
         jwgylZgs2i0j+/VutV0PCkJUSWzCnwTfh9KI66QDiOWPrSJoki8O254YAIMdh+rLOaM4
         Sp9pvgjdymFlDSKntB6E+b8bhtsE8JStmYSe3CAYbmi1Lz2P2iXE0ca19acERbAeYH/M
         FqyffQa8phbG7TapG93pr8kAmS9rJoRbBCInmGDMA6xUPo1wiOBE3poKEcRLsEoYGE1T
         IBRw==
X-Forwarded-Encrypted: i=1; AL+hErGrMATY7IBd63HTXpix789FEXbNpvLJs4+eb5htOgSuMKQ9YrIu+o3CwnylMh6QA6BLhkBhTdFeLS1j7E4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/cvwXcMMLUmbfHsQsnRXPCjG9h9/YJ4M0KQ10xwQivdCRNBTO+
	dklOyhWWzKvo00TyHCZy+45y5s+2HrhJwskL4Ih6Bq3TAocHXlWPVoQ=
X-Gm-Gg: AZFdTZepFBInEu9TT+3ywTy0h6b3S0F2uYplMQjxAr/3KAbjUQAoTTtq095gFJo+Z0y
	6RMcFfNTBJmLtJPLxKxOr/pB2vqzF3Es21ULlKWJQmPcWwcn8C7jaFkPsGiMM2X8Hl32gndSSqc
	8LbXSqgAJX/nd8ML28A9FSHl0zsF/1Pxt5LoLiG42PJ0va+HZKGofHhg4KkmZMYXxkTIzLtWhk4
	gBp3ScyBRmkZYxt8jjDTVSrQRKRSSQBX909rd22aUHJHRSIpIB+zgstnvtZKTDQ/gL6jnRvnE/m
	v6Y1xFCCFMfBl+o+99ExCsK0DA2bUAVAnto0sWAjFvzhKidY4KlRlQyXsZsyCi7AUPXuC3nrsb2
	3CoLrC4AzsypwoSrGHBX3msFKnbXhkoEFdEbgV4xdydzjZVm6VcF5OfWlntVfsyRfmkFTCPuEZn
	mXe5/MkevRCXqfATu9fJxLZalHgR94VHQFLA4h4NhydO4txG7RxsmLlDDycWdN/1MszCFqkNtu1
	j8IVnZ6qpkhL1QCSN2M3MkfkfNDCMYqZO2gwZ01aJqw4NXOHA9TNOVHH/pAaoREpuo2xWPsPZe5
	RMU6eD18NZRJrjYJ6ntxyVuR8uaOZPaGloLgpn3+f3sZtKHllaCAyA8Od4gAeGxiMjfLJq1+SNn
	6KYO71sS0GTTo6BE=
X-Received: by 2002:a05:600c:a087:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bb887fe887mr821557025e9.8.1796255211565;
        Wed, 02 Dec 2026 15:46:51 -0800 (PST)
Received: from localhost.localdomain ([193.207.72.118])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cedd6e042asm1627649f8f.41.2026.12.02.15.46.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:46:51 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
	Xiangxu Yin <xiangxu.yin@oss.qualcomm.com>,
	Dale Whinham <daleyo@gmail.com>,
	Stephen Boyd <swboyd@chromium.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v3 02/11] drm/msm/dp: reset cached link_info before reading DPCD capabilities
Date: Thu,  3 Dec 2026 00:46:31 +0100
Message-Id: <20261202234640.9379-3-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261202234640.9379-1-gianfranco.mariotti94@gmail.com>
References: <20261202234640.9379-1-gianfranco.mariotti94@gmail.com>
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

Commit ed100aa239be ("drm/msm/dp: Enable support for eDP v1.4+ link
rates table") guarded the drm_dp_max_link_rate() fallback in
msm_dp_panel_read_dpcd() behind if (!link_info->rate) so eDP v1.4+
SUPPORTED_LINK_RATES entries take precedence when present.

However, link_info is not cleared across hotplug cycles. Once a monitor
has been connected and link_info->rate is non-zero, unplugging it and
connecting a different DisplayPort sink skips the fallback and reuses
stale rate, use_rate_set, and capability flags from the previous sink.

Zero out link_info before parsing DPCD capabilities.

Fixes: ed100aa239be ("drm/msm/dp: Enable support for eDP v1.4+ link rates table")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_panel.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_panel.c b/drivers/gpu/drm/msm/dp/dp_panel.c
index d3468b73fdc3..e633afdf2b47 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.c
+++ b/drivers/gpu/drm/msm/dp/dp_panel.c
@@ -195,6 +195,7 @@ static int msm_dp_panel_read_dpcd(struct msm_dp_panel *msm_dp_panel)
 
 	msm_dp_panel->vsc_sdp_supported = drm_dp_vsc_sdp_supported(panel->aux, dpcd);
 	link_info = &msm_dp_panel->link_info;
+	memset(link_info, 0, sizeof(*link_info));
 	link_info->revision = dpcd[DP_DPCD_REV];
 	major = (link_info->revision >> 4) & 0x0f;
 	minor = link_info->revision & 0x0f;
-- 
2.25.1

