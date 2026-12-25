Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798208125;
	b=PxZKv7oQbj5Dw93mPIHfM1WciDx8rV2qJoM3fMtGjEw+T3EWcAO0DsdPOWEFvwirCgMD
	 LhVSUxiyFHlGzXuUP2HV0Eo9oAb42nhewE3oxiq6UZdUXvXXLRzezA56RO6R/81qlnKNV
	 Qp7f2OWl7S+aYYO35dB+dTTBrs30NuTeCGM+9+fL5cNeUiss0JYVoEyii0xjX9AS4r3aL
	 GV79X3Ici6EOQrbysY4JA1yv8u7391/eLA3qGJX+9tHpTX6AnH2JKD7XsB5XoOzRpjIco
	 550A0kVRzRsFwI62lpOh/QzKZ8Bh3IhK5iv/YCD21nvCspSEXj6TI81Czs5Y/V333mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798208125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9CAf0yTyCq7FTuGY4TPLMuB86QtDvUYM/M/VRNLQAoQ=;
	b=jCZuHu1uExeLBIls1HifPx3muHmgLXqfv+lpeTIyPbummEY041mXyOC9f4+EYCOdpoWj
	 lGLhQraTJTUmQgYv4ydXOXcpGz8q1CL0zKKyveKhtQrbm68yCnNt6guJu32vWE9V76X4K
	 Z5QP8p6Eb+oiMnK1PdCoxXO9MOeIvrDXU016iDWBlnKreBaY2adXM0NzYT0v0AecTcvya
	 6Cm8pJrt8hcuon1DGpKgbfZHKupcgUWf8BeonwJNeY7pnoAKZGyok5xrtn0wc+43ZG9Gp
	 KDWpoNfIp4cCmJrOSHpsFCbZEHR3Zg0skXmRO2BeGY/kVYU7YYJf9GxVVHTPDfh6Ieg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XVWWOKRq;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39F70606A681
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 14:15:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39F70606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XVWWOKRq
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-9264e81898bso36235956d6.3
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 06:15:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1798208124; x=1798812924; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9CAf0yTyCq7FTuGY4TPLMuB86QtDvUYM/M/VRNLQAoQ=;
        b=XVWWOKRqF4wU26jEoXxGy9FcGEvreyxSWRAMkNU1NhwTH1R47lv9d/C+rY7qmsAPYE
         VFIC8o/9ZBM3Ol6LQKY4qgOTv8oZx6s+Timpw2De364avWuxS7PSc+1YdAPb9tW4TM4T
         JrJcBF293MUlEoaOW6PhwW/08ZSrGz8w+eJedkv+xtR8VxwUj1Nrlw6xHLxl8fennwb5
         EmmoYeJxSe9hw/bjOJuWieYppQ8Cfdqgz9MyjvCl0Zk1SCQ/WptyE2S6ihfzXO9XSUMb
         EUnDVXY3C4wfmQEqdsg0ceKRsGTy29b2FAgCVicKzkEp6P5DDuhnckztdYOQ5qWPK6yh
         6meA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798208124; x=1798812924;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9CAf0yTyCq7FTuGY4TPLMuB86QtDvUYM/M/VRNLQAoQ=;
        b=Aww//OERU6ewTW12TfjAxmHuL4VmKNv3LhcohZPR9HhoU5SslKua3I2ZTLh2KxA3JC
         knFHv+FsMHM3Da8CYlgi9cfYM9ZB8tEsB+urkJAKwSldHmpUthA4FZfU5CBXj1a0MhsL
         fmW2l/N9zgcRyApJ9J7gKploKTPr9o2VLp048NS9LojGR8T74lw5QLNVk920qdvIYop0
         WlRd8uCc5slhCS01Y95unx8S0LFNH1xutSn/5lDHR0up76pNDbOeAB3nFnoS7usk5U2s
         2yFJQC9PwT1Qe/2mcpI/9yYvMIO6kAJSKXq6VJfkxqa5ICtWvfpIo7KoD44os7CN0P7G
         TnIw==
X-Forwarded-Encrypted: i=1; AL+hErGlW1YuJ8u5HelWHyX0AvleYSs/gOcVoGKf3Pdk7ClV1nn3hpsuhdj+bF3uYMgGhlwFp8dS9ggPiYuajnY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzfvhrm5uW9pgnuOVAbyUbDN1QBLuIeAztN61zVM7DsT1zNpbS
	2YPDcYPz6gMUqm+eBp+bpQZCs1TkeKcour2RhT+oIhIRzOKpVv5fO/RG9duyZwpTKnnpKY08pPj
	DRd5GWiBa+sY9
