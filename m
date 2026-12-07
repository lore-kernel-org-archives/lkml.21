Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796651446;
	b=LoBpb9O+O7DUyTyzbStyrX3VH/8VQBTIOD/kdoVmlNJ9fF9zBV6+EpOq+iRMm1kQSwYX
	 Ykl1W6YuDFDk9qBCswZcZllqnPWn4xaHAOrH+hq+OUcloxzTimk+2RVNfxhwx+oV0gR8R
	 SMrlH+SoOydK8VqGnu3duifF+s8G/SOusiyhbdAcc0+4bkavAdfgxzldGSnABP26Xgmuu
	 YHXOyoMHGyInDw9eyViIRq51d0xsNs0XmeWLGSInLO5IspGdmKVNGmPy4eZ9962pDX8oS
	 0ufYO6pMoDtBaEhQqGKe5Bn6wCXuwh5S8quQJesT79SDqr/L+MboLRMN4frJt1e+l1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651446;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YQrONiMB15wo1d8Gid3EzSnUogx6apwLJ6k/4ytDkYM=;
	b=j6vTse5I1zyG0uGTaii6kxMD00GM5pAYvbHUGU7RW9cVvarnIz4dCHnASUlr5re8YFr2
	 8gNvIUzMH3eI2OQ0EftpulTsNDTeCCfqAnMDkyU3VFr8Qr+pVdLfGfeaLgm9RAiU+1mEl
	 R6+veAKHWt77OKqyw5UyeClc3cVKQHqNzbNgJvyVzXY7rA2GH/t6V+v14cDyRulpVXpn/
	 zbPr9T5XL55a3KS2pQMPvqW8xZ4zOU6lb7wA/ifFEI0qngnknxvbpVHuu6ocQq/+Swt95
	 IZmPg6x8Z/AeOU9fUCxqPAKmYl8vzaWqrSilO3IdiOsAVl1tsUUwOKSslHZsjf8MH0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K6wo8tl7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C9B0606A31D;
	Mon,  7 Dec 2026 13:50:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K6wo8tl7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796651446;
	b=xF0hgEPXSnKBOKjjUwvQzGg5H45sv6VqYuWBvYR7wPgiHbx8EY+T7jR6tMWQwIDr5a0E
	 JJ2dmiHbXEmIMesF7haFyEmtYYDYlAhGXfeDDAy98s0rPw4FZFlW1hiqifIrTD4xJesxz
	 nCPA3VoEyz+0vAKzfzie8gBEN5dw8XbDZbHs/QQexJ5688IXFCAhqA2O0j3vwnspoAWEW
	 mK1POZG6Qv3VkmiXdbdS1NxR9ZhKndjZxeoNX5XZ5vMMRRnibwt12L/8spUDNckCAn0ts
	 KbErh/UgI4U2mtutny7NdVV+o2ZuNGknbMyMZllt1BxbulscWNRFKNl2XhfhtJg098A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796651446;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YQrONiMB15wo1d8Gid3EzSnUogx6apwLJ6k/4ytDkYM=;
	b=GckCxY9mLdXCbeet0N1X0MrOyP4ER8I3EXEfDbJah77PzpOM1QNUz5+itv5Me8PyQg+y
	 UzSCFVmipQ8e6sSsX7IB5JSE80J18Ja0G51q05vRfRHy/Er9aIpEZ/ZCxUMqHgrcGdxmv
	 mb5tjR96pcHggAFuWUfujMdyxDyEy4ctBQnzBhsn2lJethuBnrbJoG0q4HoPjYjnG7oRv
	 ig01MbF/8vD2tph3hdBbXMg2AUK8XSvglZMaSatvfQJuxy5qnjeZ0wzeaVBGPpv1KGVn9
	 n25i0Iveq88naO6n+g/466q/ta1UrLCOhIaJnrCfgsVLIK0IpzuQ8HPhA/fjLQ2rOtQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A3AF61F00936;
	Mon,  7 Dec 2026 13:50:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796651445;
	bh=YQrONiMB15wo1d8Gid3EzSnUogx6apwLJ6k/4ytDkYM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=K6wo8tl7BsOcFVfUVPRQCjaZvNlG/Ezc06wBXt3DsllRyHYYzikqFFhre3jx1gk1w
	 ltzSmKxSHmhBJCIcAP8ZSVwEHof7/vQLzWSKLMsI1el6auX03wr2euX5aQCOM1kvjK
	 VzvwCTKFJc5TylWurUrJdwbRYyE2K5MgGgX07VvNKcz+ANVdwkKINJX0LUqIqx5Fba
	 srkfbgs6dc/6YirqZyNjMKPqTOXgvuXiezD2RGbwnUBe2MBqh6tXAfGF/KdaX8u1B/
	 AexAbTvfR1FFy4ME1YnEwG7Wr/dgUKAQOVNxTrRRO9I5M11jgvsOuIhXBn9qQhToVv
	 4s3nzwo0aSmhQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0940B50D46;
	Mon,  7 Dec 2026 13:50:44 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 14:50:43 +0100
