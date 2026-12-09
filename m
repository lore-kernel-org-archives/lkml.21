Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826949;
	b=mb2C4nvn+2nCiYQ46+fv4QBtBtR17Oog6/dAkReTMuAAeh8hP6ansdh7fv9IIZmqR4mB
	 n60JR6n1l7fqq65o68mZy7+KI5Hy5xAIvAoAZd8ltKzgyh4SlJ0GHhkkJ0iAs1YTgqJzj
	 MAVKaWJn4ScQmsIazOdTj2cUaOYPqeNS2sV6nlbeyOdjyp9nLd+9nt/nFBPuXriRzdXCU
	 +mLsuJruGAnNmil2IERhtCIIiUmOt2Ead4Xxg4xhyZcMbvyfkE6HfagA4FRe+kIzQFi4X
	 qmhPWvmjtVMLKAVBnQ2UNdtvwlrW7phlHy4sIf59W/hboOrSqwGViunfzef+QC6LGag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TYiEKSdeIqlFIwg9Fym9RQ7hiFmUIJyUWRejRv03rDU=;
	b=WPtVXXaqBo6DveT+xs5EyxX3+g3V/mm4BCIR4uAdMEo76HpcGoKW0c7Wr/xJuy81Hq30
	 WbM+8ibCV/DANfU25YjGnZFwWlUwNMxYH4/Q59z6y2XO3ymrbvTP51rVU/jHVRx61AcFx
	 WotazaXEdBWZ5fsDxdTRrtyj8XADUe/1IDQaA0kiXh6bqSHk5vlPlrbpxgKO7Zd/14I5H
	 coJw0K6W1TQ+WXTPXYSLfo98LeOZBP9+H3QwnW5kqJItzgxDVyXEakTR45ixWfSxGX87W
	 YXXwq9BeGun1IBc8i27Yi3PTC1nQ9nI/XoVMZ/hBzsUfJ9LWsSYz5KvKt9sGzWQftlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PenKgNbP;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7699C606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7699C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PenKgNbP
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5552751333so146346166b.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:35:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796826948; x=1797431748; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TYiEKSdeIqlFIwg9Fym9RQ7hiFmUIJyUWRejRv03rDU=;
        b=PenKgNbPYoGyUZ8dGT53ubzSko+v2RWYWweVQvjLxDC0Sn53arX+g7XT9e1KMMJJa9
         rjOt8d7O15Y1NriLpl0psWWUxN2TJZ/K2bGiKdEM4l1oSm1cnIX9Hu7WbS1O3Msn2NiL
         /8Bewb8fbbdh7AQ211e7N3pSxhQ6lNTPclI+aPy2HzwxMj/0iUXyHRkJ6P9O1XPSSAC+
         6Nrzv8iyVIl28q3BbSZCDvqb047wLggPxlZqIdqKYYfNtYoeujEGVy5t6pu4TSlkdxNg
         003fAJRvxokOGA9e1R9+UJoD2JjezigkxQ5VsuVkLZKR1Sl1h+GTSWzRxT1SE3O4JDhI
         EiKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826948; x=1797431748;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TYiEKSdeIqlFIwg9Fym9RQ7hiFmUIJyUWRejRv03rDU=;
        b=Oo/tyQue5CrN74+qol47DkoRQByUi/DTfNzjISQMMA/xe5jjYt1VMoAMaMdwllnElo
         YO7OqJgaNOqW37CNH2kD+9SB4+psKuM24RpGN+ClY9QCmUNZzgs4CWR/6lDr7hCDF4s7
         leNSREd9Xm74dUcGJA5GU999my61O/ayo8bA18zJ6Ivmumaz6T8KVgttr2KWWJauemUt
         JA5wheG1CUFqmU7Rbh9KDcz8ESci39pRHEZ4RwzCX2YQZUuVBIlczT11jhr4+modKmXf
         lLAqPMzzLVYXv8cYPcJfDS+T4MlVheJl/C5GOoZboURCv3EV0wBlr1Rw7qvGrJu5SI4e
         L8DA==