X-Gm-Gg: AZFdTZd6FGz/Jg7lsCM/+tftPByb2kGwOkSBjFhNuJ6X51CCh2jvspbJfsg2H6Ucrkp
	cq5CHSLA45A9fM17LFu3HSuwcrr3a/UseJBIpoBtkOMKLtHzWHPYVvmAVUCa0KzoeG2gGJnPZwP
	hnXBix63eiVtcjpsPfxngiJBAfr93fJcZxTAmP5Af9B1UfEw9FwLvrSv4ZI4iv78vd3Sl+1it9m
	8IyoomnN3i3RoI1vQ4v2IxpB/58winVRMvq2Qj/NbuYzXaSiYiNcixXoQqM0VQV93CS4cTq6/43
	HQcaTje+gkDZ4jBCbK3FJ1e5xmISO93cxcebfUP/OCt4cJ0ez5R1QoPbwHt1JTnpDFbQ3qK7lPP
	BKOmySKge82uJuRSowTC3vUaOnZoB5vT/k4B90K1ShRZZdBpzuhLvBCuLH+bQDOBTCCzxDJziyY
	ch4zZbiCTxPfI4Ix4pZDH6EsS1GPGVL2Ma2NSNBYVqEb0gOE8eAjcu+06dKlIhR39PGtkDJopK9
	1sPNBQmSnI2JoJMPpbRpUd75UMlI5GcpJT3D1oksl6GDxFS5dTO11mwa1RuZl+jvlqnpWVD8uvw
	s3go+ygCRovgSrCQoZXoNyTJR2M=
X-Received: by 2002:a05:6214:5546:b0:921:dadc:90cf with SMTP id 6a1803df08f44-9249fcc1a0dmr204555876d6.13.1798208124179;
        Fri, 25 Dec 2026 06:15:24 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::9])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-926608ba563sm27158566d6.11.2026.12.25.06.15.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 06:15:24 -0800 (PST)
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
Subject: [PATCH 2/2] phy: qcom: qmp-combo: reuse qmp_combo_reconfigure_phy() in typec_switch_set()
Date: Fri, 25 Dec 2026 09:15:07 -0500
Message-ID: <20261225141507.27527-3-lnicoara@thinkoid.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261225141507.27527-1-lnicoara@thinkoid.org>
References: <20261225141507.27527-1-lnicoara@thinkoid.org>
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

qmp_combo_typec_switch_set() duplicates the teardown and re-init sequence
of qmp_combo_reconfigure_phy(), but unconditionally calls
qmp_combo_usb_power_on(qmp->usb_phy) whenever usb_init_count or
usb4_init_count is non-zero, without checking qmp->qmpphy_mode !=
QMPPHY_MODE_DP_ONLY.

When a Type-C cable is flipped 180 degrees after a 4-lane DisplayPort
session, qmp_combo_typec_switch_set() runs before
qmp_combo_typec_mux_set() while qmp->qmpphy_mode is still
QMPPHY_MODE_DP_ONLY. Calling qmp_combo_usb_power_on() on a DP-only PHY
always times out polling PHYSTATUS ("phy initialization timed-out").

Reuse qmp_combo_reconfigure_phy(qmp, qmp->qmpphy_mode) in
qmp_combo_typec_switch_set() so orientation changes follow the same
DP-only and DP power-down handling as mode switches.

Fixes: 896277138c13 ("phy: qcom: qmp-combo: register a typec mux to change the QMPPHY_MODE")
Assisted-by: LLM
Signed-off-by: Liviu Nicoara <lnicoara@thinkoid.org>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index d859557faca4..6f87f76e1a34 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -5075,7 +5075,6 @@ static int qmp_combo_typec_switch_set(struct typec_switch_dev *sw,
 				      enum typec_orientation orientation)
 {
 	struct qmp_combo *qmp = typec_switch_get_drvdata(sw);
-	const struct qmp_phy_cfg *cfg = qmp->cfg;
 
 	if (qmp->qmpphy_mode == QMPPHY_MODE_USB4) {
 		/* QMPPHY has no orientation handling in USB4 mode, don't cache the setting */
@@ -5089,17 +5088,8 @@ static int qmp_combo_typec_switch_set(struct typec_switch_dev *sw,
 	guard(mutex)(&qmp->phy_mutex);
 	qmp->orientation = orientation;
 
-	if (qmp->init_count) {
-		if (qmp->usb_init_count || qmp->usb4_init_count)
-			qmp_combo_usb_power_off(qmp->usb_phy);
-		qmp_combo_com_exit(qmp, true);
-
-		qmp_combo_com_init(qmp, true);
-		if (qmp->usb_init_count || qmp->usb4_init_count)
-			qmp_combo_usb_power_on(qmp->usb_phy);
-		if (qmp->dp_init_count)
-			cfg->dp_aux_init(qmp);
-	}
+	if (qmp->init_count)
+		return qmp_combo_reconfigure_phy(qmp, qmp->qmpphy_mode);
 
 	return 0;
 }
-- 
2.56.1

