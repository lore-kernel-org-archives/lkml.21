Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540148;
	b=XUHdb4B3IUwh6+jwXXU25XZuAWRkhDwiv6ci3F7Gq6pRUcaXWU7D3zGDWJCMXGs5HOHB
	 DkGP/RYfNwxB1VlaWDrvShtCxsLJ+VwGFB9Abq32M3VgvwX/B9fsqletb1xqV1HLxVZeA
	 TEEWDNe0ZT89h1Pgekw1Ib9IjIA9SBaYWHwOV1/2RFjTTKtW2ZqlSYI2DRsXysY8STUi3
	 2NMIyBvgQC8JyrplldZC7iBVqxjMcf9rKhvDyvKwrCCE83mMIHRXYcCbbXgVLMG6K68gc
	 dtPZ+254khZvH5V1jdVlkmZd4bGvdlsmXd6dtPjxkbjLmhmlfPrBStsYd1SRy8oP3Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K77K8U7mOH1FpapCx/0cxbTAkMJfAdv/amyqxLX0tJk=;
	b=tT6Jkf6Cu1RizvUe4AugAl5mMBDBSdNtsgMNCgLr1x+4S28hdDGPB2JVis300BL0eIsE
	 3+emmJ34Bwt6/51q9+DiF17CMCia5myPNywMvvxnbADGR0Z6/rheTBIdWgsJ8b4MdbroS
	 MBrM2Aj5KueYpfg6jd1QAzt8bVrWZi5JswLCEv/2xxDpfEa6lQFMfbRgTL0hsN0HfPAyr
	 TQLd9H/z8gssXxf/PuAFtNUsZNJSJgAFMcag9hottTB0ceurSnR/JeZl0/cMDC3MpMVqL
	 b6aLX+HH8H9rALm1V/aHlhhNVmCFEaWuUKIiAWdJEfDdudApes/Yy+387u2Is7eCVZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q5SuCK5i;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34747606A684
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 20:42:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34747606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q5SuCK5i
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94c71ef500aso89638585a.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:42:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797540147; x=1798144947; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K77K8U7mOH1FpapCx/0cxbTAkMJfAdv/amyqxLX0tJk=;
        b=Q5SuCK5irrGRpT13FZ49g7fuSrfWd0rb4cxDx7Y6gIvGQ5v7Fvk+w4OPQIloJPmmCr
         6MOyI7iZ1wNnbmsNVlGImkrMC5Papshr5ErVeYzcmTmLi5pNgS7iucGj2si6eCk6pGM9
         opquO555k0z2bNaxtz429DnCckn9j+Bzd3NflnxbZSqUQ2TXnjTa56R7s86AvKzhnENO
         YirH7ZfQKVy4xCIJAEipiUDxb2f0RqYLUhyA/3+vZfMepmJLFGCMGTaEZiQGdl6SgP5L
         fFybMQpbx40fOMfUAzTO+B8ymPwG9FByg7h12dacXKob9h3ZxRNzFwVEjMl3IXLgNOpJ
         uq6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797540147; x=1798144947;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K77K8U7mOH1FpapCx/0cxbTAkMJfAdv/amyqxLX0tJk=;
        b=jFADRYnzPzfO73Nobxatk1ANfriOEaZ810GgQswMINuCxS2z/FOD4YSnUUHEbnV9NI
         86cVxVlT8sSNtjatL8uYnNSi/40+2WDP2DlM990UXUQepybmZtnPplrV9YFHa4SULPPH
         PgPsDxX1cd8egAS1dLtcR8ZN8OOepRaPKoeFDXEByrzsB+Ki8wiRAx0LFu1pMqu90il8
         1c4bwDaLmRj7kYO4Bbom7fUHFdbKj4qIuUJs4pSN4I/dBSLEcRAlHTmOufVMcx1xpSGI
         6yjQRj3gFmVX/euqoeAzrcxxNknf9wxklLQv47LgGuB+1QcW5IGj0thHmdbQqpe6JnaB
         UbiQ==
X-Forwarded-Encrypted: i=1; AL+hErEnIz0BMiTRZ8m8enWCoCciL4jhaR975UeSPEcBJo/cuJyEpL3bewEfbWjN7FUetrdk1teg0gAoUZTHdec=@vger.kernel.org
X-Gm-Message-State: AB4q+uETzneT1DiDe1C0IAQfuIEuia2wD70FJkMpS0HcYkW1sdqSp0qs
	HnZjaGkSuJ76aaF+DHwbWEQMwpyNVoNcTWxlClpN4JD0qShmIn9cdfw3OZ8e78bMUHJDOQ==
