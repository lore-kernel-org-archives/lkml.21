Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380446;
	b=PEIfqp+M6iKDy2zTwKWEaSBGFq6Q8b/cfSyI4hJna5mYSTRMwE5jzb1r5rNqVBHdHeY+
	 FGrFaSoMv0tByr4NWdwlS01JXCjZnyzNZvu4RCz10zZJCi1Pmzc+1tFJQBoXRvZLszEgL
	 lR8WaurKkfZFNh7AwTJ7+RouMsOZx5OMDuxzNv/MGdXhC/AxrEkx6aqhg3yrmYv80xR+z
	 9mbGM5JuMf0+BQiNaka8nWoHHtQxcs1TX8g5lqYaS7GE2V0RJQ+yYgZueaTZCvQoOukb8
	 h/IBnswMmDABNlVmP7UQVwqR4wiw+fyL+h2NPGgHgrpC5/gI2AuKGsIfPVcxaNyKeyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mKI4TBpX8agAC1wddFaLahwCvih282+YzK7SGW5i3WU=;
	b=F497Yj3AOJ3QDN3eQ2YuVuBffvZOm21f69/MT5bWdbkSSowqgUxoeA1+MERNPHCPIhsm
	 N8jq15yHZsIkvHLAD2vc2u+1UDyiFqb8NguWwoV4YVQk+yWQlLaJkQRA3J+dyanbbTEQM
	 Yq9hFhAVRYVqrQWO+k5wr6T7mjDDL6MECfHQV54nYfl3A6vW7wQUdF0Rnyacv6M7Yuf+S
	 urqcZyXpVc+EUcsuD3HRX8V+AXPzXmTSonQ8Fe84tqiZc7X2IYDKWmdIbEz/ghSy/8y1P
	 GjX3vU5Q3BA6B3ApiVKxa5CJA918CEqTa1QDyX95PonG+vi5fbLYtVSfQaA1mRj9CPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uty3kgOy;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B754606A68C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 10:34:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B754606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uty3kgOy
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso1815206eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 02:34:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380445; x=1796985245; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mKI4TBpX8agAC1wddFaLahwCvih282+YzK7SGW5i3WU=;
        b=uty3kgOyc0EcoMQRNhrrWdQ/yd3yldC2ThOBuCsSvxZBWOgX6ddJaOXUnJa5AtBy3I
         q5Z364ZUftWaiF9t4NJQq6W68PPINoajvIOUs7/cwgAYv0L35F2dZWWZBIPnKzBiEWqS
         6p0vafji3Z6t+A4wBIxIAvrObn8HoaM3imjE6rBYgpQCVhxVLgAmovtL/EQYqDW53Ml/
         MSq4vr0MZmO1praT41rlHGvG7u02qYwFpcOSHCLu+Z1JeuPelxjr2NZZiMA2eanP3L0u
         LXcfoLqI4vC4PC1hV/MACxeeYOU03dylGUC6qcEBE1VhML3U4pwe5uFZcpIrGxyh3XEU
         BhbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380445; x=1796985245;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mKI4TBpX8agAC1wddFaLahwCvih282+YzK7SGW5i3WU=;
        b=q6gvzhG1/ygYwdTsJWiHorAe54xxbXosIucl6wxnkBVrfTryaZW57N7Q1sHwDPxBdh
         yiLnO2jBYEGQut4Nc64HHcgDeTQwT4DTWgNjzvDoqbVzhm2Yn6O59H4ZuxauVRlUdfVn
         Avpb09SrLKoc1uizo7JTQNOvOoALVHgX/zFHD7fJmHIhxNe0imKZr+lF/mFC9MQguWfQ
         K4Wvi5vS9TyQ2D4sEt3mz2QLMIWvSfPJ1+NRJgMpKzCTXxRNMcOwugNGYbV8/GFxJmYG
         YhpTCz0IHEJkJFao45SOK1leImsoZLcDkhRjv19AfDad+2cuaCF6KA6zgNwjxm2TBN+l
         /p1g==
X-Forwarded-Encrypted: i=1; AL+hErG2LSMzBCLAPhGtHyNE/ECbjcdGnk757ItFg1O84aT3kJrELhiDdhcfN1EWP40I9xrEak3daJvNM5jo+e8=@vger.kernel.org
X-Gm-Message-State: APuU4Z85qmpkZAONdMG6/MRhN2Pj1NOwN8j9nxhnifnhev+6oZoZFKO5
	gAE5dAu4pDFuUsf/HjUIBtatZRpHCXFBxSmiSxlGbR9LAS0MRjYBvHpA
