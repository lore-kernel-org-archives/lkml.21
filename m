Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495979;
	b=LN9w4AGihkpfSbvfqrRyXj0g1wIZuRlciMoKdZS4u45R+W48+c4vCmaywi2lZBG27v/n
	 HFS9bhPdRq4KEGd3nBdDVuMlfKp6W8dZz4p7oIOjW8b/czBMxvSx4IZJR6FeUWzAEnngy
	 Lsn7uk1aobKMaw85rVexNmNqQnNqzCpg456WvgKoVnk9IVeBpI/3mExKzTeEl1JsH1ENl
	 NvABjeaGtFiXX0cdhPTi68L0dMW/trambNyYrQ18CxjGPDtfKMZ0HCmAKOe+xT/H0ySY6
	 UIQRC+81M8NcpWOwisnAGNAJMGy8ICrw7CBVn/xzJuNc3N95Au+G6c0jomCC1tjvwCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ILCey6IgaHfDMiCgdRAO4xJv+PPPYT2051vSc2NDARo=;
	b=e9hJUtcoS9XCkXPeeYojhJzC7WjMIfJ3/AfFAcMd5di/byypAIjR9QNcuyM+zZ2RDWiN
	 RMj6tcs5Q331yHkoWXiNKZTFIQSV1GwvcIQc4+RGamg3j7aq/jl+B2eFHsfEK5nKRdP6M
	 e+F/a1jMs7YWdQbcBv6Xk2Dfkp4Uou8RJTZMUX+6MeOWF41690dpHzM+eVFAIRazE0J91
	 iNIzi7WH+VIIa+3wB7uj8EzUzNNt2ZfDgM03lxiemDQPTZAIMd2q/bDsOUzZIzP8++qBG
	 CjAFpXAH2qxJGmwrMxCA9YaiwGmtFavxdVLf0sAuN9ufJfge0AYyIfMMNnR4fdJPsyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ItP/kXxQ";
	arc=none smtp.remote-ip=74.125.227.128