X-Gm-Gg: AZFdTZdeSY9XbhYFXUtUuhO0HKV8GGK5J7UGzd6j7o7UEfZX87qwuwoW+Ztp8gBbCzS
	ycE2JGW9BPsK+KsyMoolBSKfaYIC1gvTOouJDst4wK4QMs04UFgiQ2901MzFZFa9JydrBZv7ico
	uBPCmE5+mAsO59y3cCxIqGM/Gp38Ow0qMymja8aCKpNk+K9xqVpq/+Klnek8qc+Ry1CLrAbiDDf
	7F0RmGJTOIp6zZLDXhrs8ZzKYuAnM1DwwZHMaThbzRog0pKPSvB9tzPe81K1yFFKhpgATzox+/0
	2j1b7/7/aZKIx4AnYcnwFb3WpOub3ECrDPbI/2Ps31KcGuItm/jkiMoj1FON/7CJ538wFUclnOI
	eIhdgI0HMMqUfihV4jfv2Mh7ldnkMRZ03ks3Hjy0t1Y+1OmDhkpcvZ3Zm9D3JscJIUuCSSDAzu9
	HFvfHXHpSaMizW2NQ+WpWyEyXox7C+6RDLgFzy3VCL0MpGgGIG/p6uYE53CucJKdrQfSst8XBRj
	pktmBNXwfdhEq1bIXMGlYL26Xyj8WvOr4yqyey9/M0vOP7bqs/fKZ70Ja2dZwItEeSmPgobQXPn
	WkSVb7eQUe2mbr4X02YJtVssEVfEyTVb5ShpHlIIuvqocteD4GXH1PG45AqFWrJb67GAPSdv2Ey
	Dh5jadYZ1copPbTH0ZyhwjZrN6AdYa5zUeSdj75AQ0OFFnHTETlocfMVyhRSplqVoMPM9OQmXVy
	Cg07++arI0FjOTOM/mY3aWRzYK2gylCk6juBkeATPBrNPQhh7qSR1mnEcmLRzFZY2lbyrhq+ecM
	+XrLnVdcCjwcQU3Mo7lRqzeT6WZ1GjN6jiQRdAx7+6KjFCErebS/m4w/fPrFa984zCCVIsigY25
	0AVXbpgbf3U=
X-Received: by 2002:a05:620a:410f:b0:94c:99b8:1d4d with SMTP id af79cd13be357-94f11149d39mr591029085a.14.1797540147049;
        Thu, 17 Dec 2026 12:42:27 -0800 (PST)
Received: from LRMS.tailf8556c.ts.net ([2600:4041:5051:1300:ccc9:a930:d3d0:1d4])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d82361c3csm448055785a.39.2026.12.17.12.42.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 12:42:26 -0800 (PST)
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
Subject: [PATCH v2 2/2] clk: qcom: gdsc: Use devm_pm_genpd_init()
Date: Thu, 17 Dec 2026 15:42:23 -0500
Message-ID: <20261217204223.54227-3-jesse.casco@gmail.com>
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

If gdsc_register() fails, the power domains it has already initialized stay
registered with genpd, while devres frees the regmap they use.
gdsc_unregister() does not help, as it only runs after gdsc_register() has
succeeded.

Use devm_pm_genpd_init() to remove the domains both on probe failure and on
unbind. gdsc_unregister() still runs before that, so it only has to remove
the provider and the subdomain links.

Also remove the links when adding the provider fails, as genpd does not
remove a domain that still has subdomains.

Fixes: 45dd0e55317c ("clk: qcom: Add support for GDSCs")
Suggested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Jesse Casco <jesse.casco@gmail.com>
---
 drivers/clk/qcom/gdsc.c | 27 ++++++++++-----------------
 1 file changed, 10 insertions(+), 17 deletions(-)

diff --git a/drivers/clk/qcom/gdsc.c b/drivers/clk/qcom/gdsc.c
index be9c14eb7..7ccf6fc6f 100644
--- a/drivers/clk/qcom/gdsc.c
+++ b/drivers/clk/qcom/gdsc.c
@@ -426,7 +426,7 @@ static bool gdsc_get_hwmode(struct generic_pm_domain *domain, struct device *dev
 	return !!(val & HW_CONTROL_MASK);
 }
 
-static int gdsc_init(struct gdsc *sc)
+static int gdsc_init(struct device *dev, struct gdsc *sc)
 {
 	u32 mask, val;
 	int on, ret;
@@ -522,7 +522,7 @@ static int gdsc_init(struct gdsc *sc)
 		sc->pd.get_hwmode_dev = gdsc_get_hwmode;
 	}
 
-	ret = pm_genpd_init(&sc->pd, NULL, !on);
+	ret = devm_pm_genpd_init(dev, &sc->pd, NULL, !on);
 	if (ret)
 		goto err_disable_supply;
 
@@ -645,7 +645,7 @@ int gdsc_register(struct gdsc_desc *desc,
 			continue;
 		scs[i]->regmap = regmap;
 		scs[i]->rcdev = rcdev;
-		ret = gdsc_init(scs[i]);
+		ret = gdsc_init(dev, scs[i]);
 		if (ret)
 			return ret;
 		data->domains[i] = &scs[i]->pd;
@@ -666,7 +666,11 @@ int gdsc_register(struct gdsc_desc *desc,
 			goto err_pm_subdomain_remove;
 	}
 
-	return of_genpd_add_provider_onecell(dev->of_node, data);
+	ret = of_genpd_add_provider_onecell(dev->of_node, data);
+	if (ret)
+		goto err_pm_subdomain_remove;
+
+	return 0;
 
 err_pm_subdomain_remove:
 	gdsc_pm_subdomain_remove(desc, i);
@@ -676,19 +680,8 @@ err_pm_subdomain_remove:
 
 void gdsc_unregister(struct gdsc_desc *desc)
 {
-	struct device *dev = desc->dev;
-	struct gdsc **scs = desc->scs;
-	size_t num = desc->num;
-	int i;
-
-	of_genpd_del_provider(dev->of_node);
-	gdsc_pm_subdomain_remove(desc, num);
-
-	for (i = 0; i < num; i++) {
-		if (!scs[i])
-			continue;
-		pm_genpd_remove(&scs[i]->pd);
-	}
+	of_genpd_del_provider(desc->dev->of_node);
+	gdsc_pm_subdomain_remove(desc, desc->num);
 }
 
 /*
-- 
2.56.0

