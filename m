Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540148;
	b=1fqdsm9LrhgIH1TMxRtP/kzOpZ9ONZY1tNjWp1WKHGLlgOUl5o0Kr1wKgejK0xYR2HLQ
	 zl37VYhW/ltQeAWklhQ8ZKQ1wgGo4Xr0vk64qgUh55znLJhTOAod77baEV92gI2MkCy41
	 Uk95G56U1kOeg5RxNa3ClMugh068qAzU/ZAiV6Hw5I9J0jrvncEFginDffj/K2vIQnL27
	 BhNXGhmGucBD54FRpOO2M2THzKhhWtJUK7tG9ktldfAeU+zSoNz/qAa8zvKflTLUGrfiO
	 nIUsUZyq10F6/YV0GaJ9rf3X1Bx3JKDL15xh2WaVz6JzzTBTXpGs0crYz991y96C+ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BGPGqOs1zzn0+2uuLooARem1r9tIv3v16Sgk4EZRVWs=;
	b=wt0AVDkdgUi/SJJn1KAagmYGDa3gQDqIaAFiqEVnNn6kHH25ag30+/V4BLjvdTe7o1HD
	 1Lq1lT1FZEPznxlwjTI+fODwLCQt0OnVwiyE4PiUjjPZprEvmvOwHfLdwcZnG7Vu9+nTb
	 qSoBWO5dWGhuM9VbmDluyTliP6SGd4rKOvVMDfUWYmllmmbLffdFdZJa890Zwdik+KLWJ
	 ifDZj+ldZas7rSP/8ilnYigKtKz6kpFZs8uNFW8sqhQqxtKKYU1z3gDkiUfEypVoQ2FBC
	 FsDQsMHtsEhQqscPS34LEuVUeq0KN7Qf1gPdVp/BTRjglPOT4mPnFQcOa4TU6qmPzsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IO2lLCXF;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 495A2606A33C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 20:42:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 495A2606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IO2lLCXF
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94b0803169eso137633885a.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:42:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797540146; x=1798144946; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BGPGqOs1zzn0+2uuLooARem1r9tIv3v16Sgk4EZRVWs=;
        b=IO2lLCXFabn7h8JkAugcNeXExDLg9IUlbohCVTQZwU46zzpj2rVc6z50hcVwX8mzsL
         28rcOamvhwi5BU3yG27oaR98lbpVNSpvGJDQ+Z7pYNvRu+1dXRbw6DpeIGsT8Nxz11JD
         62yUUMOd07JhEIQpFbhxho3BlIXsWIfXr6cheqt9YTq+4IMdYIQ6eaTeoBC6WrDAzPTy
         G1MLUW1SYE/kXt+uXIV9NYcbbFXEyZoGVTHUbq/pzE2TIvNQdmCRv7ke5HPv8Czzfzhi
         Q9bieZcerH3uavgTTzdz+Ujg++/1EgjOcf6sBB5QPfbsVFXsk2VbkK0XrWh4/rIvPiG0
         Vz5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797540146; x=1798144946;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BGPGqOs1zzn0+2uuLooARem1r9tIv3v16Sgk4EZRVWs=;
        b=2cMYzX/s2WHxYH434Bpm62HoAy051ejPj+JxBRHLCb32XP39nlWgCFnUWDCj3imCRj
         nCgOOSWvNOeDJBFirtaOJdB47ZV5dRUxr3AUUK4dzGm4rRV8PtwjcEozF5Nd4m5EKtds
         F0VRIYurskznN7TZzAB5pMRiqKNza2SHCpUWnGQjb7uso6tEtbEw8nf7kI5gRKn3VImg
         sfjrfPNr65MWD6tAtt9U3zfJDVHVAyl2NfWNNVUtRvKBATiOAxXo53DdxpqYHSN0IX55
         nOgJj1cpyyGoiDEB9iodBiGGQIgJymGjMF7pL0EE2rFBy4CH59lNwpg4p2lnXYYx6E1F
         iRdQ==
X-Forwarded-Encrypted: i=1; AL+hErES+doIYXIEP0FPAXTrDFFFDVuozIWJ7tJ52q96zVRiufEC468xNPu3vCKb/95U9zVaUA1CDKgJFFRDk7A=@vger.kernel.org
X-Gm-Message-State: AB4q+uED/ToBvzUgFz1ai0k16Bbw2jFMJ9/QYtTIkQFkmiYPSpCFrMbe
	s/kMI+B/bqB7N7gKQX0DQwRX/4t/BPWS5o67LGt5QRNzDGIRiqd+UGnF