Received: from mail-pj2-f0.google.com (mail-pj2-f0.google.com [74.125.227.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A19A606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:26:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A19A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ItP/kXxQ
Received: by mail-pj2-f0.google.com with SMTP id d9443c01a7336-2f54b9ec1f1so2038935ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:26:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797495979; x=1798100779; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ILCey6IgaHfDMiCgdRAO4xJv+PPPYT2051vSc2NDARo=;
        b=ItP/kXxQluvBlVMvmEJ6bb9Bdud6GZPLrqYGFtQFM3w8HQsytgTzpccqS81H+h3RLx
         bEclkH4mVDjQp8c0412BM7dHEM05ZpOEhCr938pv8hh5HPVLKWrJjARpoTnSWIQipbta
         pjoqhHMPWfA/4ClBNNtZvBAi2OXASPB1j//v/iqIP4GIB2dfyz7s81CE2gcr/E1DfNjX
         Q4vbZ8MbmtCv2F4E89wXDzWoIx1Tc5FSHHzrOLC24KFdSO9wAa6OkcTMeL2PW5ijyBch
         pF9aYvBPLbd4tTSIKSMeCafUnSEsHbXeZja3YbkYzNbxiCzMxpqqHYBKbwy8vqYd9uuM
         lg2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495979; x=1798100779;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ILCey6IgaHfDMiCgdRAO4xJv+PPPYT2051vSc2NDARo=;
        b=utx3LNYg32VeBpusbhjvQDvP1q61PoJoLWRcOyDYYtMulr5LU4Nn1dLtBbIvDsp4GP
         PB59SIQqCqeD/RDTqkh0VWN41AnAIeePfl90FxEKpPMRmx8MKlCkuL/ivkzSM0NUxN2Z
         4JbaPS3WlMdBWot7u7inN63ma/fhjD4hXuubCfliG79M9bFyFqTqFOmNWgywOZTAZ6xW
         XldHvzz2mbwgZ7llXyy7afMiVOB18IZdiSKC9Ob4Et7KwDJ+wDFZNGvBWKR3Xl0jacqS
         tyisGxfoneZ/abgtNitevR4vt7FqnyxjqhYv1II0dGbAnjlYmZSbqR/9XhW+E15+7kym
         teRQ==
X-Forwarded-Encrypted: i=1; AL+hErH3rdoeVkTruv7yCY8pSCSoAVmE1RTvo2Niawwk5RAakA8I/IsOYG7gcVqe0n74oV9NHuMXM+ylMkuBy5E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEz8mDgtEzEx+c2OUzNoI0zu8HbwiD7e9bUsUQ6MehmsxqH4zYN
	V2fHdGuuN8FEcM49HT+ueBg5OlZHQxc3rNjL74wLWlu0s0K4gUBx83L+
X-Gm-Gg: AZFdTZcnBTITeuZX/JcQY2sDthKKq8rEI/uyLtSm+9vN6OTJQovIkNJZ+q7XGtZqF6/
	JyXR/xuk1UIA3g8qKefbaMFoQUkfg57wJ5ay0+hVA0hDSJvI+LN5GdUr8MNoHlNo6lZX8zSbpAc
	A4j+44/LPclT3hJJajDp3A15kVpipOXwD76H4IbpZzOPUSsRGEGinn6oouQSsJaaDmZBFymr15Y
	MgDV7LlLv731cIBGLD+hLLV66s1LtPJk3HVLJJaRbuNU+XRNcM4cs75FJXs3as+8wjaAMj6Oh1G
	o681+ehiGPyfFwJvAtsD76Am9MebXpPyUaZuVTNdK6Df2JXbYEwFxJkuo8UCIg9IWAf1Fdikvgb
	AIFtq/D2ibJlXb/LJGkKabSU5pHJMAQMFeouDwu/h4xKa24amrzEPYECj05hyLcvw089hXeVvZo
	OEMByWaoagCtrnA/rIdWcLkhYWPlgcr/gf4NRjuD7gr5oX022oL6gUogxpgLDrt1X5a03A7t8pB
	ComF93PLXyXNOHRFG+PcITIMu63W2HTWJDHqlWYJCCIBdZ1Duur+F6Q58hGtLDQ5pxoIcb0LquY
	6WDMUlRlwMjrE14ppyZMwPY36eE2DMi2Bt4a6h4fj/Q7dkC2pg==
X-Received: by 2002:a17:903:44c5:b0:2f0:ea79:1278 with SMTP id d9443c01a7336-2f548c72a23mr8132125ad.24.1797495978593;
        Thu, 17 Dec 2026 00:26:18 -0800 (PST)
Received: from PC-Lenovo ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a563a5sm72394945ad.28.2026.12.17.00.26.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:26:16 -0800 (PST)
Date: Thu, 17 Dec 2026 16:26:00 +0800
From: Wandun Chen <chenwandun1@gmail.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: david@kernel.org, vbabka@kernel.org, rostedt@goodmis.org, 
	hannes@cmpxchg.org, akpm@linux-foundation.org, bigeasy@linutronix.de, 
	clrkwllms@kernel.org, hughd@google.com, Alexander.Krabler@kuka.com, liam@infradead.org, 
	rppt@kernel.org, mhocko@suse.com, mingo@redhat.com, peterz@infradead.org, 
	juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com, 
	bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, 
	surenb@google.com, brendan.jackman@linux.dev, ziy@nvidia.com, 
	matthew.brost@intel.com, joshua.hahnjy@gmail.com, byungchul@sk.com, gourry@gourry.net, 
	apopple@nvidia.com, shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com, 
	riel@surriel.com, harry@kernel.org, lance.yang@linux.dev, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH v3 0/3] mm: avoid migration stalls when accessing mlocked
 memory
Message-ID: <ayOcXUJWS-kO382R@PC-Lenovo>
References: <20261216041725.3378564-1-chenwandun1@gmail.com>
 <ayKeXJm8JEflohvJ@gremlin>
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
In-Reply-To: <ayKeXJm8JEflohvJ@gremlin>

On Wed, Dec 16, 2026 at 03:03:33PM +0000, Lorenzo Stoakes (ARM) wrote:
> Sigh. NAK. This is annoying.
> 
> Firstly, it's -rc7 and the v2 was last sent in July. And it's right before
> the holidays.

Happy holidays, Lorenzo.

Let's continue the technical discussion after the holidays.

Thanks,
Wandun
> 
> Secondly, you don't give any numbers or actual use-cases to back anything
> up.
> 
> Thirdly, I reviewed the v2 and asked for a bunch of things, and you've not
> done them. That's just really not how you do upstream, Wandun.
> 
> For one you've kept the sysctl that I argued against strongly (...!)
> 
> It feels like you've just gone off and reworked this arbitrarily, ignoring
> most of the substantive community feedback, and given how limited that time
> is that's very annoying.
> 
> The fact you talk about PTL locks somehow implying VMA stabilisation
> also suggests a worrying lack of understanding here.
> 
> And getting Claude to look at this, there's a ton of problems too,
> i.e. this version is just broken right now.
> 
> As a result, please read
> https://docs.kernel.org/process/generated-content.html :
> 
> 	"If tools permit you to generate a contribution automatically, expect
> 	 additional scrutiny in proportion to how much of it was generated.
> 
> 	As with the output of any tooling, the result may be incorrect or
> 	inappropriate. You are expected to understand and to be able to
> 	defend everything you submit.
> 
> 	If you are unable to do so, then do not submit the resulting changes.
> 
> 	If you do so anyway, maintainers are entitled to reject your series
> 	without detailed review."
> 
> Either way, do please refrain from resending this until next cycle at the
> earliest, and then only as an RFC _with feedback addressed properly_.
> 
> And ensure you have your own end-to-end understanding of this work, as
> above, I am concerned that you do not.
> 
> --
> Cheers, Lorenzo
