Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869822;
	b=OFOWLojQ25i+b9ZryCNZa0MS606P0ixrFAsAEqzELe/RvKMGamXLUcmm5SPh4fFTbcFH
	 E/eFt9Z3ujCS7fRC7WFVfE28aGXyFbEfdaFLV5Dzv1n271mqqa5vruHjOk2ov7p4HIw3x
	 Siruu7O1bu07xA13xq/Jp3WXgDfoZByUjQby5rxZTJP+5KyrvIgyPlaoJwXG/R9UlxkL3
	 1ZxFAFjjXGSQ7rRA79YAsqHkrB2p9SBhcRaKrxHA7PvbHd5ysFC5eZ/sLjvQgJiJBXzyg
	 L/RwL9bSyRGFJZJEdh6mE62X42E1EdBgEibt20xuUmDepNVGtuWdx0Uq8oCMomJ8IXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=SfTTBhiDulY1PdibQhzWvW+TKx6IzZPbOmUshvyPf2I=;
	b=oDl1xrgpR4oyO8TeEkNEHBfm8t0PyjMYsmmAmcwxiJrPlkIWi4dGmWLDg3eWQoJYP/Ix
	 NUmNJBReDVc8nkKbB9JoQsEBiQD3c3+VLQirQwzsK5li3xa1PSjom4VfqbjVrSlUCzXrF
	 FH5alu6WX8s16uD8A8E0gFeTXpv48tNJ+OQDaLeiFNg8108TJlYQDvMsR3M85h+uPdh8s
	 PkGAPilcPRdR1DecfA5klMVRjGL52DNvUb80aCJ3f2O4c3iiTW4ee3wm5SDsyhJ05Y+W2
	 R78vNyCMCdZme1gMQL5QWT/VHG9/eAwNjHn/bPGo5spSnXRMrLU8Ylq5Xa7I7BOMDAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=lM0LeHhR;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60824606A339
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:30:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60824606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=lM0LeHhR
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b4d86f5328so14660187b3.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 18:30:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796869821; x=1797474621; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SfTTBhiDulY1PdibQhzWvW+TKx6IzZPbOmUshvyPf2I=;
        b=lM0LeHhRtJBBU9yynEt8epks12XZPCIRzy28vem11JD1Cih4JMM8/pfwq/QsuOCO0U
         ntz57EKeJNHnkphUIKVdGbn+65FqmZ+jz/2cC0eYUO4mzguMo/V3g6s+YBBzpcTG0B5Z
         p2Uq45fLj/8VclSHCorZJ/xufbcO/OuTy6M9s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869821; x=1797474621;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SfTTBhiDulY1PdibQhzWvW+TKx6IzZPbOmUshvyPf2I=;
        b=0lLcs0I6d26sIyODzTXHbRb2IBotw+Y6bDyKFT6guAL2SClLAsjcxAXIPVOGU+/2tg
         KPYEEN5f7c0DXEQJXYl+OLiFLIT5uLubpKEBPnIr3J5cu0QgJ+BOYCnpV7NSGr2NogHd
         3InYz9C3U12AzgYRJ33nGzOW6ARbHaidnVYH9QPDESBd5bGJAWglkZey6NwvvxGBx+yr
         Ua1slpF/oZ0mH2DJ3Z8TaQWQnWU2cdU9JpZwjiHl8Q+j+Cck846Cf/Tycuo/8sAlJpgT
         hgq8i8MXeZxA+4H7uWO/mIQWP7+UDV8/w+9LLuFNkDRBc698JHRSrukvT5Rj14LF5E0R
         qfqg==
X-Forwarded-Encrypted: i=1; AL+hErFhTcJ57ECqGUApCacKlrgZo9Mx71yGM2GoTYaMrh/+X83bHYdB381T26p+mK22Z+sr/IKfoe0jm5yGXww=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Emoi0cL21nwEI5wMziCwy8h2tA2FqfGlfNV1bcliJa21Lb/vJ
	bVZrkxnKOF0ISqCUUgzTe3JOtT5l0is+84SZWHrtWcUA5iH4E5wh0rVBzwPfJEVv3dE=
X-Gm-Gg: AZFdTZezfryjr/SiY+OG9cB5kE1FsM93hVUuVvsJ3fpaJWR5632DVD7h04+ItqbhEkn
	JxQpAUBcBNu4VqAFp/c/LYJ2VtH5o6RwuS+kjWpQ0IQslH2nNPehO3I/t+bauqUdZ8sZqdRuorp
	vb51jtWzU3egivlDBhijA3vxSBH6KXPdSskROFzUjrg9tLA+LxhGdm43LsRkryIhRysaUxzT6u1
	M/Zd7THUEI0n83/P9w8tsa4/LxYqmt5puXZCB8IGwNMF5xST0BOa03eWES7qtGdaiqeCBuT2KPs
	mRGZLRUPNfK1kJ/jQPFGgHQ2iPoWZCu/SlIjbK5LI5pMbsx4dXpxQeUFDDRpa1df7lPGcROkq0I
	eq869SIzyjodsSw3RWGfASJthuyUCvNqEOT9VlCqgpgbq+WM+sqO32TtXpmzCjeSElqF3R2cl1P
	eZGXkjib25JkHFdak43Ta3KsxqPrCNrcjSLztVPs65GdieNkm00KVlm9oDFoOBG4W7B13LnQfYp
	Z7ANN9vM4Ky6hzDm2qMXWMfhZcKE2vjzyzyYJujFoJCshMlFKDNAoni4cW3r8Ny+nt1DnSKkPYY
	zfXxbmI93GOKYLA8dy5uqpsUfOaX5Hpv5tGaGQo1Wh4NbLyTIJ0+9yH4tY7DlghVVXDHNvZVfPj
	gMALyBNx3OMX7sbp7bgbOC4vHo0eBNqPW34SFu3Z4B4AC0JtJ5WJ1GPz3Py3T5MAhg+PkTSq7g2
	ccnmD1s0Kg0e2JnVySPQXTmMYBLlsmakwN+AC6c8KyOAe0QISunuDuxx1lCv1GQq+BvZZH8bezu
	ylT3/X4dg5hQH7YVoM=
X-Received: by 2002:a05:690c:6611:b0:8a8:c69e:5144 with SMTP id 00721157ae682-8b735afbaecmr22467077b3.14.1796869821288;
        Wed, 09 Dec 2026 18:30:21 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366f1999sm18370887b3.39.2026.12.09.18.30.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:30:19 -0800 (PST)
Date: Wed, 09 Dec 2026 21:30:17 -0500
From: Chris Down <chris@chrisdown.name>
To: Mukesh Pilaniya <mpilaniy@redhat.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Andrew Morton <akpm@linux-foundation.org>, Baoquan He <baoquan.he@linux.dev>,
 Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <tatashin@kernel.org>,
 Pratyush Yadav <pratyush@kernel.org>, Nick Terrell <terrelln@fb.com>,
 David Sterba <dsterba@suse.com>, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, kexec@lists.infradead.org
Subject: Re: [PATCH 2/3] arm64: kexec_file: register the EFI zboot loader
In-Reply-To: <20261209-zboot-loader-v1-2-a2965470b6f1@redhat.com>
References: <20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com>
 <20261209-zboot-loader-v1-2-a2965470b6f1@redhat.com>
Message-ID: <axoOucFwdb5wnE0X@chrisdown.name>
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

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
