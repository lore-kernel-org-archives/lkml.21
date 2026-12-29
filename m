Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572208;
	b=eq0wEoQl5Ul/Ayral+DIg/iHt+g8scMDMLAEsm6k4FntW1lPsf3qB/gSBATMBU6y5wz0
	 lMAowHu8/YeoGO3Ej3k5qXH3mUDB5Ifb3RkRb5gw86fyplGJlP+jCoIQmvfx53agCimmy
	 DOGhQ5xzx1ZyzHKbDLeOnzx3e3c4i8HKmZYncAw0owr1fFMZcZBKIvuZPhhaldOW7ClUj
	 WQ0g6tASvpzydK3PLONREnfDERL22pd0EiBgw5qijNXp7w6FGLqlXdBoOCxBygOATjGNy
	 5c8Ek8SOJp2suCzb1k/aAswCFvWR1+2s+wvX+Cp7BRGusODaitFS9H5JmACYKQYZoMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vJ86NEK5YznP1uLCbv6PNWEPsw4oiSozjyul3hmiCig=;
	b=KXsbLWzlUcu6TZyLyvE574psih/X3mW4ixlMoD3FSa6Hsc2JvmVrjxL7nNcbpcS6yOOU
	 V+RztmW52oVtXLnTLUs5GECV1l0UHvwJsQWFRaT2h5ZWtOb9zeO2TQkRCZdQoOGKujmuh
	 bMbSIN2SkWMXu7KbsaaU2jGSvFt4GUrEaU+3DzBesdZLsB4dMFtHnlGsews4vzKYd+1Ah
	 gN22GG2tykqZUaAo8QUAM/MuhP+K0V2QwqaENheWt5a54hsNB5R2kOJQE/bOOKKK7+d4v
	 w8AB24ZC6jZ9xGz+YaWnzFFdYqvTixkmRKlcxDj5SqhW4MaohW0Mo2FwZN1Qet6B4Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Idku0tuK;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3EAB606A6BE
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 19:23:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3EAB606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Idku0tuK
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-7321702c4f9so3618461eaf.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 11:23:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798572207; x=1799177007; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vJ86NEK5YznP1uLCbv6PNWEPsw4oiSozjyul3hmiCig=;
        b=Idku0tuK21ihAaVdvI9IwtgO255b6XMYXjDQtuDpwaim6NbHameDkHhhR4L0dlab6F
         mOe4Cvcd7IyzugMOGNBQEB28l2MFa3FCt4Y6icAjF1+18lxHVway1g398tAW6C0su7a/
         wGyaN8He5luD9qWnvHB0L9uIky+Icy3n6Xz5BAF9w9ZRwrc2anGFWTDvZC4FNltNzPc3
         U/aDC3L+GSm2h23oii26drOU4xGNHv6iy/KbS+XlqAAMXe59sb6Up4zl/k8wlbDpNzXL
         oJAp2BuNPeZ6S4LcqcDcw6VSKHSV+pqrFyOdZLcnMSL0b3hp7GzL5mIds/tQRa9nOAlk
         HgdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798572207; x=1799177007;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vJ86NEK5YznP1uLCbv6PNWEPsw4oiSozjyul3hmiCig=;
        b=ZYPFH+YmwM7rAN1ya/dXWxTQawvK6TmjWHuOKpa7z56Kw1Mi8wWuTPxUnnCRoZs/G9
         S1JrpPuc2vOFd/cveMiHVhNyILgUmfRlXHe2FXmf0DL2kk+9Cd0p/M0AfPyqsLWa2uZE
         LAU7Gwe9WN7eumgqHh2h2O3/u2wQK2+6VKyXfDeCEhfcTArJnrZ70+2FsZ0uwjiVlRHP
         UPpm0H6KoRMxqm1aSxYRClNyh3aOgJll2qsEuLLP7xU7sRREtWFg+60NkdyyB/YjtUPH
         N/mU5/Qo+UJqaNQ5gH7IG2W7sgBd1NMFNUZjz/UQ751d9cRsiLFwDEbXZEAsnKbFyoT+
         0roQ==
X-Forwarded-Encrypted: i=1; AL+hErGLPJ1ZOmyNxNblbvbdbZBLCNJ69SEe+MCrljoJWLxzVrEYoWIt9JecdepytcZVzEHB6yajblvn1nCEC80=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjqhdrKjihdmBqnGM73kGbVXXPWkSCjPUnHDCqQg7UAznG5WC9
	HcFYVzqZoSLJTsNvEIbgPTZR8/nvnCooTEVfChhIq96bCqn4h6U3MFeF
