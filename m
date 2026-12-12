Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797060689;
	b=doeDCLatiRH4Y3XxE7JVJz47WSYduLhUk/vEsminK/x7SJ2F3dQZopCvMaiScLb4DvhL
	 Eapu4FNgYjLy9clMLka1zijZnttZ7nJy4P8ltxfwzj/mfwMolpskmJu2oTRQoWM+UONE1
	 U7f5Z2bcMU8Q53i0SI8PhHGEYdynCPd75PUljzmypxofDuDkmUfypXJX9JmjcPBmdVfiE
	 DSeB7AjS5UW0hkej8rYFHvPKOC8zXP45b2GN4yoMfhM6rsqdhbkxNbOtmq0Ff8Pk51jy3
	 D9vz7hqL08mbWEAUnycOaODRpytps61gtPCXCc8fNGM+EvsJ78Nw14CdbBk0w+Irgng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797060689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZbmPavSYFTmPTCjK965Zrkj7F4KzubnNW4rd6lbwaOI=;
	b=T/NlMcgdmUelMxIXk6ihu/8zeUIB+PlMP3HkSP6kk1oitGblprD3zWh4fy+9nOSPDVJ3
	 Z1ZKBTEg7BvjMye2FU1f+sM5olTtgYjK5YBeJhrJkh2Xd0VSgXOLsCRKltqpg/7Gpcwaw
	 05rXPhi1S0lx7AsltglbbrQid26c7PVq9Og82pXD9o4b8e9soXq5lOk7KqC0Vs5rhAoGq
	 X4gwZfKxfzaOE1CejBcjRBnPePcA/IBJjdw7JDIttxahITA0DslTPZBIErzqaNVeE1i7F
	 h+gwADZrj5611yT5wymYIR/SLls+WeMREsrw+GQXGGGEQpzwXweupZvVYYmS4P/rzpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R97UlP2m;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29ABC606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 07:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29ABC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R97UlP2m
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b589050416so2496140c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 23:31:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797060687; x=1797665487; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZbmPavSYFTmPTCjK965Zrkj7F4KzubnNW4rd6lbwaOI=;
        b=R97UlP2mhCmTnSLw4AoXqVKrT+Z8yWcMHaqytD9q3uAgwzLbpI8gOUgLvRtIL1JXcA
         cae71vwO8oOpruszVBOV9Hy+rBHtATFDq1lAg9eEz9QMw5XfkwaT6a6SL8w1ZRA9NjAy
         4OiMnJIbJIHgPkZ6fPasrO3/ssJK8QmrDsBu6UJPTv4SO29oGl8BEpOFHu4tD4FKc5So
         EjkNxgzP7ceIL+8zNP/i4LFnDQ1mU+TDvvbEjRJdyXyEjJ2//kLqMk2SpCOLwTvfsFD4
         EuZ0id7/cpDBAYGpHoJUq0FAKycMvRCCRiJ3Ajjhke0ypiE39ZbGqI4A2Jxgz2dowfMs
         CgAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797060687; x=1797665487;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZbmPavSYFTmPTCjK965Zrkj7F4KzubnNW4rd6lbwaOI=;
        b=U13kNOyyTnaLKSotHe0DSyzBTtD8uR5hy2sz6vIcej0AK0iq9YmRaiggyA/E8Z7LhU
         KpZy+i/DL3F9Zp4erHA6hwxGW9kT//+MNWyHWrHLYIyaW4Kh6MCTBXtYPwbco3dRVraz
         JIV6loUhc0OVupV0w/BknkNGPW31Hm1/nvuy34SBAP5slIZgy0C3I6sFm1QBXLKbQCkF
         tv19w1pi2gL9shlTlngK6gzYFzH/Pq+jHOvS+1FNGCf2ommWXQrZgZkg3rVcXzTyPh15
         xcbk6ODq3r/x95F7mWGTDMVDr3bkHYQjHMPmaWIHsGwmZ53refaVB3WfmqoqkC++t4zk
         WmZw==
X-Forwarded-Encrypted: i=1; AL+hErE+yydozqVVXzYXy4fBDMBpJOGQVqxgUPwX3IEKUEPzHtMfLyx+hcR/atIEQY13yqeMmmkTvqk7jqLQA0s=@vger.kernel.org
X-Gm-Message-State: APuU4Z/lP0uVp+VexyV9vJr/RlaMPsOOLQP71hccK9QrCRD9puDjfBuJ
	FmZ0f+laoNzVZmzOSR0b6q0noiCcMJGvqo+kvhoswnHY2qtyOh11NJJ0
