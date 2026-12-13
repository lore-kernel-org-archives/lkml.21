Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797206508;
	b=1JILpzj6rhGo9eS8mqCWALM0GgY1Zm7d3PGfZYsMqqhtHuYCP1udfYs+gk95mTRT5TUZ
	 3a0TatOZ/8KvGWJ1jVNe20/TDAJmfQ7EHFdXywtqlLXM/14GJhmKHMMWZdC2BB39NWU2O
	 m1a+TIvu3Yh2YxZl41Zx/43ls3fxh7KEjBUSI5Gw76EErNwU7R+8XfCa/NUvVZ25vGMkg
	 k1zqKtvfybrAhwCvQDkSCNC0ZYCOrJ5mvKdEr1GC0PhILQVCY6Aqu+etsl9IFeaoyUhL9
	 b+bf7a74XYFOElpKmxPJoB09vw8jLt7MmM1xgUnENz93wCFJO91i7mLHOtzwRCXKhPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206508;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uXaPcZa7sblcseMg8vIIU2JVTKTfF4queserK56MiJ8=;
	b=fjrFL6GuR/6O800F14ndi4wJF5IQxhWigMSY0/X5FJWGktp36SmO+aoFAunRkcLg7ZT2
	 7Eb4GEQtfUxOTTOgIExGXMZfJYAWSaGDzcB2CY3p1IVXXOGvoNrbJqNPqKczPQH9q+F6Q
	 QrPeZPGG6lvo4qFpZJT6fHc0YczAZh+GfTjEUfhgmzt0UxCvaJHkIvOA8EeTTxQ4wq8af
	 0HM6c0swscqSJ3+atYhAoyx/5Hnb+K3sd6w8lsoMWkJCGJkf+MfgUrpysC5dylwqTRTMR
	 CJN225FeojzZ/LlqwbX6h83x4gHA+wDT2bOrJXximBPpkc1mrWgZuCDbpBxd+SuUUwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mFFtwaZH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 532F7606A330
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:01:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mFFtwaZH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797206507;
	b=ejmX6NYUKYFLfbt+aMTC1vWbIdtdBe7SaG4ijtweEH2bWmpZSJ7zDxAAGclFrrB+miIs
	 aU3IVi9qQARsSC7DWZtx25TMvOS03tBQi3ODSqPoNWfUGD5QiZ9ENfRCoppJVT9CPTxaj
	 GyT+bSC61mX+oW83/YL9fk6z1Ho2U96dRkc55z3/MjfNi5Z6Pep7gGn4DUUKfT0HfrjnH
	 tdDPeo+yYp6m3hEwsvCfxrwgrPo0D7+eBFeSbcFsI92q7nCTcnhAOExk/p/dfbZrBvrgY
	 ildnhq/80rYvcu8Y7+MKfPG745MqNNYJnZ/N+6fKOPMYK6ir2G4hvw/tG3G2e+KEJ1A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797206507;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uXaPcZa7sblcseMg8vIIU2JVTKTfF4queserK56MiJ8=;
	b=DhdoadN4TExiZ8A8mVsIdbS7txfZ9GLaMec+tkGEE0qaJHRJD1l6OltICQk4kBVeFlLF
	 vUXm9u55dEVMHIqh50uSUeb3MBhpwZGdUQJqjkF+9/n9lnxj4U3zdyEUzVqV8OJ31DBls
	 klQ86mZTeIUKFD2K78SGgrb4b45cfpZyq3MVZW6DFUWHYhe50JbGTyx3/nQKbFvKZ62Y6
	 EvBvzSsyQCn0dX0hIAuexXBCvj5prmsKNClv7XszpRwguLaH9N6s3Lpr/ZT2Kw/DfQEwN
	 U8o1iysEO5rWrDFRd1QL7Fx64GkFAcd+kQyGCVjn5jBbM69qof1yQQ5Wyp7NUwPx0Vw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 37DA81F01564;
	Mon, 14 Dec 2026 00:01:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797206507;
	bh=uXaPcZa7sblcseMg8vIIU2JVTKTfF4queserK56MiJ8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mFFtwaZH/GtiyN+6I71pJq0XugsZbIG9QoRfeQHxktOEE40Vs576KGx6AJQLSo/YM
	 X7jkM5rPtBJyVCWyLWDGhx7kaKiBHF+GikNKBKMLjV6+X9QAt5bOOPQ8SvDx+y1/9C
	 0kAqdS+7OemM0kdFU9QA/Y1smcAEZ072gwVzJPTfdS8+CwZEMGyj3h1GcsrMhiCR1y
	 sMpvQdpXYDFlRO+/HjsbfEhxln5yFlfqqsFMLzZ/H/NWHqWFvwogunZZ8SmW/SlshZ
	 ZY179accdE/PNwNqPWTNIL2eVTD90btECfVZRPwlzLgLgwbMqtzWrusCK8dqhDvyDP
	 XrB52kAAYMB1w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BC3F2537B9;
	Mon, 14 Dec 2026 00:01:46 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Date: Mon, 14 Dec 2026 07:57:20 +0800
