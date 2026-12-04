Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796364158;
	b=FKHLMTbRvvuzUDoNL9veWp3T+ejkfVMusKAu5smSgT6xjNtXwtYnb2Ujl6EMgqnt9vNR
	 BADDwufoDORUJGwsGgxM243amMA1ZQ/2/IGz2Fp2v7nW0tk7JIQ6eUC3S7vW8gV6jIH6C
	 qcd83DvAKgUG4UXdFXo6Xl+8TjhUvWwIZUhR4sJ1DiFZ9rDUStix2qTov7mkzelIwgiaV
	 ot0QB4sU0fAtNaPMPokGM9JYVIzm8UJgtvYsva3gM6ndoOoIHOA2ngkIfbicgGZsH2pDU
	 +mqRS0yv21DcnTup7C/myk1WQuEiPdAFrGnTUTTkxP+UhujCmakEre6NZ5zACmQ9cbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1rD1pQOwww4EO11HcP9+MrUjO4a4UGutj2zkVBuqCkM=;
	b=boUPTwVQ/aNleYkwmJtaEl7EthOl1UTPkffeaQPHPCGHifweQ1Kn6dCpc/WtbQsTOClJ
	 RIARYTmjEVGD2irpdY4+e5MFwGK86q3pYBt8p8jgpjYVkAS9+ZaZD7fqSF6SlvEdxRe/+
	 1fN7Lj4GaIKT96dExkNOdcZRX+XtdG9Se+pXY/lmMLqB51j6k3KCFqoxVbXdBVLbMQ73E
	 HT0gkLiHeeo21iCmC1JdYVRIDiUhoo1zqVHD/Oro7dBqmBIhUMxQOPrQ9ycwQFGwvkBCd
	 6KOaLglbVtRRPkFKqmd7Dcn+Dp29WZap0C5eIdgj6weDwDqAaqPdMqU5c+tmxh422OQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="oSQt0/Vk";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E51EE606A339
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 06:02:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E51EE606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oSQt0/Vk
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b5c0d8a835so6065467b3.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 22:02:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796364157; cv=none;
        d=google.com; s=arc-20260327;
        b=OOLHVFOmKdgkWBUFyHKzg8BKHaQDh8VTG5JbaIhhIz7HghZNi5DBTsbJeuoH3aEy0Z
         ac77arPqea5IOMq0vsAeoJE0qoax6SVcWLryMMMdVVPfUvJ27VGOBuz3Bm0A6OtUaf6k
         /nX9NzIYW2lwIswfpupCbSn5ghKO+V5vU15wc/y0nQ24sPOM/ixNJO74IKFO10fE0JLg
         /vF3PoPVVYy51DcqVuv3AkwenwEcr9qkwNGKh2hosgJvG4CYfA4bfcWayX0gVxMFAKNn
         OsBZvJnvRYrzUT6xP0MH6sQf668suOPevzZJCTb/twegl4X1s2vAZoPz5pgQxpGCYo1u
         BpYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=1rD1pQOwww4EO11HcP9+MrUjO4a4UGutj2zkVBuqCkM=;
        fh=uNCGbGqxeXesEPYDCwi7kEOgzSOm9za1aDBhMycv000=;
        b=p02C63APO9eQoDXuGfKWU76VXx7XjhHa7b7+87Hkts14OkRITVPRaXcobVsiGiWNZU
         Fj7edu39/P3g3nu03dgKM5iLkaeAHmIjl5kefYJSb/iJknk0YxdMRGjdjVKX4b9KD8Bo
         wWr21XR2bo3VmkotIEpnQYI0fSpxnuJ/qcmox14qzJzmZg7tWks3NgF7ekvD074sV63W
         Dw1CqBLvpN6YygLI3ygQ3kLGTbJneQagKbGGo/+vM5OHAcXWcJfW/cPF6xEvo+rx1N1t
         wxMqDBe9wDkZTE2K4N8qYM96mfOnCEkwwUyCXd/GcEDOPhGqYqt+YUXivVAGQizw7Rab
         l/og==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796364157; x=1796968957; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1rD1pQOwww4EO11HcP9+MrUjO4a4UGutj2zkVBuqCkM=;
        b=oSQt0/Vk/U5mX4n0adgX2hXOGqwQ9xKd497ToBbZ9/14s/rTbBpTd+unC14fCnYtTF
         Lr+KCDuavAUqOvVX/rAZCnJrzxJo331nNTa5TYvOCJ8c3MTKgQ/7wE7J67ipNRJxdpqf
         CLQhC9+/GvqBDrMjz8yswiz9f8Zxd5BAiCR/A5nRi3HVvdqvNl2wexyO0mfrCuSfUV7x
         OVUdQNEqYd+8rKqxtBmyvuSpzl4qO/gY1+fDM64wPQLWLZeCtXo2OIVVXyCo4GXTTH/W
         nasiPQ84MWx/sWnP5CjEzEFlZYT0X0ZMk/WqMFHIXfIM9HIxwsElUzeN9E60FAHrZ/B9
         3U/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796364157; x=1796968957;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1rD1pQOwww4EO11HcP9+MrUjO4a4UGutj2zkVBuqCkM=;
        b=Snh4hGa5MtbiNvLy7YN5iaPcJOvQhsmOyhuEuEKZYUo6i60O8+KNLFkY0ULgJaM+62
         8b2+CAlTyqqqsvXhvU8Y7lLoElPfjqaGO2STQ8Zjjq58x9iJM6sMEixfpKprTL9xtMMF
         r5thRX1gvx5VYMiJ5P9LrnjWjamR3glXBeagqgQUsL5lzxBUgMDPcxkh7jDdMp14wsA2
         SmFhESgdnQGm9DfEV7kVSHdMMNpqnHc6Ta7brwnRgrSvJ4Ss8mCDD/btQH1WD1nvt7SN
         nHJ/oQ7whB900S6UmdVrL+SyZ+Rzetp1vNprfoVTJ/CRVhocm+vIrKyJ4LWlEYa7C5bn
         qT0w==
