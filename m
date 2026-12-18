Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573631;
	b=FSQRvghA/w9MBKMucrsOniDGEeZWNN1yCYjUpJIhk2Y27X8PdGDtWaJ9xBDww4qRPfZF
	 3e6UPCiDdg6Tbc0w2rJQLYMYcbY/Wj5qBNjdyGphil7JwwCgdIFp61H4zdQH+aNJCCTxi
	 trGcONYIQydBN7LCjOwKEmDa00gHnruDQUQhOeKWFi71jyclnxJ8eX1bpvqMMLhc57FN7
	 pj/Imo2ThOG/VlPc4fQjJA7h8KUbW254+fOL3cjdGZU8BB1XHsd/I5hB9SRp9pHCHZ/WM
	 axDMQeMcGUp4WheEC+lVxJxn0z18eYI7P21wXS1c+UAp3EzfbjGgMKgQ/urqX5orYqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=J4zSVJxnc6lX3PPCxziKynUG6lK7pRBLv8JuAHz8lxo=;
	b=YmH296Kk9vXk62wzcJUm9wlRw1jpoVszEZz98OU9SA89L8VD3Rbgl5H4PXzm9NDCNiZS
	 RZZlDUWVp0+CTWyo9hGYwyNDIBr/iiuyHpQ/pDWzotYeizTQbiBQHmFdrVf6qnOHusi3p
	 exSILha+hj1FUEZk7cuEj3cxgJRNfmlmRrtOzsT+jI5HGJGd7a55TrA+Z9rJz03apOy8i
	 kIZwuH5A6r0t9lcxvLZDDquFwfmnjl6tdLPTzCwIx/SRRdB4xC4pHbQzTAOTvc3UQPLUS
	 zLlsR8RaySRpqdsjG2UhbUVOZc9beH5+DqzzPemlD/QJjQrNCFbohLn4qEDokGLs8Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LIFH91Il;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5BAB606A32C
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:00:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5BAB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LIFH91Il
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f048bc09d7so45345ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:00:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797573630; x=1798178430; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J4zSVJxnc6lX3PPCxziKynUG6lK7pRBLv8JuAHz8lxo=;
        b=LIFH91IlybynLsPg7aoJ/9yGf/YorMWlDjsaUfMRxayMpombCy6e2+M6hLCHjs6/md
         +vUJ6Gj//AmDiaUyEdaV4D8D2ydikbcMPZ32OeyS3RhTSWC+uSzswAk1V9zz7VooSECE
         PBRxoUBkDPjDakIFyCbOefQMoKYNFtwFevwLmNOK13fm9Zbo4lYUgREKeSgEKrfNl8f9
         AsYh6Z6jho2UObrOBkSjcxtzAYjjqlnWTgww6+Wun43q0HbYyMzFekOF/j1gN+HVYLGI
         AfkTffPfJ9FDRYq7P/tZEfcEDdNpD7uyWFHiuAGdEk6wu/WwGixXBw/xks+oAPs6HLb7
         P84A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797573630; x=1798178430;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J4zSVJxnc6lX3PPCxziKynUG6lK7pRBLv8JuAHz8lxo=;
        b=r6tViJuLU6ApzE9pYBZiSPKtfqBep9t445x9sOPE4GqGU27tNUaXMWaxYoScT+kJg1
         Ld8d/eHItcSFGf4FR4SG2f5JnrU31Ixyd2DVmBX/qMpXs9ZV9EtHiimG5Co0nXI0yAvX
         lewgUwJK+s5RPrlKqdKFNEf5yj4dGinvce47smmEz7+NHRkOcaB8/k09Tdh0di9nfxhy
         e7C8Ofj0T2mHXDpuSk2qnK3WsLcnn/Gi5uyqD9tT/4Tj3KmZgaOKK1v7XaZqfYvvfRwS
         1AMujpEibhXWtQ2LK5b3EEPEw2diiQABQ1nCKlA6h3B+qihLz6HLZL0y26BaBt0S4661
         4S8A==
