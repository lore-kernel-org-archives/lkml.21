Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797227986;
	b=WAnMSk/Fp6Q4YH8k6jPM990v0BkuOax+4NO5u3npCCZrpU+Hn6ldt79HUpewaikJvqYT
	 JOywFQsQQe/QuLDTexlJt0GEZQwKS7sN6jqpB3/t/XzmIGr4EJWEhZIUhZ1YXdRIAlDmn
	 9tqZO2XDyAwrwuyr5rI93cEVabYUmQiYpZC+C5eZ/xn0mRny/CX9iKfNaDwYHZCA/tGta
	 ldkwXjgaQ4WzH2IbU8D9rlFGYbWR/pSFZRCZMQVAEWE3XONc07JCP21EsSR4Lq7cSrxwX
	 BCbQTVWqG9qWy9SneoC7wJvXMx8GFhxAL1E1c3lVaMjNeEP1FLYuYS6f/3Iytn9qQdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227986;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1nuIJ16I6sR6dQGuTqKHHxLNayMT92r/8mRIQGTCrzI=;
	b=gFb7WgyZbcwIa/hNFep9Hh4f3uddphlttH5hEEGEPAiXyqihxTGo1uUZZEh1gyJ7FnaK
	 lap4JMgAuKnpehhnycVvEvWlSyzNdoemADsXR90IfX53hwPR1ur/gzIebWzeLXU9I6/NE
	 eQLFOA+UzmRmirscAS5ugAHdqzT/PdFzKGZwjvT3V/4WtlO+IUrQX6Wh2KJF7QVC6i7xb
	 wNFsmYUKx2Aa88jSx/y+DjWt/JX7xfmsI11llMgNqC4Q0rtBfxAw4CsMMbX3p7QxWiP2i
	 /8Fwh5Mod2O99NSqMoUPDqY4ik6tVXt1OEnQvMmwhcNfKjhslj52I1adr/FyfLwG8KA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bX926tlg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44FBE606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:59:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bX926tlg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797227985;
	b=Adk8Q+Z6U4eK8/tPDvFBqkbNXnWCYru0vnb0OvpKqm9exghNeBnY0akOQdgQHncmY3Wk
	 hv/UZFd3X/JJs0RjZxcsvXEgRPf4uA1TlidC5lu1Stpm96aGTXxk9emgHFhCNx9qHQ0jz
	 Qz4G+XpWhHTveO3+aedKzWRRWZV53Sswz5cSNuqP7hWDbxzEB6IkfDNkOU3YOgKBe4FNU
	 59uVKG6JS6yxb3yrZ+8GMGb+7CaXo4GLjsF7de/oYKuiXBNDTEjIGJ794iZikGy7TRJLS
	 pdEzWk1jtXoDjf0t2efz5WpkHra0cCWkA2ELoUMd0UgqSkZUVYIVzRcpFKnTeTe/8AA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797227985;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1nuIJ16I6sR6dQGuTqKHHxLNayMT92r/8mRIQGTCrzI=;
	b=UeCgSOPhsP8Ti7Qgz+S3n5EF8Cnpz5YHOxS+pZkL8EcXJKDPBaOdoB3JGINJnfwZtyL9
	 fLpMhVvIQsBW8MTIGUvZUw+dmKe3nF/a6Nb7bnEdlwgVJR4vlYmMBDml1O+uzbwJdZCTh
	 KPwnmjtifp/aCSpkdylo0DEDwPfTgWLxtHqVRe/Mq0TM85qsEuF4f+O7W08Tv8HwciDc+
	 qu0W5UFHNAtsW3lJfM/eFnUzYb2LTVOUZfg63T9EFiFHr3HyG0ps/5RcYXW1U/q3yVkgg
	 PK87sHhbpSAG6PM8emyvbD60l2pzgQcKQl4BV0/I09LCkAg55tcv9fWj1VQoQSBU+/A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0A9BD1F00936;
	Mon, 14 Dec 2026 05:59:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797227985;
	bh=1nuIJ16I6sR6dQGuTqKHHxLNayMT92r/8mRIQGTCrzI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=bX926tlgTz4lz9aQX6XJ4dGwxoZzgPF756iXlV+gp4IxjHoISl0Wj9eX01CxNqQyS
	 nRzo/Kuw5pJcjdhAP9DeTJBko4PnCQFPI/lEQ5oF9KU3z3dK3uZyYyTQzHxJi79680
	 HQrnCFFLZrLP/VL2S0xetmwoa3C6ElJYkrKUuUR4odhqNteuh6ogj5MU9ekidcHX4b
	 61+FJ6dP1YPMrM7UlRME3PdmUxqPdTdBjhhwileiJxsjNFE1eX29zp6go+2lKLD1ik
	 8HATg9nbwQmstp4me94/Z8LtODP38beWeyA5bN4D1a390blg65RHy7jf7l5KqVeTeC
	 joL1ucIYj7fFw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 882FE537F3;
	Mon, 14 Dec 2026 05:59:44 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Date: Mon, 14 Dec 2026 13:59:40 +0800
