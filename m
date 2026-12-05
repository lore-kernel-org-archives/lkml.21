Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796481112;
	b=Rc4w3Sz4qjCAuUMxF5RDPs3yKHKiQlYxYT+gWTwASIp3rYpYVY6yBylfdTRU4gCjyqGk
	 9m35P2fK5NPAMr9yFcW40CDExrjV0gcZ4jeNU5ANHREOXWjRFn3gVYpjHaHxpTEL4+J5k
	 DESiI2Qx7m6WB0zbq1Tq61RGCBesy5KvvN8VPCHrIyweRWzT6ryOwaxXCrAOS5f566ShC
	 sBXZWxX4ut2DUBYrVZWSpI8DcaBdL/7NMZLkWl66yK6Gre5kR507r2wxJ0wkY19kEASmd
	 V8oogx4d7Bqs/SDuEw10jler1k1mHva0/UZwQrv5HRSXaywx26t7MK9rlJwMTSCsh+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796481112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ycdBhSPkVTofXR0m/Fp1OsWIEmBdOngQDiQa4Rv7Il0=;
	b=DQ/2yGrKbL3O5fxSc7CKWXT0ZK5YaDh+snlTIT13gQ1pLlebfsBidXObd6WFL+rL8QYI
	 ztRKAamtlelMVzI5RSNn7nZAoW+jm/suKEX+4R2a2KoTOTF1wis5KiU/HMQ1CI4t6Ebgc
	 YIB+AdP2RIXWURZCo9+SkkFDASuXfZarIIQsDzE9OvCLtKU5QkpvvkW4MXBfCAXqn42BO
	 rGZeYrLqb2vwoZAr2tnM0eTRw3IiwI+cS4338F3mgF90dFrJrPmcu8NicRkXU1b3ohVJ/
	 bREvNq6xPv4n+i4FT9zO4YggT3cVG9PhX5GG39uCEe373d6QUuHfSrZ6cWY5F4r4Riw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sxe8RnTJ;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1B9A606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 14:31:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1B9A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sxe8RnTJ
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1a3c08d6928so2803638c88.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 06:31:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796481111; x=1797085911; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ycdBhSPkVTofXR0m/Fp1OsWIEmBdOngQDiQa4Rv7Il0=;
        b=sxe8RnTJhPPDKA3OxhOLgi0464iHQWuUODKHo663UYeP3oH+nfbd0/1p/RKgK4a7qG
         XFRFeY6bVoSKWLTxxjX2iWH3GG+YIji28Ej/ng+kE4qHeiKj62/3Qg1m0y18DdsOB0fw
         X3QwsiTWVcFJTb8ABhJ72tNtSlK14Zupq44H3zTGR0EkSXQHkCLi7jRdQBE9IkGvgPJ/
         a9/Swtf3gTHZ6wbaIZ70NiQUJmbCzV0fQgoR1DAIJHbJYkJc7OZyGlYzVSu9xZtudZBV
         xL6BC9GZxkYKYsis+RjQ/w35PVEh+AJqoFlRuoh3shE9TsOx2j7hExkA6PoLut2Go0SN
         4W5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796481111; x=1797085911;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ycdBhSPkVTofXR0m/Fp1OsWIEmBdOngQDiQa4Rv7Il0=;
        b=lgFPEGj3CNxjoSu7lC41QDkQaCYH5nOtC7uC9KLfI4o2/Tu75QdM2sGwC9h4s2fGd4
         JDMevkpIUDUGstJ6WrjwiA9KKZDZpPNaVfJasD3taUtTU8/E2n0hg/WfLRIQE2rYex2w
         y2asPdMwkkev8Vb8LqK8mal6uTJuCmg6lEhmOHSMtOJbjImyGOYCMW3BLbky0D6NwmvZ
         4qYeZAovzw6c6vmVat2NThb8wjHYjoiELY7lYQGijcLvceC6sTicS0kF7bjBswgqGvaY
         9gXvkORVZSxlE47i5lCyQyez5lX2qClya3YJfSRwQhe6KIhhMhrugtdW1ywKSHgLTXcu
         +HWg==
