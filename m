Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263686;
	b=dIG6+wfh/9r4bw7Zr2qrqwWyP5hric6s1IQaybY2MHmSGNFLgBPVDp4QY0d6+c+jNNs5
	 Ea9IdNASYCKBNM1CS+AfZmqa6/n5rDI9kD0gRUuVDUvcte40amxvaBXsM8EnkiEjEO5vK
	 pUpriHtj8Yn52ImjykAoYVnqgAXFgSaH6sMtiJVc5YBOn+qIgJpB4M8yc1ZaQU1Ezc2qI
	 ErziFfFf4gLb+myn0ntaaQz2Ne+O01xQWnqHmu3OQJ1Q+0o/C1uN3x+AkfHOMKXFWa1Ww
	 IW4HyBKegGffeC7SEXgGEEljSRxofxASjUsVmXc27RQmIPvFvQ+wVPhcl98HJhKoaQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263686;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=S5xihTHD7ZpRbFJVXHDMZDvUTG2sSlOXcFZK1QPMzhA=;
	b=sX5+B4mA6y/YvCybJVtSFrDtTuG4iYVZb/oGCTDYUrWfIbfk6TsQZKbeJj8G+GTHb6Vg
	 d9b8wlwKIAAQAfcfcAj7kohA2H0ZKljyRzYFvPc1KZSAHUiVv26YxaV4dBut9WsRKkzge
	 KtqwaBlZH1eCstOrWw/wlKErSndAVtolLgwoM4bXBUwlmbiMH59fpy9g59Au+BiwNoDLw
	 Xzhy6u17FqGHC+0svoI1cco3gS72Rkc7XPREUltRcgiiaGpFH6D0Zz4UEPntKJTGT8CEs
	 YzrtThKmjVHgILDWt5yX9qvse1FR8mKnlCbevGM1JyQzJfI9jmagd7mg8NMbH3EwQvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kpY5ukna;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C5DE606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:54:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C5DE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kpY5ukna
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=S5xihTHD7ZpRbFJVXHDMZDvUTG2sSlOXcFZK1QPMzhA=; b=kpY5uknaPYz9gCD8m8EpUA6Arm
	6NmWw7i491gis6XHDHWi981cqnw/SUxFNuY1RNzDrNZycoazQa+0UYRftRYnvpHOob19D04r32tAb
	pm1/Zm+zzPuraRLwTryDWFSIbpUpZA9URXDh6DTU26y6ptN6wWxNR+5vpRtSftBnh1tJkoGUOZ4CK
	pFIeKKzwQEwO9zitfHgSyyUQFn5T4SUNsGvFxS/Pjp1CtUH4p1Z5/qGEBWL+FNFDOmJ4dUIbAMSte
	8diDFwKvRAQ2a7xrIKH24lw4ox8K5I8GzvlLKpOnqXxjhurcmsDSWOwI/zCKuYJ8mlbZ2dIkD40Fu
	bvJ6LKTg==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8Nx-000000087Lw-1yBx;
	Mon, 14 Dec 2026 15:54:45 +0000
Date: Mon, 14 Dec 2026 10:54:44 -0500
From: "Liam R. Howlett" <liam@infradead.org>
To: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	maple-tree@lists.infradead.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: maple_tree: mas_prev_setup()/mas_find_rev_setup() can return a
 node pointer as the entry
Message-ID: <2x4h5bpxidvfn7nxnq76vi53xejliwx2mpqksao32i3b4wgylb@qwibrr4vu5bh>
References: <20261212150825.178168-1-malhyuk97@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212150825.178168-1-malhyuk97@gmail.com>

On 26/12/13 12:08AM, JongHyuk Kim(MalHyuk) wrote:
> Hi Liam,

Hello.

Please update your mailing address for me as I am no longer at Oracle.

> 
> While looking at the reverse-iterator side of e8a71f284ba7 ("maple_tree:
> fix rcu reader NULL dereference after the tree is emptied"), I think the
> setup functions have a related issue that the series did not touch.
> 
> In mas_prev_setup() and mas_find_rev_setup() the walk is done once and
> then the root is read a second time to produce the entry:
...

Yes, I am aware and have a fix that I've tested as part of a larger
series.  I will add you as the reporter and will Cc you on the patch.

Thanks,
Liam