Subject: [PATCH v6 2/2] ASoC: qcom: q6apm: install the callback once the
 driver data is ready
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
Message-Id: <20261214-apr-v6-v6-2-6c5aa5104206@163.com>
References: <20261214-apr-v6-v6-0-6c5aa5104206@163.com>
In-Reply-To: <20261214-apr-v6-v6-0-6c5aa5104206@163.com>
To: broonie@kernel.org, srini@kernel.org, andersson@kernel.org
Cc: Yong Zhang <zy349931@163.com>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797206504; l=2512;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=xYWXVzzF8xJ5JEt++Us8FWo9WiB8KzSnr/TQJvM7s68=;
 b=+u+uOJ/EL4rXJ+vMIZpgZzqGUqlGowTAyZLqju2Ho1QqbsJvWGrnt/YAUHEZbTfzozniYdlo/
 z/UgFHzScN8AoWapNSfGCKZnjlHqKD4YB4/WSOak/aBx5JEmfy4V582
X-Developer-Key: i=zy349931@163.com; a=ed25519;
 pk=hK76ZUNMQCDoS1asHLzFDYD4z4nK3TOXKcb30dSPTVI=
X-Endpoint-Received: by B4 Relay for zy349931@163.com/20261214 with
 auth_id=1867
X-Original-From: Yong Zhang <zy349931@163.com>
Reply-To: zy349931@163.com
Content-Transfer-Encoding: 7bit

From: Yong Zhang <zy349931@163.com>

q6apm sends APM_CMD_GET_SPF_STATE from its probe and waits for the reply.
Install the service callback once the driver data is in place, so that
the reply is handled instead of being dropped.

The callback is published with release semantics through
gpr_set_callback(), which pairs with the acquire load in the GPR receive
path.  Publish the q6apm pointer only after that, also with release
semantics, so a concurrent q6apm_is_adsp_ready() cannot observe the
driver before its callback is installed.

Fixes: 5477518b8a0e ("ASoC: qdsp6: audioreach: add q6apm support")
Signed-off-by: Yong Zhang <zy349931@163.com>
---
 sound/soc/qcom/qdsp6/q6apm.c | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6apm.c b/sound/soc/qcom/qdsp6/q6apm.c
index 4cb597d73..64b03f595 100644
--- a/sound/soc/qcom/qdsp6/q6apm.c
+++ b/sound/soc/qcom/qdsp6/q6apm.c
@@ -29,6 +29,8 @@ struct apm_graph_mgmt_cmd {
 
 static struct q6apm *g_apm;
 
+static int apm_callback(const struct gpr_resp_pkt *data, void *priv, int op);
+
 int q6apm_send_cmd_sync(struct q6apm *apm, struct gpr_pkt *pkt,
 			uint32_t rsp_opcode)
 {
@@ -156,8 +158,11 @@ static int q6apm_get_apm_state(struct q6apm *apm)
 
 bool q6apm_is_adsp_ready(void)
 {
-	if (g_apm)
-		return q6apm_get_apm_state(g_apm);
+	/* Pairs with the release store in apm_probe(). */
+	struct q6apm *apm = smp_load_acquire(&g_apm);
+
+	if (apm)
+		return q6apm_get_apm_state(apm);
 
 	return false;
 }
@@ -904,7 +909,17 @@ static int apm_probe(gpr_device_t *gdev)
 	idr_init(&apm->modules_idr);
 
 	dev_set_drvdata(dev, apm);
-	g_apm = apm;
+
+	/*
+	 * Install the callback once the driver data is in place: the state
+	 * query below is answered asynchronously and the reply is handled by
+	 * apm_callback().  Publish the driver with release semantics, so a
+	 * concurrent q6apm_is_adsp_ready() cannot observe it before the
+	 * callback is installed.
+	 */
+	gpr_set_callback(gdev, apm_callback);
+	/* Publish the driver only once its callback is installed. */
+	smp_store_release(&g_apm, apm);
 
 	q6apm_get_apm_state(apm);
 
@@ -923,7 +938,8 @@ static int apm_probe(gpr_device_t *gdev)
 
 static void apm_remove(gpr_device_t *gdev)
 {
-	g_apm = NULL;
+	/* Pairs with the acquire load in q6apm_is_adsp_ready(). */
+	smp_store_release(&g_apm, NULL);
 	of_platform_depopulate(&gdev->dev);
 	snd_soc_unregister_component(&gdev->dev);
 }

-- 
2.56.1


