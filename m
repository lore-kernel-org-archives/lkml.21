Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430227;
	b=vjHRgqruZhqg6NO6lN8NYMy7Wgdyb6fyOmUDE31CRrk6QgpSOEYfmR7yG7A0jg2vSFCg
	 Ut3sFUrOZgn/QxLD+MB/U7a1SnUHXvmDXLXF3G97wMs1xiJ4DLVXSGNbUrljgdN75XyTL
	 BS67DwfdiKXrxK7sMQumwgnfYTAqd9iI4bRHdHh9Ftjnw9qWrwz3I9Zix7OQm5L8uigKO
	 VpgnplbOIT3bGv1+bPmJ27OtT3asBVjsswS1S/MbviiFHKk2iLgW9RTtzk2wWAgkZEHQ7
	 j0D2BX/TKEji4fz2meQbs8t0GYSSQIZExGat/nE5SufjnODChNhWDnEZlSIq2bpfgsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430227;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:X-Last-TLS-Session-Version;
	bh=qFrD5BuO5SJaGJnWrlbUSNwQ6ogDHnY5j7a1VLAURc4=;
	b=2+Q9lEm+XxEYBK/HoYP33NB+EP6AgbKyicK5zWHt/ztlohRgdVQ+S0kTSUXFreonIHJZ
	 RQI7/CPdiE9iAX7qnqqh7l4AGaMq1UxS/uFxns7PXj5jS80+VlUxVPNUwqLpFCyRcotW9
	 2av1xJMD3InxORuSsC4L2KIUkwTOeB0BxSMg8Q03xgTqJlFA8MPYGr8SEhwz0FiMMt91O
	 xpsSffzV8kTz1KOpdV7by/aX/1o48PKJtrazACd8Bky804MmxPcw/ElVGOJ2B6rY/069X
	 AZBcFpphUWtoor2TJQOlQlqrs+86xpCLHsoNmPFuKiCw1UWQGE/K+LBmyCCi5CNRwLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vnIiPH3N;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58731606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:10:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58731606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vnIiPH3N
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id EDC801A1ADC;
	Wed, 16 Dec 2026 14:10:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C322F60887;
	Wed, 16 Dec 2026 14:10:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 80AFF103C1775;
	Wed, 16 Dec 2026 15:10:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797430224; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=qFrD5BuO5SJaGJnWrlbUSNwQ6ogDHnY5j7a1VLAURc4=;
	b=vnIiPH3NjU/9Y4VHa2GBhl/46+aFRlyJoWwB4NoJQwmuI9gv7VSOmj0E0vCVk76ziq7U6x
	sXoldUYiW+SAUuRNEpKHrcoHK8+VESFxlj0HUY9T9Gst7Z/5fex0Wk4JM5tlUUHEwfj9aX
	VQXlaR2PNUZuhiPDhYUtVSbBUnw7ISi8aPet+7X/kBIstbQmn2QCoBjQww7IXbz75B9fv+
	p71rVvKaXrdU4W7jdu17/o2kcqmCP28S5z7oldf2M4E4j8nlM5MaIVkFDqknVTeHvtcR3x
	cQkCj/ozg2mqCH8sRO+p3YYVF3xbgmQXs9R4GuNwZTfPazKCbxx61v/mbnR1mA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Mark Brown <broonie@kernel.org>
Cc: Richard Weinberger <richard@nod.at>,  Richard Weinberger
 <richard.weinberger@gmail.com>,  linux-kernel@vger.kernel.org,
  linux-next@vger.kernel.org
Subject: Re: AW: Missing signoff in the mtd tree
In-Reply-To: <e4c1765a-835b-4790-aa97-20ddaec0b625@sirena.org.uk> (Mark
	Brown's message of "Wed, 16 Dec 2026 13:49:38 +0000")
References: <axqsAycJnfFxLHqS@sirena.org.uk>
	<8d8ca78e-ed07-42d6-93fe-2f26e7aa1206@sirena.org.uk>
	<mxnoz4nx.939ed6cc-e861-44bb-a29f-6e8246e1be7b@nod.at>
	<871p7hcp8p.fsf@bootlin.com>
	<e4c1765a-835b-4790-aa97-20ddaec0b625@sirena.org.uk>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 15:10:23 +0100
Message-ID: <87mrq59v00.fsf@bootlin.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-Last-TLS-Session-Version: TLSv1.3

On 16/12/2026 at 13:49:38 GMT, Mark Brown <broonie@kernel.org> wrote:

> On Wed, Dec 16, 2026 at 02:46:30PM +0100, Miquel Raynal wrote:
>> On 14/12/2026 at 19:54:59 GMT, "Richard Weinberger" <richard@nod.at> wrote:
>
>> > Adding Miquel.
>
>> I didn't know about those 'next-utils', thanks Richard for updating them.
>
> That's all very new, historically this just all lived on Stephen's
> machine - there's not a direct mapping between trees and MAINTAINERS
> entries so -next has maintained a separate list since forever.

Makes sense.
