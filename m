Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319992;
	b=EtjOccWzJfAGLlbt+dT5BlIwb9lhqRO/nMZ0BFKjC1K5LGrLqsOWpmle2APP5Fkdgeam
	 CYstUsnbOrku+0Px7fskE3cXpd9OYOOBr+z3Q3J0C8GLnWz5usENmVaWB4J5JBHxbQu50
	 YkboMfwx8UoT9Ty4A69Vi2VWacPuxfzwPxZ2bSyZK0HNtT62sabr5eJTjaaipu7Bq8SyG
	 Q19jgA8arkl/xZvx2nRkqsnLLBRw/N+Cy2czkq4o7VxUNNMhZD8fR7fWl554Mr41vSsxL
	 SKbu+Szq5vnunk5+RmcGSXOhfB3gOGGKc3I8HuTa08GAN7yn5WxBObrU9z/DXnQbowg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319992;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=PVFMTZCNFGF6BTfEH+Kxttss79BV8zif2Qns+7qaozw=;
	b=lgKBP4o2uKQhsxGn/oKw2TWkT58xKKOlCURT0AOSVMgD71DYq9LOKDMSs1yQ6AEkTHYA
	 P/zeAbkTnSWvRxAAkW97knP75xeNl5GKgyZEOcVv+8McSXddHgQtOT35FLMERZ+L4DPke
	 xBskM3iPsx9jZ+pKtF8KG6UF1MJQ8EzyNXhNE+UTg6iK44nsaVfscLvaKT5fOixR00gYl
	 X8JgL4KlTHkCc5h0Aj8dBWakbBnxuZCeuB0kJfcOWU0N0eJ1yzvcnJEkqvNaqD1DyKTZU
	 zaEjIbZaa0eLNNdIPk8xHxrK0+jjj2x+FMwcbeQ7TTU4kRcYFTm/zKlQqU17cC8W5WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vp0CBys4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08A11606A322;
	Thu,  3 Dec 2026 17:46:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vp0CBys4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C21221F00898;
	Thu,  3 Dec 2026 17:46:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796319991;
	bh=PVFMTZCNFGF6BTfEH+Kxttss79BV8zif2Qns+7qaozw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Vp0CBys4PkOt9opWPABEQkaI/af20QQFadfsP5YcstHOoJ8qNY9XzBiMsGG2FaxiL
	 2Lk0tMDpF1irqJX89HamgzRMNlAhB7o5+o0f3Nju7PcExQxlPuZx8G/ighTgcEM0F1
	 nH4KWskeAPTJKO4heHTCv98fuYOr60Trv8DsnrPbRcBZSQv5oapB3BNpaS6xLL8/3b
	 jm33hjJwkqi+pbM8aGaP2YqU3Eqdkag1S7SNIqFUMBNTs/v0/BX9ttDpmeeQ5U2uLl
	 RbSVNFeV+ZGY7qp1b/FwHM7qCSKPK+rnFByOS2DeckUPXHa6iTb/vUgjEbuKJ1abk3
	 5/Qy2rAvlz03A==
Subject: Re: [PATCH net-next v13 03/15] net: ethernet: oa_tc6: Move oa_tc6.c
 to its own directory
From: netdev-bot+sashiko@kernel.org
To: Selvamani.Rajagopal@onsemi.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, kuba@kernel.org,
 pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 parthiban.veerasooran@microchip.com, horms@kernel.org, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org, richardcochran@gmail.com,
 andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 edumazet@kernel.org, piergiorgio.beruto@gmail.com, willemb@google.com,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
 jerry.ray@microchip.com, ciprian.regus@analog.com
Date: Thu, 03 Dec 2026 17:46:29 +0000
Message-ID: <179631998929.3146.7182752026794255605@kernel.org>
In-Reply-To: <20261202-s2500-mac-phy-support-v13-3-a2908fad2693@onsemi.com>
References: <20261202-s2500-mac-phy-support-v13-3-a2908fad2693@onsemi.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The new drivers/net/ethernet/oa_tc6/Makefile declares the oa_tc6
  module's parts with the old `oa_tc6-objs := oa_tc6_main.o` form.

--

net: ethernet: oa_tc6: Move oa_tc6.c to its own directory

This commit moves the OPEN Alliance TC6 framework from
drivers/net/ethernet/oa_tc6.c into a new drivers/net/ethernet/oa_tc6/
directory. It renames the file to oa_tc6_main.c and adds a new Kconfig
and Makefile there, so the module is still named oa_tc6. This prepares
for later patches that add hardware timestamping and PTP support files.

> diff --git a/drivers/net/ethernet/oa_tc6/Makefile b/drivers/net/ethernet/oa_tc6/Makefile
> new file mode 100644
> index 0000000000000..c51621fae8be1
> --- /dev/null
> +++ b/drivers/net/ethernet/oa_tc6/Makefile
> @@ -0,0 +1,7 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +#
> +# Makefile for OA TC6 10BASE-T1x MAC-PHY
> +#
> +
> +obj-$(CONFIG_OA_TC6) += oa_tc6.o
> +oa_tc6-objs := oa_tc6_main.o

[Severity: Low]
This isn't a bug, but should this new Makefile use oa_tc6-y instead of
oa_tc6-objs?

Documentation/kbuild/makefiles.rst describes composite kernel modules
with $(<module_name>-y). It uses $(<executable>-objs) only for host
programs and userspace programs.

Kbuild still accepts the -objs suffix for modules, so this builds and
still produces oa_tc6.ko. Since the file is new, would the documented
form be better?

    oa_tc6-y := oa_tc6_main.o

Later patches in the series keep the same form, ending up with:

    oa_tc6-objs := oa_tc6_main.o oa_tc6_ptp.o oa_tc6_tstamp.o

The -y form would also allow later objects to be added conditionally,
for example oa_tc6-$(CONFIG_...) += ...

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261202-s2500-mac-phy-support-v13-0-a2908fad2693%40onsemi.com
