Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542202;
	b=AFa6rwepAa3rFa3fDY984EzoSCZL8rDfLC4zbFK5OcGyB3/ovfaL/jUhJ44L/hPRFPjZ
	 7di2zYyW0kENsNAykpdCZAWdn7ciNJDscDdKsqaTUxURZbzte0ZRwZ/snHN5vkef4wQaT
	 sggrMJvogLow1zaR3SneyvhB9lndYpgr97VzJLCiF36ipBr7Ga0DjqJtH9YPu4x1YnhPX
	 vK38QMZTldoF1lsaTJgq1d9lhnKLIAPazoloFrPtGESRsEUS0IVpPilCDqn1reQhCcviX
	 upmYVFeVlXHlCX/uD8RVuS1IRnDiM60lq4B/7z+BzuXTh1bhIaT/GGWkqPrT8oH27Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=BF6pCGPL9LQNNpiBj49Ui4ckQPyyn0Y1GVTYGBCwgqw=;
	b=qaNVsbCWlWc8dgW6+L84jY299993p8ckx/NYqq9xoLcg0pSgv7qIFhfUtVByp2qsm+KG
	 WenuddcNp8KSQpXgRCOF7NnfXrLC59RmVIvYSneT/Z4ZNmc8FyBrFnNRCxTbXOiHVfWZy
	 7LedQiB1otNh8DNp96dMJQvLVKjVjBE2Oogzua0O66VN2F2GspVfOlRcjGeKHD1Cg/wg4
	 6LlfjNK7tgnGsj0EXoWokJUSVrTD0PAmSeyT0uB5aj2ttNUEA6b28qYclul8lZjJsZI2o
	 tK7lvOs2GF0Cnyf44yKuplk5XSyuaJSR8nqk/OjcFrajDgXdQINxq1v5JUaa23/wHXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Dg1o4hCB;
	arc=none smtp.remote-ip=209.85.160.198
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 700AD606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:16:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 700AD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Dg1o4hCB
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5602169ed7bso24169361cf.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:16:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797542201; x=1798147001; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BF6pCGPL9LQNNpiBj49Ui4ckQPyyn0Y1GVTYGBCwgqw=;
        b=Dg1o4hCBKb+w9G4LrVdntUtffGW6uSIlbdj2ZizX8Ojiu2fHlWKGkhq2gJSP2tE3K2
         mUTbDMcBFIWvZZD9zeECFRqCCVnB2qYiHmVK/yp7lnME3mGm6MF/5uu3Rp80Ijec2kI3
         tNp2kascTmWbPAcqsY61hap+lxIh7YzP18zahf+oVKXQ2lk9yWqydf54TZU18S93OBe9
         OgoOsoF3D5rilkTNOI3PWOjEjQzHJTf95OX95V8bUKRmx6nC125EGsXYolnx7FRDeZOL
         SO5nfHz9Plzr6tHIJvUU8MpxdsOOXb7vSquBQhZoGR67zz/VxIYzC5yq68OgRiyFgXsd
         4UBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797542201; x=1798147001;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BF6pCGPL9LQNNpiBj49Ui4ckQPyyn0Y1GVTYGBCwgqw=;
        b=EETC+Q1bm4ljH9sfd6yeb0IHcKZw4gIPIbJA9WOxxHSNLJ0YNV1yxM7yueHi/7AIq8
         YC2xwgr5ZNpA3B2HZetgMaVSZMMLmVRSOimnAgcPWTs9Ph/iiO7vaSMXOq++V5Fnqqku
         G0UETveihjq8V9WB1zbvZu4A1Lq7g4FNL7S67gT74h6ULShjhotw2VEArOoMniAO73IV
         fHdeCjV7Yfk9hdeOjSph6rK87OSHggrVH18QZEh198JmcmJku+47cfpbGIeYg7YSrmdF
         r51183Pm5XthjmOHExU/dARuAQ4fe/bBZ+jJ37zOyQKkEZwVbSST7An7aitK/W/1ljcE
         hGnA==
X-Forwarded-Encrypted: i=1; AL+hErEJ4XR4L7/chjuMZAbqp4OalgTppB0O2VX5efB56Elu/8Ly2k+aqtYeIwvBzY32N64fcMA7gqggeFg6NRA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwjQA9iNaW0dNc1ueiPoBcEYqsgyc0wtCYlvXoH3Jup3p4WKia
	ONL5jxTxloWr2t65C3e9u/DpfrIFy4jUN0xY6B4GI/kA3vQkLkDUVNVKh0vr2asF0kJJH8KpAHl
	7+OzBRrdUQg==
