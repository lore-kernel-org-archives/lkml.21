Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796208189;
	b=4APFCOtXecsoWLBEFurpgtf1iccrZJerbeaMWtY98kJe8tg8cKyBRc1xLjrgA0i4dnSy
	 NC3EkCL7k3p8AIns4pmLTA5xM3x/iOOAilgQihbi0D8zRvtFtRgljFhkinLL1mX6ez/wx
	 Sjf3uE0f14dLUCN+yXvJCy+IcrIxj/x+2jF+USzqpD0hL5ERehAmgUEoBajIa+u7xgIBG
	 8ggrB1n40Uc98uOoMB+TTqzsP5CaR7bT376RKyvModpcIbJ2eobqFkk71JvvNF4X7+rax
	 kFkYbJWz/yuFtOg3ghATZCWBwfr3rA05s65dWwN4gli/LVY+dcP3oFFdpLIur2jY4ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208189;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=XC3xKI8D/yTSz6CYERFKNf6wlJzJJaD2tFq1dJ7sARU=;
	b=ec9SIeQPvzsAy2KTCUJxaDFcY9Y26BspyFDptpPj1ovS5t1ZtgDZYwaUcunO0dCp3I9m
	 HuyNAQvtTPBcRKanz1PlZskM+WgFwEygO9EtQRzBQ7vYdUtykk65w0G4dRAliOmycXKZW
	 X9R+/r0FrS7PnD9IDuo1z2XuuDsJK63HWmJkSilM5lCuFg/jEpcVseSQ5HTRvp/S4jZpF
	 FHWfH9gIp3gzaq3OcaxnXrd+mlOiRmiJ484mv7yY4o+gejKX9wKV7oePYY+CmP0bQvSsG
	 YDQvSQrzTEHn8o5IPPAbrnJL8J9qE5xLutUQrA3/F5PeH5D8FZ34o+YMM3VTVR74olg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aWg9bTM5;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="EMPF/LUz";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8B1A606A33D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:43:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8B1A606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aWg9bTM5;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EMPF/LUz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796208187;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=XC3xKI8D/yTSz6CYERFKNf6wlJzJJaD2tFq1dJ7sARU=;
	b=aWg9bTM5OffTCcqI+L5j/dW0T+74RjJJcuVGXSqC1Vj1JQrZ977QX8UoqQNheWRhkstXcE
	N8L0mxkA8t4k64k4LW5YmEAKpupg3qRxj42kgCAmk2vPznI65qzEF6rHE2pRcxG8BVnHmv
	PsxDNF/+HEDbd0AYGE+8+8559wVmlDk=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-193-pTUbAwX2N0aW9KHdi_5vQg-1; Wed, 2 Dec 2026 10:43:06 +0000
X-MC-Unique: pTUbAwX2N0aW9KHdi_5vQg-1
X-Mimecast-MFC-AGG-ID: pTUbAwX2N0aW9KHdi_5vQg_1796208185
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-49090fde23aso7669798f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:43:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796208185; x=1796812985; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XC3xKI8D/yTSz6CYERFKNf6wlJzJJaD2tFq1dJ7sARU=;
        b=EMPF/LUzwXSkYnc7jNYM3rGaNYbv8DMbPLi9JiVNm4BP0X4e6i8P7MlapNz2/PjKPw
         4E7R662DbMEYw7+vV/GuCgY3m1rgs+TR85K73GAJRlEGaIiAcyhtgYPHHlIDa5JUjWAc
         uE/MSerFC04QtRl2Y63ZteegOVOXVc6wQvtoKJbE+yyOfloCHp6wFKDhmj9pKY/RHMoV
         AFV7jNkyNiA4y+p4/mdAjlJH6B0SMG579OisT0vwbZsyytlKm2uSqEa0ablMHgZ+sf1+
         m0apNBZY3nrhM5NQa77Gnc5b+Qan32oajBo2ufljEfGNQhoZWJruxV8abRWE5U59wquB
         IL7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796208185; x=1796812985;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XC3xKI8D/yTSz6CYERFKNf6wlJzJJaD2tFq1dJ7sARU=;
        b=OOcH7Ly5DJmo87jl0xlKWfCS0glO4x2CUY4/QjEzqz5Pj0fGuvrmfFWPc9yh5LQlwR
         Pbf9ey/4K2mLwl/hR1W290vD+/rqkVaBC13UjiHnJp5TY/GPH+szM22QUCMXM0QayzfE
         1fhmI8wm0iOBiRP58JW3go6vF/tbOTUgTTbQfA00NmbgnX0a77cGP9Ecke+RvqcweKw8
         WI/aXaaP20EBGOiHkHeJj1SQx/1p/gZihLFNC3fEBe6mDUl+nW1Ho5z1TnZLaGjyZ0PP
         kCk4qmUQrGWqoP4m6bL68aW7yr37A/gQC16wHkdF9QZoXFaAszj/a13r8/h6/lvEHTwT
         02jQ==
X-Forwarded-Encrypted: i=1; AL+hErGfZjmIooS2QCYMx1JNP8F7r1n0dOyp8keuTNI4TcIk2PszYiNYjJ2M/2bO7z3VMcKMoOAJ1QV5D8D57wM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8PJQVYyFPQZNNY3txaO6OrFr44WxoRU3fTyhKMVgadnYTEN9Tf
	ANVbBCuU+guANx7FJJoKHMQ50ztXgMuTADUCPLHjmOKf2hpa7P1MOhiChBWKfjLJKhO46BlnHMG
	UajhNuPFb+okbaKqUz2h39HjDfQedoMDnfrE6sSyoEmFBYMXLxvYRrhffvj4ZyLtdDQ==
