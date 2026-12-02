Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796242252;
	b=fOjTECpCZ7h6QjHl9gM5xrCm8dIms59YGQ6SDbBMBhdEWkJ2N8nBG6/fuhxNfoYnATxa
	 m+tjkJiXunUkoLkYgFncbQHOKDlWgwuHCxczk1NQ3kYS6Yi45ce3QBiBmVrs/ogOI3eGO
	 XF0LR7DD8DvGRZnGgWaXg/dkVSQUF76SuvBBD0W9wpUArlQkwwEB6rgZHEIwWZFB/fhvI
	 daEOMbOIP+lXVQPhJgUmrg5KOAJxV0LeroXAuVMgNk8afqRhmQSFliiOiYyn1sqKi0ArE
	 6GLcGq3D654UTOorR/CmEC2Tu++PBLSinNe6arPnsiiTbyPdwSCyjHE6RJrzZR42Fmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Mailer:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=5t3ZW3Qi4saxFxDZW8CCbPp+rE8JlIDE3UgM3K5ZAVY=;
	b=eHN9L6XI0EE7xLdS4ZK6u85hnfN643xNZWej/AF1niDkkh8hHJ6zwk/TvovupZbkyKC0
	 7J6vj37O3mXNtkkZg/6IbYKb5LCBT55IMaIHx/KM/9UnCFjyu0FY7x0slvhMBRvPblrXA
	 A0TsGyrWmtSkF7/wlwhqv6lGewP1zmNURs6+HxxzGgZgnz/20gtfwmBLl5whNWJdX+M2b
	 0vIXPzn5GkBAWhiacdM/XcTP5fHVAQIV9fB7NFiS0wCVvciifxwEctWtj6J4+7cdiQE8m
	 LSCBaAcI/wT9+Ye45VjKclieXusmHqUX3XbxFqlT9aHxInBSheS8WWrWxjQz1yedeIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0nvr4ZLM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85BA2606A6AB
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 20:10:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85BA2606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0nvr4ZLM
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b30cbfa628so100489787b3.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 12:10:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796242251; cv=none;
        d=google.com; s=arc-20260327;
        b=cSBOoQrjor/B87ryTsRbB/FI1vWt6TRnJ0bFDf9GA5V11KCmu4OF6AadmdcEIr9jqH
         TE0OVuF3LTmsM35wRfrRDxiVux+3qVyHJi9x0LABJjUQ1beGZc5iK3Ul8oy8BFjrpTYF
         0PL00qkAAOjOOtdNLDywtW0d2U6Jmn+QHxc/bQzMWU+En5IvbqTYB05IHINavalO/qPY
         9j4202zRUvZxOu8DqnZs9jDcEsuNpoY8Qcm2anupEKSwmgr2yoj+6MKlDiiLEaErvhMZ
         irjL1u8frMemIj/PBSJQrD6vdCyRx0ckQ+LjQPVVY9N2cR74bPwLWCrAe24xVZ1y+aM0
         Ll4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=5t3ZW3Qi4saxFxDZW8CCbPp+rE8JlIDE3UgM3K5ZAVY=;
        fh=1r8twh+Y8qjzS3UWpa+O6XDybx6pUgTb4a+bGGYkcks=;
        b=sOp1zMtR+eVZ+aSEalZt22HD3nr3/8eiVEMKTyahsViBYaKrJOiNTOWx+LHIvH/WpB
         DXFhdFM43nq8maDFHIggx37I5ELRH7trs2nvUbgwYUXYeqhIfgyRgyqYOCqxDAM06pBC
         o5jVJeZT/pPhO37q0hRA2KNAyXFm2Itf0swMz/rSmd8q5tYy8FOgSV2NrGs6H1UCfh7M
         PSqweOEvgBTJR4WpiMBhpGKTwrQTvbKYfsMWOFFuWDL03epNpH4fnvJfnH9tpytUuzfe
         4xWk4+P71Lo/fx067vgXZ51cbS49QWT9aUOGoT+Z0qhH5EYV8vhUqnRQFmw+jVqqYd7j
         wHhA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796242251; x=1796847051; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5t3ZW3Qi4saxFxDZW8CCbPp+rE8JlIDE3UgM3K5ZAVY=;
        b=0nvr4ZLMcbcfHlUGyvp8luqvYUkBZPESdY8T9qZ0WFHaPSym36YtaGCA4OPVB3laoz
         +tpbHhXEXzMIBTR87aGMUwHf4Gm4zXv1GYNLzIkUIDekdfevrsuxYENVY3V6wPiSHOWX
         1HyJ7qTif3LeDQpk4MM7WJXm1tK0ZnCBCfIHXuoOl/AoVkMAGhGDV4sDcUwYAN2gVOxO
         2IGmnKfHubtZ9fLgq1jYuPqcLQT4d/GOugcLuefQWbjt03bwpw1gnEiG8XQE5GVcfMjJ
         q9aem4KCdhUbKNnMaLgKy6o9YPmIQvHQIpj05JgcXkQq5BCzIP4B5zspq/9B4BfL4yuY
         pYlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796242251; x=1796847051;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5t3ZW3Qi4saxFxDZW8CCbPp+rE8JlIDE3UgM3K5ZAVY=;
        b=l7qb8ZMgFANudfCo0Ddsn3XS7Yeb5DNy8dQ9OZpOQaSUEmlff+At7HVWSJ3axUZxTm
         N8jhkaEve0GShIxNnGFTJvhjGFVgwfYd44C9fyZSn0XdZ6cMVWIG2wIFMEgixCAvtiYf
         vyEbl3wLZqS2nnUIXQS9VkZlgH48HT/zXWZ0+k7HoD6z+JObcwIdg//euYuQglfkW1mi
         sZmkkpp1sRDWKAeJaeZwZO073gQx3EJalk07H5DqL/YN8cgs9W03sNSPJgAhb/bk00fT
         V/lyvgn4w8cT76KcZioWV5S3cPViR2bKh7NErBJE420Fojyo0LtS+iuq75ZJG3HpRwUi
         pvPA==
