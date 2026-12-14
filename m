Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254262;
	b=pjaVL0B0Mnz6REPP44dww6XP/F6jNGcAFoe0MwqkZqfArD1lfoHd0Qjc6zi3puvxoTee
	 i00uCXXsDKGK++vzIHpI77w3aGy0LX6PB6WbtlfSF8Vepg9Hyk21ZamoK0uUKgNDFteJM
	 xY9SR2D0FmOsQwjwyMqMs3UhPLRq/rhufuuwcsa0dqUkyrzsEjeLqUwtaS6Jdh9gMQvCM
	 h4Vp9YQgnmeZpgFry53y+UxP1JDRR0BPW3EypWVdQBwLQG1/R5b7vIRUySgGwdPNkBTeG
	 r/Wp+hB5xrk50f7eTWZWKY8voHGX8wR8KhmgDw9quTW5hCXUu72SKAOKtbV97bQYvkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254262;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZUZVTWJsgEJcR75GlvzG1ByMg7g5N/7GpHuT61DGAK8=;
	b=KoR3+Ra0fDG6Fi7Samekz3OAMsEoZ4mESQMVWk1Nf9EyPbmNWdV0coRu7VVc8V2kh17Y
	 yu0/TIeHIXz60Y/BIg9P+lNqfysNro9CStW+HDQaXJaw8NOC4/AhO/31cr5vRDjbWxwFj
	 Im4g5/R5OZVzsXzUR593bLbaATm1l+R5MjBSi288XQbcmNOyCe7p+Oiuem3SUlulLWVch
	 tP1iZpLaPi0rMPmXoI3yLP3fSzPRFSBKqY8RCzGYSevxv9XuSirQ41Y1uayx1BTCuq5Aa
	 k1NF7Gl4QSbIo83AFySQWOBttlRv32216X/6FV6/E7JISEm8+5F6KWKMDa688jo5hCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="axGn/q3N";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UC4ZU2PL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CFA7606A68D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CFA7606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=axGn/q3N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UC4ZU2PL
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHTOQ633841
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:17:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=ZUZVTWJsgEJ
	cR75GlvzG1ByMg7g5N/7GpHuT61DGAK8=; b=axGn/q3NUpOmnOk1pBiUBN+e3Vu
	INLUb5YerCKfkKRwbJxAtPJ8b3aA8l6cAq+paUQNZ811n4vsZ35pLyZBTYO+I4S+
	2eHEVsQ0PdspGdTOXK5qoc0cyR10L6kg5y9jx+8oOgAixrMdnVyNA2xnzKQtvNEp
	vdjIqYNv1m3EPVi/iS99Z8eMzbAGjTEkHPvKuHXqlU4a+PJqdlmV91QnLSJdE8B/
	+LqNsKB/hxfdUuZAmvn/bwiSW2RSGSSWEENuqCS/5NrIaUI97eQN7+BIFTMYuIjP
	KAWCGsr0lkpG7/2J29VSluFkibMuikP1Fkk7iatNv3BBaGe5YGOCsTwcomA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsjb4n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:17:40 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso5560209eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:17:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797254259; x=1797859059; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZUZVTWJsgEJcR75GlvzG1ByMg7g5N/7GpHuT61DGAK8=;
        b=UC4ZU2PLdtclX6iHuZG5Mtx2RlpHSnH1H1mLNM+P0dFS4Ly4gT14tNhX9/6nUGtYDk
         vYBoMih0LZzBb2dh4dciXFBWWkBQ/uA7tjAmdO89URcHdAUOZoeMDuGuldNxUYqMlcJb
         168UPdKXbxfoklxHXl9NUYMT4A/b6W1cn62rWnhhOy7dy7vw699pO4mNVQ6qcECgXNm0
         CJPP5Obxl+z3Iiag/rvy+ZLHigP37z3fDAVs79Ur/BXJqLyGVUdRprFbGVEUlITNaMKZ
         wVjbchjQuhBYnySdTxrynWIAjL1wO5GgEQKiXtY/W2D6nxTrLPPiPRs2MkjXHBbmJopk
         m3WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797254259; x=1797859059;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZUZVTWJsgEJcR75GlvzG1ByMg7g5N/7GpHuT61DGAK8=;
        b=gvLEvN7zt9mJv88uDfJni+eMj759YrfruyYPgYVU9wAB5eT2k/C7TrCzi/h6w/lDpM
         9vR3xwWdLmVll/tsWpW/mw9n/tO7DKhp2smdqIQe2w7gHka7h6Hny5HG0zJKSwyKcXvN
         9Y8hO/VHoG7mLdfR1vYINVlE3ip/iudFckuNsmk52AkBMPOjttgb7u9xH56S/neR1e/j
         hZzOQjKIzDCEqLpMKoerIfw9pj8bWvCGkudSs5Oh1lXYny6L+Cxn/G7XpJuhgTHM0IW4
         3z3w5F2h1HvvQOcS+GP8eMiJlkpMTkYqZs51XauBYZc2quHcm+vInG+8B0iFpKrU3F0w
         SkdQ==