X-Gm-Gg: AZFdTZeKFM/2oWT2Nz7Lzps3yMy4Q98a15FeJXtJYwAWVcB2IKeIHZi3irn10nHkB6F
	r30BPhX1sBtMe3mqeRoqmUtmc6Ywy1JQ1Bxzu1Hph0spNjljJaRJ9jFby387wrvEBrv+XcsIyrN
	VHYEAN/QRlZu+fBBfq5x7mbLRsIhlVmT0LI6SABmqf4yokK0D3FLMHaWjTL3JukFtfc0GszwMyN
	bKZnB2MoVroX8dQ1lxJJAfnVNymiv+ucGNS+Yscti4hoRwp2St/W1pOoGVcKTOnF/MwYbSO4n39
	T0rnqTxOhfozyQORpznin3FKjxz9DBAD3sWc04XsOYTPExPsDOIyH+qVfCvAx75Dp9IUV5PtitU
	8TrfKHxnrlyz5O6dlFfKZ4xfcCNinkFUSxiWa56ZOerq+gP2k3TyYdEklAXWLkq5CLjVdpISCsV
	HkAd4qz2vfC9IkH+GdkgrLig72jOYj7paIUnlngZCvwQhYSxTeIh8ggXaaeR/rbHZzJk0tk4e/e
	UZ0uvYm1gShGkpR/d4uB9ExyP8P4q4jj92iV27GgA3cBMXQeVygHzOrtmupUT/C/fzkw7fYMqnV
	/ahK5SKlpUoSzbHO1wokcV8f0Neb50KGz6r9k3xhEMdmYBfHWAA0F6A2xD5GAsznZefvI5088f5
	FauT52YMKRqe8T0bAjgJcd+rX2AGgiy3l4hJv/mRd6ROlV8W61GwQlfTK2hyve86T0ANmAa+MSI
	Se4bBylm/sGhB5vI75Xfa4Ky+4pYXO8nsV1H6exwzRXazlkOtb/jNzMtZYDlMpmcjMv/AxJxXyO
	Nj1pgGbLlN1JniyqKc0x/0+o5YiFM400B7TKISM+g6N4/7XFgo2+x5OOXWVxUmkZmIDK/t+U/WB
	DdaZLvoT17E=
X-Received: by 2002:a05:620a:6589:b0:94b:8a9:7aba with SMTP id af79cd13be357-94f1162180cmr367279185a.33.1797540146191;
        Thu, 17 Dec 2026 12:42:26 -0800 (PST)
Received: from LRMS.tailf8556c.ts.net ([2600:4041:5051:1300:ccc9:a930:d3d0:1d4])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d82361c3csm448055785a.39.2026.12.17.12.42.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 12:42:25 -0800 (PST)
From: Jesse Casco <jesse.casco@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Abel Vesa <abelvesa@kernel.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Herman van Hazendonk <github.com@herrie.org>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] pmdomain: core: Add devm_pm_genpd_init()
Date: Thu, 17 Dec 2026 15:42:22 -0500
Message-ID: <20261217204223.54227-2-jesse.casco@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261217204223.54227-1-jesse.casco@gmail.com>
References: <20261217204223.54227-1-jesse.casco@gmail.com>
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

Drivers that register several PM domains have to call pm_genpd_remove() on
each of them when probe fails, and again on unbind. Add a resource-managed
variant of pm_genpd_init() to take care of both.

Suggested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Jesse Casco <jesse.casco@gmail.com>
---
 drivers/pmdomain/core.c   | 31 +++++++++++++++++++++++++++++++
 include/linux/pm_domain.h |  9 +++++++++
 2 files changed, 40 insertions(+)

diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
index 467d6e6e3..5a0d168f8 100644
--- a/drivers/pmdomain/core.c
+++ b/drivers/pmdomain/core.c
@@ -2660,6 +2660,37 @@ int pm_genpd_remove(struct generic_pm_domain *genpd)
 }
 EXPORT_SYMBOL_GPL(pm_genpd_remove);
 
+static void devm_pm_genpd_remove(void *genpd)
+{
+	pm_genpd_remove(genpd);
+}
+
+/**
+ * devm_pm_genpd_init - Resource-managed pm_genpd_init()
+ * @dev: Device that owns the PM domain.
+ * @genpd: PM domain object to initialize.
+ * @gov: PM domain governor to associate with the domain (may be NULL).
+ * @is_off: Initial value of the domain's power_is_off field.
+ *
+ * The PM domain is removed with pm_genpd_remove() when @dev is unbound from
+ * its driver. By then the associated provider must have been removed, and the
+ * PM domain must have no subdomains and no devices attached.
+ *
+ * Returns 0 on successful initialization, else a negative error code.
+ */
+int devm_pm_genpd_init(struct device *dev, struct generic_pm_domain *genpd,
+		       struct dev_power_governor *gov, bool is_off)
+{
+	int ret;
+
+	ret = pm_genpd_init(genpd, gov, is_off);
+	if (ret)
+		return ret;
+
+	return devm_add_action_or_reset(dev, devm_pm_genpd_remove, genpd);
+}
+EXPORT_SYMBOL_GPL(devm_pm_genpd_init);
+
 #ifdef CONFIG_PM_GENERIC_DOMAINS_OF
 
 /*
diff --git a/include/linux/pm_domain.h b/include/linux/pm_domain.h
index 0f2a9bf48..8e9f065b1 100644
--- a/include/linux/pm_domain.h
+++ b/include/linux/pm_domain.h
@@ -326,6 +326,8 @@ int pm_genpd_remove_subdomain(struct generic_pm_domain *genpd,
 int pm_genpd_init(struct generic_pm_domain *genpd,
 		  struct dev_power_governor *gov, bool is_off);
 int pm_genpd_remove(struct generic_pm_domain *genpd);
+int devm_pm_genpd_init(struct device *dev, struct generic_pm_domain *genpd,
+		       struct dev_power_governor *gov, bool is_off);
 void pm_genpd_inc_rejected(struct generic_pm_domain *genpd,
 			   unsigned int state_idx);
 struct device *dev_to_genpd_dev(struct device *dev);
@@ -379,6 +381,13 @@ static inline int pm_genpd_remove(struct generic_pm_domain *genpd)
 {
 	return -EOPNOTSUPP;
 }
+static inline int devm_pm_genpd_init(struct device *dev,
+				     struct generic_pm_domain *genpd,
+				     struct dev_power_governor *gov,
+				     bool is_off)
+{
+	return -EOPNOTSUPP;
+}
 
 static inline void pm_genpd_inc_rejected(struct generic_pm_domain *genpd,
 					 unsigned int state_idx)
-- 
2.56.0

