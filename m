Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443195;
	b=Ldk2Xtdz053XZO7U82C5cB+7N/TK85e6Diutt6UItB+Hn3v7r0NekvgEVaPfCKzMVhBe
	 ppokJ4xiFnBWso+0TJemZPBdFhkdL96/3QlBCRRm3DBJXUVOp2FQiRuc55GH1IwaHQTIZ
	 KbAZY+Xp7L8VRKUH1gOAf2RrJRNx78Vzr22woDejJ00+Yilor5AiwOLtrNMabtXKj5I/9
	 oIkxPEcliO8TqqRwFJdrJg4R/1a5T1U4tDSOggrqxqb8qXP5MnkyzLKVqRHTNuRqyeECk
	 NKFzjsqtYpwkakNw84a9ViVUURFhdzdW3ixy497cwnB8suPZ+nLni3vJBRnr873gE8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Subject:From:To:Cc:In-Reply-To:References:Date:
	 Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 Content-Type:Content-Transfer-Encoding;
	bh=PAWlNMl7T8r2bDBv6BDeQg/ZsXLayj5IrTWjguAOvpA=;
	b=OR14O9dLgWzpsPfuQkFMFHtXwMPPX/p2siRUferRiPE5G5yeVCB4D+RaRbOnQmWGo7sq
	 Q9roC0SNKU9Jruv9PiB0W2BzxPpcEEYmkBcMQcS/YmBszX18Eb93ny1jh7SN/QRD9voxD
	 Qffq1yj9lPqQy52/2ehPfw16eAIRoN52cafJQ2MptY3wL/irGHOWZ4Od1ERwBDHL+9vW4
	 1DyNPp2Tu4ZY5YAxf2YXnSz/7pOsjd9N3YKDzltsjQnQsqZuMHC2/0C7vlamCW/DsqlR2
	 J+ZVpir90ksKlgWjoMtwThfl8lrKupFRIT7IWyW0S2NqQEYtgHx/FMUydrehqqWeatQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rivian.com;
	spf=pass smtp.mailfrom=rivian.com;
	dkim=pass header.d=rivian.com header.i=@rivian.com header.a=rsa-sha256 header.s=google header.b=ojowZIxD;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23561606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23561606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=rivian.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rivian.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rivian.com header.i=@rivian.com header.a=rsa-sha256 header.s=google header.b=ojowZIxD
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f1d18fbb98so17204205ad.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:46:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rivian.com; s=google; t=1797443194; x=1798047994; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:message-id:date:references
         :in-reply-to:cc:to:from:subject:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PAWlNMl7T8r2bDBv6BDeQg/ZsXLayj5IrTWjguAOvpA=;
        b=ojowZIxDjR+JJR2YTrmRyFfdIAmCj4zhTx5i5GmSmlfLNjx+fP4U0SFxz6LJdvm6wa
         /7pOmGVrkabpLYW5JZ0RnBTSwbnjlSRq41h7K4ZFCRBa9tilRm/QIU2/OxZnOzgTtvMm
         eXKugODUEP88Hyxk1hePVFC2oX8B/J6UcKkwrQO/hdAK/ksZMLzSsQFmUOkUGls7nZWy
         29g17sMKPfyIOt6bheJYSx7Auh2rkJhDSCIVilJYsWxZ9GAYaHkhDDOT8nmP+QsINUp3
         Znmgyt/Auz9suUSNXC6dz5RHENr3UVC6KG/RR0OTgluzqAp7pz56XBhUOI4j27ZTeELs
         q4ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797443194; x=1798047994;
        h=content-transfer-encoding:content-type:message-id:date:references
         :in-reply-to:cc:to:from:subject:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PAWlNMl7T8r2bDBv6BDeQg/ZsXLayj5IrTWjguAOvpA=;
        b=XXgEQy4JL7xE+PrpFMXyMBCUpXhvBTq7DMetrJ4ZpA2emWkG57VVZ9Oj0zUVUd1J93
         91t9obK2SBRHO7UBysbRYrtQRvotHCtkPWnTNnSwRQunRe6EHhcgb7PbQG7eHUYnIMMO
         UTdGjy671aakF2jphXcJyoXliddVfGLonhRMoyGPznqnPAcSKldoFsUrnS9Ci7qYlkaZ
         ZNhWZfLyFkigXTUWfPzGGPJumUW682GyPGlLNV4CdT1kPGOiENX7bNGfDzSMiOYq77VI
         BJfXW08E8AWxcvFbCSaiVU9VkNavDt3JqkXV3v05bt7nqjuzvlwacWFBPkJU/5ZfdK04
         BOSQ==
