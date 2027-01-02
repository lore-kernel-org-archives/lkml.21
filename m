Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798891749;
	b=WFza+lI0CdzcGESNRUKpLUhcceSoE2lF3ruJO948wjiHxCjKS30dpY348DWAfpNPZ0Uq
	 TMb096X1E6RcEBljlnTn/Giq8iw6rdd52UrL/sDKv+Hou/i+WYDNdn21IHuIOtg+8vLpa
	 7dUU/QVkbE2HG/ykdg01JPsdEGdV+ie0AM/k2klonNHpqu7+eyGYRQpCGsKX+55qt6z6u
	 QP7/hCu9Rhal3NwaPEXjPGZOZB8GZQE1IAgv73059dwlut+O8m8Vq5ngiXT+FmdKKSbLJ
	 TA8cd/C1QWlyEwuv5HfgDHvWUnJPa9KBO66DgjpKWLFMaI4SWwTKV1//JikZjQWOotw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798891749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PlpYT3Vl+HjAf52bKijdBL4LV0tQKsgc9k/BBlV7/UA=;
	b=gXnPLhssaNVHdLVE0Efg19fGXcLoCzEdjLVP9a3Bb2Q2heT/8U6muMGPunnASSZ0/VbY
	 pC4LxGbIeNH9EbPE3yfRlSfrMex23kvP/6AdnTMEi9oOac7xb6OKRUPEwq9uY+FY0Zrl6
	 nt3hB5pxdEgusBoB+IShnAiu8cdF9j8mz8zIUTRaF/AhdUVTD3AHGQ7aTJ+z7rAveW1aB
	 Fs979nJJBgZZXWpygDAciSQ5W+1QOXyLdRB1Ex/GSxhiE/4ogJ0OtfhK9+Gw93WTcXEn2
	 47zfXAksC5XX/rzGKnEVg0q1Q7NAyLwEyWIwqIWOeRhvIGjtBJLXYlw7iiyq5Ts8F/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n2pwdVWp;
	arc=none smtp.remote-ip=74.125.225.137
