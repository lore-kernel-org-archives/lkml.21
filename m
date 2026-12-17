Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516584;
	b=G6auM1ruhifXupukOLzj/ocRmIlRNmaPu16WecW/FDfomEOrMRGY/yjlyGUex1cOrtJ/
	 dQ/N0HWnodtZnkc4dcX6X6AtcoL2BzzaTlYe29IUs44Piuh6TdRuj97RSXCt0mernFA+d
	 IgB3zbBPFdd92i/VoG9z061xK8DDzswARpQDtgJourbh891OdrH0xy+dfYGP3HI1iR7vK
	 D3BgO/XzGD2WXUliSIp0zD71rxDLkWe4tMj/EYt7iwQUFWP/uxwsPCt+1viBM4eyP8nRV
	 Ms/E25iNCzLv8HQAv+JTOr7K23tW774Pu4P2Z/j5vShTNb7nAKMtTrwFL5abjLD7Ufg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516584;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qMf1Gb+oB73g3LgXSK6QT8TApcT03h44Ll7lA3BpQLQ=;
	b=ZlfViLHpqJfl2Q265Ce/zxhyx+dVmbBEcNrjbgBXFYPJWtgr9F8O5F0tjw30DHNTOKUN
	 N3EUuXvkWYrvQN2rRtdob32f/ixcITcdqXOWTbx7S7kvkSc081cJWRoDLheu9zFr3kKDj
	 gg9mDufN6PwcFcUpEoTCdeSA1788TdPMO0DjasVSw4oE66XLyxIXXVEd/R5/wpBCcId7k
	 kIbSAvT4kwNku0/250cdzIwxfhCLWIUPGtecnCMrAmjW2//Z6hPz4q50YYbxqeIwOK2sE
	 XBYFyhG9sTeZwRLt/T6/3QyOMc/dpZBjdOg+qTg5MVblAcziZqFweCHXjGM8KAXwukQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=csaniskO;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A31EB606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:09:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A31EB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=csaniskO