X-Received: from qtss1-n1.prod.google.com ([2002:a05:622a:a9c1:10b0:55d:38be:35af])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:a20f:b0:55c:cfe6:80c0
 with SMTP id d75a77b69052e-56050a1eaf5mr45563531cf.26.1797542201087; Thu, 17
 Dec 2026 13:16:41 -0800 (PST)
Date: Thu, 17 Dec 2026 16:16:40 -0500
In-Reply-To: <20261210014221.546-1-chenaibing@cmss.chinamobile.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210014221.546-1-chenaibing@cmss.chinamobile.com>
Message-ID: <willemb.16611cb8cfc4a@google.com>
Subject: Re: [PATCH net-next v3 0/4] cxgb4/cxgb4vf: fix the W=1 name and
 fw_version warnings
From: Willem de Bruijn <willemb@google.com>
To: Aibing Chen <chenaibing@cmss.chinamobile.com>, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Aibing Chen wrote:
> Building cxgb4 and cxgb4vf with W=1 and the allmodconfig COMPILE_TEST
> configuration fails today, because -Wformat-truncation is enabled there
> and CONFIG_WERROR turns the warnings into errors:
> 
>   cxgb4_main.c:1074:48: error: '%d' directive output may be truncated
>   cxgb4_main.c:1356:47: error: '%d' directive output may be truncated
>   cxgb4_uld.c:141:38: error: '%s' directive output may be truncated
>   cxgb4_ethtool.c:209:52: error: '%u' directive output may be truncated
>   cxgb4vf_main.c:371:38: error: '%d' directive output may be truncated
>   cxgb4vf_main.c:1560:44: error: '%u' directive output may be truncated
> 
> These are not only build problems: the MSI-X interrupt names are cut in
> /proc/interrupts for a full length port name plus a multi-digit queue
> index, and the ethtool firmware version is cut as well.
> 
> Patches 1 and 3 size the MSI-X name buffers for the worst case their
> formats can produce, so the names are complete.  Patches 2 and 4 use
> scnprintf() for the ethtool firmware version: the ethtool_drvinfo layout
> is UAPI and cannot grow, so the string can still be truncated there, but
> the call site now says so and the GCC builtin check no longer fails the
> build.
> 
> Tested by building all four objects with W=1 in a COMPILE_TEST
> configuration: all of them fail on mainline and pass with this series.
> No cxgb4 hardware was available to exercise the drivers.
> 
> v3:
> - fix the "%s-Rx%d" size (30 bytes: the queue index is an int).
> - add 3/4 and 4/4 for cxgb4vf, which has the same two warnings.
> - describe scnprintf() as silencing the GCC builtin check; a long
>   version string is still truncated, as before.
> - realign the FW_HDR_FW_VER_*_G() continuation lines.
> 
> v2:
> - size the MSI-X buffer as 2 * IFNAMSIZ + 11 instead of IFNAMSIZ + 27.
> - use Link: instead of Closes:, as the lkp report is about an unrelated
>   thermal link error and only captured these warnings incidentally.
> - add the cxgb4_ethtool.c fw_version fix.
> 
> v1:
> - initial version, cxgb4 only.
> 
> Reported-by: kernel test robot <lkp@intel.com>
> Link: https://lore.kernel.org/oe-kbuild-all/202604141419.a4vuNBN7-lkp@intel.com/
> Signed-off-by: Aibing Chen <chenaibing@cmss.chinamobile.com>
> 
> Aibing Chen (4):
>   cxgb4: size the MSI-X interrupt name buffer
>   cxgb4: use scnprintf() for fw_version
>   cxgb4vf: size the MSI-X interrupt name buffer
>   cxgb4vf: use scnprintf() for fw_version
> 
>  drivers/net/ethernet/chelsio/cxgb4/cxgb4.h    |  2 +-
>  .../ethernet/chelsio/cxgb4/cxgb4_ethtool.c    | 28 +++++++++----------
>  .../net/ethernet/chelsio/cxgb4vf/adapter.h    |  2 +-
>  .../ethernet/chelsio/cxgb4vf/cxgb4vf_main.c   | 20 ++++++-------
>  4 files changed, 26 insertions(+), 26 deletions(-)
> 
> 
> 

This series conflicts with current net-next in
drivers/net/ethernet/chelsio/cxgb4/cxgb4.h. Please rebase onto latest
net-next and include the maintainers from scripts/get_maintainer.pl in v4.

pw-bot: cr
