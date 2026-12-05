Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796442914;
	b=k4pw0sK3TGfxfTGEvH1Gh4aDQccwBJ1aouFBfVHyw77xwKhCRmJc0JCpWBpvpw8y6WM4
	 KuShr8Z0w5d1qrPvudcO/khgyycV6EMbL/K4TnFn3a4gk7qUp56OOju0uWbqTdXC6AAsB
	 O5ksPNtIAjJew6poXdbqj/0x14hFLgrR8r6Gp2R56IHzIhYayJbrGi4VSJqilXfFiXWQX
	 ILYLp1NLsr0t2U7Sm09kenH3Ss9jleq4VvuntF7OxF3837gdWcARrAMNZH8/h56S3Vmtp
	 puv67rXzqps4kkbnrNHVS82oFPCoYolYZPT2/k5yiwOJMsVmTW4CK3/KUsrs2lM379A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796442914;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=R5Nir8SQESSZyv58B7AIPSJJbmD0nIWNHx4gZ2uqDnE=;
	b=vUvFV9Rfm3okp+qVKkqK7fE/nR9YfOKF36Jnrwyqyr0ClqVNNfQvLmBBoYcTyxNF0biD
	 EjDc50Tjh3j0Zlmv9s6h4DsoFDzVpzfRSDYdSmfHV2nOgBRRubMpP/FGhPCK6Jb/KO80g
	 T7trmYjn3UsqRk0118xBggqTVudVRiICFijKAN2A/Je/p75YuP+9ORydpH9R/9M+DL3Tr
	 jHRevFz8ASyTXlU3EsH+6P9xPxNFytNFs6gpBI8e8DRWwzEFRn91P5hYt7Pf6SQQJXg58
	 8kkfKnYziqNLWkaOXz+i8x9/w3NOvqtpKpd4cv5PmgmRDMsUmPCvw3WhNbcniCQMA5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="XG/oe0CO";
	arc=none smtp.remote-ip=209.85.215.226
