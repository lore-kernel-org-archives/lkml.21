Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130772;
	b=a5Ki2VmNQWPkSG1Cexcgy0quXKamm2Ta7nO7/rMRXYE5hNTBfP1bdEzxz9Rz2O5ibCnT
	 B/NV3985PKoIboMl3j794oyBnKpTmLqRnIQetQ5BdOQ94QUmzcCcRbTrK59ynhYni4awX
	 9JhEoKAIgVCYFFLetZEf8seHl+Yoxlh6fnCtIGVCr/T6jUxYyLSDYS4JY0l6Zs9hRddU0
	 jsM8dwbFqxK15nwyFBDNBbIpHgAIQH737QKDwVzUtNcYCjOCflObQOZJPCt1yxEO5REEB
	 1t1A/S8MPtOGxidpHL+bRxWFvbaSi4VNrb2DP2c4Jt5j7/G1QJDhHj2Gcu4DoIJwDIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BXye0ovjLdNHiBoufHmzG2HntwddJ+uFGOMaTgMceBA=;
	b=VmzkOBpYzSSvVYSvf7uZHikgPMmVig6n/r9U3HM/d9QiU88NimmnOeFPL/S7GliqU5Eh
	 D9d/02jK87lhiv5pYHb101krbXrGasoQXRxlc6LQpSQUGEXiovfjRyq1TAyy8rn38BbYX
	 HIbFCgwKjWHAo5Wrttp+IfweKD2nMbk7FXpcXSje/pDus1CpuSGq/iuhwrjRCOr8dMT47
	 kF3iEfbjiSkH1L5b4nHU5sp/ZdNQ0hp2ZkBb4xO5fMfQL/oYwavGGwOY9rSrJtk6cVLjR
	 eSFvGUGo4HIVTFmgwEqol8wxnzyMPIvpjEkNSpgJGDM+XB2Sjbm7wBQHQFEcqJcwcoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jlptYsu0;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09E35606A680
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 16:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09E35606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jlptYsu0
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso22089415e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798130770; x=1798735570; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BXye0ovjLdNHiBoufHmzG2HntwddJ+uFGOMaTgMceBA=;
        b=jlptYsu0ylNZfWPttSedLoYsOTzPR5W4EDLG0xQVzNNgfXlJ0VuPWgFrXkr6cT349a
         89QOMmA+1mSasTd5hcK948aQzwPJyqeQUbNpj8M4wqspUvWB+8QzhBO8aWqWyRsX32f1
         Tt1bkQIkFbuZ7oQl+G6qMbjFyjrfd0FUxZW7QNAAvqtq4q2nFC+oYm6QEDtf+9r+bptd
         h12pM2GUnNByaByDD+ZH27VU1vtToPKNrAQmbixenKj524+sOMUJoPlsNVtZmUWKRHVr
         gkmQnZ5wqoGAMVkMlUZ+W19GcXN+aopfXAwz+Mg+xbSjBnfPR7j3LJVDdo1ATEd27v3P
         fZBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798130770; x=1798735570;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BXye0ovjLdNHiBoufHmzG2HntwddJ+uFGOMaTgMceBA=;
        b=ofHGYvgmeMYWGHykihhahNYMJ+7OrQrpChoylnBV6b6veMou83A2TgNUnoo8oW5dAx
         MNhJD7nWVYeWf8uHxj02LHeD9Uh/gMiRUZPCS3cMOtqVb+CHhmAi/CrWgUC3K2Nl3oX2
         r4Hf9xli/ISrED9AAMJRElQALbnK8uI4mek/FtM3UbhtSmHhgGeoezc0TQnTdcTve9qV
         fFekuDGG95FjRIJ1TUfsMFdCWPqQuWHKaHltEySUbevMb6QYAJ2vGAcB4qDwz68Luzfm
         7xtEfrDdUclEaALp36DJsocr+EKYL0tutfZi10x/IP6WPa3WsdCp7VF1U01X5IWdOOeU
         jgWQ==
