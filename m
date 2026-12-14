Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254266;
	b=nR4niiNNwLoGDFPGkJtPXYV4AIwUfOaFtjIAHhQZPBSaqzoeiQgOSBljsJ3W2ka6Rykf
	 PHrEU3+j30OnDuHQB5gDxWhOumNB5o4iKD270WtC/fgeJkwx4p85sIQ7knUVTYzMXkXEJ
	 Wr+uI9UYoa/OqEVfFXAw3TV7RHl4yYRt2Lq+eHsTpayWZAET7Cyh0CgJ+zqS/TDRtv/6X
	 F39HIaBWUd9wsMa5W2Ltwp2FvM7kEcGltfPilnbHZOIwAwOGEBcJ8Pb4vIvjV3LoFQq5G
	 MJMZYjDxFmfBgU3GGZaLl2fIMzDTZMbGepCSg97nqU2t550gLwpQgwv0K307ZL23miQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254266;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4gGvilcgOUArJT6IO18dY6o+HwUCJuLlRCoed/kULBs=;
	b=dF5DmRwG10Aju6IjEHXSZS7apK2ZdBYvx5MKBY913PiZ0I9ml8OpFRc0pU28D1z0f2o6
	 f4Cbh+J9jH6rFaQiG9v9Pr5xQyZJA63ibiL9E6SHO6q6/gudWPcy2DN27TqXqdjMkeqLW
	 ekqVQU3uqlHMasnrB5sQloRMtvqqf3z87gAv4Kgoqkpmeoolv+NwLy2UR/fpRfALEVfCS
	 iM+m5SPn1129qnm/tTAwLqUwMryo22EO8CEKLf51tSjFEKmHmWX70wWJkYPK8MJpo8pVD
	 oN8jlswz4kvSpwECSfaIJN/IZtGzbe38Y7wyAX+XMNnNJHFhaavpRU3tYbRNfA1d3Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HWTjnfQ+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TKtP3Nko;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C032A606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C032A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HWTjnfQ+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TKtP3Nko
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHXbc633945
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:17:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=4gGvilcgOUA
	rJT6IO18dY6o+HwUCJuLlRCoed/kULBs=; b=HWTjnfQ+iPsVxMmm5uLqF/VZkm2
	N+MHrzULiejhgZyAlYasKXC2VOPviQenDxjgFkelL9KhDxctgaOj7mvb5wIRQAta
	bP8yzn0ObM9AvGBKSJurV+torCvDbL1g8eeNFldRh+Ud5olInealSuqXO16BsC6L
	74snMPqXiE+/YZ5bS7QGejyrixjAlvpCgrpi4bTeb0jmcGYQNGdu+o7kUK/SVkgN
	61Dh3We38vpvHT+HXaa1lnRiVrcBJhw776tQ04+V+vQmFCNUQDrE/0IA8mYkZ1/D
	DcBuvAg9CR/0yIS0/Dr7pi8HBU6uEW4XZKTcF7dRebXVZXo5Bk5n6CpLG4Q==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsjb5b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:17:44 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-383ec96a7deso6202610eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:17:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797254264; x=1797859064; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4gGvilcgOUArJT6IO18dY6o+HwUCJuLlRCoed/kULBs=;
        b=TKtP3NkovobTw6c8jytIji8qAm9SeNFvcYToExSBrifU4YguN1acCE+jRHOtqQNsjU
         Dri5z1Q0UpEKxyqU0dpd94v41Kq8HjmlYMZTg9Gb0dMc6VfjCCixYw4kvbARYWYfMJIi
         +2Uz6sJ55LCH/44LTCb1K9I0z36iNKV/j76M2JJ2REK4Umkdyc17q67VtRs1S18E1V7s
         Gnw3DzEOPaiB+TKebApOHtNCI4ozoZuPK9rdh+lXqPE0Xeg8jA26knVNwFbRVxaeyx+b
         MQRhFHOFOHWaf119jsjxktgiPIP5n98g55fTAZMAvBEh2SMmvUOU9cI3q3/SasZtfF+2
         NGwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797254264; x=1797859064;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4gGvilcgOUArJT6IO18dY6o+HwUCJuLlRCoed/kULBs=;
        b=U//zW2ePtB5Sn2MFvp30/+im9KKr0hTWmPqMBLCSTGh1ZnPxhMW4kdMYhn7sIaNRDB
         bJ+Xd2X3o9BYcM/TSJnPZWDoaIZQlsS8LMfQur9LJ0XvuneXZm1jdEcyqPQ6ikojeoIa
         U5kljsCiVExZehIMzdqsoAbWlFmrFL5N2OseX+DT0TIx/u7VVuhge/aeVkIYIXLsj2h5
         ASybxRHz4RzCk2Qj3Katzhjj7XftD+qyTCvW2x535vQBe7TmxQhQ8X3v2aCR/1ah4wIo
         YyIRH6on68UowixJ3rwnQEa2NnhsI1zex0pOjbeg4xyDWRi0hajDR+CWCb2taw7YgTYv
         2P1g==
