Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796322645;
	b=YkY3xIrMzd2nXGhSDnq44EcrbS2lAI1sJwjX/SoqlxuFZeKUr2gOjldcdv/MMl/yJ+hj
	 M1d+P3ditPNwLf3c/3wI+e58n+NQCZUs7AXCSxcKHvmYw6qTPO3YqHts9rIRraHnzb7Fi
	 isPeE92wPFF1B1UrLBk/Q9hJu4VyaDs8MfmnTFHjc3lLU6gH/aepv7jn+RFyuBfhgT0pH
	 uDbvbLy34zO5dbn1h7MBJ+WLdGGzhJPK6DMQZoMKp18ErfTOOwlPgX38kr+dhfUcdZWKo
	 0ni1OvrgkgNo31ivM0UeZtb+IuydS43re2Eov4zN73xnTdifbpGimVBRJRN/bich2Fw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1rD1pQOwww4EO11HcP9+MrUjO4a4UGutj2zkVBuqCkM=;
	b=tZSPluwMMnro++fgyL9+AqM/MdeiXy0fYx3L1egJ/rzmRugoIuBta/ITYw1IYirTzLbN
	 4MojdC/4mFs7Jaz9+cHcXNQwz/GacVikvJoUDN8LrbB1TIsW9jKc68PYLw7xPDUQ9afLr
	 Br7ltZl0b7bRwq2IfEhpZUasQAga+8+3sV4z+rJtcHkvDtkFlWMG1J7K5GIiazFYwr1fy
	 Sej5cOX4v62UTWypyKqnUGPvacT4c/0PlurSJe/O0O/Nv2yBUbbj2ptedutp5Haq81fgX
	 a7uAr4xOHuuqVJaALJYkf+BtVceGOe1GlWtG+mA27BeVyfcLNxsYVZQjpbMLuY9IXMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p1FzwD8Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6174606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 18:30:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6174606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p1FzwD8Z
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b4d6981c67so693337b3.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:30:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796322644; cv=none;
        d=google.com; s=arc-20260327;
        b=p5/f/JFu70Uv/maLbm1UBfVg5If1W1R1AFS1UvztcsanDRZHyTo4P0ApGsM1PIpH4W
         Qd7/VIP3OxDWXTZIc5yxwv/18PFZrqF1NaabgS48mgT1PpRwVUDutUP2nV733Gz8ezx1
         LqBvA++UDfsJo8GY+D24JhA31PBo1j3njGTRB9z4qpPma8J+QGi5t7f0vMimXeNWwDyG
         Vgw+l/9gQQpw59+wIRVCYXoM9wlPcHSmFuJycHLNBpM/O43uLVfWVV+PoURCjgCzHX7c
         u+x4PaoesueUONmMOzAjrmOH7hGV9nzLuil+PffP4XkkK1lmbEBTmAmFs95VZyq4uEd3
         iEBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=1rD1pQOwww4EO11HcP9+MrUjO4a4UGutj2zkVBuqCkM=;
        fh=itCY5u86Ay1eDpIRBpPJ/FbAd2CJWlWAU0psCUdJ+6w=;
        b=QYpweeEhEOGx1yz1AYAOjUMI+ykMEosd2O11AU6xtd9a9OLIDeL0EfZ2Yng4XToBmi
         UlbKcgTTkui9NFV06XIIDrDx/9VAy3NzF74k9lrrd3OP3fHNMS+geTT+guCuDvXldzPZ
         bFN2Fqg+M2g0PWoVePW2Yah1jXSpAeQyyXg3W+mUsl+oEKe4z9nrvi56yL0RSXPN0NP7
         jDMJotUzn0NUdWrCTD+iEl7Rr6H0Iwzh8QbIk7iE8f1DseV2Y74Jm8/Pt0i7SyU3cxMG
         pS/tzDGGrjf1gj2Dndy9TPT6FP5gsEIAyG1B4/R0YsxV0QMr/wiW6QpfUzVNr5BBLTLT
         DtQQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796322644; x=1796927444; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1rD1pQOwww4EO11HcP9+MrUjO4a4UGutj2zkVBuqCkM=;
        b=p1FzwD8ZZObWFHt/CE1v4uoCzljj4J6gtJe950UNSXt9kvSYtN5ASbvytAJXa+tWPz
         fJPvb/alP93dYCNt5E28UJutqdtiGqmH+1SfC2DnKFBtJk+pF4b7363F2weXp3Juyqbk
         a7BLFQnY35fRCxd/+gKrLU9RMyLm0vZ4CNOvSB6atyIF6l/S11ukWAZIMIWVXUF9fv3v
         RFHxn9yEdKHBMdC7p01sESLpQHZe1HBLTziHe9u+Ons0rSoZ7iqOi8dgZk3WpHzrZTIv
         hVc4p7ZyxzdFcRaKUr4qAtp3w+zS4ZHPuI4zT/p+nier1DJX6rP4iPiCmIwzYYJK0Q5T
         KVAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322644; x=1796927444;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1rD1pQOwww4EO11HcP9+MrUjO4a4UGutj2zkVBuqCkM=;
        b=ga7b8nrKc+DP+g3SvHXuKqBKhxOuowVsHZb5pZq1ED2np82vvKezwfMzT26I0Wu9qZ
         15qVUXoWVKLzBS2d1TYQsTklNx6+YFZU1zBuvqOKPa9N6xdBYaj+D+6PeT0x4tetDlah
         3eKP2xxB3AL5FngGOnHhsKpRbx7HAHWMjM2a9tOdtjm+AyFwy/V4Sn1YdJ8hc05haRTN
         r6if7TbSIYjZV1WeSQW5XB3xzRqVnRLoQasVs4XN5L8G863qyTn4nfZmAB46Ilj+yTUU
         saRRUpTCdl5h2nHu8+PHyIc9nX/Ei8m402ttD+3SgTMhK8n06yi8L655uCsiLoDq/gDb
         NfKQ==