Subject: [PATCH v8] ASoC: qcom: q6apm: keep the SPF readiness wait but do
 not log it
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
Message-Id: <20261214-q6apm-silent-v8-1-dfed87637e44@163.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/33Ny26DMBCF4VexZs1Uvo0NrPoeVRa+TBNLCRAco
 VQR717BqlmU7ZG+/7yg8ly4Qi9eMPNSahkH6EXbCEiXMJwZS4ZegJbaKa0s3l2YbljLlYcHhmw
 jEQVDpKARMM38XZ577uvUCLiU+hjnn72+mG39J7QYVBi5zZRCjNG1n8qZjzTeYMss9ohaVJjIu
 qBNJ6Xt3ikdUUKFOoUcpcvEybxTf0Q9KiTJuUueve/+vK7r+guRN27dVwEAAA==
X-Change-ID: 20261214-q6apm-silent-ad4b555a3551
To: srini@kernel.org, broonie@kernel.org, andersson@kernel.org
Cc: linux-kernel@vger.kernel.org, Yong Zhang <zy349931@163.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797227983; l=7881;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=M4QAsCusrwNeOsdlQhX5PGTtjQ/OS5GrfvBFGb2/ktg=;
 b=5jn5Es++7rs4l+XqeOrnA7pUVs/6ihTU1CCGdtunXiHn5l0Aob7O5Y9cVQAbMx0GBF0Hv4Dfk
 ueh1s21TDL/CpFGOX3T5dCGfKv2RQd8aZoEcBkno8KgwBBoADRvPRBJ
X-Developer-Key: i=zy349931@163.com; a=ed25519;
 pk=hK76ZUNMQCDoS1asHLzFDYD4z4nK3TOXKcb30dSPTVI=
X-Endpoint-Received: by B4 Relay for zy349931@163.com/20261214 with
 auth_id=1867
X-Original-From: Yong Zhang <zy349931@163.com>
Reply-To: zy349931@163.com
Content-Transfer-Encoding: 7bit

From: Yong Zhang <zy349931@163.com>

apm_probe() sends APM_CMD_GET_SPF_STATE and ignores the result.  That
query is not dead code: it waits for the DSP's SPF service before the
component and its DAIs are registered.  Boards that do not use q6prm,
such as lemans-evk and monaco-evk, have no other readiness gate, and
registering the DAIs early makes q6apm_dai_memory_map() fail with
-ETIMEDOUT or -EINVAL, which snd_soc_bind_card() does not retry.

While the DSP is still booting, the wait can time out, and the timeout is
logged as an error on every such boot.  Keep the wait, but log the
timeout of this one boot-time query at debug level.  The query from
q6apm_is_adsp_ready() still logs timeouts as errors, so a DSP that stops
responding after boot is still reported.

The reply to the probe-time query used to be dropped because the APR bus
installed the service callback only after the probe returned.  That is
fixed by "soc: qcom: apr: let drivers install their callback when
ready"; with it, the query returns as soon as SPF answers and only the
slow-boot case remains.

