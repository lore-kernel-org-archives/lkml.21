Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797977669;
	b=J0pXznSlJXHHnXfbeNtJRwEQOWTPHiJWRTIHerPJBsolhbyIzaLneesUeyNcVIC0WK+4
	 t8nUXqB43cv5lPnN/KkBPtMVAdr66m/BPQGTZKIBK9tmiV96BbvZtjgvCVn5lzFdMUAJa
	 VfIzSz0lWtiHEsUv4fH1XrQsnrj2peo6oi1+ixIw18wsd5BDUZ7AoYvxAyRxWFu6EweOQ
	 PpbedHcO8zGw9/YXUUPxS5Apq++gCj5NABXfwIa6fBeag1rWHGvOSWrwdSzOc1xPNUw3n
	 PqD3E0sJtw82hbciLtqno6a+TwYmDmOTDhnV39Uf+KNsZedPM56elGFHcjofcA5lCFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797977669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t2aHvh/CtE/KhutBgVM1pwskvXwSznThBLgwgvrvCyc=;
	b=3REboSz9lvPkBZXPYvmkT9lYfacF63rKI5WGRCP2E9cqn//GTh3IN7I590RVktdUWVyK
	 nqgcu6h36ODUxufgdCfRyImF7E0rJm6IyvnEXxHPbDWe5cmBq1CWsaOJtlaoZSGSs6EWV
	 3ApmaZHvrFhzgRq43ct5r09I0fEsKP/tNKMBOfJxCVPef7JGRglF0D8cE/8S3SadEsvuk
	 FIwvT/9Y1RAAZ22Cy9xa2XFHMFrkcwpkp9QJazOcBklRTYAh5OXlicx+udez+HRRerp49
	 Sh1CBXMJj81sEA641F20/XdpgFfewBubno6sVaewL4R5Yd7MoV4U+8V05zifgqLRaug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tle.id.au;
	spf=none smtp.mailfrom=tle.id.au;
	dkim=pass header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=DHVfGQHM;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A86FF606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 22:14:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A86FF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tle.id.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=DHVfGQHM
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f723cd65f8so7948185ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:14:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1797977668; x=1798582468; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t2aHvh/CtE/KhutBgVM1pwskvXwSznThBLgwgvrvCyc=;
        b=DHVfGQHMH/Pyioed5xmvium16Otr0OjfAzRVV7kbyzc+IPO+mkS/22bM0GckQKn4jR
         iASD2+mw2bfYC+VJ41xKIXqPamJAD9QXYCi76y7MhnjRBXd2qSYbf1iLjiGhj5rfh68C
         juX0k1BoxejJMoYDrL9LdKLlK2au8wd2nBYh+Mx1WlFAQAYw5V+fEq17fJyt0gUpF9ns
         Wga1Mx7R+eczDDMfbMAocLRbZFGQ1VWobtDVnvWprtvvU7lx+WGKnOnObpCGWZ0m4hUN
         yYx1AFWtQfXyXSCRq6Re/JsYpTDE06WhnFeyhEIvTz2Ze3q+Bh+zaqI6h1LwStE13p0K
         ZobQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797977668; x=1798582468;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t2aHvh/CtE/KhutBgVM1pwskvXwSznThBLgwgvrvCyc=;
        b=n1tVFPQtREF5BAx0LZwgncOQtCtO7UiK6vtYHQXTYEfCGAJK5udOwLpM0NyJqDd+PB
         DnFVpjU8NTFkoYEcU6U1wtTdEfGLjVeow+c9hFh0KSbzGespZquPxKgiGANBrzzvjShz
         QnMdacYqeCMCIKRry7Ty5Ys3pkVDX5VK1OsffczURQOu6UEsEi0F9OMZmwUBymk17Yxd
         2v28HVNku7xwXrWd+R6dMtBTjn+pmc6rCLpaYkY9SaqsRZBkf2UtasUgGOUp8REu0z9I
         jVpOxnNbPzoCivd9bd4JPBSERUcBz6VJuB14B3CcX6/PTLRF1nzdG+RgxkgU4GEgLa1y
         qXkA==
X-Forwarded-Encrypted: i=1; AL+hErF3vflRyR14El34j5291j9S4IAEKDauHhIRw1HneLUsGamZ4cMT1IpRWUoMiWhiN3F8ZgxYWmq2pohfBfE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQVvNCdcWpqVB2U4vvwaPU9ktFd3NsufErZZ7CBwJQI5Qn3jAG
	5s8cv1s6QlVuhLeVk2nT5svxUPu/lMlZ6wIgza/IzVnowh+7smKjOYQywUynqkeeaFI=
