Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.202.70.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796007607;
	b=0lSqA541iuJa5Efen90vIquQtRVgl1ymHKw8yMansTSXugIUVWbYhuJeuaAyZduqOqOY
	 G/455IgExRZS/OvXnLUvqqQYjv5fyRtDEODxtdiu1sNdfZQJIUCE/clLrD/PmD7lhBZph
	 8lReLlLRXjfBs6LhMl1ydXYkjc5DKhwsrtOJP13K7qwpUJUqortiF1alHFRkqv9fFGLJF
	 bZOYFwiP1ZHxk5jZe9+y6vFryB/ZXJQoz8wa8s5MokszFDO1uAVgvBj8DCKeZ3OohWIbt
	 eDDxVnbFzQq0XOszGr8cdjT+8xjn52RLgDiy3a8YLvHICibRwRdgoXsVmQaPYC2g5Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796007607;
	h=DMARC-Filter:Received:Received:Received:Date:X-MD-Sfrom:X-MD-SrcIP:
	 From:To:Subject:Message-ID:Mail-Followup-To:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:User-Agent:X-Originating-IP:
	 X-ClientProxiedBy:DKIM-Signature;
	bh=/hdzc04HJiN01/oMmFl2Zhlis46k05+178yAr0v9OXE=;
	b=r9T8UvXHiioovnxOa/Usi2xRi3h+aUgT9QYKzZcHZSyEcD/BLcEI4vdn9eTmBJ4WAunD
	 n2hxobUMI/TsVUq37cBGM6jfcABHy49k44w6fMyovqiT4pScnNt5NdSLoQuTsQhMRUW3u
	 JBNJvbkiwkZHtrvaRGwoW6Pj+xOogzG2pzwKKyi3oYn+bifz4AIKj+H+FGpRyw3v5YDSJ
	 +qNnACSI1NaxMP4VVumEEj4FXpyiUZ2oWxgJMfErz6OpDUYSgc5dj42hocqcQp421WoQo
	 npRfbcjf6xZ4xwCc31DRxxSkVgu1yHsPHy3aJ51sSa6bm9onjNVI2NCtWa7DLZXrfDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=didiglobal.com;
	spf=pass smtp.mailfrom=didiglobal.com;
	dkim=pass header.d=didiglobal.com header.i=@didiglobal.com header.a=rsa-sha256 header.s=2026 header.b=oOtpdtEy;
	arc=none smtp.remote-ip=111.202.70.125
Received: from mx10.didiglobal.com (mx10.didiglobal.com [111.202.70.125])
	by smtp.subspace.kernel.org (Postfix) with SMTP id 491D5606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:00:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 491D5606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=didiglobal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=didiglobal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=didiglobal.com header.i=@didiglobal.com header.a=rsa-sha256 header.s=2026 header.b=oOtpdtEy
Received: from mail.didiglobal.com (unknown [10.79.71.37])
	by mx10.didiglobal.com (MailData Gateway V2.8.8) with ESMTPS id CC26218A085B80;
	Mon, 30 Nov 2026 10:59:48 +0800 (CST)
Received: from BJ01-ACTMBX-04.didichuxing.com (10.79.64.12) by
 BJ03-ACTMBX-01.didichuxing.com (10.79.71.37) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.45; Mon, 30 Nov 2026 10:59:48 +0800
Received: from didi-ThinkCentre-M920t-N000 (10.79.64.102) by
 BJ01-ACTMBX-04.didichuxing.com (10.79.64.12) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.45; Mon, 30 Nov 2026 10:59:48 +0800
Date: Mon, 30 Nov 2026 10:59:38 +0800
X-MD-Sfrom: jinkehan@didiglobal.com
X-MD-SrcIP: 10.79.71.37
From: Jinke Han <jinkehan@didiglobal.com>
To: <linux-kernel@vger.kernel.org>, <mhiramat@redhat.com>,
	<dave.hansen@linux.intel.com>, <tglx@kernel.org>, <mingo@redhat.com>,
	<bp@alien8.de>, <x86@kernel.org>, <hpa@zytor.com>, <peterz@infradead.org>,
	<nik.borisov@suse.com>, <jinkehan@didiglobal.com>, <rppt@kernel.org>
Subject: Re: [PATCH v2] x86/kprobes: Fix boundary check in
 insn_jump_into_range()
Message-ID: <20261130025938.GA8258@didi-ThinkCentre-M920t-N000>
Mail-Followup-To: linux-kernel@vger.kernel.org, mhiramat@redhat.com,
	dave.hansen@linux.intel.com, tglx@kernel.org, mingo@redhat.com,
	bp@alien8.de, x86@kernel.org, hpa@zytor.com, peterz@infradead.org,
	nik.borisov@suse.com, rppt@kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20261120055423.GA15683@didi-ThinkCentre-M920t-N000>
User-Agent: Mutt/1.9.4 (2018-02-28)
X-ClientProxiedBy: BJ02-PUBMBX-01.didichuxing.com (10.79.65.22) To
 BJ01-ACTMBX-04.didichuxing.com (10.79.64.12)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=didiglobal.com;
	s=2026; t=1796007592;
	bh=/hdzc04HJiN01/oMmFl2Zhlis46k05+178yAr0v9OXE=;
	h=Date:From:To:Subject:Message-ID:Content-Type;
	b=oOtpdtEyz+oqbUrqbbUGrTimwRGwwlHSn7GG5rTJJ4GSSe+V3SZsIVclPmDOhcdSW
	 JILSgDlUvzpfFC3ORgCBFzkba5nxbO4yA1VLx6vP+NNaMwViiQuJvjjRu0LfasCG8P
	 pQuf2gZv8sgIITR0gjptuWzozDceWaxrNXz66Epw=

Hi Masami and Dave,

Gentle ping on this patch. It has been about 10 days since v2 was
posted, and I have not seen any review comments yet.

Do you have any comments or suggestions for corrections?

Thanks,
Jinke
