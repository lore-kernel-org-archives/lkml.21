Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797210129;
	b=1aAUoa+SLgYKSQq5vK1EKl3UvN4ZjCNGragu51uVVJzogdh8oN0VLaIVIBwOjt5zonRz
	 MZLLp1Fs7Tic5CilQ/X8NUF/w2OunVRettyYMMLqTkUixuwxQpWVwyUbrJN3Rwd10r0z7
	 56TvMqEPoHxH2GTJvr0RehLHRMGaKO/X2tCyCBebjYd7Vd7BBdRvninaxFTwVZ5H4tiMp
	 GqbbMG0An9SqgmfK4MbSgIc4DgimcYIvX4O9narR1+lex3OfFPhIcqQFj91f2f/e14+7Z
	 8fVPlx/0ftS5l3VoaxC/ldGOGjBLPe9FHrfBiVQdP+h1beFTs5STivQ0eEp7DNAIx6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797210129;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KVre/WIrdyAKDtmUj9r15Mrxv2iNIx3c0WWzxtpbajM=;
	b=zB9GicSlvO5Nj4b7p6BYPIl2M/T7Yc2XGh2gJdaGy39p1VM75MhUb9yrN7KiBoAqHAJY
	 qaFZtdjOX6r2YOGhASU/wAKFMwIBA5jiX5ZdVuSKcnyimgqkfIG4N/t0KHb0GbT1XewDs
	 NHSLq4BVmser0nnmvFWlDYKo1kGzMjBkL4uf3kZq3i8vZd2mTyQm4GF1WxlK80+CBYdzI
	 ruE+/0gaK3fdkHgbMmXnepUPyYC+L7kl6Fx7UwJcNtespqdnoHjgB/eej8SGgC6XbllKH
	 efJCEM8/FbzlQODzSjJ2ZCH2kSOXth/lzcd+976ZBoiR7d1vSME1zxod8OYn3iKLyPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X5KvF9Mq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 694E7606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:02:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X5KvF9Mq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797210129;
	b=ywdlU9KNXgyZN5cfItMVLLhBQo1GAmBh0lNGKqQb0are+GwmHkZixOJunvrIT8cYJIYC
	 OoWacVyn87OLxGmV0RX3aWkMs7moQLNJCACFRzmtktkA/a8E2349P9HkebsYivrOnw5Ot
	 +Yr5+8vAxg+R0OtIV+FxhwCmO1IH1xuVMo81jrtbrRzN74+NLqe2mGT51ObEySJxAL+83
	 wwE6a0e0dg7Zk9akW74Wiv4GLiffieGWP5SJqPCBw5nIGIdn1AJXOcdd2jO12f6AG+zW7
	 lEEJT63nYFNqpAcZRHUnmxAZgyy2O68H24thS3ANMjK5lyg+fiZnmYBNHjBFftCsKig==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797210129;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KVre/WIrdyAKDtmUj9r15Mrxv2iNIx3c0WWzxtpbajM=;
	b=SqnE1/vhiFMpR9ffop6sMcpMzKQVPTfnD+9vEkld2pzg2ABBm2fcX29RX2PDwUrzL7vf
	 v7bL0SdSXhKDlVNDUZRe21gWi2FY7gCh6LHEoZF5DoQM9LbAlmYhfvRkUVfCooXpdowQw
	 hS26D+ltfJ4k5izY1Jk3XoL2SWTjkdleZhuE4Ezn/FjAeDaKaKGC+DHtkoBc07nSmfB9+
	 1v3TXhBeC/xGbSY+E9f7jbnU5HWOZonc13+C1c1jj3x5M8CwvC9gBSbturxUBqtArThVE
	 iiOTn1Tp/evQ4bdDH6lgrGELrL5QJdIsyi3V0et6DNbZRh4IVXlPB+DlJEDyCbRrHOA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 47FF91F01563;
	Mon, 14 Dec 2026 01:02:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797210129;
	bh=KVre/WIrdyAKDtmUj9r15Mrxv2iNIx3c0WWzxtpbajM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=X5KvF9Mqk12xPFye9x+z4e7NB/NGL/XYoVKjqw1asROYfxf5eUGqJ1734u0EDxw01
	 MXxeN46QbfUliDYxHUmr9fQhNQHWNzZrOr9vw+DjriIq6dOBzeEx1L65vd8JOE6c5l
	 XTWfwKldhqDkq4lMmDeOOyPP7eWR4d7bNBQFcCCmgAWbPISQwSUtyZehEOVGFKd7Fk
	 4KV+5ZtPjxgUUhI2Cd5Y3FsfYKDS4sEM5k5zMV1UJTu5k6y4JW6W95BT386PWY7Mvr
	 BE0Fn39+NmEzPNH7owtccmCS6mLrZ+QW9g/BZe/T3D8M0gnTFeXO6Vtqj2GmD46Qxl
	 Kyh62iUdzJvDA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9E45D537FB;
	Mon, 14 Dec 2026 01:02:07 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Date: Mon, 14 Dec 2026 09:02:05 +0800