Subject: [PATCH] regulator: qcom-rpmh: support XOB-configured LDO and SMPS
 rails via cmd-db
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
Message-Id: <20261207-qcom-rpmh-regulator-xob-v1-1-be75eba9b1ba@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrB2IAybYq5QuYjrVKdXoREUQ7
 960Lt/i/wMSq3CCW3GA8iZJ4phRlQWE3o8dozyzgQzZiozDOcQBdRp6VO7Wj1+i4h5btLW3rnH
 ka0OQ60n5Jfv/fH9cTmv75rD8dnCeX1iX3B97AAAA
X-Change-ID: 20261207-qcom-rpmh-regulator-xob-65a67972a502
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Robert Ijtsma <robertijtsma@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796651443; l=5340;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=o611fJUOE8CP8rxQM/VOyFez+8OeM3p+nat+TVLRofw=;
 b=AXJ8Z3SIDtGiA9ainHCcCOyYG0jlYeF1Sh0aCChji16FgjQh/Kt02dF4/c7Ul4rWrHSaIMRkg
 NHHftiVpaAQADVUFgI107na4oVaHmkG/yeLjSa2t+wwuKxTO5d7xDwv
X-Developer-Key: i=robertijtsma@gmail.com; a=ed25519;
 pk=qiDyKVqFicxFIR5sB5m+p9SWPKL2/+mMoiQnUx0C9P0=
X-Endpoint-Received: by B4 Relay for robertijtsma@gmail.com/20261122 with
 auth_id=1604
X-Original-From: Robert Ijtsma <robertijtsma@gmail.com>
Reply-To: robertijtsma@gmail.com
Content-Transfer-Encoding: 7bit

From: Robert Ijtsma <robertijtsma@gmail.com>

As documented in qcom,rpmh-regulator.yaml, the RPMh Oscillator Buffer
(XOB) accelerator can manage the enable state of fixed-voltage and
fixed-mode LDO and SMPS rails in addition to clock buffers and
low-voltage switches. Because a multi-PMIC platform has more physical
PMIC rails than hardware VRM slots, board AOP Command DB firmware
assigns fixed-voltage rails to XOB slots on a per-board basis and
identifies the accelerator type in the Command DB VRM v1.0+ auxiliary
data word (1 for VRM, 2 for XOB).

Currently, qcom-rpmh-regulator hardcodes VRM hw_data for all LDO, SMPS,
and BOB entries in its static per-PMIC tables and never inspects Command
DB auxiliary data. Registering an XOB-backed LDO or SMPS rail (such as
smpc8, ldoc1, ldoc8, ldoe7, ldoe14, or ldoe15 on SC8180X Microsoft
Surface Pro X, where ldoe14 supplies the 1.8V WSA8815 speaker
amplifiers) issues RPMh TCS requests to non-existent VRM_VOLTAGE (+0x0)
and VRM_MODE (+0x8) offsets, hanging AMC TCS slots.

Read the Command DB auxiliary data in rpmh_regulator_init_vreg() and
switch vreg->hw_data to XOB operations when firmware marks the resource
as XOB (type 2). Also check vreg->hw_data rather than rpmh_data->hw_data
when populating voltage ranges and fixed_uV so XOB-overridden rails with
equal min/max microvolt constraints expose their fixed voltage cleanly.

Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
 drivers/regulator/qcom-rpmh-regulator.c | 41 +++++++++++++++++++++++++++++----
 1 file changed, 36 insertions(+), 5 deletions(-)

diff --git a/drivers/regulator/qcom-rpmh-regulator.c b/drivers/regulator/qcom-rpmh-regulator.c
index 08e39499be86..474b88dabd13 100644
--- a/drivers/regulator/qcom-rpmh-regulator.c
+++ b/drivers/regulator/qcom-rpmh-regulator.c
@@ -4,6 +4,7 @@
 
 #define pr_fmt(fmt) "%s: " fmt, __func__
 
+#include <linux/bitfield.h>
 #include <linux/bits.h>
 #include <linux/err.h>
 #include <linux/kernel.h>