X-Forwarded-Encrypted: i=1; AL+hErEtTohsmBtUKBQCI7OqAJojbTZnazYeP/dwkFMYLfYgEjdJ6H8IKRPP1ToR1oSNr/Zg4RbEAmCiBuhksNU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbWLiwDN5hlNwaxX6H6fW9Kde9HOXjqyL42w3eZHuUpPNIzQGB
	K5M4KC1Rk+OxSARPFrl3UDi1HjF/ibyCm47dTUN7oEbOFDbxHUMadb4X
X-Gm-Gg: AZFdTZe9/Xo/z+PYBsu331QlzhnQfyVC5G8eukOrhjwjLqnEW0Kj/+nFzU2zz5q+30v
	SZQFY0o9QlcT9dq6S4GD2Ntx8kisZaSo85ZxQw2GLa4XM4JRQStUwRQR9+4IGkcO1qkWh5r4J/R
	YAfxpOqjE8k63OBOwSHeYf8H5kDMhaOnL7UWEzkH863yzLY9GXb8jSQb2sSbKmg5+m18lBDjT/a
	wMzuBtIpL96xnYX2kpLgKILzFVKjOmYuhX1AKj2vybls2ZpetXKTYVHEj+B9dGEk7x05/ppFMDf
	uTNWqnnArKw5Zlk0T8PnFbkxSMuYQffXW6Wd/OwtRHEkBQWCe107kkDzBusBF/bLiAp0jWowhkK
	5GAFMSYFBIp7P6+KhBUMVCFtSfjx7hIFybduSlxAtZCsCxc1VcVv/nwttbI/cdURNLcXShZfQ/d
	eWdTbXbNbzSVxcwvSl3k+05KE+eJ4o3zjF1mnVDY12HJr0YyVKHveCdDzOt0r01pssqcqxJCHR8
	mzaFwyCrhtnUVUbPyY60ihGHgPOlCMgm2jqsPXbVBdQiu4pRa05sI+F9Ckuhi6Dp4/O+2OMkfKu
	EyXxpDKWZHaj3EB6NapgivWENLN4808JDUgr8viraJInuimPRDDNkpBsf6VVffrE
X-Received: by 2002:a17:906:4fc7:b0:c51:f967:649c with SMTP id a640c23a62f3a-c559644baddmr236669466b.8.1796826947733;
        Wed, 09 Dec 2026 06:35:47 -0800 (PST)
Received: from lin-mg.qblox.lan ([185.177.137.147])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c10698sm84937866b.50.2026.12.09.06.35.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:35:47 -0800 (PST)
From: Maria Garcia <mariagarcia7293@gmail.com>
To: linux-gpio@vger.kernel.org
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Guy Morand <guy.morand@bytesatwork.ch>,
	=?UTF-8?q?Theo=20L=C3=A9brun?= <theo.lebrun@bootlin.com>,
	Maria Garcia <mariagarcia7293@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] gpio: pca953x: Fix TCA6418 multi-bank I/O, caching, and IRQs
Date: Wed,  9 Dec 2026 15:33:19 +0100
Message-ID: <20261209143321.95348-1-mariagarcia7293@gmail.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261123113234.197852-1-mariagarcia7293@gmail.com>
References: <20261123113234.197852-1-mariagarcia7293@gmail.com>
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

This series fixes multi-bank register access, input register caching, and
interrupt handling on the TI TCA6418 GPIO expander.

Tested on TI TCA6418E hardware across all three banks (single-pin and
multi-pin reads/writes, Bank 0 bit reversal, live input register reads
without stale regmap caching, and interrupt register latching/W1C), and
independently verified by Guy Morand on his hardware.

Changes since v1:
- Patch 1: Select BITREVERSE in Kconfig for bitrev8() on architectures
  without hardware bit-reverse support.
- Patch 2: Complement reg_direction for TCA6418 in
  pca953x_irq_bus_sync_unlock() so for_each_andnot_bit() switches output
  pins (1) to input (0) rather than skipping them.
- Send directly to Linus Walleij's current kernel.org address.

Maria Garcia (2):
  gpio: pca953x: Fix TCA6418 bulk transfers and input caching
  gpio: pca953x: Fix TCA6418 interrupt handling

 drivers/gpio/Kconfig        |   1 +
 drivers/gpio/gpio-pca953x.c | 124 ++++++++++++++++++++++++++++++------
 2 files changed, 106 insertions(+), 19 deletions(-)

-- 
2.52.0

