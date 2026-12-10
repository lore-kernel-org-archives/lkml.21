Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942263;
	b=QQk8HQI7/Z56eMINerKn82r7J6kl9euO3gBiyTzrrVlbx2b21uLcoqYROVhgkF53wOck
	 HbuJMh04KX81QXL6wc81OO/c+s41WT5o5HqPu28leYGRVoztk30sEWpHNU0tN5tQDySOS
	 ttKy/Mrkb4vEF0r2dNAK/HiyJIlXqRs6bENq0YJoPU+jUmgk1tVQAKmCw3ME1WI4/aBNH
	 Dl/QkSaOXm0xZj1hUGpRFKr5Kt5fLyNRYlc0i8HSFrjZFPyV4snQMbIOreSBaQIHIz4SG
	 gQZ7wSuaYsnct6+CQ5Kme24c1tBoz/rZVWeTBN3CvcPLzw79Fy8Kuy8FrTXnuSD/52A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+yJGrBReYmymf1PSKFfp2u/LrIEyrsbVv/I91Oqm2Po=;
	b=mJPG2zgcYQRTv1f/GSqjrIN3ubUN6WSqmfyLakK68jovdga3HDb21NbBtfS84iuVOUbi
	 QS92q/EZzkCZtbkESWf0/Gkr4ttf84OXSKftMoQgWDgwbBYhCMUpVFBM6eW9YMvUJyFxm
	 Y6VetLxzD27ahsKAj3RvkZpqd8BJ/JKauML5n6LDUCKiRXTpHkIDDtb3IZSb9qd/TegOM
	 5h1MERIU3qaY8xGAzhp57RtI32PC8v+0n5tKf82Q1hlpnam9aBkrPkcuMtGUxQiX8w7SO
	 egFrI58ZMlvRdB5dE55vj39AvunLLP9TQZFS0rqup1mopdZ8Lk2UAfDvNFCO2iGberg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nIQhWumj;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71A27606A6B2
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:37:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71A27606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nIQhWumj
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so790855e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:37:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796942262; x=1797547062; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+yJGrBReYmymf1PSKFfp2u/LrIEyrsbVv/I91Oqm2Po=;
        b=nIQhWumjaQJ8WoksYjHNgPVt+vh7qIQQ0nSDYAWiHE9yyp8soQ+h6CsVgpsqpRN41E
         REtc2fOkt/bzjW9MDKwo5vWJYoPO/8k968ksLvxfwFKvcGuMNpO1EVZFjfcnMLyDxrRq
         toFswkGk/bUI6uYj8q3qlkH+uRUuSxxgod+TPzoF9gWJefGcU3TyPJYmWgdcu9DCz0qm
         zLoE21+zDZyUjytNZcMoVAvJIakiO3SFqYj5FOpQmnaqcmBb6ZCb8QPxP5dGlB/ljyuB
         GP04+pbtyB09NHpfKsw1sw+wB4iJLaoY4hFVSNe1Na8edqRH1+YdHJCYEhqTHYu6Umea
         pzug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796942262; x=1797547062;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+yJGrBReYmymf1PSKFfp2u/LrIEyrsbVv/I91Oqm2Po=;
        b=Z3kY8Knkc562qxCw+XlRXQL7tMjZI2KmTNRmRiPBU6uTdO7Tmgygnv1uFPMIuTtMfW
         v+oaNnYSITr8A0cRh4m0bFHhgJGc6jB107Z60AjkznuRNET9uPFTG/rAdlAbsChDMtxW
         lj8fOtVtMk3CtJ3oUuO9saHKrRZwVdiJXnYxaiVD41hEpSC5rHSdpaO4updpS8+OI0YY
         h+rh212u4LKVAacnM0oA793twqvXdVIlTaNnTUxAdXhtKXAlS/C+/boejlcT0M1tF+Bl
         /RIpTQN95LOcspmN7fh5NA9TyhLVx1eHNZ7YBqT3gmdJtBGIpvcD2WW1ElL8Y7dE975z
         vpiw==
