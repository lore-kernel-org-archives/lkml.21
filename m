Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703865;
	b=LAcxxKgZyTG9krRy8NcK/IGxdG+lZbyIdXlAgMRGFwgW8p7Vb1FKArcWzWLb7otJZyrD
	 r8rcGClzuc1Fj2jqZwdVO3vDT5BNFYfnNPtDv0nI2nuFz+3lSMHrroPKM5LwbWKPAIuNc
	 aIrxlficeJZn1QSlngn7AGGdVPuCfqSL2Foq7KUpgpk/h6FYD0sEgu2GcKwCWEFqMjjCU
	 1mCY/RzqRMzmrFVtgFLvYEGsyUaECIiSK93F42I+/Bl2B/M49onwsG6iGuz4F83YClcrH
	 /t+50gwhfe4AvgOf+Bb+dd5fTL9imoWNfFo3Ex2pHPMcLeaqQviXGmS3kVSiCwF1zXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=TJQYG0EKmaWv6vSl7dile1D3qj9bCyAkz0NAMiF63VE=;
	b=XPowDAzECUkxgqitd38SMupBOXo8TvqJdyfkh5TCRUctJ14+Cj2iWGzjAMjGAqNFKaRy
	 4Mit6nQnzehuAkXe7WW/ipcfjv49kgBcMGB7EjJCv5D74P4pMtDI426XGWQnwywjbKD2x
	 Fp8XDjnGG7qw/A9Nx0TyL2Mqp/PbCl6f3OSyMotdMaYU6v9KT7mwGNBk0LDgEtajQFRy2
	 NQcyZmhn7zzSu2Ozle6iODkAnk5FLUEkRYb66SqwaJyFWuCfCzZmQVbFNZOdJBv8hKUtc
	 7O5Gfw/4DHOgv5hiVdA10yIdio8dH656mSIK3aoBMlvDtWVfE6ejzt7JhC8VhTPz2Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g2L+WYrU;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97E66606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 04:24:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97E66606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g2L+WYrU
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so1658008b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 20:24:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796703865; x=1797308665; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TJQYG0EKmaWv6vSl7dile1D3qj9bCyAkz0NAMiF63VE=;
        b=g2L+WYrUSJABZVjtroNrPJvGSyrsK9ICkONN825S0FUbWVtL4nen2L6FDFR93ZC4K2
         51J/V9teXJZnEN78z2kjE4Ds2wl2/5zG+fxrnh1avoOOlN/Aw1Ft/s9KFzXn1a6H2XLB
         UrjVMotcK0DLyUyyWyr0/vJrJjhWsnZFwKKMrBknAOwI3gjY4PQOoZSLrpUo5P4G4LyP
         t2zpPnH7GH7eXH/vFIj4LfPtKY6SCQdVmRlfPXxNe8LDhmsR8DvShnT7+QH9MK8w9VnX
         c9E/ZdSrDKRJkwJDFw4my07CMNnNbixhXf+sfY5zCCPDjiomTz0upFwJPrxFhCgX10u0
         wbXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796703865; x=1797308665;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TJQYG0EKmaWv6vSl7dile1D3qj9bCyAkz0NAMiF63VE=;
        b=26TwCKHTxY1lAbBM0jgHZ2/O/fYLnstJdWsBHqRETF+N4xt1V8f5FaDWVBoCpiRYby
         XO8GULgm8xZOk2JulGdIhNptlu7H/NyWDscZZcd6PfWnzeGcBAaNwmm/QhWjfLc2eBka
         66cljX3D2MLsF3tpdSjE/Txaza/wH8Dtx/N969j6mUB/RJpAlqsDwnxivnTPE/RUgP2v
         3DPp/dEZp5mTTxdVY6QRF8rL713B/oPQ9DU7KDyf4LdRdzXoYy4Ki/HFufs6E5X7zbzk
         reO0KEOe8Nlu99qmpNqTXW9JvHpuZ2OXsqYSIUDTcQi0lwA1lZyGSOYcH5XeVLotq6TZ
         fm9Q==
X-Forwarded-Encrypted: i=1; AL+hErFAPsgEdVG+OEHVUWlx5di4guoCMFeuIkFqymozYPuH+GQ7E9MMA11nrfDlyPEQzpHUr471CbqPDVa6YLw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4rDIgZttza4lyefmSP2IGdL/Q/6dDyB6+TJG/Xb53VogAqUyp
	4qGA8OF1vfLVXEb/5bL+OEAiwMbR5U2D4D7LEmYbPvcNabnDDSPe9M6R
