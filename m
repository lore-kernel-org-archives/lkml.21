Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798057896;
	b=EHwzSwFytVVuif5QygjT7cd1e3I0sycVDHAOrA58GbMBWFBM9yaqpGvMRbse0YBHjAVj
	 bjCXcPSjtoOzGfTjKfEWgVtZz4V2sMAII841hNcppRZnJGE2OHCkw7ZIbCkLFhUqzQZOc
	 V6yLrUFxmiisNkme5m0luri3ntTDhOggSxDg7aufKPzA0JJ7MGiSuQDjFbCN1L9tYLiwc
	 5XU25hQLigYraJYngi68aAwFzZn3jetGdoWfmP1wFIlpdkU4dWCTQuWRCFryyUdACa/1D
	 WnbAXiv4dH4ovE+dAoQ3HAD7Wmv34ChHbb6CSZS8S9jKkWKfYr3+WKtfPOBBUAXoCKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798057896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0SxXqvwvjejDX+KhAI3v63PRNQQ2KsUyz2WgZQYvl3I=;
	b=lrQxXrGTwhXxC9k9elk0rfP4P17jVLLS9dU1D551Lhzai17EdvVNxRAO7nHU63It3Kml
	 NfJlMYwBbq/SBMJZdwCPY9mz+T52ZyfsVaN0FP/1ByEGYwAg6DFjNuQX64TOWARW1cz7O
	 xN3VB62fglLjloe/ihMcElHsyhnFwPJpUUsZaMIeZRx61AnBhzPLIwZ2f3bEwuCfKb7Bc
	 mqn5ffRq/PoD+KIBWukBu/H6RLMotMNd6/iPMzjiK/INzGmckSmajlDxV1M8JllFsYqJZ
	 JG2e+bJ+o3niSNwpwn0wQWu9GnUmN0YBKEqEesx626nzvqexa97IQL171NpSlEkqMPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PqbRR0eo;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D03B60A260A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 20:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D03B60A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PqbRR0eo
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so1277344f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:31:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798057894; x=1798662694; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0SxXqvwvjejDX+KhAI3v63PRNQQ2KsUyz2WgZQYvl3I=;
        b=PqbRR0eoeOymrv9uMK6X0bVSfzcwc4RZcxV/7XnNYopN7DfwMf2foBu26BjO31luB6
         VsRnnnBKMWq7/QrJ4nuHk3j1l3YDFLh8y4St5Qf+aVo9tNQzykViCMiIxcYc/JDar0uD
         E5ZCJ6pNYTSx9Y4yo7vdczUeFIs0wU4Ec57QJIunObSSt4jh+o0aMaD1lGB11QPbv0z+
         2Sh7ESDLuOuCltc2ubZpkKcgLf9/+2aR7dmkjVRyQn7ECIz4U+7ifnr5RLdEXMXBM9gi
         8QVBDz9PZYHT5o76hPoV/UN8+WiBwCrkK6qu4zjrKWgt2HPMbcoI9OiOaMirWXaz0nSC
         sV5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798057894; x=1798662694;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0SxXqvwvjejDX+KhAI3v63PRNQQ2KsUyz2WgZQYvl3I=;
        b=rD/7f+ns2hSKxr4mvlWOlQ8B1i16DFD6nWDu5A4iwyIyCzcuoWY5aBF6cTL54gMa06
         yBKwwybcVzqpVq8+5+S3cB0wFM41sNty/JyV1yfn+YkWE9dwffRVPWNuUIvjhIbDMqbl
         WabD81lIj+tPt3xnCrtMMB5mmC9TzEZT/A5CpmoUydo8sRdXogiJYuCbtO4n5MbfFRVx
         5zJTr5vPDzMSLyKGVnpYPug4SkUP89uQ4cLnuOPxOBEaey1VOziBGm7Pp/ru3L2fmGQQ
         pdo01MNNBCL/7M2MoLBdW9E2oloj/mUl9xryeeH5lWUvnecgtL/+JCDz2KQ/OMua+TA0
         HhQA==
