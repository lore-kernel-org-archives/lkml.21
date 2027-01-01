Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798825607;
	b=J7psnRPQLbLJ+XXkV4dd6ogCTkhJ6Bxkyb+ZtmB0n5LJS/dAt/TgAOIUlIvscYkoxrNt
	 3W4rWtVnzOL87E1sXxfx6qKGIG4IiF5+eNZNrqYeNhKtGV7hv0UrKAoIMljHLH/nQIReC
	 5T3WRA8FRGY47fJdcKPrU60KfUgqsiaisac6BvZCfZNyFEWMBBzS44ruzv5drQmGPb9wz
	 QhnKkDY93la/BmHr6zXKzuf/wC44COCXN3RyOoyNLcR+vRj5SgUBYz87YmKAye1YB9HM/
	 WyB/JU7LBrdIYsg2kDwpv7EeAaTcY+72QkUM0xQKXKo+wvYBJX77MtK6nnTHcFMfWig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798825607;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Rc887VjyojNUcGLr+R5bhsIEmsGtklEyNvsabVFfYfQ=;
	b=fvfn6fEMXBaXTsgCJxuAOSvGMLsE07/TgP+Am9hyNN2IorrOfqcm8W9TiojIC9vy7+rR
	 0rxHB2dHtNGE+KKVubB84zC6RyBB1r1tzibqqeJhf4/S4RA7fPrqHXnnQg4jy7XCHSiiv
	 Or21Yo8ds2Ktzb2QnUHcA4tHEdASaD6GfDc76bNuuxt/sWrHUONmhjGoTSDSpaLGY9EAF
	 /dB6Pnwkjvn77VV0ho9iVW65jALo9L3WLcku9Ap2dcECO0qa7t17ccPi0txxh2zei6wTC
	 JhN0MOxaQ06JDFhwghTcnNg/YUbRpIaUrP3FfV+UltdrB0iRwKygSQYJZ0B5fv3mruw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=invisiblethingslab.com;
	spf=pass smtp.mailfrom=invisiblethingslab.com;
	dkim=pass header.d=invisiblethingslab.com header.i=@invisiblethingslab.com header.a=rsa-sha256 header.s=fm1 header.b=d2EyWm3L;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Nl4WCGFC;
	arc=none smtp.remote-ip=103.168.172.150
