Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087540;
	b=O8ojHG+dQQBL/2OWHaVJWcwVhbGXYCMQSJb00ve32Q73X1TyOPuoScdXnQmde5U0ax92
	 tNdSEpirc5edbnjnmm51FXSFt7QE0tZW77P3cD6U0v+tUOwXjoEjo/1CMm60CBzCmTtxy
	 /SA6ksA4hcO3CHaasNmEx9tbHLnygfQi4PGcRiucHjKDUCN9c2ZrNm0tAdXUxx1cEUsvI
	 Qr7Sxtl6EtXfHbRNVNZ0UZ7eg8fz4W8hVeK6q3Hqy/qmeRlpwvNZaK6pUWqaBv3/LhD5B
	 Vul/r+zT+T84jJCXD10HsK70ybWvhwOTi3yADkHHMy6RtzLF7VzFC3s7XqqCQcl6exA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GCC6y1XtcImGZuE+A7+RNiSD54m/tgQ7Tj2xcFV7KHw=;
	b=WlWpVi7+mDWlkTmF5ClrcQHvROwcSVekN38L0WDHVWgO9IESKpgwo5yBi17TMv1omP2R
	 11uFTuU+KusqVB+ZG2ok7ADw6c858YGzfvc1fXqFGcBa4qrScka63L/GHdvs8YliLx/MW
	 WwkHRep0s3E7/AKijYSMtDQHdaSok1FhFSekRPiaxDdiDeEJAJaNzMs0Qn8xTLjn+YtyI
	 0Gf1St6UpN5Zmi8wQl3iXHqmZCtBgYNpue2oF3tPKoGw6cyRvw3qYlcgJKZUXyjIPOvcb
	 qNl/hdQP/96CY8pjZlIoHel91TyTDYz4DylJUGj0IjXLwJxrjuyMh9iPaSH7FsE7IlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=fe+YFp5K;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55AD4606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 14:59:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55AD4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=fe+YFp5K
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c52748f6330so267148266b.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 06:59:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797087539; x=1797692339; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GCC6y1XtcImGZuE+A7+RNiSD54m/tgQ7Tj2xcFV7KHw=;
        b=fe+YFp5KJVozmfX8kBarKBZMPkdCTx4VH5faaLaMAtqEpWIdurR6eh754KZJUxPcnF
         FK7tLuyod1/ZTNPY/Eg0if+JSxT6chFw6HA002EIMofU4bX11iPkiI+CIXGbLJEa93hn
         oX30WK7qLnUE4lrUfyJ89SnsZIXC1nzsn6VgnzOeTMlXczNA65u78+9MaYY1HSAe3mum
         /L9W6PvuhuBmCMXXeL3iV+gLJNiepiIfqRfMHcKAWoabJUT9PpK3JxE7PALB9Ud1HpSw
         1ZfZjN0oEJ5ipq7DtyUAJkuY3/dahqjs3e+ksK1xYLTPB377fz2pIlAjm416K3MEpenc
         0uLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797087539; x=1797692339;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GCC6y1XtcImGZuE+A7+RNiSD54m/tgQ7Tj2xcFV7KHw=;
        b=On1dGTHcelyuIh0Nvk8svtSpo2IprRQtptIL2al06WBkHyoCzRxFrx7FSkOc9KLCg4
         jub39MJGmeNph4WLKRwdLXgpCyicuFJphI9Da/SktDqStAuKoF7smcMBqi3q4qF6bahz
         f9asXUlbpVfP1Iy5AdBS0kNrsxrKzXcG14jXjA6nHIDPJ2VQ6rht+6PNtyT64zPj76sE
         /PPAzRgyfcYQtOjeWvpYau0eaDL4UVgQUZU3w0NDqvgtdAUUxN8jGMixZaUh9l6VDegd
         Q4/5plHKn18urO4fDUKY1KHbdc5rwrLncUvJ4ei2Ntx+7kq76boH4URMo8BPqGL7Cobz
         u19Q==
X-Forwarded-Encrypted: i=1; AL+hErFKKv41PHb9eEhuLKuF5hYECeYyN9XVXb3K3IdOF2hHwUqz/Pb7Ci0+t3q8VFtoCnEYgUs7Kq5DKqdY97Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzevcM2eDx4U3uM8Pg5kb/tP2tAQJ22aJdlyxRIKETJGWOs8di
	GlB6gevxgEojTM7DHjMcqFB0BHmKs0xM6Y3hOWl038Ybj0Nj+PmpaJ7Y/zZPXESQ5g==
