Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834888;
	b=BDsFq3LG2x2Ng4giZdHlTvt8qiVtUiI4frSZ1GV5SKnURWjreKMbaxFPkC3p7DZl03gu
	 bjl3FJeAeRASkUTW7OIl1YvoVdSNINqzmXlt+xvWuYZMaLKGP2Jf/dGCg57HtnPogRpvV
	 JBiDeB06Aw4DH+6rHdiVXhdQipHtq2/OcomthhVPI6Ja1rKUmeKKjvktq1Se64kUj0zIG
	 reFkM46X22zMge6FS/Pz9FqEd/CzF164LLc2GmZIBOcbxxLnnlzwjrB/V0PmuxexvLMzb
	 B0hpLXMUpxSNmQnZRmQqZefxyikAb1477OIP3SHnIrA6ZkkK38D31MdrU3ZU0yOAv4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834888;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
	b=nR9HaETOHf3EamoIsR2l1D4yko5Blaf8O4vMU4j9ocs87B5DhE3vXCwgXewKGmfhWHKO
	 blM5VlojO3Epqq//5jZm9fat2F2O8K9irjqPmzpFZlMEY/vL9KVOCSkQR26qrJn3MYAd5
	 b+jonLgPXkOF7+3hYcMNqy78VS1nmxzAfZzrEzLjmdr3evmslhhOjXyLm6uI4hKf6Sj2y
	 /LcfdK5LCLwRmGm+LGxYypokaJy4/mKWG22s64gp+GQZKq8t4phCFPCY9gIjCwOp9D2xv
	 BrDOeLS8cqonTZDIae8rfKW7wahqgVKBVTe45sE7XcO7o3NHGVYRZow0JnB8YVLHq5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VAEoeGJ5;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rtrxL2jj;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73473606A336
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:48:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73473606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VAEoeGJ5;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rtrxL2jj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796834888;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
	b=VAEoeGJ5uQihwUHKv5ctXUaXYTxySQy9RZnCNfngJYRf5pcyVE9noNXz2FepBr/s5I+eLw
	bxSks4RX3Uuhcu/zQHg8D94++0USNsrOJsq6ZRRTKOsLaThGWF9gDm3mUrF2mLSHNUbT1V
	In5LqHpec9+LR313rEPcPLSlIvqETR4=
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-424-Zj9Dg0CCMmipfg5H0Y1__A-1; Wed, 9 Dec 2026 16:48:05 +0000
X-MC-Unique: Zj9Dg0CCMmipfg5H0Y1__A-1
X-Mimecast-MFC-AGG-ID: Zj9Dg0CCMmipfg5H0Y1__A_1796834885
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93909014c85so272965985a.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 08:48:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796834885; x=1797439685; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
        b=rtrxL2jjl2OyMgTkzCoKUpS9AgEA7NkPz9Jb+5+UVFBn6fpGatEkGZxZmeStKvjvpl
         e5RQRHBuCWEk97HgoZEeRW3DwFnJQUztjMcaVZhDI8GbGBmlO4hBD1BVqqsJe8MpeLmi
         BkaYFGW3UeU9PCyEEHB5+DeYwYO3vdd52bZmjzSbwsEXQzh9Vrvca1dGiJ5tcpf7EVc2
         vuX5Fspu+1ERe4iVTS5AYNPaPE/n/Ha6Uhvi0Y9HDcPzm74W4UJ6X/H/S3tg2wyGHr46
         bRJtd52j1qlrkJR+DlIgsyVyGy2pw0TkOzXO5DMO73yr2sY8gbq5JEZjvdcNoZ+yP1gs
         fCxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834885; x=1797439685;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
        b=tzzzaFEokhJdIOez1WQzclW4Kkhc+MPZblBgRExs0rp1NOaFUBp5bc84lo6vH6TP9+
         NWNYt3Hq6BHKoNyqxMon3euYlL564cyzU+TxTjnC6F1BxGehxHBAir22JAnT94EwrZiG
         VHSbeEWp14W3lagRFGe1OGfB2u0FULg7Dv01zE/Wj/evRCczIKeqDvL3zxatym8AJA8Z
         GwS0mYIIt2Y3i+Z39X/gZqnrxb1cyt1VaGUGna1Tz4B5WB6Pnlqm10jmLs6sGsh+Iwkm
         i2RluQTXALzjPdzAH3XWFIPxwR8e311JgRsImsnVMpNJ2esHQSCUzvkJsGLjruiyGNE5
         vzSA==