X-Forwarded-Encrypted: i=1; AL+hErHbd2k32CLZM5vX/geOsHVVdIeJI7w1JwBDG0O7jlfUVN5xpV8z6uMSIW4H1pi+TyGFgBhsAjg5Yh7xHd4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGe7EISH4HMV/XTBhm2nWWpFtkrmQ2yco89vCprEQk9/C1r3n4T
	PFYPxo5KWMO2324BL/uX0VcSgpQPPUnB/mQUy4M47vkREckos7vSduVNapkqT2EKxIHU7d02NeO
	6d2gq7huKAJnFxPHbRfqLkVOftwgB+lhhzu+e+PwocWT8QSJcwAzBS2i/Z3qvXycN/bacPZBYbb
	c=
X-Gm-Gg: AZFdTZfciiRjq9LiBgGdSUOTQsXS4llXdBk/Bc5A23ok9/uy5ChUztY6o1Y/n941oj1
	XDtBjGe1QVZWkWj6wG0WVyFgZvwWz2o8Z3yGeAiBYBsWIr/+2dvuOopgAy7PKnjOyH6XuI16njD
	XbGpF3lXxvYYYatzLrd4+xQwrvjzfQk90xL2FzbeW4Hh0Ayk2MIKfuuwLA938t3xgjdbZ4AxhFf
	5MQckP148JvBAyeNfZfcGxwekBj/1PpjjsmiEndd8u7GWnZ3YVZBNnKe6nsmvGQxMaBsahvw+Ss
	7PNGx8QfLdJ9IDKSLrhAZFCp89q62EsFEAfDygeqawo2edUjWAdLzxlq1qEY2k0zhvhuVanwP+W
	Z/PSt7pFHxunOKZ0p5KQEBGLeYpLieTuE5tEDrQBLTpro6fJiq+tw7WMnaphqXpYupMYJx7sDOl
	eZ0ECpBYyQ1Y7A0t0VBYvePzdO8Yi4IiakH/pxo8JQoucy
X-Received: by 2002:a05:7300:2152:b0:372:14fb:2573 with SMTP id 5a478bee46e88-389f63ef317mr10002751eec.20.1797254259101;
        Mon, 14 Dec 2026 05:17:39 -0800 (PST)
X-Received: by 2002:a05:7300:2152:b0:372:14fb:2573 with SMTP id 5a478bee46e88-389f63ef317mr10002705eec.20.1797254258441;
        Mon, 14 Dec 2026 05:17:38 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7aesm42541164eec.6.2026.12.14.05.17.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:17:38 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>, Vinod Koul <vkoul@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>, Linus Walleij <linusw@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH 1/2] pinctrl: qcom: lpass-lpi: Restore pin configuration after LPASS power collapse
Date: Mon, 14 Dec 2026 21:17:20 +0800
Message-ID: <20261214131721.52837-2-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfXxQ3A5D1ET//0
 pfsKMiMk2qZaf99TWhfsozTJwaYmkFMfQZFoha+ACZSqPjvRjJUbdA3rQmLq5MwW5kkWFAc3Bdc
 Tpk4UKNbfTBbQJOEQD81ekgvQYf1U88=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfX7QkEL6R+gwJr
 YYvN0jJYqN1gYrvOj4r0RaV76tUKeZXh71MMDmkMGC19+kEhD5MHfQTCXe7xUIy9uwrDBkNd/C3
 msSAG85peiUk/LiDY/ilVmUP7PfZ2L+QhopHMxGRMiwZbsErus26bIbq+ShiLX5BP4FrsZeJPwI
 BkgAhXa7yHnCKbHG6FBbzDQsiIz6tcTRDXaaljlQq+l+UB5yMGMoMfHrKjvBL+rcT/kg/87Jdq0
 cnNXrk13QJBFufcVNeWHsurJkti+hV19N/qsYtXcGMNdUXdQiKoeyTFFAXzY8QcWmOTvK96gm9p
 XhnkWOtQogFuvw1tkRDQ2Sy76op2pF6ksclai1kGsl4mCTF99itrTY+8/WFgYzNPRjME6UhAcz3
 +peZ2w0D6XG+nptoSC0GeTngclaR4oqZmyLqE6rqhZWrKfcQZR1Qxdj8uuOFlMOITOqavNluFjk
 jV1fmAOHBeqJKqwfu8w==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b1fec74 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=CoUC2fWvuFJhJFx_u18A:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: eQIbCDtfFqJkPzimXB3QNxnyBgdwFyNs
