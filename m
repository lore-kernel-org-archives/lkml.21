Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822413;
	b=tMPlAs1TDwDU6xtHQR823oBsRRfJxBPIrpRJq15YXlapx0kXQwzoCoz5kdK5M2rWvYIu
	 SztPrCvehLFTxY8oMc75sqdPNXUjcxirwhBZohvgELYhBA6exHQ+IG/WmTb0ZnOe0EC4a
	 OrhSxsdv1haC8Nl2UK0ooaFRnu+0O5q1G0vYCz/8U+BSKfqDapOBWTBO9iOVI/SpX6ljE
	 WBY3l8eBQuaNLHTXCYEgfC5y0I1xjX/u6QRvckL7+fCb5+5tatJ1t8RsQXQNSq/0HpPfE
	 5qc3GmQPHjD1ELyRLSsJaEPv9+g6QQmPa0bsaoO1sKpr+LHxgn33U6+FfP/jTCdA+TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822413;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:Date:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=PyTxhRS9YgOYqQtMvd3iFuNszvr3XSqxoZoWc/rowRs=;
	b=M+3Occ54sSyyY8JPEupy+IPyZyB4OlHsUioEZmfOlhoi6cPY0alF9ucrLyUv9lFtOk8P
	 tQWP1EDaC4CcNTjZB8E/Na+KLN+sGisz5jpnrAgiPJrcDFahGwDaAksecUQ8A65Zbp/4f
	 eHKIfDlf52cc7KLejGchcM5VzFrWLj+0At/4m/sTaihPlFspmdWwjFb1pb31VYVyOQAcc
	 KKrmh4SJ/5tp2gYqONWOCArSoTwOSP2xngSvqN+x4n692k2t1ivMQ08HvO40LaCJCqfuy
	 OEm01niQRX1pS0o5zp7PffcQ0XryEm27QKeG1RUmfooju1L3+bZHYYgCAABHgXEepJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=uwVa0Td5;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=NX1v206q;
	arc=none smtp.remote-ip=125.209.209.16
