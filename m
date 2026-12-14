Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797217170;
	b=vA7sYIo4fg0Y+3nCfom6Cipm9OSvZY/kww+V6BztORlTy+mkFAGr9At0J3MHc8BjEJkr
	 MYEy2oOgbNIVm53OPIaDpiuQdL3HA6NNa8hf53AYwubLACzsdZEgwE0JJ0aotpvXcqyzP
	 1FfdfnSGyKzw3qk+3/tC8MmLXmlIZ98s2WkvrGeeT6P915PWaTfnVI81hy1FHQCfD1zWe
	 02nImiP3Fe59y9B4LSouJzUthoMfG250s2ySmud8SNOdrVpfDAf5s2NI9JkV57+YpXU27
	 OmZkX7OiLLZUbnGCWrbtMwWxUe7Dy7xg2R/RDZrYIzNpjiAl9Iox44EM6LZUiUFuHnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217170;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pRCSAEbD33a0cuSjUQCKAjtEG9cLN/C9xMcGw4L9HBw=;
	b=4PWMf89u4GyNjm5nfvzVIjSq3eIseL4uzEM9Mubwd5oHqu1FPF6rLRauuQL3K8peSljC
	 l1Zd+o6kB65O0an2WRYHLeHm2RfabrKf5nIdVfJRLSch6s8pU7QzjYSBCFC3E4Yt8drQw
	 RjQg+XciK9pX+c7oBMts3gZDoz8pgQAlSXIYDbnvJWXo74DkSY6UjKYaqw/fE122CRA1e
	 n56KrRVt+Uxoq7cN0FXmooh19cjPUh2t1HLDTeFEA7mYNcuFPML6UskpTev5DPXPT2ait
	 MQAitIBiQKRMkQLYUIQwMnP2NpiPVvvMGW1YUI2ygeBRsQPYbSeFcdi5YM2mniiGIKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h+2przTe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBE50606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:59:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h+2przTe
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797217170;
	b=FYmMKBzT9R1vg5FNNNgfLc+8/mebaW88X1yuOqMGo3qSYsVq6wx3If9HYVXdQAsFUhN6
	 av8wkN4muBgrCznhhrIaLiAczonOnJj6/ZjST4b3evkGDcOLHkHOkbv7tudCGHTHyahiC
	 1pmkGTPDNtzr5vr/KM+1WeosuH9lY7ayn+WH/EPkXxWWL5psDr9Onle7VbxcCQzB01Lwl
	 JukVUWwZ0uFT8EkB6XyI/S/KS6+9r3sqRxItJZeyq1eps0WcGomn5Qp6aDLMx4+DmtxJO
	 rgofL5HI44KgAwNmYTLMMffDqiQpWuj7YatMIL+4K2DFi97NSttG/FDoYBwX04bkeYQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797217170;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pRCSAEbD33a0cuSjUQCKAjtEG9cLN/C9xMcGw4L9HBw=;
	b=Gf64ayEmgsjRNcTcOdkcqEohE0LdNeDjFgu1eUI4SxUXWlgZ76Hnvj6PPgi3ezGtZYhT
	 1onNgmC5nagpSeJWkgjnxB3M5n55QaptfUc2ZVaKLWqWq82wg6ElLtwzNrxyjmXqUol4x
	 HMkWwH0K/yCxQxS9h+12GJuX+86uUNJFmOM1KoMJFDF07qrKESjwAA0VQcS3Nx7Y0OqIO
	 QkLaMn626N7xWzZqXbCz6qeLARRPU4M5NCuG+jURhVWyWUxPD91fzPzqj2+G1pFc/vFdj
	 G9sCWq59Cpt6JDr7fIGb44TEXZxh9oDP6E1N1rd66J8zzgiy8/0tKx6ck9conbNXGyw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9EF611F01563;
	Mon, 14 Dec 2026 02:59:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797217170;
	bh=pRCSAEbD33a0cuSjUQCKAjtEG9cLN/C9xMcGw4L9HBw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=h+2przTeZoNhZcHlC6aDuEG5z/jZ12elb33rzd4qKeDm9MiFuoE8TrHDWi8hrmU2A
	 LUOzsIRlocTdDynmwpU0C1hu1GrPnuJ1639ELxNyPbjCi5qYda4o4Jxpj+LOvQMUji
	 oIKEygrdEs9eKv5unoqwM02ZTp15RfjgH23/HOS3+qsiiy9oVZ2aRJxPKmPKSHeW/T
	 LR8pNu5A19ttZiunbEbH8OWndaG5HciXTTmLOO9GuL8i68OKEF042+SQX7LEjgONuQ
	 6bD+HhW0dGJQxjFrKM/1NhezfV44wPV0vWC2qr8BEMDxnHe6u1s9pFmpmnkO2L0Utz
	 4PsKEqJMlr2hw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EE79653865;
	Mon, 14 Dec 2026 02:59:28 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Date: Mon, 14 Dec 2026 10:59:26 +0800