X-Forwarded-Encrypted: i=1; AL+hErGQu91WQJV1fAYBB4Bj7k9IEE/IXlUcsccDp0CHyL7sdNbF84bZnwuH5wCVukYYdoZ0vvHCTC9hD99Lzlk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSwjIBk8PYDaWu2+xXRAZXYMc5g55/avJD1Ylk3xrXH3gkfBRS
	psLE4anltDmlXz1O6pfbEdulor3Iz4HILkPGCbzcy/0VrCirDBHPZFF/
X-Gm-Gg: AZFdTZdBwsC8ivItv4auBdH5sMaMOYfa5mb9uasRij6p7MatFY+VSAWzVRZ6qyw0cuX
	NCWoCTYY4h4Ielkh1sAgozqyURsYvBTqXvxYW7Go+z5/x+1xy/wAYBE6TUPQmrQsFwRXxf5ZKDO
	M7l73TIHqMjyhiEwLtHc0CLhkHBoVZCByE6Gs0X94yxL3tF2570fJoqKqhqWtMZWdpL/f+Si93t
	qxH8n4+UZe3DOLp735wi0Fsox1NfJTThdG/NhUYgz7OVLvq2Q5KyIweTHsX2syDhcP3FaZQJkOv
	l/6Guui/Zy2cpDN8Pz38xHkJMnoUJFGeAKD6tX65LY3TiQ1ty9Ly4pxrnYd/RAZBvIjoFe+W+hG
	obVIokmDsWbVgcYlsR59k89kDWwIPGJBR1TI6xtn9fAuZBawZpmMWBxpWQN3GZumDltPEN32Jek
	kzxM5UBmkFEIEOg4dJkasIpdek4AIsfoxBbyVeJftwoiHjU5McJ5j8I0pmpGcy3fmWYfyGX8I1M
	qvFgrLNmjmiVNy68wNCiWvpniEMWxZYg1Ne720fTbBKYqxXvqBFZT+thLL0O55h0UHaYM3LuPOS
	V86g9b83aqmHvhaFS6Qle+TlM1LDnq1v6iS1yBi6K+Fj3WdPlgD3wEFO9BYScji/CMKUXfWL44g
	VBvtU5KyeiQhbfU09qkzVDhAEvgS+wpKdk0YQmWA1F6+q580xztIMLuGHQZ0/qf1wFK82zTIoA3
	j7TOp/VQROzW6mZpc1uKM4Lf51tfGVqEAQ7Ve00Kh1OyqQRR55kpMv9lshz7RiPPOMnBaJcvLzq
	hAb
X-Received: by 2002:a5d:64c9:0:b0:4f0:42fa:8b5a with SMTP id ffacd0b85a97d-4f042fa8e31mr11291945f8f.3.1798057893654;
        Wed, 23 Dec 2026 12:31:33 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm6354836f8f.29.2026.12.23.12.31.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:31:32 -0800 (PST)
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
	angelogioacchino.delregno@somainline.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH v3 4/7] cpufreq: qcom: detach IPQ CPUs before CPRv4 removal
Date: Wed, 23 Dec 2026 21:29:55 +0100
Message-ID: <20261223203117.1652562-5-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223203117.1652562-1-robimarko@gmail.com>
References: <20261223203117.1652562-1-robimarko@gmail.com>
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

Signed-off-by: Robert Marko <robimarko@gmail.com>
---
 drivers/cpufreq/qcom-cpufreq-nvmem.c | 46 ++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)

diff --git a/drivers/cpufreq/qcom-cpufreq-nvmem.c b/drivers/cpufreq/qcom-cpufreq-nvmem.c
index 74abb3f47081..0488cceb7ee1 100644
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
@@ -487,6 +490,40 @@ static void qcom_cpufreq_suspend_pd_devs(struct qcom_cpufreq_drv *drv, unsigned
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
@@ -572,6 +609,15 @@ static int qcom_cpufreq_probe(struct platform_device *pdev)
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