X-Forwarded-Encrypted: i=1; AL+hErEdCftm/zipU5ZmZPOGXzbBeS5yLRJuDfUfoC9FLNsbyJza/YEVy2RevW3Op+E6R0TZkqwU50yVQ8aXctc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhAvjicgz6wo8xhWZ8p1hJnd+3qhAGVtaEEWSL4D3uc9l5x6PV
	2pgCAg8opnlegZbnyRsJouwwnum2SfOfM0AGGOic1uCeJlODbmzQS8uI
X-Gm-Gg: AZFdTZdyVaWVd6jQAr8ZSeiRBw6qG0o1xDbgPa5ugbWNfb5J0hkS7V/Y1cEfJd7zgYs
	hPp2nhE0O1Nm0808rQwg12g13+1t9095JGKuFwUHWyUsToBZZ9FsX/dbTdHx2+Z5ODGa1j9BDtD
	+u+xkodYsv49ZCnioiprDpsRXx7UrUnkJlIKGsQkPq6+jwqCWLB3uXiTk0FSyy7NDCXkEJ5fKE2
	vjLA24eKH3ei4YT5On5Gqyvlr/gDmojMlPjle/+4GPxpzFC1vcz7s7K1mf7HXPYPfJWIeAfGgHe
	whLUc5sKnr5meqYo3JsKz/t59rMU2ewoWBRB4zAYmNJwWp3E4cvgwaY3jtBHkxmGSkaFl2MuBw3
	x/4s/Lyebop+YJ4RSGnwiUTqY6rv5L6hhGbSqf2DYvJeoYlIbYVEnjrFr90LadLibTwARXNwT8B
	u8g/Ve4ptx9dkWifTNuHuu9pHAnM6A5tQY8E4RI0hzncnpREzzkKIiVvP9VAbvkLoHJHZMCNWYn
	k5u2lTx6CmAP4ap/qGtFlGXTYo0mO/W7zbYyN/imoO2Z/zd6qLIsyqP0NjPDpY/68MsUvpVzQim
	4bqUO4GQs85pzIE5e32Yal21DXbahNQRowrAy8xtuJPDqRdczOWyAxpx5cYJXE0FY3pnWiAMCia
	aAMHLQbguVH+uQJBwW1ZW0dZAArtXo3jDoYQSt0+JWsPxPHkeTT2B2rp4VdyaMOs/IeRLBsM7UI
	soSryjfh05ReMSetwAVSnqQXJ5v0kwvqHdUfZyAe63FAsKW9sM5rve1AI=
X-Received: by 2002:a05:600c:4f56:b0:4bc:309d:86a8 with SMTP id 5b1f17b1804b1-4bdcf8b762amr167338055e9.9.1798130770361;
        Thu, 24 Dec 2026 08:46:10 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm268156125e9.1.2026.12.24.08.46.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:46:10 -0800 (PST)
From: Robert Marko <robimarko@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	zhongqiu.han@oss.qualcomm.com,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH v4 4/7] cpufreq: qcom: detach IPQ CPUs before CPRv4 removal
Date: Thu, 24 Dec 2026 17:44:35 +0100
Message-ID: <20261224164554.970498-5-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224164554.970498-1-robimarko@gmail.com>
References: <20261224164554.970498-1-robimarko@gmail.com>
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

The CPU devices own the CPR domain attachments, but the cpufreq
platform device unregisters cpufreq-dt and detaches the CPUs. Without
a dependency on CPR, removing its APCS supplier can leave cpufreq
using domains whose backing storage has been freed.

Link the cpufreq device to the shared CPR provider before attaching
the first CPU. Check the supplier state under its device lock so a
concurrent unbind cannot race link creation. Request a new probe when
the provider returns.

When PM is disabled, CPR cannot bind. Reject the configuration
instead of deferring probe indefinitely or registering CPUFreq
without the required voltage control.

Signed-off-by: Robert Marko <robimarko@gmail.com>
---
Changes in v4
- Return -EOPNOTSUPP when CPR is required and CONFIG_PM is disabled.
  The provider cannot bind in this configuration, so deferring probe
  would leave CPUFreq waiting indefinitely.