X-Forwarded-Encrypted: i=1; AL+hErEQpeeNn8200f9BxddvXReXM+zN6kMhyrOcFbL7tnl8lSM9TnwBmBbDQw2mszHSz8HIuiI4GDogpqtOxok=@vger.kernel.org
X-Gm-Message-State: APuU4Z8V6X9EO1Bw2VEkDYqnFlGKKw3/ktlLHYXCzB4B3cnQxFkKrSxj
	Z6g5yW++r9wtLtqHoCYfVccW8BZ5PECTS/pnxBNoLUA9L3UDU4kWC91M
X-Gm-Gg: AZFdTZeNiyijTMO43DirLr5OoVs/nnrRfqUIOAdbzSLXMuPujEVp/G46jN+/yj/FF28
	6nm5xPTN7kGW8CVXLdRZpwlhCw+qgVDB66mCBjbIO8PGzraTiF1zqxZiqUJqZEZRNQNdp9HAP2+
	gBys6lGdqg8aUEfqEd2l+/4LWgkIZVhBSxrcvDn2a7cpucmsHrmpTdh2Vhbofoh8g61OziChpZ0
	1y2Icy9/mywwygapLPnNnHSGGCyRrtkbHQZvrnSAMrt1drD88nv3SpCBBDj5R4KAItndAOF/ofl
	sNlWEO5GF2SWnwkcd8sD+II6eRHArdoOpcoZoydi2ViQoOp4UmdPyZ8Q49ZfsSEKNs8AuppHdKA
	QhT6on6Qf1sFO3hPcO105mavOPjoyYmeyld+pDmT2VavSgAj1Vj0dsxDtdOrA5V7G3OlihANOWs
	HSFSDi5UOFZoLp5n0P83eOCl69VKbXjKkGl/G9RGut3wiyWyuut2k+Gusw+JgPwZ2MifScOQ/+p
	XIyIJ9Ic+y+mb7T9zPB2JSDWYcaEFU558n+VlrvMc9/5U46B++iIs5DFFdQ1FKEGHA7eK6oyYo/
	Q5WG6q0ujCUaodsmKzMLQm7LrtDPhNabpUUENfU0GBATWU3w0sDBGVAnN8wlDfx6chhGhXaK9W6
	HOCKcGAlcDpVhr8G0AwWrZ7wYcRBfVn71JrKxvDNfgqc=
X-Received: by 2002:a05:600c:8590:b0:4bb:cc50:1ff7 with SMTP id 5b1f17b1804b1-4bc282a1f6emr8002405e9.2.1796942261734;
        Thu, 10 Dec 2026 14:37:41 -0800 (PST)
Received: from hermes-agent.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b1c6csm1190748f8f.14.2026.12.10.14.37.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 14:37:41 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Viresh Kumar <vireshk@kernel.org>
Cc: Nishanth Menon <nm@ti.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] OPP: Don't let opp-level override the required OPP of the same domain
Date: Thu, 10 Dec 2026 22:37:15 +0000
Message-ID: <20261210223715.3899989-1-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

