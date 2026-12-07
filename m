Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796603116;
	b=qI0lWuAvpublAaqBXunuWT4IG7OsAM77zsS4aZ1ifrHQB4HymGPglfMNZhQjIvW7olAx
	 StgJLVMbcWPrA6v/8yZAV20OO1RE9NcGyLZlAolLTNSEBsxs/BAtuFFiVDl5n9PiqZhf0
	 SZnw26ME23tbdbp8yxXtMPH7BTlPsnKjZBCIHIV7ye96euvSK1zmXNob1EPX/Ot5utDDP
	 kGBllPCRmmDXzC+auT8vWcoxSqgFkAZy6nD57/oD3SL+ihpspEu7Buxeeu2eyuKfp3MTG
	 f0TjNocWfBZQ6HDOK7xZ0JLGyXHiNXRFeQaQGjPc0zurUim4CUuwttCQ3jpW5jaJyjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796603116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xq32HAf9T0wIK7pi8QjEltRKVweUf4Bq7mAMOO5TgrQ=;
	b=WoxvnWsYVbHWGxnk9u075z70SieSGQu87tnsNlpyjpCONpm2e7nblJQqkgURz3gKd5HB
	 9OQA++G1rZxN84XYd0FQihONRldFT+cBSguOYQFvJ7hKSBp9x2INeGkNssJfUlGFxlLFq
	 zIXQY2omnwO0CqkjtRDHqFQLHqPRYD/+eDYFaz2BXbz1NgOXK15NAciOhXMGrItCywKg2
	 BN60jGEAIcmpxj0TgbpRHmEPRb/iW+We/EAJJtB+kWqOyJv5D6I2x1mmn4e0jjLceQs6J
	 d8EQTIWWCJApbQN2qDfoBtXWSUZf6TQw621GrS4YL87YHeLE/2QKYuZf7oxn1GcC/SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wXLGyLwB;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 973D5606A322
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 00:25:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 973D5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wXLGyLwB
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-93f20c3aaa5so241494385a.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 16:25:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796603115; x=1797207915; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xq32HAf9T0wIK7pi8QjEltRKVweUf4Bq7mAMOO5TgrQ=;
        b=wXLGyLwBZeuX/9MoAKEekmJ3r33cPUWYLgzUZ70P3x7yejgRD87kIEa3mNp5SLOJH0
         EUG5CkR+9es/qpOK6HE35SJhaKfhDiRgFNwZApvF3p3saEUNYuLzyezEvbJaMuzX3Xn/
         sb5t8azNWYHbQELIYMViNFhva0LfjaR4rEvvnWyha6MBKdmhP+ChoO+xcj2ua/dmGYr3
         6SLcLmKYSWdMk0qk3I+kYd6DRGa1jVU/8vu1ljb2KnBUTDG7S54wjzkW8V0Ks+X/57u+
         Toany3H7OXuZCGJPsbZI1gbXP84hjUzZf/YFOh26Jwdjtl9qNEAsJ7k1/fr4Y5+5l30Y
         kQKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796603115; x=1797207915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xq32HAf9T0wIK7pi8QjEltRKVweUf4Bq7mAMOO5TgrQ=;
        b=e0dXAD0l5snpsQ2Kxg6K3hWb2cgSW5v/CwVOkaccr069AWn1sG4MBuC0MrK1WY8jcq
         aA/XlE/kp8sYFD4ggyyyjFZepbWqhbNko5IXOeRrjhpXDdeEeCaujdZl4XMgSIWedLZ7
         RElF2dZ819zRaHga7jF9l5wSRDHEiqJHYwhp+ZibIf3CwyfyCjSq53nl//VZeVgJXyZY
         zKVr7+M3Fuu7VmN5j80yUBAEsjXwOXhHHrWyWWdxKt64HNHmrrwWOWANl8FfyNFB3h+O
         TXEhnG9EHPCU74O35v0GsEFBb29nspcSG46iz4lbBWNRj5AtWpVhWOr7UMbC2AeIoQ3M
         HQ9Q==
