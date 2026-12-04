Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382025;
	b=bL4UaFpQKznjfS7oSAIG0QchYMCco6QAf9+QuCjhzWhRT+7E3z9dag9fBVLCNEfwV17a
	 s8AYfbFW2yCqXr5st5WeEKwHoPVc0yXP7r14Sn8LP7g5FyN/jrAGGoG2iyMrBSatlw8P3
	 aPazyBb1vaht+WKsms4HF4B9nVxCEiEK159CeWGcTsAFxjBhfauGTz9ObpRGRkwNE5aco
	 6efu6ZR3yjAenJOJqdFPdjO6z3nhoEAmRQrvnvwvq/KmyHSVTzTrf0mQj4uq2znJFukgy
	 owFdv8t6KFRKISfZiIhQfO/ads/WxmWhcy+QlPEe7ghDrq4niLzjfGnj+j8jHEZis4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382025;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=405WPr/Ei7SyAkSjMwS7xjcl439hxREjwyHqGTXgRPQ=;
	b=MXaRSMugtRAnI5Cuj+Fl/CyWiIG7U/de7GcAkSFBLFUHzamQ/5zIX/te5sNbP1SSXkpb
	 Uy+oAglsdd02FxiWbpT5TTpo5zMTjs4oLXp4oePz4c9gNdZ0qAYAHh0/KPH4ZogIQf1Oe
	 MC11MkO4jQiiJmsqE68q71rL6Le8HLSj/B7NQxjOo4RfssuB02lmzcjjlq/IxNyggBP7c
	 WjqKt+XldO0j8PfaWLEwbmnRJG6voLBblI84ozw6IQ+p7gS2XMeN3eJhMLcdMJqxr4DG5
	 hRGY78zSGjmTKXgCfKSTqqjhVCNunc1SpCI+5UeU5T7iULGWsToNfIioBAUewIx3aPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yosoro.hk;
	spf=none smtp.mailfrom=yosoro.hk;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=w8aqTqLF;
	arc=none smtp.remote-ip=162.62.57.252
Received: from out162-62-57-252.mail.qq.com (out162-62-57-252.mail.qq.com [162.62.57.252])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 545D6606A32F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:00:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 545D6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yosoro.hk
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=yosoro.hk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=w8aqTqLF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796382020; bh=405WPr/Ei7SyAkSjMwS7xjcl439hxREjwyHqGTXgRPQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=w8aqTqLFdn5LjdGQ3C+2y7PK1GBi7evzyqXB2vWJ+zCucYo/S4mhbwysaUonT2ZCP
	 cPYLVNDYzLP7lz/2CgeE0NgpmIY5sHOW0Wy0SbmgUykf2lgKfatvhhhnJkqgHQmCcP
	 Tz0ltWpaiK2vNGVluOIcgvGCfUQjbyMPCIKyvhQg=