Received: from mail-pg1-f226.google.com (mail-pg1-f226.google.com [209.85.215.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5314606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 03:55:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5314606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XG/oe0CO
Received: by mail-pg1-f226.google.com with SMTP id 41be03b00d2f7-ce103a1cf0eso1175063a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 19:55:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796442913; x=1797047713;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R5Nir8SQESSZyv58B7AIPSJJbmD0nIWNHx4gZ2uqDnE=;
        b=FT8jQEgrtssn2qNmik7P3/u4jIUw4tt9Zfq11qVPMIHsRVmL8ZetsGj+BwJqFoxQX+
         BpmPqMBhJjUnXcSyVc4dtYY6i/dok2/pjgCGUYc7fdWFW++OxCGql/t9auFHaJK07k6Z
         2DFQaDQNkAHGQVK696MtA2D2T3bZE3WwjdVD4sRri2T+Iru8nhgr3A4HfLzRno44OJd3
         rClVLwcOHVuDcX2bfiT+Ni0jqFPev8aFoKLJmtK3l/cEK4TqL9M9W3yD/fiXK/sTyu2F
         gjhsSaPAUIiNM9ChENVpIlXCpimCSZXkKUVmPhmim5XQZ40GicBWW//vRWwdTDk8AbRF
         2OyQ==
X-Forwarded-Encrypted: i=1; AL+hErF01gfK1sTPXl4e6KfIFYYKqUxTUGAYyjdqRb6RqSz4eaAjwowjYo6NALVkIq3VoWlpQM4VfVlJW/7Qh7g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBFqvTLCfpzyY+ZREVLBcz9esyviP1ujZ9RmlkMdHFDuTAIpbH
	jkEUtfkslOCKYTdu5PCBLHt9lfxN9kU1JTAYMnZayNfK+6/vvF77grIulIVUXXXDmnlfXrFWHFP
	xn2KJ7KpAQSOOtGrWuSivtypELl/XRLFyXmSMm7g3ta2x2Q4VwHxYyb14MKoXL76YVoeNXblJ8g
	p/xRWUvv2VQlX2gzeo/NKOxu3fxyKIP+VSRnpkUlO63+m9csci8b0nSwSWFEmHaQgN8W7lyJqin
	inB3Wkg5guRt80l4BRbZI/P
X-Gm-Gg: AZFdTZfuvZj5qi9LnH8xe1mZoW190JVfwoDrwS5S9vhRuEoGnn4u83TFggQ9neh3rj6
	w5JQHlywwSZ8O60kLY3NdtfYCThbXSXpmPbClSOX1aqOrLoRlkGkT2RYkb9AHFm4isP6Qt+Csd6
	5eYcPSWL4yHhhdG5lARbveZrho71+2YGRGxm3hV028h9p3qJEfCcU0KI12tITwThFE84dRYyin2
	cW9qiHQTWKkxYUA+2VCmmISnzOwTof0W917gu0YjkDZErIf3RgRi3cr5dkUiG0Gc5cY7NZNdtIJ
	GNuHXIxL7LupO5Flvf6mrRzponnwRb1JLZ78/dC/JiByfepqU7XHBCHbA3BCO9kBI0aZr1qdbFg
	W9dz6b4ohldc0xm5onZsmJ6s5Hk/WNEcjIRmA64LoW1Z++qR/oypJnTD0D1TADMcBIvx4TbCYhF
	MTS3ezewnp2ktVwUDuh6sYmWKMDrRehaPGWjKZCbkl3NY=
X-Received: by 2002:a17:90b:270c:b0:3b0:968f:fdef with SMTP id 98e67ed59e1d1-3b5e06a2568mr3800108a91.49.1796442912853;
        Fri, 04 Dec 2026 19:55:12 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c7629112sm5072270a91.2.2026.12.04.19.55.12
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 19:55:12 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921d44e2cebso22897076d6.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 19:55:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796442911; x=1797047711; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R5Nir8SQESSZyv58B7AIPSJJbmD0nIWNHx4gZ2uqDnE=;
        b=XG/oe0COIxUeOrwLi7ghvsheiAFKWsEsehjlePh1zHbRHXbCWPyFk5w1Le5XrNXMMS
         y8qX2sbt+h4n7sJZZhsHRlYD+jdKlR2kWu+XMO7Ws2q9XpjW4wofVtGm6ElmbJTCXlR+
         f9yPis6wRa+axmxSeljYXK/c7mPYBQ5hnCv64=
X-Forwarded-Encrypted: i=1; AL+hErFby6ZSINkOK8E5GfUOQSoyVnBOfinOvZa0oF+WnLYJfmQjjF9fAEdO6Te0+avvkmODaO0Z32Bdm8+KPGE=@vger.kernel.org
X-Received: by 2002:a05:6214:c85:b0:91e:9699:5f05 with SMTP id 6a1803df08f44-921e2465020mr68044436d6.31.1796442911409;
        Fri, 04 Dec 2026 19:55:11 -0800 (PST)
X-Received: by 2002:a05:6214:c85:b0:91e:9699:5f05 with SMTP id 6a1803df08f44-921e2465020mr68044296d6.31.1796442910966;
        Fri, 04 Dec 2026 19:55:10 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05a495bsm37954256d6.34.2026.12.04.19.55.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:55:10 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Kordian Chmielewski <kudzo51@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?iso-8859-2?q?Rafa=B3_Mi=B3ecki?= <rafal@milecki.pl>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: arm64: bcmbca: Add TP-Link Archer AX6000 v1 based on BCM4908
Date: Fri,  4 Dec 2026 19:55:08 -0800
Message-ID: <20261205035508.415306-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202100006.157858-2-kudzo51@gmail.com>
References: <20261202100006.157858-1-kudzo51@gmail.com> <20261202100006.157858-2-kudzo51@gmail.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Florian Fainelli <f.fainelli@gmail.com>

On Wed,  2 Dec 2026 11:00:05 +0100, Kordian Chmielewski <kudzo51@gmail.com> wrote:
> Add the TP-Link Archer AX6000 v1, a router based on the BCM4908.
> 
> Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree-arm64/next, thanks!
--
Florian