Changes in v3
- Introduce this patch to detach the CPUs before CPR removal and
  reprobe CPUFreq when the provider returns.

v3 https://lore.kernel.org/r/20261223203117.1652562-5-robimarko@gmail.com

 drivers/cpufreq/qcom-cpufreq-nvmem.c | 50 ++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/drivers/cpufreq/qcom-cpufreq-nvmem.c b/drivers/cpufreq/qcom-cpufreq-nvmem.c
index 74abb3f47081..eaac7e206ac6 100644
--- a/drivers/cpufreq/qcom-cpufreq-nvmem.c
+++ b/drivers/cpufreq/qcom-cpufreq-nvmem.c
@@ -22,6 +22,7 @@
 #include <linux/module.h>
 #include <linux/nvmem-consumer.h>
 #include <linux/of.h>
+#include <linux/of_platform.h>
 #include <linux/platform_device.h>
 #include <linux/pm.h>
 #include <linux/pm_domain.h>
@@ -55,6 +56,7 @@ struct qcom_cpufreq_match_data {
 			   struct qcom_cpufreq_drv *drv);
 	const char **pd_names;
 	unsigned int num_pd_names;
+	bool link_cpr;
 };
 
 struct qcom_cpufreq_drv_cpu {
@@ -471,6 +473,7 @@ static const struct qcom_cpufreq_match_data match_data_ipq8064 = {
 
 static const struct qcom_cpufreq_match_data match_data_ipq8074 = {
 	.get_version = qcom_cpufreq_ipq8074_name_version,
+	.link_cpr = true,
 	.pd_names = (const char *[]) { "cpr" },
 	.num_pd_names = 1,
 };
@@ -487,6 +490,44 @@ static void qcom_cpufreq_suspend_pd_devs(struct qcom_cpufreq_drv *drv, unsigned
 		device_set_awake_path(pd_list->pd_devs[i]);
 }
 
+/*
+ * The domain attachments belong to the CPUs, but this driver tears them
+ * down. Order its removal before the shared IPQ CPR provider disappears.
+ */
+static int qcom_cpufreq_link_cpr(struct device *dev, struct device_node *cpu)
+{
+	struct of_phandle_args args;
+	int index, ret;
+
+	/* CPR cannot bind without PM and the CPU OPPs require its voltage votes. */
+	if (!IS_ENABLED(CONFIG_PM))
+		return -EOPNOTSUPP;
+
+	index = of_property_match_string(cpu, "power-domain-names", "cpr");
+	if (index < 0)
+		return index;
+
+	ret = of_parse_phandle_with_args(cpu, "power-domains", "#power-domain-cells",
+					 index, &args);
+	if (ret)
+		return ret;
+
+	struct platform_device *cpr __free(platform_device_put) =
+		of_find_device_by_node(args.np);
+	of_node_put(args.np);
+	if (!cpr)
+		return -EPROBE_DEFER;
+
+	guard(device)(&cpr->dev);
+	if (cpr->dev.links.status != DL_DEV_DRIVER_BOUND)
+		return -EPROBE_DEFER;
+
+	if (!device_link_add(dev, &cpr->dev, DL_FLAG_AUTOPROBE_CONSUMER))
+		return -EINVAL;
+
+	return 0;
+}
+
 static int qcom_cpufreq_probe(struct platform_device *pdev)
 {
 	struct qcom_cpufreq_drv *drv;
@@ -572,6 +613,15 @@ static int qcom_cpufreq_probe(struct platform_device *pdev)
 					    PD_FLAG_REQUIRED_OPP,
 			};
 
+			if (drv->data->link_cpr && cpu == 0) {
+				ret = qcom_cpufreq_link_cpr(&pdev->dev, cpu_dev->of_node);
+				if (ret) {
+					dev_err_probe(&pdev->dev, ret,
+						      "failed to link CPR provider\n");
+					goto free_opp;
+				}
+			}
+
 			ret = dev_pm_domain_attach_list(cpu_dev, &attach_data,
 							&drv->cpus[cpu].pd_list);
 			if (ret < 0)
-- 
2.56.1