X-Gm-Gg: AZFdTZcnmB8USSDzm4pHxJouVxLJgboyd/nbSbCHsm1JPaDmlOXn57+RwGpwHKI8Wf1
	//nKX9CdrW8g8cqO4RMdEc36egy1y+uwyhjYsLD+S5rCmE5upmLDofAcf8GMOdh4XLBZitqHzr1
	Q8FF3La+wg6XbJJODpyoK5DMAxu8Tgs/aBmmMKnIGODyaZ5Xuifgp7H3LrNAzy1yV498AQOeGlW
	fCQ/uM8zrHcOYJu9xxOi42sIIYaGzWp434pjGpgpEhcdHuyz/aw87nO/1iJbDUh6ToZVZJPsAEe
	z1ALK6FzPR3j9oOcrM+v91wYVV+5V0EGgh8ZEjJLf40UUYh8BNKxJbtFQVw+iWZjn5sggNqMuq8
	tAUQx53AZU4Boke6EnCw8chPyef+sdAQksmNrmrI3UMsCJVdwFHhZXA7aA66O1NVpsIo85Z3sm5
	a82eZoFI+/ohvC4GecnRmwfMo5XB9G+C6iIFrSLRi7x+YtMiNI4MbInbPsfoddmxG2VpLFoV8OB
	JTDh2hHlUhrWq9BCKoVtPUI3OGOt7jIbYtQBrMk1tsB/iq+qdQKiFKJu5tx55aHTuFAyHlzLF0C
	B2t9lwiq5DO0sJid4yMKGMWcS4G58xzE9kBGI0USaK+YaFIq6ZJoLQieuBAhI4JPKip4+f2ZC8u
	wvVYOE5rSKCi6MHKx9Qb5XEXx7p1Q8T3gHUY=
X-Received: by 2002:a17:90b:4c4d:b0:3b0:abb7:3fdc with SMTP id 98e67ed59e1d1-3b5e067c394mr11744895a91.60.1796703864586;
        Mon, 07 Dec 2026 20:24:24 -0800 (PST)
Received: from localhost ([153.61.198.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bda8dfesm1987225a91.9.2026.12.07.20.24.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 20:24:24 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 04:24:23 +0000
Message-Id: <DNF2D48577GJ.F9PR4C2036BP@gmail.com>
Cc: <eddyz87@gmail.com>, <memxor@gmail.com>, <martin.lau@linux.dev>,
 <song@kernel.org>, <yonghong.song@linux.dev>, <jolsa@kernel.org>,
 <emil@etsalapatis.com>, <ihor.solodrai@linux.dev>,
 <john.fastabend@gmail.com>, <sdf@fomichev.me>, <davem@davemloft.net>,
 <edumazet@kernel.org>, <kuba@kernel.org>, <pabeni@redhat.com>,
 <willemb@google.com>, <horms@kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf v2] bpf: Restore transport_header from csum_start
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Chris Mason" <mason@kernel.org>, <daniel@iogearbox.net>,
 <andrii@kernel.org>, <bpf@vger.kernel.org>, <netdev@vger.kernel.org>
In-Reply-To: <20261207213431.15950-1-mason@kernel.org>
References: <20261207213431.15950-1-mason@kernel.org>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 07, 2026 at 01:40 PM Chris Mason <mason@kernel.org> wrote:
> GSO packets are dropped on redirect if a BPF program has removed part of
> their TCP header and put it back.

Looks like this is just a broken prog that doesn't crash the kernel,
so I don't think we need this patch.

> Two kinds of programs that work today can break.  If one removes TCP options for
> good and then adds bytes behind the IP header, its packets can be dropped.  If
> one puts the IP header back and then cuts the packet in front of the TCP header,
> bpf_skb_change_tail() returns -EINVAL.

So the patch "fixes" one odd prog, for a part of its packets, and breaks two:

  prog                                     today    with the patch
  ---------------------------------------  -------  --------------
  cut TCP header bytes, add them back      dropped  ok
  same, not CHECKSUM_PARTIAL or a tunnel   dropped  dropped
  strip TCP options, add bytes at off      ok       can be dropped
  add the IP header back, cut the tail     ok       -EINVAL

pw-bot: cr