X-Forwarded-Encrypted: i=1; AL+hErERQsPfoSDxVVhd4zoQOiHZl/KW7sCgYiXEOL+WuhjPCn6u+bQmhRSbEvaMAn8xQKhVHOZXThMPC1MktBc=@vger.kernel.org
X-Gm-Message-State: AB4q+uG09wAcrgCa6tCuUpGThyNqgqd6w2XRdlhggb6U0k35MAzJdZI3
	tg2eQgXl/NjMo+zoQpVHVcIVzQGSqSdcKjQWWn8dqQLeC16REXmnI1quBQ2vIRyaRfsxMOzwOcO
	RHQCzH9u1IIkF0nEhefniZlf4VrElH6c=
X-Gm-Gg: AZFdTZdGE2ylUmVW2fBUR+VorXPPWVZtgPQWLs8d7JNPeo5GDnDp+0/fYCrjOBZc/mK
	YXKHSfjnrw732IIsakIWNpkgGjLd0VqKfVJEPYsF+uhl8S2wtS4o9CrvTsyWbpUqSYRZI58DmG6
	kHLyS2a3k6XC3f9posPtzwIyRi09AwPOxr5aM3dbuyZEIWhH1ncVTcDLHQdVGZkWW/Sp+197rPJ
	UoQpV38YGv6htwinsPWQq9OBqAwsO1tT9WOHcRIBZQEsVkacXoqx0mKmaYDWnNXJHoTi/h+Gg9y
	F/ThOckSWYh0J6RrridUrc4KA1hEwa3pGnExhyCwSSJWLsrCDDrrl/KeiL1vBab5f4eDKPKKWgh
	XeGLp+Cw0XIFbRoqlCoQLyyCeEqHiNb1vaA==
X-Received: by 2002:a05:690c:6605:b0:8b4:b5e4:e7a4 with SMTP id
 00721157ae682-8b660d46536mr7795767b3.21.1796364157141; Thu, 03 Dec 2026
 22:02:37 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 3 Dec 2026 22:02:36 -0800
From: MuXian Chen <a18165943161@gmail.com>
In-Reply-To: <CA+gYdc27pKrwvs5CnkTq=+uHBbqNhhDGZJArH_FOiXQfFJK5XA@mail.gmail.com>
References: <CA+gYdc27pKrwvs5CnkTq=+uHBbqNhhDGZJArH_FOiXQfFJK5XA@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 3 Dec 2026 22:02:36 -0800
X-Gm-Features: Aa3M54pNLsD36Q2NTk6EY_P9bGxqruNbarNkjp4Ws8X5ORkMoounABJSKi5Zur0
Message-ID: <CA+gYdc3Ecd_KMyrBk2i_2NMhvpSi4Vh+e4W9h43SCcTA+E5qHw@mail.gmail.com>
Subject: [PATCH v5 5/5] ASoC: amd: yc: allow forcing the ACP DMIC decision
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
index 4fabb38b0427..7d181cf1149a 100644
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
@@ -869,6 +880,9 @@ bool snd_acp6x_platform_has_dmic(struct pci_dev *pci)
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