Subject: [PATCH v3] ASoC: qcom: q6apm: don't log an expected SPF state
 timeout
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-q6apm-silent-v3-1-be8d5cabbb68@163.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MwQmEMBAF0FaGfzawiY6HtCJ7iGZ0BzS6iYgg9
 i74CngXimSVAk8XshxadE3wVFeE4RfSJEYjPMF9XGudbcy/Ddtiis6SdhNi0zNzqJktKsKWZdT
 z7brvfT/lBkxfXgAAAA==
X-Change-ID: 20261214-q6apm-silent-ad4b555a3551
To: broonie@kernel.org, andersson@kernel.org, srini@kernel.org
Cc: linux-kernel@vger.kernel.org, Yong Zhang <zy349931@163.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797210126; l=8729;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=peDTjJnyeQ40kse6GHEDDt6OJ3+609w0WscFDqd6agI=;
 b=crxr4aXcPF2Ck59Tt385ve9PbJ1RnoyK3nL84z64ljxWyqNrWbEwfVTttJu8Cw6jQ5R8CKCX4
 QqhWKcV79nwDVyGKVDrNwnC/E0Y4GttmCmHs+sXw9+pssh2v6aZMEYk
X-Developer-Key: i=zy349931@163.com; a=ed25519;
 pk=hK76ZUNMQCDoS1asHLzFDYD4z4nK3TOXKcb30dSPTVI=
X-Endpoint-Received: by B4 Relay for zy349931@163.com/20261214 with
 auth_id=1867
X-Original-From: Yong Zhang <zy349931@163.com>
Reply-To: zy349931@163.com
Content-Transfer-Encoding: 8bit

From: Yong Zhang <zy349931@163.com>

APM_CMD_GET_SPF_STATE is also used as a DSP readiness check.  prm_probe()
sends it and defers when the DSP is not ready; apm_probe() calls it as
well but ignores the result.  While the DSP is still booting the query
times out, which is expected and not actionable, but it is logged as an
error on every boot:

  qcom-apm gprsvc:service:2:1: CMD timeout for [1001021] opcode

Add audioreach_send_cmd_sync_may_timeout(), which logs the timeout at
debug level, and use it for the SPF state query.  The existing helper and
all other call sites are unchanged.  The five second wait is kept; a
delay before the query was tried and did not help.

Tested on the Xiaomi Pad 6S Pro (sm8550): the message is gone and audio
playback and capture still work.

Signed-off-by: Yong Zhang <zy349931@163.com>
---
 ...asoc-qcom-q6apm-silent-spf-state-timeout.msg.en | 17 +++++++++++
 send-rcg-v7.sh                                     | 20 +++++++++++++
 sound/soc/qcom/qdsp6/audioreach.c                  | 34 ++++++++++++++++++----
 sound/soc/qcom/qdsp6/audioreach.h                  |  5 ++++
 sound/soc/qcom/qdsp6/q6apm.c                       | 22 ++++++++++++--
 5 files changed, 90 insertions(+), 8 deletions(-)

