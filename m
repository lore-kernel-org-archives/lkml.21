Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032198;
	b=IfZA7eHgF0b9RCxauqptetDKDn7htDgWuaJuXJie9+kHloVK+zsGLfCPo2UlwTXjEOjp
	 9z0vWynA84IdZIm+VZolq097sX3IxPjS38eeo7pwRnD1r0UmkQFQekzAKzXQG5O5jN5sz
	 zhLiJ7wO3D6ZvorH65xwDRuoBSCk/bFb56ZJbvGR5cxp28E/Hs9+8fI++4KEU1dEFyvd2
	 FmtVa5rGusHPS6+RiZDOEa+vLypjaSwEtAjCzqZJoD6iN+OM1sa+ntZrObvVJo71l8FXb
	 +yHftykY3eodMMq1h3tdIppuQ3qsYggW89y2q/52v/ziBiKwPotE1wtMYtMx7Y5TAjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=7Ms5r8Mdm/yAJdbILkopaq88Nk2v0iHHuByrfMVmqyo=;
	b=kyx+SM4vvAlnZhi7VY+mArfYnni607uOXqiqWOnEcMXJdyK9XzA5qLLezXm5A55mmpqc
	 qLX1hjBIwxGdxFSQbAzwAzHsxc3+p5sXcOBIaXyqvDutX8TdevNPCsbMUhtsibps3Xird
	 1CdIbQzIECZbURIyqv1zerzzT0Gwm80l3QVWLjOqWmoMOPkMNn7Hpai3++Xbvw/wNNIpZ
	 HsbspUMXAiuQHuhpcHkaWVaa6+gdtbUSMW+pq1UO+YGBteTnZMo11okoBCxJ35RdhhBWB
	 M8t4Ji17+04KKnwpkyjds58TYLVu8aBy9n95H4ntAoFuMAOWJve3swh3rQA6+dOwUyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vRNmWbQ8;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17FAB606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:49:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17FAB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vRNmWbQ8
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-48e3b22e971so5254055f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:49:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796032196; x=1796636996; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7Ms5r8Mdm/yAJdbILkopaq88Nk2v0iHHuByrfMVmqyo=;
        b=vRNmWbQ80hNvP94QUZnJZgd/f0teTMCy/40jYs/sG/6l+886MbzPh2v6UcsRhDKWHr
         BDvKcNoBakMPFRK1Zq10SJ+A4JUJhHSb+yfTfPt0Pqs+sH1/IESD456s5z1tEV3asiei
         wfvNa1Sg3g0uWe9hckYwMmffteM6ssEO+Vm7hqgXKL6gEiXR/RsKZvg6fmYfXENk+ml+
         JkaQdRvgapaGImAn372AtzxvJp2Gq6kgYfBm813Yp9rftNJ7mavOsGWw9WIDGnDlpVWl
         ari1TMegfSJv9FL6tsyO1L7j/oRa8nZvjVLSgktjcG5GEX0S6RPQK+HW9wNCgYvoKMx8
         iHjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032196; x=1796636996;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Ms5r8Mdm/yAJdbILkopaq88Nk2v0iHHuByrfMVmqyo=;
        b=Kik2GTSD77hUx5lVSm/+ZTaccpqLFtwHsxrPAVwhLKT2/X1VJji/1DGK8TaU3nqGeO
         8KJWGmFtEEPLM7oa0NmIoK6GkEGbmz7xUQ/Ai0KBCHgf6en6zusWdiSTD9pCq5v/O9ek
         uYs0JXntZ3dUljUyyN27F5FDkDKTbGn+3K54NqTMnAs/D2/zrckqbs3d7UyvVuPDvmfM
         ekmL7vzTS4oQFw2vUPKI8kTrhibbkSUMjQgTEpxVHNiSOtwbJbYhLlPplsv5OpKfo3U0
         0O7xKd/DsnvNpmoiByiSAOnuL51as+O1U+NfmVEBTp79PFnXJSfh5jrKtLgHRr7W2wLw
         KFaQ==
