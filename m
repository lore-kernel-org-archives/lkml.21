Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798208121;
	b=aRIW5PcCz0JAhcw2/XCyPO3Apyf23z0e3Dcbnn9oiCG1oeKsBpS34LeHr7UO6WYMakQN
	 jlU+d6hDrbMFKJbNmJyBM/jsKVaB50j+V62OV31wcHOxqZbJ/BTHmKAnLeRpfzskuYpDA
	 1A/+n15fPqkpMTnm1GRu4HZS/JmqsE5eSfS+KtthRpR4ngZKD1kQQZ5SE/Bumu4bJExFH
	 XLCIRhx5TkUmfBeUdJALkbkveHC0IBXa0SO0JyHRV0UZd+T69BTpTD4m0uF8hk8+Hhw0q
	 7sQ4qKXUwPIQTVTh63McC9iN+bVhC+uk38hdq7B2d89CO8su63wmWQPOTXs0JCPL12w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798208121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DRq8R9dAjcPo91tznbPTyt84IlkVIpuQYbY+bpr+r+E=;
	b=BxyyIQ72X3MrLG58QO44ETR/H9s4JBqzK0YpSvNwtmDJLSm0XTBEeoZDo3l3bPtNJpdE
	 Wxm66dFmqFbV3RnIL4r/o6uU8zXekC2i5wsN9qdNKavEUTwIPQs6REx5SIoEiZtsDYJBm
	 rko73NYxS91Oc9As4Nnf0M3nxqIaghwDALLSf/6ezDcSxrHGaclm5tLZhn39rdQbDWBx7
	 l5tvzH23VJnpYPBfUDFjWX1WcqdU2j26+vOIHMmmLM4UvwD2M2OsoPS5trHCNO9lfx8Ot
	 5+9QeWSnk9SEQdzP0Of1J2fztD721MXEwNlaMzanKl2VTXv/I0fudSSol2QW2VE9JJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="YxXhY/+4";
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D6B4606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 14:15:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D6B4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=YxXhY/+4
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-926613a5cf9so4522216d6.2
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 06:15:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1798208119; x=1798812919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DRq8R9dAjcPo91tznbPTyt84IlkVIpuQYbY+bpr+r+E=;
        b=YxXhY/+4o2L1zfnMu76L3O4DgkZd0Cn7AXVRAu2oMHmI6wc0mhfA86FxyBTC6zgq+8
         MvUQR9xWdIkZ0bq37mbHjxhV4Rjl9+zZNl1vAOMhKQDjo3vzWsga+1H4T2ObRhpsx/iH
         wtm9bQE/lBO3esPWP6Wpiawv3X4KRT9d4TJntq8+Ny2LR4JPU83V3eD2HZEvo45bdOj9
         2AlXBnNZZWvZqyv8bNqiK5zcmxeVSZsEQC2128ns/mfVZ3mi0gNvAJU2ptoc2sr0W8mN
         Zf41g2LcgBZdOdkmuT8BwONgTVo6RlF9X//DWmgYOHEStpbomPRS0q9ZqStSWk7yWscp
         IJAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798208119; x=1798812919;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DRq8R9dAjcPo91tznbPTyt84IlkVIpuQYbY+bpr+r+E=;
        b=K3q7rFeoxBCw7l/Zuwnsb/jiWoUbzx81u7DzlLid7TmSqPSHINjrbkyJdNacZFnOvD
         lEGl6VhdQSPvXcBt98umZIASw26WwCsbkt4z1qL4a9yLqTjKCip6lKI/ucmn5kDmOkp0
         uXOYMe7Om6Nn8wSeMYVa24OhT+0FVrQO1R1be3SXmuHVCWSTQ4clEMdcyX9qvi6PX4r4
         W6ip6I+bhjAJpNA6uJBrfIxH7xLtL+iydG3jhwERKf/VUXZzsWUPvKMuKfl5pJZJSSxf
         wwGrH2XX5lttQ9YsiKz76XGcP++1nM6mCdsQKJb4d7krdwShax1WxY5Bt3q3V/E7KGQe
         t/OQ==
X-Forwarded-Encrypted: i=1; AL+hErGR9ZtmXMuqpynHrVfokHh0dmSCWOTpu3G/rIkyWeH5WPbyyt+E/kDdRumejETGWwpDF8uQcsEfcce3Slk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjNEHLdCEX9XyRLdfe9+pGsXJUTqo7YBPE9b84sWWAwUXhJcwp
	l9GK9fxoEM7qj/dc7ZTV7rs68m7yaMkjTVLhjd9eJ4ayiAs5mNxUcTFKXOx+agbzDJA=