X-Gm-Gg: AZFdTZc6qBu3iP6fLa6SF2jziBC5WnsqayVsu4QsAJiIGbo4J9NHzLNUIBjxFUvcoB1
	pp6zEh49XSLahRnydLInSDKksc5gOYUO/BDR3dcrsYWkTyusLCEz+OjJM7TFmMNxAlVAOHASirn
	OsDrX06nyo6TC7PSTYTQq2NWVsF5ywtKcn62BiHHgTkTbm47+jizzTHdKTJnDvc8KCw0BgMIeNW
	yKFFQNAy2/Sid+5qa7tiP5Ms4JvQBkOV1vi/qrtZgwF9eKXUE6JJ8JVuAXkqWI+S3tD2HASCxZ2
	jf7+pmE6x/wy2+PU6DWTFXRilqzhOE6U+b4x1uZee2umIcGgLmmsgvFXi/Qpz04skNV9Eji1X67
	Bgh1Krwvdd9PBIvDtsTeO/bvlCMI/oFzH0DlS7xW0px5OeeiHFmpwnCz3FVfJgDpTJv8PCZsVZU
	KSA0MKnSZMvq7LQ/gUHEdoIV29p8J9umpqv8tV3a09YwRuLhyek5vpIhhlDGkawZgBv3OmPP6ja
	RwEJbD9PIHh0Q9mnaBCz5pqUNb6KkdTl4Brh03/Rtb+C7LB/5xhmGUnoK87yqgFO4m6MIsBebGq
	rNas9uXYzqEeLDPmFYjmjvAfRHUPvZSB6NtqjjIxnP6OU/vrvsBeYpFvvR218mw5m3At1dBvCUX
	HZtqGCHeQYb2zC/bAamvc86+lwED73SJoUenB7/7SmWfwozIG
X-Received: by 2002:a05:7301:4717:b0:387:7d6:a91e with SMTP id 5a478bee46e88-387520d06e3mr1576082eec.6.1796380445317;
        Fri, 04 Dec 2026 02:34:05 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa42:d9ac:8d94:d81a:c8e8:49d9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875220c35asm6995265eec.22.2026.12.04.02.33.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:34:04 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Enzo Adriano <enzo.adriano.code@gmail.com>
Cc: andre.przywara@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	Maxime Ripard <mripard@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Pablo Mazzini <pmazzini@gmail.com>,
	Alexander Sverdlin <alex@sverdlin.org>,
	Jun Yan <jerrysteve1101@gmail.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Cristian Filipescu <filipescu.cristian@gmail.com>,
	Norman Herms <dockseed@proton.me>,
	Daniel Golle <daniel@makrotopia.org>,
	Alastair D'Silva <alastair@d-silva.org>
Subject: Re: [PATCH v7 4/5] arm64: dts: allwinner: add Radxa Cubie A7Z board
Date: Fri,  4 Dec 2026 07:33:42 -0300
Message-ID: <20261204103348.59056-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203-a733-cubie-a7s-dt-v7-4@gmail.com>
References: <20261203-a733-cubie-a7s-dt-v7-0@gmail.com> <20261203-a733-cubie-a7s-dt-v7-4@gmail.com>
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

Hi Enzo,

On Thu, 3 Dec 2026 11:31:25 -0500, Enzo Adriano <enzo.adriano.code@gmail.com> wrote:
> - Drop regulator-always-on from the fixed regulators and SWOUT2, add
>   the PF6 comment, use interrupts-extended and drop unused labels.

I booted the v7 A7Z DTB on my Cubie A7Z v1.11. The five patches applied
on sunxi/for-next e100b2aed274 and the DTB built with W=1 without
warnings.

The kernel was my lab one, v7.4-rc1 plus some of the A733
prerequisites and the EINT-mux fix, not the full dependency list from
the cover. The DTB also had a local 16 MiB BL31 reservation that isn't
in the patch.

- 8 CPUs up, AXP318W detected.
- PMU counting and overflow interrupts work on both core types: 200
  interrupts on A55 CPU0 and 276 on A76 CPU6.
- mmc0 at 50 MHz, 3.3 V, 4-bit. The partition sha256 matches my lab
  reference.
- SWOUT2 stays on through its consumers without always-on, and the
  unused rails get disabled in the regulator cleanup.
- The heartbeat LED blinks.

dtbs_check is clean with the bindings from AXP318W v9 3/5, IRQ-bank v4
2/3 and my UART v3 applied. I didn't repeat card hotplug or SD 1.8 V
switching on this version.

Tested-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>

Thanks,
Vinicius
