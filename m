Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506783;
	b=GP859935YP23/uOSV+8NK4W0Dyhrc1KlnL7eK2x6FkYCFTfPKQhyu9eOZdJpXk2eT5X9
	 Xxn94TItfGiSwcEMQ9pn16kXsoL0QPi+R8ril9DJsY+RgnHtXHhxsKhIUfyj0EtHl2F3i
	 xn8qOHs0+wpgqGSeE9vMSD9Sx95da6Me2MkqQw36hBQLqPJqhEpwV5y27ZXBVyF8N4DPN
	 vb0EVlOuGOGrMDTbnMJ69CbNaTSOMDC7MMsOP6ITTmjE9KbP++QqUS5L8CKj7oprlq8lA
	 pP+xqtZKuWmPr5Fbdy0meQVDqohWaaSY4K/6mPxZm1QnNwko10nB3e0gCvIKTkTYxiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506783;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=Vb7B5xSEv+MsxLtNmrVz8qQsdw/YpMJPKDy/TilzVYA=;
	b=16wO3Ue3JBBhyvyY+1t1n/KK/wg7NRCXrrWRFY66OLxjZ/Z49C8mbAEfXvxWons1oCR8
	 A50jgWXdAgMBaaKqaBvk7fbjt8NYpune6MFwz0rLMXULtjfpt2ox/RqLBvarenJH/LS3w
	 mMny4UwwodRgW7QYC6gZxqoYvKe2HnNGEHmTXNHXt7wQcjc/KVrrZkZ6YpXR4hK+/53sC
	 Dyak5QFegrGWiV/d6RpTkwsatd0r43Qc043Q8oHNmS4Ki+KTeYdDSbOh+ohZtvohljS4g
	 N6wFrugLIE/1+ZjR0QzNi74UsnGaYA1Wv7aGRn4tepMN/5VdNSk67wd+obQXXJ3+pvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=oR6w3Q0i;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ADE6606A338
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:26:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ADE6606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=oR6w3Q0i
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id D9BF24E419FF;
	Thu, 17 Dec 2026 11:26:21 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A9551604ED;
	Thu, 17 Dec 2026 11:26:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8B58F103C0B34;
	Thu, 17 Dec 2026 12:26:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797506781; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Vb7B5xSEv+MsxLtNmrVz8qQsdw/YpMJPKDy/TilzVYA=;
	b=oR6w3Q0i7xJxLrTHF4W1RZlfnA5fGNroTLZzK8HPC7XtUhd44QHH0elABTkL32WkAvajdt
	AzSExUbYgB7R+PZfA7Xd2i0Q1VAkqNM6qfjHCTebp+vpqh2RFpJ6ooNAbFYywkHP/HE1el
	vJ4nbJd7n2jV/5nH0yOR33wwtLf6rTLqja/8vfz9ktI1xtXzfTJqhnGJAGxdcupbpBv9mK
	CbQEmeapKruenA2IFBt3KiTKMM/6XsT7htwQAhj1xq4ruXpZBTsd/anfzu3zVy8V6K0B+Y
	mtvYg0mSNnFV1zKhM8VzbuN8mZVqLEoaIPAkMtzEswf+rOmUm0LaS8ztt2Un/A==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Fang Xieyan <fangxy@xiaopeng.com>
Cc: richard@nod.at, vigneshr@ti.com, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261217050823.22738-1-fangxy@xiaopeng.com>
References: <20261217050823.22738-1-fangxy@xiaopeng.com>
Subject: Re: [PATCH v2 0/2] mtd: rawnand: diskonchip: fix parts[]
 under-sizing
Message-Id: <179750677845.120437.10029863433241940431.b4-ty@bootlin.com>
Date: Thu, 17 Dec 2026 12:26:18 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

On Thu, 17 Dec 2026 13:08:21 +0800, Fang Xieyan wrote:
> Changes since v1:
> - Fix the subject quoted in the Fixes: trailer (Sashiko / Miquel feedback).
> - Add Link: tags referencing the v1 messages.
> - No code changes.
> 
> Both patches grow a struct mtd_partition[] stack array in the
> DiskOnChip G3 driver to match the number of entries its partscan
> helper can produce when show_firmware_partition is set.  With the
> parameter enabled the last entry scribbles past the caller's array;
> the default path is unaffected.
> 
> [...]

Applied to nand/next, thanks!

[1/2] mtd: rawnand: diskonchip: size inftl parts[] for the worst-case partition count
      commit: 374052651fb2fd9844770bf62f0fa8799d2406b7
[2/2] mtd: rawnand: diskonchip: size nftl parts[] for the worst-case partition count
      commit: ae6e911f8dbd3250f6a8eda47bb2a3b4c104e082

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

