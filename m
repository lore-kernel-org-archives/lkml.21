Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207099;
	b=zeRGhlo3N1/M51DUrtx00NDUqXFifzcjED5iy+ivhBOyo6IrP4BNCFB/89zpMl2LCHt5
	 Iz2YPAKzNOFL0Z14jI3JzKHij3OgRW4fbUY4szQ7yoy6PVig6/6Vc8L/kA2BdL/d8BCol
	 uREIluTEmE/tJP+wcnVoMFSYF6nQ+LKzewp7x1qYDjqCYWQuNFtdGJchiRTes2PN/Gv8U
	 a7GDBP+JEJkGLP/SLKv//m4NRuN0rF9daYVZVsb4bH5Q70qd0VWte3AzmNuvx/GqiINjm
	 z7qfc4ODVADHYkYfFWFCzfb33AdzzOeuvT+uL8JP+LCe6r8/U1b5UJwZ3XGrocPXLpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9UhrXKkKaAudJ9f2mT/Fdlev45Uybajepy+RF2SP61U=;
	b=kGEdYBnpNm95ua3KuIJmdH6th5AdZe2Din1KNuODgIHhQiFTD8G19foJifGafsjUG9kx
	 4TaxNEGfYIM1d3ZvUyBzJM/d5OhEOQraXeumXwND4Rq0lTPXRghBZhbKlarmJ1VXfSpAk
	 b4S72x1OruJ80U8XlPNVST6qgEmRzAcucogSiEiHKcLkQwiaIGRrc8WId4sFVePUIIoCA
	 rr/D+9yrQcK4aEIWdjmayE3r1CidQY9CpN6qgh4T9q42D7fQ0dQz+1hiz7Uzv1w8pbOXy
	 xoPDyDKBq6S+yfOSk8xe4GGR5EULkXgWPWAcx1tCKWj8XT6Q73dHHn6/vYcqtdkWdzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k6vKNyI1;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 530C9606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:24:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 530C9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k6vKNyI1
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38699cf08dfso17973193eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:24:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796207098; x=1796811898; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9UhrXKkKaAudJ9f2mT/Fdlev45Uybajepy+RF2SP61U=;
        b=k6vKNyI1AigF675kmpzc885IMG30r31VJ0jLO786dFr3gva5WV0/cR2GVWbqGT/Tt+
         4Cl/SBCNZztwF2eequhlftIxZvzkmmUHPqDmuoS/nYRS4qSElIffhK2wJgBWVyDKgNPg
         TQnkKinfUZFrhtORVQ4jBDiOItyvjiCkc6kEOqDDhCXJOOAB+hhGSt4Ye4U7lc2Kg1a2
         UZ/9GltCvW5cV4JhIa6C0/A7sqdh2becOEfnE3b5X+0A9t1ytBIbOHHbT243Fpfu6mw8
         Y2gsomFOYO0NQB4+X2K5knpFp3SCws+4Q0RF6++M05tLMAEAySe1DFQTNTpjwUW0zEjs
         61zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207098; x=1796811898;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9UhrXKkKaAudJ9f2mT/Fdlev45Uybajepy+RF2SP61U=;
        b=z6aDp3LqCrPFsGn3Fz2bqETLNRzlLiMepAIzanOTmMyCIQN9/TSmFH7IVmpusXdRmT
         CCJvGplWpsIcJqN0ci6G7rPhAvP+QkeG55kGrqLzKanc3hYkW7qKTn7zDYCf7fYuMTWj
         hcIz4mKOKUFcJMu15bdRkuyslZphFneiuEZKuIs+tIzHoOUP9/OfelR6klVgOmb3EazX
         uXNacOpWA7vgZ/WMsJk08rwill0NxVrm6n6x0Rh9+Ij5s871eGOXTuFwV6KKtRNgd0sn
         ClI84vbT2lhGTm7/5EP9k3xeVkIRD7WmnSfbedkNuDq35aUWNFdYHEOL9LPZQE12eDd+
         uo7Q==
X-Forwarded-Encrypted: i=1; AL+hErEPIOuNJWSbG3B3SEW8bPWwQC3wcCnAFHrTw6edkA3RihB38C+gLG+owZlbuBmTGoFMp8UhipDMKNALi6U=@vger.kernel.org
X-Gm-Message-State: APuU4Z88PWmYg1Q/x2eMmjSpqUuPW7PnNHPkQruEbei9B+trTXgcZ4V8
	UJHzyXjj1cKnZp+IrUV3ilNyI7Q6/JiuIIjoJpzpv09wM3Cboymy3g1xPsY//Q==
