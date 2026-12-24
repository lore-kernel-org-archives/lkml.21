Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798156338;
	b=KY55HINk4sBWJuxudW5ZrSv683ZCPX98PAR4tFnXz/6hvF439F1/TyWAaaRJW+T1aNhz
	 BM0khDYKvrH55FKdMNhMjOoPc40qflmeP8oYNhztK7WAaTkQkEDP4Whgyj4Dsc2x9A6ZX
	 HGeYKd4NyMSzqBGVpjah5LLwvOUULDAp89IKZbfHkZcpz+F+rhqa6QX32kkUhLq/Eq5Yd
	 dYdRw/ZC4gVgHzhzVku65eM1dJRJpExRxv36j+UiuVlS4o3bXu2789iWfx8xbOs4J/x1H
	 W9zBTg2TqsmkDBvj7utdiyaYk1RcuG1SwbswXzHni2U8vW/M9RuDqYhPeUAToIhA2Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798156338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2FMRhbZcsTkEO5O5L+BzvYdQmdJ26BZ6MDsq4Jw5Kf0=;
	b=SGxaRHo+Dg5cvhU4ZEtIOigXPlnG+GfmXxvnzA2Ol4GLFI7pke1CrwTvXcq4ZvHWeV2j
	 3+TVdugNcxbH5H2j9J62q3ASsoRNEJeQGBjSLjf7vurdJAQckUBr15rGrwYOqwTjra7AY
	 rnpFSjHoU3SuVLOpjwMPWmnvAgI61GXUdg2DFSDSYvPqhWnFmlVLtqoUYET6EYMoHpVgf
	 35yYn/TlCIqBI+uWMrzyjGDjwVyXCBKZRTsSna81+5/fbxOeh+DTb3w7vFpUygvDmUmVL
	 2oEmJRXIuyZsgQEvAedic7qG74qyYQgdeP9I7S7SKrmWLkJ91TDmbRpiTeVbghDkveQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="ov/sSzDq";
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A11FD606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:52:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A11FD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ov/sSzDq
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-91f0274f88cso38021596d6.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 15:52:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1798156337; x=1798761137; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2FMRhbZcsTkEO5O5L+BzvYdQmdJ26BZ6MDsq4Jw5Kf0=;
        b=ov/sSzDqJuXc2xGCs824/8g+RQWDQAYzmHYy8HWsRmkmJhrJkF/fcZj8+Azqemhfju
         nSD/cKrjWznk4+RSsNrSU2IiNfDKoe2P5Plp8s+2/pPsnpSCct683hdX8FMHo5mm8gn7
         zQcytvY+hwDN5ZnGAsm+aacDbMezX3aOVN0am6VIWNTPC0M/W9YUVO99BnlYPvTw12JV
         LTAqDQWA8vlF8hYnWS+gFImapatyJSK76khHaxlzWj0UGcqVscPIexHHB5Q2AgCn7GmF
         /4m6JIX0DGuMu9sryGK7s5kYehu9rF9vdq64AorAIFtJ08fHm1nYzBqk4uWNZSfswaxu
         USEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798156337; x=1798761137;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2FMRhbZcsTkEO5O5L+BzvYdQmdJ26BZ6MDsq4Jw5Kf0=;
        b=vc5EfdXgWj7wIaFOU0s/g0iErqNsB8/W5uY6ezrSon6KCmWg23SuZeQ6IkV/beaxvk
         f+Si39uxbFClnglY2fkT8Vf9NzuH/jdDqgcDSWBudDnnJ0N9KysEdFuJzsjdnEnoxFLC
         jTBhuOV7Z5H1M0DzncXLAzBKy9RnbTEp4Dph5qPNQOh1DgSJtit2HGHkt4hbBFNaf2Le
         lmTPwoehUWAEw9xf5RORyNl/p4KMGLuEDBSkxOZTM5mnjjHSzoEJYMjz+OxCBvmYQcaI
         eGyH+hpKofZ8g77EifMR+y5bsBYJD0sj+UDL4Q6Csu56Ui7d0+zNwJh2jvcvpF38J0QA
         7UMA==
X-Forwarded-Encrypted: i=1; AL+hErGqybzCOx+zq/gdK3DxkwQ94F2fY2xmlmJP3w0DlhMlnsaibei+3ljIFj2fPqDIKDMvqqh3wHya2+lLG88=@vger.kernel.org
X-Gm-Message-State: AB4q+uGo8O/hD/6SsQ5mQP7C7P2A4c9bqkEeLGLkezzfzZlhVewP0edT
	ZkhffZcWyQmtlz6hhckMh18pMQ7f9DYbcSyujx9Zv8hcMve6gvYswarMISVI/4zSXbO3BYXsa/J
	uXVDTofyF6w==
