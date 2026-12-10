Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869819;
	b=iAGkNnuseQ7OzJAtdMJEGEdxKojLUG/9CJlQIGlyTgX0298cVcNXYkXX9QWXeCKm4UYu
	 PJQtMqpsMR+fFz+CmuQonAxE7EN3sEjLzVK2XsIzqLKrkB4jT+iVo+vsYSm3hEEbltmPY
	 1Xb85EUOj373pP7FeaMpiVr46V1pM2ipD4kdVVs2ZDcTk1YV4h7dTmK5Akt0PByiwJVby
	 rrPcnid+EaQyMsOsVMZR6nwqNceOhoJuqx4nMlPWBVmXwnAcpxPFGVOWPK8NvVKVR6o2e
	 qDyrSMKyns3HJBoBFAAd2Co7P1wpFIKdHdgDLW1vhs1gcMejAHqMJTAeepyhbdf4gJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=1HqlrhnNc97sJExdqXtUDLchUf6v+7A67170hNIG/uU=;
	b=nLL1D0vYQLPF3qIqDGCbN/Han1CngGyoGkrKn4Dqhpp6eJzxqS3wuOgljj5gqG4Jtm3k
	 sD3MsYHEf7co1vFr/3DAzOMzet2eXKIxgE+4EG5tzzlZui7BjwlYv1rdHHXsq5RlOZMK8
	 woOXoSXBR8Ip+L8I7BHnY9aj3NF7Tpppss3nyKwDfie7OE1mxzDGQYmzxdqRlDon//w0C
	 SDKWXAiO0ERnliLVDWTjQV7eh94mzObCdUiBidxTBRsrEK+efvUV1sYgRfTpBRhEh4gsC
	 SU/TNdctN5RqI4Pu+BI8DsTL3WIXVAFXon12hH45gwnwaOyTMYdpsvJDXwOIUDpX6SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="m72Krb/N";
	arc=none smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D919606A68A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:30:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D919606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=m72Krb/N
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67db23d8892so1607222d50.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 18:30:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796869818; x=1797474618; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1HqlrhnNc97sJExdqXtUDLchUf6v+7A67170hNIG/uU=;
        b=m72Krb/Nz+IrT+qDTSH4ecQQMTRk+0TPkcOMCNwSfy3B8n8zX6/VKbEojN5pqWraRW
         A+Z1gG5xg8hatvUE4ujNg6Gnz3aBhrhZTZdGKCsUHAXosP94UKOyavMjR5bvLTjj9x1i
         D66cfUiTfbev7ks4DXmrDjdyz7uLn7KtwGcBc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869818; x=1797474618;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1HqlrhnNc97sJExdqXtUDLchUf6v+7A67170hNIG/uU=;
        b=25rXcLqTV0EnBHmV7woq8LyJDNH64vabpa4VqmPdWgrhMUFWVHUikyV/SuUbNZThlu
         68buD5MJnA8ogOhsrhRLS5YWIiECym88lKTvcoIE8Lwmf9/JGBI/yFZvGgWOt662dcdN
         bBxb5SrEFk7T9L1oAf5bZYYxcEoNcV0+/WwrBMFus6x6+UELLCO2I52Ywg7OZVS5EiJT
         y02eJA9F4i+bD4n8d4Nxo53Vuo4lPj5mVzIGFSH+VklHJ1M3vRwC+9WKUI7oOruGDBMz
         61YdpNzczSjVWTZ992SujoGpL6EDoj8FdYL2DS8nP+bxT5/I4CUSeIsgpG/2tYdeaXE4
         MLqw==
X-Forwarded-Encrypted: i=1; AL+hErHSf058ewhk3H8dWJb5t+w9owDZy1vHpLAcaSABoTJ7TR8xzECCKGXJBR6hyhfALPg2Sg7NCWasyhmxahE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Brxt3YOsuh1A5D/ATl6AP7TXz6CP/GxHuzMMtMP1FtM4oOGri
	YBOZv4CToEQu9I6v9hrgDgpl9adxRd7I6Dk0hWl1pF6KsBqQVRS7igyNq91chHprOPetopqRAKx
	+hVZtupcJ/5NMqaQ=
X-Gm-Gg: AZFdTZdK+4L9DhWZcWHXEnl+o3XdVYAmY+x/30IDZBwCukuMK0U7Yxag9Z1mrnw4gES
	XTtx3ZTToBPFL+43G7CtIVP8PmO4VzWtBHR5jtw/wv/iafx0m/CEJsIs3x5YJ+jyNesyROisg6h
	vqWj5jyMogyPexvY2lWLosM2rjL9OSHJEmZp40Tarnl4z2Tg6yM0oBuHMAczAwYRkC1CVH/P/uh
	CTr5psmU1tKP0zCUPhv6H54onqTXbGtC99eqpTX9hU/E1jRQi/KIMAdhNSTsOzZcAxZ6+zU2rOR
	f0c3u7xHoQVzCuBs1VPdw5GCPRsO7VAJDrMvWBxWdiqCeBJuy0oYGI3yqt8pcodcHQbq6QRBHiq
	nn0RcDhSZVm0gaVpC87m5nzCIgnfZnH111ed5m4XFfn/VhF8+NfqwER4dCt/S9TwSyy8i8zDKrT
	/wuysY4FFPd3FrNg7ZKHvMJgbxFYBlkzEXpOmVwJAP8/K2jfhoQf+C62OrUbNqo/7EXZx/VcQTI
	cXH1yfHHA5LlAwGVAaiye9MjNFuaRNZv34dFMUxd2MT0xGkj+oQqk1dWlofuqJjXzJbJknGCiRi
	7xTQB911m72K8HIprPYx5FlH8XFzF0Riehq1xB9r2pTlsN4yFufASURs0IFkrfu5FZXR8AhUAcZ
	Ar50KUoBiXlTVLrt8N1saLuGHa1wmDxu3GvKTBH2vmPHC3wdguromrjMLvcN47vaexeG7Z5qwzf
	2bp3PGdABseZscvHlLzc1S65IIw9T4spnUZO9+lGKRhpgEUAi+Iiz+aOnAeV1THlFEGaAL9yI6q
	LRazYQTTP6Fw5YE/HvG
X-Received: by 2002:a05:690e:1389:b0:67b:fe7e:3795 with SMTP id 956f58d0204a3-6802db4dc05mr2814688d50.74.1796869818244;
        Wed, 09 Dec 2026 18:30:18 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cac6d12sm2219575d50.4.2026.12.09.18.30.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:30:16 -0800 (PST)
Date: Wed, 09 Dec 2026 21:30:13 -0500
From: Chris Down <chris@chrisdown.name>
To: Mukesh Pilaniya <mpilaniy@redhat.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Andrew Morton <akpm@linux-foundation.org>, Baoquan He <baoquan.he@linux.dev>,
 Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <tatashin@kernel.org>,
 Pratyush Yadav <pratyush@kernel.org>, Nick Terrell <terrelln@fb.com>,
 David Sterba <dsterba@suse.com>, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, kexec@lists.infradead.org
Subject: Re: [PATCH 1/3] arm64: kexec_file: add EFI zboot image loader
In-Reply-To: <20261209-zboot-loader-v1-1-a2965470b6f1@redhat.com>
References: <20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com>
 <20261209-zboot-loader-v1-1-a2965470b6f1@redhat.com>
Message-ID: <axoOtfpOog4nFIkn@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Mukesh,

Thanks, I tested this and it works well.

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

Chris