Subject: [PATCH v7] ASoC: qcom: q6apm: wait for SPF without a boot-time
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
Message-Id: <20261214-q6apm-silent-v7-1-50ed9c7e7799@163.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/33MyQ6CMBRA0V9p3ppn6PAqsvI/jItOShMZbAnRE
 P7dwMa4kO1Nzp0hhxRDhprNkMIUc+w7qNmxYOAa090DRg81A1EKzQVX+NRmaDHHR+hGNF5ZIjK
 SiEPBYEjhFl/b7nItGDQxj316b/dJrvXPaJLI0YbKkzPWWl2duZYH17ewbia1RxVydKS0EfJUl
 ur0S2mPEnIUznhbak/ByS9dluUDzXJifhwBAAA=
X-Change-ID: 20261214-q6apm-silent-ad4b555a3551
To: broonie@kernel.org, andersson@kernel.org, srini@kernel.org
Cc: linux-kernel@vger.kernel.org, Yong Zhang <zy349931@163.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797217168; l=8191;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=/RqwIaV4g8rYiuIwskmOje3mAHaTvV6PEsJnbxBdMIc=;
 b=d2cS4Ap9SF4lHqLrkLMcBMcb22DEKfR3IH84ua8OdqV4oyBfj6Mr/grzou44IrwT/w5GBRLje
 Lc9xXoB46iZC+mQXzJBMDrB+5o6k210TxsmOZ8AgiX92BFbq0fsUN5C
X-Developer-Key: i=zy349931@163.com; a=ed25519;
 pk=hK76ZUNMQCDoS1asHLzFDYD4z4nK3TOXKcb30dSPTVI=
X-Endpoint-Received: by B4 Relay for zy349931@163.com/20261214 with
 auth_id=1867
X-Original-From: Yong Zhang <zy349931@163.com>
Reply-To: zy349931@163.com
Content-Transfer-Encoding: 7bit

From: Yong Zhang <zy349931@163.com>

apm_probe() sends APM_CMD_GET_SPF_STATE and ignores the result.  The
query is not dead code: it waits for the DSP's SPF service before the
component and its DAIs are registered, and boards that do not use q6prm
have no other readiness gate.  If the DAIs are registered too early,
q6apm_dai_memory_map() fails with -ETIMEDOUT or -EINVAL, which
snd_soc_bind_card() does not retry.

A single five second command timeout is a poor readiness check: it
returns early when SPF is ready, and when it is not it spends the full
five seconds, logs an error and registers the DAIs anyway.  Poll the
state with short, quiet queries until SPF answers.  The five second
query in q6apm_is_adsp_ready() still logs a timeout, so a DSP that stops
responding after boot is still reported.

Tested on the Xiaomi Pad 6S Pro (sm8550): the boot no longer logs a
timeout and the sound card still comes up.

Signed-off-by: Yong Zhang <zy349931@163.com>
---
Changes in v6:
- EDITME: describe what is new in this series revision.
- EDITME: use bulletpoints and terse descriptions.
- Link to v5: https://lore.kernel.org/r/20261214-q6apm-silent-v5-1-2cadb06d5ec3@163.com

Changes in v5:
- EDITME: describe what is new in this series revision.
- EDITME: use bulletpoints and terse descriptions.
- Link to v4: https://lore.kernel.org/r/20261214-q6apm-silent-v4-1-c546a2390049@163.com

Changes in v4:
- EDITME: describe what is new in this series revision.
- EDITME: use bulletpoints and terse descriptions.
- Link to v3: https://lore.kernel.org/r/20261214-q6apm-silent-v3-1-be8d5cabbb68@163.com
---
 sound/soc/qcom/qdsp6/audioreach.c | 31 ++++++++++++++++++++------
 sound/soc/qcom/qdsp6/audioreach.h |  6 +++++
 sound/soc/qcom/qdsp6/q6apm.c      | 47 +++++++++++++++++++++++++++++----------
 3 files changed, 65 insertions(+), 19 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index b682a6a7e..01117492b 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -590,10 +590,12 @@ void *audioreach_alloc_graph_pkt(struct q6apm *apm,
 }
 EXPORT_SYMBOL_GPL(audioreach_alloc_graph_pkt);
 
