Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797781135;
	b=4jyHHAcYzLsUSrTbZ/pjO0cJDx71xQCLcSJeN3eCdfH6kxiY8FbmoEk+28TnUXA/psBD
	 vlMUtsYq1/AkGHE2RuyRBw6m6j5sql3NfkkAhiMk68vTVNUrvm8VtXDHa68eiMsT9baZu
	 TvF6TH+bexRBz/2A1TL4HJ3w2tzdtmzqwRnY+MOwduKm/GK/rvJnLVV2IVdFG7y9th8XU
	 Q/fXX0iaD5WsyV2Qzw1YkAPT3D5dwF8riia5dEMoeFhCeQgYFriQvnwaTizd3C2U/ryOR
	 dENU1xBqKCgmjeqZo1ivThoJ+OwT7c9U1M4M3ksW7D+tmr6KraM6rO3uRXUBY2XK9UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797781135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=H0kQHEXiEX+/dS2Wa/B11DHSc6DlwSvvDF7nmE71hko=;
	b=JD9GE5URjlmqHSF698ZreGySS5DZjfsHT2Hc0ghYf8nHnmgHLw9H9nWgOWM2FwyFPOGs
	 9PJ/lObA55jFVxuH22scJx6HGnekPhqtjo9NdHg+E5JcGDbgiVKxtgySUpKadxLVh2qcu
	 hFGebDQAXIZlotYPZCKDYSwAwm+GP4olPiwk95iS9M9wYWFYrjk3iE8c8CyORB1YKMnV1
	 eTl7aVCMscfvpiENUSun7VEDcOK58IdvE30Vn1lg4iAcuaNRB1Ne7YH280znDZ4D9wGBt
	 XBLdUO4/jj7fyv+OiFSir2fnXHZhaL5yPJqaTREohBmpvz04DUGykrT7HHvqHCPgDhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zdzIjnjP;
	arc=none smtp.remote-ip=209.85.222.50
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com [209.85.222.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E145C606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 15:38:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E145C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zdzIjnjP
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-9a35686cde4so173537241.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 07:38:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797781134; x=1798385934; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H0kQHEXiEX+/dS2Wa/B11DHSc6DlwSvvDF7nmE71hko=;
        b=zdzIjnjPXWmOajaRChr8Fz/q3uu5NU9t81t1VGWGlzmJEKlfdZk/OyxtBi1DsARUuF
         Vg01e3iOfv5QVKFeChoxNtlYpKtthIcF8mG6+kKmm+38Nvhdt7TMWbMjEH8mXD/elFzD
         +npgYWboYQscLOXgPdMqmRu+gTIvDvloMTRx2oNP8tcJhfct3d+nTpa960UibGhbuLdN
         VkWlmT6+AkwsahXATk2Apcm4KNiOOHvWD/iuk7s459KicTM/yfRyfxsEXVX8Jzdz2EVS
         zecPoFqEDPySAFJvXjc4cddSi3XgFFLkzmyw3e/aYGT+dYb4bWosBqb5kdGDeShqYpV0
         m/ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797781134; x=1798385934;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H0kQHEXiEX+/dS2Wa/B11DHSc6DlwSvvDF7nmE71hko=;
        b=EMGqqATKTwl3tiqME7iyogX7kCz577HGrexdwv5DovNKYLWDXXhQRg4AJ+HSNnZRKf
         yYEy+AdOacyYAA7PA1q+/q1cEgx5qdo6Nr96RCyW3dlJ/uFJlEhEQLuf951VG/06LGA8
         /xx5JnW69JxMESAgicwH/LU4wpP3dQu9fjcCYNCkyEdTdKtwCoORf1bLJ6zoV0ogd6be
         Mkv3dw58cVcrsxqlt9BPMI88khPwyg1gJ6RYxXQCzg2WSA1xB+9YCiGivkyEqeFAlrt3
         TPQe5BLbKzNarlc2Bk+aUFBzAcRwPZHBy6hbLmDIuszHe9u6uMdIv2ZLABe22R424YQL
         pNCg==
X-Gm-Message-State: AB4q+uHqu/akumdaBZKhp7m8hSBrH+pQW5cEhc9qzs3zaEasWZFaFlS1
	3+D/mI3ci4cZwWTDGJUsBSOGWpeHK/LK9UfrmcuB4WcP/5QHbqY7EExK
X-Gm-Gg: AZFdTZfeWjc3mFMcNs6TY6467ncbvPFHVgbbKvo7p0ezd3CFuPDiyz09MxgeUNylJek
	K8LQD4QWsJbeJ5FeiOfYYezLTa8HLP8hKt3vIbpq1DX7ozq5RzpltjcPmNGg58KkY1aNmfHrPDF
	C0GOKsqcB6NA4dEMlOklIy7i4rsNuqO4nOEQEEMmqB0hZ8UXdn9ydvhXhTfhe1aibB+5xzu1k0d
	m0uJKBOsZP8+fqfMZmDXHJCEImw4rFP6QJmugEsw4bQOdEgQSnpYb4ySemm+H7cweeYIlHXx529
	Tu8/a267sKadYUy4P6Kdi4ZTnq3GEIqHaLt4VHQaOgEnCABwIJQWTDT3+d042MCkCeGBFVjfglR
	7zvoIIYHAzrgtPTK5aMdELFw24EaHfRTe2zImm7r8xCqAqKUl22KMG2VXGllFs4hiyywvWKEFcx
	DjRCnlSuYxkIZrs+l0S5noS5XO04ElV82LObHhGINQyRJMv6H2layqI8ySXeeSQlSuby9aW+bcQ
	2OC3Ul+f7qiqNjMxtF7263QcddEE0puaczoVMuNOzbV/9CGs6ExESFOtNUub81XJsKV4CZmhGBM
	JQuqFHu8Fu+VrLMTleGJSWWqDWQyygRfm8pAfDtaPJpyrxFAhj00x84LQ4ccA555S8LrOnaaikM
	X7Kkv03YZT9SKNRO6uRp1LrPqSDe1YihNV6UrbZhDOT3Xax8O67D7zDdzxzIs0wGJIxx9qnmZfc
	rlxqQAoap9JLxkSkmmN0LdPA==
X-Received: by 2002:a05:6102:418b:b0:7db:6b:d0e5 with SMTP id ada2fe7eead31-7dd908ec9bemr1192838137.31.1797781133827;
        Sun, 20 Dec 2026 07:38:53 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd908f8bd3sm1373459137.9.2026.12.20.07.38.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:38:53 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Russell King <linux@armlinux.org.uk>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Cc: linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	imx@lists.linux.dev
Subject: [PATCH] ARM: mxs: bail out if of_iomap() fails in mxs_get_soc_id()
Date: Sun, 20 Dec 2026 15:38:38 +0000
Message-ID: <20261220153842.26081-1-davemadmaxxx@gmail.com>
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

In mxs_get_soc_id(), if of_iomap() fails and returns NULL,
WARN_ON(!digctl_base) only logs a warning and execution continues
directly into readl(digctl_base + HW_DIGCTL_CHIPID), causing a NULL
pointer dereference.

Release the device node reference and return "Unknown" when of_iomap()
fails.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 arch/arm/mach-mxs/mach-mxs.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/arch/arm/mach-mxs/mach-mxs.c b/arch/arm/mach-mxs/mach-mxs.c
index c8231a480..69373d78b 100644
--- a/arch/arm/mach-mxs/mach-mxs.c
+++ b/arch/arm/mach-mxs/mach-mxs.c
@@ -286,7 +286,10 @@ static const char __init *mxs_get_soc_id(void)
 
 	np = of_find_compatible_node(NULL, NULL, "fsl,imx23-digctl");
 	digctl_base = of_iomap(np, 0);
-	WARN_ON(!digctl_base);
+	if (WARN_ON(!digctl_base)) {
+		of_node_put(np);
+		return "Unknown";
+	}
 
 	chipid = readl(digctl_base + HW_DIGCTL_CHIPID);
 	socid = chipid & HW_DIGCTL_CHIPID_MASK;
-- 
2.43.0