X-Gm-Gg: AZFdTZd8N7mbMQYEbug16MZFVFmpfmT7xUz8jw7VBVUYGtEFqGg8VaL4i4IxuLN0AGB
	XkBx0w11GHdJnXF16v+XLMc4l1JJHlIa6di43OiIaodCx5q9SZF8jFWESldMBcxHRrXYMI2ZCSb
	IZrd/irvdafnJKrFBlnpNm/8vf5OyFHDC7acCtXHQxpse5xi9j9owic0IC9qe58IwhQfsaXriwm
	BJARO1RnzB7NEHcWdK7zn8WeLAla8v2xmOKnRe+f7GaylyZ9YXpnmTr0EBuKkKPCYI0lU7LOi8Y
	8/U26Q5HV7kUSCTP0T6yiMvqz0/n5teY6RRqig1Qv6swGOLQjWl7M9SPbkt6AAcgY3cn5dX2CYP
	60K8J6rqKlKYtQz95dGZ2TyjSzEHAVZDYoIzyoXUZTdKVfOaw3Ty6SwhxLJKs1rzNp6mfqZ64d3
	LeZdp4v5IMiWtc13OHYsAbIDZyw1VGuo4Acoqv0qLPWX1cHPMAdOpdp4CLXaLNIiIfyTuDFrcjE
	ijJ62SVFXncEWd4zU4IN3f8pT0qeb8/eNQPJzf+E/4YBN8gFkUei1PVWFZEc7REIem02zKSxQNw
	0nE8/tFL00R0c0xaaIXugQEhkA8=
X-Received: by 2002:a05:6214:4b0c:b0:924:975d:52d0 with SMTP id 6a1803df08f44-9249fcca468mr196603066d6.11.1798156336707;
        Thu, 24 Dec 2026 15:52:16 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::9])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247821802fsm139890546d6.9.2026.12.24.15.52.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:52:16 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
	Stephan Gerhold <stephan.gerhold@linaro.org>,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH] usb: typec: mux: ps883x: omit CONN_STATUS_1_DP_SINK_REQUESTED on DP Pin C/D/F
Date: Thu, 24 Dec 2026 18:52:10 -0500
Message-ID: <20261224235210.29073-1-lnicoara@thinkoid.org>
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

ps883x_set() currently sets CONN_STATUS_1_DP_SINK_REQUESTED (BIT(1)) in
REG_USB_PORT_CONN_STATUS_1 (writing 0x87 instead of 0x85) for DisplayPort
Pin Assignments C, D, and F.

On a Dell XPS 13 9345 (Snapdragon X1E80100) connected over Type-C to a
Dell U2720QM 4K60 monitor in 4-lane DisplayPort Alt Mode, live hot-replug
consistently fails when 0x87 is written: DP AUX EDID reads fail, LTTPR
link training fails (-6/-104), disp_cc_mdss_dptx1_link_clk gets stuck
off (-16), and the monitor's internal USB hub disconnects in a loop
until the monitor is power-cycled.

Omitting CONN_STATUS_1_DP_SINK_REQUESTED (writing 0x85) resolves the
failure completely: cold boot and repeated live hot-replugs across both
cable orientations attach cleanly at 3840x2160 with zero DP AUX, LTTPR,
clock, or vblank errors.

Sending as an RFC because I do not have access to the Parade PS8830
datasheet to verify whether BIT(1) is a UFP_D/sink-direction flag that
should never be set for DFP_D hosts, or whether other PS8830 boards or
docks depend on it.

Fixes: 257a087c8b52 ("usb: typec: Add support for Parade PS8830 Type-C Retimer")
Assisted-by: LLM
Signed-off-by: Liviu Nicoara <lnicoara@thinkoid.org>
---

Notes:
    Tested on v7.4-rc5 on Dell XPS 13 9345 (X1E80100) with Dell U2720QM (4/4 clean 3840x2160 attaches across cold boot, same-orientation hot-replug, and 180-degree cable flips without monitor power-cycling; regmap 7-0008 verified at 0x03/0x85/0x00 and 0x01/0x85/0x00); build-tested on linux-next.

 drivers/usb/typec/mux/ps883x.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/usb/typec/mux/ps883x.c b/drivers/usb/typec/mux/ps883x.c
index 988c7a6b259e..e93be3ebd246 100644
--- a/drivers/usb/typec/mux/ps883x.c
+++ b/drivers/usb/typec/mux/ps883x.c
@@ -277,8 +277,7 @@ static int ps883x_set(struct ps883x_retimer *retimer, struct typec_retimer_state
 				cfg0 |= CONN_STATUS_0_USB_3_1_CONNECTED;
 				fallthrough;
 			case TYPEC_DP_STATE_C:
-				cfg1 |= CONN_STATUS_1_DP_SINK_REQUESTED |
-					CONN_STATUS_1_DP_PIN_ASSIGNMENT_C_D;
+				cfg1 |= CONN_STATUS_1_DP_PIN_ASSIGNMENT_C_D;
 				break;
 			default: /* MODE_E */
 				break;
-- 
2.56.1

