Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795979435;
	b=KabEmXi2DZHpSwvzO/Q9X5nx7U3ktCbWDDskXEFlPjzCWPS7PIx64xQ6cDYtkg9rRhak
	 PT5tSEtQ6EHdNBNzr0dPvMCmVWET97a7WcM96G1kC6zLiYjlL6Pxm53LyphWW8pm0h9BZ
	 Gspi4wTzYCHDGtuA3K53j6ocWih3JAEMqcC7Rze3+meAJjCeut8c3wWXLwyOl8t3GC66k
	 S8OFP94+4579gpMnUAylMfl9vkxciiw5/ADhz0zvK478j50zoglp7r0zM+7p/K+DEJZ/W
	 5YXaGGl1gTUIkD0OT0FqG6KPBG8b+mHvlhh4HVqMUpwp/xi5F0cP0KS6f/iYDl57Gsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795979435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=12HSyjQ8kNgnDOmnzWuJEapznmWz9W4u27+aWOGucIs=;
	b=pZMSHGnl3P/UnhuefkFIKHyu0kPfeBAYv6+K9TWCD0c2JzdDWU+FZH3OPIZhxyLbw610
	 CZ29B4PsSjSeRmzfJakCA3uurf33rFn6AKbpfICY0G0BZq1KU+D4hEFRRK8iHeMQ3HliG
	 Au7h4e9VoMhcbnAKv7kZkRjv/pB2GMsjGUJBlhSFMgaCI+wpR3IyTZfGlNKX/STd9pFcb
	 HxhR5B8vsoHwrLvykZZM2MQdF3+p2VWBRDGOuuchq+qRlC/GJElpj7BBnvmcnvt1TF6ea
	 sCv6vbvbQvxMQaEUQFjBD8zr5/W6EiGcsXdASTgqQBhtgFV/dWVDqj4yTvMbIwWdCVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qlkvdOLC;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2706B606A339
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 19:10:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2706B606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qlkvdOLC
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-9496473b511so1163748185a.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 11:10:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795979434; x=1796584234; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=12HSyjQ8kNgnDOmnzWuJEapznmWz9W4u27+aWOGucIs=;
        b=qlkvdOLC1PWuJ6KHZigVPF0mtMMzHwAAhqG89+jg/RRZtkKbZ6x9PDk2+UwWmvRElK
         CaziS740iNL8D4IlaHZJ0EsqQGbJG7QHdNf6XVJRmC9yDORnyrFCSxGFNxaCsdfKafWi
         LBygCbJpMbtNXM7TIYvu3OYilK2nRqieUdjXi2fbDfUC6O6IHNV1C5/O8ZvJ/8fht/n8
         HdDSCiKmdXB8X6rzhzZjCm6DJuPL2AGGltvJZCyeiFc3Sbjpg2xSlYTeNX+fm/0goOqJ
         UCyytGTkY369qplRFsQk9Dwj6yEd9dYJkgVloiMGOmW+oVdBIVlnvQjj09JzuMwZ0zBo
         kmyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795979434; x=1796584234;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=12HSyjQ8kNgnDOmnzWuJEapznmWz9W4u27+aWOGucIs=;
        b=hAgJLoHPhDT2T98xVMMyFXH4QR/itEXEpseyn14mg/q2SYnLm2nJTH2JPuIaN20Mku
         p+oqKCmKlbO6kXN0jwzjHMN7X/2r7hJwk3cJg3rDGWRT6EPf7kF4iUGek9vGyzTfkFAH
         XD53dBMCKiz2TAhY+3W2rOmgHSF0M1f6KwXmEFQmdARt52iUcsh8xDq6xZLjDvp0K73Y
         Dba+cuKh46cnJGoFXHpHhdCheURfg8heIO916WFb7WuwCHxNfgbKlWb9J490Fw4cgi+O
         Up47gtvTfFONqMsdFwKfrhRS87EbuCqSYNMt41VArrxpBcE0wFNNpbUkUfQ6Xwcy8IGO
         XBMA==
