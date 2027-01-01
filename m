Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798782968;
	b=zZd5nhDk2Gu240GMKWXmeeoPsngY5NtYLuBKXfBM+UL3XdOSR+1ADWawhQ10dv+j7X0O
	 Se2iAjOr0+Cfxb5f2WduOT4RO+SRCXBzKJ08B+WthPn0ktoQGVxh9AyflMb1gK118r9uR
	 0M/1eSZEVx3YFeoTA5nQiCE24dzsZDaczs/sUJTul6eNMvcG/Gda84++ax+bqlWyHY2la
	 Lb8S8OvDTHca6HwmCY1xWBMWOFaxxUmi2mXNUMNGjAj6ohCx3JJoiEGksOXKjK95tEd8e
	 y5Xwxehcz0EPIB8SLOA4YLDc6pqtcPrc6RrY8UYbOS5IDp6KlGMehLOO4PEvOfRuy7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798782968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=aFBE7sbIbLvw/gD6VN1HTd7IkI57DewpDEdgKM0hpG4=;
	b=5G1mvu4nBl7HnT5hQt+ygYQBK2ahil0O7qFkPiUwXkO4I3U21C2PNmUItVqAemmvtnns
	 0pfnzMofd1NEI4nkSDjhSnPZj1F0rBCAqu8bW9jYpeuinUXgNE8o2JyuFG+w2oTKkyNti
	 PdJJ+5KYwOfQb/pfbrw/b/cN3pkOjrF38D3ftqWjSva8d4kTrPaJmslp0Kf/KAXqSz2wV
	 12y3RSUz0Z45Xf7BPJNvQ8bbk3Pm6xS2yIX2g5O+WzwpcnOpQFDAtF++Lb/lQA2xS/oEZ
	 IgkqCkv1a/BIqRAklpYwiajAzVmbCOiachvxKRzHwRXVutcngxoqmpujMHnweXFm84Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rAAnRY1k;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C59B606A68B
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 05:56:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C59B606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rAAnRY1k
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso60294485e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 21:56:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798782966; x=1799387766; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=aFBE7sbIbLvw/gD6VN1HTd7IkI57DewpDEdgKM0hpG4=;
        b=rAAnRY1k77/WIEIXny665+9J67HeyiJRzqQLLu3vCZHRAinISSXNX2/xS3kTSIiV9W
         yJkCSekWf/GPfNRtmafwBMP36mUeRM7GgRUDzn6IGDgkRurGP6qp2goqgcULO1V5eBax
         bRNvM0SyLlsX2PqkplcmLebnKC7kgAtgQu1Nk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798782966; x=1799387766;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aFBE7sbIbLvw/gD6VN1HTd7IkI57DewpDEdgKM0hpG4=;
        b=av9zbfdSAL922qy8qVsaEWRAqfp+1K9ekVuWc6qT6ArA2cXPhh+8EGezo94jvVkzbL
         KqadqzYzz4htFvWk8j3TA1WFKeGj+1s1I5Mqr5ZktfXIJ00+EcmtFbB8+uTZbGc+phI/
         GUP3I7t75Ju46U/3Tbw5EIr9SLIvYoufSFuMoi7owGgSFFizl4LOsABL7wQ6dB0FFtfx
         UogqX1Yb6+Fzdr8pQHAtZFT1rkUvBkGwV4OAwTsxcmMFbll0oL8Oc/6w+tC13YnzYM3T
         KuzSMp7xA+PnbBJxLkG/pgnFN/8K2/Yvr+FuHOjqaIR3Gk5PKN7/OZ6fpjC64T9Qqf1K
         xxDw==
X-Forwarded-Encrypted: i=1; AL+hErEtYQnE8YkWZmo+rAi2cqnSXdbVW2AToGe6a8QjhJciFeoL7b9cduJRLxJjlj0m3b2M7cz6JntpoPkDlwA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzA/qInLsqId/nhiyW/Twl+GG1SC4bnr4a3/OF5FpZHNkbzhaS
	0rKfJIqQKW8V4doQejG/wpGosrdlDAu9iBrqaZwcBHdUyT3ri1z9ZP6EHYGn2v0Z67w=
X-Gm-Gg: AZFdTZefbdPXBe75Tfo2SMOTkTX8qdWumza678j7i/YJVY1XdbwwtaGwqRPFt8vaRb9
	FCOySzefImVrmHnsfIJLW7FD/1rE3rxKQjbprhWJMOTZWkcmTOr6UxXPx9iD7Vc83PWgeVL3EPq
	5Y3nFtBYHgi7KT8JwuX6RKX5tGVDX5v95JMk9FVDibORyrf9mCFj3xJyTKu3dv2STKUUWOWh0Gc
	IwWt1pgHw7Ch7cx2AWzlN3DZORsdPdeJaANMYFCtSRmyKMPCtmyE62uQo0j2Cup8XNrROnfclDm
	j9K1WaFYm0sqJI6aeu7nsH65r0xKHTyJUgU6N6sYTlq1fx+vvNlDIX/931ux2txXb6oQpOoxXGE
	fKcmMWmJbmntJKIu9d91YbHpUCZpRXFJ/sAD5CczHQPqIvFJlkwGVe0yQ9FQgTVUZji09GAm6qE
	RZ7X6Q08lBD/hS7bM4PBSIup5DhW9QoBE5IuUWYazgyCYfr9TATPdD1j432NgUzWdOqZV6LjwjY
	7c0Y1c0jYi+mwmYIwemRtJpawhQcJm+AevOjbZyJWu+IkO8qQZgy5bNlGnCAA+r+8FVOU7tuB5S
	CDSL3NLEA56oYkKm+Qy9y9vumLxpshQlyELnrQ7cafhf/HJLXxrQ2+bGXCTcUP8myWWYL+jTPIV
	o7cE6X37e6x3hXBc2/DFAhyA/s24+cq3FcM4YhhCkbyb44cUpWO0fcaMpOK9pRBbSCujNUng2l5
	+wPWCQOOkSX1BtFE0uYzHmUcu1mvSEujyzEr9NiZKTGbJ/P4Z1jtQcas+Vef33zmoLHFj0XNHcM
	r0RDALfvfE=
X-Received: by 2002:a05:600c:8b74:b0:4bd:be32:98a2 with SMTP id 5b1f17b1804b1-4bdcf8924f0mr476461475e9.11.1798782966627;
        Thu, 31 Dec 2026 21:56:06 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda37132a1sm736501655e9.2.2026.12.31.21.55.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 21:56:06 -0800 (PST)
Date: Fri, 1 Jan 2027 05:55:54 +0000
From: Chris Down <chris@chrisdown.name>
To: Mukesh Pilaniya <mpilaniy@redhat.com>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, x86@kernel.org,
	liveupdate@lists.linux.dev, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/8] kho: expose handover status in sysfs
Message-ID: <azc_6tdYxOyTBCbz@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
 <b8f31add18c9bab438f4f74f848b2fdcfb007fda.1798561164.git.chris@chrisdown.name>
 <6b646775-df2f-47ec-88cf-3531236fb8cb@redhat.com>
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
In-Reply-To: <6b646775-df2f-47ec-88cf-3531236fb8cb@redhat.com>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Mukesh,

Mukesh Pilaniya writes:
>__malformed__, so a truncated reg or a kexec from an older kernel that
>used linux,kho-scratch leaves the handover silently as none

Agreed on the malformed case, I'll fix that in v5. A kexec from v7.3 should
already read "failed" with v4 though, since it does pass linux,kho-fdt, no?

(I also just replied to Pasha about this in some more detail.)

Thanks for reviewing the series, and happy new year!

Chris
