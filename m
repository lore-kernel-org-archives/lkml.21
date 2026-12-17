Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533823;
	b=vrwfnbZKkTUyY+EP25h/JaOzcYJAxVemYd6MxnSH5GF54RVb/FLhNq+hYdfBEZaryhoD
	 HBIkj7cCI89L7F6n0Id+1Qi3twjY2B95ClRxIVXKi5RTULCNf9t+OmczDhaR/bhirwv2X
	 vljlAWoCezjxFmoFu4rnWSAKpFffMpU5oRPB5nyvTsq/VZD059VgKa/uSb+ua8pDjGcJv
	 Gw2ahqDf1DU8pO2WLS3y5f30pkl6wLevqgBwKNFcwhi6mNRZgcFmOuIpB2rB/8s7QTnvF
	 0yvvYA62ulnM7XndpT73vwkb0M0eCCXHlkMMWu7StpR0PnQIzz2MYsThcnURWM1nWeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=m5OqRw/AmfAfiIupCFOcZ3u2QaSSBiR8y0wX5Bsf4zs=;
	b=NQXQFJCn0XsVn9KeImAjn3DN7zsTwIHcWRww2a4JOCGQAhHkRo3pPkU7wsEQVYiddmxK
	 ws44LP83TwCowo0dMbic/VQlqvwXNAO/fPpuBKWD5Ux2lkyDNHeR4O419ClojS2onpM1m
	 m8uctKIO5QU+kriohOaU4tCHhXDIZDcB9jSyl9HZlplZAokcB0iOCXUj51T4n8NG3Al9E
	 4ny5FbZQcay52LggD9xlk/5c5aNPwMzV43PshfzUexR3Ps/bpP9eWTkwBIFFKDSEzGk7l
	 BQ20EXPy6hvwkYJOxfcBOGhbIaiRfJZi56k/fbXDGV6BlzsKq2jYACp3o2yLSWKx9uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AMVSZcfS;
	arc=none smtp.remote-ip=209.85.210.199
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA86E606A331
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:57:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA86E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AMVSZcfS
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8df6e0c8d9bso699168b3a.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:57:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797533822; x=1798138622; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m5OqRw/AmfAfiIupCFOcZ3u2QaSSBiR8y0wX5Bsf4zs=;
        b=AMVSZcfSh2XI6+biNxMpsnEHi5NZcXk270/omGljfMeSjmmLGdW8vYjIzUeKuTI52J
         JS2bo3WjyjicvTm72z9PZqCmi5Wz4/+cJcKtvg5dtixTCjLTV5b1CR9meVeuzWyidqTv
         YGenO52KWKJhdUth6ldsGRWflJK8JJjQWNsUEEZhJouIcmOKeZZXKl6IWecSaI0gsKC3
         RUuHZM8aSiw/byKDAO0PswB4riGTfXG4KLqQJkhp/jAJRajLdmvDbctWOVPaJZ/D4vg8
         yVSF7IiB+In1LHIjHT3d+WHzavA4qeCRL9oWGfQRgAsWdC/RqfGrMom63C50C8Gaup/J
         ldYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533822; x=1798138622;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m5OqRw/AmfAfiIupCFOcZ3u2QaSSBiR8y0wX5Bsf4zs=;
        b=ovJPHfx98waCnp46Aii4jsWkyLEQvdIh0o0VXSWgynQorM0fv/4udq0pg396GN4aqQ
         ZTf8tcPa4ToZe9JTEzLGr0N5DUeUrqgSFDfG6MqW15A6akXDltPhE5TDPOEi+3xTyXFt
         NqWrYc9Cifiy/4qIfk/GI43NSbWWtorc6uV/mr40ZkX2r/vsTizPLj0XznqEGkX+Ez46
         DgJ9UoIlTOIZ2bY8g3mqkyaglfFTRxyo8M0+T5jWJgKx2pXZDcBC84iMCYd2MN8ZpaNF
         5QLVeVAIaxAyYp60JfI4UwgBSXgikPY23ws0ZUD+dQsUSrfRnhx8iOLJvaXqyWzIKZeT
         OUNw==
X-Forwarded-Encrypted: i=1; AL+hErGxNechqk2zgGNXJlPSO2m505PjvEaT6DaUMhLgHNPb8voKECnV2NUjlXbg9HwtKh/oWJP0h04Dmxi5kb0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdzGt+uOil8eJRyL83eJJCq/XoBh7oFUiKChX7Xt+D5TV47Lnk
	L1AUZm9coN/ejSUVg+EKJpqQ1hnFmAdITACFjtYgxlvjrpHjanEgVT3zTAYi2Xx6NYVBN71zR+n
	V+CgKguRDqHQeL6M62ei6hqP6VG3743DK3Q==
X-Received: from pjwo18.prod.google.com ([2002:a17:90a:d252:b0:3b5:7aed:d10])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2709:b0:3a6:f1d2:57f3 with SMTP id 98e67ed59e1d1-3b9702eacefmr1973124a91.58.1797533821919;
 Thu, 17 Dec 2026 10:57:01 -0800 (PST)
Date: Thu, 17 Dec 2026 18:57:01 +0000
In-Reply-To: <20261217131140.84093-1-sieberf@amazon.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217131140.84093-1-sieberf@amazon.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217185701.1397594-1-rathodpriyank@google.com>
Subject: Re: [PATCH] PCI: pciehp: Power on an occupied slot whose power
 control reads off
From: Priyank Rathod <rathodpriyank@google.com>
To: Fernand Sieber <sieberf@amazon.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Lukas Wunner <lukas@wunner.de>, 
	"=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Shuai Xue <xueshuai@linux.alibaba.com>, 
	linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org, 
	nh-open-source@amazon.com, Hendrik Borghorst <hborghor@amazon.de>
Content-Type: text/plain; charset="UTF-8"

Hey Fernand,

On Thu, 17 Dec 2026 15:11:40 +0200, Fernand Sieber wrote:
> If the platform hands over such a slot with Power Controller Control
> set to off, nothing ever writes it on.  A later removal request then
> skips device teardown because __pciehp_disable_slot() refuses to proceed
> when the power controller already reads off.

Syncing PCC and PWR_IND_ON for populated slots handed over with power
control off makes sense, especially since PCIe r7.0 7.5.3.10 leaves PCC
without a defined default value after link reset.

As Sashiko noted, though, checking ctrl->state == ON_STATE alone isn't
safe if the card was pulled, the MRL is open, or SLTCTL reads 0xffff
(poweron = 0) at probe, and PCI_EXP_SLTSTA needs clearing after the
POWER_CTRL() writes so latched DLLSC/PDC/CC doesn't hit
pcie_init_notification(). Also worth checking __pciehp_disable_slot(),
which still leaves enumerated devices stranded whenever PCC reads off.

Thanks,
Priyank