X-Gm-Gg: AZFdTZf1BmR3A0K12jiusCff7TH0vW6nuuo8zlKfarS5E1J5WkJWnG78FoRa7uFdgGq
	01eLiiYRHWDROzrmvF4dGOrDXaZQO3uHL8nRM2+MdIVESsrt1Kzha+1I8mBu4ytWSxfaAbSVU0/
	AbLr1FYRHDy+jgRzFS+uV9Thou3cAHfDJWVmEPjClgHaEK0VrQPoc5BgYzp9xLhJdi4e/7i2JDy
	3eKXhhEnFJprxGGeCEwxGNz7xF6LzypJl1nq+yEztFFBAjNYykcE+MD+mjAkwRi6SUOpx3j7b5q
	tAXUMF37I6qkNUe2/FWsqMIHy8QiLtFdbsYYCs2Pfh1HPo+25P6Hho/Zz3+8KVEBuVzdSyOOoDk
	XZ0JS0JV6/0Pz9KCYvW2dyiDsW+p6VhXP7McupHdywp2xfcxDuDGs9L/CPTaEdxShPlFt1UOfJl
	Cb5oOmXmKK/7FYwiwbjRHlP2zqBz1raOPs1o3PO5Pz7+IbHHNalFWtLVg65NljT5KqCFYm/V32k
	T+Qiz1lygbrzAzdafy8e79o+bnECLyv7uaXXQOdlyQK1V/FZywyt1gsFEClTE3rtXU4QGxqXOoA
	Usq8R0sCG7y7lHOnr81AkNv1ilOsYn46luop6Z1B/79b3wczeWok02c2Nk0sg+2hsf++wFrgxhj
	FyRDAH/DzEHMbqDAQtwaSOA33BfVaj5Lc7IZNY2UIBEIBIIzGX4du/L8GlnRjP0c6VZCRsVoz7V
	99AkhEg5nyyFAmtDw=
X-Received: by 2002:a17:902:e746:b0:2f1:4a3:253f with SMTP id d9443c01a7336-2f7659e9d43mr31099715ad.31.1797977667780;
        Tue, 22 Dec 2026 14:14:27 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-a4e5-8a22-4475-4a35.sta.dodo.net.au. [2403:4800:34cf:9200:a4e5:8a22:4475:4a35])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f712e37061sm62775355ad.16.2026.12.22.14.14.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 14:14:27 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: Arnd Bergmann <arnd@arndb.de>,
	Christophe Leroy <chleroy@kernel.org>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Segher Boessenkool <segher@kernel.crashing.org>,
	Julian Vetter <julian@outer-limits.org>,
	Madalin Bucur <madalin.bucur@nxp.com>,
	Sean Anderson <sean.anderson@linux.dev>,
	Andrew Donnellan <andrew+kernel@donnellan.id.au>,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: Re: [PATCH 1/2] powerpc/io: Use machine word accesses in the I/O block operations
Date: Wed, 23 Dec 2026 09:14:17 +1100
Message-ID: <20261222221417.35206-1-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <f32dbfd8-f1f2-4f79-96c8-c68cb56f3420@app.fastmail.com>
References: <f32dbfd8-f1f2-4f79-96c8-c68cb56f3420@app.fastmail.com>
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

On Tue, Dec 22, 2026, Arnd Bergmann wrote:
> On Tue, Dec 22, 2026, at 20:44, Christophe Leroy (CS GROUP) wrote:
>> According to kernel documentation, memcpy_fromio() are guarantied to
>> copy data in order, see
>> https://www.kernel.org/doc/html/latest/driver-api/device-io.html
>>
>> So, unless we can make sure that this function is only used with guarded
>> memory, the eieio is needed to ensure ordering, no ?
>
> - using ioremap() and memcpy_{from,to}io(), you get guarded (powerpc)
>   or device (arm) memory and the accesses are strictly ordered
>   internally and no write-combining or prefetching.
> - using ioremap_wc(), you get a non-guarded (powerpc) or normal
>   uncached (arm) mapping, and you get the write-combining you
>   asked for.

Thanks both. If I put the two together, what is left open is one
question about the architecture, which I cannot answer: on powerpc, are
accesses to a guarded mapping made in program order without an eieio
between them?

If they are, the eieio in _memcpy_fromio() is not needed for ioremap().
For ioremap_wc() the order is not promised, and as I read the
description of eieio it would not give one there anyway, since it
orders loads and stores to storage that is caching inhibited and
guarded. Then patch 2 is right.

If they are not, patch 2 is wrong, and _memcpy_toio() and _memset_io()
have the same problem today: they have no eieio between their stores,
only the mb() at each end.

One data point, for what it is worth: the eieio after each read costs
the same on an ioremap() and an ioremap_wc() mapping of the same BAR.

So that patch 1 does not wait for this, I will send it alone as v2. It
keeps every barrier the code has now, the eieio after each read
included, and only changes the access width. v2 also fixes a problem I
found in v1: a block that starts or ends half way through a 64-bit word
was accessed in single bytes there, where the current code uses a
4-byte access. I will send patch 2 again, on its own, if the answer to
the question above is that the eieio can go.

Christophe, about twi/isync: understood, thanks. It is the sync in
front of the access that I meant.

Trung
