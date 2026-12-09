Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822561;
	b=1/RlnUFSjiOAuf/Iqx+V49YyP3DFLpRSao41tJtU2FCBKfWM3ydIqdWsIrc0RHDWaH69
	 P0dPeYfNF5AGyN5F6Ez9Fq0urj2qfzKjMpkQA6qAWsQA5zPHyrdHN6D5meuk35hxHthpP
	 drsT7XUiVe6GNMLSPPlHQbq4X1Ntg/FmFLhfgtDtKX0MYbgFT5FmL0NdAjaQKLg/cU/wW
	 EmeiyAZHhr8EdkM3GDYUydm8aVDsiG+KnrWIORM/9rllwhBWJ9Ac1IXJWv7hmUAD8/dxs
	 HHx83mN5R7TdMBE93VIRWQQjKjckxoqNlQXFvs/04vcwu7Gdby3cXcN0HECd3QutJ2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822561;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=4IcntPpBb6oZYcZN6gD5cJmfr5ALaZ0ilRncc6EEqlQ=;
	b=uX3YRUmqqjtst/Tiu2bGK1dwFjZTVv26MmqblxXfgwBXYy123FWlz9QmUEddhlT2iGVh
	 8IH7VdXXGdiwVJI+eO0QBEckbF0C8GSzZift/FQmmQGLcPCgQuB/iWQXEnZCyoWA8qEnM
	 h3tkx6+zyeqvwIM7sXWmQatZFXkf5dSoqiU7Hkz5Ub1JNyfE1LYT606vwp6GarjG9uH4/
	 poBqrqPWRKlA2I1WgnbQ3feHRotK7m+VstDtmmnHX0s0R9z7llDM0aaqon0TwDZ94XVE5
	 qM9lxbDmuWMFPfAVhol0Vk6QVm7N9pOhFR4B7pXsWEkyv58Qdpk3WPTIPoJ/uMmueOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=h9ZmvSFd;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCC8F606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:22:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCC8F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=h9ZmvSFd
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id E88F93F8B2
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:22:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1796822557;
	bh=4IcntPpBb6oZYcZN6gD5cJmfr5ALaZ0ilRncc6EEqlQ=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:In-Reply-To;
	b=h9ZmvSFdsdzaJsNAgZG4eTsWANCkrIGtQTxW3I1Y5t2FZYJBqVI3lKA96UKTAqprO
	 FGiAGswFHFF2/ORbZ+1A257M9dF81f74wX9ozN6orUzNOC2iWoF2Yjod9QiUvrkva5
	 jW1zwQpTVziOAHWxtgjEv0+gmkvhM/huOBZS/lKJZE14y7fVbfkBdhpHWwz9IEzCBV
	 nCDP4Slr6qR3XHvCg+khyt/WHezfU0e52jmjrf6XigJYCNn41y0jnu8jL3HQ2Zon6f
	 Y3SaZt+bxjJdhEGEvHpbMyBU3i/Fe3sr+Dhs87PelHaEQbNNKzu19kZkBmcgTB2Mcl
	 t+ccQnz3Ibxq8ZeiNu7MzKSfnoT3V7w3sB7nheCVuld2YkUlXhMBbK4FhASo+3izYH
	 hKFNSTHPY0siIs7+2QavW+nw314LD8mvP/LhQD05DH0v8Ec7lDaB1q0CsqFLiHYy0i
	 cbglN+g6Eou9qqqX0HM7jpgv7UQ3CaAH5HrjQz1GCw9ZNnp/IPeipNZpXSz0/rNdu+
	 EOypgQRrKbi5/u+ZedY+plJ9KwztzUaVPQ01cuAzIRowlqOrtUefs+oso9poiLHWwi
	 EU4oRqGx/8De0bdltxnDGxn2cRwH2zPP3NwARSkVur0FXmMWMWD1nP3yKPGTe+MRmj
	 O1WPDV5OI7ORQdA3CFSOVi+4=
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-49953abe51fso7636905e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:22:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822557; x=1797427357;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4IcntPpBb6oZYcZN6gD5cJmfr5ALaZ0ilRncc6EEqlQ=;
        b=TrZ3wOOe6KTgPjrxzJiWZfBEFa/06NY0F1wgnByKusSiOHJCm4ojzNl4yx+hlosZCp
         iI5s3fikZG4yP6c6hC7ewIYG3xSVGzSaluWhSqZ9umotTUIcQ0xpjnRCsi6Iu0optbok
         GiaJpc5unuHx4tkoqu8ryIa4irIGel8Y2brZ0gBsnaID3Gk8dDWDqu1QHA27Fuaz9ITW
         wS71C3W//C6zFbXw0f3vTQ1F0hiaZ9nLjMa/1xCmaVoCLp2j2KBiQ45W+ddTmbuy6tWD
         ajaX4FOVXyqnewvXUJQVzwQ/NcoI3QAJUoQXtmUGzQOfP4cj5asqinrbs0KwEstMA0C0
         tyVA==
