Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005891;
	b=elrYWTmzT2M662uz24QXK+UZImPMn0wAq0zIOZIx0hx7bIPWq1B36hfgGSRqCs0ygP03
	 DkP/YIZphNtHC3O0+YCvJ1Lptc6cihsT/CXxt7GaXTzeH4LKB82cKMeb4Y3RtcvY2iB4+
	 2/+uYfQg20hKb/HucnXEROybH778VqTTlZBkanEPf5XwHhXVvyjzqkeRr3mvu0fcWbJlw
	 L/WH9YJgoUPKQ+qa57lTZ5mVagUNdrFnVkU1USc7UCxbJLNqSiWL0BS6vMnm9LvoHEsLP
	 ainQcWXcMD+700csV2Hck1cib2zctHDwE9sL87a9U5KmT7ZaoD1/A+asUsZ3KZBeQ/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OU7Q1IkLvH0shzheLgaPrKe3jwHCqcF/7QeTyJtSl4E=;
	b=Abk/JCO1l+h+m5U+mB/fNyxcJN7Dext0skJCdY8vl7Ptm4O5Bv1baRAAQyZwKvlydIH9
	 9Z3O+vkgGgk0dO27ok2V/KkOskMM9xp8Z95FseKcH7YStVb7zBAA4vC1uo9EC9ApskWng
	 ti3+4QXG4pBB3Ki+Z3s6jBYB13nLpMMH51OsbBYphpEOrtXlaomsCj5cFOEAXnNzj08H0
	 17RMrSzBrkwBq9bMZcJNTVD2+haO+snecMC4tjCotq59cKJP/LppVab8/5MHOhboqJ2dx
	 ViQ7/tcN+aBx73WvQigYoGZnfPUmVheVCbAttO2MumZrRCX8pZYDEKQyucMjj1ppUXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wCC9EpW/";
	arc=none smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 044D9606A681
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 06:04:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 044D9606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wCC9EpW/
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-5876ee16bb9so841132b6e.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 22:04:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798005890; x=1798610690; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OU7Q1IkLvH0shzheLgaPrKe3jwHCqcF/7QeTyJtSl4E=;
        b=wCC9EpW/ZB7TkycUBegNVZht6ksztnV6RKn/wwuTuewat0eJJTEEHw9IWvoljUrfJz
         tNExmO40kt0oxDLGA6Xg0VNxVsc0aTicZUU2FlhIOsf3I6gjWvpvM96o+n/O9z3nv9mT
         msV0cDEvlkq5szwsnkRiq9pf6N2ER9fGfZWremXSueeyunj10aM8jnUlWvdmci7zTVGL
         3s4iN7g6AlXr/H5kl6oIWd0TAvNbddfbHjlP1wSCkeThvikHu8sARJfqobeA3e+rrRvz
         Hnx1rJxQXK6p+7ql48E1IwNLYdcfBJEptu5tUb0tvxIHvMEJX9+70FiGQqwuYOYvBdl5
         PeeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798005890; x=1798610690;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OU7Q1IkLvH0shzheLgaPrKe3jwHCqcF/7QeTyJtSl4E=;
        b=gtjBkfJdIO30/PCYVZAvy/yEMDjOnZfqOkQO7QaZeAoWfFhF0l1WD9QC/lYJuS9wCQ
         Xj59p1OQXV5jDHegCyegybKmM2mkVaagdwvl4R22jL84zij/mukkC40m70Nqgui1paJF
         gI8pbjITiq6/z6DEcowIErGQ3XLdi4pFl2LRbtZpAeinMlot3vG1JbV5rKfUEq2U0ksm
         tPXkmIRS47tyXOC97aepeAW5XK3uNvPTsSji71rHsCXysnEK1fGzqW89u8D5KW+axPbA
         saTmwuq0adhVuKhW/WWizoNBGHYbe3Bsoaf28YH44yPvCH9zPdpvbDtlYfFw2Qg4hHYG
         xzOg==
X-Forwarded-Encrypted: i=1; AL+hErGfld786iz/MyWxuGeICFfwIsn3n4y4gU2F4w97q1eezNrNTbQfhC7tNmEkmtOHANVB9xQKRfZuizZ49/4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+0T04MkbPBF63wyhheb5OJye3qpeU1PGogt94vfKtnW3Tokv3
	vMs5XeAD8Qdq6PXzv9fB+scyOGDiKEWik4eZPzC6iqG5vQE3rVP57oz+
