Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796300030;
	b=njD6buoDPq8osV2xeqvrwBoLht+87Q5akBIJn7E29zU9n9MHEUqgJMVY4eZyJEGd5WHH
	 fWUWYr5LQInhfVPbYBcPNXXLZh0G/7T0Vf58RoaTxxl7vccnWpjRxYHEBPwwB/I0IGrU1
	 AqkmQicxOibq9QtonzTEEeBwXI+YLSaUovm0uOBP95DgMahrEhonltvfph4h3wmhvXbnZ
	 lX1+CEi0nIpiY6LC27g+QhRjX1ZnWAdbWsj9HM2PLEa2G9Rg/GM89SM2WCVa+nDl4TC79
	 weoZVtNmIeGrntZpq1b4DaFuk5SdQzvTv5k73PjRyFaPVupfJBUuwXO3QlhARNV3log==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300030;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=hVtOhPclOmelV9npbjBA9vdcaNrO3eRsj4ShE2fW+JM=;
	b=pF+MUO7NoBko1xFsdnRknCbofzbDfkTEN7ePIMNuNqdpvjs20gw1nyGG/Cq3uviusUCB
	 3RFZfqxshoupHgEaF0sFazaLUIB4i7ZfU42e5oYEqY+ZvLdtwi6DyDWeOvy33HGv5B0CV
	 3QGG6IeZreed+dbn8CzXl26/ZrPE7npi+SmgykDUusRiis2flNBW2BK0ofWSJJfatLojg
	 Z0j6s8j+mPPOMuaDuHpc8ZRIVZzEPg0t4nml+JCgebKhJQqyzUME3Kk3XHtLY+Ic+MSP3
	 PC11S/QttDixCbfW6MgkAzrVX9SBl2OzlXjYQcKMIdONfGXaF5oEVfYJ457OQmdQ4GQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xAC2kxFV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D4B7606BCF2
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:13:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D4B7606BCF2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xAC2kxFV
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b502b9b702so171369637b3.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:13:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796300027; cv=none;
        d=google.com; s=arc-20260327;
        b=iKxzukF0kaGPANrA2W19uXctiayrxFvv6rO9Jxr1KA5dQgPy4Albzp8QUmBFK0ITEj
         GJqdVug1u0pNa6He0kfibmnDEJyUbQE+yIhvaWZVA5HRL9X2PKjaHSz9mCx1efgJ0iGm
         1deQz9I8E462NboHYYg4iLuNJ+jDn/FfTRFUYanzBL+96QvYRWH8TeCugfunPI6iq6+g
         y9xLRPB72JIo8cxFvI0beFsk/CDZEoCqe/T862uedur+p5pyM0uLKszuc1g3MwHODwnL
         J56f8hCZ4IJfJN0aQuwTrsX/Vk6F58T3Z0Q+zmv2JyTcWklLvVY44N4aiu4Zqn/Lhyus
         gp0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=hVtOhPclOmelV9npbjBA9vdcaNrO3eRsj4ShE2fW+JM=;
        fh=U+URyZp7JSJIt7PKZC0jWL+sqgVsSQudYbNT69EwNxs=;
        b=tCOjWSII/5FrAO1Swd/mTvL+G1gM4bfQ7U2fALKI9WGMbfX4J/q96/w3b5SdRE2lsp
         cvvjZ+IAkyayBBjvBaY+uTXqpUdYurUPht45ardnE2MdEdaldVD4d80+GD6668WvwXz3
         W0qeDk/M0GNi4uJApGlintMSNn0qwyPywbcq4yxaB0gSdDUiQ7jAxIjnr4rJBQ5hClBO
         e/5sHaFZk+j6LPsEBtQJaogkGwkwkNEQcgcXvJPoy53BUL1W2jLeJsV59tGbFTvJc7KX
         sRKDc6xjJGKnyR/nexToOW0mNSFe0UsCuyzRn5IsRGIrCkKDze6v1+D64iqrTdYWz8we
         ThyQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796300027; x=1796904827; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hVtOhPclOmelV9npbjBA9vdcaNrO3eRsj4ShE2fW+JM=;
        b=xAC2kxFViZGEQdcTLC2tMnW0MNZ5Wab4iL467TgF4REdOgjan0+voDYDP5tHx/bZb3
         icJqiz663DHNu1cs8KzN9rgj+ufjQbGHfdMmU1jEgZDJMJjffXaBHLLzUbtAbw/S041w
         f7Bd7IDyAiuY+i9bBRVrKmE1ns3WI39iUKT7VNLPFqKc/vk/AcbgkTVlUQ56p4Xl4lmQ
         6E+v96PgCGfbkwYiMECJoddLrBr5Z5x/6aaxiE/hOCyfp3RIn1YatXQoNKz5slYe/F+g
         nFQtCpHU8rhTd2nU3Y2KjN2WUksxiuratvX+6aVUVKIEtj+0ViGrVXnIJaR9mg8/y1JO
         KL3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300027; x=1796904827;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hVtOhPclOmelV9npbjBA9vdcaNrO3eRsj4ShE2fW+JM=;
        b=dJkymm5PvdYqVqrBWLHjyX2TjkM8kkuEKclUxcuSSKWFVWBhJZ6TL7gkgd4izE/8Te
         +ci/cb2klAou14bCK62KXGHia3lVRoYNpfT0M3kd/LJED6Zxm5FyGwx4Ud226N+U5JXt
         7WJvlaKXyiXg+Ge/u6vTFo5BEO3zGyn7tODIVDED/Zc11mdhktwCj/uxUTzU4CHIbQAm
         U5CUM6tKVKOPB1RpQrvF8m3g61mBc0i1cw3sNB+ADx57abf+/Lznw5quQ/+/s+tWj3zy
         wIQAJTwALlIFsgLBi7H+Q8OcuB/quTyNpimvs4NhsbRI7rLKC5UmWH1zns4ZXuVfo93H
         Wgjw==