X-Gm-Gg: AZFdTZeyqu5vVo0kxq2RCBQ6RmwRQ2l7qCYrqs1v1sb1pD0/xP8BIPFXW4dkYnEkKUr
	mhZaHtqJXRzIgCy5POjPW9UYd5E3Um+6Dyrv9BQjeMHQdqiQip8/XBz+TzibTJe6EMRm5y5XYtk
	t71PQfBr+aPtLJfVKxYMXtpvOw4jdKFIpZFvJR7wiMXu0J89xFkWFEcH6kmQZOrHx+OHFZaCsug
	A1S7Buj+EFvWm6k9cAF1JyW96EGMVdz46Mfr7Ydgp8sjVapnuEGRTmWGk/yOAXNwgaoLTjCSRgw
	LvpqQKQ4J11NNqghEvwupuxW6oMoGsVbEPevw6isaByQ3yAHp7R7OpnxVkke7laT3E9pVzjueqz
	j/oe/iQ7boOwTidY6bU4OwGOV7AOnsJ8vz3WV1IHgkkowygbkUkVB0dbdwUy6wsQr4zeb9nxZVv
	8g4uW9yeCXriVpVp4wKq823pY/i1qWo6wMUb0qcfh6ZxLVAezeZAEn3Q+09tr5F3kKCuxH42nIs
	V6v847koJnoSVVkWxCEQcMGTAQmEif8CmR13PbFwlUb/TnUBnMs1lTdnRkCTk8RGPZoOD5iUAPf
	ezpDOdMs9dRZ663dkZ2Ta4ES2DebjrNFkj9eXs4bniRzWPag6hFn0ogd
X-Received: by 2002:a05:7300:3b1a:b0:386:b494:8642 with SMTP id 5a478bee46e88-389fc90a273mr196897eec.13.1797060687152;
        Fri, 11 Dec 2026 23:31:27 -0800 (PST)
Received: from archlinux.tail748631.ts.net ([182.48.213.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm7774401eec.14.2026.12.11.23.31.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 23:31:26 -0800 (PST)
From: Gururaj Naik <gururajnaik166@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Basavaraj Natikar <bnatikar@amd.com>
Cc: Basavaraj Natikar <basavaraj.natikar@amd.com>,
	Sandeep Singh <Sandeep.singh@amd.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 2/2] HID: amd_sfh: Add DMI quirk for Dell Inspiron 7405 2-in-1
Date: Sat, 12 Dec 2026 13:01:09 +0530
Message-ID: <20261212073109.16992-3-gururajnaik166@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261212073109.16992-1-gururajnaik166@gmail.com>
References: <20261212073109.16992-1-gururajnaik166@gmail.com>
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

On the Dell Inspiron 7405 2-in-1 (Ryzen 7 4700U, BIOS 1.20.0), the MP2
firmware does not respond to sensor enable commands when intr_disable
is true, causing sensor discovery to fail with:

  pcie_mp2_amd 0000:03:00.7: Failed to discover, sensors not enabled is 0

This matches the behavior seen on the HP ProBook x360 435 G7 and ASUS
VivoBook Flip 14 models in dmi_sfh_table[]. Add a DMI entry for the Dell
Inspiron 7405 2n1 calling mp2_disable_intr so interrupts remain enabled
for MP2 commands, enabling the accelerometer, gyroscope, magnetometer,
and operating-mode sensors.

Fixes: b300667b33b2 ("HID: amd_sfh: Disable the interrupt for all command")
Cc: stable@vger.kernel.org
Signed-off-by: Gururaj Naik <gururajnaik166@gmail.com>
---
 drivers/hid/amd-sfh-hid/amd_sfh_pcie.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
index 25a5210..875f414 100644
--- a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
+++ b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
@@ -335,6 +335,13 @@ static const struct dmi_system_id dmi_sfh_table[] = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "VivoBook_ASUSLaptop TP420IA"),
 		},
 	},
+	{
+		.callback = mp2_disable_intr,
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Inspiron 7405 2n1"),
+		},
+	},
 	{}
 };
 
-- 
2.56.0

