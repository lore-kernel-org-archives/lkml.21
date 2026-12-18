Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797601486;
	b=we645IILDN8f7zC/tBZMkmkQeRejFlPDdyVzYhgRvTDEwb0QhIqncwj+aNd4FbArpcT/
	 7gpCjALGNEphguz0dDGFQ8ttYptF3HjQGaeCHarygY079tePh+gtLOrczkbNELKkZz3yb
	 QVz4qOXDPaUAm2GeR+gmjYYLEGwbsbqnmv/9E2E6cRDsRz0MaahISCObVLhM/nkRw4SMN
	 m3fxH9KlFjRHruIVdIMqli6KtHjp58L1mXrppSSXD86ODMoQg3dkv7sepT5fJrE9R3qP0
	 I4yIW8/Kt2XDGY1J7r6cMeA9IPMC+kxIBuuPh5ScrGJUurfPYTqGV0Hc0ZSwNrDRNMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=3VJP48KgqrzAZj5ciajcW1s6Dvq4PC1xSM3L2IJmt+s=;
	b=nb4eZky51U55zdiZNYfU02wTk2RLfHOjyIghbxsbEdXHWe2BBQWvlJ7J26mmS8iRajlF
	 BERM933B8XaZcLoIbM4kIYlzKF39YqJAvE9LLMkc0iP4uG89LUfrS546o1WExsnkJMvRp
	 XIcOBTmkzRNY8RUa9pcHrf6KufTgsxLgiX4YupEkDUZscp0lDwoRzcjxI+oHVbashB/BM
	 aXH+6VJ1xIFgqEgmqFPE+SNe0n/SO96RLImN8CVOSmOKoOqaX3ISIe9IORE1GAzzMaaaq
	 LBnzop3vCvBt7JBTFrSSHxH75DMTnfgM6NTdvwql8Ir4rrtxzQSlBU2HPRmWeHEgIAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHTBwBNF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27ADA606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:44:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27ADA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHTBwBNF
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c50f64df7fso1570197e87.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:44:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797601484; cv=none;
        d=google.com; s=arc-20260327;
        b=k9QvN/T0H/Aa02JIO3WqLo9ZzakE8IoTH+E6+MCiwPQF2sqF8gFCQRbDZc1XUxRV8i
         6IWCCPCAVDOM87LpgGmupYo18tcTIEiyR68nJHGbWk6pyyf8FUhit4JpjGuVZ3+YoTVG
         QVGKAXB43vFN/+b9dx1KfCDKLyrz9RUXkUklmsPTTgzkvcIzrzbdzstntbdI7HFMAyFs
         iwIYtqMkp2YdQON3zk2ZDBjMrDTnhuB2kqxmwgpcY4ShN/P8kKIACdHm0+4eLvNb5qcF
         dIbvpxB8BDTmLP5YKYRryxtdg1vNwRo+u6UYLStK7qL3/71CnHmYrdq9j8p04glhDMRm
         D47w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=3VJP48KgqrzAZj5ciajcW1s6Dvq4PC1xSM3L2IJmt+s=;
        fh=V0QDbAlVExKonFRXbMWliFsj1JMFlwvKx00r3YYnsfo=;
        b=qrewp+BA6hx/dpt+3n5Vw17T9MX5GgdQeSbjTRZ5YkDmgCKLecNj/dETdXMf66Fv6T
         F7gulgUe3xsuh//sKBkzFf1EkO7IA9EOGGlZnCST0cjgp594Om+oG7EDo47Kjhsioc9v
         8ZQBdePsnQLaaRCe+tTMdWd2LKghBSKSHsWVEf6obCeChRmy8Vnpe1TgAn278W69/Peq
         BKR8nINA3hIZ7rVggCZqYWhIg2mBdZ5CHUMPjsvGWPlMG/C55WWufFrgBSBwMO4NMKgg
         Xi5XucRlQte4D/TMdNjT2pqSxOqU4dx893o9LXQ4uogLgkqF7h0NAO4B7Fy/IC+4r0vx
         UarA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797601484; x=1798206284; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3VJP48KgqrzAZj5ciajcW1s6Dvq4PC1xSM3L2IJmt+s=;
        b=xHTBwBNFDrCY9HnyVaDpDZOMp42/rFgel9ZbzydPG/mQPuXQpNhwfswVVPvRsSzSxH
         fG7LueK5whzrvx2mNm+cD8xC+3Y8TBJfUQarksqeK978wXXDghSf6D/zm7gvzCSotW3S
         cSPGcBGC4SVvhoEbhLbfSqI7Pn1ePPFhNbeeDZf605XNYd08xGtlugzVLJlaNlB6KnjP
         QTICdnRp6Y4Zb2TYdo3Sn9CwPPL3/tWz16gMsigjRCRNBL2s/rzV6lyVEN2OyP3WfMBJ
         NeDzhLExHlnIPYB4fEEbjLmF6Wye1cqmKiB+QHo/a8cZzZxkPEx4SpwhaYcDpYxILb7S
         1trA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797601484; x=1798206284;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3VJP48KgqrzAZj5ciajcW1s6Dvq4PC1xSM3L2IJmt+s=;
        b=C9HOVmWmve5PXBJ21vprQnZG6zQ3VK6+CH/4oqj/i57+wrBL3+kW5R17bd0H6eXMde
         hjFsI7NRy/OEfWSa28eytLF1+pfguQP9HoJwwBxhxm5HKaT4zI2hUh1cgvVgAzOvu0oY
         o/9F4UDKM7BUt9lXV0jmq6eAliJ2i/tCCStlNkt37X2h/vrq9F1GNPQ8MjW3bZ0xmXzh
         hE+VeWpSZQLrP9l5ktzn/TjYHyxRoAnX3bPHuhcOubaaZZi0tF6Estff/176ah2NkrrU
         vD5d4jb3TKV8j3l+WKFBpvDjD0zo8wiSPj8S6JyA62+MWAyf+Q5GtPG6ALJBqoDqN2yG
         FKIA==