X-Forwarded-Encrypted: i=1; AL+hErG8ilQjeAbl7s6Mgnt4Jh/NVzqU1qdUB9aHEmKrt1unoQSD6Sqg5XxfcJLwcc7QQKhMxl0iI3KK/mPrt80=@vger.kernel.org
X-Gm-Message-State: APuU4Z9csZs8A9v4AG0kGCPuk/rz+0v4mQDXHsd6CmIpZWq5f0n7QGUP
	WCa2k/vLdt3f9UXiD7uToQiq8m9rFZXwSA+4BmbfzUpIf0qZIfWq5ZR8FMcVCIS3bbIGCJirYcV
	NejBGguZOHEMeftbAUiGRxrRXrN1PPZN4muBRR3DCQueUp3W2nfq6Fc80PKkZiiXR2w==
X-Gm-Gg: AZFdTZcIbBY5mVAxFfAFOezScdjWpkxLXbTjxqIjDpyrm76ZwsfxeRmpo8/cVN5T8sH
	NTG4MjXOQdYDKgscaeY9SXO+d9JfXASLM3Azt/52d7wpoOPGYaub5RXJqoN/dMuBWqeNuF+qwvq
	Omar0QGneRVYx+4y7f/v03dAipxMCOmkItHnqpgjt6EQg5eOw4313nloe9vGVdooL0+h6NA5x9H
	1Y+FH+/+KGxf4Ah1XDyf90zNe76PkXXlH67lZEPrieV+5JNCKVZzFn32zj+eg8rsvWDo8FZXDAX
	ls94WuFp2PWEK1coUoXA2tbZ+HFxE6IDGJiJwON1OMnGl9vG37LtVkciVjOYNr4P8jchr5MgjBI
	srCDuBzNDexXpg9Xy/WvufZY7MkDTF67fuPcai0qWsMiB/i+ME+1qdN5cjNEaZtoMUGFfiZ3mQK
	wpC5RV5yB3qxS3XjNFxb+AMFFplv551N006BiiDLE/L5WkLlwEJPmwOJdC5IdtXNajFNEw08hB/
	tn8s5i0AkC9AriSLVgP5icqxUrpGFhmdwLI6TsS7I0NbXXFtFBf
X-Received: by 2002:a05:620a:6606:b0:93f:334e:df21 with SMTP id af79cd13be357-94ac2f66da3mr540444585a.62.1796834885057;
        Wed, 09 Dec 2026 08:48:05 -0800 (PST)
X-Received: by 2002:a05:620a:6606:b0:93f:334e:df21 with SMTP id af79cd13be357-94ac2f66da3mr540439285a.62.1796834884562;
        Wed, 09 Dec 2026 08:48:04 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac43ebecesm219439385a.13.2026.12.09.08.48.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:48:04 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Daolong Zhang <dlzhangak@isoftstone.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/2] ceph: add compression_hint mount option
Date: Wed,  9 Dec 2026 16:48:00 +0000
Message-Id: <20261209164800.2765796-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <1796267904.6B10DF80.000.4jg0FX1Yylz4cZV@fangwg01>
References: <1796267904.6B10DF80.000.4jg0FX1Yylz4cZV@fangwg01>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Acked-by: Alex Markuze <amarkuze@redhat.com>
