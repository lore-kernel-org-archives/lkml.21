Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797404502;
	b=uycdfDJtpkqoMlUkrA4LhYVzzDx0uspgAHZhBzR6pdCU0BkGixpTNxg7D55a3hgytNo5
	 Va1laC269lCxhaSkNWkFKUAWbNv2vyaCB1aXE4L2zfPx4Expy47YiGGh14motyGGRohsw
	 vGBBg9NffnwRe3D7yhzCiwhHEtwEUTVZVs1JOUTpixfkFWQuk4LUE+uXFUsPG047iDNpQ
	 KJuDlkTUIoUx5/kno3dAptplHP64W2jw8M6x0pZmm47/Xfqr1v3zaRDOsfvF5knNhjbBQ
	 QPpQ63gFK8SRLvHqNsITGD3qaI9AK+t4B7fss9XqlbTZ0P1ZV+qKTq0NTosMVAzTiKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797404502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=LNmMm+YBiSDTpUhTWD6lvcDk6wUuaWxRDqK9ffz2nLw=;
	b=ImsnehuNMVMuF68slnYgpW0bIKbjadBoGgUpPLnYuzpCX+UsdNETYKjYMB1UloAD4qdZ
	 RHOZd99KtcYxNwX0pPGmGzMAZMIhPF3tPlrgCE9wV8m83f4lzOuLtJJgjcIb5wG8lGxHh
	 NvcPXVHgF+snpIfcBjrQyJ7oqGfqfvIZZ2yaaO9KsoFsQ3GyndFfmHJzyQdLeskCJF81Y
	 NZd3Kra4PH7GvVDJyknZs1STau00t/FUwcpduC/tH1d3iJ8TxSJmcJkn6ZkJVtHf5RXYw
	 X4tFEv/kz24Y2L36/a9GnfDJBrH6gnMjhuAADIkFJYSA5agwK+vmLhnK8cVxmollrGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pGfMTwNZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF38E606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:01:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF38E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pGfMTwNZ
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-923f5ac8741so15861816d6.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:01:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797404501; cv=none;
        d=google.com; s=arc-20260327;
        b=mxBnvsyeB4kq+IaCrwj8YFVWk2Upo4QSjxri7dabLEYITSpkXCdg4ehkFNcN8JBvSu
         5hZOgDSZJvuYOb7ShyelRJdu4Qpnx32SQ+38w160Y/SWRbUcdCj3bB/enGCwUM0m99KM
         RQZgy1RkXzYrr+wGfKcuuvVopWOL8fridCVymC6SoOK9bi77LVB+U2rM+tz+MxuYOHwX
         kjLAjZClrWjrp+kk92IlQXxAEj1FY4A3wwCa5c57HQ1ExyEFEd4Uz+6czTgbgOHEFlMw
         AATz4nXcedSFQ9trgWX1zOBhzKCcFHYdWV3whRhqUsJuFhhaO0SnDDdSOd2TZwZkIo8H
         525g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:in-reply-to:references:mime-version
         :dkim-signature;
        bh=LNmMm+YBiSDTpUhTWD6lvcDk6wUuaWxRDqK9ffz2nLw=;
        fh=z7WOEjoq9pyml3D/t6lBCfIiSHj3l9tRt4IdE/2P9so=;
        b=K+yZ3iPR1+xynxFMvQUnn9XMzuWRCRiyYZxPBJrsozKFrnpuqHvAZ9KEUO4ddmmgWb
         islxnN4kCgXvGAg70OXSxCYy/letSH3aCustC0sa3jurjun9s4YuC7l2l3Wejxt1mcOB
         EOot2wtvNbsNns7zbEqo2j1DARDxdowHUXitTudnZjT+2EwTszbCKvF8sJqdTa/PyLlN
         f/Dad9KVD0QeYyHMNhkj6cN1R96KEmJ5bGsog6/0EexyAZ2Tqf/NSQxplqPCsySZjjSz
         /PRH/pfRbICmZxTZ+YLwdU9PFSzXta7HPEhq3REEhbSio+btDCp7Jg/AUe3qZfAKSXE5
         isGQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797404501; x=1798009301; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LNmMm+YBiSDTpUhTWD6lvcDk6wUuaWxRDqK9ffz2nLw=;
        b=pGfMTwNZB7NtLEWCbIdxmy7sKYY2hzGDGdNCqGz2/KrE+NS1DPZhScAsJ7kooyL1ku
         x60sfTeAimOwddk2HR0JtmHdO0fRWm4JhiTqJQxp/ovLG3U3AUj6HFUgVJS1JgnQ/5us
         Lc999npcqU+CBY3IIViq+QzGl43Ggc6K9KKKMjNTGTw7vxbuHmhk+2ARhe31s5tqtMu2
         uThAXTQlt1wwovtswCdo1gSyOf7xZWqQajo79vgeYZUkTjbx8TLvC6+J7xltH8EVC14W
         1impeVZpeVNAC/2hEGJ/PR7LoBoTFKRvWbxwXq1xdzqrU+39cV3c6OraRVJxV5f9OU8C
         5Jng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797404501; x=1798009301;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LNmMm+YBiSDTpUhTWD6lvcDk6wUuaWxRDqK9ffz2nLw=;
        b=hFNg+prv2jK7Chf75/6ex8pwjSlGz7o1GWp17XUMpNJyQ/tYO7WTKYRoxdYCWHmCeb
         6TOdzFHEkhelbRskZLiFa8TZHPH6y06nAzIw99F2lNt44dwSYdBEhSk2NMBvmAD5rChI
         4A54Goj43cbxeEaVdBSIodxopTg/01CMpsnTsZ3SQhRRzTm+GfCLq2UKhwzM11sGtVcN
         YwO34WvlZAJTFdQkPJE3JQGxuR0GlQZXVlI7q93V/9EkagNjdoyLRqLfKLlbnLJ4ysrx
         DLmqoWSbDCMOBG341yWTZr1ygKq117jFPb4iNmxLGXj3CNS7gxw2nN9zv/b8dnGDTfTd
         1ztQ==