Received: from fout-a7-smtp.messagingengine.com (fout-a7-smtp.messagingengine.com [103.168.172.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A49DC606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 17:46:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A49DC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=invisiblethingslab.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=invisiblethingslab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=invisiblethingslab.com header.i=@invisiblethingslab.com header.a=rsa-sha256 header.s=fm1 header.b=d2EyWm3L;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Nl4WCGFC
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.phl.internal (Postfix) with ESMTP id C5D37EC067C
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 12:46:45 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Fri, 01 Jan 2027 12:46:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	invisiblethingslab.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:from:from:in-reply-to:message-id
	:mime-version:reply-to:subject:subject:to:to; s=fm1; t=
	1798825605; x=1798912005; bh=Rc887VjyojNUcGLr+R5bhsIEmsGtklEyNvs
	abVFfYfQ=; b=d2EyWm3LAJbTnrBVv3KbZEHymO5GrjxH5faCBAoaDiufBTD5hac
	s5OQl/cdRE6gLHg+2USm+EAuo+iBQT8IcoNbfYRaAyLGiK/Xf7YYhsLN3O5T8YNo
	m/V8QXspQm9QYEsQYlE0Uo+NvdahrzdzTuDzhfc6jZNTljL9Y3JM50fn2mPLSBzh
	SsCvaOoGq3KNBQXMv9VoL12C+tqh9tHZL0m1T6ck/Y/FJJD3U8yQRAiqdBWZYQro
	kb+4OWKyrYH+2zOMh+TdSMAUNl4afZAvOc3miqSWMrTUQ5Ny2Bgngab+/jbjB6PF
	kUT61QM4DWgjjhGaYccQz9PLYjhJp3vAN/g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798825605; x=1798912005; bh=Rc887VjyojNUcGLr+R5bhsIEmsGtklEyNvs
	abVFfYfQ=; b=Nl4WCGFCdGyOzyPfHL9o5VIy3KAPRMQ+0OaKNmgpPi6ytYE201Q
	+ej7ERaVREh9y53L8sf/tWo5jj0Z3pMGtEc9iSZZ//DFHSJPDzV4I0zCTUJrH/BE
	tBBz8WLaAFc+WmRlNeBoCLuQvgUr5JbYvXFEVIzw2DmpvXGkRVWoIfOkps3F3ZUc
	NwGmoQHq2eJ/qPVIkixdefKkSDvHCL3QlbrA+4R8XCWmbNFA4Dh8iVoRNlKGqxVK
	yjlqX0XJPkKJKW4FtunjeLcLqid3+XOc1rkrX9oTT2L491fICP8OeaWb8a8vOvia
	9M7S3GaWblWbLWHGi7/kmO7cDGqMk+dYE+w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=invisiblethingslab.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798825605; d=invisiblethingslab.com;
	mf=PHZhbEBpbnZpc2libGV0aGluZ3NsYWIuY29tPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:J/pQBu8/gcSt9S0wvg3DKv21/WPfIYjcM80Jaqm4m33oVCr
	HlElPS58U0iBCUPkkH8BfI/z+LquyLK+lzsAwgx84XZRafioZJqaXOTJsMViq3FZ
	l+0ufGDlcjDRK8P9N71TKQFf10s5QI6l8Uqszsf8sKlM12G5ms3VbdfXRVs9OcRz
	EEAze474s1UFMNR41WNdTe3ihQFIFWI5kSs2x92AqXYEU/h7cgtS2bLCJIktiLLo
	jLox3Qqv9IiQOKQBSlqc1GtAyFgl+3Zi0TmA+ijTl80mLfNLskaPppmFHc/DfSV9
	ffOLp6nSbOA/MKQGGulNs8A14zj+YzTQX9MabDg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:vsH4jPFgR+juOyuW4tKMXxAUDEkGUVNioQOLklOHT1Y=:bwyW9wkTMaU87MzX2dYoVc6nJdNl8qA2Q/Q78eeFlhA=;
X-ME-Sender: <xms:heY3a7t1pf7XFFDNkQ9XUsDIIHy6j6rM0AKjwmPKdYDpuBo4bxAWbA>
    <xme:heY3ax-5Jw1qB_0vwKNSKfQAWkfTmHbe8FYsamRnhXo-PM5qlvPj9F1F_cEhSb3By
    kog3uV6879FmSYYp0s_dc9sLhVoiXm4okg0QkRO67k17s1zidPd>
X-ME-Received: <xmr:heY3a919zv81Ccxt52tErjjKzqForOUc0L7vX5saXhVw9r7ErywAJKpByfq8DeozQfucdTUUKjXNV0h2OckSgkeOZxAZig>
X-ME-Proxy-Cause: dmFkZTGO0BS2Y3mQHyyWJ2FGaf2dSxQ/JvV1o/jPiTZu+UBuiA2L/cAHcid+hhmcTGr8z0
    d3Vo75EBoVEfonqMjf3JbquSVY7ZslRA7i91dsWCEH1zjIkK8X3z1BGMrsnHYZh3Q5+fQW
    Ua8d8NihnkB1+YvxeghxWDsmihroP/Tje8TCYgPGKatphzx2ncSWelSWwj0guGuPcfdwjN
    hQqNpzhC+GtJ8qv1+kEOtF44GiRurw6PzsoMYkg2pd5GE09c2CAN0nH6k/VTsA2qfOClJS
    cFs/X7cwY25FX7dBZMCq0dleauzW+k2ZZ1uKKpJ70UFzSX4IA1NBuhXrDFYihGlI0WUWGv
    Any5cUo5gRR/Ha+2l9Kc8hPVbX/2mor3uSH7iCIxss+FCZA4F3t1LiYegwMdDDHitufnNl
    wneYJ/zn+eHYXNu9VaKmo9wozLQl+bWKFQb87XY70AgQHAHVJyXYzCq9ypHV++3bV3s4NH
    OUKusA2lKUDHvBE7BIF1JplWe/iTlvnxuH3M8U3FxiuasrPu+0qjW2aqUdBdlHdUdUAzW0
    H9swVIiUI++qcscXposJKNqrikvGmbzdn1odNGRAHbCshcTRFjBf6mAnoN3Yvr/D/JLY7G
    DR/QnKGbsHw0wmb17VG0Z3zbEqHcuuYm8TZl3SnaNC/2U5/tFEBbrc3DW3Jw
X-ME-Proxy: <xmx:heY3a-gyVecb2EEwsGfinfYTTdxzTXT2jXaAHrltFMaZH9mgYkg5SA>
    <xmx:heY3a1abTXt_WB3WP00tAsJSNE-sofGufLEf9__xU0RT4VnS_je-Ig>
    <xmx:heY3ayWJ0n2xrdjl0f1eU5mDs84lmrJc5s2GDUzHUWu6a8id5kBETA>
    <xmx:heY3a1FCZaPr8J4BgYfs3RFjRQaYd4HZuxM1yn9YkmZVYe9T2MAGOg>
    <xmx:heY3a-HvdOPSx2DaKNJWh3vDevGC1-KjCJBTCInqIdLBzuBuV1wsd148>
Feedback-ID: i001e48d0:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 1 Jan 2027 12:46:42 -0500 (EST)
From: Val Packett <val@invisiblethingslab.com>
To: 
Cc: Val Packett <val@invisiblethingslab.com>,
	=?UTF-8?q?Marek=20Marczykowski-G=C3=B3recki?= <marmarek@invisiblethingslab.com>,
	Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	Boris Ostrovsky <boris.ostrovsky@oracle.com>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Oleksandr Andrushchenko <oleksandr_andrushchenko@epam.com>,
	Jiqian Chen <Jiqian.Chen@amd.com>,
	Huang Rui <ray.huang@amd.com>,
	xen-devel@lists.xenproject.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/5] xen/*: various Xen driver fixes from Qubes
Date: Fri,  1 Jan 2027 14:45:47 -0300
Message-ID: <20270101174635.42972-1-val@invisiblethingslab.com>
X-Mailer: git-send-email 2.56.1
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

Happy new year!

These are the fixes that were found while working on the Qubes virtio-gpu
preview release[1]. We also have some more "feature"-like work that will
come after this, but let's get the fixes in first.

[1]: https://forum.qubes-os.org/t/qubes-virtio-gpu-technical-preview/44790

Thanks,
~val

Val Packett (5):
  xen/grant-table: fix tail run pointer off-by-one
  xen/grant-table: fix tail run corruption
  xen/privcmd: prevent ioeventfd ioreq race with userspace frontend
  xen/gntdev: do not use GNTMAP_device_map for dmabufs on x86
  xen/pciback: Support devices without a legacy IRQ

 drivers/xen/gntdev-dmabuf.c        |  3 ---
 drivers/xen/grant-table.c          | 43 ++++++++++++++++++++++++------
 drivers/xen/privcmd.c              |  4 ++-
 drivers/xen/xen-pciback/pci_stub.c |  4 +--
 4 files changed, 40 insertions(+), 14 deletions(-)

-- 
2.56.1