X-Forwarded-Encrypted: i=1; AL+hErGP0bju6nLIORj7SO8VJQhAxYwZuEMiOc/lpWIIX4qEpEDUPUR4DpHCMSQJB/Z0S8cvp/dwbjJN8sE5h2Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWLHPkSfJtL1GYL1xkU5RG2/ovy9mSU2kIQUdJxA65DU3lSguz
	ZBjnv0W5KViYZs0zrTBPeCxHidwd6rdP3JG31wy1WFM6GHLwnjPV+dtleRG4r8ZdtdeUg+QSvM3
	Gmi8N3l0yTTdY26b5fJniWZwWprLk7zGfS3gHjI3j3Uwmw6NWMry+WhvJMds=
X-Gm-Gg: AZFdTZdJ9z0tlvfU9n09KmT8um4srrdsqjP8BXRqqI+HUrttfMwf+3r9rM+7q9hPaiE
	xAaxpbIk5e4oG7JyZRd9HSBtg4ZWP3sEqoD7jVSjCDbgmIDY05A18MVX/5dlolkqfQ/+u/p0cWn
	NkxQOA+22QOoK61hM9a0IcN57Dyw5l/B+u9SUFgLPslpJTl/U3sdmL1qP/EMYjxpzGt+RwEb9cX
	0EpppkgpsCrhHCxnLOjl9njHWXbVaLpI8vmwj75oza4gM5M0NwI4NwbFRbF+TcKhZdAcHeGo2S+
	XTwgjEyjuWcMfFaK03OLvGgUt/AfWw39CgkAEZeENUgHlKGXCkx/dWbCk6C2KfiaJFP7ve4JqkN
	FDWJIAsOuakTI0ITmJY+1uGLx1a/uP0N63G+mph+p31Lk7TLmsAVNdHkEo1guoJh4MyvzaLawXq
	2NZicH3TRCgmEUdQLcRtFrnPJO+2NpqIZrSQvd6QIWK6Z08+e7q2FqEhAc/ja8uwhY9DMdLEudy
	NbmiWy39NQr0LXtlNJk00y9ipDXkHyCNLE8ZNE+lD6hyGgGpQMRR82nGVn8fBJagR6n2akXYJ5+
	neDZLB3DAS9nPFOCT1qmQzqamTLYNyEtjqwc9HbhwvWRJOFOm9+uLdgRh9S2oFQB64jj8v7PBt3
	Hu92oHlAw63hViWJbHJJvoPysTQHKTBwxPmmY7spVMhTeaMxiIMiy/t7ckFHwJ6KXO3uFobbgQ7
	2uqQ==
X-Received: by 2002:a17:902:dacb:b0:2f1:4efb:5636 with SMTP id d9443c01a7336-2f52129f84fmr31656775ad.61.1797443194255;
        Wed, 16 Dec 2026 09:46:34 -0800 (PST)
Received: from ip-10-198-159-19.us-west-2.compute.internal (ec2-44-232-128-107.us-west-2.compute.amazonaws.com. [44.232.128.107])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a58521sm51971495ad.36.2026.12.16.09.46.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:46:34 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v4 1/2] dt-bindings: dma: snps,dw-axi-dmac: add
 snps,axi-dma-2.03a