X-Forwarded-Encrypted: i=1; AL+hErGeKWiCbv9Zv35xdx8aKmvPUwudmRViOZCo76wUQh8/wFOKV9Dw3XAw/0ZDcmk6Et2hYwhkDobS0d8ym7w=@vger.kernel.org
X-Gm-Message-State: APuU4Z+U3cQnUuRMWdiWPR1hqkQmSOWcjs9flAmNaG7qfMmYQxBqmbGD
	s2JGSld1v+85MiiFwey65pX6eFKJ/zRqsvsgmzwcsztuZhqg+wDA7p07V2yaMA7dN6U=
X-Gm-Gg: AZFdTZdoQAsRQwoTzGjEm+i9R9HEW2sFpR24a1hkg9x1wWr6yf18zPrzV9g7FDVxaVn
	AAC1cLWFWWq/mD7+iDD4+Jw41E+gklt0FC1fKjadWwnkpHjLDzKtXrk0aYXAxK1uu2g3VJ617QI
	Gx3zecnQ5G4x66X5n39SiWBTnLnKoenvq4cmPKHI7uuuIDKFMUBjFLOBdwQVLSzx6d9DBH/wqzQ
	eMTSQ65GIo+DzSQ0Tivx6S8KhNtGfqJhtQTrJDJbJDWc3GfrPIh5XgTV/83eXjKYxOqphnl3h7E
	9SIgiLqs5w5McFbjSKnyXoVMZAIMVkHAXyafNIM0UDEgbMzWCNxu8FF6MYmJ7PK6QRpHGe14CmZ
	/5X819MCq1K/ckvU/P8H3UnGRlYkU5E+8+zSqMVqL5aFDhiF2STIbgaABh9AzGKHPn6CsdYC/u7
	bTc8DDBo9YHZwTT4k0lkW8uqHFOKz96NlzH7jKSKOAVApSVYw5aAESwgfw3Nodt4CioN6SUtYAd
	Wpae7xEol2+VUvTQuMPpHnw3u5Bup3db6fnhq7EJwUWOqoDYR28AVpTeBpJYUBHzHHIRhXzlWRT
	hF8Rv9LMbZ8wc39eEKjbLzz+az6OrQZgO5DPQ/lLUpoOtzTz5rYv2dcnuhNJmHhOy27w/8Ayhu1
	wIE45pYt8uhFABSL+eLb7xQ==
X-Received: by 2002:a05:620a:1727:b0:949:8109:67e7 with SMTP id af79cd13be357-949b3815a51mr5705896285a.36.1795979433953;
        Sun, 29 Nov 2026 11:10:33 -0800 (PST)
Received: from runnervm3lb7s.1twmjawpi4yejnswvcxnlxfa3a.cx.internal.cloudapp.net ([68.154.54.97])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb3c2abesm2349638685a.26.2026.11.29.11.10.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:10:33 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: Vaibhav Agarwal <vaibhav.sr@gmail.com>,
 Mark Greer <mgreer@animalcreek.com>, Johan Hovold <johan@kernel.org>,
 Alex Elder <elder@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: greybus-dev@lists.linaro.org, linux-staging@lists.linux.dev,
 linux-kernel@vger.kernel.org, TAKANO Mitsuhiro <takano32@gmail.com>
Subject: Re: [PATCH] staging: greybus: audio: bound sscanf() string widths to
 NAME_SIZE
Date: Sun, 29 Nov 2026 19:10:33 +0000
Message-Id: <179597943322.2192.3402077950481261767@gmail.com>
In-Reply-To:
 <20261128-b4-greybus-audio-sscanf-bounds-v1-1-0477ec86d253@gmail.com>
References:
 <20261128-b4-greybus-audio-sscanf-bounds-v1-1-0477ec86d253@gmail.com>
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

Hi all,

Sorry for the noise (and for the earlier HTML reply that bounced from the
lists). I missed Greg's policy on AI-assisted patches in drivers/staging/
without hardware testing, so I am withdrawing this patch.

Mitsuhiro