X-Forwarded-Encrypted: i=1; AL+hErEoR8sSBNM2sBNYDPWe6cIESyKwmFyd6hNWEyG2WKP5p3kmaxDvrAUxf0iF1bmRtqCmnYZgLdj8e2ceuA8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/idTNmgV2j2iIZxjBBCiYos+x85GLsvD7Uf9uIrS8RYws+YIGW
	lD39AtZuwr0KmlECgM3Qp/+4p5lfXA/2MgBPc75+45CsMBJUBFOm0ekg
X-Gm-Gg: AZFdTZcNuo+RknIVMXVfrsNZdV2M9A5muYFQEPxj0fS6+LD17lm5FwEy+0DOMUA11l1
	9nVucHhG13WFew7UXx8ihn9lpYx15wAClc7NiXXZfRFSWsIWhSG5HwbvUaALngTaGQESnQ0Pwzx
	v49X8jzHJy131dJfDuQxMRHnqGQjBShgjhty1Agda/edzQXyV7xkejfrCeOFjOJDPPbIB199WYG
	ohGPNQqpMxbm7AGk6P7ouwNS8Z2CYATnKZXeKxwCpyQBQcnpNcdq/FCOkH2ObDm8bwqW9ERGatV
	TsYYZTOlnhTWHQlPGqo0bF/krbrLh16UMBcztPOsP6fmRynC3hfCqTXw+Bpts7kM6CEZqRLWrb+
	EIIEL9QLLopCmVP4AQTp1Tmeo34gNfKPfWUy9jPaL0ZZRJc4ePz1lw5rB06dOSS72iDvxbi06XL
	z1Z76XoiOCqzan0hxZc3yFU6hGdHLPqJTSCSudai0m1KnKdqoVDmHSinILYe4W5ZRRblfw9BM4s
	37jXmCSOzYy7w6CorRfd1uc9TdKZs31BLpLy+jdxu1ofxS+GcxykmYXkt7EOpz1Mi8g+3TihZFQ
	lfnE8Yj73MezkHrjmvvmpLFstEg=
X-Received: by 2002:a05:620a:6844:b0:940:ed45:c8ea with SMTP id af79cd13be357-94a82e18340mr1326480585a.70.1796603115548;
        Sun, 06 Dec 2026 16:25:15 -0800 (PST)
Received: from markcachyos ([2601:5c2:8680:112f::ba08])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f49daa4sm790438385a.16.2026.12.06.16.25.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 16:25:15 -0800 (PST)
From: Ari Avallone <ari.avallone.kernel@gmail.com>
To: luke@phorex.org
Cc: gopi.kanala@oss.qualcomm.com,
	konrad.dybcio@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	okerixx@gmail.com,
	pierre-louis.bossart@linux.dev,
	srini@kernel.org,
	vkoul@kernel.org,
	yung-chuan.liao@linux.intel.com
Subject: Re: [PATCH v3] soundwire: qcom: wait for the link to stop before gating the clock
Date: Sun,  6 Dec 2026 19:25:14 -0500
Message-ID: <20261207002514.31979-1-ari.avallone.kernel@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204195210.3952887-1-luke@phorex.org>
References: <20261204195210.3952887-1-luke@phorex.org>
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

On Fri, 4 Dec 2026 12:52:10 -0700, Luke Macken <luke@phorex.org> wrote:

> Before this change playback was silent in 34 out of 120 tries, each
> after a runtime suspend. With it, playback was never silent and neither
> message appeared.

I am going to test out this patch and return back if it works for my Zenbook A16 (when I can. Might be a bit)

I have also been receiving this dmesg log, along with getting with no audio playback:

>   qcom-soundwire 6c80000.soundwire: qcom_swrm_irq_handler: SWR bus clsh > detected

Thanks,
Ari Avallone