X-Forwarded-Encrypted: i=1; AL+hErHP1VX+oStMaMjl48T0k+qmZhHsegy8dK5qfebGhZ7uALHK5I9tTgK8uYnfc1T0OzPtF6F8MlS/Z+gsD64=@vger.kernel.org
X-Gm-Message-State: APuU4Z8WMsoW2kofSG7wKhA+ItspXCKl2kQkDK7gYXZ+wAqZLnMhAtaM
	r2CetEhU5R7MkVDN8LXr2E4NyBfEWorYcbcJ4lAJBA4N3nABYg0sFZu+
X-Gm-Gg: AZFdTZd5VUt5laRq+USQgWeEgFRaNRNkXuEov+DXInPENKztsG2S+bvG75IT/al4hv1
	fA8ChOrW+FafRfuhi7OS+MlkVvvuUWwibmDTg/vw78uueID/86ZAUKKWUycKpWOYEUWMlVVUZ4j
	x/UvXIfFsUgDLqOsdXNc9NIdASQfpsCv2gzrcEq7bOJ3qeua49vxoDm5ZyBKh68+tBqz880koBB
	Ub7hq3nriRirZGTxD2C74KYD1WZM/8ZCm3hqrM8p3Bps8EyZSoTqbrxc2LiBBRsdgr3vsrQ5d5T
	CPY6kP+YxACCCHxTzKtJ+BLuKrQ1S9Q5f2Kq99REwWrmeqyqCPlODmAJIt8IlLAOnqZiOvsn8+m
	Dqa24FU8ISStgjvsOMkNAESN1whvjv+ukz1uaAPQp71mm+x3rd96a+f28rBd2EiP31EXuJNueWL
	qHTEdyulkpOugVom78y09a769t4ufaiT3B5N5mXVJJg/nQ/+P6qhsbDEe3xF+uxEvr/N0JBI8Ko
	RPTwtrk9QvyqfaYeva2AgnQAQGWLQCfhFmptbbmatOOwkUSS8EgqwfgXw/CgR7HfpwTbgjWfals
	x0Dm8P53SjGLSSrCVly3E3HS9XJMXmpO4nDKZabaa2rjJrtjet9rN5iAEUx7TwbgaQ==
X-Received: by 2002:a05:6000:200f:b0:4b7:6dcb:e906 with SMTP id ffacd0b85a97d-4b76dcbea3emr35601290f8f.43.1796032196253;
        Mon, 30 Nov 2026 01:49:56 -0800 (PST)
Received: from [10.51.13.84] ([193.118.38.73])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3882sm62244237f8f.49.2026.11.30.01.49.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:49:55 -0800 (PST)
Message-ID: <4475424e-4a72-4b10-a813-1e992ab788d3@gmail.com>
Date: Mon, 30 Nov 2026 10:49:54 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v12 0/2] A proposal to add a gpio-enabled clock driver.
To: Jerome Brunet <jbrunet@baylibre.com>,
 Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>
Cc: Michael Turquette <mturquette@baylibre.com>,
 Stephen Boyd <sboyd@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Brian Masney <bmasney@redhat.com>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Jyri Sarha <jsarha@ti.com>,
 linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org
References: <20261130-feature-clock-guard-v12-0-d0978ad15207@bruker.com>
 <179603166961.3729322.2241747840642770671.b4-review@b4>
Content-Language: en-US
From: Vyacheslav Yurkov <uvv.mail@gmail.com>
In-Reply-To: <179603166961.3729322.2241747840642770671.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 30.11.2026 10:41, Jerome Brunet wrote:

>> ---
>> Changes in v12:
>> - Use new devm_kzalloc_obj() API
>> - Make poll-timeout-us mandatory, use polling inteval as a max of 1/10 of
>>    the specified timeout or 10us.
> 
> What is the reason for this change ?

Since there's no upper limit I didn't think having a constant polling 
interval would make sense.

>> - Remove range check from the driver
>> - Link to v11: https://lore.kernel.org/r/20261121-feature-clock-guard-v11-0-00c633a667a2@bruker.com
>>
> 
> I had also asked to wait for the DT guys review before reposting

You point seemed reasonable enough so I just resent. The v9 was already 
acked and the only difference was "clock-output-names" was not a 
required property.

Slava
