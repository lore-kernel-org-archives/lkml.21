Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659569;
	b=JE3FQSiwL1FdBm5kFhvnJ7hEBMS3i0SqY//IhFHZCp6cDw9DekxDt1WTxUEpeTBU5HFQ
	 rRrYxMiTrgsHOcD7vNxT4QgPgTOJPm0o5M4Cq2yq/YLazu5IHJGcuTuIrFT4tcHl/MQIX
	 f3eN4X+M+1og2tsbLYtOaG5BOpdL3DLZCXaUWea1oPQ/CF1qKJoGN7I+HGofsCfk9SKL0
	 jo8geJXlkZjsRxnyhjf07Tsc9/w+6Ui3hyhVEqZndpV7bwSs/w2YOX8HjoWrYvJOK+cuL
	 IEqW3PUERszAro5USAt55rNx9xGJIDEn7Ooyp2IC4/ribjyyLaBa49JfSLBFPwhSLOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=kV2xq9HlDqPyGz4KVzb7HyIdMGJ0gePBBZB4Yw+CUBM=;
	b=kchSbF5akMNrXNRAGg6VAcOIBiL1VUlAgAW6U3nlvRXNAsPavjEk1hBRCKI7zQonXCDt
	 ytcaWqD0FvUU8LWxcLmhnbRacojRQFPiH5kmGuP7FgWps5KjqhNp1RVJ/5GL3bwVlJzhb
	 tMuoHlm8FPrSlmSiNOytrEfnVVDts3zSJKQjUAvQo7ldUt3PPJ9WCPYseeos8fNQRQ9NQ
	 lS5MMdL9A9S5NfNnW/llJvvDfuLLVtkkNIYvnipGeGRwN2m3qbHLRJt8h5GHob8lLuFtS
	 /KkyT5+WkU2oquUjad4M76LVGaCgpU491bAmg61/aME84HdEOP7knzqMUHP6tUTxnww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uI2D6DVj;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B61E2606A684
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:06:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B61E2606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uI2D6DVj
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cdb2893531bso1847076a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:06:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796659568; x=1797264368; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kV2xq9HlDqPyGz4KVzb7HyIdMGJ0gePBBZB4Yw+CUBM=;
        b=uI2D6DVjm2pGogx6vuzu0KzNn3tyHpMCkVx1hcx2H4HKfCN/gY4yzZbEzBYxHYdw0a
         wrOmsjJX9WC/b6MrfsZtwTpy8e04R5FKJcmy5z1ABvKyWzS0RKx9cytaQYT2NWwowgmj
         AxkEfTh4CFPC66xFRyfSaxmujsX1VbAMl0Q5bkcftRKq79IwPVLJhyjLZK1+cEGCLV0S
         sTO9zwz5WMDC7Hr5lfZRufRYzOSJ30pqKl/vL7Qtjx5wnEw7hjOVFiQgYMW0yJNpShg6
         RT5nTQHZgHQeXclTwTjZkQv7RYVcYdDti0QbxirrTXb/bbUhHCXHb+KPlQINiAXXyODH
         XyIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659568; x=1797264368;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kV2xq9HlDqPyGz4KVzb7HyIdMGJ0gePBBZB4Yw+CUBM=;
        b=0tsYs4+NyNVPpLrOiXAgDK0jBN0e6YffUFba+WsGiT+tgDNtUzRkPsgz3ubtIq7D61
         mXGkvrHEjHvPfkEHX91KQAqmcPDq0e2t4jX4JLoyOsO3wewY6VlypZddQ5wBF6OJ3h/m
         2FL68iap3lJfATrn/eX9LtQ0+24I+C8oCoYTHDQ0U8NQMBoqTAalkwE3EQh8z1/+Xldx
         J8U+BhJqK2FtF8gPTiUOYpMyhFjmDUbslwotnxFs8l3rfZfBg/3XlsPqQrZxSpVaPP7c
         gAvgqWWJcMtF3bYVqV1y3ACjv6T6i2Cv8eWpmDtyJ8k+HmzaEoifckt3gsnECI0bAKEW
         SjyQ==