X-Proofpoint-GUID: eQIbCDtfFqJkPzimXB3QNxnyBgdwFyNs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140052

The LPASS LPI pin controller loses its register contents when the LPASS
is power collapsed, which happens when the ADSP restarts while the audio
blocks are idle. The driver never programs the pins again, so after an
ADSP restart every pin is left in its reset state: an input with a pull
down, muxed to function 0. On the Lenovo Yoga Slim 7x, this disconnects
the clock and data pins of both speaker SoundWire buses and drives the
SD_N lines of the four WSA884x amplifiers low. The amplifiers never
attach again and playback stays silent.

Keep a copy of the values written to the pin configuration, pin value
and slew rate registers. On runtime resume, compare the configuration
registers of the programmed pins with the copy and, if they no longer
match, write all saved values back. Write the value registers before
the configuration registers, as lpi_config_set() does, so that outputs
don't glitch.

The consumers of the pin controller resume it through their device
links before they resume themselves, so the pins are restored before
the SoundWire controllers restart their links. Pins are not restored if
the LPASS is power collapsed while the pin controller is runtime active.

Initialize the lock before enabling runtime PM, since the resume
callback now takes it.

Tested on the Lenovo Yoga Slim 7x by stopping and starting the ADSP
through the remoteproc sysfs interface while audio was idle.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/pinctrl/qcom/pinctrl-lpass-lpi.c | 99 +++++++++++++++++++++++-
 1 file changed, 96 insertions(+), 3 deletions(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
index d855fa3bb3a6..51783ee80830 100644
--- a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
+++ b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
@@ -40,6 +40,19 @@ struct lpi_pinctrl {
 	DECLARE_BITMAP(ever_gpio, MAX_NR_GPIO);
 	/* Pins in gpio-reserved-ranges, possibly protected by the firmware */
 	DECLARE_BITMAP(reserved, MAX_NR_GPIO);
+	/*
+	 * Last values written to the pin and slew registers. The LPASS can be
+	 * power collapsed while the pin controller is runtime suspended, e.g.
+	 * across an ADSP restart, and its registers are then reset.
+	 */
+	u32 cfg_shadow[MAX_NR_GPIO];
+	u32 value_shadow[MAX_NR_GPIO];
+	DECLARE_BITMAP(cfg_valid, MAX_NR_GPIO);
+	DECLARE_BITMAP(value_valid, MAX_NR_GPIO);
+	u32 slew_shadow;
+	u32 spare_1_shadow;
+	bool slew_valid;
+	bool spare_1_valid;
 	const struct lpi_pinctrl_variant_data *data;
 };
 
@@ -67,6 +80,14 @@ static void lpi_gpio_write_reg(struct lpi_pinctrl *state,
 			       unsigned int val)
 {
 	iowrite32(val, lpi_gpio_reg(state, pin, addr));
+
+	if (addr == LPI_GPIO_CFG_REG) {
+		state->cfg_shadow[pin] = val;
+		__set_bit(pin, state->cfg_valid);
+	} else if (addr == LPI_GPIO_VALUE_REG) {
+		state->value_shadow[pin] = val;
+		__set_bit(pin, state->value_valid);
+	}
 }
 
 static int lpi_gpio_read(struct lpi_pinctrl *state, unsigned int pin,
@@ -279,6 +300,19 @@ static int lpi_config_set_slew_rate(struct lpi_pinctrl *pctrl,
 	sval |= slew << slew_offset;
 	iowrite32(sval, reg);
 
+	if (pctrl->data->flags & LPI_FLAG_SLEW_RATE_SAME_REG) {
+		if (reg == lpi_gpio_reg(pctrl, group, LPI_GPIO_CFG_REG)) {
+			pctrl->cfg_shadow[group] = sval;
+			__set_bit(group, pctrl->cfg_valid);
+		}
+	} else if (g->slew_base_spare_1) {
+		pctrl->spare_1_shadow = sval;
+		pctrl->spare_1_valid = true;
+	} else {
+		pctrl->slew_shadow = sval;
+		pctrl->slew_valid = true;
+	}
+
 	mutex_unlock(&pctrl->lock);
 
 	pm_runtime_put_autosuspend(pctrl->dev);
@@ -619,6 +653,9 @@ int lpi_pinctrl_probe(struct platform_device *pdev)
 	if (ret < 0 && ret != -ENODEV)
 		return ret;
 
+	/* Taken by the runtime resume callback */
+	mutex_init(&pctrl->lock);
+
 	pm_runtime_set_autosuspend_delay(dev, 100);
 	pm_runtime_use_autosuspend(dev);
 	ret = devm_pm_runtime_enable(dev);
@@ -639,8 +676,6 @@ int lpi_pinctrl_probe(struct platform_device *pdev)
 	pctrl->chip.label = dev_name(dev);
 	pctrl->chip.can_sleep = true;
 
-	mutex_init(&pctrl->lock);
-
 	pctrl->ctrl = devm_pinctrl_register(dev, &pctrl->desc, pctrl);
 	if (IS_ERR(pctrl->ctrl)) {
 		ret = PTR_ERR(pctrl->ctrl);
@@ -679,9 +714,67 @@ void lpi_pinctrl_remove(struct platform_device *pdev)
 }
 EXPORT_SYMBOL_GPL(lpi_pinctrl_remove);
 
+/* The bits lpi_gpio_set_mux() and lpi_config_set() program */
+#define LPI_GPIO_CFG_MASK	(LPI_GPIO_PULL_MASK | LPI_GPIO_FUNCTION_MASK | \
+				 LPI_GPIO_OUT_STRENGTH_MASK | LPI_GPIO_OE_MASK)
+
+static bool lpi_pinctrl_lost_context(struct lpi_pinctrl *pctrl)
+{
+	unsigned int pin;
+	u32 val;
+
+	for_each_set_bit(pin, pctrl->cfg_valid, pctrl->data->npins) {
+		lpi_gpio_read_reg(pctrl, pin, LPI_GPIO_CFG_REG, &val);
+		if ((val ^ pctrl->cfg_shadow[pin]) & LPI_GPIO_CFG_MASK)
+			return true;
+	}
+
+	return false;
+}
+
+static void lpi_pinctrl_restore(struct lpi_pinctrl *pctrl)
+{
+	unsigned int pin;
+
+	/* As in lpi_config_set(), set the output value before enabling OE */
+	for_each_set_bit(pin, pctrl->value_valid, pctrl->data->npins)
+		iowrite32(pctrl->value_shadow[pin],
+			  lpi_gpio_reg(pctrl, pin, LPI_GPIO_VALUE_REG));
+
+	for_each_set_bit(pin, pctrl->cfg_valid, pctrl->data->npins)
+		iowrite32(pctrl->cfg_shadow[pin],
+			  lpi_gpio_reg(pctrl, pin, LPI_GPIO_CFG_REG));
+
+	if (pctrl->slew_valid)
+		iowrite32(pctrl->slew_shadow,
+			  pctrl->slew_base + LPI_SLEW_RATE_CTL_REG);
+	if (pctrl->spare_1_valid)
+		iowrite32(pctrl->spare_1_shadow,
+			  pctrl->slew_base + LPI_SPARE_1_REG);
+}
+
+static int lpi_pinctrl_runtime_resume(struct device *dev)
+{
+	struct lpi_pinctrl *pctrl = dev_get_drvdata(dev);
+	int ret;
+
+	ret = pm_clk_resume(dev);
+	if (ret)
+		return ret;
+
+	guard(mutex)(&pctrl->lock);
+
+	if (lpi_pinctrl_lost_context(pctrl)) {
+		dev_info(dev, "lost pin configuration while suspended, restoring\n");
+		lpi_pinctrl_restore(pctrl);
+	}
+
+	return 0;
+}
+
 EXPORT_GPL_DEV_PM_OPS(lpi_pinctrl_pm_ops) = {
 	SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend, pm_runtime_force_resume)
-	RUNTIME_PM_OPS(pm_clk_suspend, pm_clk_resume, NULL)
+	RUNTIME_PM_OPS(pm_clk_suspend, lpi_pinctrl_runtime_resume, NULL)
 };
 
 MODULE_DESCRIPTION("QTI LPI GPIO pin control driver");
-- 
2.47.3