X-Gm-Message-State: AB4q+uHY82WkG8gjJyWc18vpIpH3B8vo4nm5B68Q5tXzrRD+PGEilAtT
	7zsgjvDrk9tDxsn2Rz6VL1i6unpT4qL+wQ1eaOizX+A5PsLP723/f7O+h56rFqTGfw==
X-Gm-Gg: AZFdTZd1pk1yprjqkE8mo/MupJ7Y8xKDbE6TqhNrZwr7LiL0ij15G7VWvieisagJ+IM
	KFAw79cS45eAEFhdWwO/fOTMmHhSQytjjE29C7sQOpl4/GYEmFCWSIiavtLITHQTjOYN32WvLNK
	y3VpPW6sobf9WorB0PllF6tOad1kmFKBeqrmpyKaTt8QEE9FPTA+w6kAovcIXc7UktvG7+lBCdF
	AR6Q0W3AdFWv0ZgofpTy78cTUa2n0AS5dwxdJSkgiPL15YxkK/lIo8+3ttUQMswiFcdz57L/W/a
	vEfaPdj8bbZzA9GoKXSWHrjitEC90w9NP8ekjiaHVELgZBV40Zm11b2CT1zu16QmAMhhxy6bFvf
	fO0vEYLAgXxy4QyqLVgiGLg8IrbkWZSzCi/LO1AKErq1+7tgJzlKTH15H17DEF2zfR5MwvczzIs
	MvrdnPnOyclGQBdOPB2yVDK8+FXT8EejXKbWlkoTJZ+V64FkylqzO8DRTNNz3zIAlqnVsra5drf
	fR5iIovk6puJwz/oQDeeD7lV8pxQqpReoKa1qe10PoAdTbhY7gn1joTf4u9SePmweypLXfWM0/Z
	wfBj2JAzQYlAYX6PvIQiGYCiZeQrjcTbndQTBFuYQJWMLHZMnlcYibHULvKcXYNphqnxklMNJNN
	vn97QbevAy7uJ
X-Received: by 2002:a17:903:120b:b0:2f1:b846:7bf with SMTP id d9443c01a7336-2f568a45fb5mr1679455ad.25.1797573629638;
        Thu, 17 Dec 2026 22:00:29 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a293cbsm86569635ad.16.2026.12.17.22.00.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:00:29 -0800 (PST)
Date: Fri, 18 Dec 2026 06:00:21 +0000
From: Pranjal Shrivastava <praan@google.com>
To: David Matlack <dmatlack@google.com>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org,
	liveupdate@lists.linux.dev, Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>, Alex Williamson <alex@shazbot.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Jacob Pan <jacob.pan@linux.microsoft.com>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Jordan Richards <jordanrichards@google.com>,
	Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>,
	Mike Rapoport <rppt@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Parav Pandit <parav@nvidia.com>,
	Pasha Tatashin <tatashin@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Samiullah Khawaja <skhawaja@google.com>,
	Shuah Khan <shuah@kernel.org>, Vipin Sharma <vipinsh@google.com>
Subject: Re: [PATCH v2 07/18] selftests/liveupdate: Support kernel modules in
 vmtest.sh
Message-ID: <ayTL9dJHjI2yjp4f@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-8-dmatlack@google.com>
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
In-Reply-To: <20261214182938.3188494-8-dmatlack@google.com>

On Mon, Dec 14, 2026 at 06:29:26PM +0000, David Matlack wrote:
> Add TEST_MODULES to vmtest.sh test definitions. vmtest.sh builds the
> modules in the Makefile's TEST_GEN_MODS_DIR against the test kernel,
> and places the listed modules at the root of both kernels' initrds,
> where the test binary can load them.
> 
> The modules are built with MO= so that their build output goes into the
> workspace rather than the source tree. The kernel's own modules are
> built too, since external modules need Module.symvers.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>

Reviewed-by: Pranjal Shrivastava <praan@google.com>

Thanks,
Praan