X-Forwarded-Encrypted: i=1; AL+hErE9xGHFCzltKVR+E5ObOB4iXBoxuL76PQrS31v0+LILn6NmbWYQvndttII6KR1JgsIosBxXWuTlwykZVQw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGfZ5xam3arTG6Z3lLjGppIriwPiWITl2z3Ona9HUN9qBgZk8U
	P3RUkisIkJUiy+pRPBO+5Wl+DRyT9Iif1IIAUd/oZ3pn9q83xFoU1Htr
X-Gm-Gg: AZFdTZdAIjp1QdKIIPRzsEj9zdPWFnMvXJd4fN5EILz3gEJaT0HrkM9zDITI/LcfURe
	Ld+O23EAyp9UbGgOL4kEZKLH8J2gYhTgfoz/f8sCjl2qOgsitgKv43acCY1GP0fKwM07fQZlQSM
	khCak7mp08GUU6DMO6RYq80046URvIdfYVoNzECEdoECbxtt8nXJYFPCqH+oC5Tuh93PqKHG4n4
	0QrEYRJ6wJgG3ZXRAildYUReHcKme9VB/IPw59g75rS7Ww0LFMnpxgMeh/0Eqvfqc0kK0pDyRtN
	p5Z97oVKv43zCCyqYklFH6/gZLjeRh/s4KIOEFNTCeBdzAl9qa7AArpC+ZlSlJjCKsm2loWYWEg
	J1tWcwGRTHeVsmmBxDmqRwCqxXB7a2Cv1DDGNiML6ENV3VeU9KZw2OSythYz7NRBGbhaH+ih9DV
	N83WR1NfN4fUrTU0RJCrcNgPogRUInAO4wSwbEMIS9iaMTM/cLVAjiif+UxOsQZAgPpcxTFxKoL
	dvITF7hmgv0DAtLtqGxUFRlSRoqHn/r3VOV+qXp61/O/aR02xIAHFxUStkvN4JT+YWrsCUbBsbC
	tgV/e+RYwJQWKuGv/sKicdVlc+teqjJIwwI3sZ1hoOrudb5LgQGQtZ71bPQgHQ==
X-Received: by 2002:a17:90b:240f:b0:3b7:e5d3:2f29 with SMTP id 98e67ed59e1d1-3b7e5d32f92mr3327231a91.58.1796659567758;
        Mon, 07 Dec 2026 08:06:07 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d78d88sm23690552a91.13.2026.12.07.08.06.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:06:07 -0800 (PST)
From: Alex Guo <alexguo1023@gmail.com>
To: netdev@vger.kernel.org
Cc: daniel@makrotopia.org, linux-kernel@vger.kernel.org,
 linux-mediatek@lists.infradead.org
Subject: Re: [PATCH net] net: ethernet: mtk_eth_soc: Free netdevs when
 mtk_add_mac() fails
Date: Mon, 07 Dec 2026 16:06:01 +0000
Message-ID: <179665956113.1196053.16009413582624870659@gmail.com>
In-Reply-To: <179665778498.1183099.8246812044237467973@gmail.com>
References: <179665778498.1183099.8246812044237467973@gmail.com>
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

Hi,

(Resending to the lists as plain text; my earlier reply was rejected
by the lists for containing HTML. Sorry for the noise.)

Some missing information for reviewers:

- How it was found: by an LLM-based static analysis tool that starts
  from existing bug fixes and looks for other code with a similar bug
  pattern. The report was then confirmed by reading the code: in
  mtk_add_mac() the -EPROBE_DEFER return from of_get_ethdev_address()
  skips the free_netdev label, and mtk_probe() jumps to err_deinit_hw,
  below err_free_dev, so the netdevs (and the notifiers) of the MACs
  added before are not released.

- Whether it was triggered: no, it has not been reproduced at runtime.
  The report is based on code inspection only.

- Testing: compile-tested only (x86_64 allmodconfig). It was not tested
  on real hardware.

Also adding Daniel Golle, the author of the commit in the Fixes tag,
who I missed on the original submission.

Thanks,
Alex