From: Roland Dreier <rolanddreier@rivian.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Baineng Shou <shoubaineng@gmail.com>, vkoul@kernel.org, robh@kernel.org, 
 krzk+dt@kernel.org, conor+dt@kernel.org, Eugeniy.Paltsev@synopsys.com, 
 Frank.Li@kernel.org, dmaengine@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261214-durable-toucanet-of-masquerade-4fc345@quoll>
References: <20261210065513.429109-1-shoubaineng@gmail.com>
 <20261210065513.429109-2-shoubaineng@gmail.com>
 <20261214-durable-toucanet-of-masquerade-4fc345@quoll>
Date: Wed, 16 Dec 2026 17:46:31 +0000
Message-Id: <179744319136.1414552.517727044591802108.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797443191; l=1807;
 i=rolanddreier@rivian.com; s=20260814; h=from:subject:message-id;
 bh=f8h0KgZtWDxs69P56qMp+1oByswsN1b8MkaAi2TgrsI=;
 b=vavPTvQ5cqniaZmxGK3ab8w40Cm3cvQRyyo9juJ9FTdcCyGxPdQQjMF1J6GmKxx3zX5bz3iEA
 Py2gNDs2jBYCZUdf/7r4CVtTBc+lDqGpiwq8H+bPUgCr7ZKzE8c7ToW
X-Developer-Key: i=rolanddreier@rivian.com; a=ed25519;
 pk=C7SBXsDIlarq7BpINqyDL67XV/AGNqNt09NCCpFcExk=
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On 2026-12-14 11:29 +0100, Krzysztof Kozlowski wrote:
> On Thu, Dec 10, 2026 at 02:55:12PM +0800, Baineng Shou wrote:
> > Add the snps,axi-dma-2.03a compatible for the 2.03a IP, which carries
> > the CHx_CFG SRC/DST_OSR_LMT fields absent from the 1.01a register map.
>=20
> I think more of non-soc implementations are discouraged. You kind of
> received already feedback that a specific compatible is expected.

We have another SoC using DW_axi_dmac where this would help, but just
increasing SRC_OSR_LMT and DST_OSR_LMT alone isn't enough. In our case
the IP was synthesized with unique AXI IDs enabled, so we need to
increase RD_UID and WR_UID too.

Does X5 have unique IDs enabled in its engine?

Definitely interested in getting this work into the kernel - we saw
these big improvements (MB/sec) increasing read/write limits (both OSR
and UID) and doing single-channel 4MB memcpy:

                                1/1     4/1     1/8     4/8
    Local DRAM to local DRAM   1826    2084    1826    5164
    PCIe host to local DRAM     850    2118     849    3157
    Local DRAM to PCIe host    1836    2022    1848    5866

(just changing SRC_OSR without RD_UID, or vice versa did not move perf
for us, because we need both outstanding reads and UID slots)

What do you think of adding SoC-specific match data, maybe something like

    struct dw_axi_dma_soc_data {
            unsigned long flags;
            u8 max_outstanding_reads;
            u8 max_outstanding_writes;
    };

so we could set appropriate limits plus add a flag for whether or not
UID is needed for each SoC, although I think maybe the UID fields are
ignored if the IP is synthesized without unique ID support?

Happy to prepare a patch for V5 with this if that's useful.

Thanks!
  Roland


--=20
*CONFIDENTIALITY NOTE:*=C2=A0This electronic message (including any attachm=
ents)=20
may contain information that is privileged, confidential, and proprietary.=
=20
If you are not the intended recipient, you are hereby notified that any=20
disclosure, copying, distribution, or use of the information contained=20
herein (including any reliance thereon) is strictly prohibited. If you=20
received this electronic message in error, please immediately reply to the=
=20
sender that you have received this communication and destroy the material=
=20
in its entirety, whether in electronic or hard copy format. Although Rivian=
=20
has taken reasonable precautions to ensure no viruses are present in this=
=20
email, Rivian accepts no responsibility for any loss or damage arising from=
=20
the use of this email or attachments.
