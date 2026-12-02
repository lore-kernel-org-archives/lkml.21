Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796242642;
	b=BAbhXmUbyWbHk/0o+GaXpyRONgkDlfd1PGv3jsh69Pfw8FrFDi73LMYgGGoD+sRQnkQg
	 2zUtW4G82nHxs0ji/PXAnN55fpEoRcTHJkYa63Ov6DVyQkAqlWKK1DQslg3Yb1j233STh
	 SMi2eYRIzulpTiNDVgV62ZD89uSjKlp/e4+837EBM/nwL5z7jozsKS7Wcuqw2xJKsV17x
	 y1n4LvK3SCsgG3vS9TwkZIlsyWXX0kZTNfeGhtZ0AdBYh+OwZVJBKHHqMLv5AkdMVHHo3
	 SoWsflseZjOik/5Joj3SYZYS23uqJBn6+yDRUVlJvaVlsDMBuHvpuC1RaM694OF/GZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Mailer:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=5t3ZW3Qi4saxFxDZW8CCbPp+rE8JlIDE3UgM3K5ZAVY=;
	b=sTFq3b+YQdeMJ3d5WrcYOW+1Fa+GgWObjiFdEdoLmdfOmgD77HX6HGnfMpmCTjngHIMH
	 lHBIAs8HsWy/eRg4q926435qmxt1GUH/tf/jartsRSJipmOW1HCWUsfhI3mGGlWwVmTIZ
	 M2Octv+1/ENP7zOcymACeWidxeMOD4e4027aJ4G/qH/7uMZKFAPCxQANWmK8PYRszzfbo
	 yGLhfqwm9vvU2mhUPh9HrUJaVy5WOEq57od7iImSEEWoKpJZUpsnd1n+NTWgwm67HUyD3
	 4RtILKSUsx5KFqXoyluuLVtUHtM/W8Xylkqww3FEplfpALjkfLMvWSTvYgyUAq0+qow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W0YQO0zJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E28A6606A333
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 20:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E28A6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W0YQO0zJ
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b5c0d8a835so45507267b3.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 12:17:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796242641; cv=none;
        d=google.com; s=arc-20260327;
        b=nsULFWagGrk7nbabOPTPPtYPKrhsww/l99n8Hyg87CMkGiuII3W0VgqyjZthwAybA7
         92AX6+X5NipWGdyTM/+ph4CmURcOAFpz3DjXI+cVrPYVW7nMSKmaHhgsYqP1UQnwuV+s
         /B5qKkLiuVYRcQF8yRfX0zVH0t1ufXRi5cFZbFvFMn0xWiyGHlRixWEKaCkwy/0KY1Ls
         rlOwN799lAs1TxtL9dHsrECLp3I9K1UpQF7oXuQ81/cYUnH5nYtToXwoMdKki93VLr41
         0Orp8j5sD8z5Nv3fJ37ftPCO70McZb4y1pRBnnUtG0zumziejGiKUEb4A1C1DiivcBCR
         uQJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=5t3ZW3Qi4saxFxDZW8CCbPp+rE8JlIDE3UgM3K5ZAVY=;
        fh=jzmopsOMy3T10ajWuQGCruR7/5SwEjnruFe8L76/6oI=;
        b=UsmDaSew0ZzoxNt5F+mGdgilUcZQKhPsj48DaUYfJHc7XWBEKDayxpROczjKLVco9A
         Nv5Vzc2NiHN4jSAcnaCtxpDj/zkzhaOy9uu+lAMwYhqNXqjFMVQk0WEOuNJJhDh9bgYO
         lTOPnQxgyCaiAdspW0AVX1awUv40E4OmKZqBern23REN+NgwYV+hAtuI3LfUTuAN9t5/
         0o9pESZ6JQJ8q9M0wkYU5+ml7FQ6UW1cgKXhoZtkFDJHp8+Fl6AH/CyU6BogVAeFJx5I
         hD/dLqZfoI3Zn6+za/iVkblY1AQeOIx65PUNa5hxY1jMl/i0arW79xB1DQy1f9SW8Qgv
         P4KQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796242641; x=1796847441; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5t3ZW3Qi4saxFxDZW8CCbPp+rE8JlIDE3UgM3K5ZAVY=;
        b=W0YQO0zJkj8tsKwzYq20yj77AIgqM3oZcJXDRduZsLbWAjElgb6k1KoUl0ze2LKYUd
         Igsy6uaoCeDBnOKNuusIs8tGY/Eg/A/Ns2YyrZsx0PeYjF9Hj7223RGAKbX3QEu+Taig
         wWMrt/UtRYuLabItuRVuxYq+tGsgUlBa1DPSx5s3oPhgliHny8jv2OWrdwymC7s2fmHl
         ywAnMRfDTEWQoHvwcQLk+7TtfTuSaqJTsslFpropgv48dKvkzSq3GHNCi6eK1YRYrJX5
         0OrTuWwf1Ary7A0Dv7EJLYn2rLLZ1Z2uFYeM5TmqDkQXtKbjnPzc/dm+sw1/OTUsWw//
         5KOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796242641; x=1796847441;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5t3ZW3Qi4saxFxDZW8CCbPp+rE8JlIDE3UgM3K5ZAVY=;
        b=HarvBEUVdRGARz8lCZH9gWCLYCgpaP/o9E+jZgMoPqbCKxCRMFeIQWeBLXYpKkqdyl
         vrtJzWgBgZMMjtXTGO4+olGYzN6bQaKS6Tf24jMtqpYpftNl0uAGpAqgbFh4b4TVlqpV
         3NjoyMb6E/io08gEJ4gMUWvmHRSXTvregIPPBNI27cc4PXf8tvrNCkDreSXjzOHID0CP
         pmE97HvGI/qhAQmnq5BqCalFNpEisQsEE2VRfUD/Jh9yrxlz+1UBaHGS2J/kFk2LhuLp
         UYTiBiWQlM+q5pgZ2bmCNAVWjeiLzx95ojUu4CaemVhtsR0ASzmtDDzQMnpWtFZAZjH+
         zbXA==