X-Forwarded-Encrypted: i=1; AL+hErHi3q9qC5bswuUhImftcaaPRBGX4ap9wBYrV2NZYoDVpUHZ0CNW+NKqcfB5U3x/l4ky4PhDZotlRJ+by7c=@vger.kernel.org
X-Gm-Message-State: APuU4Z/6zNHT9ZRiI2U/snA/Xn8LSmlTC8V3RZyblb/cBfJ6r/XYt2ty
	aElimTrHlYkQy5OFSyis5s3S2n5T5qglEI/tLByJEWnIX71EopQgh4V1K13oeDHTP0Ri7rPdkUZ
	mK/zhCA8/c77a6EGjqWnYFs4MZh6fyzeeI7EZYohw+w==
X-Gm-Gg: AZFdTZfREEMz991Nz4kHIVtqZJclcBBwXhU5bzNaBoMj1mYtF1DIxmIBOWNT0G7Xbhi
	SUXAymv+9EVE5wtzj5mIpNqPpqM+s1To7IwrOFOhXrhIaQYp8TxkPVIQBTtHEim9t8fSwXzOW7X
	IXCjdBT8gb/78MHiIV53rwCpCmkasGUT0Xvdcrth/VL4EXBd3F4kKwWPUzffDh6a6Nr8w3pbDnL
	f5HQ7Zm7C23uzyfyUVSRwDGHSVZi4jm+CZy4olLyq24+PLJ5vL1hN/pJCpIgPebGtddhT1xjP2d
	Ky1iQBiNSOqdaYu9mcfGsqPH5Y8WtlvaRiqP3GrM4wHDqtNfqZbN3i9p/82xlXdrgj9ivUrwkb2
	dKm2s9skCWBrvc2j2EETPyFwmtWE0n/4eOis=
X-Received: by 2002:a05:690e:4190:b0:67c:6e1b:84b8 with SMTP id
 956f58d0204a3-67df45042c9mr16658093d50.104.1796322644019; Thu, 03 Dec 2026
 10:30:44 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 3 Dec 2026 12:30:42 -0600
From: MuXian Chen <a18165943161@gmail.com>
In-Reply-To: <CA+gYdc15PVpj_DvmnN+mEutMj=k4QXUwRZbOpk4=ioh-tdPi0A@mail.gmail.com>
References: <CA+gYdc15PVpj_DvmnN+mEutMj=k4QXUwRZbOpk4=ioh-tdPi0A@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 3 Dec 2026 12:30:42 -0600
X-Gm-Features: Aa3M54pHvnthvuUsfXMS2rKs2MamJqH6H8gvyPTo8fMFI1xDhdF1KAaY1qhUyRc
Message-ID: <CA+gYdc3m+8N+uSPT8NvndR4F=_P6cQupcURb2zWbB6rW6KbQyQ@mail.gmail.com>
Subject: [PATCH v4 5/5] ASoC: amd: yc: allow forcing the ACP DMIC decision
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