X-Gm-Gg: AZFdTZcxBOO4d4cgWlCOA3hwfcTF1Q9nrj8W8n4Sv9nACwD7h4U7O9nrDwHlTw3RyU6
	Sf2ETJWcZ8GSF28QlrvPZYLThnwbPCH+9J012YZnyuizz9b4J9DeByRm8ly9oeSd4wtRpt9JLBy
	zSfRH7RGjcwzeAK/6Em2DXLtDv/Qtdgh0GY8431mz7VQ154c9zbb6a9SQjRVAMCMeq9W6usLUXM
	DWJQN6+wJvPVrfuf26zpuUUuFicZw71wwkHJK05a9SB9U/6we06XKgPfEwC/29Y1Mpi7cZdeW8Z
	q2zgAFuCoDnEegNZT5Mgdd250+JwrX9WOj9K1WWVi/F1hVasnTS3xxZVe7/MFwLqEx0faSUWRSx
	+eKLyovbzAhkqr4gG0NXGtKqmjfZxmCkxr02/svrCYJDVKPNp6GM9o0+CzfvyQkzt2jFypHnLn2
	lXl9TncOeyktwbYkhSgokqTTjo82RcVaxTiE1m3RhmT/2jBba9/0hNWC4AvDgVU0JM/uZqE/NwF
	hRr4akjRndnB2Or6M53wly9dvhLaYuJg1BSMPA9FksswK6YpwGtR7eTFZ8n7haE0EvubW83P4Au
	mjK2DldEYzjuJkGgrdzDrG7ErBFSXiT4dUDHhn4hHtryQaJZ83rLrWVP7HPBS2DY1Q57oPn0O3c
	Cmgxr2gXZQojq/WjLLxOs/deIxu+/fyszT2Jr2FKTTGMSVuveCD7imyEJLj5b3MZotHUyBRh0CO
	dRtk5z4HchKp+B
X-Received: by 2002:a05:6808:bce:b0:587:a8d9:c7d4 with SMTP id 5614622812f47-589a3ea4799mr3274144b6e.10.1798005889939;
        Tue, 22 Dec 2026 22:04:49 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5855fce4002sm8851113b6e.0.2026.12.22.22.04.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:04:49 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Gary Yang <gary.yang@cixtech.com>,
	Fugang Duan <fugang.duan@cixtech.com>,
	CIX Linux Kernel Upstream Group <cix-kernel-upstream@cixtech.com>,
	Joakim Zhang <joakim.zhang@cixtech.com>,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 1/3] ALSA: hda: cix-ipbloq: Free the codecs before the controller
Date: Wed, 23 Dec 2026 06:04:19 +0000
Message-ID: <20261223060443.2802765-6-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223060443.2802765-5-oss.patchbox@gmail.com>
References: <20261223060443.2802765-5-oss.patchbox@gmail.com>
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

The driver's remove and probe error paths free the controller before
snd_card_free() unregisters the codecs. Codec teardown can still send
verbs through the controller after its CORB/RIRB buffers are freed.

Let snd_card_free() release the controller along with the codecs. It
frees the low-level device after the codec devices.

Fixes: d91e9bd10125 ("ALSA: hda: add CIX IPBLOQ HDA controller support")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 sound/hda/controllers/cix-ipbloq.c | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/sound/hda/controllers/cix-ipbloq.c b/sound/hda/controllers/cix-ipbloq.c
index f73d6216bce3..accab933f4b2 100644
--- a/sound/hda/controllers/cix-ipbloq.c
+++ b/sound/hda/controllers/cix-ipbloq.c
@@ -284,23 +284,21 @@ static int cix_ipbloq_hda_probe(struct platform_device *pdev)
 	err = pm_runtime_resume_and_get(hda->dev);
 	if (err < 0) {
 		dev_err(hda->dev, "runtime resume and get failed, err = %d\n", err);
-		goto out_free_device;
+		goto out_free_card;
 	}
 
 	err = cix_ipbloq_hda_init(hda, chip, pdev);
 	if (err < 0)
-		goto out_free_device;
+		goto out_free_card;
 
 	err = cix_ipbloq_hda_probe_codec(hda);
 	if (err < 0)
-		goto out_free_device;
+		goto out_free_card;
 
 	pm_runtime_put(hda->dev);
 
 	return 0;
 
-out_free_device:
-	snd_device_free(card, chip);
 out_free_card:
 	snd_card_free(card);
 
@@ -310,9 +308,7 @@ static int cix_ipbloq_hda_probe(struct platform_device *pdev)
 static void cix_ipbloq_hda_remove(struct platform_device *pdev)
 {
 	struct snd_card *card = dev_get_drvdata(&pdev->dev);
-	struct azx *chip = card->private_data;
 
-	snd_device_free(card, chip);
 	snd_card_free(card);
 
 	pm_runtime_disable(&pdev->dev);
-- 
2.56.1