Received: from mail-wm2-f9.google.com (mail-wm2-f9.google.com [74.125.225.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21741606A684
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 12:09:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21741606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n2pwdVWp
Received: by mail-wm2-f9.google.com with SMTP id 5b1f17b1804b1-4be5ea19e08so23668665e9.0
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 04:09:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798891747; x=1799496547; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PlpYT3Vl+HjAf52bKijdBL4LV0tQKsgc9k/BBlV7/UA=;
        b=n2pwdVWpp9s96zon5fEGD7Jqcxr7BxWLP3YoVjmHv4KL9sueuPuLZOmWceUjQwGgNG
         0M3rPoF3NGJpMZ2rmgwKOFU8C+kWHn9D0F5EML9EMuN+UaPIkq+lOUeX3V1+VdRBrYGP
         M3MeP65Ea/AXxF8/TUbxwVKTs/qPpFUNd6i0OPjvxAO1XszHfbGS4GChm5STpYaPItBv
         Odxf2Ybfoib30qJHGcjYd5FCSnrHNrJkGBOQ51hAaEqMUwRQHiYnxyv3oTKtbLPkDldD
         MsSntZWy+AJSLk2l+DYHpb+vE775p7o9LGoPi3Mo2xGg4gfYurn94beCBSiT6Au0AQla
         SRDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798891747; x=1799496547;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PlpYT3Vl+HjAf52bKijdBL4LV0tQKsgc9k/BBlV7/UA=;
        b=uYqJrw1mbnp5bYqF7CiuqtCBIFCBrBoUuq3wGJu30JEPlSTeDM9LV/wHn/KjDBeIr+
         pJEad1h4DEnKNDbjImsIa7/T3V4j0OgNA19A1FOr9irEf4ZrCp1l6/4qEK/O20PgmITt
         3GqDcGJLWLP3YSfrM7v8dLLPv2/X9U2oKqkk3H7xENkHQP73aFAJ+XngPDPwoeswERMF
         vIC1U8sbTaOuOME3Bbobga32FCr9hvL2/eq1TYNt8UfLC+PGkt5YAt9xfR7JdAJTvxpM
         R2W/GcBDWkpLg2XaFoAyad/985fRTjuaw44EzgOZRM/wdHGZCACy0UV7xdl5xs8o/aa4
         SGFw==
X-Forwarded-Encrypted: i=1; AL+hErGwW7haOoyC5CBlN6cD0K2Z1I04aCkdeG2zHuAuIQLi+KRfGGdjJh63fgTyeZvkF0PIFGah/pJhPtJ58UA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5DKMJo3kkau9/+tGwRw1ToVjEgRUEmDrAXPSqvVuU9DdetTMl
	DL8PJHgo5sb5jNfPPdoJxQ2f4MEIszdvlbIUPtXfTu+61HkbCVhFNVAY
X-Gm-Gg: AZFdTZd/xe7bQFpRLGLpkDFA3Mzesb3A3V/3zZxfWhTVIzl4eV6N9ZSmfXO998hlRfO
	BTEa+CzGgdo6ruSpBiWH2zwmt1ioHhA3CEx1mI4FYLjlQlQLev71FvUi0y+/87tjAp2NBOnhx41
	KR9z/l4NVZmMcvRgztSmhqpn+FnTXuOb5VdgKlPUOcJsVbp3Vso4Sqaza5Kru2RhFlDvg/7HWuH
	icB1+PTmDNyW+ClNY+koxnmOYD8ZsjuFv6196S1s/yes0KyhkGVO8jViw1qrJO3q0tqrXQvqg14
	gQoSevk80otrNMijqNVCJ+Oe+0F/xhJbmTUP6oTvyrQ+fMDZM36ShD+vOzQU3Q8FwWyn8nBjDRf
	X6XvxTORhzu2pXBMsYX6KY/TGyjkVB9Oen1eUsVouyPR5vVpjde8nB08PfHQ9rk1ENLeX8FVIfT
	WhYjyhi2q26wXi7m/fpqg4tr40aurTXmYkd5Cr5+TKDcztJFRdVB+l3o6G33J91gRyyGxroCVks
	3Vw/OQt+Vamfoti54aNk5SOJQCppF/kE4yq9vJ9vjztZXH/z6TT16V7zo5TOrGN/hlf8eKElV0u
	mibutWojz4TjX19PsyvlR6OT7pywqZunzDlL60kGQ3tVvM/Ls3yxeTanM16Ni9tdYh+17ZgxunI
	m+M5DzxAmkDFwbWGrvymgqExPobI=
X-Received: by 2002:a05:6000:613:b0:4f1:5df0:3f2e with SMTP id ffacd0b85a97d-4f15df040b0mr30741082f8f.57.1798891747226;
        Sat, 02 Jan 2027 04:09:07 -0800 (PST)
Received: from DESKTOP-6M0DCTC.localdomain ([154.192.130.144])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm65672634f8f.15.2027.01.02.04.09.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 04:09:06 -0800 (PST)
From: Muhammad Abdullah Maaz <krnlbash@gmail.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>
Cc: Tony Luck <tony.luck@intel.com>,
	Borislav Petkov <bp@alien8.de>,
	Hanjun Guo <guohanjun@huawei.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Shuai Xue <xueshuai@linux.alibaba.com>,
	Len Brown <lenb@kernel.org>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A . R . Silva" <gustavoars@kernel.org>,
	linux-acpi@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ACPI: APEI: EINJ: Set component_arr_count before filling the array
Date: Sat,  2 Jan 2027 17:08:14 +0500
Message-ID: <20270102120814.28206-1-krnlbash@gmail.com>
X-Mailer: git-send-email 2.53.0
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

component_arr[] is marked with __counted_by(component_arr_count),
but __einj_error_inject() fills the array before setting the
count. Until the loop finishes, the count still has the old
value copied from firmware memory.

With CONFIG_UBSAN_BOUNDS and a compiler that supports
counted_by (GCC 15.1+ or Clang 22.1+), an old count that is
too small makes valid writes get reported as out of bounds.

Set component_arr_count to max_nr_components before the loop.
This matches the size the buffer was allocated for. The final
count remains the same.

I wrote the fix, built it with GCC 15.3, GCC 16.2 and Clang
23.1.7, and tested it with a small userspace copy of the loop.
All three show the false reports without the fix and none with
it. I have not tested this on real hardware.

Claude, an AI assistant, found the problem and guided the work.

Fixes: b47610296d17 ("ACPI: APEI: EINJ: Enable EINJv2 error injections")
Signed-off-by: Muhammad Abdullah Maaz <krnlbash@gmail.com>
---
 drivers/acpi/apei/einj-core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/acpi/apei/einj-core.c b/drivers/acpi/apei/einj-core.c
index 947f32812..d1c8c2a16 100644
--- a/drivers/acpi/apei/einj-core.c
+++ b/drivers/acpi/apei/einj-core.c
@@ -594,6 +594,7 @@ static int __einj_error_inject(u32 type, u32 flags, u64 param1, u64 param2,
 			v5param->memory_address_range = param2;
 
 			if (is_v2) {
+				v5param->einjv2_struct.component_arr_count = max_nr_components;
 				for (i = 0; i < max_nr_components; i++) {
 					if (is_end_of_list(syndrome_data[i].comp_id.acpi_id))
 						break;
-- 
2.53.0