X-Gm-Gg: AZFdTZdUdPRoOfmg3S7V69n6P55q/QcQktUWmQq/4E1zyeq4hUEsPPuUFTha+tBL+zX
	hSgqT3h5yXVp7bvH6FTjZYojzmrQrBjQHazybMdtlgrCnQ7zgGil6ONgJ8RIWYUZrYPMFPHbJFY
	/BV6H2sY/0QvYst1KaKN2Rzc9Hw3axHiwENjUNT+YIhnlq3CR/PnMmoT/ClGWBYZOP1uTGSG/df
	mRO7SgkUbe0u3GuQfk98N1h1MpvpUn9ECXanGuadNmNGf+Dp6A/VKyvZvuu0j7x61HkQz6b380r
	uo/VWr9nMJjPpjrYVyV1bV+9yEaqBAdN9ZVTq6Ct16q7f3M7ZCYq7BAWCKGCvVGlKpwSgTAQGNu
	UGKpE+BiVXvoiJbr1AMKhn6SCAjmoVQfK/SzSrzdLAw4vPO8G//DEpQNJHxg3xfD8FeadzYgGVA
	PPXdJORDuDGp/Q8N2I7x4fV056gXMs6BJfuXQF/x3/vWbUfNpzJNeucftJoJixtcdqX1BWuELPR
	3JYO1BF0ZTH06gKUVgCOzM2/dSvQ11krS5n+XKe5gADgJJRt0IYICR2tjqTKEM7bedtlnxAK6Mm
	prsaKyB72XKMXwrfGNThDw3R/ooYtVeI939/K1hHSpZ4hlqP
X-Received: by 2002:a05:6214:c27:b0:924:3044:757e with SMTP id 6a1803df08f44-9249fc330fdmr203302266d6.5.1798208119041;
        Fri, 25 Dec 2026 06:15:19 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::9])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-926608ba563sm27158566d6.11.2026.12.25.06.15.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 06:15:18 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Val Packett <val@packett.cool>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	linux-phy@lists.infradead.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] phy: qcom: qmp-combo: fix DP-only orientation flip timeout and pipe_clk warning
Date: Fri, 25 Dec 2026 09:15:05 -0500
Message-ID: <20261225141507.27527-1-lnicoara@thinkoid.org>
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

Flipping a Type-C cable 180 degrees after a 4-lane DisplayPort session
on Snapdragon X1E80100 (Dell XPS 13 9345) reproducibly triggers a PHY
initialization timeout followed by clk_core_disable() and
clk_core_unprepare() warnings on gcc_usb3_sec_phy_pipe_clk:

1. qmp_combo_typec_switch_set() runs before qmp_combo_typec_mux_set()
   while qmp->qmpphy_mode is still QMPPHY_MODE_DP_ONLY, and
   unconditionally calls qmp_combo_usb_power_on(), which always times
   out polling PHYSTATUS on a DP-only PHY.
2. On timeout, qmp_combo_usb_power_on()'s stale err_disable_pipe_clk
   path disables and unprepares qmp->pipe_clk (which now belongs to
   qmp_combo_com_init() since f546912bcac6), causing the subsequent
   qmp_combo_com_exit() to double-disable it.

Patch 1 removes the stale pipe_clk disable in qmp_combo_usb_power_on().
Patch 2 reuses qmp_combo_reconfigure_phy() in
qmp_combo_typec_switch_set() so orientation flips honor
QMPPHY_MODE_DP_ONLY.

Tested on v7.4-rc5 on Dell XPS 13 9345 (X1E80100) across live
180-degree Type-C cable flips in both directions (reverse -> normal
and normal -> reverse) with a Dell U2720QM 4K60 DisplayPort monitor:
zero PHY initialization timeouts and zero gcc_usb3_sec_phy_pipe_clk
warnings. Build-tested at W=1 on linux-next.

Best,
Liviu

Liviu Nicoara (2):
  phy: qcom: qmp-combo: drop stale pipe_clk disable in
    qmp_combo_usb_power_on()
  phy: qcom: qmp-combo: reuse qmp_combo_reconfigure_phy() in
    typec_switch_set()

 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 21 +++------------------
 1 file changed, 3 insertions(+), 18 deletions(-)

-- 
2.56.1