Fixes: 5477518b8a0e ("ASoC: qdsp6: audioreach: add q6apm support")
Signed-off-by: Yong Zhang <zy349931@163.com>
---
Changes in v8:
- EDITME: describe what is new in this series revision.
- EDITME: use bulletpoints and terse descriptions.
- Link to v7: https://lore.kernel.org/r/20261214-q6apm-silent-v7-1-50ed9c7e7799@163.com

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
 sound/soc/qcom/qdsp6/audioreach.c | 23 ++++++++++++++++++-----
 sound/soc/qcom/qdsp6/audioreach.h |  6 ++++++
 sound/soc/qcom/qdsp6/q6apm.c      | 36 ++++++++++++++++++++++++++----------
 3 files changed, 50 insertions(+), 15 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index b682a6a7e..078adef7f 100644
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
@@ -634,6 +639,14 @@ int audioreach_send_cmd_sync(struct device *dev, gpr_device_t *gdev,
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
 
 int audioreach_graph_send_cmd_sync(struct q6apm_graph *graph, struct gpr_pkt *pkt,
diff --git a/sound/soc/qcom/qdsp6/audioreach.h b/sound/soc/qcom/qdsp6/audioreach.h
index 587f14ce7..fac562f43 100644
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
+				    bool silent_timeout);
 int audioreach_graph_send_cmd_sync(struct q6apm_graph *graph,
 				   struct gpr_pkt *pkt,
 				   uint32_t rsp_opcode);
diff --git a/sound/soc/qcom/qdsp6/q6apm.c b/sound/soc/qcom/qdsp6/q6apm.c
index 4cb597d73..38992a8ce 100644
--- a/sound/soc/qcom/qdsp6/q6apm.c
+++ b/sound/soc/qcom/qdsp6/q6apm.c
@@ -29,15 +29,22 @@ struct apm_graph_mgmt_cmd {
 
 static struct q6apm *g_apm;
 
-int q6apm_send_cmd_sync(struct q6apm *apm, struct gpr_pkt *pkt,
-			uint32_t rsp_opcode)
+static int q6apm_send_cmd_sync_common(struct q6apm *apm, struct gpr_pkt *pkt,
+				      uint32_t rsp_opcode, bool may_timeout)
 {
 	gpr_device_t *gdev = apm->gdev;
 
 	pkt->hdr.dest_domain = audioreach_gpr_dest_domain(gdev);
 
-	return audioreach_send_cmd_sync(&gdev->dev, gdev, &apm->result, &apm->lock,
-					NULL, &apm->wait, pkt, rsp_opcode);
+	return audioreach_send_cmd_sync_common(&gdev->dev, gdev, &apm->result,
+					      &apm->lock, NULL, &apm->wait, pkt,
+					      rsp_opcode, may_timeout);
+}
+
+int q6apm_send_cmd_sync(struct q6apm *apm, struct gpr_pkt *pkt,
+			uint32_t rsp_opcode)
+{
+	return q6apm_send_cmd_sync_common(apm, pkt, rsp_opcode, false);
 }
 
 static struct audioreach_graph *q6apm_get_audioreach_graph(struct q6apm *apm, uint32_t graph_id)
@@ -142,24 +149,33 @@ static void q6apm_put_audioreach_graph(struct kref *ref)
 }
 
 
-static int q6apm_get_apm_state(struct q6apm *apm)
+static int q6apm_get_apm_state(struct q6apm *apm, bool quiet)
 {
 	struct gpr_pkt *pkt __free(kfree) = audioreach_alloc_apm_cmd_pkt(0,
 								APM_CMD_GET_SPF_STATE, 0);
 	if (IS_ERR(pkt))
 		return PTR_ERR(pkt);
 
-	q6apm_send_cmd_sync(apm, pkt, APM_CMD_RSP_GET_SPF_STATE);
+	/*
+	 * This query also serves as a DSP readiness check, and the DSP may
+	 * still be booting when it is sent; a timeout here is expected.
+	 */
+	q6apm_send_cmd_sync_common(apm, pkt, APM_CMD_RSP_GET_SPF_STATE, quiet);
 
 	return apm->state;
 }
 
 bool q6apm_is_adsp_ready(void)
 {
-	if (g_apm)
-		return q6apm_get_apm_state(g_apm);
+	struct q6apm *apm = g_apm;
+
+	if (!apm)
+		return false;
+
+	if (q6apm_get_apm_state(apm, false))
+		return false;
 
-	return false;
+	return apm->state > 0;
 }
 EXPORT_SYMBOL_GPL(q6apm_is_adsp_ready);
 
@@ -906,7 +922,7 @@ static int apm_probe(gpr_device_t *gdev)
 	dev_set_drvdata(dev, apm);
 	g_apm = apm;
 
-	q6apm_get_apm_state(apm);
+	q6apm_get_apm_state(apm, true);
 
 	ret = snd_soc_register_component(dev, &q6apm_audio_component, NULL, 0);
 	if (ret < 0) {

---
base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
change-id: 20261214-q6apm-silent-ad4b555a3551

Best regards,
-- 
Yong Zhang <zy349931@163.com>