diff --git a/q6apm/0009-asoc-qcom-q6apm-silent-spf-state-timeout.msg.en b/q6apm/0009-asoc-qcom-q6apm-silent-spf-state-timeout.msg.en
new file mode 100644
index 000000000..28f7bdbe3
--- /dev/null
+++ b/q6apm/0009-asoc-qcom-q6apm-silent-spf-state-timeout.msg.en
@@ -0,0 +1,17 @@
+ASoC: qcom: q6apm: don't log an expected SPF state timeout
+
+APM_CMD_GET_SPF_STATE is also used as a DSP readiness check.  prm_probe()
+sends it and defers when the DSP is not ready; apm_probe() calls it as
+well but ignores the result.  While the DSP is still booting the query
+times out, which is expected and not actionable, but it is logged as an
+error on every boot:
+
+  qcom-apm gprsvc:service:2:1: CMD timeout for [1001021] opcode
+
+Add audioreach_send_cmd_sync_may_timeout(), which logs the timeout at
+debug level, and use it for the SPF state query.  The existing helper and
+all other call sites are unchanged.  The five second wait is kept; a
+delay before the query was tried and did not help.
+
+Tested on the Xiaomi Pad 6S Pro (sm8550): the message is gone and audio
+playback and capture still work.
diff --git a/send-rcg-v7.sh b/send-rcg-v7.sh
new file mode 100755
index 000000000..507e7175f
--- /dev/null
+++ b/send-rcg-v7.sh
@@ -0,0 +1,20 @@
+#!/bin/sh
+# 通过 kernel.org web endpoint 发送 rcg v7（6 补丁系列）
+set -e
+cd "$HOME/kb4" || exit 1
+git checkout b4/rcg-v7
+
+echo "== sending rcg v7 =="
+b4 send --use-web-endpoint \
+  --to robin.clark@oss.qualcomm.com lumag@kernel.org \
+  --to andersson@kernel.org --to konradybcio@kernel.org \
+  --cc dmitry.baryshkov@oss.qualcomm.com \
+  --cc abhinav.kumar@linux.dev --cc jesszhan0024@gmail.com \
+  --cc sean@poorly.run --cc marijn.suijten@somainline.org \
+  --cc airlied@gmail.com --cc simona@ffwll.ch \
+  --cc sboyd@kernel.org --cc bmasney+clk@redhat.com \
+  --cc jbrunet+clk@baylibre.com \
+  --cc robh@kernel.org --cc krzk+dt@kernel.org --cc conor+dt@kernel.org \
+  --cc linux-arm-msm@vger.kernel.org --cc dri-devel@lists.freedesktop.org \
+  --cc freedreno@lists.freedesktop.org --cc devicetree@vger.kernel.org \
+  --cc linux-clk@vger.kernel.org --cc linux-kernel@vger.kernel.org
diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index b682a6a7e..76e6e1824 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -590,10 +590,12 @@ void *audioreach_alloc_graph_pkt(struct q6apm *apm,
 }
 EXPORT_SYMBOL_GPL(audioreach_alloc_graph_pkt);
 