X-Gm-Message-State: AB4q+uFbvyQZFGTESp0W40LWaywYaXyHH9n5GsaMu/T+94b4dbdOiyLb
	ShUKSFRhYkcYJEZdqsiDYU7g4QzganNhIrwXBWwPCFjhh6qZcIRwMFVVVYAL7+QCLvHrwQnSel7
	nvkfhXPcrvRfybq8d2n+mQ8vPEyxcf5uaxJw8
X-Gm-Gg: AZFdTZcg3gXczKbytlimVSa/67824VQCJJvDBff+fSt1JJZQl+8k2LCU5baVdAg6j0X
	pQSMCdIwx9wlSc1CI08wmUXv/kcHyL1M0AMEwNPqKKUHZOBf5+Hg5OS2cjm/U+G7qkHdE5sWOVS
	pCGnynTN88p4P+6WlZF9y0xMLEaUoy+jTfijqqtwy5GBjdpZR8SvTNsZ9F471ygZjAzyBvI9MG3
	5bAZu724MFW3YQbycHHRgzDia/NujS2YNqGuSm32jhhHDAITtLMzmnnZUkY5dKUUeBxnkyVb3Md
	A8BrCSRcAu3Did9OSmb1u8HEqZSz7Kj9zvPmrDjZfH0Wdfxw+hnDD4Nhon9kNNxTLoCjMOA0JE3
	/gqfzT2g/py79KaWODpQRM0ac2ce++QDYhK5Xl68HsX/nemYhZ/cSMhZWyA==
X-Received: by 2002:a05:6512:10ca:b0:5c3:9f01:ec6c with SMTP id
 2adb3069b0e04-5c55ad8b61amr1467538e87.18.1797601484003; Fri, 18 Dec 2026
 05:44:44 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 18 Dec 2026 05:44:43 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: J0xh Sec <h3xh7wk@gmail.com>
Date: Fri, 18 Dec 2026 05:44:43 -0800
X-Gm-Features: Aa3M54q-15i9n6xDh2xB-YGVTMslE8xsk6MJ70X6dW7eHrK_8fbhYRlrhASwg7Q
Message-ID: <CAL_6rexXTzHyqMHEs27X159LPOW-fHeJFg+TxUF0=Br_oL7q8w@mail.gmail.com>
Subject: [RFC] scripts: Rust implementation of get_maintainer.pl
To: joe@perches.com
Cc: linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Joe and all,

I have developed a native Rust implementation of
scripts/get_maintainer.pl (v0.26), with the aim of improving performance
while preserving upstream command-line behaviour.

The implementation is licensed under GPL-2.0-only and is available at:

https://github.com/j0xh-sec/get-maintainer-rs

Performance benchmarks on an AMD Ryzen 9 9900X, using Perl 5.44 and
the same inputs (median of 15 runs):

Workload          |      Perl |      Rust | Speedup
------------------+-----------+-----------+--------
Single file       |  100.5 ms |   14.9 ms |    6.7x
20 files          |  838.2 ms |   19.6 ms |     43x
20-file patch     |  838.7 ms |   20.8 ms |     40x
Section self-test |  981.4 ms |   33.6 ms |     29x

The compatibility suite contains 487 differential test cases and
15,020 comparisons against Linux tree workloads. The differential
CI job has passed; the full-tree and history CI job is still running.

The implementation targets Linux commit
c562ba94045a68f8f6040d86f37c1a86e956df89.

Known compatibility differences involving hash ordering, shell
interpretation, Perl warnings and regular expression handling are
documented in the repository.

The implementation requires Rust 1.88 or newer and PCRE2. I recognise
that introducing these dependencies into existing kernel development
workflows would require careful consideration.

At this stage, I am not proposing the immediate removal of the Perl
implementation. I would appreciate feedback on whether an optional
native alternative would be useful, whether the compatibility
approach is sufficient, and whether further development in this
direction would benefit the kernel community.

Thanks,
Joshua S
