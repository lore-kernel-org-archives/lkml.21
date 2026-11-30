Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068057;
	b=yl67fMZ+yDUtjBYAMsazgP1T2T3a+jMHPH7pMm6HepCFX8A9h4bMheAKy9/lrThuk9sm
	 Lvku0u5XrJqgjsYie3xZOEAG5kuBpxZ5gnws38Z7fAJsbSOWkvpZZIbE16Namm7SSXSGN
	 Dvju0ZkowCRXCtxOIMqyH9KOUXc6sWKvaZ9M/3cLKcGH3KNWBMuujWYIBtG8WR9I+D8mV
	 dAsh8wWCcmNZRGgMUbUbSxa3kR7VMXmifyLFsdKKCskuuzuf1gPfXCSgTaVYYQ8YJ+nDp
	 Gpz+qVqrvpGJLm8BCnhvRVkFGtctYoilAgZA0i+ket17JG9HeDY4+ZGa+ceiZKW36fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=r5MnmpMUJ++3851kKWhcTK0Df8s0ekZQ8Jp4bZ3PvVM=;
	b=hJSTfWuRCim3APW9Mwy6dAH7CtB125yj7hrZDWGKZZE758vrTwK9yMAfF1N5Enk1kK3Y
	 rVgNMKmoZ/IOo57NTj/PkwaBxny1qx8ioX01i5lXSPbDb+y9L69H9emPcc2ar/352UDax
	 dbubXlCC8wZlPmf987czC5NXfoO0Hf5Y7cA8lSb9YC1sESEwQCLTQBG2apBZK3nKG5biP
	 TuPvfWV2wVmFBydsA0yohhXNFEZjW2U0DosrAmmQfs5ytz4r+WivuJXnEXf//h1wWwOma
	 MSoXAlBRwtXUwy1AV0xJLO6GIyRtyGAF0048si4KT0wPXMWslpIiaNlAr9dPwvCizfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H+QKjAjJ;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F99D606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 19:47:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F99D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H+QKjAjJ
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso1161407f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:47:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796068054; x=1796672854; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=r5MnmpMUJ++3851kKWhcTK0Df8s0ekZQ8Jp4bZ3PvVM=;
        b=H+QKjAjJp1UcGrSAAb6nnO9VvGOHpcF11ib9TyOvpM4YfaFxfEdd7GQupUEtmWvGLO
         Wbgu6SOGrfedpQksKYIN2hU3BWBiOYYmBXuWbJ4ufQoi7vSlZ4vUlKFIh3Ev3iLryg7b
         Iixw9PkS5hoGmjDTDeGmkYybJJeE9/TYIpVONmxqo8QfmPt7YcnjiHpd62EvQVTTLiOd
         3c+j9kErs/MJqMOKioZJLfnOnjJGCf6cTyIKzAUqcFNfOWeFTN6mFvesKVsJCs9UDmo8
         JVydfPfS5xsFmclUivy4SCQl5IT+imwbth9aYyXd5OmdF9lnKn7aIGoJPXvCtKbsMktj
         lYJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796068054; x=1796672854;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=r5MnmpMUJ++3851kKWhcTK0Df8s0ekZQ8Jp4bZ3PvVM=;
        b=V//VuNA/Q2z2m4MnobFdlJQPv+VlpVs5yapGYkdypkMMs5d56jEIRZqp3y8CXUn4oE
         F0y7kRLcXvTLU3XKP8qBvUDwoUKqXmCWv2/K89Fy3D6+Ohfv3nxgVFSiIDgtKT5HQV4p
         kruGZ1vYntdSHI/GSfTTUmMq5SZYRsZUwxuaDr+Jf2Fe3wSwSXpe6ScuGmCiYtSH0Ao+
         7veH3oEpMvYYx9ihOXy9zdEoiANBlKPLV0Ki8Q641f8RLM9W16hVhnyW2/qOCRasbu1F
         qKT4HHx1su8K00j7H5WfCWGNWxkmp8FMOZ0XvPSJ5cOhbaBE6wo9f0mEpbcB+SjvHlRk
         STFw==
X-Gm-Message-State: APuU4Z9Fsny3iZxuDnXR7H7C4ZNfO023pu5UN80sw/7IEHKbPsB2tRU6
	9Xes/Fon1+m01hGC8S60arrm9RgPYHH2ITAzlVkBrH2qgo2wCZKFhMuK7br1wA==