X-Gm-Gg: AZFdTZfEOSc1oY/Rm6GYk3oZt5awHFyMe0/1xLxaJFlDDq5Q0Hs/zUGCn/w2TfuZ3gH
	haEZl/j3EcvzzploZt08lqfb66m0H7nuVL61PpmXuf5DY6HzAYCOlz6J/jPHnP60T02oMW5s1uW
	RS5I6s1I/P6D3xf8hjcjrRdG/8B+PmhdIvwcT8R41QiV/pRBKNDckQoCQnjSPYoUtxVpDwzpWiZ
	TcHtfz4J16TUQSKOlgVYTlsAID473tD8oy+y3KNSzKpH2S3M46M1lE1uZet7cNQTabGKtCpuuV9
	o44aJwZ3UP2/bvedDrTS/+w3kCGQ1mBG9RC0BdvKFELwnfm/FTUJES8V8tfWJfkeBwVNJJLy8Xg
	4EEPo3ZKWAoJivG4XiVYDtgQhFU1ltUEmRC65GGaZp9sqGr6FUMFOpYPYZ39pDkM2fWQ0Tlfkxa
	cDwsaDTkAHm0EzvUwUSYMXJTUeZA6VotQMRQ==
X-Received: by 2002:a05:6000:4617:b0:48e:2bdc:5e5e with SMTP id ffacd0b85a97d-4abb30b83aamr77039370f8f.29.1796208184833;
        Wed, 02 Dec 2026 02:43:04 -0800 (PST)
X-Received: by 2002:a05:6000:4617:b0:48e:2bdc:5e5e with SMTP id ffacd0b85a97d-4abb30b83aamr77039293f8f.29.1796208184267;
        Wed, 02 Dec 2026 02:43:04 -0800 (PST)
Received: from vschneid-thinkpadt14sgen2i.remote.csb (213-44-135-146.abo.bbox.fr. [213.44.135.146])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110c3csm73759572f8f.36.2026.12.02.02.43.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:43:03 -0800 (PST)
From: Valentin Schneider <vschneid@redhat.com>
To: Andy Lutomirski <luto@kernel.org>, Linux Kernel Mailing List
 <linux-kernel@vger.kernel.org>, linux-mm@kvack.org, the arch/x86
 maintainers <x86@kernel.org>
Cc: Thomas Gleixner <tglx@linutronix.de>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>, "Peter Zijlstra (Intel)"
 <peterz@infradead.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, Josh
 Poimboeuf <jpoimboe@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, Arnd
 Bergmann <arnd@arndb.de>, Frederic Weisbecker <frederic@kernel.org>, "Paul
 E. McKenney" <paulmck@kernel.org>, Jason Baron <jbaron@akamai.com>, Steven
 Rostedt <rostedt@goodmis.org>, Ard Biesheuvel <ardb@kernel.org>, Sami
 Tolvanen <samitolvanen@google.com>, "David S. Miller"
 <davem@davemloft.net>, Neeraj Upadhyay <neeraj.upadhyay@kernel.org>, Joel
 Fernandes <joelagnelf@nvidia.com>, Josh Triplett <josh@joshtriplett.org>,
 Boqun Feng <boqun.feng@gmail.com>, Uladzislau Rezki <urezki@gmail.com>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Mel Gorman
 <mgorman@suse.de>, Andrew Morton <akpm@linux-foundation.org>, Masahiro
 Yamada <masahiroy@kernel.org>, Han Shen <shenhan@google.com>, Rik van Riel
 <riel@surriel.com>, Jann Horn <jannh@google.com>, Dan Carpenter
 <dan.carpenter@linaro.org>, Oleg Nesterov <oleg@redhat.com>, Juri Lelli
 <juri.lelli@redhat.com>, Clark Williams <williams@redhat.com>, Tomas
 Glozar <tglozar@redhat.com>, Yair Podemsky <ypodemsk@redhat.com>, Marcelo
 Tosatti <mtosatti@redhat.com>, Daniel Wagner <dwagner@suse.de>, Petr
 Tesarik <ptesarik@suse.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, Dan
 Beimborn <Dan.Beimborn@qube-rt.com>, Pak Hung Vincent Chiu
 <pak-hung.chiu@qube-rt.com>
Subject: Re: [PATCH v10 00/10] x86: Quiesce text_poke() IPIs
In-Reply-To: <35f7bf0d-651a-4d90-b0af-b4daa53f1f8a@app.fastmail.com>
References: <20261127201221.434876-1-vschneid@redhat.com>
 <0ec10a62-c496-431c-a6e4-158b2c9a9a6b@app.fastmail.com>
 <xhsmhecc1ntib.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
 <35f7bf0d-651a-4d90-b0af-b4daa53f1f8a@app.fastmail.com>
Date: Wed, 02 Dec 2026 11:43:01 +0100
Message-ID: <xhsmh5wxcnetm.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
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

On 01/12/26 13:31, Andy Lutomirski wrote:
> On Tue, Dec 1, 2026, at 3:13 AM, Valentin Schneider wrote:
>
>>
>> Although now I would just not store anything and have a single,
>> always-run-at-entry catchup sequence (like the CR3 RMW).
>
> CR3 is slow.  Even SERIALIZE is probably pretty slow.
>

If we can get this enabled iff NOHZ_FULL is enabled & in use, then making
kernel entry a few times more expensive is fair game IMO.