X-Forwarded-Encrypted: i=1; AL+hErFG5yosS0DJoC7d9C07VUMdAf+rRZGyCl9Nt84AmyciXNbHhfQgOhp0PTyZjlr1oWN6pwUblqL93Zwb2RE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9CjQGX9PLx2PpVm7DQpvljbFO5TEtPJvFPD1r+W6R8dxSHTJxL
	uRiAxxNUPU3GNLqSig/M+zVA3iin1fvUyeEAZNVu8sMzeNdQAsyEoTV8v+Y89ck2BEHVoN7y355
	MofW4VftfDuiUHcI+lp06T3erKFB4N9o=
X-Gm-Gg: AZFdTZfBfBIfV0aKdmq9ZA99XNdJh1QAh5kiZT0wEdcANvAbjm3cfiMLVWJT1X+tSsI
	up7qmc8hfAKhJw9uALYWN+6qwdierJ6BbTAOyOnmdsVXqRXex6+kYDavXqpTvQKSCQnsoO8xBPQ
	xzmyjCNckv9euiaWVurMI0bSnHnvRRbqVAVQyDc8WxNby35UAiGYcxaX99aNW4ccL2Bw5FJYU8+
	f+WM25fsKsLZIEHIVd40UAzIKvfJZlFnZwOHS6mlz9GXbuj+Dd7ovDivC38oVIe6/Tb/dKAtnnK
	j1KxHTlgpGP+mEEGb4YhdgSS09v3tDR3CT8K4WI7Fz7E7r1yC7bQW7tWb9PkvvZ54LJTyj5Hdoh
	phuCVKaeWUzgAmweEmkpHfD4Yr/dtSYVwYTZD
X-Received: by 2002:a05:690c:3589:b0:8b4:deb1:4aef with SMTP id
 00721157ae682-8b5201f190cmr211975567b3.0.1796242640901; Wed, 02 Dec 2026
 12:17:20 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 14:17:19 -0600
From: =?UTF-8?B?6Zmz44OB44Kn44Oz?= <a18165943161@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CA+gYdc1s0cfwMe2an5T9-LFHe99v+uGhQw=+ELYk95NvXA2+rQ@mail.gmail.com>
References: <CA+gYdc1s0cfwMe2an5T9-LFHe99v+uGhQw=+ELYk95NvXA2+rQ@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 2 Dec 2026 14:17:19 -0600
X-Gm-Features: Aa3M54qMIOKmkFmmo77JHsMtWyb_5HyBbGeQEvNwKVI34iG1dggPHPxsdYwZPAo
Message-ID: <CA+gYdc2tzXdn4mRBuv6RpTob7MF-9PrkdAenqDH=Jfg=W=onNQ@mail.gmail.com>
Subject: [PATCH v2 5/5] ASoC: amd: yc: allow forcing the ACP DMIC decision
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