X-Forwarded-Encrypted: i=1; AL+hErFidRGOWzdlXLKKASo8ZTmlFC+zO1O6ZdgKlUoKRzd8xjLC6YEM4LOq099MDLgijOOOITqgezKZdX6SHco=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJ/3DABvewb95/3CCXpS3wPfP1bvX7A0g7bpls4nIrtms2pb/C
	SF2XcQQTm5DuUIxwv/kLt/Qkf63e5TuD1AKjfBcewLAGYkgSc5v2hvZy0UcNVWANxgJ8D2Z5ITf
	ZvqNtLrGR64UnNVlIU9TkrfY/7qt89e7U7Nq5894nP3+Dde0UzGBHOrkTFni1SArCQS4=
X-Gm-Gg: AZFdTZeQG/nuxQYXK0LtUUls1m7RGc6cMA5aa/98MOPKCqSGUqmR9peEs/ssymW5J0d
	3I+i8ImoFJ0a02AAlGz4L/sPfjlXRp6GVZs8n/ujHICDGVjQas88Tdl4wN8+bauZ0SYENQtHUdA
	mkPaHwUmWtvma3FgMg+3b49+AHJVS/O2RyTVgOovJuvNqAY2kL84oVSG5bE4tbdK2PhpvzikmIH
	JhRrrC4b1I7HK9N0yitSLF93J5PR4WTCyXO+tc7K3NCkJXDDQO2fZM3fRjvJ9LJTof+idLjO8Kv
	bvz6PJ7f5YAtdC7YL/W1JK0GfLilaFyMaxwA9hD/SRn36Vygirj6RrzGYtbTMWDOajqClvjUDNm
	4aBAREWNdErhwByGVCJirnJPldH1OjjAdlUsow0ndgHQVdwh4aYC6B0jAykSzsTmWTV51TtAbjW
	vjyy3BT2Ql8PwS1+/oI6Yrb849FOLrYq3PNxIg5Ugmp6ab
X-Received: by 2002:a05:7300:72ce:b0:389:c077:ce9 with SMTP id 5a478bee46e88-389f6315cebmr8151604eec.10.1797254263251;
        Mon, 14 Dec 2026 05:17:43 -0800 (PST)
X-Received: by 2002:a05:7300:72ce:b0:389:c077:ce9 with SMTP id 5a478bee46e88-389f6315cebmr8151565eec.10.1797254262631;
        Mon, 14 Dec 2026 05:17:42 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7aesm42541164eec.6.2026.12.14.05.17.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:17:42 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>, Vinod Koul <vkoul@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>, Linus Walleij <linusw@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH 2/2] soundwire: qcom: Reinitialize the controller after it lost its state
Date: Mon, 14 Dec 2026 21:17:21 +0800
Message-ID: <20261214131721.52837-3-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214131721.52837-1-shengchao.guo@oss.qualcomm.com>
References: <20261214131721.52837-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfXxcHt9PH5UYGH
 67X7Q7MDG56P/uOJ1XkJbT3eHVxkzH40uxfT62Gmbq4qWtLwpP59KlP7i/LehoPaKERKS+BDhn0
 TFPTOku9Vo3CX7wHFWfEg579aOiELx8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfXxZxRDdJClcK4
 iwl44xPAfrOg7zBf5zji/kTEd877mUdjdP5hGvthLUWIp3m/HTYcP6lmZfYcWejaprxQ/J0+VKk
 12jU3RGz8bhSQIQiPDROc1cBjm5VYFvj6j1XOf6PBE8A8qUaG6ZcJ2Y7wGw1ZOHoUnLNpNqdGrj
 xNOwhvA3Ydk7dfrJYh1AVNzQ5OcRixVr4WEDK34OYcaEEs0ZajmpoBPH9OXUcRfhvqFGHxYZ9c9
 IQX2mcQRFBiUhs6eRHtd+h0m88uZr6raL5Cgj1kLdEjoPfROxCzURwDK2FmqXSSPJ9rL0b8z+UO
 GH+HQ0IDGi7VcOIwqJmwaiTJSlKa0H1+3NznfMr/uE0srlYZaA9kBfNKgn/6RuhC4j/WqJpOvfF
 B9eXdIPx6g5EQ6gEilzt1S8vmYLibrXRJyd69xk9NtTldXMac5PbAjpJmCihIm/GxUPJiLh2+fY
 W5n1xV7wTPl/PmYz2JA==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b1fec78 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=vw-1LKpL4JjMmcbvTJcA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: wfx4XO9MsFfhOidITT5MGJ76U2zjs4Kj