X-Gm-Gg: AZFdTZeM8XTNQr7gtUrvl8621QPiFCeNzqNi9FsEQolCoIc8781B8ErUjawvFgiiDg3
	K3mwGKbkc0D5tdhQrqaHmWlePVGfAy3iHI4VmeBOsbR3Wr3L94yoMXRjfZfdLF8xqYI3JEILcvP
	owiVq+7npK1VIkOMDBEG59l0WXSlR4UGAwnFnqIAzdruQQgqe/MLH7Q5R+BeOmk8NasOuvINVnN
	KiZuOSB2fyF8PH043vDqVfCfsXJVKW/wUaknwqd0lzGeP0Ep6XN9lJ89LJu6uYaMbxkBeU4a+H7
	Ubm97aLiyjtRMAp7p/BO90Ck68Ch6SD4GwE2D6+fGEg2kpkzD3m1zuqN5B2Wahyd6QDads0de99
	wlH3qtXGtoiOMonOIsHdnn95aWbUPmViZOssYE3jxJZXurkEzGbv1k40kcFjeWHvAN8Yi9jvHfT
	7lkCbN4lunrjlo2EYqMg9giWXwADMlTaoNZWf2jE8ChXnrl7ZwKLB9VZnLFrxt9xzkVEvL8cGLj
	x/XppLMu0TUOXfXXqUVODsbJVsBSEg9n/vi7dHTOaldvLLrqANaXfFDAi1Ks56yiJWFerBalusV
	yRkjhDBY27o+bYCZO9iMvRPB5CP+fk6K6grlyAN2ay815Nh/d8T9ajmFmAOFZ4rdh1rAf2VKKGb
	ngEiF2gFox7e9hSpOYRUw4p/UMGVh0iOefN9lNosH
X-Received: by 2002:a05:6820:4df7:b0:723:9d30:4f8e with SMTP id 006d021491bc7-7396a71dc5cmr14866453eaf.13.1798572206531;
        Tue, 29 Dec 2026 11:23:26 -0800 (PST)
Received: from d1e46e331e6e.manatee-basking.ts.net ([199.85.80.190])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5210143ff85sm15767359fac.17.2026.12.29.11.23.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:23:26 -0800 (PST)
From: James Reilly <jreilly1821@gmail.com>
To: andersson@kernel.org,
	bod@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	mchehab@kernel.org,
	vladimir.zapolskiy@linaro.org,
	loic.poulain@oss.qualcomm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	James Reilly <jreilly1821@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] arm64: dts: qcom: sc8280xp: Require nominal level for CAMSS
Date: Tue, 29 Dec 2026 19:23:20 +0000
Message-ID: <20261229192320.30-3-jreilly1821@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229192320.30-1-jreilly1821@gmail.com>
References: <20261229192320.30-1-jreilly1821@gmail.com>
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

The camss node requires no performance level for its power domains, so
the camera does not raise MMCX. On a ThinkPad X13s running 7.3.11 or
next-20261229, the first capture after boot then hard resets the machine
and nothing is logged.

Require the nominal level. Capture then works. With SVS L1 instead, the
pipeline fails to power up with -5.

The problem was found, and this patch written, with an AI assistant
(OpenCode with Claude Sonnet 5.6).

Fixes: 5994dd60753e ("arm64: dts: qcom: sc8280xp: camss: Add CAMSS block definition")
Cc: stable@vger.kernel.org # v6.9+
Signed-off-by: James Reilly <jreilly1821@gmail.com>
---
 arch/arm64/boot/dts/qcom/sc8280xp.dtsi | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8280xp.dtsi b/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
index 6b5d4a065c5f..83f0cf0c9052 100644
--- a/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
@@ -4583,6 +4583,11 @@ camss: camss@ac5a000 {
 					     "ife2",
 					     "ife3",
 					     "top";
+			required-opps = <&rpmhpd_opp_nom>,
+					<&rpmhpd_opp_nom>,
+					<&rpmhpd_opp_nom>,
+					<&rpmhpd_opp_nom>,
+					<&rpmhpd_opp_nom>;
 
 			clocks = <&camcc CAMCC_CAMNOC_AXI_CLK>,
 				 <&camcc CAMCC_CPAS_AHB_CLK>,
-- 
2.56.0