@@ -70,6 +71,10 @@ static const struct resource_name_formats vreg_rsc_name_lookup[NUM_REGULATOR_TYP
 #define RPMH_REGULATOR_REG_VRM_MODE		0x8
 #define RPMH_REGULATOR_MODE_MASK		GENMASK(2, 0)
 
+#define RPMH_REGULATOR_AUX_TYPE_MASK		GENMASK(3, 0)
+#define RPMH_REGULATOR_AUX_TYPE_VRM		1
+#define RPMH_REGULATOR_AUX_TYPE_XOB		2
+
 #define PMIC4_LDO_MODE_RETENTION		4
 #define PMIC4_LDO_MODE_LPM			5
 #define PMIC4_LDO_MODE_HPM			7
@@ -481,6 +486,11 @@ static const struct regulator_ops rpmh_regulator_xob_ops = {
 	.is_enabled		= rpmh_regulator_is_enabled,
 };
 
+static const struct rpmh_vreg_hw_data rpmh_vreg_xob_hw_data = {
+	.regulator_type = XOB,
+	.ops = &rpmh_regulator_xob_ops,
+};
+
 /**
  * rpmh_regulator_init_vreg() - initialize all attributes of an rpmh-regulator
  * @vreg:		Pointer to the individual rpmh-regulator resource
@@ -504,6 +514,8 @@ static int rpmh_regulator_init_vreg(struct rpmh_vreg *vreg, struct device *dev,
 	const struct rpmh_vreg_init_data *rpmh_data;
 	struct regulator_init_data *init_data;
 	struct regulator_dev *rdev;
+	const __le32 *aux_data;
+	size_t aux_len = 0;
 	int ret;
 
 	vreg->dev = dev;
@@ -539,14 +551,33 @@ static int rpmh_regulator_init_vreg(struct rpmh_vreg *vreg, struct device *dev,
 	vreg->rdesc.supply_name = rpmh_data->supply_name;
 	vreg->hw_data = rpmh_data->hw_data;
 
+	/*
+	 * In Command DB VRM v1.0+, auxiliary data indicates whether a PMIC
+	 * rail is assigned a full VRM slot (1) or an enable-only XOB slot (2)
+	 * on this board. Switch to XOB ops when firmware assigns an XOB slot
+	 * to avoid unacknowledged TCS accesses to VRM_VOLTAGE or VRM_MODE.
+	 */
+	aux_data = cmd_db_read_aux_data(rpmh_resource_name, &aux_len);
+	if (!IS_ERR(aux_data) && aux_len >= sizeof(*aux_data)) {
+		u32 aux_type = FIELD_GET(RPMH_REGULATOR_AUX_TYPE_MASK,
+					 le32_to_cpup(aux_data));
+
+		if (aux_type == RPMH_REGULATOR_AUX_TYPE_XOB &&
+		    vreg->hw_data->regulator_type != XOB) {
+			dev_dbg(dev, "%pOFn: using XOB for %s per cmd-db\n",
+				node, rpmh_resource_name);
+			vreg->hw_data = &rpmh_vreg_xob_hw_data;
+		}
+	}
+
 	vreg->enabled = -EINVAL;
 	vreg->voltage_selector = -ENOTRECOVERABLE;
 	vreg->mode = REGULATOR_MODE_INVALID;
 
-	if (rpmh_data->hw_data->n_voltages) {
-		vreg->rdesc.linear_ranges = rpmh_data->hw_data->voltage_ranges;
-		vreg->rdesc.n_linear_ranges = rpmh_data->hw_data->n_linear_ranges;
-		vreg->rdesc.n_voltages = rpmh_data->hw_data->n_voltages;
+	if (vreg->hw_data->n_voltages) {
+		vreg->rdesc.linear_ranges = vreg->hw_data->voltage_ranges;
+		vreg->rdesc.n_linear_ranges = vreg->hw_data->n_linear_ranges;
+		vreg->rdesc.n_voltages = vreg->hw_data->n_voltages;
 	}
 
 	vreg->always_wait_for_ack = of_property_read_bool(node,
@@ -561,7 +592,7 @@ static int rpmh_regulator_init_vreg(struct rpmh_vreg *vreg, struct device *dev,
 	if (!init_data)
 		return -ENOMEM;
 
-	if (rpmh_data->hw_data->regulator_type == XOB &&
+	if (vreg->hw_data->regulator_type == XOB &&
 	    init_data->constraints.min_uV &&
 	    init_data->constraints.min_uV == init_data->constraints.max_uV) {
 		vreg->rdesc.fixed_uV = init_data->constraints.min_uV;

---
base-commit: 4843f6873f7c4835e62f2c73ba0fd538e57a2f22
change-id: 20261207-qcom-rpmh-regulator-xob-65a67972a502

Best regards,
--  
Robert Ijtsma <robertijtsma@gmail.com>