X-Gm-Gg: AZFdTZeSF3iNuIS8nUfVPxS7wz3hL1ZxMgIb6XtDvL1MiSNG5ssFrRwwXo7VulOXV9R
	XUaBnOPkrcVuahRnDYMgAB2NNyL+SCreO4Xyk2mmI3pvFfCDtl2RfBUBXHQ58aySRUhMSPKzxco
	idNM9rsBWIOURXxjRCSUeBxcmnkBnvvc874Bp3jTrzRrnJh7n6S251ePIVfCHwpmgZAp1pqkmoN
	nQeAr1oEe9sRfZpRSyBN9DnDTzFeAV2U4GmkYB/Wl3+UmecameTbPUk352duEU0rmOWxExc+W8M
	YyaI26JReMaO0lRBoAtXJ07hKdNBRz/OJqrgWur7Vm6lZkvEHuKfDPAAKqweu8YjJfM7ncuMjzc
	p6guLft7H95YyhJSWosxUQ6qxnFQ8jbSnq7fYgCzj+p4PAnfIWxfShD/8YylR9D/CCClWe96REL
	dHF2Rp8GJ24f8sOZuyz2FFSvlPtPVgWGWWcyYg7feYvvgh3AOpRCaxPFckH5o9Fd+GDgkUt9VDn
	hwbCqorfFOC7T7WwLMpmWr/dh9rbzuIwl+WxxPHBc4yxj20MO7kePQNSfIvxtEkcPkBz2cVl1lE
	u5XWIq3dGYgLzjHcBKDlaeKCvo5cgs6cwBp9GrjNm2d22n/YOwQ0
X-Received: by 2002:a05:7301:d183:b0:386:a728:6c11 with SMTP id 5a478bee46e88-386a72872d3mr33725825eec.17.1796207098396;
        Wed, 02 Dec 2026 02:24:58 -0800 (PST)
Received: from localhost.localdomain ([103.177.252.234])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm148606136eec.11.2026.12.02.02.24.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:24:58 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: sreekuttan2156239@gmail.com,
	cix-kernel-upstream@cixtech.com,
	fugang.duan@cixtech.com,
	gary.yang@cixtech.com,
	perex@perex.cz,
	tiwai@suse.de
Cc: linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org
Subject: [PATCH v2] ALSA: hda: cix-ipbloq: Fix runtime PM handling on probe failure
Date: Wed,  2 Dec 2026 10:23:25 +0000
Message-ID: <20261202102325.4818-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261202094026.4432-1-sreekuttan2156239@gmail.com>
References: <20261202094026.4432-1-sreekuttan2156239@gmail.com>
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

The driver enables runtime PM before calling
pm_runtime_resume_and_get().

If cix_ipbloq_hda_init() or cix_ipbloq_hda_probe_codec()
fails, the runtime PM usage reference must be released.

However, calling pm_runtime_put_sync() before freeing the
ALSA device can trigger runtime suspend and disable the
controller clocks. The ALSA device cleanup may then access
controller registers while the clocks are disabled.

Disable runtime PM first and keep the controller clocks
enabled while freeing the ALSA device and card. Then balance
the runtime PM reference without triggering runtime suspend
and disable the clocks explicitly.

Also disable runtime PM if pm_runtime_resume_and_get()
fails.

Fixes: d91e9bd10125 ("ALSA: hda: add CIX IPBLOQ HDA controller support")
Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
---
 sound/hda/controllers/cix-ipbloq.c | 23 ++++++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/sound/hda/controllers/cix-ipbloq.c b/sound/hda/controllers/cix-ipbloq.c
index f73d6216bce3..10ae8729c312 100644
--- a/sound/hda/controllers/cix-ipbloq.c
+++ b/sound/hda/controllers/cix-ipbloq.c
@@ -237,6 +237,7 @@ static int cix_ipbloq_hda_probe(struct platform_device *pdev)
 	struct cix_ipbloq_hda *hda;
 	struct snd_card *card;
 	struct azx *chip;
+	bool pm_ref = false;
 	int err;
 
 	hda = devm_kzalloc_obj(&pdev->dev, *hda);
@@ -284,21 +285,37 @@ static int cix_ipbloq_hda_probe(struct platform_device *pdev)
 	err = pm_runtime_resume_and_get(hda->dev);
 	if (err < 0) {
 		dev_err(hda->dev, "runtime resume and get failed, err = %d\n", err);
-		goto out_free_device;
+		goto out_pm_disable;
 	}
 
+	pm_ref = true;
+
 	err = cix_ipbloq_hda_init(hda, chip, pdev);
 	if (err < 0)
-		goto out_free_device;
+		goto out_pm_cleanup;
 
 	err = cix_ipbloq_hda_probe_codec(hda);
 	if (err < 0)
-		goto out_free_device;
+		goto out_pm_cleanup;
 
 	pm_runtime_put(hda->dev);
 
 	return 0;
 
+out_pm_cleanup:
+	pm_runtime_disable(hda->dev);
+	snd_device_free(card, chip);
+	snd_card_free(card);
+	if (pm_ref) {
+		pm_runtime_put_noidle(hda->dev);
+		clk_bulk_disable_unprepare(hda->nclocks, hda->clocks);
+	}
+	return err;
+
+out_pm_disable:
+	pm_runtime_disable(hda->dev);
+	goto out_free_device;
+
 out_free_device:
 	snd_device_free(card, chip);
 out_free_card:
-- 
2.55.0