X-Forwarded-Encrypted: i=1; AL+hErEL1HSSjGR1d0Qr1m8WrAC0pEQMWuLdMRHXrPWS8MfV2piW74nn5d3WXi98KHmp2eJOgs+9O832s6mzqF8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/kSnFfWA6wxevH7hgkHA6OJwzEPAE/LjCuo19KrcR9C7eUv96t
	9E6WbSgmUo1Y8gZS8AxVnd8Er6Ct+z4OVQ89odI45ymKGfqI+AOAj52WtKngWXjQxYNhCUmm6nw
	DUQ1rpicrg1Z6EJt/0n9mRpk4qTCKg+9cAAfzv0BDkVOlQfoQb1IH7wt8BmWWU430/y+nI2O8pu
	y+Iasfjw==
X-Gm-Gg: AZFdTZeI7DIp2WkHYCp+OLdUqeWCegiCqsCdmADlc7kyAj+0Ht/inj7iIs6+Y9z7DAc
	vLEHz49SqkwgRMxcTdujmNAGZahikfntzDCiTZyX56hOUWG8mhIx06VN74EYQVl8BXSRXeluQ8D
	lSrY/k8me3KgTssidxdDpgUecNmKLCUa/QSSCzSF5N88CHyxPOdeFVqfSSc0UOG037R6WLIWdQS
	O8ThRMsIzQaGvDjrJnVWoRhE/fZa/PCtuGQYEyJL1e9uGUwounO8jKvLt7aC8iE4s6VgVTxSMWA
	N4EWzuBReKpnprm9ZbKZZIokzaspNabE5SOA5VpEFGPDVt6UGoBvb77f3x9jrN8WeQxq1otripo
	PHPiAl8eyi5OQFLUZsN5ozrK3KWKgaLnEDJQz3MKdnmN6uHsSblEzXoE=
X-Received: by 2002:a05:600c:6708:b0:4a1:992f:d0e7 with SMTP id 5b1f17b1804b1-4bc0ed1e19cmr53461545e9.16.1796822557455;
        Wed, 09 Dec 2026 05:22:37 -0800 (PST)
X-Received: by 2002:a05:600c:6708:b0:4a1:992f:d0e7 with SMTP id 5b1f17b1804b1-4bc0ed1e19cmr53461185e9.16.1796822557086;
        Wed, 09 Dec 2026 05:22:37 -0800 (PST)
Received: from px13 ([2a06:5902:822:4600:2d7c:fdf2:7e43:57c7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11dad07bsm31097725e9.13.2026.12.09.05.22.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:22:35 -0800 (PST)
Date: Wed, 9 Dec 2026 13:22:33 +0000
From: Chris Bainbridge <chris.bainbridge@canonical.com>
To: Efe ata =?utf-8?Q?G=C3=BCl?= <efeataguljob@gmail.com>
Cc: rppt@kernel.org, pasha.tatashin@soleen.com, jasonmiu@google.com, 
	pratyush@kernel.org, graf@amazon.com, ran.xiaokai@zte.com.cn, 
	regressions@lists.linux.dev, linux-kernel@vger.kernel.org, kexec@lists.infradead.org, 
	linux-mm@kvack.org
Subject: Re: [BUG] KHO handover hangs when memmap reserves PMEM
Message-ID: <axlVlmQklrx8Tw2V@px13>
References: <CAN6aPnzv5aWtwwczjnOYEGuoCXLkZ1y89Pz9Saqh5bbowz=iGg@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAN6aPnzv5aWtwwczjnOYEGuoCXLkZ1y89Pz9Saqh5bbowz=iGg@mail.gmail.com>

On Tue, Dec 08, 2026 at 11:10:30PM +0300, Efe ata Gül wrote:
> Hi Chris,
> 
> I saw that Ubuntu 26.10 disabled KHO by default as a workaround.
> Has the upstream handover hang with memmap= been fixed, or is anyone
> working on it? I'd like to check whether it still occurs on current
> mainline.

I haven't heard anything about it since this thread back in October. If
you've read the thread then you know as much as I do. For the purposes
of Ubuntu mini ISO, the workaround was sufficient.
