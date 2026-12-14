Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797230068;
	b=JjCFsB+YY2fDPMJrnbC05UIxU51DikSJmvzgc/gMq+ji9C4wz43mkYRQ+07e2b0tYj1s
	 RlG37NmXA60ooRLT3oyjpf8I+02wAwKne4T80fqTmaFIpLfhAPCfp36vQRPlq5r3TKjFt
	 DWqOLR9yGg3s/yGvMfmXPcNX/Wlo89csdYjj2GqB702aa+UWGydWlumGfMzR6f4oSv0Pc
	 VtLeRQIYO3a/N4Ek27v/mYJJw78p86yHqRgbAyWm3ng3ticf3fHmX7jXLJ+uu2VRCrrrY
	 3Ocl/3F/7N0LOZQOynZWJMW0sTefMvGAY5Viq/9krLTak0z9fl/ccTilf9wZCX43Mag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230068;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZR2vv+VKGRr7N9EjN663C6wyhdu8FgOgyWrkzIxAth4=;
	b=fjkidqTxjs1HoFQYAP9DZtEIKLhVruiSWWf/T1zboHXygCubUH2BmeFZJ26CXLpl4bqe
	 iCTS2Fj6MphMi1jTJczV/MaLVqQReB2dGSQc0fVpGzd0yQJa6wd+8GoQEF0ubDa39Hp4/
	 /K+15fpJwwndRrc3cZxg0mcwzkjnkheVOoblD8xmW15t2NLvMm5j/xFGoHe0U6ZSEQBXJ
	 Va8fvkRN5OI9c5goR9ma6pBZe80xPj1QXVLaIumkF8Oa3MuzOx6hU+6WSoJEAOZMxZXic
	 mjTQnTnrMZeF5ACpwRdOsF56TNWeyLlClJqH4Ugl+vvDLlmmMjv99U0iLj/bkdaomqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VRSgj6A4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AACB60A2626
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:34:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VRSgj6A4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797230068;
	b=Z01Fr49Z05C4dpwQnlIibLzQLWrQMKKNrDnXuNIeO1exg1in5YWGqJzXoZt8Ih6cpO/6
	 RFw0Yej9/5ZrciC+3Ixo1TkUliPTy/TKfzTeqlWTEISP5jCZfyrcEoMyK7ArswTSMz8qT
	 kN0+mRgErayN0xewfOOePVcTHUAbla6giWKP4NEvixyYK4cs9CWuHCej7ZTUq++CJ26Ie
	 QPAorGcnebiIlMWuDSP0mKppiZSxTC4j0AOK7ljST4LUyp+4mCYpLBfsuyqueV5EF8BOd
	 fyXhpZUQQulLKTH1ec1tFBELTbxWcj8m7KJE/7dM0wh/rx3iZcXtG/cNmXD3i6n6/gQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797230068;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZR2vv+VKGRr7N9EjN663C6wyhdu8FgOgyWrkzIxAth4=;
	b=QcUdhIWgvR3H1ipJRpFly1/MD77yrTtqIT7FW3VcYvjA5PeMtEFeVG3WiEDYQZxQxtyu
	 8d7s0j2NQ3xs4zPveNlSSjct0kHFMLL+OQYjuslqQWrpFtrJ2tleCEyKq15yO+7tK390q
	 m5sDXDFYzAKcz1JOQ0S7HfMQc7Nc/1nRtBgHB65PcgZ1GKuImWNea2crqwIc6amcl0kGN
	 iwOBF2QRvPFSiuPszgS43HjRbJz1F88Ifve/6TPXK7tlPOaUYkQXMyyiDvNpr5irxQyo3
	 Shmvko7iSPwwKcN9gjiaJ7FvgzR3BsxHcy/4rkTyE5ZUNaa38FW4XkiigNhmUw7Athw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 536551F00936;
	Mon, 14 Dec 2026 06:34:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797230068;
	bh=ZR2vv+VKGRr7N9EjN663C6wyhdu8FgOgyWrkzIxAth4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=VRSgj6A49Lvr2dRRR+UjHnXc1eflknSOIFhT821ShDd4EeL48QR9uCIkJvuaMq5tQ
	 ty4joumEg24rTTTogNgeeh+oe4vCF90LPQB3dQtnzEVSRX72K5dhEAUbdakGdJ2O45
	 q0qjP3vRw8WTSl82jYsCC06+EmzAnXrtMFqcSGoKh19Q0iowLI0FjqjgqOkHgB3Tw6
	 tOmDtg3EjacFQxq5gzSzSPmy1r26kWMoD/86QIQ6B5HkBDYHDoHWoSDPrQ+2yDVmJB
	 6kMGZPCebDsCO/l/DJLpa26hNee8m4AgZJWLe5Azu1570vZwKPFQG+0usBor2EtLkN
	 VdM/hgdE0mbJg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D827D539BD;
	Mon, 14 Dec 2026 06:34:26 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Date: Mon, 14 Dec 2026 14:34:24 +0800
Subject: [PATCH v9] ASoC: qcom: q6apm: keep the SPF readiness wait but do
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
Message-Id: <20261214-q6apm-silent-v9-1-111a9d6caf54@163.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/33NSWrDQBCF4as0tVaFnqoHrXKPkEUP5bghlmy1E
 QlGdw/2JjgQbR98/7tB56Vxh1HcYOG19TZPMIo4CCjHNH0wtgqjAC21U1pZvLh0PmFvnzxdMVW
 biSgZIgWDgPPCh/b1yL29DwKOrV/n5ftRX819/Se0GlSYOVQqKefswqty5qXMJ7hnVrtHLSosZ
 F3SJkpp4zOlPUqoUJdUs3SVuJhn6veoR4Ukucbi2fv45zXs0YAK64Fr8M54tvaXbtv2AyKt7Ei
 SAQAA
X-Change-ID: 20261214-q6apm-silent-ad4b555a3551
To: andersson@kernel.org, srini@kernel.org, broonie@kernel.org
Cc: linux-kernel@vger.kernel.org, Yong Zhang <zy349931@163.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797230066; l=8097;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=0qJ+I2UiyfKv1kE+Ano/m7urduEQFCXRxvionXHXeLA=;
 b=gGJBigvogB0UOaMAsSu48hbfyhLw5qhD0TRNZ5imHcHkyBVaz0dnQPMA8g73sta6QtXnoVoUt
 qLIvvushtxNDY4dMsJK8iM5MeuUrUUQPs9FiV4jb5hGofCx6TNU4SDC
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
Changes in v9:
- EDITME: describe what is new in this series revision.
- EDITME: use bulletpoints and terse descriptions.
- Link to v8: https://lore.kernel.org/r/20261214-q6apm-silent-v8-1-dfed87637e44@163.com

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