X-Forwarded-Encrypted: i=1; AL+hErGfpL4ZegwJbXSFuVJU8ax63V9hrglFEKY3Jbab57H7h+gAp+ZI8ElHYTANiNSMdcsKuYi4C8n6JlJjCzY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHt/aCMqhO37KrkAi/vZuJanuC97bHQzhGNbMYR5kPJ7TEUZiSQ
	cI90T1d0SgcuuiXu36BuBWPaxA5VqX8ajHOFSsMmaSOBqhDsxzcOsiEb8/36kPU/TOojFlqxM73
	KB24YxQIPX8ki6QbTMR54qOtwZum2jNU=
X-Gm-Gg: AZFdTZdma1bblyrUcQ+fpg+SwNugdO0b2wWE0IgFc3fqHBmvlliCVdd/rgT0ik6sG3C
	ZfIAj4fkREz1tdkkKbjP1P6bSD9UnUbuXu1ffTtIPgLt1cXpihiQH4Bf/LOg93Q3kSmSox0utzq
	CHBcomFm19bojdNZ40yDoQwhyJBpGk5EZbsRanNlbwa65Mw1n4q6Nkj1GiZAFzpuc5VnIoPak3N
	2LrVu4d1oAgHenKuqbv56VEtiRibu7SKACbXTMdPxd3ffNPrLoD4QT1SzVkX465buxYXluEtNZQ
	aYymY/mpmkd7au53gPyxeOQLF79OGi63PjVZKfHDiMQ1tMB2Pf9sxbLumL/c3ykjtQBVLMmyH7I
	JVoMNy8EvFh36F36rQZaVtXI7k1UlLKgJ4VV03iQw+uLJeohA3nRgDsONHnJ0z2+qgxzLTd0XD2
	enViMyD8G/FM6U
X-Received: by 2002:a05:6214:45a1:b0:924:2aaa:8014 with SMTP id
 6a1803df08f44-924355fe8d6mr34102156d6.7.1797404500619; Tue, 15 Dec 2026
 23:01:40 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124224318.227478-1-ansuelsmth@gmail.com>
In-Reply-To: <20261124224318.227478-1-ansuelsmth@gmail.com>
From: "Christian Marangi (Ansuel)" <ansuelsmth@gmail.com>
Date: Wed, 16 Dec 2026 08:01:27 +0100
X-Gm-Features: Aa3M54rlhh3OMmSb4HnklsCMgpy92wuleiBhvpHKyYGDo2wpUVoW6pFZw48dAIs
Message-ID: <CA+_ehUxWMHav_dNwpfnQe=t_cZYJjFMygXdaGQgiKQHVw-qN9Q@mail.gmail.com>
Subject: Re: [PATCH v6 0/2] phy: airoha: add support for AN7583 PCIe PHY driver
To: Christian Marangi <ansuelsmth@gmail.com>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Il giorno mar 24 nov 2026 alle ore 23:43 Christian Marangi
<ansuelsmth@gmail.com> ha scritto:
>
> This small series introduce support for Airoha AN7583 Gen3 PCIe PHY.
>
> It's not possible to reuse the EN7581 code as the register changed between
> the 2 SoC and also the setup method changed (different calibration logic)
>
> Putting the PHY in a dedicated directory is also needed for other series
> current pending that will add USB PHY support.
>
> Also a dedicated schema is added as the register names is entirely
> different compared to EN7581.
>
> Changes v6:
> - Rebase on top of phy/next
> - Address suggestion by sashiko bot
>
> Changes v5:
> - Rebase on top of phy/next
> - Add Review tag
>
> Changes v4:
> - Add REGMAP_MMIO to kconfig
> - Better handle exit
> - Add additional info on QPHY usage
>
> Changes v3:
> - Improve example for Documentation patch
> - Deinit G3 PHY on QPHY error
>
> Changes v2:
> - Drop move patch (handled in different series)
> - Rework to regmap implementation
> - Rename files to more specific name
> - Add .exit logic
> - Drop QPHY in favor of external PHY handling
> - Update schema with new requirement and improve example
>   Link: https://lore.kernel.org/all/20260827122127.18874-1-ansuelsmth@gmail.com/
>
> Christian Marangi (2):
>   dt-bindings: phy: airoha: Document support for AN7583 Gen3 PCIe PHY
>   phy: airoha: add support for AN7583 Gen3 PCIe PHY driver
>
>  .../phy/airoha,an7583-pcie-gen3-phy.yaml      |  65 ++
>  MAINTAINERS                                   |   8 +
>  drivers/phy/airoha/Kconfig                    |  11 +
>  drivers/phy/airoha/Makefile                   |   1 +
>  drivers/phy/airoha/phy-an7583-pcie-regs.h     | 377 ++++++++
>  drivers/phy/airoha/phy-an7583-pcie.c          | 831 ++++++++++++++++++
>  6 files changed, 1293 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/phy/airoha,an7583-pcie-gen3-phy.yaml
>  create mode 100644 drivers/phy/airoha/phy-an7583-pcie-regs.h
>  create mode 100644 drivers/phy/airoha/phy-an7583-pcie.c
>
> --
> 2.55.0
>

Hi Vinod,

any news for this? It does have review tag and no complain form the bot...
I also checked and there isn't anything to rebase for phy/next.