-int audioreach_send_cmd_sync(struct device *dev, gpr_device_t *gdev,
-			     struct gpr_ibasic_rsp_result_t *result, struct mutex *cmd_lock,
-			     gpr_port_t *port, wait_queue_head_t *cmd_wait,
-			     struct gpr_pkt *pkt, uint32_t rsp_opcode)
+static int audioreach_send_cmd_sync_common(struct device *dev, gpr_device_t *gdev,
+					   struct gpr_ibasic_rsp_result_t *result,
+					   struct mutex *cmd_lock, gpr_port_t *port,
+					   wait_queue_head_t *cmd_wait,
+					   struct gpr_pkt *pkt, uint32_t rsp_opcode,
+					   bool silent_timeout)
 {
 
 	struct gpr_hdr *hdr = &pkt->hdr;
@@ -620,7 +622,10 @@ int audioreach_send_cmd_sync(struct device *dev, gpr_device_t *gdev,
 		rc = wait_event_timeout(*cmd_wait, (result->opcode == hdr->opcode), 5 * HZ);
 
 	if (!rc) {
-		dev_err(dev, "CMD timeout for [%x] opcode\n", hdr->opcode);
+		if (silent_timeout)
+			dev_dbg(dev, "CMD timeout for [%x] opcode\n", hdr->opcode);
+		else
+			dev_err(dev, "CMD timeout for [%x] opcode\n", hdr->opcode);
 		rc = -ETIMEDOUT;
 	} else if (result->status > 0) {
 		dev_err(dev, "DSP returned error[%x] %x\n", hdr->opcode, result->status);
@@ -634,8 +639,27 @@ int audioreach_send_cmd_sync(struct device *dev, gpr_device_t *gdev,
 	mutex_unlock(cmd_lock);
 	return rc;
 }
+int audioreach_send_cmd_sync(struct device *dev, gpr_device_t *gdev,
+			     struct gpr_ibasic_rsp_result_t *result, struct mutex *cmd_lock,
+			     gpr_port_t *port, wait_queue_head_t *cmd_wait,
+			     struct gpr_pkt *pkt, uint32_t rsp_opcode)
+{
+	return audioreach_send_cmd_sync_common(dev, gdev, result, cmd_lock, port,
+					       cmd_wait, pkt, rsp_opcode, false);
+}
 EXPORT_SYMBOL_GPL(audioreach_send_cmd_sync);
 
+int audioreach_send_cmd_sync_may_timeout(struct device *dev, gpr_device_t *gdev,
+					 struct gpr_ibasic_rsp_result_t *result,
+					 struct mutex *cmd_lock, gpr_port_t *port,
+					 wait_queue_head_t *cmd_wait,
+					 struct gpr_pkt *pkt, uint32_t rsp_opcode)
+{
+	return audioreach_send_cmd_sync_common(dev, gdev, result, cmd_lock, port,
+					       cmd_wait, pkt, rsp_opcode, true);
+}
+EXPORT_SYMBOL_GPL(audioreach_send_cmd_sync_may_timeout);
+
 int audioreach_graph_send_cmd_sync(struct q6apm_graph *graph, struct gpr_pkt *pkt,
 				   uint32_t rsp_opcode)
 {
diff --git a/sound/soc/qcom/qdsp6/audioreach.h b/sound/soc/qcom/qdsp6/audioreach.h
index 587f14ce7..4e3415d0b 100644
--- a/sound/soc/qcom/qdsp6/audioreach.h
+++ b/sound/soc/qcom/qdsp6/audioreach.h
@@ -1030,6 +1030,11 @@ int audioreach_send_cmd_sync(struct device *dev, gpr_device_t *gdev,
 			     struct mutex *cmd_lock, gpr_port_t *port,
 			     wait_queue_head_t *cmd_wait,
 			     struct gpr_pkt *pkt, uint32_t rsp_opcode);
+int audioreach_send_cmd_sync_may_timeout(struct device *dev, gpr_device_t *gdev,
+					 struct gpr_ibasic_rsp_result_t *result,
+					 struct mutex *cmd_lock, gpr_port_t *port,
+					 wait_queue_head_t *cmd_wait,
+					 struct gpr_pkt *pkt, uint32_t rsp_opcode);
 int audioreach_graph_send_cmd_sync(struct q6apm_graph *graph,
 				   struct gpr_pkt *pkt,
 				   uint32_t rsp_opcode);
diff --git a/sound/soc/qcom/qdsp6/q6apm.c b/sound/soc/qcom/qdsp6/q6apm.c
index 4cb597d73..67dd7d34a 100644
--- a/sound/soc/qcom/qdsp6/q6apm.c
+++ b/sound/soc/qcom/qdsp6/q6apm.c
@@ -29,17 +29,29 @@ struct apm_graph_mgmt_cmd {
 
 static struct q6apm *g_apm;
 
-int q6apm_send_cmd_sync(struct q6apm *apm, struct gpr_pkt *pkt,
-			uint32_t rsp_opcode)
+static int q6apm_send_cmd_sync_common(struct q6apm *apm, struct gpr_pkt *pkt,
+				      uint32_t rsp_opcode, bool may_timeout)
 {
 	gpr_device_t *gdev = apm->gdev;
 
 	pkt->hdr.dest_domain = audioreach_gpr_dest_domain(gdev);
 
+	if (may_timeout)
+		return audioreach_send_cmd_sync_may_timeout(&gdev->dev, gdev,
+							   &apm->result, &apm->lock,
+							   NULL, &apm->wait, pkt,
+							   rsp_opcode);
+
 	return audioreach_send_cmd_sync(&gdev->dev, gdev, &apm->result, &apm->lock,
 					NULL, &apm->wait, pkt, rsp_opcode);
 }
 
+int q6apm_send_cmd_sync(struct q6apm *apm, struct gpr_pkt *pkt,
+			uint32_t rsp_opcode)
+{
+	return q6apm_send_cmd_sync_common(apm, pkt, rsp_opcode, false);
+}
+
 static struct audioreach_graph *q6apm_get_audioreach_graph(struct q6apm *apm, uint32_t graph_id)
 {
 	struct audioreach_graph_info *info;
@@ -149,7 +161,11 @@ static int q6apm_get_apm_state(struct q6apm *apm)
 	if (IS_ERR(pkt))
 		return PTR_ERR(pkt);
 
-	q6apm_send_cmd_sync(apm, pkt, APM_CMD_RSP_GET_SPF_STATE);
+	/*
+	 * This query also serves as a DSP readiness check, and the DSP may
+	 * still be booting when it is sent; a timeout here is expected.
+	 */
+	q6apm_send_cmd_sync_common(apm, pkt, APM_CMD_RSP_GET_SPF_STATE, true);
 
 	return apm->state;
 }

---
base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
change-id: 20261214-q6apm-silent-ad4b555a3551

Best regards,
-- 
Yong Zhang <zy349931@163.com>