Since commit e130ca9d4873 ("pmdomain: core: Set the required dev for a
required OPP during genpd attach"), a device with a single PM domain and
required-opps in its OPP table is its own required device. _set_opp() then
programs that PM domain twice: _set_required_opps() sets the level of the
required OPP and _set_opp_level() sets the opp-level of the device's own
OPP. Whichever runs last wins: the opp-level when scaling up, the required
OPP when scaling down.

Before that series, _link_required_opps() handled this case itself: with a
single genpd as required OPP it copied the required OPP's level into
opp->level and warned if the DT also had an opp-level, since both would
end up in dev_pm_domain_set_performance_state() for the same device. That
code went away in commit 0880d087c98a ("OPP: Drop redundant code in
_link_required_opps()"), and nothing replaced the "required OPP wins"
rule.

That became visible when the Qualcomm PCIe OPP tables got an opp-level that
holds the link generation (1-4), which pcie-qcom only uses as a lookup key
(sm8450, sm8550, sm8650 and x1e80100, plus the hamoa pcie4/5/6a tables in
linux-next). After link training the GDSC of the controller is left at
performance state 1-4 instead of the RPMh corner from required-opps, so
the controller has no effective vote on CX.

Seen on X1E80100 (Microsoft Surface Pro 11): pm_genpd_summary showed 4 for
gcc_pcie_6a_gdsc (NVMe, 16 GT/s x4) and 3 for gcc_pcie_4_gdsc (Wi-Fi,
8 GT/s x2). CX only stayed at its corner because of other voters: with the
two USB controllers runtime suspended it dropped from NOM to SVS with the
NVMe link still at 16 GT/s. With this change the GDSCs report the levels of
their required OPPs (256 and 128; the DT of that kernel asks for NOM at
16 GT/s on pcie6a) and CX stays at NOM with USB suspended.

Skip _set_opp_level() when the device is one of its own required devices,
as the required OPP already sets the performance state of that domain.
This restores the old behaviour without touching the DTs. Devices that
use opp-level without required-opps are not affected.

The problem was found, and this patch and changelog were written, with an
AI coding assistant (Claude, Anthropic) while debugging the CX corner on
that machine; the measurements above come from the device.

Fixes: e130ca9d4873 ("pmdomain: core: Set the required dev for a required OPP during genpd attach")
Cc: stable@vger.kernel.org
Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---

Notes:
    Tested on X1E80100 (Microsoft Surface Pro 11) with a v7.3.8 based kernel
    plus this change (same code in _set_opp() as in opp/linux-next). Only
    build-tested on top of opp/linux-next (arm64 defconfig, W=1, no warnings).
    Not tested on sm8450, sm8550 or sm8650, which have the same kind of PCIe
    OPP tables.
    
    The other way out would be to drop opp-level from the PCIe tables and change
    the lookup in pcie-qcom; this patch keeps the existing DTs working. Konrad's
    RFC "Centralize the ownership of power rail votes for Qualcomm clocks"
    would drop required-opps from these tables in the long run; this is meant
    as a minimal fix for the current code and for stable.

 drivers/opp/core.c | 38 ++++++++++++++++++++++++++++++++------
 1 file changed, 32 insertions(+), 6 deletions(-)

diff --git a/drivers/opp/core.c b/drivers/opp/core.c
index 4ccce7b6afcb..da9ac18f4c36 100644
--- a/drivers/opp/core.c
+++ b/drivers/opp/core.c
@@ -1196,6 +1196,28 @@ static int _set_opp_level(struct device *dev, struct dev_pm_opp *opp)
 	return ret;
 }
 
+/*
+ * With a single PM domain, genpd makes the device its own required device
+ * (see genpd_set_required_opp_dev()), so the performance state of that domain
+ * is set from the required OPP. The device's own opp-level must not be written
+ * to the same domain as well: whichever is set last wins.
+ */
+static bool _opp_is_required_dev(struct device *dev,
+				 struct opp_table *opp_table)
+{
+	int i;
+
+	if (!opp_table->required_devs)
+		return false;
+
+	for (i = 0; i < opp_table->required_opp_count; i++) {
+		if (opp_table->required_devs[i] == dev)
+			return true;
+	}
+
+	return false;
+}
+
 /* This is only called for PM domain for now */
 static int _set_required_opps(struct device *dev, struct opp_table *opp_table,
 			      struct dev_pm_opp *opp, bool up)
@@ -1332,9 +1354,11 @@ static int _set_opp(struct device *dev, struct opp_table *opp_table,
 			return ret;
 		}
 
-		ret = _set_opp_level(dev, opp);
-		if (ret)
-			return ret;
+		if (!_opp_is_required_dev(dev, opp_table)) {
+			ret = _set_opp_level(dev, opp);
+			if (ret)
+				return ret;
+		}
 
 		ret = _set_opp_bw(opp_table, opp, dev);
 		if (ret) {
@@ -1379,9 +1403,11 @@ static int _set_opp(struct device *dev, struct opp_table *opp_table,
 			return ret;
 		}
 
-		ret = _set_opp_level(dev, opp);
-		if (ret)
-			return ret;
+		if (!_opp_is_required_dev(dev, opp_table)) {
+			ret = _set_opp_level(dev, opp);
+			if (ret)
+				return ret;
+		}
 
 		ret = _set_required_opps(dev, opp_table, opp, false);
 		if (ret) {
-- 
2.43.0

