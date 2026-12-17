Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.240
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525763;
	b=AMh9w8aijtHCOY4fk3IPJNGmuLaeL3Nlmt76OBfE+B7TnxHT+LCg+UEclrK1O4LQTZdV
	 IpId7O09GHG0T3DLGecPtJUys79MYpkvq4CsBkk8uJXaGfkcBH5Tob4h4jzoX6312YiJ2
	 5LFbXeoCniUg8N5iMNBEP2hvOK0/fvEz5WJrtiTxbCGnMhRH1W4aeoSq23O5s6qhXA67/
	 1zdwviQOkJfSH/bQ/IobvpbeduCUSUX7QMnN/sZFzxHyN0u4R9N1rOMfGGOXDHlbmkusN
	 L9jRS5N/NU02sV0dh8xcTmQj8GThygxhfF+tS2WwbWq60PdV34eZdUV1+1q9QWzVWyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525763;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=dMXoLpOcG0o2uW3J502AQr59c4uYGiyQ3iYg29IDbws=;
	b=kwzqhxHQ72reVPSGh8sGXcM+Z3wOI34hmHYiI5LWcJmTjbxZHl3Ac11/uK810ERDKDuw
	 V9uIOMOxTbgO/VLiIvi5RN9BrTTtf7pN6y7RTK7DC8Z+j9azV8q3yPFHE6JVsyN82Z13q
	 8nauAQ0axPgFX318lal5nDK68kxMp4/d/SEb+IMjFegZG4mr4Ck1s39BUtFW4g0PA8M/z
	 kcUiHCIIMSPLzI/Yamhvy+uk1Q+1wL4P8q77k/5XXblcCtH/XMz+wNz/XAg4ltxvkD0HC
	 QNHknx0lBollkUSJJfEWdJqqaSRFve94oqWcEIaMz6cqNTCsulW6nRUiGJc8IIKgQfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=j0hPsB5k;
	arc=none smtp.remote-ip=91.218.175.240
Received: from mta0.migadu.com (out-240.mta0.migadu.com [91.218.175.240])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AEB6606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:42:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AEB6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=j0hPsB5k
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=l1K/D3v1OM1sIollC/1G3Zl0F5kY5uS8WlUdAr6ehXY=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797525760; v=1; x=1798130560;
 b=j0hPsB5k9FKf14XHCzq5xeIrWE1boPkUtKxR4X17+PZ4OXgSNos3unamA/fSI562e4mFZqx2
 QRL2pb2o+wy70b8+qFoRrv4yHkoVCBHyIcupqfYQCdt+PGdYojXjGvrQShfHvjqRTf30jOSvDZS
 kW7m7rBa6v3u85jKp0SklT9TmKDzd7K5j1GHhYbvNSMQt8sJewymJaPTlEz8aTaoUXYeu7t6tVV
 AYJrhwSIahJO5lGBZmbYyORJi9HHtXZM2cNOnjEoH/jcdD5ycXWxluBN1uLFx5dPYtsjGPA/cbG
 XNzuE4URbKjKoGk1bkeBsk3yK8+ChbDc4nE1rB5z2sTMQ==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6df02ae96477c0d8;
	Thu, 17 Dec 2026 16:42:40 +0000
X-Mizu-Trace-ID: 6df02ae96477c0d8
X-Migadu-Flow: FLOW_OUT
Date: Fri, 18 Dec 2026 00:42:32 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Ronghan Yu <dDostalker@foxmail.com>
Cc: alexs@kernel.org, si.yanteng@linux.dev, chao.liu@processmission.com,
	dzm91@hust.edu.cn, corbet@lwn.net, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] docs/zh_CN: translate
 admin-guide/perf-security.rst
Message-ID: <ayQQ-NIbrhzRhRly@wyuan.org>
References: <20261215172340.944876-1-dDostalker@foxmail.com>
 <20261217154935.111292-1-dDostalker@foxmail.com>
 <tencent_A38B491C4C139399835835E0F2FBC8BA0807@qq.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <tencent_A38B491C4C139399835835E0F2FBC8BA0807@qq.com>

On Thu, Dec 17, 2026 at 11:49:34PM +0800, Ronghan Yu wrote:

[...]

> diff --git a/Documentation/translations/zh_CN/admin-guide/perf-security.rst b/Documentation/translations/zh_CN/admin-guide/perf-security.rst
> new file mode 100644
> index 000000000000..ebd0cb040716
> --- /dev/null
> +++ b/Documentation/translations/zh_CN/admin-guide/perf-security.rst
> @@ -0,0 +1,299 @@
> +.. SPDX-License-Identifier: GPL-2.0
> +.. include:: ../disclaimer-zh_CN.rst
> +
> +:Original: Documentation/admin-guide/perf-security.rst
> +
> +.. _cn_perf_security:

Oops, forget to say. The top-level label is not needed, as we can
directly refer to a file by its full path in kernel-doc.

  Sidenote: Even though the English version has it, we better not
            add them just for "consistency". Instead, contributors
            are encouraged to check whether the top-level label in
            English version is actually used or not. If not used at
            anywhere, it's highly appreciated to write a patch to
            remove it.

> +
> +Perf 事件与工具安全性
> +=====================
> +
> +概述
> +----