X-Gm-Gg: AZFdTZdKhHvC5lKgW0NosQpW9vze9Nl1ztYbl2+XSijZSx40UjoLUohnFVMzdOK9kSf
	PvTTmkAc2rJmnUmwLGdKH7ZRwecGPNlc/cuZqZ3s47t1Zgf1MUQjac+mqulzb8d7NwIEzo0764P
	2nLArw8NEED8/H/jU5K7CTszEYfDqxOu7kqstik5HNI0Zxuz2Cm5/saZckZ7n6xQ7U+JP3mL/nL
	cdTwq2svjVJa3tDcz9f+xGkFPESUU/eOy58uIKc0rB4BPbmID9bm5J98ybORC19v/5ZjF8FWtJ4
	1rzvOiD4KM554H/V5UM6FIPqzWoMivw9RGh5VsrITbP/cbtx5z+cYSrXLMSFIErrs8+VpTG14ex
	p3jR3kgqIJHdREC50VQ2f48ZxJiFcJBA7zEBp5HeU263QxIBLq7vIbqZk5Dl0ImeDWxQCk+8+Lu
	SwWAXeqBtzni71X3JF2qR4F/EnYCCr72HkmcJqKJoy3EFaOm0Gb18V7i78o4sW99fw8/wWuzMsC
	7CjWhw1jd5INFwOwlsBx9q3ITRMtE+inZgsrDF90UrBub+Q0s8QXzSj4qMaiCRgwxbq2qr8oR/Q
	X93w8W6vJr7W3qFZqgE+/KBmAMvlFKhbsXCKC/XqIDJJeDogNDvTExDEjxeSgwEjpCIVusEZfmG
	R1RMbMzpc/y++m1/ixmgJoWCinqdrBe7inrWNGDXWNKFyeJ1pmkEzD92vKuoNXaJdbm0M3SxF3N
	DcB0H18OiYsMQJGPkPtJRce7mGoWlElfZiZV4XLtYyJSH1KL4Xuna97abh+rp9x0z1OySuGg/f8
	CUMjypNbjDYFiOiRrt0ha5PV5L8rT/g3KT8FmH27K18QyjAyO42murd9YYGVKAlaGOu+FKRCOpa
	eST7XiGii/6+mHalpVf0Z+B88oF0vzgCGIdMuwNmQQ==
X-Received: by 2002:a17:907:7285:b0:c55:a0c8:f8fa with SMTP id a640c23a62f3a-c55f39a641emr68958066b.44.1797087538802;
        Sat, 12 Dec 2026 06:58:58 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513e7a.dip0.t-ipconnect.de. [217.81.62.122])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d06564c1sm201538766b.3.2026.12.12.06.58.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:58:58 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: namjain@linux.microsoft.com
Cc: linux-hyperv@vger.kernel.org,
	haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	kys@microsoft.com,
	stephen@networkplumber.org,
	gregkh@linuxfoundation.org,
	juvazq@linux.microsoft.com,
	linmq006@gmail.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] Drivers: hv: vmbus: free a channel once when its sysfs setup fails
Date: Sat, 12 Dec 2026 15:58:56 +0100
Message-ID: <20261212145856.462711-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <f47ff465-f923-4a20-b207-437bcf6740df@linux.microsoft.com>
References: <20261206230514.631151-1-julius@bairaktaris.de> <f47ff465-f923-4a20-b207-437bcf6740df@linux.microsoft.com>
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

On 12/7/2026 2:22 PM, Naman Jain wrote:
> Sashiko's comments looks genuine to me. You may need to fix these in the
> next version.

They were. v2 hands a failed channel to a rescind handler that has
claimed it, for primary and sub channels, and lets the device hold a
reference on its channel instead of clearing hv_dev->channel.

> Meanwhile, please look at this ongoing series as well,
> which has some things common to what you are proposing.

Erni's 1/9 makes the same vmbus_add_channel_kobj() change as v2's patch
2, and 2/9 covers the sub channel half of v2's patch 1. It leaves out
the primary channel, the error paths where the channel's kobject was
never initialized, and the vmbus_device_register() failure, which hits
BUG_ON(!channel->rescind) in hv_process_channel_removal(). The cover
letter says where the two conflict.

v2: https://lore.kernel.org/all/cover.1797087109.git.julius@bairaktaris.de/

Julius