Received: from cvsmtppost104.wmail.worksmobile.com (cvsmtppost104.wmail.worksmobile.com [125.209.209.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F658606A6A9
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:20:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F658606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=uwVa0Td5;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=NX1v206q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796822405;
	bh=UfZaR54FUPgl0A5xx3BPs+ErcuK40RjRkFoa6oo/3vY=;
	h=From:Date:Subject:Message-ID:To:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=uwVa0Td5Xm3F49ayxXSH0qIGvxq6ENq1/XYI8gJOgr1phgU0akZpQ2Y9GSEY1PDT5
	 +aaFiHYD0yDyWrZGzh/lFS17VS9bcdK2G0xrRq03SlLN5FMQNSlun1V2INXGxd/iuT
	 cn/tM2WPZzpUEKtlOm/MZw4qMNjYPA0v/nG1sQyferLVgbvdtyNJ55LhMcnyDpeDfT
	 A71Owz2nt7KekySMM1bCzrCO0V2bv9w+BEIElCxju5cQKVuYeinpWyg98NkQuW4Hgl
	 byEXJSq0qcMICVtJP2UTG4MMJON+4hfBNGh1pgE/PZUFx7J3gUD/Z0Jdol6uLY+INX
	 IqWfcwl7yIrFQ==
Received: from kr1-hmac-real-2 ([10.174.201.129])
  by cvsmtppost104.wmail.worksmobile.com with ESMTP id 0ihwc8ZKRmaDGmld4A3yQA
  for <linux-kernel@vger.kernel.org>;
  Wed, 09 Dec 2026 13:20:05 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796822404; bh=UfZaR54FUPgl0A5xx3BPs+ErcuK40RjRkFoa6oo/3vY=;
	h=From:Date:Subject:Message-ID:To:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=NX1v206q0XVyCjSunm5WktZSJEoOjRTlD7TO5OgKj1RxqNrNCnpcIMkOu4PEs7igg
	 IJOK+zT63Gn7k2OYpIZdoQGj4U2dbyssaP/DxSmZ2DCR+4WoSMi95eKmC4ywOjZKa5
	 zw1hkas0DaCOcb3coxdCk9m5SDkDPIT7jcZA7WrpqrATIDy6K1hqKUfzOrec0jTaqF
	 mbkWwpqnIC2S/MqR4KbZbVz7V03ndPUmWBMeQwREvIg8hz21GEqiJDPDijR/OZW9SW
	 feq6FNtj2+zvBT4E1Fgtlw/QZJlVkJxHyK4KlfMGF3n3WKugoDawG1b9R9v6kqu959
	 tJljZZTLjJyQQ==
X-Session-ID: 0Vdcd4fRRQOKyLPYp5kR8g
X-Works-Send-Opt: wlKXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA+YKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: HmKlFqMlFqJZ+HmdKAgm+6E=
Received: from [172.21.0.2] ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id 0Vdcd4fRRQOKyLPYp5kR8g
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Wed, 09 Dec 2026 13:20:04 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
Date: Wed, 09 Dec 2026 05:34:28 +0900
Subject:
 Re: [PATCH v3] hfsplus: validate attribute key name length on every read path
Message-ID: <179676206879.3973704.14730123037880798430@skku.edu>
In-Reply-To: <1d63ec72330ca8a4b18769c4350fac5fffde87d7.camel@dubeyko.com>
References: <179653694340.214440.16243261264542319861@skku.edu>
 <3dd1fbdbc94f4a1b41629565295ceec68e616186.camel@dubeyko.com>
 <179672376861.1719019.11774890849217871285@skku.edu>
 <1d63ec72330ca8a4b18769c4350fac5fffde87d7.camel@dubeyko.com>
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
To: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 Yangtao Li <frank.li@vivo.com>, Ozgun Kultekin <ozgunkultekin@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org

On Tue, 2026-12-08 at 12:08 -0800, Viacheslav Dubeyko wrote:
> I cannot reproduce these failures; they pass on my side:
>
>   generic/128 generic/131 generic/338 generic/394 generic/441
>   generic/484 generic/554
>
> and these are not run on my side, because my test devices don't
> support FITRIM:
>
>   generic/260 generic/288
>
> The failures I can't reproduce are probably caused by differences in
> the test environment, not by the kernel.

Yes, they came from my test VM, not the kernel.
The VM lacked a few things the tests need:

- /dev/fd did not exist, so tests using process substitution failed:
  generic/554, and generic/260 and generic/288 before they reached the
  FITRIM check.
- The loopback interface was down, so the generic/131 client could not
  reach its server.
- Without udev, the dm-error device nodes were not created
  (generic/338, generic/441, generic/484).
- The fsgqa users had no home directories, so su printed a warning
  into the generic/128 output.
- The 2G test device was too small for generic/394, whose ftruncate
  failed with ENOSPC.

With these fixed and 8G devices, all seven pass and generic/260 and
generic/288 are not run, with and without the patch.

> Could you share for them:
>
> - the xfstests version (git commit);

for-next at 71641219 ("generic: check that RWF_DONTCACHE I/O drops its
folios"), plus three local xfs-only tests.

> - your local.config and the type of TEST_DEV/SCRATCH_DEV (loop,
>   virtio, real disk);

  export FSTYP=hfsplus
  export TEST_DEV=/dev/vdb
  export TEST_DIR=/mnt/test
  export SCRATCH_DEV=/dev/vdc
  export SCRATCH_MNT=/mnt/scratch

Both devices are raw-image virtio disks in a QEMU VM, 2G in the first
run and 8G now.

> - whether the fsgqa and 123456-fsgqa users exist on the test system
>   (generic/128 and other tests need them)?

They existed, but without home directories.

> Also, generic/563 (in the quick group) fails on my side but isn't in
> your list: cgroup writeback doesn't charge the writes ("write has
> value of 0"). Is it marked as "not run" for you?

Yes, it was not run because cgroup2 was not mounted in the VM.

With the fixed VM, I reran the quick group on HFS for-next with Ozgun's
v5 series, with and without v4. Both kernels fail the same five tests,
the ones you listed:

  generic/091 generic/263 generic/563 generic/740 generic/760

generic/563 fails with "write has value of 0", as on your side.

Thanks,
Kyuwon