X-Forwarded-Encrypted: i=1; AL+hErHKgOIWHIwhjvZSq3gqZH0yRu6a8cy9hv6sLemtioC+l5hhXjE8QHTiwbcWpWqIz15p19nL1mlaCyTRYBw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+gShm74TYtygdG3SXmSVCgkmk97Jrc+u/TXDbN7QhiGBeG60yr
	JRgkSf3qBVds4hFHM26ehre9M+uKt/MxkO5KplBROzgqPGA3ffAF2GaVsnyetjjhbSeGvwkie/8
	qrE2jYPzH8SJobUdyd2YBzkxROjVXxso=
X-Gm-Gg: AZFdTZcoA+D1Lvyv+oTEl6hbH9kPZ3DeRdT3aWlUBiLVVYBI+zY3rxRWcnEIYvQu4Sp
	xM+j+Mwx5DEvAiQYqROLCDhSdLysW5vsO1LeYycI3fKVKaAiJZdvHiik1N/+D7Cd8isGnJyN7gj
	7vyhda/eYYk56rUkgdwo2edwq8Ho29iHpJRyMjp79PtSG1jBXvZp2gDO4+ophj/Tmbw4tBoaMC/
	6eQ+R2uSSg0FfTXjGf6nkhXJYQbt18Tql2Ji8vBTODVieKmRIurjKoHnjVej75qhJH7wFvI32gd
	veVbcE1+3Csbho44RhwCeM/Lw2WNSExwmcekA42Grht9IpVYsSXgqT/suTpSExAdBFjd8mRRHv5
	tRRQHSPugt6xJX57UJvNrTQz+bqMicVpmPxVI36VTlOmk4Pm1xL7gmCpEyQ==
X-Received: by 2002:a05:690e:1449:b0:67c:b95:6753 with SMTP id
 956f58d0204a3-67df451a476mr18690854d50.146.1796300027629; Thu, 03 Dec 2026
 04:13:47 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 3 Dec 2026 04:13:46 -0800
From: MuXian Chen <a18165943161@gmail.com>
In-Reply-To: <CA+gYdc1KpQwGfyd6zftf++yTSu3uQxdqCt4rh7vua9OKQR=RVA@mail.gmail.com>
References: <CA+gYdc1KpQwGfyd6zftf++yTSu3uQxdqCt4rh7vua9OKQR=RVA@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 3 Dec 2026 04:13:46 -0800
X-Gm-Features: Aa3M54ou516D0Hsv4E8-xLOvwf-YnvPjT7kGa2d-zsKI2bLDKPvqS14mfDvUG4o
Message-ID: <CA+gYdc2VCQqyXKCyT4HtfHPzwL=V2KCKmkYdq6TcM6CjD=NPJQ@mail.gmail.com>
Subject: [PATCH v3 5/5] ASoC: amd: yc: allow forcing the ACP DMIC decision
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Mario Limonciello <superm1@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Board detection can be wrong in both directions: a board may wire the
DMIC without being listed, and a listed board may have it disabled in
firmware.  Follow the snd-intel-dspcfg.dsp_driver convention and add a
read-only module parameter so the decision can be overridden from the
kernel command line or modprobe.d:

  snd_pci_acp6x.dmic=0  auto (default)
  snd_pci_acp6x.dmic=1  force the DMIC path on
  snd_pci_acp6x.dmic=2  force it off

The override is applied inside snd_acp6x_platform_has_dmic(), so the
flag handed to the machine driver already reflects it.  Forcing it on
initializes a block that shares its clock domain with HDA; that is the
caller's choice and may break HDA on boards that do not wire it.

Signed-off-by: MuXian Chen <a18165943161@gmail.com>
---
 sound/soc/amd/yc/acp6x-quirks.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/sound/soc/amd/yc/acp6x-quirks.c b/sound/soc/amd/yc/acp6x-quirks.c
index d6df3b8..6a07203 100644
--- a/sound/soc/amd/yc/acp6x-quirks.c
+++ b/sound/soc/amd/yc/acp6x-quirks.c
@@ -18,6 +18,17 @@

 #include "acp6x.h"

+enum acp6x_dmic_mode {
+	ACP6X_DMIC_AUTO = 0,
+	ACP6X_DMIC_ON,
+	ACP6X_DMIC_OFF,
+	ACP6X_DMIC_LAST = ACP6X_DMIC_OFF,
+};
+
+static int dmic;
+module_param(dmic, int, 0444);
+MODULE_PARM_DESC(dmic, "Force the ACP DMIC path (0=auto, 1=on, 2=off)");
+
 static const struct dmi_system_id yc_acp_quirk_table[] = {
 	{
 		.matches = {
@@ -857,6 +868,9 @@ bool snd_acp6x_platform_has_dmic(struct pci_dev *pci)
 	const union acpi_object *obj;
 	acpi_integer wov;

+	if (dmic > ACP6X_DMIC_AUTO && dmic <= ACP6X_DMIC_LAST)
+		return dmic == ACP6X_DMIC_ON;
+
 	if (!ACPI_HANDLE(&pci->dev) ||
 	    acpi_evaluate_integer(ACPI_HANDLE(&pci->dev), "_WOV", NULL, &wov) ||
 	    !wov)
-- 
2.56.1