X-Forwarded-Encrypted: i=1; AL+hErEdqhvGhhj0mxU6UhUg06k4GUA33i3e8xfILQTBBmFL8uB73wgPRAWWK0HPvDytp5G/OMMAki8KzIoUUzo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/yhzDOiDOb72t4lFme4QcCx3Q3+yYwY68i/zHewxk70KHI51hi
	sk20DfUSZ0H1/icBEvfmnuTxpv7zCeNzOTWVRlMymNZoTSD7uN+CvNxD
X-Gm-Gg: AZFdTZfKXdgWrk9W+zBLGEHDPUhBgW7M2dWqMhbZosSrSIX3iOYCcL50N1AVg1INv8j
	m0eMXH4DyVYOPZIIBUb0keNa3NjLEqEiikP/JmtbqWdxIesofk5jYUnEzHc8qnoDLGUQNY3HV9k
	3FMmcYhODQnWm3EqH7szWl+sQ/ze/NFd8J04dGUoNSDR1elfompOeXlfceI4rJCF/05eJ6Nf95k
	frYNm0EROofprVSN9PnZGuQGjaXq3MHFyoX+IT4pAwZf+EgtwR+BihIJn5whIzjHjvvY9+GRjgK
	CFjsJK23YWmZvHvLuqOYL8sOYKvQ7ahLVDai2rAemWiz/5NNSaYWaxTf4Svv+ZPzTS+VfU4DWBC
	cQ/neMbZQyi0VYL67bbntxeFykYnKUNAe3rglbeCEnDKN1NIpN4Mv/2gaM8JQfUeSFNy1C3jWkf
	QEgijPIDstwRaNzJNMiLepunqLBQ2byrlT8KFRWHuIz0l//VUr57omYn5jlneGnLLnUU1R6XsE7
	ZNnBeyr1ebRk/5VmTc6zjfTCRAQ1spvASppwrcacCuJSK6Qk+rTbLSi9ofGxq3qrQ0IbSSSlbq+
	fLQ0cCEW+t51L10EDDgweLa65r9t5nCVdQ6i2hMXcRGgD/TzUMc=
X-Received: by 2002:a05:701b:204e:20b0:1b5:7329:90a8 with SMTP id a92af1059eb24-1b5d726eb2emr4915520c88.38.1796481110568;
        Sat, 05 Dec 2026 06:31:50 -0800 (PST)
Received: from localhost.localdomain ([103.178.204.68])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d643dbd2sm16864809c88.6.2026.12.05.06.31.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:31:50 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: tiwai@suse.de,
	perex@perex.cz
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Subject: [PATCH] ALSA: hda: intel: Validate master count before creating link mask
Date: Sat,  5 Dec 2026 14:31:13 +0000
Message-ID: <20261205143113.2888-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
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

The driver uses GENMASK(count - 1, 0) to create the link
mask from the mipi-sdw-master-count ACPI property.

However, the count is checked only after GENMASK() is called.
If firmware reports a count of zero, the unsigned subtraction
count - 1 underflows. If the count exceeds
SDW_INTEL_MAX_LINKS, an invalid link mask may be generated.

Validate that the count is non-zero and does not exceed
SDW_INTEL_MAX_LINKS before creating the link mask.

Return -EINVAL if the count is invalid.

Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
---
 sound/hda/core/intel-sdw-acpi.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/hda/core/intel-sdw-acpi.c b/sound/hda/core/intel-sdw-acpi.c
index d3511135f7d3..4d6bfc5e25de 100644
--- a/sound/hda/core/intel-sdw-acpi.c
+++ b/sound/hda/core/intel-sdw-acpi.c
@@ -90,6 +90,13 @@ sdw_intel_scan_controller(struct sdw_intel_acpi_info *info)
 				ret);
 			return ret;
 		}
+
+		/* Check count before constructing the link mask */
+		if (!count || count > SDW_INTEL_MAX_LINKS) {
+			dev_err(&adev->dev, "Invalid link count: %u\n",
+				count);
+			return -EINVAL;
+		}
 		list = GENMASK(count - 1, 0);
 	} else {
 		list = tmp;
-- 
2.55.0