-int audioreach_send_cmd_sync(struct device *dev, gpr_device_t *gdev,
-			     struct gpr_ibasic_rsp_result_t *result, struct mutex *cmd_lock,
-			     gpr_port_t *port, wait_queue_head_t *cmd_wait,
-			     struct gpr_pkt *pkt, uint32_t rsp_opcode)
+int audioreach_send_cmd_sync_common(struct device *dev, gpr_device_t *gdev,
+				    struct gpr_ibasic_rsp_result_t *result,
+				    struct mutex *cmd_lock, gpr_port_t *port,
+				    wait_queue_head_t *cmd_wait,
+				    struct gpr_pkt *pkt, uint32_t rsp_opcode,
+				    unsigned int timeout_ms, bool silent_timeout)
 {
 
 	struct gpr_hdr *hdr = &pkt->hdr;
@@ -615,12 +617,17 @@ int audioreach_send_cmd_sync(struct device *dev, gpr_device_t *gdev,
 
 	if (rsp_opcode)
 		rc = wait_event_timeout(*cmd_wait, (result->opcode == hdr->opcode) ||
-					(result->opcode == rsp_opcode),	5 * HZ);
+					(result->opcode == rsp_opcode),
+					msecs_to_jiffies(timeout_ms));
 	else
-		rc = wait_event_timeout(*cmd_wait, (result->opcode == hdr->opcode), 5 * HZ);
+		rc = wait_event_timeout(*cmd_wait, (result->opcode == hdr->opcode),
+					msecs_to_jiffies(timeout_ms));
 
 	if (!rc) {
-		dev_err(dev, "CMD timeout for [%x] opcode\n", hdr->opcode);
+		if (silent_timeout)
+			dev_dbg(dev, "CMD timeout for [%x] opcode\n", hdr->opcode);
+		else
+			dev_err(dev, "CMD timeout for [%x] opcode\n", hdr->opcode);
 		rc = -ETIMEDOUT;
 	} else if (result->status > 0) {
 		dev_err(dev, "DSP returned error[%x] %x\n", hdr->opcode, result->status);
@@ -634,6 +641,16 @@ int audioreach_send_cmd_sync(struct device *dev, gpr_device_t *gdev,
 	mutex_unlock(cmd_lock);
 	return rc;
 }
+
+int audioreach_send_cmd_sync(struct device *dev, gpr_device_t *gdev,
+			     struct gpr_ibasic_rsp_result_t *result, struct mutex *cmd_lock,
+			     gpr_port_t *port, wait_queue_head_t *cmd_wait,
+			     struct gpr_pkt *pkt, uint32_t rsp_opcode)
+{
+	return audioreach_send_cmd_sync_common(dev, gdev, result, cmd_lock, port,
+					       cmd_wait, pkt, rsp_opcode,
+					       5000, false);
+}
 EXPORT_SYMBOL_GPL(audioreach_send_cmd_sync);
 
 int audioreach_graph_send_cmd_sync(struct q6apm_graph *graph, struct gpr_pkt *pkt,
diff --git a/sound/soc/qcom/qdsp6/audioreach.h b/sound/soc/qcom/qdsp6/audioreach.h
index 587f14ce7..6ecfc0d92 100644
--- a/sound/soc/qcom/qdsp6/audioreach.h
+++ b/sound/soc/qcom/qdsp6/audioreach.h
@@ -1030,6 +1030,12 @@ int audioreach_send_cmd_sync(struct device *dev, gpr_device_t *gdev,
 			     struct mutex *cmd_lock, gpr_port_t *port,
 			     wait_queue_head_t *cmd_wait,
 			     struct gpr_pkt *pkt, uint32_t rsp_opcode);
+int audioreach_send_cmd_sync_common(struct device *dev, gpr_device_t *gdev,
+				    struct gpr_ibasic_rsp_result_t *result,
+				    struct mutex *cmd_lock, gpr_port_t *port,
+				    wait_queue_head_t *cmd_wait,
+				    struct gpr_pkt *pkt, uint32_t rsp_opcode,
+				    unsigned int timeout_ms, bool silent_timeout);
 int audioreach_graph_send_cmd_sync(struct q6apm_graph *graph,
 				   struct gpr_pkt *pkt,
 				   uint32_t rsp_opcode);
diff --git a/sound/soc/qcom/qdsp6/q6apm.c b/sound/soc/qcom/qdsp6/q6apm.c
index 4cb597d73..85512df03 100644
--- a/sound/soc/qcom/qdsp6/q6apm.c
+++ b/sound/soc/qcom/qdsp6/q6apm.c
@@ -29,15 +29,23 @@ struct apm_graph_mgmt_cmd {
 
 static struct q6apm *g_apm;
 
-int q6apm_send_cmd_sync(struct q6apm *apm, struct gpr_pkt *pkt,
-			uint32_t rsp_opcode)
+static int q6apm_send_cmd_sync_common(struct q6apm *apm, struct gpr_pkt *pkt,
+				      uint32_t rsp_opcode, unsigned int timeout_ms,
+				      bool quiet)
 {
 	gpr_device_t *gdev = apm->gdev;
 
 	pkt->hdr.dest_domain = audioreach_gpr_dest_domain(gdev);
 
-	return audioreach_send_cmd_sync(&gdev->dev, gdev, &apm->result, &apm->lock,
-					NULL, &apm->wait, pkt, rsp_opcode);
+	return audioreach_send_cmd_sync_common(&gdev->dev, gdev, &apm->result,
+					      &apm->lock, NULL, &apm->wait, pkt,
+					      rsp_opcode, timeout_ms, quiet);
+}
+
+int q6apm_send_cmd_sync(struct q6apm *apm, struct gpr_pkt *pkt,
+			uint32_t rsp_opcode)
+{
+	return q6apm_send_cmd_sync_common(apm, pkt, rsp_opcode, 5000, false);
 }
 
 static struct audioreach_graph *q6apm_get_audioreach_graph(struct q6apm *apm, uint32_t graph_id)
@@ -142,24 +150,27 @@ static void q6apm_put_audioreach_graph(struct kref *ref)
 }
 
 
-static int q6apm_get_apm_state(struct q6apm *apm)
+static int q6apm_get_apm_state(struct q6apm *apm, unsigned int timeout_ms,
+			       bool quiet)
 {
 	struct gpr_pkt *pkt __free(kfree) = audioreach_alloc_apm_cmd_pkt(0,
 								APM_CMD_GET_SPF_STATE, 0);
 	if (IS_ERR(pkt))
 		return PTR_ERR(pkt);
 
-	q6apm_send_cmd_sync(apm, pkt, APM_CMD_RSP_GET_SPF_STATE);
-
-	return apm->state;
+	return q6apm_send_cmd_sync_common(apm, pkt, APM_CMD_RSP_GET_SPF_STATE,
+					  timeout_ms, quiet);
 }
 
 bool q6apm_is_adsp_ready(void)
 {
-	if (g_apm)
-		return q6apm_get_apm_state(g_apm);
+	if (!g_apm)
+		return false;
+
+	if (q6apm_get_apm_state(g_apm, 5000, false))
+		return false;
 
-	return false;
+	return g_apm->state > 0;
 }
 EXPORT_SYMBOL_GPL(q6apm_is_adsp_ready);
 
@@ -906,7 +917,19 @@ static int apm_probe(gpr_device_t *gdev)
 	dev_set_drvdata(dev, apm);
 	g_apm = apm;
 
-	q6apm_get_apm_state(apm);
+	/*
+	 * Wait for the DSP's SPF service before registering the component
+	 * and its DAIs.  Poll with short, quiet queries so that a booting
+	 * DSP does not produce a command timeout, and so that boards
+	 * without q6prm still register the DAIs only once SPF is ready.
+	 */
+	for (ret = 0; ret < 100; ret++) {
+		int rc = q6apm_get_apm_state(apm, 100, true);
+
+		if (rc != -ETIMEDOUT)
+			break;
+		msleep(100);
+	}
 
 	ret = snd_soc_register_component(dev, &q6apm_audio_component, NULL, 0);
 	if (ret < 0) {

---
base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
change-id: 20261214-q6apm-silent-ad4b555a3551

Best regards,
-- 
Yong Zhang <zy349931@163.com>