Received: from mail-lj1-f197.google.com (mail-lj1-f197.google.com [209.85.208.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id CA92C3F93A
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:09:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797516575;
	bh=qMf1Gb+oB73g3LgXSK6QT8TApcT03h44Ll7lA3BpQLQ=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version;
	b=csaniskOGPdU8geMAZH1hYu6zQmjUtG7BDpQr0A4DKM0mJRN+6cbek8SWnoaDwhaC
	 Go87ETV93BnSTamOiKieKYVhA0fDeyswPDpHhTk/iq0hFV2KHZo4YESFQHoHoWSy26
	 dWC/gvsWd8AhGFbvkxrMFVDBdpbXI3UOjy3QUxMGbyq+ps34zFSBo9w7SO6VIA5uik
	 fe08heM+TtgayCT9T4yIb9DYy5sC0wGZxp1sC17wF4uuA7fAkZW5xA+2G3ge/Z9SsL
	 r1zCmQ7U6FVyc+PrAZkT7Y2oUCjUinrJHqKdTlu6a6etjcy8+BM8kTNW5FTjCokokh
	 he4D9dyiqYitWW0Si38YtoUqEM0Q7cPARMltAjzY6xFb8CgGhzuk3owjV6aSbKmvtg
	 vIZrDTo9stqrAHTVUsxxy+HAq2WlKcDyBpJDmkAAcIrQOcivBBsGJuIhiqISwneCCS
	 PVjygepBkoSL5M6qnfJVLa164Ro57xzfdesuDlRaxiWQexfZMkYofegWIrE2OuRqTU
	 49vEDpIN/OfP7JwLS62Tr9T7FZXFBEMMSBRAzUXg7HlHPnhjQuqLgfxwdObPKsxKHM
	 +Kg8cXTkcLjGSYIdDGalqL5ZWrkRn0PE9cltQa5aYmDoWjJh6voPIbdqj7bB57gCtD
	 9Q2vbRyDlFobMjX6B65VTlYg=
Received: by mail-lj1-f197.google.com with SMTP id 38308e7fff4ca-3ae8023da24so3779651fa.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:09:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797516575; x=1798121375;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qMf1Gb+oB73g3LgXSK6QT8TApcT03h44Ll7lA3BpQLQ=;
        b=GcyckXTAxSXMg1UgfwEFC70poRo8TJz2PrHKDAQGshTNIqspDhasB902bUP6LVSip5
         BG3NIzqIjaQrnde6YORsOXWfbtKgw2oXklr25sUTpgRoP+xQ4rtq+iM4tQ79DdODmk/D
         EMQI911xpFyV1F9Xc9JB+/ovjcyWfLzBLHYRK9xHw/LChv7XeD+BE5vEPSqmhEYcHtAx
         WXpJYjDbL8CSHGze4131jdzbV3blAFP9REgPiM6fgN+mL+8Dp8jlntr8ANoqr9RsOG57
         BaPknChEgseQQZNGzhUghzBR7PjnZmrg0oAx0Xc7xFACLEdMtfUggfd6GMfOnBZa+dsj
         ky0A==
X-Forwarded-Encrypted: i=1; AL+hErHDHdF6iu3RE2fjeA5UhOG7dE6TGzVBV3Tf7RREfQAruTKrkz9iYb31m0y9qeHBLmfE5FCm2ZOnnuHxQV8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyB/PDrvJnTo7Jq8K61dGK3YWt1LR5UdSknJh0Sn71YdgwsKIg
	i+z7t9bgyVHNpgei4W6Y2TImpWJ6tuFz50rU/sgWEg0iiTiPJI/8ZDvUiL0GBeCpC+NEpVU/4RG
	PJcYHqGHMxPHdszy8WEle9xFYTaYzStxFm+PErhNR45nJjizgXIiosjCFtShwESLwggkQWeDDyD
	AsHIiRag==
X-Gm-Gg: AZFdTZeImYNawPtuMTkmofXTy7yOcWeT1ScohUXW82FPleu8DvGHilSVqtZaOkOOcSQ
	S0M8IgRM2FWqSYsFI9bgOlOF8a7aoJXbh3RI1V60dQuXOWpfWcx1L+/kJsnHLXwxAXK9AlRsYZl
	yC/bgRN40GCldxLwpqduAc3wW547v2d8ngGJXO88CCpGvw5WMTB/40fPDzlBtoVwaYZL7rE894j
	snmgUZH0MzmUOmlfLXDlIQLdsaVQXrKnH/ppa/nLUs4URu5nlF4pKKtJxD/ras5S8cTvv7B8kjO
	yYKJv5DG/aDcX5cysYCDXlNiYjvSAbmvoeNMnEqi1nD3fIqRbedmchHKg4aBXGPdDsolhh0DNQ2
	cSFBLpITar5DVeDyml/yJi9KkPryJxN+b/JfDxVHeYjKq57enoTn+4XSEhe6X3JuPzvxfYR5kRz
	Zd440ywAruE3yIYnh873wEjMtdueClL1pK+YQXU8ITuoS/S9zzjge+ropgDm9WKyAOKvftMWcPr
	UfM0iztPVC5
X-Received: by 2002:ac2:568b:0:b0:5c3:480c:9908 with SMTP id 2adb3069b0e04-5c55ac81defmr582767e87.4.1797516575180;
        Thu, 17 Dec 2026 06:09:35 -0800 (PST)
X-Received: by 2002:ac2:568b:0:b0:5c3:480c:9908 with SMTP id 2adb3069b0e04-5c55ac81defmr582755e87.4.1797516574785;
        Thu, 17 Dec 2026 06:09:34 -0800 (PST)
Received: from localhost ([2001:67c:1560:8007::aac:c3b3])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c551f95c67sm837276e87.56.2026.12.17.06.09.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:09:34 -0800 (PST)
From: Krystian Kaniewski <krystian.kaniewski@canonical.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Michal Simek <michal.simek@amd.com>,
	Harini T <harini.t@amd.com>,
	Tomas Melin <tomas.melin@vaisala.com>,
	linux-rtc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rtc: zynqmp: reprogram an implausible calibration at probe
Date: Thu, 17 Dec 2026 15:09:31 +0100
Message-ID: <20261217140933.3599389-1-krystian.kaniewski@canonical.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217140502e89a3e11@mail.local>
References: <20261217115204.3539127-1-krystian.kaniewski@canonical.com> <2026121713091867da8df0@mail.local> <20261217133733.3580666-1-krystian.kaniewski@canonical.com> <20261217140502e89a3e11@mail.local>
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

On Thu, Dec 17, 2026 at 03:05:02PM +0100, Alexandre Belloni wrote:
> My answer there is just fix userspace so it actually sets the offset
> properly. There is nothing board specific here which was a very
> important part of the userspace interface design.. Chrony even gives you
> the correct value to put in the file so a very simple shell script is
> enough.

Fair enough, I'll handle it in userspace then. Thanks for the review.

Krystian