Received: from [192.168.123.32] ([122.191.232.216])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 11994A6; Fri, 04 Dec 2026 19:00:17 +0800
X-QQ-mid: xmsmtpt1796382017tulc044yx
Message-ID: <tencent_03014C0B5D885E066656E844EB021352E109@qq.com>
X-QQ-XMAILINFO: MFkgsonL4eTuZ8ND/VHZGgjWH+PEnIJWkSrxLhuBlEzueQt9UdVasCMoDxPd4o
	 q7eMO7O/XKb+a+lY1/QXRIFIDPOE9bLheW+QSRU2P17leecGwGeHUjbSIvsfFnEZEWmKUE38YJIz
	 1g5I1ZZjihYKMEsCuiiYViZU49PWN2rf48Om57aGmRr6RwhJWkdhP8ttpAosJfSLz6015eMVU46U
	 9TySY88SAm4+6eTxyis9U5YGxIFMZHoNQY65JtPaldv0ltOGXVqMX4J6xrRPZ6IW0ZXtjFeLdDE1
	 MxXcU7iBVv2pJXfr15jJNOPfZCBsTLOeY5hGiPQqkiuwM7+/o4jWZ2krOPYkzLEGVIsuAy1Pv23U
	 f4ZHuf4PWJWYnlgQ0Tbw2BBgUELCulJOBQVI9WvHLe2wZnpTJREp5e8d0PyKwa6Md8pf1p1IX6h4
	 DrtS1yQNNt4kn05zPRHPct8ZcjkNZxaiKAc7BEnQTlvEj4eDa/wqxstccmEb3s2+PPlYV4pBb9lz
	 kYkJBFKz3MctGZ5S5XIL5UVlcL/f3MicZl1yVy9PdSJeCqfc/rm4AvVAa4oSanW1coSk9OklQeAt
	 AoXZKDDfsuRi0L30lCgKyF03iFBMDvaFq938Q0v6l+dEsS2knSJxKoEECbmXSOJ4fucwS7fDtaUa
	 kqu6Kt4Eh6s2bh5KQw8tsk1d+iFk30e3MiB2fG0eYxgeUmAQB6FyfFPQEPLC4+ZZrxNAJQ3W22mL
	 /BfYsN1p4U8ImSvtpsEO/Ii9YDNlBbvxfT430BS3/nwM+rEda3uUSP5LCa5N2oBhjwgZ4vkGqWQj
	 atDo+CAgFTJ1UgV2FD38RFQ8Hm57EZDxGebapXVJps3eVp91CP8KMgDnlOT5aj9o8CTMYED5efoy
	 qvH9XouBZr24Jw7k0plRcr0yyVmZRr1xQsaqfeS/CwI744NWcP6csiUdkouT0rJHIU8R8OG+JPqK
	 MqcMOA6nvYFv6xxMXgs0AuEaN5bU/rJW9ruLGgnHLRvKtmnnKnDWyPQ7l2K/otpfJK93mLhgIqEl
	 unyRsAKvVm/C7Ey0hPdXfD5D6asQNQqcQMWFuiGA+q+difJWqEy15q0mzwiRBVBjrsUVaW6qV3K/
	 XSdPJ7
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: NanamiKite <nanami@yosoro.hk>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 David Lechner <dlechner@baylibre.com>,
 Nuno =?utf-8?q?S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v1 2/2] iio: imu: Add driver for QST QMI8658C
Date: Fri, 04 Dec 2026 19:00:03 +0800
X-OQ-MSGID: <179638200374.238669.15414140914697195947@yosoro.hk>
In-Reply-To: <axKMnSvgykw7nF9s@ashevche-desk.local>
References: <20261204085504.184447-1-nanami@yosoro.hk>
 <tencent_9200994207A2F601959504D19340EC540707@qq.com>
 <axKMnSvgykw7nF9s@ashevche-desk.local>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Andy,

On Fri, 04 Dec 2026 11:49:17 +0200, Andy Shevchenko wrote:
> There are some mistakes people do for the last half a year for IIO drivers.
> Check the mailing list archives and act accordingly.
>
> In general code looks okay as for the first version.

Thanks for taking a look! I went through recent linux-iio reviews and
newly merged drivers (such as qmc5883l and qmc6308) and spotted several
things to clean up for v2:

- Headers / IWYU: switch <linux/byteorder/generic.h> to <asm/byteorder.h>,
  add explicit <linux/errno.h> and <linux/time.h>, and replace
  <linux/device.h> with <linux/dev_printk.h> and <linux/device/devres.h>.
- Drop the redundant struct device *dev from struct qmi8658_data and use
  regmap_get_device() instead.
- Keep dev_err_probe() and devm_add_action_or_reset() in qmi8658_probe()
  rather than mixing them into qmi8658_chip_init().
- Use fsleep() and add the datasheet t0 (150 ms) POR delay after
  devm_regulator_bulk_get_enable().
- Use named initializer { .name = "qmi8658c" } in qmi8658_id[] and clean up
  blank-line spacing around guard(mutex).

I'll wait a few days for any further feedback on RFC v1 before sending v2.

Thanks,
NanamiKite