X-Gm-Gg: AZFdTZdS67AuUwrXsblIXr3Mipv/CfGwVGe0ILSdI9cN6qreBvmXLhUl+DYHVIELIV8
	cBqZrAzWxcXz8BsG+CLHpMJt4HL13pvJeu2rDmfg/30k5HCAPL0d82nTv6TBvVfrOlPle6Xud6q
	UA/rC8UvHvqqvdzzQTokdjlyBR4LlTm5dDXHkEFiZ2sPjtdVL1823Tb6jj8ucZjtkcG4Blg7pXN
	RJz3oz7bMQMDG/kJb+wncfKwCQQHg+YzOEPZnUa87EIRRw1vMMeH0RzFrzrIeFfWajY7NG1pjK6
	fHktirtV9Ded6+vlqvVR3YMtfbEt11kb+0tkUQbqOujPxGqqi9k+yEgdDMSAU7WwPLu3EA4CwTG
	AAVfEepJEv1W1SVcesT9NB4nG2W7xXnn4Cdm+jBZOCoOi3tJZAHI18lQxXwaqbxkdY8Ng5h0aab
	fbbH37CuA9rmzxrYHCAFTaEG0mAakBcsBNH6lTRzG7E2/NPyKoB0tUp+zIrQt4997s1gYPXo2tJ
	IanyDj02n60KlpOXhymT+o2LGtRp8w2D47Ls/7xQZPIvuR+whe5Imn/R/qV6nwB2+Zhs9vQ5FXo
	9pNu03P0ATajzShD1ZhrZ1J4QduJX4a0dUT9lM0aVmo6+untcDJKrreIyg==
X-Received: by 2002:a05:600c:45d4:b0:4bb:5df4:685b with SMTP id 5b1f17b1804b1-4bb88926da4mr704023805e9.23.1796068054466;
        Mon, 30 Nov 2026 11:47:34 -0800 (PST)
Received: from [192.168.0.253] (5403F394.catv.pool.telekom.hu. [84.3.243.148])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb884a15absm879221615e9.9.2026.11.30.11.47.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:47:33 -0800 (PST)
From: Gabor Juhos <j4g8y7@gmail.com>
Date: Mon, 30 Nov 2026 20:47:22 +0100
Subject: [PATCH] lib/nmi_backtrace: fix two typos in log messages
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-nmi-backtrace-fix-typos-v1-1-1ef84a82593d@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2M0QpAQBAAf+XaZ1v2TsivyMM5i02O7iSSf3d5n
 KaZByIH4QiNeiDwKVE2n4AyBW62fmKUITHoXJdEJke/CvbWLUewjnGUC4973yKSKeqxGByVlYF
 U74GT/M9t974fV3sX3mkAAAA=
X-Change-ID: 20261130-nmi-backtrace-fix-typos-1348f4dc1673
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, Gabor Juhos <j4g8y7@gmail.com>
X-Mailer: b4 0.14.3

Both messages in the nmi_trigger_cpumask_backtrace() are contains typos.
In the first message, the colon is misplaced, it should be printed before
the bitmask. In the second message, 'CPUS' should be written as 'CPUs'.

Fix both.

Signed-off-by: Gabor Juhos <j4g8y7@gmail.com>
---
Note: checkpatch.pl emits a warning becuse the pr_warn() line exceeds the
100 columns limit, although the patch does not change the lenght of the
line.
---
 lib/nmi_backtrace.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/nmi_backtrace.c b/lib/nmi_backtrace.c
index f39c9eca8888..bf35f777856e 100644
--- a/lib/nmi_backtrace.c
+++ b/lib/nmi_backtrace.c
@@ -66,7 +66,7 @@ void nmi_trigger_cpumask_backtrace(const cpumask_t *mask,
 		nmi_cpu_backtrace(NULL);
 
 	if (!cpumask_empty(to_cpumask(backtrace_mask))) {
-		pr_info("Sending NMI from CPU %d to CPUs %*pbl:\n",
+		pr_info("Sending NMI from CPU %d to CPUs: %*pbl\n",
 			this_cpu, nr_cpumask_bits, to_cpumask(backtrace_mask));
 		nmi_backtrace_stall_snap(to_cpumask(backtrace_mask));
 		raise(to_cpumask(backtrace_mask));
@@ -81,7 +81,7 @@ void nmi_trigger_cpumask_backtrace(const cpumask_t *mask,
 	}
 
 	if (!cpumask_empty(to_cpumask(backtrace_mask))) {
-		pr_warn("After " __stringify(NMI_BT_TIMEOUT_SEC) " seconds, these CPUS still haven't responded to the NMI: %*pbl\n",
+		pr_warn("After " __stringify(NMI_BT_TIMEOUT_SEC) " seconds, these CPUs still haven't responded to the NMI: %*pbl\n",
 			cpumask_pr_args(to_cpumask(backtrace_mask)));
 
 		nmi_backtrace_stall_check(to_cpumask(backtrace_mask));

---
base-commit: 87ffe1d768dce89729caba4829db89bbd96ca9b6
change-id: 20261130-nmi-backtrace-fix-typos-1348f4dc1673

Best regards,
-- 
Gabor Juhos <j4g8y7@gmail.com>

