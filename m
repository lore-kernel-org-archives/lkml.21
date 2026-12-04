Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796358204;
	b=u0ziFgYEdH3sLTa90y5gNng2QKbmimbXikml9wyrsDv6VQt2uFKYS71xFu7VsjzLtwF/
	 0NDHW2qCz/WaGe7mOdHPAU2LxYXerzfygR4/As7cTLyvnQKDcmO9ruMQZED0Qj1E0s4jn
	 RQK0quV8FsJFqs75wXjACIpqEJtnKCd3J6Is5olwNLTYSdMUv5w6JKQQwRnpi/NtzXPaT
	 twLKjJr3HCfXEm+WuK7RWTX4qYnsVMiJxBLfd/c/j3FDDhN1UiPv8tm7Y75jwoM446ty8
	 ShoG6eO3RpUxKRIkzj0OjOGtS7hc+9Tw8jJFXdfIDG9aNQGET0B105z+HB34R+GJOow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796358204;
	h=DMARC-Filter:DKIM-Signature:Cc:From:Message-Id:References:To:
	 In-Reply-To:Received:Content-Type:Subject:Date:X-Lms-Return-Path:
	 Content-Transfer-Encoding:X-Original-From:Mime-Version:X-Mailer;
	bh=RdN4gsDPczkyLyEBX4H+t97/jwoWA4reUQ//bxuzQzI=;
	b=1b2ii1ln2Mo0SH5cSBxviTjTYGxd+IWVnHLgJ+6VhhRO+DSe7OCNMFz+wD8Rl1hJQ3Ig
	 cyrnMRm2RPWvCYTWiJn0DkmLF7d3loNO5vJObwmWyZ/dMaMMaCzd/cJxigAtKb3n7h8Bi
	 kITSCbUk3Sy76Jgbl+PntgxMo9K4DLtBR+Upej5BG4AwKowZILWH1iO1sp9vdGIl2OScl
	 ykrJSAmv2KMursh58SqJtGFlOIjvz6v9BpIX6x8d43vfCAIuTfzR+TxI3d20ToXz6RiA2
	 WQRn7rR/pReXnLkn4t7hKTBCMkMUNZM9eVCgHnZpskVjnmrlfgnE1jEKnNU73Ef2CPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=deepcomputing.io;
	spf=pass smtp.mailfrom=deepcomputing.io;
	dkim=pass header.d=deepcomputing-io.20200927.dkim.feishu.cn header.i=@deepcomputing-io.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=oBSHfCPt;
	arc=none smtp.remote-ip=209.127.231.37
Received: from va-2-37.ptr.blmpb.com (va-2-37.ptr.blmpb.com [209.127.231.37])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF933606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 04:23:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF933606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=deepcomputing.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=deepcomputing.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=deepcomputing-io.20200927.dkim.feishu.cn header.i=@deepcomputing-io.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=oBSHfCPt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=deepcomputing-io.20200927.dkim.feishu.cn; t=1796358199;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=RdN4gsDPczkyLyEBX4H+t97/jwoWA4reUQ//bxuzQzI=;
 b=oBSHfCPtXoUbNeP75pdPf1sMqnIK9swuE1hCsGb6LWacPqF897pvcwusB269xwwbqdePHF
 CB4IS9PGvsnaXoHVoPmZ+aioiLDufI1dYnm2CeQ2QM7lHYLh8qCEBU8f7O7xAKsX/IWFHW
 owfsPBzHt0S8zJohJZFBOn6a8RD8w1s2CbeUWhRVnOpy7sfI+vZdLHvdWlgVyDN2GY4VVT
 SskSZlfdw3bFTSfD/8fOXknfBt0pJGgSsTbX4hbe5kpPaSO2YubNdSqAE1wtYJdyr8+hAR
 YnB3gh+1O6mk5+tkSAatoGdARKYr4W91Umy4YicX+I1TwTvUBBzz2dV70HnqFA==
Cc: "Yixun Lan" <dlan@kernel.org>, "Benson Leung" <bleung@chromium.org>, 
	"Troy Mitchell" <troy.mitchell@linux.spacemit.com>, 
	"Guenter Roeck" <groeck@chromium.org>, "Rob Herring" <robh@kernel.org>, 
	"Krzysztof Kozlowski" <krzk+dt@kernel.org>, 
	"Conor Dooley" <conor+dt@kernel.org>, "Paul Walmsley" <pjw@kernel.org>, 
	"Palmer Dabbelt" <palmer@dabbelt.com>, 
	"Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>, 
	"Sandie Cao" <sandie.cao@deepcomputing.io>, <devicetree@vger.kernel.org>, 
	<chrome-platform@lists.linux.dev>, <linux-riscv@lists.infradead.org>, 
	<spacemit@lists.linux.dev>, <linux-kernel@vger.kernel.org>
From: "Wang Yang" <yang.wang@deepcomputing.io>
Message-Id: <20261204042310.2985518-1-yang.wang@deepcomputing.io>
References: <20261118085742.1817536-1-yang.wang@deepcomputing.io>  <20261118085742.1817536-6-yang.wang@deepcomputing.io>  <awlv4wDjNQ8nXYiH@google.com>
To: "Tzung-Bi Shih" <tzungbi@kernel.org>
In-Reply-To: <awlv4wDjNQ8nXYiH@google.com>
Received: from ubuntu.. ([218.17.141.187]) by smtp.feishu.cn with ESMTPS; Fri, 04 Dec 2026 12:23:17 +0800
Content-Type: text/plain; charset=UTF-8
Subject: Re: [PATCH 5/9] platform/chrome: Add SpacemiT K3 eSPI EC transport
Date: Fri,  4 Dec 2026 12:23:10 +0800
X-Lms-Return-Path: <lba+26b124036+9d6c28+vger.kernel.org+yang.wang@deepcomputing.io>
Content-Transfer-Encoding: 7bit
X-Original-From: Wang Yang <yang.wang@deepcomputing.io>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.43.0

Hi Tzung-Bi,



Thank you for suggesting that LPC and K3 share their protocol helpers.

In v2 they share response polling, protocol v2/v3 transfers and

readmem. The EC core requests the IRQ for both transports. Existing

transports keep their low-level default, and K3 uses the rising edge

from the board DT.



I have posted v2 and would appreciate your review.



https://lore.kernel.org/all/20261204042112.2985112-1-yang.wang@deepcomputing.=

io/



Best regards,

Wang Yang