X-Forwarded-Encrypted: i=1; AL+hErF/DqMRCErTeZIKa5aJbEN2veNtZvld1iZ0byGfK8iRa+bMs0kGlX8R/MU523wpSmomH9Hhco+GbOCvoI4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9YYSSZ6H/e5m4uBZuslB+4/qIL7578+TOi/jgeJ3ZPjmqECq8V
	TBd/tZgjwrtRnfyN9zjDbyyOqtYjYevZGGMqgRvpCgKt6ToDHuMUkHmN8bh1ILQiVfqL4IZV0RB
	O4GL5/4j58bDMxNAsDtRUxtEApfRfYKs=
X-Gm-Gg: AZFdTZezdnXxhXFBXuZoxHEozRGjvYsvLAksk5TbUZWbJGuBii1Zki1kv7ly1cHi0F1
	1XEbAglUJH/YlB/ayX8vQhjk0n5BKAsucVTQLVyps4UfX/p4Ki187EKaWk0qX0iQ+JzieMaMXv+
	wjVMu6wCHGxb98mw8QPrU532yTktT/SXjTBZ+TbGS5KK2GcJ7TS8bZkvoPfPEgA74djXsi2cHG2
	6GcYkJnb5JIL6B9Pm0HK8paUl7OyLT/QnUbtjZLhcBqLRXgx5eydwYzSe01Rs7AHl+lcMN/TcK2
	VD3aaZ23OH1R12XMeS62AROebWs7yZYOb1wNNpZTgO1Fi8+21RogkppJqfCbLKLLBxAfdcOYZyH
	ARgXZvMGSKp+rRh38sTgQxKqTQ/u+iYIrc0hh
X-Received: by 2002:a05:690c:6512:b0:8b1:60a1:cd3c with SMTP id
 00721157ae682-8b5204dd9bbmr224881537b3.41.1796242250513; Wed, 02 Dec 2026
 12:10:50 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 14:10:48 -0600
From: =?UTF-8?B?6Zmz44OB44Kn44Oz?= <a18165943161@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202201035.40454-1-a18165943161@gmail.com>
References: <20261202201035.40454-1-a18165943161@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 2 Dec 2026 14:10:48 -0600
X-Gm-Features: Aa3M54ocuRk2rz6Pd-0GBUS3iNTklXeBVcuKH0blcp-nnrOq76kKJppR_7N33ZQ
Message-ID: <CA+gYdc3L5cRmc9z2=XU6patnzZtkQzDw5WiV96Wi6=vx0Be_-g@mail.gmail.com>
Subject: [PATCH 5/5] ASoC: amd: yc: allow forcing the ACP DMIC decision
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Mario Limonciello <superm1@kernel.org>, MuXian Chen <a18165943161@gmail.com>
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
index 8b9b0338f7db..44c990f68e07 100644
--- a/sound/soc/amd/yc/acp6x-quirks.c
+++ b/sound/soc/amd/yc/acp6x-quirks.c
@@ -19,6 +19,17 @@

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
@@ -807,6 +818,9 @@ bool snd_acp6x_platform_has_dmic(struct pci_dev *pci)
 	const union acpi_object *obj;
 	acpi_integer wov;

+	if (dmic > ACP6X_DMIC_AUTO && dmic <= ACP6X_DMIC_LAST)
+		return dmic == ACP6X_DMIC_ON;
+
 	/*
 	 * _WOV is the firmware's own verdict: zero means "no DMIC path",
 	 * anything else means "look further".  Without the method only the
-- 
2.56.1