X-Proofpoint-GUID: wfx4XO9MsFfhOidITT5MGJ76U2zjs4Kj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140052

The SoundWire controller loses its register contents when the LPASS is
power collapsed while the controller is runtime suspended, which happens
when the ADSP restarts while audio is idle. If its peripherals support
clock stop, the controller only restarts the clock and exits clock stop
on resume, which can't bring up a controller that was reset. The link
never comes up and playback fails with -ENODATA:

  qcom-soundwire 6b10000.soundwire: swrm_wait_for_frame_gen_enabled: link status not disconnected
  qcom-soundwire 6b10000.soundwire: link failed to connect
  qcom-soundwire 6b10000.soundwire: swrm_wait_for_wr_fifo_avail err write overflow
  wsa884x-codec sdw:1:0:0217:0204:00:0: ASoC error (-61): at snd_soc_pcm_component_pm_runtime_get() on sdw:1:0:0217:0204:00:0

On resume, check the enable bit that qcom_swrm_init() sets in
SWRM_COMP_CFG. If it is clear, mark the peripherals unattached, since
they lost sync with the bus, and reset, initialize and enumerate the
controller as is done for controllers whose peripherals don't support
clock stop. Once the peripherals attach again, the core initializes
them and their drivers sync their register caches.

Pulse the audio CGCR reset before the check, as the clock stop exit path
already did, so that the controller registers can be read.

A restart of the ADSP while the controller is runtime active is not
handled.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/soundwire/qcom.c | 34 +++++++++++++++++++++++++++++++---
 1 file changed, 31 insertions(+), 3 deletions(-)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index ad28a0fa345d..cac40d1d5627 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -2076,9 +2076,26 @@ static void qcom_swrm_remove(struct platform_device *pdev)
 	clk_disable_unprepare(ctrl->hclk);
 }
 
+/*
+ * The controller can be power collapsed while it is runtime suspended, e.g.
+ * when the ADSP restarts and drops its LPASS votes. Everything programmed by
+ * qcom_swrm_init() is then back at reset values, which a clock stop exit
+ * can't recover from. qcom_swrm_init() always sets the enable bit.
+ */
+static bool qcom_swrm_lost_context(struct qcom_swrm_ctrl *ctrl)
+{
+	u32 val;
+
+	if (ctrl->reg_read(ctrl, SWRM_COMP_CFG_ADDR, &val))
+		return false;
+
+	return !(val & SWRM_COMP_CFG_ENABLE_MSK);
+}
+
 static int __maybe_unused swrm_runtime_resume(struct device *dev)
 {
 	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(dev);
+	bool reinit;
 	int ret;
 
 	/* no bus of its own; the primary restarts the link */
@@ -2093,7 +2110,20 @@ static int __maybe_unused swrm_runtime_resume(struct device *dev)
 	clk_prepare_enable(ctrl->hclk);
 	enable_irq(ctrl->irq);
 
-	if (ctrl->clock_stop_not_supported) {
+	reinit = ctrl->clock_stop_not_supported;
+	if (!reinit) {
+		reset_control_reset(ctrl->audio_cgcr);
+
+		if (qcom_swrm_lost_context(ctrl)) {
+			dev_info(ctrl->dev, "lost context while suspended, reinitializing\n");
+			/* The peripherals lost sync with the reset bus as well */
+			sdw_clear_slave_status(&ctrl->bus,
+					       SDW_UNATTACH_REQUEST_MASTER_RESET);
+			reinit = true;
+		}
+	}
+
+	if (reinit) {
 		reinit_completion(&ctrl->enumeration);
 		ctrl->reg_write(ctrl, SWRM_COMP_SW_RESET, 0x01);
 		usleep_range(100, 105);
@@ -2110,8 +2140,6 @@ static int __maybe_unused swrm_runtime_resume(struct device *dev)
 		qcom_swrm_get_device_status(ctrl);
 		sdw_handle_slave_status(&ctrl->bus, ctrl->status);
 	} else {
-		reset_control_reset(ctrl->audio_cgcr);
-
 		qcom_swrm_program_mm_sync(ctrl);
 		/* dependent was resumed first via the device link */
 		if (ctrl->mm_role == QCOM_SWRM_MM_PRIMARY && ctrl->peer_ctrl)
-- 
2.47.3

